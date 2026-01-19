<?php
/**
 * Demandas de Produtos
 */
namespace App\Models\Protheus;

use DB;

class SB2 extends Protheus {
    protected $fillable = [ 'B2_FILIAL','B2_COD','B2_QFIM','B2_LOCAL','B2_QATU','B2_VFIM1','B2_VATU1','B2_CM1','B2_VFIM2','B2_VATU2','B2_CM2','B2_VFIM3','B2_VATU3','B2_CM3','B2_VFIM4',
                            'B2_VATU4','B2_CM4','B2_VFIM5','B2_VATU5','B2_CM5','B2_QEMP','B2_QEMPN','B2_QTSEGUM','B2_USAI','B2_RESERVA','B2_QPEDVEN','B2_LOCALIZ','B2_NAOCLAS','B2_SALPEDI',
                            'B2_DINVENT','B2_DINVFIM','B2_QTNP','B2_QNPT','B2_QTER','B2_QFIM2','B2_QACLASS','B2_DTINV','B2_CMFF1','B2_CMFF2','B2_CMFF3','B2_CMFF4','B2_CMFF5','B2_VFIMFF1',
                            'B2_VFIMFF2','B2_VFIMFF3','B2_VFIMFF4','B2_VFIMFF5','B2_QEMPSA','B2_QEMPPRE','B2_SALPPRE','B2_QEMP2','B2_QEMPN2','B2_RESERV2','B2_QPEDVE2','B2_QEPRE2','B2_QFIMFF',
                            'B2_SALPED2','B2_QEMPPRJ','B2_QEMPPR2','B2_STATUS','B2_CMFIM1','B2_CMFIM2','B2_CMFIM3','B2_CMFIM4','B2_CMFIM5','B2_TIPO','B2_CMRP1','B2_VFRP1','B2_CMRP2','B2_VFRP2',
                            'B2_CMRP3','B2_VFRP3','B2_CMRP4','B2_VFRP4','B2_CMRP5','B2_VFRP5','B2_QULT','B2_DULT','B2_MSEXP','B2_BLOQUEI','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','B2_ECSALDO',
                            'B2_XDTFIN','B2_XDTINI','B2_HULT','B2_DMOV','B2_HMOV' ];
    protected $table = 'SB2010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $filtros = ['produto.B1_DESC'];
    protected $scopefilters = [
        'B8_LOTECTL' => 'filtraLote',
        'B8_DTVALID' => 'filtraValidade'
    ];
    public $timestamps = false;

    public function produto() {
        return $this->belongsTo(SB1::class, ['B2_FILIAL','B2_COD'],['B1_FILIAL','B1_COD']);
    }

    public function scopeAbrirLote($query) {
        $query->leftJoin('SB8010', function($join) {
            $join->on('B8_FILIAL', 'B2_FILIAL');
            $join->on('B8_PRODUTO', 'B2_COD');
            $join->on('B8_LOCAL', 'B2_LOCAL');
            $join->on('B8_SALDO', '>', DB::raw(0));
            $join->on('SB8010.D_E_L_E_T_', '<>', DB::raw("'*'"));
        });
        $query->addSelect('B8_LOTECTL','B8_DTVALID','B8_SALDO');
    }

    public function scopeFiltraLote($query, $value, $op) {
        $query->whereRaw("B8_LOTECTL $op '{$value}'");
    }

    public function scopeFiltraValidade($query, $value, $op) {
        $query->whereRaw("B8_DTVALID $op '{$value}'");
    }
}



