<?php

use Illuminate\Database\Seeder;

use Spatie\Permission\Models\Permission;
use Spatie\Permission\PermissionRegistrar;

class PermissoesSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run() {
        //Permissoes (Menus)
        Permission::updateOrCreate(['name' => 'administracao'], ['description' => 'Menu Administração', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'administracao_usuarios'], ['description' => 'Cadastro de Usuários', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'administracao_parametros'], ['description' => 'Cadastro de parâmetros', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'cadastros'], ['description' => 'Menu Cadastros', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'cadastros_nucleosvendedor'], ['description' => 'Cadastro Núcleo/Vendedor', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'cadastros_metasnucleo'], ['description' => 'Cadastro Meta/Núcleo', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'cadastros_metasexternos'], ['description' => 'Cadastro Metas Externos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'cadastros_produtoespecialidade'], ['description' => 'Cadastro Especialidade de Produto', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial'], ['description' => 'Menu Comercial', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_dashvendedor'], ['description' => 'Dashboard Vendedor', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_carteiraclientes'], ['description' => 'Carteira de Clientes', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_recorrencias'], ['description' => 'Recorrências', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_liberacaoregra'], ['description' => 'Liberação de Regra Comercial', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras'], ['description' => 'Menu Compras', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras_produtos'], ['description' => 'Datagrid Produtos PF', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras_precificador'], ['description' => 'Consulta Precificador', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'demanda_produtos'], ['description' => 'Demanda Produtos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_prospeccao'], ['description' => 'Prospecção Datasus', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti'], ['description' => 'Menu TI', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_cadastroativos'], ['description' => 'Cadastro de Ativos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_geraassinatura'], ['description' => 'Gerador de Assinaturas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'demanda_produtos'], ['description' => 'Demanda Produtos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'integracoes'], ['description' => 'Menu Integrações', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'integracoes_importacaoanvisa'], ['description' => 'Importação PF Anvisa', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes'], ['description' => 'Menu licitações', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_uploadproposta'], ['description' => 'Upload Itens Proposta', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'fichacliente_libcad'], ['description' => 'Liberar Ficha Cliente (Cadastro)', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'fichacliente_libtec'], ['description' => 'Liberar Ficha Cliente (Técnica)', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'fichacliente_libfin'], ['description' => 'Liberar Ficha Cliente (Financeira)', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'fichacliente_libfis'], ['description' => 'Liberar Ficha Cliente (Fiscal)', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'fichacliente_libcom'], ['description' => 'Liberar Ficha Cliente (Comercial)', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'comercial_fichacliente_checkout'], ['description' => 'Checkout de Fichas de Cliente', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'analises'], ['description' => 'Menu Analises BI', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_rh'], ['description' => 'Análise RH', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_estoque'], ['description' => 'Análise Estoque', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_bancohoras'], ['description' => 'Análise Banco de Horas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_fluxocaixadireto'], ['description' => 'Análise Fluxo de Caixa Direto', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_contasreceber'], ['description' => 'Análise Contas a Receber', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_contaspagar'], ['description' => 'Análise Contas a Pagar', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_picking'], ['description' => 'Análise Picking', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_balanco'], ['description' => 'Balanço TI', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_fichacliente'], ['description' => 'Ficha Cliente', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_faturamentopendente'], ['description' => 'Faturamento Pendente  Contratos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_disponibilidade'], ['description' => 'Disponibilidade de Serviços e Ativos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'financeiro'], ['description' => 'Menu Financeiro', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'financeiro_gestaoorcamentaria'], ['description' => 'Gestão Orçamentária', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras_parametrosenvionf'], ['description' => 'Parametros Relatório de NFs', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'fiscal'], ['description' => 'Menu Fiscal', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'fiscal_impressaodanfe'], ['description' => 'Impressão de DANFE', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'fiscal_impressaonfentrada'], ['description' => 'Impressão NF Entrada', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_contratos'], ['description' => 'Contratos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'financeiro_responsaveis_contas'], ['description' => 'Responsáveis por Conta Contábil', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica'], ['description' => 'Menu Logísica', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_monitor'], ['description' => 'Monitor de Pedidos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_posicaoordem'], ['description' => 'Monitor de Ordens', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_recebimento'], ['description' => 'Recebimento', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_divestoques'], ['description' => 'Estoques Spark/Protheus', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_bloqueiolote'], ['description' => 'Bloqueio de Lote', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_enderecamentos'], ['description' => 'Endereçamentos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_agendarecebimentos'], ['description' => 'Agenda de Recebimentos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_controleterceiros'], ['description' => 'Controle Terceiros', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_execucaopedidos'], ['description' => 'Execução de Pedidos WMS', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac'], ['description' => 'Menu SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_abertura'], ['description' => 'Abertura SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_consulta'], ['description' => 'Consulta SAC', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'sac_edicao'], ['description' => 'Edicao SAC', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'sac_lista'], ['description' => 'Lista SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_parametros'], ['description' => 'Parâmetros SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_impressaoetiqueta'], ['description' => 'Impressão de Etiquetas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_faturamentopedidos'], ['description' => 'Faturar Pedidos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_faturamentodivergente'], ['description' => 'Faturaramento Divergente', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'administracao_ramais'], ['description' => 'Cadastro Ramais', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'fiscal_ajusteestoque'], ['description' => 'Ajuste de Estoque', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_pendencias'], ['description' => 'Consulta Pendencias SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras_predicaocompra'], ['description' => 'Predição de Compra', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_expbionexo'], ['description' => 'Exportação Bionexo', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras_itenscolocados'], ['description' => 'Itens Colocados', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_tarefas'], ['description' => 'Tarefas SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_cadorigens'], ['description' => 'Cadastro de Origens', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_cadmotivos'], ['description' => 'Cadstro de Motivos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_cadaprovacoes'], ['description' => 'Cadastro de Tipos de Aprovação', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_cadsolucoes'], ['description' => 'Cadastro de Soluções', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_cadocorrido'], ['description' => 'Cadastro de Ocorridos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_cadencaminhamentos'], ['description' => 'Cadastro de Tipos de Encaminhamento', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_origemproblema'], ['description' => 'Cadastro de Origens de Problema', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_gestaocarteira'], ['description' => 'Gestão de Carteira', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_importacaolicitasys'], ['description' => 'Importação de cotação licitasys', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_cotacao'], ['description' => 'Monta cotação para licitação', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_manutencaoprodutos'], ['description' => 'Manutenção de Produtos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_cotacaomedlive'], ['description' => 'Cotações Medlive', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_pedidospharmalink'], ['description' => 'Pedidos Pharmalink', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'licitacoes_preferencialicita'], ['description' => 'Preferências Licitação', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_manutencaotabelas'], ['description' => 'Manutenção de tabelas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_gerenciadordemandas'], ['description' => 'Gerenciador de Demandas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_sequenciadrodemandas'], ['description' => 'Organizador de Demandas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_ordenardemandas'], ['description' => 'Ordenar Demandas', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'financeiro_gestaoorcamentaria_admin'], ['description' => 'Gestão Orçamentária ADM', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'comercial_pedidosfidelize'], ['description' => 'Pedidos Fidelize', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_pedidosinterplayers'], ['description' => 'Pedidos Interplayers', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_consultaestoque'], ['description' => 'Consulta Estoque', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_estoquesvirtuais'], ['description' => 'Estoques Virtuais', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'ti_telaboasvindas'], ['description' => 'Tela de Boas Vindas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'administracao_acessos'], ['description' => 'Acessos de Usuário', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'compras_compradorfornecedor'], ['description' => 'Comprador x Fornecedor', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_kardex'], ['description' => 'Kardex', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_tipos'], ['description' => 'Tipos de SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_prioridades'], ['description' => 'Prioridades de SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_analisetrimestre'], ['description' => 'Análise por Trimestre', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_carteira'], [ 'description' => 'Carteira', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_cobranca'], [ 'description' => 'Cobranca', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_consultanf'], [ 'description' => 'ConsultaNF', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_contratos'], [ 'description' => 'Contratos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_controleanvisa'], [ 'description' => 'ControleAnvisa', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_controledocumentos'], [ 'description' => 'ControleDocumentos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_customedio'], [ 'description' => 'CustoMedio', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_desbloqueia'], [ 'description' => 'Desbloqueia', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_desempenhador'], [ 'description' => 'Desempenhador', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_desvincula'], [ 'description' => 'Desvincula', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_empenhoscompletos'], [ 'description' => 'EmpenhosCompletos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_enderecos'], [ 'description' => 'Enderecos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_fluxocaixa'], [ 'description' => 'FluxoCaixa', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_fornecedores'], [ 'description' => 'Fornecedores', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_inativos'], [ 'description' => 'Inativos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_leitos'], [ 'description' => 'Leitos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_limpaplaca'], [ 'description' => 'LimpaPlaca', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_nestle'], [ 'description' => 'Nestle', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_novoposicao'], [ 'description' => 'NovoPosicao', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_novoposicaoregra'], [ 'description' => 'NovoPosicaoRegra', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_pedidos'], [ 'description' => 'Pedidos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_pedidoscompra'], [ 'description' => 'PedidosCompra', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_pedidospublico'], [ 'description' => 'PedidosPublico', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_pendentecontratos'], [ 'description' => 'PendenteContratos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_pesquisacliente'], [ 'description' => 'PesquisaCliente', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_precificador'], [ 'description' => 'Precificador', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_precificadorlite'], [ 'description' => 'Precificador Lite', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_produtos'], [ 'description' => 'Produtos', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_rastreabilidade'], [ 'description' => 'Rastreabilidade', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_semestre'], [ 'description' => 'Semestre', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_ultimoscadastros'], [ 'description' => 'UltimosCadastros', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas_validadecurta'], [ 'description' => 'ValidadeCurta', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'consultas'], [ 'description' => 'Menu Consultas', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_estoqueblqspark'], [ 'description' => 'Estoques Bloqueados Spark', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'logistica_romaneios'], [ 'description' => 'Cadastro de Romaneio', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_motivoxsolucao'], [ 'description' => 'Relação Motivo x Solução', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_sac'], [ 'description' => 'Análise SAC', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_bonificacaologistica'], [ 'description' => 'Análise Bonificação Logística', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'comercial_novoposicao'], [ 'description' => 'Novo Posição', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_bloqueiocredito'], [ 'description' => 'Bloqueio de Crédito', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'sac_encerrartarefa'], ['description' => 'Encerrar tarefas de outros usuários', 'type' => 'A']);
        Permission::updateOrCreate(['name' => 'analises_tabelacmed'], ['description' => 'Analise Tabela CMED', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_movimentacoesajustes'], ['description' => 'Análise Movimentacoes Ajustes', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_chamadosti'], ['description' => 'Chamados TI', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_lancamentoscontabeis'], ['description' => 'Lancamentos Contabeis', 'type' => 'M']);
        Permission::updateOrCreate(['name' => 'analises_campanhabicicletas'], ['description' => 'Campanha Bicicletas', 'type' => 'M']);

        // Reset cached roles and permissions
        app()[PermissionRegistrar::class]->forgetCachedPermissions();
    }
}
