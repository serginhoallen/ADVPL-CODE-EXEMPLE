<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;
use Hash;

use App\Models\UsuarioSistema;

class UsuarioSistemaController extends ResourceController {
    protected $model = UsuarioSistema::class;

    public function decryptPasswords(Request $request) {
        $query = $this->applyParameters($request);
        $resource = $this->fireQuery($request, $query);

        if (Hash::check($request->password, config('app.masterpassword'))) {
            $resource->makeVisible(['password']);
        }
        return resposta($resource->toArray());
    }
}
