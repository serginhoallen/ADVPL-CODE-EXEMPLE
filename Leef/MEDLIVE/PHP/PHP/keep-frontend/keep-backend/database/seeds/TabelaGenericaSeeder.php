<?php

use Illuminate\Database\Seeder;

use App\Models\TabelaGenerica;

class TabelaGenericaSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run() {
        TabelaGenerica::updateOrCreate(['tabela' => 'T1', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Origens SAC']); 
        TabelaGenerica::updateOrCreate(['tabela' => 'T2', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Motivos SAC']);     
        TabelaGenerica::updateOrCreate(['tabela' => 'T3', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Ocorridos SAC']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T4', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Soluções SAC']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T5', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Tipos Aprovação SAC']);  
        TabelaGenerica::updateOrCreate(['tabela' => 'T6', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Tipos Encaminhamento SAC']);    
        TabelaGenerica::updateOrCreate(['tabela' => 'T7', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Origens de Problema SAC']); 
        TabelaGenerica::updateOrCreate(['tabela' => 'T8', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Equipes Tarefas TI']); 
        TabelaGenerica::updateOrCreate(['tabela' => 'T9', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Categorias Tarefas TI']); 
        TabelaGenerica::updateOrCreate(['tabela' => 'T10', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'SubCategorias Tarefas TI']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T11', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Prioridades Tarefas TI']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T12', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Origens Tarefas TI']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T13', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Status Tarefas TI']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T14', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Naturezas Tarefas TI']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T15', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Setores']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T16', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Tipos SAC']);
        TabelaGenerica::updateOrCreate(['tabela' => 'T17', 'cabecalho' => true], ['valor' => ' ', 'descricao' => 'Prioridades SAC']);
    }
}
