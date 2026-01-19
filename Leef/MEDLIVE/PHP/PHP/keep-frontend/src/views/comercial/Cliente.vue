
<template>
    <v-container fluid>
        <v-snackbar
            v-model="snackbar"
            multi-line
            :timeout="5000"
        >
            Ligando para {{ callingNumber }}
            <v-btn
                color="green"
                text
                @click="snackbar = false"
            >
                Fechar
            </v-btn>
        </v-snackbar>  
        <!-- Opções superiores -->
        <v-row>
            <v-col>
                <div class="top-drawer">
                    <div class="halfCircle" id="ifilt" @click="change('filt')" v-if="false">
                        <v-icon :size="35">mdi-filter</v-icon>
                    </div>
                    <div class="halfCircle" id="icont" @click="contatos.popup = true">
                        <v-btn icon elevation="0">
                            <v-icon color="accent" size="35">mdi-phone-log</v-icon>
                        </v-btn>
                        <v-dialog v-model="contatos.popup" max-width="1300">
                            <v-card>
                                <v-toolbar dark color="primary" dense>
                                    <v-btn icon dark @click="contatos.popup = false">
                                        <v-icon>mdi-close</v-icon>
                                    </v-btn>
                                    <json-excel
                                        :data="contatos.dados">
                                        <v-btn icon dark @click="contatos.popup = false">
                                            <v-icon>mdi-download</v-icon>
                                        </v-btn>
                                    </json-excel>
                                    <v-toolbar-title>Contatos</v-toolbar-title>
                                    <v-spacer></v-spacer>
                                    <v-btn class="ma-2" text dark @click="contatos.popup = false; contatos.insercao.popup= true">
                                        <v-icon left>mdi-phone-plus</v-icon>Inserir Novo
                                    </v-btn>                                    
                                    <v-text-field
                                        v-model="contatos.search"
                                        prepend-icon="mdi-magnify"
                                        label="Buscar"
                                        single-line
                                        hide-details
                                        dense
                                        class="float-right search"
                                    />
                                </v-toolbar>
                                <v-card-text>
                                    <v-data-table
                                        :headers="contatos.headers"
                                        :items="contatos.dados"
                                        :search="contatos.search"
                                        :loading="contatos.loading"
                                        dense
                                    >
                                        <template v-slot:item.U5_FCOM1="{ item }">                                            
                                            <p>{{ item.U5_DDD +  ' ' + item.U5_FCOM1 }}</p>                                             
                                        </template>
                                        <template v-slot:item.U5_EMAIL="{ item }">
                                            <a :href="'mailto:' + item.U5_EMAIL">{{ item.U5_EMAIL }}</a>
                                        </template>
                                        <template v-slot:item.actions="{ item }">
                                            <v-btn small icon @click="call(item.U5_DDD + item.U5_FCOM1)"><v-icon color="green">mdi-phone</v-icon></v-btn>
                                            <v-btn small icon @click="openEditContato(item)"><v-icon color="blue">mdi-pencil</v-icon></v-btn>
                                            <v-btn small icon @click="confirmContatoDelet = true; recno_contato = item.R_E_C_N_O_"><v-icon color="red">mdi-trash-can</v-icon></v-btn>
                                        </template>
                                    </v-data-table>
                                </v-card-text>
                            </v-card>
                        </v-dialog>
                        <v-dialog v-model="contatos.insercao.popup" max-width="1300">
                            <v-card>
                                <v-toolbar dark color="primary" dense>
                                    <v-btn icon dark @click="contatos.insercao.popup = false; contatos.popup = true">
                                        <v-icon>mdi-close</v-icon>
                                    </v-btn>                                   
                                    <v-toolbar-title>Inserir Novo Contato</v-toolbar-title>
                                    <v-spacer></v-spacer>                                    
                                </v-toolbar>
                                <v-card-text>
                                    <v-container>
                                        <v-row>
                                            <v-col cols="7">
                                                <v-text-field v-model="contatos.insercao.nome" label="Nome"></v-text-field>
                                            </v-col>
                                            <v-col cols="1">
                                                <v-text-field v-model="contatos.insercao.ddd" label="DDD"></v-text-field>
                                            </v-col>
                                            <v-col cols="4">
                                                <v-text-field v-model="contatos.insercao.telefone" label="Telefone"></v-text-field>
                                            </v-col>
                                        </v-row>
                                        <v-row>
                                            <v-col cols="3">
                                                <v-text-field v-model="contatos.insercao.municipio" label="Município"></v-text-field>                                                
                                            </v-col>
                                            <v-col cols="1">
                                                <v-text-field v-model="contatos.insercao.estado" label="Estado"></v-text-field>
                                            </v-col>
                                            <v-col cols="2">
                                                 <v-text-field v-model="contatos.insercao.bairro" label="Bairro"></v-text-field>
                                            </v-col>  
                                             <v-col cols="6">
                                                 <v-text-field v-model="contatos.insercao.endereco" label="Endereço"></v-text-field>
                                            </v-col>                                             
                                        </v-row> 
                                        <v-row>
                                            <v-col cols="6">
                                                <v-text-field v-model="contatos.insercao.email" label="Email"></v-text-field>
                                            </v-col>
                                        </v-row>
                                        <v-row>
                                            <v-spacer></v-spacer>
                                            <v-btn color="primary" class="ma-2" @click="resetInsereContatos()">Voltar</v-btn>
                                            <v-btn color="primary" class="ma-2" @click="salvarContato(); resetInsereContatos()">Salvar</v-btn>
                                        </v-row>
                                    </v-container>                                                                                                                                                                                                                                                          
                                </v-card-text>

                            </v-card>
                        </v-dialog>
                    </div>
                    <div class="halfCircle" id="idocs" @click="documentosCliente.popup = true">
                        <v-btn icon elevation="0">
                            <v-icon color="accent" size="35">mdi-file</v-icon>
                        </v-btn>
                        <v-dialog v-model="documentosCliente.popup" max-width="1300">
                            <v-card>
                                <v-toolbar dark color="primary" dense>
                                    <v-btn icon dark @click="documentosCliente.popup = false">
                                        <v-icon>mdi-close</v-icon>
                                    </v-btn>
                                    <json-excel
                                        :data="documentosCliente.dados.documentos">
                                        <v-btn icon dark @click="documentosCliente.popup = false">
                                            <v-icon>mdi-download</v-icon>
                                        </v-btn>
                                    </json-excel>
                                    <v-toolbar-title>Documentos</v-toolbar-title>
                                    <v-spacer></v-spacer>
                                </v-toolbar>
                                <v-simple-table
                                    dense
                                    fixed-header>
                                    <template>
                                        <thead>
                                            <tr>
                                                <th class="text-left">Descrição</th>
                                                <th class="text-left">Validade</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr v-for="doc in documentosCliente.dados.documentos" :key="doc.descricao" v-bind:class="{ vencido: (new Date() > new Date(doc.validade))}">
                                                <td>{{ doc.descricao }}</td>
                                                <td>{{ new Date(doc.validade).toLocaleDateString() }}</td>
                                            </tr>
                                            <tr v-if="documentosCliente.dados.documentos.length == 0">
                                                <td colspan="2" class="text-center">Nenhum documento encontrado!</td>
                                            </tr>
                                        </tbody>
                                    </template>
                                </v-simple-table>
                            </v-card>
                        </v-dialog>
                    </div>
                </div>
                <div id="filt" class="hidden" v-if="false">
                    <base-card width="100%">
                        <div
                            style="display:flex; align-items:baseline; justify-content: space-evenly;padding-top:10px"
                        >
                            <h3>Produto:</h3>
                            <v-select style="max-width:200px;" solo dense></v-select>
                            <h3>Fabricante:</h3>
                            <v-select style="max-width:200px" solo dense></v-select>
                            <h3>Grupo Produto:</h3>
                            <v-select style="max-width:200px" solo dense></v-select>
                            <h3>Especialidade:</h3>
                            <v-select style="max-width:200px" solo dense></v-select>
                            <h3>Período:</h3>
                            <v-menu
                                ref="menuInsere"
                                v-model="filtros.menuPeriodo"
                                :close-on-content-click="false"
                                :return-value.sync="filtros.periodo"
                                transition="scale-transition"
                                offset-y
                                min-width="100px"
                            >
                                <template v-slot:activator="{ on }">
                                    <v-text-field
                                        style="max-width:150px"
                                        v-model="filtros.periodo"
                                        prepend-icon="event"
                                        solo
                                        readonly
                                        v-on="on"
                                    ></v-text-field>
                                </template>
                                <v-date-picker
                                    v-model="filtros.periodo"
                                    type="month"
                                    no-title
                                    scrollable
                                >
                                    <v-spacer></v-spacer>
                                    <v-btn
                                        text
                                        color="primary"
                                        @click="menuDataPeriodo = false"
                                    >Cancelar</v-btn>
                                    <v-btn
                                        text
                                        color="primary"
                                        @click="$refs.menuInsere.save(filtros.periodo)"
                                    >OK</v-btn>
                                </v-date-picker>
                            </v-menu>
                        </div>
                    </base-card>
                </div>
            </v-col>
        </v-row>

        <!-- Barra de dados do cliente -->
        <v-row>
            <v-col class="borda-texto">
                <h1>{{ dadosCliente.codigo }} / {{ dadosCliente.loja }} - {{ dadosCliente.nome }}</h1>
                <h1>Vendedor: {{ dadosVendedor.nome }}</h1>
            </v-col>
        </v-row>

        <!-- Situações -->
        <v-row>
            <v-col>
                <status-card icone="mdi-account-convert" cor="red">
                    <template v-slot:header>
                        <p>Status Cliente</p>
                    </template>
                    <template v-slot:subheader>
                        <h2>{{ statusCliente.situacao }}</h2>
                    </template>
                </status-card>
            </v-col>
            <v-col>
                <status-card icone="mdi-account-details" cor="blue">
                    <template v-slot:header>
                        <p>Situação Cadastral</p>
                    </template>
                    <template v-slot:subheader>
                        <h2>{{ documentosCliente.dados.situacao }}</h2>
                    </template>
                </status-card>
            </v-col>
            <v-col>
                <status-card icone="mdi-account-cash" cor="orange">
                    <template v-slot:header>
                        <p>Crédito</p>
                    </template>
                    <template v-slot:subheader>
                        <div style="display: flex; height:30px;">
                            <div style="width: 110px; display: block;">
                                <h2>
                                    <money :value="creditoCliente.info.limite"></money>
                                </h2>
                                <p style="font-size:10px">Limite</p>
                            </div>
                            <div style="width: 100px; display: block;" class="ml-2">
                                <h2>
                                    <money :value="creditoCliente.info.disponivel"></money>
                                </h2>
                                <p style="font-size:10px">Disponível</p>
                            </div>
                        </div>
                    </template>
                </status-card>
            </v-col>
            <v-col>
                <status-card icone="mdi-account-multiple-check" cor="green">
                    <template v-slot:header>
                        <p>Situação Financeiro</p>
                    </template>
                    <template v-slot:subheader>
                        <h2>{{ creditoCliente.info.situacao }}</h2>
                    </template>
                </status-card>
            </v-col>
            <v-col>
                <status-card icone="mdi-account-question" cor="pink">
                    <template v-slot:header>
                        <p>Classe do Cliente</p>
                    </template>
                    <template v-slot:subheader>
                        <h2>{{ dadosCliente.classe }}</h2>
                    </template>
                </status-card>
            </v-col>
            <v-col>
                <status-card icone="mdi-calendar-account" cor="yellow">
                    <template v-slot:header>
                        <p>Validade Curta</p>
                    </template>
                    <template v-slot:subheader>
                        <h2>{{ parseInt(dadosCliente.validadeCurta) }} Dias</h2>
                    </template>
                </status-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col cols="4">
                <base-card height="250">
                    <template v-slot:header>
                        <p>Dados Gerais</p>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="call(dadosCliente.telefone)">
                            <v-icon color="green" size="20">mdi-phone</v-icon>
                        </v-btn>
                        <v-btn icon target="_blank" :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + dadosCliente.recno">
                            <v-icon color="blue" size="20">mdi-open-in-new</v-icon>
                        </v-btn>
                        <hr width="100%" />
                    </template>
                    <template>
                        <div class="pa-2">
                            <p>Contato: {{ dadosCliente.contato }}</p>
                            <p>Telefone: {{dadosCliente.telefone }}</p>
                            <p>Endereço: {{ dadosCliente.endereco }} - {{ dadosCliente.bairro }}</p>
                            <p>Cidade/UF: {{ dadosCliente.cidade }} / {{ dadosCliente.estado }}</p>
                            <p>CNPJ: {{ dadosCliente.cnpj }}</p>
                        </div>
                    </template>
                </base-card>
            </v-col>
            <v-col cols="4">
                <base-card height="250">
                    <template v-slot:header>
                        <p>Perfil Recompra</p>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="openRecompra" elevation="0">
                            <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
                        </v-btn>
                        <hr width="100%" />
                    </template>
                    <template v-slot:subheader>
                        <v-row style="font-size:15px; margin-top:25px">
                            <v-col>
                                <p>Ultima Compra: {{ new Date(recorrenciaCliente.info.ultima).toLocaleDateString() }}</p>
                                <p>Sugestao contato: <b>{{ new Date(recorrenciaCliente.info.sugestao).toLocaleDateString() }}</b></p>        
                                <p>Ticker Médio: <b><money :value="recorrenciaCliente.info.ticket"></money></b></p>
                                <p>Perfil: <b>{{ recorrenciaCliente.info.perfil }}</b></p>
                            </v-col>
                            <v-col>
                                <p>PMRE / PMC: <b>{{ recorrenciaCliente.info.pmre }} / {{ recorrenciaCliente.info.pmc }}</b></p>
                                <p>Méd. Compras Mês: <b>{{ recorrenciaCliente.info.media_compras_mes }}</b></p>                                
                            </v-col>
                        </v-row>
                    </template>
                    <template v-slot:acoes>                        
                        <v-dialog v-model="recorrenciaCliente.popup" max-width="2000">
                            <v-card>
                                <v-toolbar dark color="primary">
                                    <v-btn icon dark @click="recorrenciaCliente.popup = false">
                                        <v-icon>mdi-close</v-icon>
                                    </v-btn>
                                    <json-excel
                                        :data="recorrenciaCliente.tabela.dados">
                                        <v-btn icon dark @click="recorrenciaCliente.popup = false">
                                            <v-icon>mdi-download</v-icon>
                                        </v-btn>
                                    </json-excel>
                                    <v-toolbar-title>Detalhes</v-toolbar-title>
                                    <v-spacer></v-spacer>
                                    <v-text-field
                                        v-model="recorrenciaCliente.tabela.search"
                                        prepend-icon="mdi-magnify"
                                        label="Buscar"
                                        single-line
                                        hide-details
                                        dense
                                        class="float-right search"
                                    />
                                </v-toolbar>
                                <v-card-text>
                                    <v-data-table
                                        :headers="recorrenciaCliente.tabela.headers"
                                        :items="recorrenciaCliente.tabela.dados"
                                        :search="recorrenciaCliente.tabela.search"
                                        :loading="recorrenciaCliente.tabela.loading"
                                    >
                                        <template v-slot:item.ticket_medio="{ item }">
                                            <money class="text-right" readonly :value="Number(item.ticket_medio)"></money>
                                        </template>
                                        <template v-slot:item.data="{ item }">
                                            <span>{{new Date(item.data).toLocaleDateString()}}</span>
                                        </template>
                                        <template v-slot:item.ult_compra="{ item }">
                                            <span>{{new Date(item.ult_compra).toLocaleDateString()}}</span>
                                        </template>
                                    </v-data-table>
                                </v-card-text>
                            </v-card>
                        </v-dialog>
                    </template>
                </base-card>
            </v-col>
            <v-col cols="4">
                <base-card height="250">
                    <template v-slot:header>
                        <p>Saldo Devedor</p>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="openTitulos" elevation="0">
                            <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
                        </v-btn>
                        <hr width="100%" />
                    </template>
                    <template>
                        <div class="pa-2 ml-6">
                            <div style="display:flex">
                                <div>
                                    <div>
                                        <h3>
                                            <money :value="creditoCliente.info.vencido"></money>
                                        </h3>
                                        <p>Vencido</p>
                                    </div>
                                    <div>
                                        <h3>
                                            <money :value="creditoCliente.info.avencer"></money>
                                        </h3>
                                        <p>A Vencer</p>
                                    </div>
                                </div>
                                <div class="mt-6">
                                    <h1>
                                        <money :value="creditoCliente.info.total_devedor"></money>
                                    </h1>
                                    <h3>Total</h3>
                                </div>
                            </div>
                        </div>
                    </template>
                    <template v-slot:acoes>                        
                        <v-dialog v-model="creditoCliente.popup" max-width="1300">
                            <v-card>
                                <v-toolbar dark color="primary">
                                    <v-btn icon dark @click="creditoCliente.popup = false">
                                        <v-icon>mdi-close</v-icon>
                                    </v-btn>
                                    <json-excel
                                        :data="creditoCliente.tabela.dados">
                                        <v-btn icon dark @click="creditoCliente.popup = false">
                                            <v-icon>mdi-download</v-icon>
                                        </v-btn>
                                    </json-excel>
                                    <v-toolbar-title>Títulos</v-toolbar-title>
                                    <v-spacer></v-spacer>
                                    <v-text-field
                                        v-model="creditoCliente.tabela.search"
                                        prepend-icon="mdi-magnify"
                                        label="Buscar"
                                        single-line
                                        hide-details
                                        dense
                                        class="float-right search"
                                    />
                                </v-toolbar>
                                <v-card-text>
                                    <v-data-table
                                        :headers="creditoCliente.tabela.headers"
                                        :items="creditoCliente.tabela.dados"
                                        :search="creditoCliente.tabela.search"
                                        :loading="creditoCliente.tabela.loading"
                                    >
                                        <template v-slot:item.E1_SALDO="{ item }">
                                            <money
                                                class="text-right"
                                                readonly
                                                :value="Number(item.E1_SALDO)"
                                            ></money>
                                        </template>
                                        <template v-slot:item.E1_VALOR="{ item }">
                                            <money
                                                class="text-right"
                                                readonly
                                                :value="Number(item.E1_VALOR)"
                                            ></money>
                                        </template>
                                    </v-data-table>
                                </v-card-text>
                            </v-card>
                        </v-dialog>
                    </template>
                </base-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col cols="4">
                <base-card height="350">
                    <template v-slot:header>
                        <v-toolbar elevation="0" :dense="true">
                            <v-toolbar-title>Evolução</v-toolbar-title>
                            <v-spacer></v-spacer>
                            <v-btn icon @click="openEvolucao" elevation="0">
                                <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
                            </v-btn>
                            <v-dialog v-model="desempenho.popup" max-width="1200">
                                <v-card>
                                    <v-toolbar dark color="primary">
                                        <v-btn icon dark @click="desempenho.popup = false">
                                            <v-icon>mdi-close</v-icon>
                                        </v-btn>
                                        <json-excel
                                            :data="desempenho.tabela.dados">
                                            <v-btn icon dark @click="desempenho.popup = false">
                                                <v-icon>mdi-download</v-icon>
                                            </v-btn>
                                        </json-excel>
                                        <v-toolbar-title>Vendas do Cliente</v-toolbar-title>
                                        <v-spacer></v-spacer>
                                        <v-text-field
                                            v-model="desempenho.tabela.search"
                                            prepend-icon="mdi-magnify"
                                            label="Buscar"
                                            single-line
                                            hide-details
                                            dense
                                            class="float-right search"
                                        />
                                    </v-toolbar>
                                    <v-card-text>
                                        <v-data-table
                                            :headers="desempenho.tabela.headers"
                                            :items="desempenho.tabela.dados"
                                            :search="desempenho.tabela.search"
                                            :loading="desempenho.tabela.loading"
                                        >
                                            <template v-slot:item.valor="{ item }">
                                                <money class="text-right" readonly :value="Number(item.valor)" ></money>
                                            </template>
                                            <template v-slot:item.frete="{ item }">
                                                <money class="text-right" readonly :value="Number(item.frete)" ></money>
                                            </template>
                                            <template v-slot:item.emissao="{ item }">
                                                <span>{{new Date(item.emissao).toLocaleDateString()}}</span>
                                            </template>
                                        </v-data-table>
                                    </v-card-text>
                                </v-card>
                            </v-dialog>
                        </v-toolbar>
                    </template>
                    <dx-chart id="chart" :data-source="desempenho.grafico.valores">
                        <dx-size v-once :height="280" />
                        <dx-common-series-settings
                            type="line"
                            :argument-field="desempenho.grafico.campobase"
                        >
                            <dx-label v-once :visible="true" :format="customLabel" />
                        </dx-common-series-settings>
                        <dx-series
                            v-for="metrica in desempenho.grafico.metricas"
                            :key="metrica.value"
                            :value-field="metrica.value"
                            :name="metrica.name"
                        />
                        <dx-legend
                            vertical-alignment="top"
                            horizontal-alignment="center"
                            item-text-position="right"
                        />
                    </dx-chart>
                </base-card>
            </v-col>
            <v-col cols="4">
                <base-card height="350">
                    <template v-slot:header>
                        <v-toolbar elevation="0" :dense="true">
                            <v-toolbar-title>Vendas x Classes</v-toolbar-title>
                            <v-spacer></v-spacer>
                            <v-btn icon @click="openVendaClasse" elevation="0">
                                <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
                            </v-btn>
                            <v-dialog v-model="vendasClasse.popup" max-width="700">
                                <v-card>
                                    <v-toolbar dark color="primary">
                                        <v-btn icon dark @click="vendasClasse.popup = false">
                                            <v-icon>mdi-close</v-icon>
                                        </v-btn>
                                        <json-excel
                                            :data="vendasClasse.tabela.dados">
                                            <v-btn icon dark @click="vendasClasse.popup = false">
                                                <v-icon>mdi-download</v-icon>
                                            </v-btn>
                                        </json-excel>
                                        <v-toolbar-title>Vendas do Cliente</v-toolbar-title>
                                        <v-spacer></v-spacer>
                                        <v-text-field
                                            v-model="vendasClasse.tabela.search"
                                            prepend-icon="mdi-magnify"
                                            label="Buscar"
                                            single-line
                                            hide-details
                                            dense
                                            class="float-right search"
                                        />
                                    </v-toolbar>
                                    <v-card-text>
                                        <v-data-table
                                            :headers="vendasClasse.tabela.headers"
                                            :items="vendasClasse.tabela.dados"
                                            :search="vendasClasse.tabela.search"
                                            :loading="vendasClasse.tabela.loading"
                                        >
                                            <template v-slot:item.area="{ item }">
                                                <money
                                                    class="text-right"
                                                    readonly
                                                    :value="item.area"
                                                ></money>
                                            </template>
                                        </v-data-table>
                                    </v-card-text>
                                </v-card>
                            </v-dialog>
                        </v-toolbar>
                    </template>
                    <dx-pie-chart
                        id="pie"
                        :data-source="vendasClasse.grafico.valores"
                        @legend-click="legendClickHandler($event)"
                        height="280"
                    >
                        <dx-series
                            :argument-field="vendasClasse.grafico.campobase"
                            value-field="area"
                        >
                            <dx-label :visible="true" :format="customLabel">
                                <dx-connector v-once :visible="true" />
                            </dx-label>
                        </dx-series>
                        <dx-size v-once :height="280" />
                        <dx-legend
                            vertical-alignment="top"
                            horizontal-alignment="center"
                            item-text-position="right"
                        />
                    </dx-pie-chart>
                </base-card>
            </v-col>
            <v-col cols="4">
                <base-card height="350">
                    <template v-slot:header>
                        <v-toolbar elevation="0" dense>
                            <span>Leitos</span>
                            <json-excel
                                :data="leitosCliente.dados">
                                <v-btn icon color="blue">
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-spacer></v-spacer>
                            <v-text-field
                                v-model="leitosCliente.search"
                                prepend-icon="mdi-magnify"
                                label="Buscar"
                                single-line
                                hide-details
                                dense
                                class="float-right search"
                            />
                        </v-toolbar>
                    </template>
                    <v-data-table
                        height="225"
                        dense
                        :headers="leitosCliente.headers"
                        :items="leitosCliente.dados"
                        :search="leitosCliente.search"
                        :loading="leitosCliente.loading"
                    />
                </base-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col cols="5">
                <base-card>
                    <template v-slot:header>
                        <v-toolbar elevation="0" dense>
                            <span>Potenciais de Venda</span>
                            <json-excel
                                :data="potencialVendas.dados">
                                <v-btn icon color="blue">
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-spacer></v-spacer>
                            <v-text-field
                                v-model="potencialVendas.search"
                                prepend-icon="mdi-magnify"
                                label="Buscar"
                                single-line
                                hide-details
                                dense
                                class="float-right search"
                            />
                        </v-toolbar>
                    </template>
                    <v-data-table
                        height="225"
                        dense
                        :headers="potencialVendas.headers"
                        :items="potencialVendas.dados"
                        :search="potencialVendas.search"
                        :loading="potencialVendas.loading"
                    />
                </base-card>
            </v-col>
            <v-col cols="7">
                <base-card>
                    <template v-slot:header>
                        <v-toolbar elevation="0" dense>
                            <span>Produtos Faturados</span>
                            <json-excel
                                :data="produtosFaturados.dados">
                                <v-btn icon color="blue">
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-spacer></v-spacer>
                            <v-text-field
                                v-model="produtosFaturados.search"
                                prepend-icon="mdi-magnify"
                                label="Buscar"
                                single-line
                                hide-details
                                dense
                                class="float-right search"
                            />
                        </v-toolbar>
                    </template>
                    <v-data-table
                        height="225"
                        dense
                        :headers="produtosFaturados.headers"
                        :items="produtosFaturados.dados"
                        :search="produtosFaturados.search"
                        :loading="produtosFaturados.loading"
                    >
                        <template v-slot:item.VlrUnitario="{ item }">
                            <money class="text-right" readonly :value="Number(item.VlrUnitario)"></money>
                        </template>
                        <template v-slot:item.Faturamento="{ item }">
                            <money class="text-right" readonly :value="Number(item.Faturamento)"></money>
                        </template>
                        <template v-slot:item.Qtde="{ item }">
                            <p>{{ parseInt(item.Qtde) }}</p>
                        </template>
                        <template v-slot:item.CodProduto="{ item }">
                            <v-btn icon @click="openProduto(item.CodProduto)" elevation="0">
                                <v-icon color="green" size="20">mdi-book-information-variant</v-icon>
                            </v-btn>
                        </template>
                    </v-data-table>
                    <v-dialog v-model="produtosFaturados.popup" max-width="1300">
                        <v-card>
                            <v-toolbar dark color="primary">
                                <v-btn icon dark @click="produtosFaturados.popup = false">
                                    <v-icon>mdi-close</v-icon>
                                </v-btn>
                                <json-excel
                                    :data="produtosFaturados.tabela.dados">
                                    <v-btn icon dark>
                                        <v-icon>mdi-download</v-icon>
                                    </v-btn>
                                </json-excel>
                                <v-toolbar-title>Detalhes</v-toolbar-title>
                                <v-spacer></v-spacer>
                                <v-text-field
                                    v-model="produtosFaturados.tabela.search"
                                    prepend-icon="mdi-magnify"
                                    label="Buscar"
                                    single-line
                                    hide-details
                                    dense
                                    class="float-right search"
                                />
                            </v-toolbar>
                            <v-card-text>
                                <v-data-table
                                    :headers="produtosFaturados.tabela.headers"
                                    :items="produtosFaturados.tabela.dados"
                                    :search="produtosFaturados.tabela.search"
                                    :loading="produtosFaturados.tabela.loading"
                                >
                                    <template v-slot:item.VlrUnitario="{ item }">
                                        <money
                                            class="text-right"
                                            readonly
                                            :value="Number(item.VlrUnitario)"
                                        ></money>
                                    </template>
                                    <template v-slot:item.Faturamento="{ item }">
                                        <money
                                            class="text-right"
                                            readonly
                                            :value="Number(item.Faturamento)"
                                        ></money>
                                    </template>
                                </v-data-table>
                            </v-card-text>
                        </v-card>
                    </v-dialog>
                </base-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col>
                <base-card>
                    <template v-slot:header>
                        <v-toolbar elevation="0" dense>
                            <span>Últimas Cotações</span>
                            <json-excel
                                :data="ultimasCotacoes.dados">
                                <v-btn icon color="blue">
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-spacer></v-spacer>
                            <v-text-field
                                v-model="ultimasCotacoes.search"
                                prepend-icon="mdi-magnify"
                                label="Buscar"
                                single-line
                                hide-details
                                dense
                                class="float-right search"
                            />
                        </v-toolbar>
                    </template>
                    <v-data-table
                        height="225"
                        dense
                        :headers="ultimasCotacoes.headers"
                        :items="ultimasCotacoes.dados"
                        :search="ultimasCotacoes.search"
                        :loading="ultimasCotacoes.loading"
                    >
                        <template v-slot:item.VALOR="{ item }">
                            <money class="text-right" readonly :value="Number(item.VALOR)"></money>
                        </template>
                        <template v-slot:item.VALOR_GANHO="{ item }">
                            <money class="text-right" readonly :value="Number(item.VALOR_GANHO)"></money>
                        </template>
                        <template v-slot:item.PERC_GANHO="{ item }">
                            <money class="text-right" readonly :value="Number(item.PERC_GANHO)"></money>
                        </template>
                        <template v-slot:item.UA_FRETE="{ item }">
                            <money class="text-right" readonly :value="Number(item.UA_FRETE)"></money>
                        </template>
                        <template v-slot:item.UA_DTLIM="{ item }">
                            <span>{{new Date(item.UA_DTLIM).toLocaleDateString()}}</span>
                        </template>
                        <template v-slot:item.UA_EMISSAO="{ item }">
                            <span>{{new Date(item.UA_EMISSAO).toLocaleDateString()}}</span>
                        </template>
                        <template v-slot:item.ACOES="{ item }">
                            <v-btn icon @click="openCotacao(item.UA_NUM)" elevation="0">
                                <v-icon color="green" size="20">mdi-open-in-new</v-icon>
                            </v-btn>
                        </template>
                    </v-data-table>
                    <v-dialog v-model="ultimasCotacoes.dialogo.open" max-width="1300">
                        <v-card>
                            <v-toolbar dark color="primary">
                                <v-btn icon dark @click="ultimasCotacoes.dialogo.open = false">
                                    <v-icon>mdi-close</v-icon>
                                </v-btn>
                                <v-toolbar-title>Cotação</v-toolbar-title>
                            </v-toolbar>
                            <v-card-text>
                                <v-row>
                                    <v-col>
                                        <v-text-field
                                            label="Número"
                                            readonly
                                            :value="ultimasCotacoes.dialogo.cabecalho.numero">
                                        </v-text-field>
                                    </v-col>
                                    <v-col>
                                        <v-text-field
                                            label="Validade"
                                            readonly
                                            :value="new Date(ultimasCotacoes.dialogo.cabecalho.validade).toLocaleDateString()">
                                        </v-text-field>
                                    </v-col>
                                    <v-col>
                                        <v-text-field
                                            label="Observação"
                                            readonly
                                            :value="ultimasCotacoes.dialogo.cabecalho.obs">
                                        </v-text-field>
                                    </v-col>
                                </v-row>
                                <v-data-table
                                    :headers="ultimasCotacoes.dialogo.itens.headers"
                                    :items="ultimasCotacoes.dialogo.itens.dados"
                                    :search="ultimasCotacoes.dialogo.itens.search"
                                    :loading="ultimasCotacoes.dialogo.itens.loading"
                                >
                                    <template v-slot:item.total="{ item }">
                                        <money class="text-right" readonly :value="Number(item.total)"></money>
                                    </template>
                                    <template v-slot:item.valor_unitario="{ item }">
                                        <money class="text-right" readonly :value="Number(item.valor_unitario)" ></money>
                                    </template>
                                </v-data-table>
                            </v-card-text>
                        </v-card>
                    </v-dialog>
                </base-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col cols="7">
                <info-card>
                    <template v-slot:header>
                        <h3>Chamados Sac</h3>
                        <json-excel
                            :data="chamadosSac.dados">
                            <v-btn icon dark style="position:absolute; left:83px; top:-18px">
                                <v-icon>mdi-download</v-icon>
                            </v-btn>
                        </json-excel>                        
                    </template>                    
                    <template>
                        <v-data-table
                            height="225"
                            dense
                            :headers="chamadosSac.headers"
                            :items="chamadosSac.dados"
                            :search="chamadosSac.search"
                            :loading="chamadosSac.loading"
                        >
                            <template v-slot:item.abertura="{ item }">
                                <span>{{ new Date(item.abertura).toLocaleDateString() }}</span>
                            </template>
                            <template v-slot:item.fim="{ item }">
                                <span>{{ new Date(item.fim).toLocaleDateString() }}</span>
                            </template>
                        </v-data-table>
                    </template>
                </info-card>
            </v-col>
            <v-col cols="5">
                <info-card>
                    <template v-slot:header>
                        <h3>Pedidos</h3>
                        <json-excel
                            :data="pedidos.dados">
                            <v-btn icon dark style="position:absolute; left:67px; top:-18px">
                                <v-icon>mdi-download</v-icon>
                            </v-btn>
                        </json-excel>
                    </template>
                    <template>
                        <v-data-table
                            height="225"
                            dense
                            :headers="pedidos.headers"
                            :items="pedidos.dados"
                            :search="pedidos.search"
                            :loading="pedidos.loading"
                        >
                            <template v-slot:item.recno="{ item }">
                                <v-btn icon :href="'http://consultas.medlive.local/pedidos/pedido.php?cod=' + item.pedido" target="_blank">
                                    <v-icon color="red">mdi-alert-octagon</v-icon>
                                </v-btn>
                            </template>
                            <template v-slot:item.emissao="{ item }">
                                <span>{{ new Date(item.emissao).toLocaleDateString() }}</span>
                            </template>
                            
                        </v-data-table>
                    </template>
                </info-card>
            </v-col>
        </v-row>

        <v-row>
            <v-col>
                <base-card height="350">
                    <template v-slot:header>
                        <v-toolbar elevation="0" dense>
                            <span>Últimas Visitas</span>
                            <json-excel
                                :data="ultimasVisitas.dados">
                                <v-btn icon color="blue">
                                    <v-icon>mdi-download</v-icon>
                                </v-btn>
                            </json-excel>
                            <v-spacer></v-spacer>
                            <v-text-field
                                v-model="ultimasVisitas.search"
                                prepend-icon="mdi-magnify"
                                label="Buscar"
                                single-line
                                hide-details
                                dense
                                class="float-right search"
                            />
                        </v-toolbar>
                    </template>
                    <v-data-table
                        height="225"
                        dense
                        :headers="ultimasVisitas.headers"
                        :items="ultimasVisitas.dados"
                        :search="ultimasVisitas.search"
                        :loading="ultimasVisitas.loading"
                    >
                        <template v-slot:item.id="{ item }">
                            <v-btn icon @click="ultimasVisitas.popup = true" elevation="0">
                                <v-icon color="primary" size="20">mdi-open-in-new</v-icon>
                            </v-btn>
                            <v-dialog v-model="ultimasVisitas.popup" max-width="800">
                                <v-card>
                                    <v-toolbar dark color="primary">
                                        <v-btn icon dark @click="ultimasVisitas.popup = false">
                                            <v-icon>mdi-close</v-icon>
                                        </v-btn>
                                        <v-toolbar-title>Detalhes</v-toolbar-title>
                                        <v-spacer></v-spacer>
                                    </v-toolbar>
                                    <v-card-text>
                                        <v-row>
                                            <v-text-field
                                                label="Data"
                                                readonly
                                                filled
                                                :value="new Date(item.data).toLocaleDateString()"  
                                            />
                                            <v-text-field
                                                label="Visitado"
                                                readonly
                                                filled
                                                :value="item.visitado"  
                                            />
                                            <v-text-field
                                                label="Tipo de Visita"
                                                readonly
                                                filled
                                                :value="item.tipo"  
                                            />
                                        </v-row>
                                        <v-row>
                                            <v-textarea
                                                readonly
                                                label="Relato"
                                                :value="item.relato"
                                            />
                                        </v-row>
                                        <v-row v-for="pergunta in item.perguntas" :key="pergunta.descricao">
                                            <v-textarea
                                                readonly
                                                :label="pergunta.descricao"
                                                :value="pergunta.resposta"
                                            />
                                        </v-row>
                                    </v-card-text>
                                </v-card>
                            </v-dialog>
                        </template>
                        <template v-slot:item.data="{ item }">
                            <span>{{ new Date(item.data).toLocaleString() }}</span>
                        </template>
                    </v-data-table>
                </base-card>
            </v-col>
        </v-row>

        <confirm-dialog v-model="confirmContatoDelet" @result="deleteContato" >
            <br>
            <h3>Confirma exclusão do contato?</h3>
            <br>
        </confirm-dialog>
    </v-container>
</template>

<script>
import Service from "@/services/ClienteService";
import CallService from '@/services/CallService'
import StatusCard from "@/components/StatusCard";
import BaseCard from "@/components/BaseCard";
import InfoCard from "@/components/InfoCard";
import ConfirmDialog from '@/components/Shared/ConfirmDialog'
import DxChart, {
    DxSize,
    DxSeries,
    DxLegend,
    DxCommonSeriesSettings,
    DxLabel
} from "devextreme-vue/chart";
import DxPieChart, { DxConnector } from "devextreme-vue/pie-chart";
import JsonExcel from 'vue-json-excel'

export default {
    name: "Cliente",
    components: {
        StatusCard,
        BaseCard,
        InfoCard,
        DxChart,
        DxSize,
        DxSeries,
        DxCommonSeriesSettings,
        DxLegend,
        DxLabel,
        DxPieChart,
        DxConnector,
        JsonExcel,
        ConfirmDialog
    },
    data() {
        return {
            confirmContatoDelet: false,
            recno_contato: null,
            dadosContato: {},
            idCliente: "",
            callingNumber: "",
            snackbar: false,
            filtros: {
                periodo: "",
                menuPeriodo: false
            },
            dadosCliente: {
                codigo: "",
                loja: "",
                nome: "",
                classe: "",
                validadeCurta: 0,
                telefone: "",
                contato: "",
                cidade: "",
                estado: "",
                endereco: "",
                bairro: "",
                cnpj: "",
                recno: 0
            },
            dadosVendedor: {
                codigo: "",
                nome: ""
            },
            statusCliente: {
                idcliente: "",
                data: "",
                dias_sem_compra: "",
                situacao: ""
            },
            documentosCliente: {
                popup: false,
                dados: {
                    situacao: "",
                    documentos: []
                }
            },
            creditoCliente: {
                popup: false,
                tabela: {
                    headers: [
                        {
                            text: "Número",
                            align: "center",
                            sortable: true,
                            value: "E1_NUM"
                        },
                        {
                            text: "Emissão",
                            align: "center",
                            sortable: true,
                            value: "E1_EMISSAO"
                        },
                        {
                            text: "Vencimento",
                            align: "center",
                            sortable: true,
                            value: "E1_VENCREA"
                        },
                        {
                            text: "Saldo",
                            align: "center",
                            sortable: true,
                            value: "E1_SALDO"
                        },
                        {
                            text: "Valor",
                            align: "center",
                            sortable: true,
                            value: "E1_VALOR"
                        }
                    ],
                    dados: [],
                    search: "",
                    loading: false
                },
                info: {
                    limite: 0,
                    disponivel: 0,
                    situacao: "",
                    avencer: 0,
                    vencido: 0,
                    total_devedor: 0
                }
            },
            recorrenciaCliente: {
                info: {
                    ultima: "",
                    perfil: "",
                    ticket: 0,
                    sugestao: ""
                },
                popup: false,
                tabela: {
                    headers: [
                        {
                            text: "Data",
                            align: "center",
                            sortable: true,
                            value: "data"
                        },
                        {
                            text: "Produto",
                            align: "center",
                            sortable: true,
                            value: "dsc_prod"
                        },
                        {
                            text: "Ult. Compra",
                            align: "center",
                            sortable: true,
                            value: "ult_compra"
                        },
                        {
                            text: "Dias Ult. Compra",
                            align: "center",
                            sortable: true,
                            value: "dias_ult_compra"
                        },
                        {
                            text: "Maior Dia",
                            align: "center",
                            sortable: true,
                            value: "maior_dia"
                        },
                        {
                            text: "Freq. Maior Dia",
                            align: "center",
                            sortable: true,
                            value: "freq_maior_dia"
                        },
                        {
                            text: "Perfil",
                            align: "center",
                            sortable: true,
                            value: "perfil"
                        },
                        {
                            text: "Ticket Médio",
                            align: "center",
                            sortable: true,
                            value: "ticket_medio"
                        },
                        {
                            text: "Qtd. Média",
                            align: "center",
                            sortable: true,
                            value: "qtd_media"
                        }
                    ],
                    dados: [],
                    search: "",
                    loading: false
                }
            },
            desempenho: {
                popup: false,
                grafico: {
                    valores: [],
                    campobase: "mes",
                    metricas: [{ value: "valor", name: "Vendas R$" }]
                },
                tabela: {
                    headers: [
                        {
                            text: "Número",
                            align: "center",
                            sortable: true,
                            value: "numero"
                        },
                        {
                            text: "Emissão",
                            align: "center",
                            sortable: true,
                            value: "emissao"
                        },
                        {
                            text: "Vendedor",
                            align: "center",
                            sortable: true,
                            value: "vendedor"
                        },
                        {
                            text: "Valor",
                            align: "center",
                            sortable: true,
                            value: "valor"
                        },
                        {
                            text: "Frete",
                            align: "center",
                            sortable: true,
                            value: "frete"
                        }
                    ],
                    dados: [],
                    search: "",
                    loading: false
                }
            },
            vendasClasse: {
                popup: false,
                grafico: {
                    valores: [{ nome: "Não definido", area: 100 }],
                    campobase: "nome"
                },
                tabela: {
                    headers: [
                        {
                            text: "Grupo",
                            align: "center",
                            sortable: true,
                            value: "nome"
                        },
                        {
                            text: "Valor",
                            align: "center",
                            sortable: true,
                            value: "area"
                        }
                    ],
                    dados: [],
                    search: "",
                    loading: false
                }
            },
            leitosCliente: {
                headers: [
                    {
                        text: "Especialidade",
                        align: "left",
                        sortable: true,
                        value: "especialidade"
                    },
                    {
                        text: "Total",
                        align: "center",
                        sortable: true,
                        value: "total"
                    },
                    {
                        text: "Part.",
                        align: "center",
                        sortable: true,
                        value: "particular"
                    },
                    {
                        text: "Sus",
                        align: "center",
                        sortable: true,
                        value: "sus"
                    }
                ],
                dados: [],
                search: "",
                loading: false
            },
            potencialVendas: {
                headers: [
                    {
                        text: "Produto",
                        align: "left",
                        sortable: true,
                        value: "produto"
                    },
                    {
                        text: "Especialidade",
                        align: "center",
                        sortable: true,
                        value: "especialidade"
                    },
                    {
                        text: "Já Comprou",
                        align: "center",
                        sortable: true,
                        value: "comprou"
                    }
                ],
                dados: [],
                search: "",
                loading: false
            },
            produtosFaturados: {
                popup: false,
                headers: [
                    {
                        text: "Produto",
                        align: "left",
                        sortable: true,
                        value: "Descricao"
                    },
                    {
                        text: "Qtd.",
                        align: "center",
                        sortable: true,
                        value: "Qtde"
                    },
                    {
                        text: "VlrUnit",
                        align: "center",
                        sortable: true,
                        value: "VlrUnitario"
                    },
                    {
                        text: "Fat.",
                        align: "center",
                        sortable: true,
                        value: "Faturamento"
                    },
                    {
                        text: "Ult/Compra",
                        align: "center",
                        sortable: true,
                        value: "UltimaCompra"
                    },
                    {
                        text: "Ações",
                        align: "center",
                        sortable: true,
                        value: "CodProduto"
                    }
                ],
                dados: [],
                search: "",
                loading: false,
                tabela: {
                    headers: [
                        {
                            text: "Nota Fiscal",
                            align: "center",
                            sortable: true,
                            value: "NF"
                        },
                        {
                            text: "Emissão",
                            align: "center",
                            sortable: true,
                            value: "DataEmissao"
                        },
                        {
                            text: "Quantidade",
                            align: "center",
                            sortable: true,
                            value: "Qtde"
                        },
                        {
                            text: "Valor Unitário",
                            align: "center",
                            sortable: true,
                            value: "VlrUnitario"
                        },
                        {
                            text: "Valor",
                            align: "center",
                            sortable: true,
                            value: "Faturamento"
                        }
                    ],
                    dados: [],
                    search: "",
                    loading: false
                }
            },
            ultimasCotacoes: {
                headers: [
                    {
                        text: "Data Limite.",
                        align: "center",
                        sortable: true,
                        value: "UA_DTLIM"
                    },
                    {
                        text: "Cotação",
                        align: "center",
                        sortable: true,
                        value: "UA_NUM"
                    },
                    {
                        text: "Situação",
                        align: "center",
                        sortable: true,
                        value: "UA_STATUS"
                    },
                    {
                        text: "Dt Emissão",
                        align: "center",
                        sortable: true,
                        value: "UA_EMISSAO"
                    },
                    {
                        text: "UF",
                        align: "center",
                        sortable: true,
                        value: "UA_ESTC"
                    },
                    {
                        text: "Valor Cotação",
                        align: "center",
                        sortable: true,
                        value: "VALOR"
                    },
                    {
                        text: "Valor Ganho",
                        align: "center",
                        sortable: true,
                        value: "VALOR_GANHO"
                    },
                    {
                        text: "% Ganho",
                        align: "center",
                        sortable: true,
                        value: "PERC_GANHO"
                    },
                    {
                        text: "Frete",
                        align: "center",
                        sortable: true,
                        value: "UA_FRETE"
                    },
                    {
                        text: "Ações",
                        align: "center",
                        sortable: false,
                        value: "ACOES"
                    }
                ],
                dados: [],
                search: "",
                loading: false,
                dialogo: {
                    open: false,
                    cabecalho: {
                        numero: '',
                        obs: '',
                        validade: ''
                    },
                    itens: {
                        headers: [
                            {
                                text: "Sequencia",
                                align: "start",
                                sortable: true,
                                value: "sequencia"
                            },
                            {
                                text: "Código",
                                align: "center",
                                sortable: true,
                                value: "codigo"
                            },
                            {
                                text: "Descrição",
                                align: "start",
                                sortable: true,
                                value: "descricao"
                            },
                            {
                                text: "Un.",
                                align: "start",
                                sortable: true,
                                value: "un"
                            },
                            {
                                text: "Quantidade",
                                align: "end",
                                sortable: true,
                                value: "quantidade"
                            },
                            {
                                text: "Preço Unit.",
                                align: "end",
                                sortable: true,
                                value: "valor_unitario"
                            },
                            {
                                text: "Total",
                                align: "end",
                                sortable: true,
                                value: "total"
                            }
                        ],
                        dados: [],
                        search: "",
                        loading: false
                    }
                }
            },
            chamadosSac: {
                headers: [
                    {
                        text: "Código",
                        align: "center",
                        sortable: true,
                        value: "id"
                    },
                    {
                        text: "Abertura",
                        align: "center",
                        sortable: true,
                        value: "abertura"
                    },
                    {
                        text: "Fim",
                        align: "center",
                        sortable: true,
                        value: "fim"
                    },
                    {
                        text: "Status",
                        align: "center",
                        sortable: true,
                        value: "status"
                    },
                    {
                        text: "Ocorrência",
                        align: "center",
                        sortable: true,
                        value: "ocorrencia"
                    },
                    {
                        text: "NF",
                        align: "center",
                        sortable: true,
                        value: "nf"
                    },
                    {
                        text: "Responável",
                        align: "center",
                        sortable: true,
                        value: "responsavel"
                    }
                ],
                dados: [],
                search: "",
                loading: false
            },
            pedidos: {
                headers: [
                    {
                        text: "Pedido",
                        align: "center",
                        sortable: true,
                        value: "pedido"
                    },
                    {
                        text: "emissao",
                        align: "center",
                        sortable: true,
                        value: "emissao"
                    },
                    {
                        text: "Status",
                        align: "center",
                        sortable: true,
                        value: "situacao"
                    },
                    {
                        text: "Vendedor",
                        align: "center",
                        sortable: true,
                        value: "vendedor"
                    },
                    {
                        text: "Ações",
                        align: "center",
                        sortable: false,
                        value: "recno"
                    }
                ],
                dados: [],
                search: "",
                loading: false
            },
            ultimasVisitas: {
                headers: [
                    {
                        text: "Data/Hora",
                        align: "center",
                        sortable: true,
                        value: "data"
                    },
                    {
                        text: "Visitado",
                        align: "center",
                        sortable: true,
                        value: "visitado"
                    },
                    {
                        text: "Relato",
                        align: "center",
                        sortable: false,
                        value: "relato"
                    },
                    {
                        text: "Ações",
                        align: "center",
                        sortable: false,
                        value: "id"
                    }
                ],
                dados: [],
                search: "",
                loading: false,
                popup: false,
            },
            contatos: {
                insercao: {
                    popup: false,
                    nome: '',
                    endereco: '',
                    bairro: '',
                    municipio: '',
                    estado: '',
                    ddd: '',
                    telefone: '',
                    email: ''
                },
                popup: false,                
                headers: [
                    {
                        text: "Nome",
                        align: "center",
                        sortable: true,
                        value: "U5_CONTAT"
                    },
                    {
                        text: "Endereço",
                        align: "center",
                        sortable: true,
                        value: "U5_END"
                    },
                    {
                        text: "Bairro",
                        align: "center",
                        sortable: true,
                        value: "U5_BAIRRO"
                    },
                    {
                        text: "Município",
                        align: "center",
                        sortable: true,
                        value: "U5_MUN"
                    },
                    {
                        text: "Estado",
                        align: "center",
                        sortable: true,
                        value: "U5_EST"
                    },
                    {
                        text: "Telefone",
                        align: "center",
                        sortable: true,
                        value: "U5_FCOM1"
                    },
                    {
                        text: "Email",
                        align: "center",
                        sortable: true,
                        value: "U5_EMAIL"
                    },
                    {
                        text: "Ações",
                        align: "center",                        
                        value: "actions"
                    }
                ],
                dados: [],
                search: "",
                loading: false
            }
        };
    },
    created() {
        this.idCliente = this.$route.params.id;
    },

    watch: {
        idCliente: function(newValue, oldValue) {
            if (newValue != oldValue) {
                this.getDadosCliente().then(() => {
                    this.getStatusCliente()
                    this.getDocumentos()
                    this.getSituacaoFinanceira()
                    this.getRecorrencia()
                    this.getDesempenho()
                    this.getVendasClasse()
                    this.getLeitos()
                    this.getProdutosFat()
                    this.getUltCotacao()
                    this.getChamados()
                    this.getPedidos()
                    this.getUltimasVisitas()
                    this.getContatos()
                    this.getPotencial()
                });
            }
        }
    },

    methods: {
        call(number){
            CallService.call(number).then(res=>{
                this.callingNumber = res.data.dados.destino
                this.snackbar = true
            })
        },
        getDadosCliente() {
            return Service.getCliente(this.idCliente).then(resp => {
                if (!resp.data.erro) {
                    const dados = resp.data.dados;
                    this.dadosCliente.codigo = dados.A1_COD;
                    this.dadosCliente.loja = dados.A1_LOJA;
                    this.dadosCliente.nome = dados.A1_NOME;
                    this.dadosCliente.classe = dados.A1_CLASVEN;
                    this.dadosCliente.validadeCurta = dados.A1_MDIAVLT;
                    this.dadosCliente.telefone = dados.A1_TEL;
                    this.dadosCliente.contato = dados.A1_CONTATO;
                    this.dadosCliente.cidade = dados.A1_MUN;
                    this.dadosCliente.estado = dados.A1_EST;
                    this.dadosCliente.cnpj = dados.A1_CGC;
                    this.dadosCliente.bairro = dados.A1_BAIRRO;
                    this.dadosCliente.recno = dados.R_E_C_N_O_
                    "";
                    if (dados.vendedor) {
                        this.dadosVendedor.codigo = dados.vendedor.A3_COD;
                        this.dadosVendedor.nome = dados.vendedor.A3_NOME;
                    }
                }
            });
        },
        getStatusCliente() {
            Service.getStatus(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    const dados = resp.data.dados;
                    this.statusCliente.idcliente = dados.idcliente;
                    this.statusCliente.data = dados.data;
                    this.statusCliente.dias_sem_compra = dados.dias_sem_compra;
                    this.statusCliente.situacao = dados.situacao;
                }
            });
        },
        getDocumentos() {
            Service.getDocumentos(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    const dados = resp.data.dados;
                    this.documentosCliente.dados = {
                        situacao: dados.situacao,
                        documentos: dados.documentos
                    };
                }
            });
        },
        getSituacaoFinanceira() {
            Service.getCredito(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.creditoCliente.info = resp.data.dados;
                }
            });
        },
        getRecorrencia() {
            Service.getRecorrencia(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.recorrenciaCliente.info = resp.data.dados;
                }
            });
        },
        customLabel(value) {
            return value.toLocaleString("pt-BR");
        },
        getDesempenho() {
            Service.getDesempenho(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.desempenho.grafico.valores = resp.data.dados;
                }
            });
        },
        legendClickHandler(e) {
            let series = null;
            if (e.component.NAME == "dxPieChart") {
                let arg = e.target;
                series = e.component.getAllSeries()[0].getPointsByArg(arg)[0];
            } else {
                series = e.target;
            }
            if (series.isVisible()) {
                series.hide();
            } else {
                series.show();
            }
        },
        getVendasClasse() {
            Service.getVendasClasse(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.vendasClasse.grafico.valores = resp.data.dados;
                }
            });
        },
        getLeitos() {
            this.leitosCliente.loading = true;
            Service.getLeitos(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.leitosCliente.dados = resp.data.dados;
                }
                this.leitosCliente.loading = false;
            });
        },
        getProdutosFat() {
            this.produtosFaturados.loading = true;
            Service.getProdutosFaturados(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.produtosFaturados.dados = resp.data.dados;
                }
                this.produtosFaturados.loading = false;
            });
        },
        getUltCotacao() {
            this.ultimasCotacoes.loading = true;
            Service.getUltCotacao(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.ultimasCotacoes.dados = resp.data.dados;
                }
                this.ultimasCotacoes.loading = false;
            });
        },
        getChamados() {
            this.chamadosSac.loading = true;
            Service.getChamados(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.chamadosSac.dados = resp.data.dados;
                }
                this.chamadosSac.loading = false;
            });
        },
        getPedidos() {
            this.pedidos.loading = true;
            Service.getPedidos(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.pedidos.dados = resp.data.dados;
                }
                this.pedidos.loading = false;
            });
        },
        getUltimasVisitas() {
            this.ultimasVisitas.loading = true;
            Service.getVisitas(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.ultimasVisitas.dados = resp.data.dados;
                }
                this.ultimasVisitas.loading = false;
            });
        },
        openTitulos() {
            this.creditoCliente.popup = true;
            this.creditoCliente.tabela.loading = true;
            Service.getTitulosAbertos(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.creditoCliente.tabela.dados = resp.data.dados;
                }
                this.creditoCliente.tabela.loading = false;
            });
        },
        openEvolucao() {
            this.desempenho.popup = true;
            this.desempenho.tabela.loading = true;
            Service.getDesempenho(
                this.dadosCliente.codigo,
                this.dadosCliente.loja,
                "analitico"
            ).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.desempenho.tabela.dados = resp.data.dados;
                }
                this.desempenho.tabela.loading = false;
            });
        },
        openVendaClasse() {
            this.vendasClasse.popup = true;
            this.vendasClasse.tabela.loading = true;
            Service.getVendasClasse(
                this.dadosCliente.codigo,
                this.dadosCliente.loja,
                "analitico"
            ).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.vendasClasse.tabela.dados = resp.data.dados;
                }
                this.vendasClasse.tabela.loading = false;
            });
        },
        openProduto(codigo) {
            this.produtosFaturados.popup = true;
            this.produtosFaturados.tabela.loading = true;
            Service.getProdutosFaturados(
                this.dadosCliente.codigo,
                this.dadosCliente.loja,
                codigo
            ).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.produtosFaturados.tabela.dados = resp.data.dados;
                }
                this.produtosFaturados.tabela.loading = false;
            });
        },
        getContatos() {
            this.contatos.loading = true;
            Service.getContatos(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.contatos.dados = resp.data.dados;
                }
                this.contatos.loading = false;
            });
        },
        openRecompra() {
            this.recorrenciaCliente.popup = true;
            this.recorrenciaCliente.tabela.loading = true;
            Service.getRecorrencia(
                this.dadosCliente.codigo,
                this.dadosCliente.loja,
                true
            ).then(resp => {
                if (!resp.data.erro && resp.data.dados.length > 0) {
                    this.recorrenciaCliente.tabela.dados = resp.data.dados;
                }
                this.recorrenciaCliente.tabela.loading = false;
            });
        },
        openCotacao(codigo) {
            this.ultimasCotacoes.dialogo.open = true;
            this.ultimasCotacoes.dialogo.loading = true;
            this.ultimasCotacoes.dialogo.itens.dados = []
            this.ultimasCotacoes.dialogo.cabecalho.numero = ''
            this.ultimasCotacoes.dialogo.cabecalho.validade = ''
            this.ultimasCotacoes.dialogo.cabecalho.obs = ''
            Service.getCotacaoDet(
                this.dadosCliente.codigo,
                this.dadosCliente.loja,
                codigo
            ).then(resp => {
                if (!resp.data.erro) {
                    this.ultimasCotacoes.dialogo.itens.dados = resp.data.dados.itens
                    this.ultimasCotacoes.dialogo.cabecalho.numero = resp.data.dados.numero
                    this.ultimasCotacoes.dialogo.cabecalho.validade = resp.data.dados.validade
                    this.ultimasCotacoes.dialogo.cabecalho.obs = resp.data.dados.obs
                }
                this.ultimasCotacoes.dialogo.loading = false;
            });
        },
        getPotencial() {
            this.potencialVendas.loading = true;
            Service.getPotencialVendas(
                this.dadosCliente.codigo,
                this.dadosCliente.loja
            ).then(resp => {
                if (!resp.data.erro) {
                    this.potencialVendas.dados = resp.data.dados;
                }
                this.potencialVendas.loading = false;
            });
        },
        resetInsereContatos(){
            this.contatos.insercao.popup = false
            this.contatos.popup = true
            this.contatos.insercao.nome = ''
            this.contatos.insercao.telefone = ''
            this.contatos.insercao.ddd = ''
            this.contatos.insercao.endereco = ''
            this.contatos.insercao.bairro = ''
            this.contatos.insercao.municipio = ''
            this.contatos.insercao.estado = ''
            this.contatos.insercao.email = ''
        },
        salvarContato(){            
            let obj = {}
            obj.U5_CLIENTE = this.dadosCliente.codigo
            obj.U5_LOJA = this.dadosCliente.loja
            if (this.contatos.insercao.nome != '') obj.U5_CONTAT = this.contatos.insercao.nome
            if (this.contatos.insercao.ddd != '') obj.U5_DDD = this.contatos.insercao.ddd
            if (this.contatos.insercao.telefone != '') obj.U5_FCOM1 = this.contatos.insercao.telefone
            if (this.contatos.insercao.email != '') obj.U5_EMAIL = this.contatos.insercao.email
            if (this.contatos.insercao.bairro != '') obj.U5_BAIRRO = this.contatos.insercao.bairro
            if (this.contatos.insercao.municipio != '') obj.U5_MUN = this.contatos.insercao.municipio
            if (this.contatos.insercao.estado != '') obj.U5_EST = this.contatos.insercao.estado
            if (this.contatos.insercao.endereco != '') obj.U5_END = this.contatos.insercao.endereco      
            
            if (this.recno_contato) {
                Service.editContato(this.recno_contato, obj).then(()=>{
                    this.getContatos()
                    this.contatos.insercao = {}
                    this.recno_contato = null
                })
            } else {
                Service.setContato(obj).then(()=>{
                    this.getContatos()
                    this.contatos.insercao = {}
                })
            }
        },
        deleteContato(event) {
            if (event) {
                Service.delContato(this.recno_contato).then(resp => {
                    this.getContatos();
                    this.recno_contato = null
                })
            }
        },
        openEditContato(item) { 
            this.recno_contato = item.R_E_C_N_O_

            if (item.U5_CONTAT != '') this.contatos.insercao.nome = item.U5_CONTAT
            if (item.U5_DDD != '') this.contatos.insercao.ddd = item.U5_DDD
            if (item.U5_FCOM1 != '') this.contatos.insercao.telefone = item.U5_FCOM1
            if (item.U5_EMAIL != '') this.contatos.insercao.email = item.U5_EMAIL
            if (item.U5_BAIRRO != '') this.contatos.insercao.bairro = item.U5_BAIRRO
            if (item.U5_MUN != '') this.contatos.insercao.municipio = item.U5_MUN
            if (item.U5_EST != '') this.contatos.insercao.estado = item.U5_EST
            if (item.U5_END != '') this.contatos.insercao.endereco = item.U5_END
            this.contatos.popup = false
            this.contatos.insercao.popup= true
        }
    }
};
</script>

<style scoped>
.vencido{
    color:red;
}
.borda-texto{
    font-size:14px;
    text-shadow: black 2px 3px 3px; 
}
s h3 {
    padding: 5px;
}
.tabela_chamados_sac {
    font-size: 10px;
}
.hidden {
    transition: 0.85s;
    height: 0px;
    opacity: 0;
}
.shown {
    margin-top: 10px;
    transition: 0.85s;
    height: 100px;
}
.top-drawer {
    margin-top: -36px;
    text-align: center;
    width: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
}
.active {
    transition: 0.65s;
    background: #00b8d4 !important;
}
.halfCircle {
    cursor: pointer;
    box-shadow: 2px 5px 8px 2px rgba(14, 13, 13, 0.45);
    color: black;
    height: 40px;
    width: 70px;
    border-radius: 0 0 150px 150px;
    transition: 0.65s;
    background: white;
}
.descricao_sac::-webkit-scrollbar {
    width: 0.4em;
}
.descricao_sac::-webkit-scrollbar-track {
    box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
    -webkit-box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
}
.descricao_sac::-webkit-scrollbar-thumb {
    background-color: grey;
    outline: 1px solid grey;
}
</style>

