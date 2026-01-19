<?php

namespace App\Models\SAC;

use DB;

use App\Models\KeepModel;
use App\Models\TabelaGenerica;
use App\Models\Usuario;
use App\Models\Protheus\SA1;
use App\Models\Protheus\SU5;
use App\Models\Protheus\SB1;
use App\Models\Protheus\SFT;
use App\Models\Tarefa;

class ChamadoSac extends KeepModel {
    protected $fillable = [ 'idusuario','idresponsavel','recno_sa1','recno_su5','status','idmotivo','idocorrido','idorigem','relato','idsolucao','vlr_devolucao','vlr_frete','vlr_tx_bancarias','recno_sa2','recno_sa4','notasfiscais',
                            'data_reabertura','origem_problema', 'nf_devolucao','vlr_origem','data_encerramento','recno_sb1','produto','vlr_reembolso','idtipo','idprioridade','vlr_itens','vlr_frete_cliente','created_at'];
    protected $guarded = ['idsac'];
    protected $table = 'sac_chamados';
    protected $primaryKey = 'idsac';
    protected $appends = ['labels'];
    protected $filtros = [ 'usuario.nome', 'cliente.A1_NOME', 'contato.U5_CONTAT', 'cliente.A1_COD', 'usuario.setor'];

    public function usuario() {
        return $this->belongsTo(Usuario::class, 'idusuario', 'idusuario');
    }

    public function cliente() {
        return $this->belongsTo(SA1::class, 'recno_sa1', 'R_E_C_N_O_');
    }

    public function contato() {
        return $this->belongsTo(SU5::class, 'recno_su5', 'R_E_C_N_O_');
    }

    public function interacoes() {
        return $this->hasMany(InteracaoSac::class, 'idsac', 'idsac');
    }

    public function ocorrido_obj() {
        return $this->belongsTo(TabelaGenerica::class, 'idocorrido', 'id')->where('tabela', 'T3');
    }

    public function motivo_obj() {
        return $this->belongsTo(TabelaGenerica::class, 'idmotivo', 'id')->where('tabela', 'T2');
    }

    public function origem_obj() {
        return $this->belongsTo(TabelaGenerica::class, 'idorigem', 'id')->where('tabela', 'T1');
    }

    public function solucao_obj() {
        return $this->belongsTo(TabelaGenerica::class, 'idsolucao', 'id')->where('tabela', 'T4');
    }

    public function tipo_obj() {
        return $this->belongsTo(TabelaGenerica::class, 'idtipo', 'id')->where('tabela', 'T16');
    }

    public function prioridade_obj() {
        return $this->belongsTo(TabelaGenerica::class, 'idprioridade', 'id')->where('tabela', 'T17');
    }

    public function produto_protheus() {
        return $this->belongsTo(SB1::class, 'recno_sb1', 'R_E_C_N_O_');
    }

    public function tarefas() {
        return $this->hasMany(Tarefa::class, 'idorigem', 'idsac');
    }

    public function itens() {
        return $this->hasMany(ItemChamadoSac::class, 'idsac');
    }

    public function getLabelsAttribute(){
        $ocorrido = @$this->ocorrido_obj->valor;
        $motivo = @$this->motivo_obj->valor;
        $origem = @$this->origem_obj->valor;
        $solucao = @$this->solucao_obj->valor;
        $tipo = @$this->tipo_obj->valor;
        $prioridade = @$this->prioridade_obj->valor;

        $returns = [
            'ocorrido' => $ocorrido,
            'motivo' => $motivo,
            'origem' => $origem,
            'solucao' => $solucao,
            'tipo' => $tipo,
            'prioridade' => $prioridade
        ];
        return $returns;
    }

    public function getMotivoAttribute($value) {
        return intval($value);
    }

    public function getDescricaoAttribute($value) {
        return intval($value);
    }

    public function getOrigemAttribute($value) {
        return intval($value);
    }

    public function getOrigemProblemaAttribute($value) {
        return intval($value);
    }

    public function getSolucaoAttribute($value) {
        return intval($value);
    }

    public function getNfDevolucaoAttribute($value) {
        return explode(',', $value);
    }

    public function setNfDevolucaoAttribute($value) {
        $this->attributes['nf_devolucao'] = is_array($value) ? implode(',', $value) : $value;
    }

    public function scopeDevolucoes($query) {
        $subQuery = DB::table(config('database.connections.protheus.database') . '.dbo.SFT010')->where(['FT_TIPO' => 'D', 'FT_TIPOMOV' => 'E'])->select('FT_FILIAL','FT_NFISCAL','FT_NFORI','FT_TIPO','FT_EMISSAO', DB::raw('SUM(FT_VALCONT) VLRCONT'))->groupBy('FT_FILIAL','FT_NFISCAL','FT_NFORI','FT_TIPO','FT_EMISSAO');
        $query->joinsUB($subQuery, 'dev', function($join) {
            $join->on('nf_devolucao', 'dev.FT_NFISCAL');
        });
    }

}

