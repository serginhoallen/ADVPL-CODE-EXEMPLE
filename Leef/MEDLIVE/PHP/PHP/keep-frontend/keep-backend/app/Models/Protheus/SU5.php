<?php
/**
 * Contatos Clientes
 */
namespace App\Models\Protheus;

use DB;

class SU5 extends Protheus {
    protected $fillable = [ 'U5_FILIAL','U5_CODCONT','U5_CONTAT','U5_CPF','U5_END','U5_BAIRRO','U5_RG','U5_MUN','U5_OAB','U5_EST','U5_CEP','U5_CODPAIS','U5_DDD','U5_FONE','U5_CELULAR','U5_FAX',
                            'U5_FCOM1','U5_FCOM2','U5_EMAIL','U5_URL','U5_NIVEL','U5_SEXO','U5_NIVER','U5_RENDA','U5_AUTORIZ','U5_CIVIL','U5_CONJUGE','U5_FILHOS','U5_NOMEF','U5_OPERADO',
                            'U5_DIALIG','U5_NDIALIG','U5_HORA1','U5_HORA2','U5_DIAVIS','U5_NDIAVIS','U5_HORAV1','U5_HORAV2','U5_OBS','U5_ATIVO','U5_FUNCAO','U5_GRUPO','U5_DEPTO','U5_STATUS',
                            'U5_CLIENTE','U5_LOJA','U5_PROSPEC','U5_ULTCONT','U5_LOJAPRO','U5_PERIOD','U5_TIPO','U5_IDSITE','U5_CODAGA','U5_AGBRES','U5_AGBCEL','U5_AGBFAX','U5_AGBCOM',
                            'U5_PAIS','U5_TRATA','U5_IDEXC','U5_CHGKEY','U5_CODSA3','D_E_L_E_T_','R_E_C_N_O_','R_E_C_D_E_L_','U5_IDESTN','U5_NVESTN','U5_CONPRI','U5_MSBLQL','U5_CODUSR',
                            'U5_SOLICTE','U5_ENDI','U5_PRIEMP','U5_COMENT','U5_PAPNEG','U5_SETOR' ];
    protected $table = 'SU5010';
    protected $connection = 'protheus';
    protected $primaryKey = 'R_E_C_N_O_';
    public $timestamps = false;
    protected $appends = ['NOMECLI'];

    public function cliente() {
        return $this->belongsTo(SA1::class, ['U5_CLIENTE','U5_LOJA'],['A1_COD','A1_LOJA']);
    }

    public function getNomeCliAttribute() {
        if (!empty($this->U5_CLIENTE) && !empty($this->U5_LOJA)) {
            $cliente = SA1::where(['A1_COD' => $this->U5_CLIENTE, 'A1_LOJA' => $this->U5_LOJA])->first();
            return @$cliente->A1_NOME ?? '';
        }
        return '';
    }

    public static function proxCod() {
        $cod = SU5::withoutGlobalScope('semdeletados')->max('U5_CODCONT');
        $cod++;
        return str_pad($cod, 6, '0', STR_PAD_LEFT);
    }

    public static function criarContato($nome, $telefone, $email, $entidade, $codentidade, $departamento = '', $funcao = '', $lojaentidade = '01', $ddd = '') {
        $contato = null;
        DB::transaction(function () use(&$contato, $nome, $telefone, $email, $entidade, $codentidade, $lojaentidade, $ddd, $departamento, $funcao){
            $ultCodProtheus = SU5::withoutGlobalScope('semdeletados')->max('U5_CODCONT');
            $ultCodProtheus++;
            $obj = [
                'U5_FILIAL' => '01',
                'U5_CODCONT' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT),
                'U5_CONTAT' => substr($nome, 0, 30),
                'U5_DDD' => $ddd,
                'U5_FONE' => $telefone, 
                'U5_EMAIL' => $email,
                'U5_FCOM1' => $telefone,
                'U5_SETOR' => $departamento,
                'U5_NOMEF' => $funcao,
                'U5_MSBLQL' => '2',
                'U5_CODUSR' => '000000',
                'U5_SOLICTE' => '2',
                'U5_ATIVO' => '1',
                'U5_CLIENTE' => $entidade == 'SA1' ? $codentidade : '',
                'U5_LOJA' => $entidade == 'SA1' ? $lojaentidade : '',
                'R_E_C_N_O_' => intval(SU5::withoutGlobalScope('semdeletados')->max('R_E_C_N_O_') + 1)
            ];
            $contato = SU5::withoutEvents(function() use($obj){
                return SU5::create($obj);
            });
            AC8::create([
                'AC8_FILIAL' => '01',
                'AC8_FILENT' => '01',
                'AC8_ENTIDA' => $entidade,
                'AC8_CODENT' => "{$codentidade} {$lojaentidade}",
                'AC8_CODCON' => str_pad($ultCodProtheus, 6, '0', STR_PAD_LEFT)
            ]);
        });
        return $contato->R_E_C_N_O_;
    }
}


