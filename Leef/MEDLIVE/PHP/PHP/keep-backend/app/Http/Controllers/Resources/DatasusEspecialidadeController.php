<?php

namespace App\Http\Controllers\Resources;

use App\Models\Datasus\Especialidade;
use Illuminate\Http\Request;

use App\Models\Datasus\TipoLeitoEspecialidade as Rel;

class DatasusEspecialidadeController extends ResourceController {
    protected $model = Especialidade::class;


    public function store(Request $request) {
        $model = $this->model::create($request->all());
        foreach($request->get('datasus', []) as $esp) {
            $model->tipoLeitoEspecialidade()->save(
                new Rel(['idtipo_leito' => $esp])
            );
        }

        return resposta($model);
    }

    public function update(Request $request, $id) {
        if ($model = $this->model::find($id)) {
            $model->update($request->all());
            if ($request->get('datasus')) {
                $model->tipoLeitoEspecialidade()->delete();
                foreach($request->get('datasus', []) as $esp) {
                    $model->tipoLeitoEspecialidade()->save(
                        new Rel(['idtipo_leito' => $esp])
                    );
                }
            }
            return resposta($model, false, 'Atualizado!');
        }
        return resposta($model, true, 'Não atualizado');
    }

    public function destroy($id) {
        if ($model = $this->model::find($id)) {
            $model->delete();
            $model->tipoLeitoEspecialidade()->delete();
            return resposta([], false, 'Registro apagado');
        }
        return resposta($model, true, 'Nenhum registro apagado');
    }
}
