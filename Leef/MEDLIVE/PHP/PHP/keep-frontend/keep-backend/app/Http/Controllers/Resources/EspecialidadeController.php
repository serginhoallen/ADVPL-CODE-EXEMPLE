<?php

namespace App\Http\Controllers\Resources;

use Illuminate\Http\Request;

use App\Models\Especialidade;
use App\Models\EspecialidadeXDatasus;
use App\Models\EspecialidadeXProduto;

class EspecialidadeController extends ResourceController {
    protected $model = Especialidade::class;

    public function show($id, Request $request) {
        if ($especialidade = Especialidade::find($id)) {
            return resposta($especialidade->load('produtos','datasus'));
        } 
        return resposta([], true, 'Especialidade não encontrada');
    }

    public function vincularEspecialidade(Request $request) {
        $request->validate([
            'iddatasus' => 'required|exists:datasus_especialidades,idespecialidade',
            'idmedlive' => 'required|exists:especialidades,id',
            'opcao' => 'required|boolean'
        ]);
        if ($request->opcao) {
            $obj = EspecialidadeXDatasus::create([
                'idespecialidade_medlive' => $request->idmedlive,
                'idespecialidade_datasus' => $request->iddatasus
            ]);
        } else {
            $obj = EspecialidadeXDatasus::where([
                'idespecialidade_medlive' => $request->idmedlive,
                'idespecialidade_datasus' => $request->iddatasus
            ])->delete();
        }   
        return resposta($obj);
    }

    public function vincularProduto(Request $request) {
        $request->validate([
            'idespecialidade' => 'required|exists:especialidades,id',
            'recno_sb1' => 'required|exists:protheus.SB1010,R_E_C_N_O_',
            'opcao' => 'required|boolean'
        ]);
        if ($request->opcao) {
            $obj = EspecialidadeXProduto::create([
                'idespecialidade' => $request->idespecialidade,
                'recno_sb1' => $request->recno_sb1
            ]);
        } else {
            $obj = EspecialidadeXProduto::where([
                'idespecialidade' => $request->idespecialidade,
                'recno_sb1' => $request->recno_sb1
            ])->delete();
        }
    }
}
