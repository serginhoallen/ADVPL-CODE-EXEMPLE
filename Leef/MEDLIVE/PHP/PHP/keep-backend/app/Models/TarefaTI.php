<?php

namespace App\Models;

use App\Helpers\BuilderTrait;

class TarefaTI extends KeepModel {
    use BuilderTrait;

    protected $fillable = [ 'idtarefa','prazo','esforco','assunto','idresponsavel','idequipe','idcategoria','idsubcategoria','idprioridade','idorigem','idstatus','idnatureza','grau_prioridade','sequencia','idsetor','aprovacao','avaliacao' ];
    protected $guarded = ['id'];
    protected $table = 'tarefas_ti';
    protected $primaryKey = 'id';
    protected $filtros = [
        'responsavel' => 'responsavel.nome',
        'equipe' => 'equipe.valor',
        'categoria' => 'categoria.valor',
        'subcategoria' => 'subcategoria.valor',
        'prioridade' => 'prioridade.valor',
        'origem' => 'origem.valor',
        'status' => 'status.valor',
        'natureza' => 'natureza.valor',
        'usuario.nome' => 'tarefa.usuario.nome',
        'data_ini' => 'tarefa.data_ini',
        'setor' => 'setor.valor'
    ];

    public function tarefa() {
        return $this->belongsTo(Tarefa::class, 'idtarefa');
    }

    public function arquivos() {
        return $this->hasManyThrough(TarefaArquivo::class, Tarefa::class, 'idtarefa','idtarefa','idtarefa','idtarefa');
    }

    public function responsavel() {
        return $this->belongsTo(Usuario::class, 'idresponsavel', 'idusuario');
    }

    public function equipe() {
        return $this->belongsTo(TabelaGenerica::class, 'idequipe');
    }

    public function categoria() {
        return $this->belongsTo(TabelaGenerica::class, 'idcategoria');
    }

    public function subcategoria() {
        return $this->belongsTo(TabelaGenerica::class, 'idsubcategoria');
    }

    public function setor() {
        return $this->belongsTo(TabelaGenerica::class, 'idsetor');
    }

    public function prioridade() {
        return $this->belongsTo(TabelaGenerica::class, 'idprioridade');
    }

    public function origem() {
        return $this->belongsTo(TabelaGenerica::class, 'idorigem');
    }

    public function status() {
        return $this->belongsTo(TabelaGenerica::class, 'idstatus');
    }

    public function natureza() {
        return $this->belongsTo(TabelaGenerica::class, 'idnatureza');
    }

    public function scopeOrderResponsavel($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'usuarios')) {
            $query->leftJoin('usuarios', 'idresponsavel', 'usuarios.idusuario');
        }
        $query->orderBy('usuarios.' . $campo, $direcao);
    }

    public function scopeOrderEquipe($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idequipe', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }
    
    public function scopeOrderCategoria($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idcategoria', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }

    public function scopeOrderSubCategoria($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idsubcategoria', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }

    public function scopeOrderStatus($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idstatus', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }

    public function scopeOrderPrioridade($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idprioridade', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }

    public function scopeOrderOrigem($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idorigem', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }

    public function scopeOrderNatureza($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idnatureza', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }

    public function scopeOrderSetor($query, $campo, $direcao = 'asc') {
        if (!$this->isJoined($query, 'tabelas_genericas')) {
            $query->leftJoin('tabelas_genericas', 'idsetor', 'tabelas_genericas.id');
        }
        $query->orderBy('tabelas_genericas.' . $campo, $direcao);
    }
}