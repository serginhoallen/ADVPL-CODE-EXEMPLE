<?php
/**
 * Lotes de Produtos
 */
namespace App\Models\Protheus;

class SB8 extends Protheus {
    protected $fillable = [ 'B8_FILIAL','B8_QTDORI','B8_PRODUTO','B8_LOCAL','B8_DATA','B8_DTVALID','B8_SALDO','B8_EMPENHO','B8_ORIGLAN','B8_LOTEFOR','B8_CHAVE','B8_LOTECTL','B8_NUMLOTE','B8_QEMPPRE','B8_QACLASS','B8_SALDO2',
                            'B8_QTDORI2','B8_EMPENH2','B8_QEPRE2','B8_QACLAS2','B8_DOC','B8_SERIE','B8_CLIFOR','B8_LOJA','B8_POTENCI','B8_PRCLOT','B8_ITEM','B8_NUMDESP','B8_ORIGEM','B8_DFABRIC','D_E_L_E_T_','R_E_C_N_O_',
                            'R_E_C_D_E_L_','B8_SDOC' ];
    protected $table = 'SB8010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $appends = ['TOTALBLOQUEADO','SALDOLIVRE'];
    protected $filtros = ['produto.B1_DESC'];
    public $timestamps = false;

    public function getTotalBloqueadoAttribute() {
        return $totalBloqueado = $this->bloqueios->sum('DD_SALDO');                         
    }

    public function getSaldoLivreAttribute() {
        return $this->B8_SALDO - $this->B8_QACLASS;
    }

    public function produto() {
        return $this->belongsTo(SB1::class, ['B8_FILIAL','B8_PRODUTO'],['B1_FILIAL','B1_COD']);
    }

    public function bloqueios() {
        return $this->hasMany(SDD::class, ['DD_FILIAL','DD_PRODUTO','DD_LOCAL','DD_LOTECTL','DD_DTVALID'], ['B8_FILIAL','B8_PRODUTO','B8_LOCAL','B8_LOTECTL','B8_DTVALID']);
    }
}



