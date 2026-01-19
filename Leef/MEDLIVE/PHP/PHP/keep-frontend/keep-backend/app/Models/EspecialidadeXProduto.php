<?php

namespace App\Models;

use App\Models\Protheus\SB1;

class EspecialidadeXProduto extends KeepModel {
    protected $fillable = ['idespecialidade','recno_sb1'];
    protected $guarded = ['id'];
    protected $table = 'especialidade_x_produtos';
    protected $primaryKey = 'id';
    protected $appends = ['produto'];

    public function getProdutoAttribute() {
        return SB1::find($this->recno_sb1, ['B1_FILIAL','B1_COD','B1_DESC','R_E_C_N_O_']);
    }
}




