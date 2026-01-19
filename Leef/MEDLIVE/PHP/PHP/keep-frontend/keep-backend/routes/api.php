<?php

use Illuminate\Http\Request;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::group([
    'middleware' => 'api'
], function ($router) {
    Route::group(['prefix' => 'auth'], function($router){
        Route::post('login', 'AuthController@login');
        Route::post('logout', 'AuthController@logout');
        Route::post('refresh', 'AuthController@refresh');
        Route::post('me', 'AuthController@me');
        Route::post('register', 'AuthController@register');
        Route::delete('delete/{id}', 'AuthController@destroy');
    });
    Route::group(['prefix' => 'usuario'], function($router){
        Route::get('', 'Resources\UsuariosController@index');
        Route::put('atualizar', 'Pages\PerfilController@atualizar');
        Route::resource('lembretes', 'Resources\LembretesController');
        Route::resource('agendamentos', 'Resources\UsuarioAgendamentosController', ['names' => 'agendausuario']);
        Route::post('sistemas/decrypted', 'Resources\UsuarioSistemaController@decryptPasswords');
        Route::resource('sistemas', 'Resources\UsuarioSistemaController', ['names' => 'usuariosistema']);

    });
    Route::group(['prefix' => 'permissoes'], function($router){
        Route::get('', 'Pages\PermissoesController@listPermissions');
        Route::get('usuarios', 'Pages\PermissoesController@listar');
        Route::put('usuarios/{idususario}', 'Pages\PermissoesController@updateUser');
        Route::get('usuarios/{idususario}', 'Pages\PermissoesController@getUserPermissions');
        Route::post('usuarios', 'Pages\PermissoesController@addPermission');
        Route::delete('usuarios', 'Pages\PermissoesController@delPermission');

    });
    Route::group(['prefix' => 'ti'], function($router){
        Route::resource('ativos', 'Resources\TIAtivoController');
        Route::resource('acessos', 'Resources\TIAcessoController');
        Route::resource('balanco', 'Resources\TIBalancoController');
        Route::post('tarefas/updsequencia', 'Resources\TarefaTIController@atualizaSequencia');
        Route::post('tarefas/finalizar', 'Resources\TarefaTIController@finalizar');
        Route::post('tarefas/cancelar', 'Resources\TarefaTIController@cancelar');
        Route::post('tarefas/parar', 'Resources\TarefaTIController@parar');
        Route::post('tarefas/executar', 'Resources\TarefaTIController@executar');
        Route::post('tarefas/aprovar', 'Resources\TarefaTIController@aprovar');
        Route::post('tarefas/recusar', 'Resources\TarefaTIController@recusar');
        Route::post('tarefas/anexar', 'Resources\TarefaTIController@anexar');
        Route::delete('tarefas/arquivo/{id}', 'Resources\TarefaTIController@deleteAnexo');
        Route::resource('tarefas', 'Resources\TarefaTIController', ['names' => 'tarefa_ti']);
        Route::resource('sistemas', 'Resources\SistemaController');
    });
    Route::group(['prefix' => 'crm'], function($router){
        Route::resource('nucleos', 'Resources\CRMNucleoController');
        Route::resource('nucleovendedores', 'Resources\CRMNucleoVendedorController');
        Route::resource('metas', 'Resources\FBParametroMetaController');
        Route::resource('carteiraclientes', 'Resources\ViewCarteiraClientesController')->only(['index']);
        Route::resource('nucleometas', 'Resources\CRMNucleoMetaController');
        Route::resource('vendedoresmetas', 'Resources\CRMVendedorMetaController');
        Route::resource('interacoes', 'Resources\IAInteracoesController');
        Route::resource('interacoesprospects', 'Resources\ProspectsInteracaoController');
        Route::get('fichacliente/pendentes', 'Resources\CRMFichaClientesController@pendentes');
        Route::get('fichacliente/ultimas', 'Resources\CRMFichaClientesController@ultimas');
        Route::get('fichacliente/checkout/{id}', 'Resources\CRMFichaClientesController@checkout');
        Route::get('fichacliente/leitos/{cnpj}', 'Resources\CRMFichaClientesController@leitos');
        Route::resource('fichacliente', 'Resources\CRMFichaClientesController');
        Route::resource('fichaclienteinteracao', 'Resources\CRMFichaClientesInteracaoController');
        Route::get('fichaclientedocumento/{id}', 'Resources\CRMFichaClientesDocumentosController@baixarDoc');
        Route::get('dashboardvendas/resumovendas', 'Pages\CRMDashboardController@resumoVendas');
        Route::get('dashboardvendas/resumomargem', 'Pages\CRMDashboardController@resumoMargem');
        Route::get('dashboardvendas/vendasclasse', 'Pages\CRMDashboardController@vendasClasse');
        Route::get('dashboardvendas/chamadossac', 'Pages\CRMDashboardController@chamadosSac');
        Route::get('dashboardvendas/notasdevolucao', 'Pages\CRMDashboardController@notasDevolucao');
        Route::get('dashboardvendas/carteiraclientes', 'Pages\CRMDashboardController@carteiraClientes');
        Route::get('dashboardvendas/clientesinativando', 'Pages\CRMDashboardController@clientesInativando');
        Route::get('dashboardvendas/situacaoclientes', 'Pages\CRMDashboardController@situacaoClientes');
        Route::get('dashboardvendas/notasporperiodo', 'Pages\CRMDashboardController@notasPorPeriodo');
        Route::get('dashboardvendas/desempenhovendas', 'Pages\CRMDashboardController@desempenhoVendas');
        Route::get('dashboardvendas/recorrencia', 'Pages\CRMDashboardController@recorrencia');
        Route::get('dashboardvendas/pme', 'Pages\CRMDashboardController@PME');
        Route::get('dashboardvendas/potencialleitos', 'Pages\CRMDashboardController@potencialLeitos');
        Route::resource('produtosespecialidades', 'Resources\CRMProdEspecialidadeController');
        Route::get('dashboardcliente/status', 'Pages\CRMDashboardClienteController@status');
        Route::get('dashboardcliente/documentos', 'Pages\CRMDashboardClienteController@documentos');
        Route::get('dashboardcliente/credito', 'Pages\CRMDashboardClienteController@credito');
        Route::get('dashboardcliente/recorrencia', 'Pages\CRMDashboardClienteController@recorrencia');
        Route::get('dashboardcliente/desempenho', 'Pages\CRMDashboardClienteController@desempenho');
        Route::get('dashboardcliente/vendasclasse', 'Pages\CRMDashboardClienteController@vendasClasse');
        Route::get('dashboardcliente/leitos', 'Pages\CRMDashboardClienteController@leitos');
        Route::get('dashboardcliente/produtosfaturados', 'Pages\CRMDashboardClienteController@produtosFaturados');
        Route::get('dashboardcliente/ultimascotacoes', 'Pages\CRMDashboardClienteController@ultimasCotacoes');
        Route::get('dashboardcliente/cotacao', 'Pages\CRMDashboardClienteController@cotacaoDet');
        Route::get('dashboardcliente/chamadossac', 'Pages\CRMDashboardClienteController@chamadossac');
        Route::get('dashboardcliente/pedidos', 'Pages\CRMDashboardClienteController@pedidos');
        Route::get('dashboardcliente/visitas', 'Pages\CRMDashboardClienteController@visitas');
        Route::get('dashboardcliente/contatos', 'Pages\CRMDashboardClienteController@contatos');
        Route::get('dashboardcliente/potencialvendas', 'Pages\CRMDashboardClienteController@potencialVendas');
        Route::get('metasatuais', 'Resources\CRMVendedorMetaController@metasAtuais');
    });

    Route::group(['prefix' => 'pharmalink'], function($q){
        Route::get('pedidos', 'Resources\PharmalinkController@index');
        Route::get('itens/{idpedido}', 'Resources\PharmalinkController@itens');
        Route::post('naoatender',  'Resources\PharmalinkController@naoAtender');
        Route::post('atender',  'Resources\PharmalinkController@gerarCotacao');
    });

    Route::group(['prefix' => 'fidelize'], function($q){
        Route::get('ordens', 'Pages\FidelizeController@ordens');
        Route::get('ordens/{id}', 'Pages\FidelizeController@showOrder');
        Route::get('importar', 'Pages\FidelizeController@importar');
        Route::post('gerarcotacao',  'Pages\FidelizeController@gerarCotacao');
        Route::post('naoatender',  'Pages\FidelizeController@naoAtender');
        Route::post('cancelar',  'Pages\FidelizeController@cancelarPedido');
    });

    Route::group(['prefix' => 'interplayers'], function($q){
        Route::get('ordens', 'Pages\InterplayersController@ordens');
        Route::get('ordens/{id}', 'Pages\InterplayersController@showOrder');
        Route::get('importar', 'Pages\InterplayersController@importar');
        // Route::post('gerarcotacao',  'Pages\FidelizeController@gerarCotacao');
        // Route::post('naoatender',  'Pages\FidelizeController@naoAtender');
        Route::post('cancelar',  'Pages\InterplayersController@cancelarPedido');
    });

    Route::group(['prefix' => 'protheus'], function($router){
        Route::resource('vendedores', 'Resources\ProtheusVendedorController');
        Route::resource('clientes', 'Resources\ProtheusClienteController');
        Route::resource('orcamentostelevenda', 'Resources\ProtheusOrcamentoTelevendaController');
        Route::resource('titulos', 'Resources\ProtheusTituloRecController');
        Route::get('produtos/precificador', 'Resources\ProtheusProdutoController@precificador');
        Route::post('produtos/kardex', 'Resources\ProtheusProdutoController@kardex');
        Route::resource('produtos', 'Resources\ProtheusProdutoController');
        Route::resource('classes', 'Resources\ProtheusClassesController')->only(['index']);
        Route::resource('tabelagenerica', 'Resources\ProtheusTabelaGenericaController')->only(['index']);
        Route::resource('contatos', 'Resources\ProtheusContatoController');
        Route::resource('fornecedores', 'Resources\ProtheusFornecedorController')->only(['index']);
        Route::resource('grupoproduto', 'Resources\ProtheusGrupoProdutoController')->only(['index']);
        Route::resource('classeproduto', 'Resources\ProtheusClasseProdutoController')->only(['index']);
        Route::resource('subclasseproduto', 'Resources\ProtheusSubClassesProdutoController')->only(['index']);
        Route::resource('prospects', 'Resources\ProtheusProspectsController');
        Route::get('pedidosvenda/posicao', 'Resources\ProtheusPedidosVendaController@posicao');
        Route::get('pedidosvenda/buscaordem', 'Resources\ProtheusPedidosVendaController@buscaOrdem');
        Route::get('pedidosvenda/bloqueados', 'Resources\ProtheusPedidosVendaController@pedidosBloqueados');
        Route::resource('pedidosvenda', 'Resources\ProtheusPedidosVendaController')->only(['index']);
        Route::get('naturezas/descricao', 'Resources\ProtheusNaturezaController@descricao');
        Route::resource('naturezas', 'Resources\ProtheusNaturezaController')->only(['index','show']);
        Route::get('ccustos/descricao', 'Resources\ProtheusCCustoController@descricao');
        Route::resource('ccustos', 'Resources\ProtheusCCustoController')->only(['index','show']);
        Route::resource('contas', 'Resources\ProtheusContaController')->only(['index']);
        Route::resource('contasbancarias', 'Resources\ProtheusContasBancariasController')->only(['index']);
        Route::get('notassaida/semcarga', 'Resources\ProtheusNotasSaidaController@semCarga');
        Route::resource('notassaida', 'Resources\ProtheusNotasSaidaController')->only(['index','show']);
        Route::get('contratos/pedidosxnotas/{recno}', 'Resources\ProtheusContratosController@pedidosxnotas');
        Route::get('contratos/interacoes/{recno}', 'Resources\ProtheusContratosController@interacoes');
        Route::resource('contratos', 'Resources\ProtheusContratosController')->only(['index','show']);
        Route::post('bloqueiolote/bloquear', 'Resources\ProtheusBloqueioLotesController@bloquear');
        Route::post('bloqueiolote/liberar', 'Resources\ProtheusBloqueioLotesController@liberar');
        Route::resource('bloqueiolote', 'Resources\ProtheusBloqueioLotesController')->only(['index']);
        Route::resource('lotes', 'Resources\ProtheusLotesController')->only(['index']);
        Route::post('enderecamentos/enderecar', 'Resources\ProtheusEnderecamentosController@enderecar');
        Route::resource('enderecamentos', 'Resources\ProtheusEnderecamentosController')->only(['index']);
        Route::resource('notasentrada', 'Resources\ProtheusNotasEntradaController')->only(['index','show']);
        Route::resource('transportadoras', 'Resources\ProtheusTransportadoraController')->only(['index']);
        Route::post('estoques/ajustar', 'Resources\ProtheusMovEstoqueController@ajustarEstoque');
        Route::resource('unidmedidas', 'Resources\ProtheusUnidMedidaController')->only(['index']);
        Route::resource('demandas', 'Resources\ProtheusDemandasController')->only(['index']);
        Route::resource('comprador', 'Resources\ProtheusCompradorController')->only(['index']);
        Route::resource('veiculos', 'Resources\ProtheusVeiculosController')->only(['index']);
        Route::resource('motoristas', 'Resources\ProtheusMotoristasController')->only(['index']);
        Route::resource('cest', 'Resources\ProtheusCESTController')->only(['index']);
    });
    Route::group(['prefix' => 'views'], function($router){
        Route::get('contratos/fatpendente/alternativos', 'Resources\ViewsFatPendenteContratos@alternativos');
        Route::get('contratos/fatpendente', 'Resources\ViewsFatPendenteContratos@get');
        Route::get('controleterceiros', 'Resources\ViewsControleTerceiros@get');
        Route::get('execucaopedidos', 'Resources\ViewExecucaoPedidosWMS@index');
        Route::post('execucaopedidos/gerar', 'Resources\ViewExecucaoPedidosWMS@gerarOrdensSpark');
        Route::get('fatdivergente', 'Resources\ViewsFaturamentoDivergente@get');
        Route::get('execucaopedidos/estornarordem', 'Resources\ViewExecucaoPedidosWMS@estornarOrdem');
        Route::get('estoquebloqspark', 'Resources\ViewBloqueioEstoqueSpark@index');
        Route::get('estoquebloqspark/itensbloq', 'Resources\ViewBloqueioEstoqueSpark@itensBloqueados');
        Route::get('estoquebloqspark/desbloquear', 'Resources\ViewBloqueioEstoqueSpark@desbloquear');
    });
    Route::group(['prefix' => 'comercial'], function($router){
        Route::post('excel', 'Resources\ViewProdutosBionexoController@gerarExcel');
        Route::resource('expbionexo', 'Resources\ViewProdutosBionexoController')->only(['index']);
        Route::get('gestaocarteira', 'Pages\GestaoCarteiraController@informacoes');
        Route::get('clientesinativando', 'Pages\GestaoCarteiraController@clientesInativando');
        Route::get('verificabloqueio', 'Pages\GestaoCarteiraController@verificaBloqueio');
        Route::post('justificar', 'Pages\GestaoCarteiraController@justificar');
        Route::post('interagir', 'Pages\GestaoCarteiraController@interagir');
        Route::post('especialidades/vinculardatasus', 'Resources\EspecialidadeController@vincularEspecialidade');
        Route::post('especialidades/vincularproduto', 'Resources\EspecialidadeController@vincularProduto');
        Route::resource('especialidades', 'Resources\EspecialidadeController', ['names' => 'med_especialidades']);
        Route::get('novoposicao', 'Pages\NovoPosicaoController@lista');
    });
    Route::group(['prefix' => 'datasus'], function($router){
        Route::resource('tipoleitos', 'Resources\DatasusTipoLeitoController')->only(['index']);
        Route::resource('estabelecimentos', 'Resources\DatasusEstabelecimentoController')->only(['index','update','show']);
        Route::resource('estabcomplementar', 'Resources\DatasusEstabComplementarController')->only(['index','show']);
        Route::resource('especialidades', 'Resources\DatasusEspecialidadeController');
    });
    Route::group(['prefix' => 'native'], function($router){
        Route::get('chamadas/ativa', 'Resources\NativeController@chamadaAtiva');
        Route::get('chamadas/{destino}', 'Resources\NativeController@efetuarChamada');
    });
    Route::group(['prefix' => 'ia'], function($router){
        Route::get('demandas/demanda/analisecritica', 'Resources\IADemandasController@analiseCritica');
        Route::resource('demandas/demanda', 'Resources\IADemandasController');
        Route::resource('demandas/demandahistorico', 'Resources\IADemandasHistoricoController');
        Route::resource('demandas/demandahistorico', 'Resources\IADemandasHistoricoController');
        Route::resource('fabricantes', 'Resources\IAFabricantesController');
        Route::resource('vendedores', 'Resources\IAVendedoresController', ["names" => "iavendedores"]);
        Route::resource('produtos', 'Resources\IAProdutosController', ["names" => "iaprodutos"]);
        Route::resource('interacaocliente', 'Resources\IAInteracoesClienteController');
        Route::resource('cotacoes', 'Resources\IACotacoesController');
        Route::resource('cotacoescliente', 'Resources\IACotacoesClienteController');
    });
    Route::group(['prefix' => 'licitacoes'], function($router){
        Route::resource('interacaopendcontratos', 'Resources\InteracoesPendContratosController');
        Route::resource('contratoarquivo', 'Resources\ContratoArquivoController');
        Route::get('consultacotacao', 'Resources\ImportacaoCotacaoLicitaSysController@getCotacoesLicitaSys');
        Route::post('importacotacao', 'Resources\ImportacaoCotacaoLicitaSysController@arquivosCotacaoLicitaSys');
        Route::post('propostapdf', 'Resources\ImportacaoCotacaoLicitaSysController@getPdf');
        Route::post('gerarcotacao', 'Resources\ImportacaoCotacaoLicitaSysController@gerarCotacao');
        Route::get('produtos/tabelasicm', 'Resources\LicitacaoProdutosController@tabelas_icm');
        Route::post('cotacao/recalcular', 'Resources\ImportacaoCotacaoLicitaSysController@recalcularProduto');
        Route::resource('produtos', 'Resources\LicitacaoProdutosController', ['names' => 'licitacao_produtos']);
        Route::resource('cotacaomedlive', 'Resources\CotacaoMedliveController', ['names' => 'cotacao_medlive']);
        Route::resource('licitapreferencias', 'Resources\LicitacaoPreferenciaController');
    });

    Route::group(['prefix' => 'machinelearning'], function($router){
        Route::get('regressao', 'MachineLearningController@regressao');
    });

    Route::group(['prefix' => 'nfe'], function($router){
        Route::post('imprimir', 'NFController@imprimir');
        Route::post('imprimirnfecompra', 'NFController@imprimirNfCompra');
        Route::post('geranotas', 'NFController@geraNFsVenda');
        Route::post('geranotasentrada', 'NFController@geraNFsCompra');
        Route::resource('agendamentos', 'Resources\AgendamentoNFFabricanteController');
    });

    Route::group(['prefix' => 'logistica'], function($router){
        Route::post('monitor/imprimir', 'Resources\PedidosMonitorController@imprimirNota');
        Route::post('monitor/saomiguel', 'Resources\PedidosMonitorController@imprimirSaoMiguel');
        Route::resource('monitor', 'Resources\PedidosMonitorController')->only(['index']);
        Route::get('agendarecebimento/produtos', 'Resources\AgendaRecebimentoController@produtos');
        Route::resource('agendarecebimento', 'Resources\AgendaRecebimentoController');
        Route::get('romaneios/montacarga/{id}', 'Resources\RomaneiosController@montarCarga');
        Route::get('romaneios/desmontacarga/{id}', 'Resources\RomaneiosController@desmontarCarga');
        Route::get('romaneios/imprimir/{id}', 'Resources\RomaneiosController@imprimir');
        Route::apiResource('romaneios', 'Resources\RomaneiosController');
        Route::apiResource('romaneiositens', 'Resources\RomaneiosItensController');
    });

    Route::group(['prefix' => 'financeiro'], function($router){
        Route::resource('orcamentos', 'Resources\OrcamentoController');
        Route::delete('orcamentosresp', 'Resources\OrcamentoResponsavelController@delete');
        Route::resource('orcamentosresp', 'Resources\OrcamentoResponsavelController')->only(['index', 'store', 'show','update']);
        Route::delete('despesas', 'Resources\DespesasController@delete');
        Route::delete('despesasanexos', 'Resources\DespesasAnexosController@delete');
        Route::delete('despesasaprovadores', 'Resources\DespesasAprovadoresController@delete');
        Route::resource('despesas', 'Resources\DespesasController');
        Route::get('despesas/imprimir/{id}','Resources\DespesasController@imprimir');
        Route::post('despesas/{id}','Resources\DespesasController@update');
        Route::post('despesasaprovador','Resources\DespesasAprovadoresController@alterastatus');
        Route::get('despesasanexo/{id}', 'Resources\DespesasAnexosController@baixarDoc');
    });

    Route::group(['prefix' => 'compras'], function($router){
        Route::get('predicao', 'Pages\ComprasPredicaoController@predicao');
        Route::get('itenscolocados', 'Resources\ViewPedidosItensColocadosController@index');
        Route::resource('compradorfornecedor', 'Resources\CompradorFornecedorController');
    });

    Route::group(['prefix' => 'spark'], function($router){
        Route::get('posicaoordens', 'SparkController@posicaoOrdens');
        Route::get('recebimento', 'Resources\ViewRecebimentoController@index');
        Route::get('divestoque', 'Resources\ViewEstoqueSparkController@index');
        Route::get('transferir', 'Resources\ViewEstoqueSparkController@fazerTransferencia');
        Route::post('impetiqueta', 'Resources\IntegracaoSparkRetController@imprimirEtiqueta');
        Route::post('gerarnf', 'Resources\IntegracaoSparkRetController@gerarNF');
        Route::post('mensagemexpedicao', 'Resources\IntegracaoSparkRetController@mensagemExpedicao');
        Route::get('retornos', 'Resources\IntegracaoSparkRetController@index');
    });

    Route::group(['prefix' => 'sistema'], function($router){
        Route::post('tabelagenerica/filhos', 'Resources\TabelasGenericasController@createChild');
        Route::delete('tabelagenerica/filhos', 'Resources\TabelasGenericasController@deleteChild');
        Route::resource('tabelagenerica', 'Resources\TabelasGenericasController', ['names' => 'tab_generica']);
        Route::resource('parametros', 'Resources\ParametrosController', ['names' => 'tab_params']);
    });
});

Route::group(['prefix' => 'sac'], function($router){
    Route::get('chamados/finalizar/{idsac}', 'Resources\SacChamadoController@encerrar');
    Route::get('chamados/reabrir/{idsac}', 'Resources\SacChamadoController@reabrir');
    Route::resource('interacoes', 'Resources\SacInteracaoController', ['names' => 'sac']);
    Route::resource('chamados', 'Resources\SacChamadoController');
    Route::resource('arquivos', 'Resources\SacArquivoController');
    Route::resource('parametros', 'Resources\SacParametroController');
});

Route::group(['prefix' => 'geral'], function($router){
    Route::resource('ramais', 'Resources\RamalController');
    Route::post('visitantes/aplicartela', 'Resources\VisitanteController@aplicarTela');
    Route::resource('visitantes', 'Resources\VisitanteController');
});

Route::group(['prefix' => 'tarefas'], function($router){
    Route::resource('interacoes', 'Resources\TarefaInteracaoController', ['names' => 'tarefas']);
    Route::get('/','Resources\TarefaController@index');
    Route::post('/','Resources\TarefaController@store');
    Route::put('/{id}','Resources\TarefaController@update');
    Route::delete('/{id}','Resources\TarefaController@destroy');
});

Route::group(['prefix' => 'jobs'], function($router){
    Route::get('simfrete', 'JobsController@simfrete');
    Route::get('desligarcolaborador', 'JobsController@desligarColaborador');
    Route::get('lersensores', 'JobsController@lerSensores');
    Route::get('recorrencia', 'JobsController@recorrencia');
    Route::get('datasus', 'JobsController@datasus');
    Route::get('pedidosbloqueados', 'JobsController@pedidosbloqueados');
    Route::get('situacaoclientes', 'JobsController@situacaoClientes');
    Route::post('produtoespecialidades', 'JobsController@produtosEspecialidades');
    Route::post('importaranvisa', 'JobsController@importaAnvisa');
    Route::post('contatoseox', 'JobsController@importaContatos');
    Route::post('liberarpedido', 'JobsController@liberarPedidos');
    Route::get('demandas', 'JobsController@demandas');
    Route::post('licitacoes/registros', 'JobsController@arquivosProposta');
    Route::get('testemail', 'JobsController@renderMail');
    Route::post('importaprospects', 'JobsController@importarProspects');
    Route::get('emailfornecedor', 'JobsController@emailFornecedor');
    Route::get('pharmalink', 'JobsController@pharmalink');
    Route::get('monitorpedidos', 'JobsController@monitorPedidos');
    Route::get('integrarspark', 'JobsController@integrarSpark');
    Route::get('lojaintegrada', 'JobsController@lojaintegrada');
    Route::get('diversos', 'JobsController@diversos');
    Route::post('importapg', 'JobsController@importaPG');
    Route::get('metavendedor', 'JobsController@metavendedor');
    Route::get('interplayers', 'JobsController@interplayers');
    Route::get('fidelize', 'JobsController@fidelize');
    Route::get('abcfarma', 'JobsController@abcfarma');
    Route::get('renderhtml', 'JobsController@renderHtml');
});
