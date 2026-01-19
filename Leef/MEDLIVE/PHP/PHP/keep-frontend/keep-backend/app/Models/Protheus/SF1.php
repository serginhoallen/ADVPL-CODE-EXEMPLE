<?php
/**
 * Cabeçalho Notas de Entrada
 */

namespace App\Models\Protheus;

use Carbon\Carbon;
use DB;

class SF1 extends Protheus {
    protected $fillable = [ 'F1_FILIAL','F1_DOC','F1_SERIE','F1_FORNECE','F1_LOJA','F1_COND','F1_DUPL','F1_EMISSAO','F1_EST','F1_FRETE','F1_DESPESA',
                            'F1_BASEICM','F1_VALICM','F1_BASEIPI','F1_VALIPI','F1_VALMERC','F1_VALBRUT','F1_TIPO','F1_DESCONT','F1_DTDIGIT','F1_CPROVA',
                            'F1_NUMTRIB','F1_BRICMS','F1_ICMSRET','F1_BASEFD','F1_DTLANC','F1_OK','F1_ORIGLAN','F1_TX','F1_CONTSOC','F1_IRRF','F1_FORMUL',
                            'F1_NFORIG','F1_SERORIG','F1_ESPECIE','F1_IMPORT','F1_II','F1_REMITO','F1_BASIMP2','F1_BASIMP3','F1_BASIMP4','F1_BASIMP5',
                            'F1_BASIMP6','F1_VALIMP1','F1_VALIMP2','F1_VALIMP3','F1_VALIMP4','F1_VALIMP5','F1_VALIMP6','F1_ORDPAGO','F1_HORA','F1_INSS',
                            'F1_ISS','F1_BASIMP1','F1_HAWB','F1_TIPO_NF','F1_IPI','F1_ICMS','F1_PESOL','F1_FOB_R','F1_SEGURO','F1_CIF','F1_MOEDA',
                            'F1_PREFIXO','F1_STATUS','F1_VALEMB','F1_RECBMTO','F1_CTR_NFC','F1_APROV','F1_TXMOEDA','F1_PEDVEND','F1_TIPODOC','F1_TIPOREM',
                            'F1_GNR','F1_PLACA','F1_VALPIS','F1_VALCOFI','F1_VALCSLL','F1_BASEPS3','F1_VALPS3','F1_BASECF3','F1_VALCF3','F1_NFELETR',
                            'F1_EMINFE','F1_HORNFE','F1_CODNFE','F1_CREDNFE','F1_VNAGREG','F1_NUMRPS','F1_VALIRF','F1_NUMMOV','F1_CHVNFE','F1_RECISS',
                            'F1_FILORIG','F1_NODIA','F1_ESTCRED','F1_DIACTB','F1_NUMRA','F1_BASEINS','F1_VALFDS','F1_TRANSP','F1_PLIQUI','F1_PBRUTO',
                            'F1_ESPECI1','F1_VOLUME1','F1_ESPECI2','F1_VOLUME2','F1_ESPECI3','F1_VOLUME3','F1_ESPECI4','F1_VOLUME4','F1_MENNOTA',
                            'F1_VALFET','F1_VALFAC','F1_VALFAB','F1_FIMP','F1_FORRET','F1_LOJARET','F1_RECOPI','F1_VALPEDG','F1_FORENT','F1_LOJAENT',
                            'F1_LOJAORI','F1_CLIORI','F1_BASEINA','F1_VALINA','F1_ANOAIDF','F1_NUMAIDF','F1_VLSENAR','F1_MENPAD','F1_BASCSLL',
                            'F1_BASCOFI','F1_BASPIS','F1_STATCON','F1_QTDCONF','F1_DOCFOL','F1_VERBAFO','F1_TPFRETE','F1_MSIDENT','F1_BASEFUN',
                            'F1_TPCTE','F1_IDSED','F1_IDSA2','F1_IDSA1','F1_CODRGS','F1_DAUTNFE','F1_EVENFLG','F1_FLAGRGS','F1_HAUTNFE','F1_IDCCE',
                            'F1_IDRGS','F1_IDRECOP','F1_INCISS','F1_ESTPRES','F1_VLCIDE','F1_BASECID','F1_VLCPM','F1_BASECPM','F1_VALFMD','F1_TPNFEXP',
                            'F1_MODAL','F1_VEICUL1','F1_VEICUL2','F1_VEICUL3','F1_SERMDF','F1_NUMMDF','F1_BASIMP7','F1_VALIMP7','F1_VALFMP','F1_BASEFMP',
                            'D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','F1_DTCPISS','F1_CLIDEST','F1_LOJDEST','F1_ESTDES','F1_VALFUND','F1_VALIMA',
                            'F1_VALFASE','F1_DTRECEB','F1_DOCISEN','F1_VERBAIS','F1_ORIGEM','F1_MOTIVO','F1_MOTRET','F1_SIMPNAC','F1_TPCOMPL',
                            'F1_BOMDES','F1_DEVMERC','F1_HISTRET','F1_CODROM','F1_SDOC','F1_SDOCORI','F1_SDOCMAN','F1_UFORITR','F1_UFDESTR','F1_MUORITR',
                            'F1_MUDESTR','F1_MUN','F1_MUND','F1_BFCPANT','F1_VFCPANT','F1_BASFECP','F1_BSFCPST','F1_BSFCCMP','F1_SUBSERI','F1_IDNF' ];
    protected $table = 'PROTHEUS11_PRODUCAO.dbo.SF1010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;


    public function fornecedor() {
        return $this->belongsTo(SA2::class, ['F1_FORNECE','F1_LOJA'], ['A2_COD','A2_LOJA']);
    }

    public function itens() {
        return $this->hasMany(SD1::class, ['D1_FILIAL','D1_DOC','D1_SERIE','D1_FORNECE','D1_LOJA'],['F1_FILIAL','F1_DOC','F1_SERIE','F1_FORNECE','F1_LOJA']);
    }

    public static function qtdProduto(SB1 $produto, $armazem, $dataini, $datafim = null, $lote = null) {
        if (!$datafim) $datafim = Carbon::now()->format('Ymd');
        $entradas = SD1::where(['D1_FILIAL' => $produto->B1_FILIAL, 'D1_COD' => $produto->B1_COD, 'D1_LOCAL' => $armazem])->whereHas('nota', function($q){
            $q->where('F1_STATUS', '<>', '');
        })->whereHas('tes', function($q) {
            $q->where('F4_FILIAL', DB::raw('SUBSTRING(D1_FILIAL, 3, 2)'));
            $q->where('F4_ESTOQUE', 'S');
        })->whereBetween('D1_EMISSAO', [$dataini, $datafim])->selectRaw('SUM(D1_QUANT) AS QUANTIDADE');

        if ($lote) {
            $entradas->where('D1_LOTECTL', $lote);
        }
        $entradas = $entradas->get();
        return intval($entradas[0]->QUANTIDADE);

    }

}
