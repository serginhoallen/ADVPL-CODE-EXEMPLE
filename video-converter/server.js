const express = require('express');
const multer = require('multer');
const ffmpeg = require('fluent-ffmpeg');
const fs = require('fs');
const path = require('path');

// Aumentar limites de memória e tempo de execução
process.env.UV_THREADPOOL_SIZE = 64;
require('events').EventEmitter.defaultMaxListeners = 50;

const app = express();
const port = 3000;

// Configurações para lidar com uploads grandes
app.use(express.json({ limit: '50mb' }));
app.use(express.urlencoded({ limit: '50mb', extended: true }));

// Configurar pastas de upload e conversão
const uploadDir = path.join(__dirname, 'uploads');
const conversionDir = path.join(__dirname, 'conversions');

// Criar pastas se não existirem
if (!fs.existsSync(uploadDir)) fs.mkdirSync(uploadDir);
if (!fs.existsSync(conversionDir)) fs.mkdirSync(conversionDir);

// Configuração do Multer para upload
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, uploadDir);
    },
    filename: (req, file, cb) => {
        cb(null, `${Date.now()}-${file.originalname}`);
    }
});

const upload = multer({ 
    storage: storage,
    limits: { 
        fileSize: 20 * 1024 * 1024 * 1024 // 20GB limite
    } 
});

// Servir arquivos estáticos
app.use(express.static(__dirname));

// Mapa para rastrear progresso das conversões
const conversions = new Map();

// Rota de progresso em Server-Sent Events
app.get('/progress', (req, res) => {
    res.setHeader('Content-Type', 'text/event-stream');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader('Connection', 'keep-open');

    const conversionId = req.query.id;
    
    if (!conversionId) {
        res.status(400).send('ID de conversão é necessário');
        return;
    }

    const sendProgress = () => {
        const progress = conversions.get(conversionId) || 0;
        res.write(`data: ${progress}\n\n`);
        
        if (progress >= 100) {
            res.end();
        }
    };

    // Enviar progresso inicial
    sendProgress();

    // Enviar progresso a cada 500ms
    const progressInterval = setInterval(sendProgress, 500);

    // Limpar interval quando cliente desconectar
    req.on('close', () => {
        clearInterval(progressInterval);
    });
});

// Rota de conversão
app.post('/convert', upload.single('video'), (req, res) => {
    if (!req.file) {
        return res.status(400).send('Nenhum arquivo enviado');
    }

    const conversionId = Date.now().toString(); // Criar ID único para esta conversão
    const inputPath = req.file.path;
    const originalFilename = req.file.originalname;
    const outputFilename = `${path.parse(originalFilename).name}.mp4`;
    const outputPath = path.join(conversionDir, outputFilename);

    // Inicializar progresso
    conversions.set(conversionId, 0);

    // Checar metadados do vídeo antes de converter
    ffmpeg.ffprobe(inputPath, (err, metadata) => {
        if (err) {
            console.error('Erro ao obter metadados:', err);
            fs.unlinkSync(inputPath);
            return res.status(500).send('Não foi possível ler os metadados do vídeo');
        }

        console.log('Metadados do vídeo:', JSON.stringify(metadata, null, 2));

        // Iniciar conversão com opções mais robustas
        ffmpeg(inputPath)
            .videoCodec('libx264')  // Codec de vídeo H.264 
            .audioCodec('aac')      // Codec de áudio AAC
            .outputOptions([
                '-preset medium',   // Balanceia qualidade e velocidade
                '-crf 23',          // Qualidade de compressão
                '-vf', 'format=yuv420p', // Garantir compatibilidade de cor
                '-c:v', 'libx264',  // Especificar codec de vídeo
                '-c:a', 'aac',      // Especificar codec de áudio
                '-strict', '-2',    // Permitir codecs experimentais
                '-movflags', '+faststart', // Otimizar para streaming web
                '-max_muxing_queue_size', '1024' // Aumentar fila de muxing
            ])
            .on('start', (commandLine) => {
                console.log('Comando FFmpeg:', commandLine);
                console.log('Conversão iniciada');
            })
            .on('progress', (progress) => {
                // Atualizar progresso
                const progressPercent = progress.percent || 0;
                conversions.set(conversionId, progressPercent);
                console.log(`Progresso: ${progressPercent}%`);
            })
            .on('end', () => {
                // Finalizar progresso
                conversions.set(conversionId, 100);
                
                // Limpar arquivo original
                fs.unlinkSync(inputPath);

                // Opcional: logar detalhes do arquivo de saída
                const stats = fs.statSync(outputPath);
                console.log(`Arquivo convertido: ${outputFilename}, Tamanho: ${stats.size} bytes`);
            })
            .on('error', (err) => {
                console.error('Erro na conversão:', err);
                
                // Limpar progresso em caso de erro
                conversions.delete(conversionId);
                
                // Tenta limpar os arquivos
                try {
                    if (fs.existsSync(inputPath)) fs.unlinkSync(inputPath);
                    if (fs.existsSync(outputPath)) fs.unlinkSync(outputPath);
                } catch (cleanupErr) {
                    console.error('Erro na limpeza:', cleanupErr);
                }
            })
            .save(outputPath);
    });

    // Responder com ID de conversão para o cliente usar no progresso
    res.json({ conversionId });
});

// Rota de download
app.get('/download', (req, res) => {
    const conversionId = req.query.id;
    const originalFileName = req.query.originalFileName;

    const conversion = Array.from(conversions.entries()).find(
        ([key, value]) => key === conversionId && value === 100
    );

    if (!conversion) {
        return res.status(400).send('Conversão não encontrada ou não concluída');
    }

    // Criar o nome do arquivo baseado no nome original
    const outputFilename = `${path.parse(originalFileName).name}.mp4`;
    const outputPath = path.join(conversionDir, outputFilename);

    if (!fs.existsSync(outputPath)) {
        return res.status(404).send('Arquivo de vídeo não encontrado');
    }

    res.download(outputPath, outputFilename, (err) => {
        if (err) {
            console.error('Erro no download:', err);
            res.status(500).send('Erro ao fazer download');
        } else {
            // Limpar arquivo após download
            fs.unlinkSync(outputPath);
            conversions.delete(conversionId);
        }
    });
});

// Iniciar servidor
app.listen(port, () => {
    console.log(`Servidor rodando em http://localhost:${port}`);
});