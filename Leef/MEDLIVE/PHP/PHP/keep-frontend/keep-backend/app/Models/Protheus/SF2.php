<?php
/**
 * Notas de Saida
 */

namespace App\Models\Protheus;

use Illuminate\Support\Facades\Http;
use Storage;
use Spatie\ArrayToXml\ArrayToXml;
use Carbon\Carbon;

use App\Models\Parametro;

class SF2 extends Protheus {
    protected $fillable = [ 'F2_DOC','F2_SERIE','F2_CLIENTE','F2_LOJA','F2_COND','F2_DUPL','F2_EMISSAO','F2_EST','F2_FRETE','F2_SEGURO','F2_ICMFRET','F2_TIPOCLI','F2_VALBRUT','F2_VALICM',
                            'F2_BASEICM','F2_VALIPI','F2_BASEIPI','F2_VALMERC','F2_NFORI','F2_DESCONT','F2_SERIORI','F2_TIPO','F2_ESPECI1','F2_ESPECI2','F2_ESPECI3','F2_ESPECI4','F2_VOLUME1',
                            'F2_VOLUME2','F2_VOLUME3','F2_VOLUME4','F2_ICMSRET','F2_PLIQUI','F2_PBRUTO','F2_TRANSP','F2_REDESP','F2_VEND1','F2_VEND2','F2_VEND3','F2_VEND4','F2_VEND5','F2_OK',
                            'F2_FIMP','F2_DTLANC','F2_DTREAJ','F2_REAJUST','F2_DTBASE0','F2_FATORB0','F2_DTBASE1','F2_FATORB1','F2_VARIAC','F2_FILIAL','F2_BASEISS','F2_VALISS','F2_VALFAT',
                            'F2_CONTSOC','F2_BRICMS','F2_FRETAUT','F2_ICMAUTO','F2_DESPESA','F2_NEXTSER','F2_NEXTDOC','F2_ESPECIE','F2_PDV','F2_MAPA','F2_ECF','F2_PREFIXO','F2_BASIMP1',
                            'F2_BASIMP2','F2_BASIMP3','F2_BASIMP4','F2_BASIMP5','F2_BASIMP6','F2_VALIMP1','F2_VALIMP2','F2_VALIMP3','F2_VALIMP4','F2_VALIMP5','F2_VALIMP6','F2_ORDPAGO',
                            'F2_NFCUPOM','F2_VALINSS','F2_HORA','F2_MOEDA','F2_REGIAO','F2_VALCSLL','F2_VALCOFI','F2_VALPIS','F2_LOTE','F2_TXMOEDA','F2_CLEOK','F2_CHVCLE','F2_IDCLE',
                            'F2_VALIRRF','F2_CARGA','F2_RECFAUT','F2_SEQCAR','F2_BASEINS','F2_PEDPEND','F2_DESCCAB','F2_DTENTR','F2_FORMUL','F2_TIPODOC','F2_NFEACRS','F2_TIPOREM',
                            'F2_SEQENT','F2_ICMSDIF','F2_VALACRS','F2_RECISS','F2_TIPORET','F2_VALCF3','F2_BASECF3','F2_VALPS3','F2_BASEPS3','F2_BASEIRR','F2_ESTCRED','F2_VALTST',
                            'F2_FILDEST','F2_EMINFE','F2_BASPIS','F2_CGCCLI','F2_FLAGDEV','F2_DIACTB','F2_NODIA','F2_HAWB','F2_VEICUL2','F2_VEICUL1','F2_ORDSEP','F2_TPFRETE',
                            'F2_CREDNFE','F2_CHVNFE','F2_HORNFE','F2_CODNFE','F2_RECOPI','F2_BSREIN','F2_FORMDES','F2_NUMORC','F2_NFELETR','F2_BASEINA','F2_VALFAC','F2_VALFET',
                            'F2_VALINA','F2_IDSA1','F2_IDSA2','F2_IDSED','F2_DTDIGIT','F2_PREFORI','F2_BASCOFI','F2_BASCSLL','F2_VLR_FRT','F2_VALFDS','F2_LOJENT','F2_CLIENT',
                            'F2_BASETST','F2_NFICMST','F2_REFMOED','F2_REFTAXA','F2_VEICUL3','F2_BASEFUN','F2_VLSENAR','F2_LOJADES','F2_VREINT','F2_FORDES','F2_DTTXREF','F2_TXREF',
                            'F2_NTFECP','F2_SERSUBS','F2_NFSUBST','F2_DESCZFR','F2_VALFAB','F2_CODRGS','F2_DAUTNFE','F2_EVENFLG','F2_FLAGRGS','F2_HAUTNFE','F2_IDCCE','F2_IDRGS',
                            'F2_IDRECOP','F2_TOTIMP','F2_TIPIMP','F2_TOTFED','F2_TOTEST','F2_TOTMUN','F2_MENNOTA','F2_VLCPM','F2_BASECPM','F2_VALFMP','F2_BASEFMP','F2_VALFMD','F2_TPNFEXP',
                            'F2_SERMDF','F2_NUMMDF','F2_PLACA','F2_UFPLACA','F2_BASIMP7','F2_VALIMP7','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','F2_CARGATR','F2_GNRFECP','F2_GNRDIF','F2_MFPROC',
                            'F2_DTESERV','F2_VALFUND','F2_VALIMA','F2_VALFASE','F2_MDTCARG','F2_MHRCARG','F2_CLIRET','F2_LOJARET','F2_STATUS','F2_TPCOMPL','F2_LTRAN','F2_SERSAT','F2_CNO',
                            'F2_SDOCSUB','F2_SDOCMAN','F2_SDOCORI','F2_SDOCMDF','F2_SDOCNXT','F2_SDOC','F2_BSFCCMP','F2_BASFECP','F2_BSFCPST','F2_ESTPRES','F2_MUNPRES','F2_FRTCFOP','F2_PAFMD5',
                            'F2_CMUNOR','F2_CMUNDE','F2_UFORIG','F2_UFDEST','F2_IDNF','F2_CLIREM','F2_LOJAREM' ];
    protected $table = 'SF2010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $datesCustom = ['F2_EMISSAO'];
    public $timestamps = false;

    public function vendedor() {
        return $this->belongsTo(SA3::class, ['F2_VEND1'],['A3_COD']);
    }

    public function danfe() {
        return $this->belongsTo(SPED050::class, ['F2_CHVNFE'], ['DOC_CHV']);
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, ['F2_CLIENTE','F2_LOJA'], ['A1_COD','A1_LOJA']);
    }

    public function transportadora() {
        return $this->belongsTo(SA4::class, ['F2_TRANSP'],['A4_COD']);
    }

    public function itens() {
        return $this->hasMany(SD2::class, ['D2_FILIAL','D2_DOC','D2_SERIE','D2_CLIENTE','D2_LOJA'],['F2_FILIAL','F2_DOC','F2_SERIE','F2_CLIENTE','F2_LOJA']);
    }

    /**
     * Recebe como parametro um numero de NF e realiza a impressao de DANFE/Boleto via Protheus
     */
    public static function imprimirDanfe($nota) {
        if ($sf2 = SF2::where(['F2_FILIAL' => '0101', 'F2_DOC' => $nota, 'F2_SERIE' => '1'])->first()) {
            $response = Http::post(config('protheus.webservice.rest.impressaodanfe'), [ 
                'FILIAL' => $sf2->F2_FILIAL,
                'EMPRESA' => '01',
                "SERIE" => $sf2->F2_SERIE,
                "NF" => $sf2->F2_DOC
            ])->json();
            
        }
    }

    /**
     * Função que encaminha o XML da Nota para impressão de etiquetas da São Miguel
     */
    public static function imprimirSaoMiguel($nota) {
        if ($sf2 = SF2::where(['F2_FILIAL' => '0101', 'F2_DOC' => $nota, 'F2_SERIE' => '1'])->first()) {
            //Busca parametro conteno o caminho da pasta
            $parametro = Parametro::getParametro('etiquetas_sao_miguel');

            $xml = simplexml_load_string($sf2->danfe->XML_SIG);
            $json = json_encode($xml);
            $arrayNf = json_decode($json,TRUE);

            $xml = simplexml_load_string($sf2->danfe->protocolo->XML_PROT);
            $json = json_encode($xml);
            $arrayProt = json_decode($json,TRUE);

            // <nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">

            $xml_nota = array_merge(
                ['_attributes' => ['xmlns' => 'http://www.portalfiscal.inf.br/nfe', 'versao'=>'4.00']], 
                ['NFe' => array_merge(['_attributes' => ['xmlns' => 'http://www.portalfiscal.inf.br/nfe']], $arrayNf, $arrayProt)]
            );
            $xml_nota = ArrayToXml::convert($xml_nota, 'nfeProc');
            

            Storage::disk('saomiguel')->put("0101_{$sf2->F2_DOC}.xml", $xml_nota);
            return false;
        }
        return true;
    }

    public static function qtdProduto(SB1 $produto, $armazem, $dataini, $datafim = null, $lote = null) {
        if (!$datafim) $datafim = Carbon::now()->format('Ymd');
        $dataini = Carbon::create($dataini)->format('Ymd');
        $datafim = Carbon::create($datafim)->format('Ymd');
        $saidas = SD2::where(['D2_FILIAL' => $produto->B1_FILIAL, 'D2_COD' => $produto->B1_COD, 'D2_LOCAL' => $armazem])->whereBetween('D2_EMISSAO', [$dataini, $datafim]);
        if ($lote) {
            $saidas->where('D2_LOTECTL', $lote);
        }
        $saidas->selectRaw('SUM(D2_QUANT) AS QUANTIDADE');
        $saidas = $saidas->get();
        return intval($saidas[0]->QUANTIDADE);

    }
}