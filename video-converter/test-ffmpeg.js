const ffmpeg = require('fluent-ffmpeg');

// Verificar versão do FFmpeg
ffmpeg.getAvailableFormats((err, formats) => {
  if (err) {
    console.error('Erro:', err);
  } else {
    console.log('Formatos disponíveis do FFmpeg:', Object.keys(formats).length);
  }
});