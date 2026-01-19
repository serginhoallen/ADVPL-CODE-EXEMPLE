<?php
/**
 * Tabela de Clientes
 */

namespace App\Models\Protheus;

use DB;
use Carbon\Carbon;

use App\Models\IA\SituacaoCliente;
use App\Models\IA\Cliente;
use App\Models\IA\CotacaoCliente;

class SA1 extends Protheus {
    protected $fillable = [ 'A1_FILIAL','A1_COD','A1_LOJA','A1_PESSOA','A1_NOME','A1_NREDUZ','A1_END','A1_TIPO','A1_ESTADO','A1_COD_MUN','A1_MUN','A1_EST',
                            'A1_BAIRRO','A1_NATUREZ','A1_IBGE','A1_CEP','A1_DDI','A1_DDD','A1_TEL','A1_TELEX','A1_FAX','A1_ENDCOB','A1_PAIS','A1_ENDREC',
                            'A1_ENDENT','A1_TRIBFAV','A1_CONTATO','A1_CGC','A1_PFISICA','A1_INSCR','A1_INSCRM','A1_VEND','A1_COMIS','A1_REGIAO','A1_CONTA',
                            'A1_BCO1','A1_MAGENCI','A1_MCONTA','A1_MSCONTA','A1_BCO2','A1_BCO3','A1_BCO4','A1_BCO5','A1_TRANSP','A1_TPFRET','A1_COND','A1_DESC',
                            'A1_PRIOR','A1_RISCO','A1_LC','A1_VENCLC','A1_CLASSE','A1_LCFIN','A1_MOEDALC','A1_MSALDO','A1_MCOMPRA','A1_METR','A1_PRICOM',
                            'A1_ULTCOM','A1_NROCOM','A1_FORMVIS','A1_TEMVIS','A1_ULTVIS','A1_TMPVIS','A1_CLASVEN','A1_TMPSTD','A1_MENSAGE','A1_SALDUP',
                            'A1_RECISS','A1_NROPAG','A1_SALPEDL','A1_TRANSF','A1_SUFRAMA','A1_ATR','A1_VACUM','A1_SALPED','A1_TITPROT','A1_CHQDEVO','A1_DTULTIT',
                            'A1_MATR','A1_DTULCHQ','A1_MAIDUPL','A1_TABELA','A1_CXPOSTA','A1_INCISS','A1_SALDUPM','A1_PAGATR','A1_ATIVIDA','A1_CARGO1',
                            'A1_CARGO2','A1_CARGO3','A1_RTEC','A1_SUPER','A1_ALIQIR','A1_OBSERV','A1_RG','A1_CALCSUF','A1_DTNASC','A1_SALPEDB','A1_CLIFAT',
                            'A1_GRPTRIB','A1_BAIRROC','A1_CEPC','A1_MUNC','A1_ESTC','A1_CEPE','A1_BAIRROE','A1_MUNE','A1_ESTE','A1_SATIV1','A1_CODLOC',
                            'A1_SATIV2','A1_TPISSRS','A1_TPESSOA','A1_CODPAIS','A1_SATIV3','A1_SATIV4','A1_SATIV5','A1_SATIV6','A1_SATIV7','A1_CODAGE',
                            'A1_SATIV8','A1_CODMARC','A1_COMAGE','A1_TIPCLI','A1_CODMUN','A1_DEST_1','A1_EMAIL','A1_DEST_2','A1_DEST_3','A1_HPAGE','A1_CBO',
                            'A1_OBS','A1_CNAE','A1_CODHIST','A1_CONDPAG','A1_DIASPAG','A1_AGREG','A1_RECINSS','A1_RECCOFI','A1_RECCSLL','A1_RECPIS','A1_TIPPER',
                            'A1_SALFIN','A1_SALFINM','A1_CLICNV','A1_CONTAB','A1_B2B','A1_SITUA','A1_GRPVEN','A1_INSCRUR','A1_MSBLQL','A1_NUMRA','A1_SUBCOD',
                            'A1_CDRDES','A1_BLEMAIL','A1_FILDEB','A1_CODFOR','A1_ABICS','A1_TIPOCLI','A1_LOCCONS','A1_VINCULO','A1_CODMUNE','A1_PERFIL',
                            'A1_DTINIV','A1_DTFIMV','A1_CBAIRRE','A1_HRTRANS','A1_PRF_COD','A1_PRF_OBS','A1_UNIDVEN','A1_TIPPRFL','A1_SIMPLES','A1_PRF_VLD',
                            'A1_REGPB','A1_USADDA','A1_CTARE','A1_FRETISS','A1_CODSIAF','A1_ENDNOT','A1_IPWEB','A1_IDHIST','A1_CEINSS','A1_REGESIM','A1_PERCATM',
                            'A1_INDRET','A1_IRBAX','A1_ABATIMP','A1_CONTRIB','A1_TDA','A1_COMPLEM','A1_ORIGEM','A1_TIMEKEE','A1_RECIRRF','A1_INCULT','A1_FOMEZER',
                            'A1_RECFET','A1_MATFUN','A1_MINIRF','A1_CODFID','A1_SIMPNAC','A1_ALIFIXA','A1_CRDMA','A1_PRSTSER','A1_RFACS','A1_RFABOV','A1_FILTRF',
                            'A1_PERFECP','A1_OUTRMUN','A1_TPDP','A1_TPNFSE','A1_TPJ','A1_IENCONT','A1_ENTID','A1_INOVAUT','A1_RECFMD','A1_OBSCLI','A1_QUALIFY',
                            'A1_NIF','A1_VEND2','A1_COMIS2','A1_XCADAST','A1_DTAFE','A1_MDIAVLT','A1_MMOTCAN','A1_INCLTMG','A1_MMETA','A1_MCODNUT','A1_RFUNDES',
                            'A1_RIMAMT','A1_RFASEMT','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','A1_MJUSBCO','A1_MMAILCO','A1_MTELCOB','A1_MHSUS','A1_MHLEITO',
                            'A1_MHONCO','A1_MHREF','A1_MINATIV','A1_MHPOTEN','A1_MHFATUR','A1_MMONINA','A1_MJUSMON','A1_MNUTRI','A1_MMETAN','A1_MTPCOB',
                            'A1_ZCBREMS','A1_MEMPCMP','A1_MENVCO','A1_MPERCON','A1_MAGRUPA','A1_CRMMTR','A1_MBIONEX','A1_MUMFAT','A1_MNEGOC','A1_DSCREG',
                            'A1_HRCAD','A1_DTCAD','A1_CLIPRI','A1_LOJPRI','A1_CODSEG','A1_TPREG','A1_MSEXP','A1_RESERVE','A1_ENTORI','A1_CODMEMB','A1_CHVCAM',
                            'A1_CODTER','A1_TPMEMB','A1_RESFAT','A1_NVESTN','A1_IMGUMOV','A1_IDESTN','A1_TPCAMP','A1_ORIGCT','A1_USERLGA','A1_USERLGI','A1_HREXPO',
                            'A1_ISSRSLC','A1_MMAILEX','A1_COMPENT','A1_MLTOTAL','A1_MLSUS','A1_MLPART','A1_MLCONV','A1_MPCMAT','A1_MPCMED','A1_MPCNUT','A1_MPCONC',
                            'A1_ESPCC','A1_VNDTMP','A1_VNDTMPI','A1_VNDTMPF','A1_EXIGPDF' ];
    protected $table = 'PROTHEUS11_PRODUCAO.dbo.SA1010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    protected $appends = ['idcliente', 'hasCotacao'];
    protected $filtros = ['vendedor.A3_NOME'];
    protected $scopefilters = ['SITUACAO' => 'filtroSituacao'];
    public $timestamps = false;

    public function notasSaida() {
        return $this->hasMany(SF2::class, ['F2_CLIENTE', 'F2_LOJA'], ['A1_COD', 'A1_LOJA']);
    }

    public function vendedor() {
        return $this->belongsTo(SA3::class, ['A1_VEND'], ['A3_COD']);
    }

    public function getIdClienteAttribute(){
        if($this->A1_COD && $this->A1_LOJA){
            $cliente = Cliente::where(['codigo'=>$this->A1_COD, 'loja'=>$this->A1_LOJA])->first();
            return @$cliente->idcliente;
        }else{
            return null;
        }
    }

    public function getHasCotacaoAttribute(){
        $dados = CotacaoCliente::where(['idcliente'=>$this->idcliente])->first();
        if($dados != null){
            return true;
        }else{
            return false;
        }
    }

    public function getCnpjFormatadoAttribute() {
        if (!empty($this->A1_CGC)) {
            $cgc = $this->A1_CGC;
            return substr($cgc, 0, 2) . '.' . substr($cgc, 2, 3) . '.' . substr($cgc, 5, 3) . '/' . substr($cgc, 8, 4) . '-' . substr($cgc, 12, 3);
        }
        return '';
    }



    /**
     * Métodos
     */

    /**
     * PMC
     */
    public static function pmc($dataini, $datafim, $vendedor = null, $cliente = null, $loja = null) {
        $whereVendedor = '';
        if ($vendedor) {
            $clientes = SA1::where('A1_VEND', $vendedor)->selectRaw('CONCAT(CHAR(39),A1_COD,A1_LOJA,CHAR(39)) AS CLI')->get();
            $whereVendedor = "AND CONCAT(F2_CLIENTE, F2_LOJA) IN ({$clientes->implode('CLI', ',')})";
        }
        $sql = "SELECT
            hist.ANO,
            hist.MES,
            SUM(hist.VALOR) VALOR
        FROM (
            SELECT
                ROUND((E1_VALOR / (SELECT SUM(F2_VALBRUT) FROM SF2010 F2 WHERE F2_LOJA = '01' AND F2_CLIENT = '02383' AND F2_FILIAL = '0101' AND F2.D_E_L_E_T_ = '' AND SUBSTRING(F2.F2_EMISSAO, 1, 6) = SUBSTRING(SF2.F2_EMISSAO, 1, 6) )*(DATEDIFF(day, CAST(F2_EMISSAO AS DATETIME), CAST(E1_VENCTO AS DATETIME) )) ), 4) VALOR ,
                SUBSTRING(F2_EMISSAO, 1, 4) AS ANO,
                SUBSTRING(F2_EMISSAO, 5, 2) AS MES
            FROM SF2010 SF2
            JOIN SE1010 SE1 ON
                F2_DOC = E1_NUM
                AND F2_SERIE = E1_SERIE
                AND F2_FILIAL = E1_FILIAL
            WHERE
                F2_FILIAL = '0101'
                AND SF2.D_E_L_E_T_ = ''
                AND SE1.D_E_L_E_T_ = ''
                AND F2_EMISSAO BETWEEN '{$dataini}' AND '{$datafim}'
                {$whereVendedor}
        ) hist
        GROUP BY hist.ANO, hist.MES
        ORDER BY hist.ANO, hist.MES ";
        return DB::connection('protheus')->select(DB::raw($sql));
    }

    public function scopeSituacao($query, $periodo = null) {
        $databaseKeep = config('database.connections.intranet.database');
        if ($periodo) {
            $d = Carbon::create($periodo);
            $mes = $d->month;
            $ano = $d->year;
        } else {
            $d = Carbon::now();
            $mes = $d->month;
            $ano = $d->year;
        }
        $query->addSelect('u.situacao AS SITUACAO')
        ->leftJoin("{$databaseKeep}.dbo.ia_clientes AS t", function($join){
            $join->on('t.codigo', 'A1_COD');
            $join->on('t.loja', 'A1_LOJA');
        })
        ->leftJoin("{$databaseKeep}.dbo.ia_situacao_clientes_mes AS u", function($join) use ($mes, $ano){
            $join->on('u.idcliente', 't.idcliente');
            $join->on(DB::Raw('MONTH(u.[data])'), DB::raw($mes));
            $join->on(DB::Raw('YEAR(u.[data])'), DB::raw($ano));
        });
    }

    public function scopeVendedorExterno($query) {
        $query->leftJoin('SA3010 AS V', 'V.A3_COD', 'A1_VEND2');
        $query->addSelect('V.A3_NOME as VENDEXT');
    }

    public function scopeFiltroSituacao($query, $value, $op) {
        $databaseKeep = config('database.connections.intranet.database');
        $query->whereRaw("UPPER(u.situacao) $op '$value'");
        if (!in_array('u.situacao AS SITUACAO', $query->getQuery()->columns)) {
            $query->leftJoin("{$databaseKeep}.dbo.ia_clientes AS t", function($join){
                $join->on('t.codigo', 'A1_COD');
                $join->on('t.loja', 'A1_LOJA');
            })->leftJoin("{$databaseKeep}.dbo.ia_situacao_clientes_mes AS u", function($join){
                $join->on('u.idcliente', 't.idcliente');
                $join->on(DB::Raw('MONTH(u.[data])'),  DB::Raw('MONTH(GETDATE())'));
                $join->on(DB::Raw('YEAR(u.[data])'),   DB::Raw('YEAR(GETDATE())'));
            });
        }
    }

}


