<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

use App\Models\CRM\VendedorMeta;
use App\Observers\CRMVendedorMetaObserver;
use App\Models\Protheus\SU5;
use App\Observers\ProtheusContatoObserver;
use App\Models\FichaCliente;
use App\Observers\FichaClienteObserver;
use App\Models\UsuarioAgendamento;
use App\Observers\UsuarioAgendamentoObserver;
use App\Models\AgendaRecebimento;
use App\Observers\AgendaRecebimentoObserver;
use App\Models\SAC\ChamadoSac;
use App\Observers\SacChamadoObserver;
use App\Models\SAC\InteracaoSac;
use App\Observers\InteracaoSacObserver;
use App\Models\Tarefa;
use App\Observers\TarefaObserver;


class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot() {
        VendedorMeta::observe(CRMVendedorMetaObserver::class);
        SU5::observe(ProtheusContatoObserver::class);
        FichaCliente::observe(FichaClienteObserver::class);
        UsuarioAgendamento::observe(UsuarioAgendamentoObserver::class);
        AgendaRecebimento::observe(AgendaRecebimentoObserver::class);
        ChamadoSac::observe(SacChamadoObserver::class);
        InteracaoSac::observe(InteracaoSacObserver::class);
        Tarefa::observe(TarefaObserver::class);
    }
}
