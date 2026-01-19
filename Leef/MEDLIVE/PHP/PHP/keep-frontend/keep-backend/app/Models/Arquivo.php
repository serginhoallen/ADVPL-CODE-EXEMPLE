<?php

namespace App\Models;

class Arquivo extends KeepModel {
    protected $fillable = [ 'nome','raiz','path','tags','path_local','idpai' ];
    protected $guarded = ['idarquivo'];
    protected $table = 'arquivos';
    protected $primaryKey = 'idarquivo';

    /**
     * Faz recursividade nas pastas do Servidor
     */
    public static function lerPastasRecursivo($raiz, $raiz_fixa, $real_path, $tags = null, $search = null, $extension = 'PDF') {
        $directory = new \RecursiveDirectoryIterator($raiz);
        $iterator = new \RecursiveIteratorIterator($directory);
        $files = array();
        foreach ($iterator as $item) {
            if ($item->isFile() && strtoupper($item->getExtension()) == $extension) {
                $pathname = str_replace($raiz_fixa, $real_path, $item->getPathname());
                $pathname = str_replace('/', "\\", $pathname);
                $nome = $item->getFileName();
                $arquivo = Arquivo::updateOrCreate([
                    'nome' => $nome,
                    'path' => $pathname,
                    'raiz' => $raiz
                ], [
                    'path_local' => $item->getPathname(),
                    'tags' => $tags
                ]);
            }
        }
    }

    /** Cria arquivo zipado com lista de arquivos */
    public static function zipar($arquivos) {
        $zip_file = storage_path('app/public/produtos.zip'); // Name of our archive to download

        // Initializing PHP class
        $zip = new \ZipArchive();
        $zip->open($zip_file, \ZipArchive::CREATE | \ZipArchive::OVERWRITE);
        foreach ($arquivos as $arquivo) {
            $zip->addFile($arquivo->path_local, $arquivo->nome);
        }
        $zip->close();    
        return $zip_file;
    }
}



