<?php
/**
 * Tabela de Colaboradores
 */
namespace App\Models\Protheus;

use Adldap;
use App\Helpers\PFSenseAPI;

class SRA extends Protheus {
    protected $fillable = [ 'RA_FILIAL','RA_TIPENDE','RA_BITMAP','RA_RESEXT','RA_MAT','RA_CC','RA_PAISEXT','RA_NOME','RA_NOMECMP','RA_ADMISSA','RA_LOGRTP','RA_ITEM','RA_ALTADM',
                            'RA_ALTNOME','RA_CLVL','RA_PIS','RA_MAE','RA_TIPOADM','RA_LOGRDSC','RA_CIC','RA_PAI','RA_DEMISSA','RA_LOGRNUM','RA_ENDEREC','RA_SEXO','RA_OPCAO',
                            'RA_NUMENDE','RA_ALTPIS','RA_ALTOPC','RA_RACACOR','RA_RG','RA_COMPLEM','RA_NASC','RA_BCDPFGT','RA_BAIRRO','RA_ALTNASC','RA_CTDPFGT','RA_DTRGEXP',
                            'RA_ESTADO','RA_ESTCIVI','RA_PERFGTS','RA_RGUF','RA_BCDEPSA','RA_RGORG','RA_CPAISOR','RA_CODMUN','RA_RGEXP','RA_TPCTSAL','RA_MUNICIP','RA_NACIONA',
                            'RA_CTDEPSA','RA_ORGEMRG','RA_COMPLRG','RA_CEP','RA_NACIONC','RA_TPPREVI','RA_NUMCP','RA_SITFOLH','RA_CPOSTAL','RA_SERCP','RA_HRSMES','RA_BRNASEX',
                            'RA_CEPCXPO','RA_UFCP','RA_NATURAL','RA_HRSEMAN','RA_ALTEND','RA_DDDFONE','RA_CODFUNC','RA_DTCPEXP','RA_CODMUNN','RA_TELEFON','RA_ALTCP','RA_MUNNASC',
                            'RA_HABILIT','RA_DDDCELU','RA_SALARIO','RA_APELIDO','RA_NUMCELU','RA_ANTEAUM','RA_GRINRAI','RA_CNHORG','RA_DTEMCNH','RA_EMAIL','RA_DTVCCNH','RA_RESERVI',
                            'RA_TPCONTR','RA_EMAIL2','RA_TITULOE','RA_RECMAIL','RA_DTFIMCT','RA_ZONASEC','RA_TPMAIL','RA_HOPARC','RA_SECAO','RA_DEFIFIS','RA_CLAURES','RA_PERCADT',
                            'RA_BRPDH','RA_SINDICA','RA_TPDEFFI','RA_PORTDEF','RA_CBO','RA_OBSDEFI','RA_ALTCBO','RA_TIPOPGT','RA_CATFUNC','RA_VIEMRAI','RA_CATEG','RA_DEPIR','RA_CATEFD',
                            'RA_DEPSF','RA_VCTOEXP','RA_VCTEXP2','RA_EXAMEDI','RA_DTVTEST','RA_AFASFGT','RA_CHAPA','RA_ASSIST','RA_CONFED','RA_LOCBNF','RA_MENSIND','RA_TNOTRAB','RA_RESCRAI',
                            'RA_MESTRAB','RA_MESESAN','RA_TPJORNA','RA_FTINSAL','RA_INSSSC','RA_CLASSEC','RA_OCORREN','RA_PERCSAT','RA_PGCTSIN','RA_MOLEST','RA_CARGO','RA_CODTIT','RA_COMPSAB',
                            'RA_PROCES','RA_DEPTO','RA_EAPOSEN','RA_NJUD14','RA_FECREI','RA_DEMIANT','RA_TPREINT','RA_ADTPOSE','RA_NRPROC','RA_CESTAB','RA_NRLEIAN','RA_VALEREF','RA_DTEFRET',
                            'RA_VALEALI','RA_DTEFRTN','RA_SEGUROV','RA_PENSALI','RA_PERICUL','RA_INSMIN','RA_INSMED','RA_INSMAX','RA_CODRET','RA_CRACHA','RA_REGRA','RA_SEQTURN','RA_AUTMEI',
                            'RA_SENHA','RA_REGISTR','RA_FICHA','RA_NIVEL','RA_TPRCBT','RA_TCFMSG','RA_DISTSN','RA_BHFOL','RA_ACUMBH','RA_OKTRANS','RA_TABELA','RA_TABNIVE','RA_RNE','RA_TABFAIX',
                            'RA_RNEORG','RA_RNEDEXP','RA_DATCHEG','RA_RECPFNC','RA_ANOCHEG','RA_NUMNATU','RA_DATNATU','RA_CASADBR','RA_FILHOBR','RA_INSSAUT','RA_MSBLQL','RA_POSTO','RA_TIPAMED',
                            'RA_ASMEDIC','RA_DPASSME','RA_TPASODO','RA_CHIDENT','RA_ASODONT','RA_NUMINSC','RA_SERVICO','RA_RHEXP','RA_ADCCONF','RA_ADCTRF','RA_TIPCERT','RA_SERVENT','RA_EMICERT',
                            'RA_CODACER','RA_MATCERT','RA_REGCIVI','RA_LIVCERT','RA_TPLIVRO','RA_FOLCERT','RA_CARCERT','RA_UFCERT','RA_CDMUCER','RA_CODUNIC','RA_NUMEPAS','RA_EMISPAS','RA_UFPAS',
                            'RA_DEMIPAS','RA_DVALPAS','RA_CODPAIS','RA_NUMRIC','RA_EMISRIC','RA_UFRIC','RA_CDMURIC','RA_REGIME','RA_FWIDM','RA_DEXPRIC','RA_DTCAGED','RA_CODIGO','RA_OCEMIS',
                            'RA_OCDTEXP','RA_OCDTVAL','RA_DESCVT','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','RA_DIGAGEN','RA_NSOCIAL','RA_HOJORVA','RA_HRSDIA','RA_ADCPERI','RA_ADCINS','RA_CLASEST',
                            'RA_CATCNH','RA_UFCNH','RA_PRCFCH','RA_PERFCH','RA_ROTFCH','RA_NUPFCH','RA_DESEPS','RA_PLSAUDE','RA_FITIPEN','RA_MATIPEN','RA_TIPOPEN','RA_APOSENT','RA_SUBCARR',
                            'RA_DTNOMEA','RA_DEFETIV','RA_CODCON','RA_ADICEDI','RA_JORNRED','RA_TPSBCOM','RA_DTHREST','RA_TPCUEST','RA_ANOSEME','RA_PERESTU','RA_HABILMT','RA_DTINCON',
                            'RA_CTRLEMA','RA_MATMIG','RA_CTPCD','RA_USRADM','RA_PLAPRE','RA_TIPCTA','RA_KEYLOC','RA_BLOQADM' ];
    protected $table = 'SRA010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    /**
     * Métodos
     */

     /**
      * Bloqueia COlaborador no AD, PFSense e Notifica Bionexo
      */
    public function bloquearColaborador() {
        $retorno = [];
        $retorno['active-directory'] = ($username = $this->bloquearAD()) ? true : false;
        $retorno['pfsense'] = $this->bloquearPFSense($username);
        return $retorno;
    }

     /**
      * Bloqueia usuário no AD e retorna o nome do login em caso de sucesso ou false caso falha
      */
    public function bloquearAD() {
        try {
            $provider = Adldap::connect('default', config('ldap.admin_user'), config('ldap.admin_password'));
            $usuario = $provider->search()->users()->where('mail', strtolower($this->RA_EMAIL))->first();
            if ($usuario->exists) {
                $usuario->setUserAccountControl(514);
                $usuario->save();
                return $usuario->getAccountName();
            }
            return false;
        } catch (\Exception $ex) {
            return false;
        }

    }

    /**
     * Bloquear usuário no PFSense e retorna true ou false
     */
    public function bloquearPFSense($username) {
        $pfsense = new PFSenseAPI([
            'uri' => config('pfsense.url'),
            'apiKey' => config('pfsense.api_key'),
            'apiSecret' => config('pfsense.api_secret')
        ]);
        try {
            $configFile = $pfsense->config_get();
            $usuarios = $configFile['data']['config']['system']['user'];
            foreach ($usuarios as $chave => $usuario) {
                if ($usuario['name'] == $username) {
                    $usuario['disabled'] = '';
                    $patch_system_user = [
                        'system' => [
                            'user' => $usuarios
                        ]
                    ];
                    $patch_system_user['system']['user'][$chave] = $usuario;
                    $r = $pfsense->config_patch($patch_system_user);
                    return $r['message'] == 'ok' ? true : false;
                }
            }
            return false;
        } catch (\Exception $ex) {
            return false;
        }
        return false;
    }
}
