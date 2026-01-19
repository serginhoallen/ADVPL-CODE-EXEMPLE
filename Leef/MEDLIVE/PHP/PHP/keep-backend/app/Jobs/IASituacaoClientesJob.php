<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Carbon\Carbon;

use App\Models\Integracao;
use App\Models\Protheus\SA1;
use App\Models\Protheus\SF2;
use App\Models\IA\Cliente;
use App\Models\IA\SituacaoCliente;
use App\Models\IA\SituacaoClienteMes;


class IASituacaoClientesJob implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    private $funcao;
    private $props;

    public $tries = 1;
    public $timeout = 3600;
    /**
     * Create a new job instance.
     *
     * @return void
     */
    public function __construct($funcao = 'situacao_cliente', $props = []) {
        $this->funcao = $funcao;
        $this->props = $props;
    }

    /**
     * Execute the job.
     *
     * @return void
     */
    public function handle() {
        switch ($this->funcao) {
            case 'situacao_cliente': $this->situacaoCliente(); break;
            case 'situacao_cliente_mes': $this->situacaoClienteMes(); break;
            case 'reg_situacao_mes': $this->registraSituacaoMes($this->props['cliente'], $this->props['integracao']);
        }
    }

    private function situacaoCliente() {
        foreach(SA1::select(['A1_FILIAL','A1_COD','A1_NOME','A1_LOJA','A1_TEL','A1_CONTATO','A1_DTCAD'])->cursor() as $clienteProtheus) {
            $idcliente = $cliente = Cliente::firstOrCreate([
                'codigo' => $clienteProtheus->A1_COD, 
                'loja' => $clienteProtheus->A1_LOJA 
            ], [
                'nome' => $clienteProtheus->A1_NOME, 
                'telefone' => $clienteProtheus->A1_TEL, 
                'contato' => $clienteProtheus->A1_CONTATO 
            ])->idcliente;

            //Pega ultimo registro de situação
            $situacoesAnt = SituacaoCliente::where('idcliente', $idcliente)->get();
            $ultimaSituacao = $situacoesAnt->last();
            //Se ainda nao tem nenhuma situação identificada para o cliente registra como NOVO e atualiza ultimaSituacao
            if (!$ultimaSituacao) {
                $ultimaSituacao = SituacaoCliente::create([
                    'idcliente' => $idcliente,
                    'data' => $clienteProtheus->A1_DTCAD,
                    'dias_sem_compra' => 0,
                    'situacao' => 'Cadastrado'
                ]);
            }

            //Carrega notas de saida maiores que a ultima integração
            $clienteProtheus->load(['notasSaida' => function($q) use($ultimaSituacao){
                if ($ultimaSituacao) {
                    $q->where('F2_EMISSAO', '>', $ultimaSituacao->data);
                }
                $q->select(['F2_EMISSAO','F2_CLIENTE','F2_LOJA','F2_FILIAL']);
            }]);
            //Adiciona registro com os dados de hoje para fazer o status atual caso tenha pelo menos uma nota
            if ($clienteProtheus->notasSaida->count() > 0 && $ultimaSituacao->situacao == 'Cadastrado') {
                $clienteProtheus->notasSaida->push((object)([
                    'F2_EMISSAO' => date('Ymd'),
                    'F2_FILIAL' => '0101',
                    'F2_CLIENTE' => $clienteProtheus->A1_COD,
                    'F2_LOJA' => $clienteProtheus->A1_LOJA
                ]));
            }


            //Analisa as notas
            foreach ($clienteProtheus->notasSaida as $nota) {
                //Pega ultima data
                $ult_data = Carbon::createFromTimestamp(strtotime($ultimaSituacao->data));
                //Pega data de emissao da nota
                $emissao = Carbon::createFromTimestamp(strtotime($nota->F2_EMISSAO));

                // - CLIENTE NOVO: Que tenha efetuado a primeira compra
                if ($ultimaSituacao->situacao == 'Cadastrado') {
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $nota->F2_EMISSAO,
                        'dias_sem_compra' => $emissao->diffInDays($ult_data),
                        'situacao' => 'Novo'
                    ]);
                    continue;
                }

                // - CLIENTE ATIVO: Que esteja efetuando compra em menos de 30 dias
                if($ult_data->addDays(30)->gte($emissao)) {
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $nota->F2_EMISSAO,
                        'dias_sem_compra' => $emissao->diffInDays($ult_data),
                        'situacao' => 'Ativo'
                    ]);
                    continue;
                } else {
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $ult_data->format('Ymd'),
                        'dias_sem_compra' => 30,
                        'situacao' => 'Inativando'
                    ]);
                }
                // - CLIENTE INATIVANDO: Que esteja sem compra a mais de 30 dias e menos que 60 dias
                if ($ult_data->addDays(30)->gte($emissao)) {
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $nota->F2_EMISSAO,
                        'dias_sem_compra' => $emissao->diffInDays($ultimaSituacao->data),
                        'situacao' => 'Inativando'
                    ]);
                    continue;
                } else {
                    // - CLIENTE INATIVO: Que esteja a mais de 60 dias sem compra
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $ult_data->format('Ymd'),
                        'dias_sem_compra' => 60,
                        'situacao' => 'Inativo'
                    ]);
                }
                // - CLIENTE REATIVADO: Que estava a mais de 60 dias sem compra
                if ($ult_data->addYear()->gte($emissao)) {
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $nota->F2_EMISSAO,
                        'dias_sem_compra' => $emissao->diffInDays($ultimaSituacao->data),
                        'situacao' => 'Reativado'
                    ]); 
                    continue;
                } else {
                    // - CLIENTE BLOQUEADO: Que esteja a mais de 365 dias sem compra
                    $ultimaSituacao = SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $ult_data->format('Ymd'),
                        'dias_sem_compra' => 365,
                        'situacao' => 'Bloqueado'
                    ]);
                }
            } 
            //Ajusta situacao comparando com o dia de hoje se a ultima data for menos que hoje
            $hoje = Carbon::now();
            $data = Carbon::createFromTimestamp(strtotime($ultimaSituacao->data));
            if ($ultimaSituacao->situacao != 'Bloqueado') {
                if ($data->addDays(30)->lte($hoje)) {
                    SituacaoCliente::create([
                        'idcliente' => $idcliente,
                        'data' => $data->format('Ymd'),
                        'dias_sem_compra' => 30,
                        'situacao' => 'Inativando'
                    ]);
                    if ($data->addDays(30)->lte($hoje)) {
                        SituacaoCliente::create([
                            'idcliente' => $idcliente,
                            'data' => $data->format('Ymd'),
                            'dias_sem_compra' => 60,
                            'situacao' => 'Inativo'
                        ]);
                        if ($data->addYear()->lte($hoje)) {
                            SituacaoCliente::create([
                                'idcliente' => $idcliente,
                                'data' => $data->format('Ymd'),
                                'dias_sem_compra' => 365,
                                'situacao' => 'Bloqueado'
                            ]);
                        }
                    }
                }
            }
        }
    }

    private function situacaoClienteMes() {
        $hoje = Carbon::now();
        $integracao = Integracao::firstOrCreate(['origem' => 'protheus', 'destino' => 'intranet', 'alvo' => 'situacao_clientes_mes'],['ultima' => '2015-01-01']);
        foreach(SA1::select(['A1_FILIAL','A1_COD','A1_NOME','A1_LOJA','A1_TEL','A1_CONTATO','A1_DTCAD'])->cursor() as $clienteProtheus) {
            IASituacaoClientesJob::dispatch('reg_situacao_mes', ['cliente' => $clienteProtheus, 'integracao' => $integracao ])->onQueue('situacao_clientes');
        }
        $integracao->ultima = $hoje->format('Y-m-d');
        $integracao->save();
    }

    private function buscaSituacao($dias_sem_compra, $situacao) {
        // - CLIENTE NOVO: Que tenha efetuado a primeira compra
        if ($situacao == 'Cadastrado') {
            return 'Novo';
        }
        // - CLIENTE REATIVADO: Que estava a mais de 60 dias sem compra
        if ($dias_sem_compra < 30 && $situacao == 'Inativo') {
            return 'Reativado';
        }
        // - CLIENTE ATIVO: Que esteja efetuando compra em menos de 30 dias
        if($dias_sem_compra < 30) {
            return 'Ativo';
        }
        // - CLIENTE INATIVANDO: Que esteja sem compra a mais de 30 dias e menos que 60 dias
        if ($dias_sem_compra >= 30 && $dias_sem_compra < 60) {
            return 'Inativando';
        } 
        // - CLIENTE INATIVO: Que esteja a mais de 60 dias sem compra
        if ($dias_sem_compra >= 60 && $dias_sem_compra < 365) {
            return 'Inativo';
        } else {
            // - CLIENTE BLOQUEADO: Que esteja a mais de 365 dias sem compra
            return 'Bloqueado';
        }
    }

    private function registraSituacaoMes(SA1 $clienteProtheus, Integracao $integracao) {
        $hoje = Carbon::now();
        
        $data = Carbon::createFromTimestamp(strtotime($integracao->ultima));
        //Busca cliente IA
        $iacliente = Cliente::firstOrCreate(['codigo' => $clienteProtheus->A1_COD, 'loja' => $clienteProtheus->A1_LOJA], ['nome' => $clienteProtheus->A1_NOME, 'telefone' => $clienteProtheus->A1_TEL, 'contato' => $clienteProtheus->A1_CONTATO]);
        //Data de cadastro do cliente Carbon
        $cadastro = Carbon::createFromTimestamp(strtotime($clienteProtheus->A1_DTCAD));
        //Carrega notas de saida com emissao entre a ultima integracao e a data atual
        $notasSaida = SF2::where(['F2_CLIENTE' => $clienteProtheus->A1_COD, 'F2_LOJA' => $clienteProtheus->A1_LOJA])
            ->select(['F2_EMISSAO','F2_CLIENTE','F2_LOJA','F2_FILIAL'])
            ->get();
        //Ultimo registro
        $ult = situacaoClienteMes::where('idcliente', $iacliente->idcliente)->get()->last();
        $bloqueio = @$ult->bloqueado;
        //Se não está registrado
        if (!$ult) {
            $ult = situacaoClienteMes::updateOrCreate(['ano' => $cadastro->year, 'mes' => $cadastro->month, 'idcliente' => $iacliente->idcliente],[
                'data' => $clienteProtheus->A1_DTCAD, 
                'dias_sem_compra' => 0, 
                'situacao' => 'Cadastrado'
            ]);
            return;
        }

        //Se data inicial analisada for inferior a data de cadastro
        if ($data->lt($cadastro)) {
            $data = $cadastro->copy();
        }

        //Incrementa dias até a dataini for o mesmo mes_ano da data atual
        while($hoje->gte($data)) { 
            //se data de cadastro for posterior a data analisada
            if ($cadastro->gt($data)) continue;
            //Se a data for igual a data de cadastro
            if ($cadastro->eq($data)) {
                $ult = situacaoClienteMes::updateOrCreate(['ano' => $data->year, 'mes' => $data->month, 'idcliente' => $iacliente->idcliente],[
                    'data' => $clienteProtheus->A1_DTCAD, 
                    'dias_sem_compra' => 0, 
                    'situacao' => 'Cadastrado'
                ]);
                return;
            }
            //Análise de notas
            //Ultima nota menor ou igual a data
            $nota = $notasSaida->filter(function($v) use($data) {
                $emissao = Carbon::createFromTimestamp(strtotime($v->F2_EMISSAO));
                return $emissao->lte($data);
            })->last();

            //Se só ocmprou uma vez e dentro do mês analisado, nã oaplica regras, cliente é NOVO
            if ($notasSaida->count() > 0 && substr($notasSaida->first()->F2_EMISSAO, 0, 7) == date('Y-m')) {
                $ult = situacaoClienteMes::updateOrCreate(['ano' => $data->year, 'mes' => $data->month, 'idcliente' => $iacliente->idcliente],[
                    'data' => $data->format('Y-m-d'), 
                    'dias_sem_compra' => 0, 
                    'situacao' => 'Novo'
                ]);
                return;
            }

            //Se não comprou no dia ou antes
            if (!$nota) {
                if ($ult->situacao == 'Cadastrado') {
                    $ult = situacaoClienteMes::updateOrCreate(['ano' => $data->year, 'mes' => $data->month, 'idcliente' => $iacliente->idcliente],[
                        'data' => $data->format('Y-m-d'), 
                        'dias_sem_compra' => 0, 
                        'situacao' => 'Cadastrado'
                    ]);
                } else {
                    $sit = $this->buscaSituacao($ult->dias_sem_compra + 1, $ult->situacao);
                    $ult = situacaoClienteMes::updateOrCreate(['ano' => $data->year, 'mes' => $data->month, 'idcliente' => $iacliente->idcliente],[
                        'data' => $data->format('Y-m-d'), 
                        'dias_sem_compra' => $ult->dias_sem_compra + 1, 
                        'situacao' => $sit,
                        'bloqueado' => !$bloqueio && $sit == 'Inativo' ? true : $bloqueio
                    ]);
                }
            //Se comprou hoje ou antes
            } else {
                $ultEmissao = Carbon::createFromTimestamp(strtotime($nota->F2_EMISSAO));
                $ult = situacaoClienteMes::updateOrCreate(['ano' => $data->year, 'mes' => $data->month, 'idcliente' => $iacliente->idcliente],[
                    'data' => $data->format('Y-m-d'), 
                    'dias_sem_compra' => $data->diffInDays($ultEmissao), 
                    'situacao' => $this->buscaSituacao($data->diffInDays($ultEmissao), $ult->situacao)
                ]);
            }
            //se situação do registro corrente for Reativado muda status e flaga reativado do registro
            if ($ult->situacao == 'Reativado') {
                $ult->situacao = 'Ativo';
                $ult->reativado = 'S';
                $ult->save();
            }
            $data->addDay();
        }
    }
}