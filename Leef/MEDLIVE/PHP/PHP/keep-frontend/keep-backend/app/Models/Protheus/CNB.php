<?php
/**
 * Itens de Contrato
 */
namespace App\Models\Protheus;

class CNB extends Protheus {
    protected $fillable = [ 'CNB_FILIAL','CNB_NUMERO','CNB_REVISA','CNB_ITEM','CNB_PRODUT','CNB_DESCRI','CNB_UM','CNB_QUANT','CNB_REALI','CNB_DTREAL','CNB_VLTOTR','CNB_VLUNIT','CNB_VLTOT','CNB_DESC','CNB_VLDESC',
                            'CNB_CODMEN','CNB_DTANIV','CNB_CONORC','CNB_CONTRA','CNB_DTCAD','CNB_DTPREV','CNB_QTDMED','CNB_CONTA','CNB_PERC','CNB_RATEIO','CNB_TIPO','CNB_ITSOMA','CNB_PRCORI','CNB_QTDORI',
                            'CNB_QTRDAC','CNB_QTRDRZ','CNB_QTREAD','CNB_VLREAD','CNB_VLRDGL','CNB_PERCAL','CNB_FILHO','CNB_SLDMED','CNB_NUMSC','CNB_ITEMSC','CNB_QTDSOL','CNB_SLDREC','CNB_FLGCMS','CNB_TE',
                            'CNB_TS','CNB_COPMED','CNB_ITMDST','CNB_ULTAVA','CNB_PROXAV','CNB_ITEMCT','CNB_TABPRC','CNB_GERBIN','CNB_BASINS','CNB_FILORI','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','CNB_DESCLI',
                            'CNB_MPREVD','CNB_MVLCOT','CNB_MVLRMI','CNB_MITLIC','CNB_OPER','CNB_MVIGEN','CNB_MPLUCR','CNB_MPERCS','CNB_MMCCOT','CNB_MPERC2','CNB_ATIVO','CNB_PARPRO','CNB_GCPIT','CNB_GCPLT',
                            'CNB_PEDTIT','CNB_CC','CNB_CLVL','CNB_INDICE','CNB_IDENT','CNB_CODNE','CNB_ITEMNE','CNB_PRIMED','CNB_RJRTO','CNB_PROITN','CNB_PROPOS','CNB_PROXRJ','CNB_IDPED','CNB_MODORJ','CNB_DTREAJ',
                            'CNB_PROREV','CNB_PRODSV','CNB_FLREAJ','CNB_PERI','CNB_UNPERI','CNB_ARREND' ];
    protected $table = 'CNB010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $casts = ['CNB_VLTOT' => 'float'];
    public $timestamps = false;

    public function contrato(){
        return $this->belongsTo(CN9::class, ['CNB_FILIAL','CNB_NUMERO','CNB_REVISA'], ['CN9_FILIAL','CN9_NUMERO','CN9_REVISA']);
    }

    public function produto() {
        return $this->belongsTo(SB1::class, ['CNB_FILIAL','CNB_PRODUT'], ['B1_FILIAL', 'B1_COD']);
    }
}


