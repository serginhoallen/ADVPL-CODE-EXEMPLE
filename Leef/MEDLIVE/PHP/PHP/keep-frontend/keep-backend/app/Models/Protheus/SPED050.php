<?php
/**
 * XMLs de NF
 * 
 * */

namespace App\Models\Protheus;

use NFePHP\DA\NFe\Danfe;
use Spatie\ArrayToXml\ArrayToXml;
use Carbon\Carbon;
use Log;

class SPED050 extends Protheus {
    protected $fillable = [ 'ID_ENT','NFE_ID','DATE_NFE','TIME_NFE','XML_ERP','XML_SIG','XML_SIGCAN','AMBIENTE','MODALIDADE','STATUS',
                            'STATUSCANC','STATUSMAIL','NFE_PROT','DELETEDATE','EMAIL','MODELO','XML_DPEC','CNPJDEST','REG_DPEC','STATUSDPEC',
                            'XML_NSE','NUM_NSE','PRINT_DOC','PED_NFE','PED_DPEC','DATE_ENFE','TIME_ENFE','DATE_GXML','TIME_GXML','RESP_GXML',
                            'CODCONT','MODALCTE','PATHIMPRE','NRVIAS','FRENTVERS','AUT_COLAB','TOTVSCOLAB','TIPO_CANC','CLE_ID','DOC_ID',
                            'DOC_SERIE','DOC_CHV','CNPJREM','IDNEOGRID','STATUSNEO','DESCNEO','DATAENVIO','HORAENVIO','DATACONSUL','HORACONSUL',
                            'NUM_CONSNG','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','XML_TSS','REQ_ID','DT_VALID','VERSAO','LOGID','LOTE',
                            'DESCMAIL' ];
    protected $table = 'SPED050';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function protocolo() {
        return $this->belongsTo(SPED054::class, ['NFE_ID'], ['NFE_ID']);
    }

    public function gerarPDF() {
        $xml = simplexml_load_string($this->XML_ERP);
        $json = json_encode($xml);
        $arrayNf = json_decode($json,TRUE);

        $xml = simplexml_load_string($this->protocolo->XML_PROT);
        $json = json_encode($xml);
        $arrayProt = json_decode($json,TRUE);

        if ($this->STATUS == 6) {
            $arrayProt['nfeProc'] = [
                'cStat' => $this->protocolo->CSTAT_SEFR,
                'nProt' => $this->protocolo->NFE_PROT,
                'dhRecbto' => Carbon::createFromFormat('YmdH:i:s', $this->protocolo->DTREC_SEFR.$this->protocolo->HRREC_SEFR)->toIso8601String(),
                'xMsg' => $this->protocolo->XMOT_SEFR
            ];
        }
        $array = array_merge($arrayNf, $arrayProt);
        $xml = ArrayToXml::convert($array);

        try {
            $danfe = new Danfe($xml);
            $logo = 'data://text/plain;base64,'. base64_encode(file_get_contents(storage_path('imagens/logo.jpg')));
            $danfe->debugMode(false);
            $danfe->creditsIntegratorFooter('Medlive - www.medlive.com.br');
            $pdf = $danfe->render($logo);
            return $pdf;
        } catch (InvalidArgumentException $e) {
            Log::error("Ocorreu um erro durante o processamento :" . $e->getMessage());
            return null;
        }   
    }
}

