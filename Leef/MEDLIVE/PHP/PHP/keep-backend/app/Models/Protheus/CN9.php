<?php
/**
 * Contratos
 */
namespace App\Models\Protheus;

use Carbon\Carbon;
use DB;

use App\Models\InteracaoPendContrato;

class CN9 extends Protheus {
    protected $fillable = [ 'CN9_FILIAL','CN9_NUMERO','CN9_DTINIC','CN9_DTASSI','CN9_UNVIGE','CN9_VIGE','CN9_DTFIM','CN9_CLIENT','CN9_LOJACL','CN9_MOEDA','CN9_CONDPG','CN9_CODOBJ','CN9_TPCTO','CN9_VLINI','CN9_VLATU',
                            'CN9_INDICE','CN9_FLGREJ','CN9_REVISA','CN9_FLGCAU','CN9_TPCAUC','CN9_MINCAU','CN9_DTENCE','CN9_TIPREV','CN9_REVATU','CN9_SALDO','CN9_MOTPAR','CN9_DTFIMP','CN9_DTREIN','CN9_CODJUS',
                            'CN9_CODCLA','CN9_DTREV','CN9_DTREAJ','CN9_VLREAJ','CN9_VLADIT','CN9_NUMTIT','CN9_VLMEAC','CN9_TXADM','CN9_FORMA','CN9_DTENTR','CN9_LOCENT','CN9_CODENT','CN9_DESFIN','CN9_CONTFI',
                            'CN9_DTINPR','CN9_PERPRO','CN9_UNIPRO','CN9_VLRPRO','CN9_DTPROP','CN9_DTULST','CN9_DTINCP','CN9_SITUAC','CN9_DESCRI','CN9_END','CN9_MUN','CN9_BAIRRO','CN9_EST','CN9_ESTADO','CN9_ALCISS',
                            'CN9_INSSMO','CN9_INSSME','CN9_DIACTB','CN9_NODIA','CN9_VLDCTR','CN9_DTVIGE','CN9_APROV','CN9_CODED','CN9_NUMPR','CN9_USUAVA','CN9_PROGRA','CN9_ULTAVA','CN9_PROXAV','CN9_RESREM',
                            'CN9_FILORI','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','CN9_MNOME','CN9_MPZENT','CN9_MPZVAL','CN9_MNROVI','CN9_NATURE','CN9_OBS','CN9_NBANCO','CN9_MAVISO','CN9_MAVISF','CN9_MPERCR',
                            'CN9_TPFRET','CN9_MDIAVL','CN9_MDTHML','CN9_MLAUDO','CN9_ASSINA','CN9_GRPAPR','CN9_DREFRJ','CN9_ESPCTR','CN9_FILCTR','CN9_NUMCOT','CN9_DATREF','CN9_CODNE','CN9_DTRRDE','CN9_DTRRAT',
                            'CN9_NUMATA','CN9_FILEDT','CN9_LOGDAT','CN9_LOGHOR','CN9_LOGUSR','CN9_PERI','CN9_UNPERI','CN9_MODORJ','CN9_PRORAT','CN9_PROREV','CN9_PROPOS','CN9_PIMSST','CN9_PROXRJ',
                            'CN9_DEPART','CN9_GESTC' ];
    protected $table = 'CN9010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $appends = ['VIGENCIA'];
    protected $casts = ['CN9_VLINI' => 'float', 'CN9_SALDO' => 'float'];
    protected $filtros = [ 'pessoa.cliente.A1_MUN','pessoa.cliente.A1_EST' ];
    protected $scopefilters = ['VIGENCIA' => 'filtraVigencia'];
    public $timestamps = false;

    public function getVigenciaAttribute() {
        if ($this->CN9_DTFIM == '') {
            return 'Vigente';
        }
        $hj = Carbon::now();
        $dt = Carbon::createFromFormat('Ymd', $this->CN9_DTFIM);
        return $hj->lte($dt) ? 'Vigente' : 'Encerrado';
    }

    public function itens() {
        return $this->hasMany(CNB::class, ['CNB_FILIAL','CNB_CONTRA','CNB_REVISA'], ['CN9_FILIAL','CN9_NUMERO','CN9_REVISA']);
    }

    public function pessoa() {
        return $this->belongsTo(CNC::class, ['CN9_FILIAL','CN9_NUMERO','CN9_REVISA'], ['CNC_FILIAL','CNC_NUMERO','CNC_REVISA']);
    }

    public function pedidos() {
        return $this->hasMany(SC5::class, ['C5_FILIAL', 'C5_MDCONTR'],['CN9_FILIAL','CN9_NUMERO']);
    }

    public function scopeUltimaRevisao($query) {
        $query->where('CN9_REVISA', '');
    }

    public function scopePedidosNotas($query) {
        $query->join('SC5010 AS P', function($join){
            $join->on('CN9_FILIAL', 'P.C5_FILIAL');
            $join->on('CN9_NUMERO', 'P.C5_MDCONTR');
            $join->on('P.D_E_L_E_T_', DB::raw("''"));
        });
        $query->join('SC6010 AS I', function($join){
            $join->on('I.C6_FILIAL', 'P.C5_FILIAL');
            $join->on('I.C6_NUM', 'P.C5_NUM');
            $join->on('I.D_E_L_E_T_', DB::raw("''"));
        });
        $query->leftJoin('SD2010 AS NI', function($join){
            $join->on('NI.D2_FILIAL', 'I.C6_FILIAL');
            $join->on('NI.D2_PEDIDO', 'I.C6_NUM');
            $join->on('NI.D2_ITEMPV', 'I.C6_ITEM');
            $join->on('NI.D_E_L_E_T_', DB::raw("''"));
        });
        $query->leftJoin('SF2010 AS N', function($join){
            $join->on('N.F2_FILIAL', 'NI.D2_FILIAL');
            $join->on('N.F2_DOC', 'NI.D2_DOC');
            $join->on('N.F2_SERIE', 'NI.D2_SERIE');
            $join->on('N.F2_CLIENTE', 'NI.D2_CLIENTE');
            $join->on('N.F2_LOJA', 'NI.D2_LOJA');
            $join->on('N.D_E_L_E_T_', DB::raw("''"));
        });
        $query->select('I.C6_NUM AS PEDIDO','I.C6_PRODUTO AS CODIGO','I.C6_DESCRI AS PRODUTO','I.C6_ITEM AS ITEM','NI.D2_QUANT AS QUANTIDADE','NI.D2_TOTAL AS VLRTOTAL','N.F2_CHVNFE AS CHAVENF','N.F2_DOC AS NF');
        $query->selectRaw('(NI.D2_TOTAL/NI.D2_QUANT) AS VLRUNIT');
    }

    public function relatorioInteracoes() {
        $recno_contrato = $this->R_E_C_N_O_;
        $recno_pedidos = [];
        $recno_clientes = [];
        $recno_produtos = [];
        $query = SC5::where(['C5_FILIAL' => $this->CN9_FILIAL, 'C5_MDCONTR' => $this->CN9_NUMERO]);
        $query->join('SC6010 AS I', function($join){
            $join->on('I.C6_FILIAL', 'C5_FILIAL');
            $join->on('I.C6_NUM', 'C5_NUM');
            $join->on('I.D_E_L_E_T_', DB::raw("''"));
        });
        $query->join('SB1010 AS P', function($join){
            $join->on('I.C6_FILIAL', 'P.B1_FILIAL');
            $join->on('I.C6_PRODUTO', 'P.B1_COD');
        });
        $query->join('SA1010 AS C', function($join){
            $join->on('C5_CLIENTE', 'C.A1_COD');
            $join->on('C5_LOJACLI', 'C.A1_LOJA');
        });
        $query->select('SC5010.R_E_C_N_O_ AS RECNO_PEDIDO','P.R_E_C_N_O_ AS RECNO_PROD', 'C.R_E_C_N_O_ AS RECNO_CLI');
        $info = $query->get();
        foreach ($info as $reg) {
            array_push($recno_produtos, $reg->RECNO_PROD);
            array_push($recno_pedidos, $reg->RECNO_PEDIDO);
            array_push($recno_clientes, $reg->RECNO_CLI);
        }
        $interacoes = InteracaoPendContrato::where('recno_contrato', $recno_contrato)
            ->orWhereIn('recno_produto', array_unique($recno_produtos))
            ->orWhereIn('recno_pedido', array_unique($recno_pedidos))
            ->orWhereIn('recno_cliente', array_unique($recno_clientes))
            ->with('usuario')
            ->get();
        return $interacoes;
    }

    public function scopeFiltraVigencia($query, $value, $op) {
        $query->whereRaw("IIF(GETDATE() <= CAST(CN9_DTFIM AS DATE), 'VIGENTE','ENCERRADO') $op '$value'");
    }
}