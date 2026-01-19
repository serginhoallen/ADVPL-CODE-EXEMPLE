<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Storage;

use App\Models\FichaClienteDocumento;

class CRMFichaClientesDocumentosController extends ResourceController {
    protected $model = FichaClienteDocumento::class;

    public function baixarDoc(Request $request, $id) {
        if ($doc = FichaClienteDocumento::find($id)) {
            return Storage::disk('ficha_cliente_doc')->download($doc->path);
        }
        return resposta(null, true, 'Documento não encontrado!');
    }
}
