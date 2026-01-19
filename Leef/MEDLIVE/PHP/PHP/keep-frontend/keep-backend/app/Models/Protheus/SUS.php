<?php
/**
 * Prospects
 */

namespace App\Models\Protheus;

use DB;

use App\Models\Datasus\EstabelecimentoComplementar;

class SUS extends Protheus {
    protected $fillable = [ 'US_FILIAL','US_COD','US_LOJA','US_NOME','US_NREDUZ','US_TIPO','US_END','US_MUN','US_BAIRRO','US_CEP','US_EST','US_DDI','US_DDD','US_TEL',
                            'US_FAX','US_EMAIL','US_URL','US_ULTVIS','US_CODHIST','US_VEND','US_CGC','US_INSCR','US_SATIV','US_SATIV2','US_SATIV3','US_SATIV4','US_SATIV5',
                            'US_SATIV6','US_SATIV7','US_SATIV8','US_ORIGEM','US_STATUS','US_CODCLI','US_LOJACLI','US_DTCONV','US_ALIQIR','US_GRPTRIB','US_NATUREZ',
                            'US_RECCOFI','US_RECCSLL','US_RECISS','US_RECINSS','US_RECPIS','US_SUFRAMA','US_TPESSOA','US_TRASLA','US_CONTRIB','US_CNAE','US_FORMULA',
                            'US_FATANU','US_QTFUNC','US_PAIS','US_MIDIA','US_LC','US_VENCLC','US_MOEDALC','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','US_PESSOA',
                            'US_COD_MUN','US_REGIAO','US_DSCREG','US_DTCAD','US_HRCAD','US_HRCONV','US_ENTORI','US_OBS','US_IMGUMOV','US_IDESTN','US_NVESTN','US_MSBLQL',
                            'US_TPCAMP','US_CHVCAM','US_CODSEG','US_SETPUBL','US_CODTER','US_CODDESQ','US_TPMEMB','US_OBSDESQ','US_CODMEMB','US_USRDESQ','US_DTDESQ',
                            'US_DTREATV','US_PROPRI','US_CGCMAN','US_IDKEEP' ];
    protected $table = 'SUS010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;

    public function setUSNOMEAttribute($value) {
        $this->attributes['US_NOME'] = substr($value, 0, 100);
    }

    public function leitos() {
        return $this->hasMany(EstabelecimentoComplementar::class, 'idestabelecimento', 'US_IDKEEP');
    }

    public static function proxCod() {
        $cod = SUS::withoutGlobalScope('semdeletados')->max('US_COD');
        $cod++;
        return str_pad($cod, 6, '0', STR_PAD_LEFT);
    }

    public function scopeResumoLeitos($query) {
        $databaseKeep = config('database.connections.intranet.database');
        $subQuery = DB::table("{$databaseKeep}.dbo.datasus_estabelecimentos AS E")
            ->join("{$databaseKeep}.dbo.datasus_estabelecimentos_complementares AS C", "C.idestabelecimento", "E.idestabelecimento")
            ->join("{$databaseKeep}.dbo.datasus_mantenedoras AS M", "E.cnpj_mantedora", "M.cnpj")
            ->select('E.cnpj_mantedora', 'C.qtd_sus', 'C.qtd_existente');
        
        $query->leftJoin('KEEP_MEDLIVE.dbo.datasus_estabelecimentos_complementares AS C', 'C.idestabelecimento', 'SUS010.US_IDKEEP');
        $query->leftJoinSub($subQuery, 'T', function($join) {
            $join->on('T.cnpj_mantedora', 'SUS010.US_CGCMAN');
        });
        
        $query->groupBy($query->getQuery()->columns);
        
        $query->selectRaw("COALESCE(IIF(US_CGCMAN <> '', SUM(T.qtd_sus), SUM(C.qtd_sus)), 0) AS LEITOS_SUS");
        $query->selectRaw("COALESCE(IIF(US_CGCMAN <> '', SUM(T.qtd_existente), SUM(C.qtd_existente)), 0) AS LEITOS_TOTAL");
        $query->selectRaw("COALESCE(IIF(US_CGCMAN <> '', SUM(T.qtd_existente), SUM(C.qtd_existente)), 0) - COALESCE(IIF(US_CGCMAN <> '', SUM(T.qtd_sus), SUM(C.qtd_sus)), 0) AS LEITOS_PAR");
    }

    public function scopeSomenteEspecialidade($query, $filtro) {
        $query->whereHas('leitos.tipoLeito.especialidade', function($t) use ($filtro){
            $t->whereIn('datasus_especialidades.idespecialidade', $filtro);
        });
    }
}