<?php
/**
 * Tabela de Produtos
 */
namespace App\Models\Protheus;

use DB;
use Carbon\Carbon;

use App\Models\EspecialidadeXProduto;

class SB1 extends Protheus {
    protected $fillable = [ 'B1_ADMIN','B1_AFABOV','B1_AFACS','B1_AFAMAD','B1_AFASEMT','B1_AFETHAB','B1_AFUNDES','B1_AGREGCU','B1_AIMAMT','B1_AJUDIF','B1_ALADI','B1_ALFECOP','B1_ALFECRN',
                            'B1_ALFECST','B1_ALFUMAC','B1_ALIQISS','B1_ALTER','B1_ANUENTE','B1_APROPRI','B1_ATIVO','B1_ATRIB1','B1_ATRIB2','B1_ATRIB3','B1_BALANCA','B1_BASE','B1_BASE2','B1_BASE3',
                            'B1_BITMAP','B1_CALCFET','B1_CARGAE','B1_CC','B1_CCCUSTO','B1_CEST','B1_CFEM','B1_CFEMA','B1_CFEMS','B1_CHASSI','B1_CLASFIS','B1_CLASSE','B1_CLASSVE','B1_CLVL',
                            'B1_CNAE','B1_CNATREC','B1_COD','B1_CODANT','B1_CODBAR','B1_CODEMB','B1_CODFAB','B1_CODGTIN','B1_CODISS','B1_CODITE','B1_CODLAN','B1_CODNOR','B1_CODOBS','B1_CODPROC',
                            'B1_CODQAD','B1_COEFDCR','B1_COFINS','B1_COLOR','B1_COMIS','B1_CONINI','B1_CONTA','B1_CONTCQP','B1_CONTRAT','B1_CONTSOC','B1_CONV','B1_CORPRI','B1_CORSEC','B1_CPOTENC',
                            'B1_CRDEST','B1_CRDPRES','B1_CRICMS','B1_CRICMST','B1_CRNFLG','B1_CSLL','B1_CUSTD','B1_DATASUB','B1_DATREF','B1_DCI','B1_DCR','B1_DCRE','B1_DCRII','B1_DESBSE2',
                            'B1_DESBSE3','B1_DESC','B1_DESC_GI','B1_DESC_I','B1_DESC_P','B1_DESCSCL','B1_DESPIMP','B1_DIFCNAE','B1_DTCORTE','B1_DTFIMNT','B1_DTREFP1','B1_EDICAO','B1_EDICONV',
                            'B1_EDIUM','B1_EMAX','B1_EMIN','B1_ENVOBR','B1_ESCRIPI','B1_ESPECIE','B1_ESPECIF','B1_ESTFOR','B1_ESTRORI','B1_ESTSEG','B1_ETIQ','B1_EX_NBM','B1_EX_NCM','B1_FABRIC',
                            'B1_FAIXAS','B1_FAMILIA','B1_FANTASM','B1_FATOR','B1_FATOR3M','B1_FECOP','B1_FECP','B1_FECPBA','B1_FETHAB','B1_FILIAL','B1_FLAGSUG','B1_FORAEST','B1_FORMLOT',
                            'B1_FORPRZ','B1_FPCOD','B1_FRACPER','B1_FRETISS','B1_FUSTF','B1_GARANT','B1_GCCUSTO','B1_GDODIF','B1_GRADE','B1_GRPCST','B1_GRPNATR','B1_GRPTI','B1_GRTRIB','B1_GRUDES',
                            'B1_GRUPCOM','B1_GRUPO','B1_HREXPO','B1_IAT','B1_IDHIST','B1_IMPNCM','B1_IMPORT','B1_IMPZFRC','B1_INSS','B1_INT_ICM','B1_INTEG','B1_IPI','B1_IPPT','B1_IRRF','B1_ISBN',
                            'B1_ITEMCC','B1_IVAAJU','B1_LE','B1_LINGUA','B1_LM','B1_LOCALIZ','B1_LOCPAD','B1_LOJFAB','B1_LOJPROC','B1_LOTESBP','B1_LOTVEN','B1_MARKUP','B1_MAT_PRI',
                            'B1_MBASE','B1_MBIOMP','B1_MCLASSE','B1_MCODATC','B1_MCODF','B1_MCONTRO','B1_MCUSOP2','B1_MCUSTD','B1_MDESCCL','B1_MDESCGE','B1_MDESGPT','B1_MDTVLD','B1_MENSAG',
                            'B1_MEPLES','B1_MEXPORT','B1_MFABR','B1_MFABRI2','B1_MFFARM','B1_MFORTE','B1_MFPRECO','B1_MGGREM','B1_MIDIA','B1_MODELO','B1_MONO','B1_MORIGEM','B1_MPCUSOP',
                            'B1_MPORT','B1_MPOTENC','B1_MPRCMIN','B1_MPRESUM','B1_MPRPUB','B1_MPUBLIC','B1_MREGANV','B1_MRP','B1_MSBLQL','B1_MSELLOU','B1_MSEXP','B1_MSUBCLA','B1_MTBF',
                            'B1_MTISS','B1_MTTR','B1_MULTPRC','B1_MVALIDA','B1_NALNCCA','B1_NALSH','B1_NICONE','B1_NOTAMIN','B1_NROPAG','B1_NUMCOP','B1_NUMCQPR','B1_OBSISBN','B1_OK','B1_OPC',
                            'B1_OPERPAD','B1_ORIGEM','B1_PAFMD5','B1_PARCEI','B1_PAUTFET','B1_PCOFINS','B1_PCSLL','B1_PE','B1_PERGART','B1_PERINV','B1_PESBRU','B1_PESO','B1_PICM','B1_PICMENT',
                            'B1_PICMRET','B1_PIS','B1_PMACNUT','B1_PMICNUT','B1_PORCPRL','B1_POSIPI','B1_POTENCI','B1_PPIS','B1_PR43080','B1_PRDORI','B1_PRFDSUL','B1_PRINCMG','B1_PRN944I',
                            'B1_PROC','B1_PRODPAI','B1_PRODREC','B1_PRODSBP','B1_PRV1','B1_PRVALID','B1_QB','B1_QBP','B1_QE','B1_QTDACUM','B1_QTDINIC','B1_QTDSER','B1_QTMIDIA','B1_QUADPRO',
                            'B1_QUALIFY','B1_RASTRO','B1_REDCOF','B1_REDINSS','B1_REDIRRF','B1_REDPIS','B1_REFBAS','B1_REGESIM','B1_REGMS','B1_REGRISS','B1_REGSEQ','B1_REQUIS','B1_RETOPER',
                            'B1_REVATU','B1_RICM65','B1_RPRODEP','B1_RSATIVO','B1_SEGUM','B1_SELO','B1_SELOEN','B1_SERIE','B1_SETOR','B1_SITPROD','B1_SITTRIB','B1_SOLICIT','B1_TAB_IPI','B1_TALLA',
                            'B1_TE','B1_TECLA','B1_TERUM','B1_TFETHAB','B1_TIPCAR','B1_TIPCONV','B1_TIPE','B1_TIPO','B1_TIPOBN','B1_TIPOCQ','B1_TIPODEC','B1_TIPVEC','B1_TITORIG','B1_TNATREC',
                            'B1_TOLER','B1_TPCV3M','B1_TPDP','B1_TPPROD','B1_TPREG','B1_TRIBMUN','B1_TRSGEN','B1_TS','B1_UCALSTD','B1_UCOM','B1_UM','B1_UMOEC','B1_UND3M','B1_UPRC','B1_UREV',
                            'B1_USAFEFO','B1_USERLGA','B1_USERLGI','B1_UVLRC','B1_VALEPRE','B1_VEREAN','B1_VIGENC','B1_VLCIF','B1_VLR_COF','B1_VLR_ICM','B1_VLR_IPI','B1_VLR_PIS','B1_VLREFUS',
                            'B1_VLRSELO','B1_XIMS','D_E_L_E_T_','R_E_C_D_E_L_','R_E_C_N_O_','B1_VERFIS','B1_VERFAR' ];
    protected $table = 'SB1010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function fabricante() {
        return $this->belongsTo(SA2::class, 'B1_MCODF', 'A2_COD');
    }

    public function classe() {
        return $this->belongsTo(SZ4::class, 'B1_MCLASSE', 'Z4_CODIGO');
    }

    public function subclasse() {
        return $this->belongsTo(SZ5::class, 'B1_MSUBCLA', 'Z5_CODIGO');
    }

    public function demandas() {
        return $this->hasMany(SB2::class, ['B2_FILIAL', 'B2_COD'], ['B1_FILIAL', 'B1_COD']);
    }

    public function getSaldoAttribute() {
        $d = $this->demandas->firstWhere('B2_LOCAL', '01');
        return floatval(@$d->B2_QATU);
    }
    public function setB1CODGTINAttribute($value) {
        $this->attributes['B1_CODGTIN'] = strval($value);
    }

    public function scopePF18($query) {
        $query->selectRaw('COALESCE((SELECT TOP 1 ZA_VALPF FROM SZA010 WHERE ZA_EAN = B1_CODGTIN AND ZA_PERCENT = 18), 0) / IIF(B1_EDICONV > 0, B1_EDICONV, 1) AS VALPF18');
    }

    public function scopePF175($query) {
        $query->selectRaw('COALESCE((SELECT TOP 1 ZA_VALPF FROM SZA010 WHERE ZA_EAN = B1_CODGTIN AND ZA_PERCENT = 17.5), 0) / IIF(B1_EDICONV > 0, B1_EDICONV, 1) AS VALPF175');
    }

    public function scopeComplemento($query) {
        $query->join('F2Q010', function($join){
            $join->on('F2Q_FILIAL', DB::raw('SUBSTRING(B1_FILIAL, 3, 2)'));
            $join->on('F2Q_PRODUT', 'B1_COD');
        });
        $query->addSelect('F2Q_CODANV','F2Q_MOTISE','F2Q_REFANV','F2Q_PMXANV','F2Q_TIPANV');
    }

    public function scopeUltimaCompra($query) {
        $subquery = DB::connection('protheus')
            ->table('SD1010 AS E')
            ->select( 'E.D1_COD','E.D1_FILIAL','E.D1_VALIPI','E.D1_QUANT','E.D1_PICM','E.D1_ALQPIS','E.D1_ALQCOF','T.F4_BASEICM',
                      'E.D1_ICMSRET','E.D1_ALQIMP6','E.D1_ALQIMP5')
            ->selectRaw('ROW_NUMBER() OVER (PARTITION BY E.D1_COD ORDER BY E.D1_DTDIGIT DESC, E.R_E_C_N_O_ DESC) as ROWNUM')
            ->selectRaw('(E.D1_TOTAL - E.D1_VALDESC)/E.D1_QUANT as D1_VUNIT')
            ->join('SF1010 AS EC', function($join){
                $join->on('EC.F1_FILIAL', 'E.D1_FILIAL');
                $join->on('EC.F1_DOC', 'E.D1_DOC'); 
                $join->on('EC.F1_SERIE', 'E.D1_SERIE');
            })
            ->join('SF4010 AS T', function($join){
                $join->on('T.F4_FILIAL', DB::raw('SUBSTRING(E.D1_FILIAL, 3, 2)'));
                $join->on('E.D1_TES', 'T.F4_CODIGO'); 
                $join->on('T.F4_TIPO', DB::raw("'E'"));
                $join->on('T.D_E_L_E_T_', '<>', DB::raw("'*'"));
            })
            ->where('E.D_E_L_E_T_', '<>', DB::raw("'*'"))
            ->where('E.D1_TIPO', DB::raw("'N'"))
            ->where('E.D1_QUANT', '<>', 0)
            ->where('EC.F1_STATUS', DB::raw("'A'"))
            ->where('T.F4_DUPLIC', DB::raw("'S'"));
        $query->joinSub($subquery, 'SD1', function($join){
            $join->on('SD1.D1_FILIAL', 'B1_FILIAL');
            $join->on('SD1.D1_COD', 'B1_COD');
            $join->on('SD1.ROWNUM', DB::raw(1));
        });
    }

    public function alternativos(SB1 $sb1) {
        $query = SB1::select('B1_COD','B1_DESC','B8_SALDO AS DISPONIVEL', 'B8_QACLASS AS ENDERECAR', 'D1_VUNIT AS VLRULTCOMPRA', 'B8_LOTECTL AS LOTE', 'B8_DTVALID AS VALIDADE');
        $query->join('SB2010', function($join) {
            $join->on('B2_COD', 'B1_COD')
                ->on('B2_FILIAL', 'B1_FILIAL')
                ->on('SB2010.D_E_L_E_T_', '<>', DB::raw("'*'"))
                ->on('B2_LOCAL', DB::raw("'01'"));
        });
        $query->join('SB8010', function($join) {
            $join->on(['B8_FILIAL' => 'B2_FILIAL', 'B8_PRODUTO' => 'B2_COD', 'B8_LOCAL' => 'B2_LOCAL']);
        });
        $query->leftJoin('TOTVSBI.dbo.eis_ultima_entrada AS ultEnt', function($join){
            $join->on('ultEnt.D1_COD', 'B1_COD')->on('ultEnt.D1_FILIAL', 'B1_FILIAL')->on('ultEnt.D1_LOCAL', DB::raw("'01'"));
        });
        $query->leftJoin('SD1010', 'SD1010.R_E_C_N_O_', 'ultEnt.R_E_C_N_O_');
        $query->where('B8_SALDO', '>', 0);
        
        $alt = clone $query;
        $alt->where('B1_COD', $sb1->B1_ALTER);
        $alternativos = $alt->get();

        $sim = clone $query;
        $sim->where(function($q) {
            $q->where('B2_QATU', '>', DB::raw(0));
            $q->orWhere('B2_QACLASS', '>', DB::raw(0));
        });
        $sim->where(['B1_MCLASSE' => trim($sb1->B1_MCLASSE), 'B1_MSUBCLA' => trim($sb1->B1_MSUBCLA)]);
        $similares = $sim->get();

        return ['alternativos' => $alternativos, 'similares' => $similares];
    }

    public function scopeEspecialidade($query, $idespecialidade) {
        $recnos = EspecialidadeXProduto::where('idespecialidade', $idespecialidade)->get()->pluck('recno_sb1')->all();
        $query->whereNotIn('SB1010.R_E_C_N_O_', $recnos);
    }

    /**
     * Realiza a conversão de quantidade para integrações utilizando os campos de conversão
     * $inverter: Aplica a regra de forma invertida
     * $quantidade: Quantidade a ser convertida
     */
    public function converterQuantidade(bool $inverter = false, $quantidade) {
        $ret = 0;
        if (!empty($this->B1_UND3M) && !empty($this->B1_UND3M) && !empty($this->B1_UND3M)) {
            if ($this->B1_UND3M != $this->B1_UM) {
                if ($inverter) {
                    $ret = $this->B1_TPCV3M == 'D' ? $quantidade * $this->B1_FATOR3M : $quantidade / $this->B1_FATOR3M;
                } else {
                    $ret = $this->B1_TPCV3M == 'D' ? $quantidade / $this->B1_FATOR3M : $quantidade * $this->B1_FATOR3M;
                }
            } else {
                $ret = $quantidade;
            }
        } else {
            if ($inverter) {
                $ret = $this->B1_TIPCONV == 'D' ? $quantidade / $this->B1_CONV : $quantidade * $this->B1_CONV;
            } else {
                $ret = $this->B1_TIPCONV == 'D' ? $quantidade * $this->B1_CONV : $quantidade / $this->B1_CONV;
            }
        }
        return $ret;
    }

    /**
     * Kardex de produto
     */
    public function montarKarex($data, $local, $lote = null, $datafim = null) {
        $datafim = $datafim ? Carbon::create($datafim)->format('Ymd') : Carbon::now()->format('Ymd');
        if ($lote) {
            $sbj = SBJ::where(['BJ_FILIAL' => $this->B1_FILIAL, 'BJ_COD' => $this->B1_COD, 'BJ_LOCAL' => $local, 'BJ_LOTECTL' => $lote])
                ->whereDate('BJ_DATA', '<=', $data)
                ->orderByDesc('R_E_C_N_O_')
                ->first();
            $saldoIni = $sbj ? floatval($sbj->BJ_QINI) : 0; 
            $dataIni = $sbj ? $sbj->BJ_DATA : $data;
        } else {
            $sb9 = SB9::where(['B9_FILIAL' => $this->B1_FILIAL, 'B9_COD' => $this->B1_COD, 'B9_LOCAL' => $local])
                ->whereDate('B9_DATA', '<=', $data)
                ->orderByDesc('R_E_C_N_O_')
                ->first();
            $saldoIni = $sb9 ? floatval($sb9->B9_QINI) : 0; 
            $dataIni = $sb9 ? $sb9->B9_DATA : $data;
        }
        //Busca movimentações
        $entradas = SD1::where(['D1_FILIAL' => $this->B1_FILIAL, 'D1_COD' => $this->B1_COD, 'D1_LOCAL' => $local])->whereHas('nota', function($q){
            $q->where('F1_STATUS', '<>', '');
        })->whereHas('tes', function($q) {
            $q->where('F4_FILIAL', DB::raw('SUBSTRING(D1_FILIAL, 3, 2)'));
            $q->where('F4_ESTOQUE', 'S');
        })->whereBetween('D1_EMISSAO', [$dataIni, $datafim]);
        $saidas = SD2::where(['D2_FILIAL' => $this->B1_FILIAL, 'D2_COD' => $this->B1_COD, 'D2_LOCAL' => $local])->whereBetween('D2_EMISSAO', [$dataIni, $datafim]);
        $movimentos = SD3::where(['D3_FILIAL' => $this->B1_FILIAL, 'D3_COD' => $this->B1_COD, 'D3_LOCAL' => $local])->whereBetween('D3_EMISSAO', [$dataIni, $datafim]);

        if ($lote) {
            $entradas->where('D1_LOTECTL', $lote);
            $saidas->where('D2_LOTECTL', $lote);
            $movimentos->where('D3_LOTECTL', $lote);
        }
        $entradas = $entradas->get();
        $saidas = $saidas->get();
        $movimentos = $movimentos->get();

        //Monta lista padroniada
        $collection = collect();
        $entradas->each(function($item) use ($collection){
            $collection->push([
                'data' => $item->D1_EMISSAO,
                'quantidade' => intval($item->D1_QUANT),
                'lote' => $item->D1_LOTECTL,
                'operacao' => 'Entrada',
                'documento' => $item->D1_DOC,
                'numseq' => $item->D1_NUMSEQ,
                'custo' => floatval($item->D1_CUSTO),
                'usuario' => '',
                'validade' => $item->D1_DTVALID,
                'hitorico' => '',
                'origem' => 'SD1'
            ]);
        });
        $saidas->each(function($item) use ($collection){
            $collection->push([
                'data' => $item->D2_EMISSAO,
                'quantidade' => intval($item->D2_QUANT * -1),
                'lote' => $item->D2_LOTECTL,
                'operacao' => 'Saida',
                'documento' => $item->D2_DOC,
                'numseq' => $item->D2_NUMSEQ,
                'custo' => floatval($item->D2_CUSTO),
                'usuario' => '',
                'validade' => $item->D2_DTVALID,
                'hitorico' => '',
                'origem' => 'SD2'
            ]);
        });
        $movimentos->each(function($item) use ($collection){
            $collection->push([
                'data' => $item->D3_DTDIGIT == '' ? $item->D3_EMISSAO : $item->D3_DTDIGIT,
                'quantidade' => intval($item->D3_TM > 500 ? $item->D3_QUANT * -1 : $item->D3_QUANT),
                'lote' => $item->D3_LOTECTL,
                'operacao' => $item->D3_TM > 500 ? 'Saída' : 'Entrada',
                'documento' => $item->D3_DOC,
                'numseq' => $item->D3_NUMSEQ,
                'custo' => floatval($item->D3_CUSTO1),
                'usuario' => $item->D3_USUARIO,
                'validade' => $item->D1_DTVALID,
                'hitorico' => $item->D3_MHIST,
                'origem' => 'SD3',
                'tipo' => $item->D3_TM
            ]);
        });
        //
        //Ordena movimentos por data
        $collection = $collection->sortBy('data')->all();

        //Monta Kardex
        $kardex = [];
        array_push($kardex, [
            'data' => $dataIni,
            'quantidade' => $saldoIni,
            'documento' => '',
            'operacao' => 'Saldo Inicial',
            'lote' => $lote,
            'saldo' => $saldoIni
        ]);
        $saldo = $saldoIni;
        foreach ($collection as $item) {
            $saldo += $item['quantidade'];
            $item['saldo'] = $saldo;
            array_push($kardex, $item);
        }

        return $kardex;
    }

    /**
     * Monta query base para relatorio de estoques Protheus/Spark aberto por lote
     */
    public static function montaQueryEstoqueSpark() {
        
    }
}