//{IX} ================================================================================
//{IX} 000030 = User Function FBFAT01(cTpOper)
//{IX} 000061 = Static Function fLerAqruivo(cPortal,cArquivo,cTipo)
//{IX} 000387 = Static Function zNameFile(cString)
//{IX} 000402 = Static Function zlerAqrivo(cCaminho)
//{IX} 000424 = Static Function zConvNumerico(cSX3,cValor)
//{IX} 000435 = Static Function MenuDef()
//{IX} 000456 = Static Function ModelDef()
//{IX} 000484 = Static Function ViewDef()
//{IX} 000512 = Static Function fCriaZZ5()
//{IX} 000539 = Static Function fVisualizar()
//{IX} 000547 = Static Function fAlterar()
//{IX} 000556 = Static Function fExcluir()
//{IX} 000565 = Static Function fIncNota()
//{IX} 000653 = User Function FBFAT01M()
//{IX} 000657 = Static Function fPeMVC()
//{IX} 000714 = Static function fFTP(cOperacao)
//{IX} 000780 = Static function fGrvTabs(_aHead,_aCols)
//{IX} ================================================================================
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE "rwmake.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"
#INCLUDE "Totvs.ch"
#INCLUDE 'tbiconn.ch'
// ----------------------------------------------
// fonte original Paulo Soares 07/06/2022 14:08
// ----------------------------------------------
User Function FBFAT01F  // integracao protal FUNCIONAL
   LOcal CTITULO:=" "
   Local aArea   := GetArea()
   Local oBrowse
   //Private fLerAqruivo
   u_lfconout("")
   oBrowse := FWMBrowse():New()
   oBrowse:SetAlias("ZZ3")
   oBrowse:SetDescription(cTitulo)
   oBrowse:SetMenuDef('FBFAT01')
   oBrowse:AddLegend( "Empty(ZZ3->ZZ3_PEDIDO).AND.ZZ3->ZZ3_OK=='0'", "RED",  "Sem Pedido Vinculado" )
   oBrowse:AddLegend( "!Empty(ZZ3->ZZ3_PEDIDO).AND.ZZ3->ZZ3_OK=='0'", "YELLOW", "Com pedido, aguardando enviar retorno" )
   oBrowse:AddLegend( "!Empty(ZZ3->ZZ3_PEDIDO).AND.ZZ3->ZZ3_OK=='1'", "ORANGE", "Sem NF vinculada" )
   oBrowse:AddLegend( "!Empty(ZZ3->ZZ3_PEDIDO).AND.ZZ3->ZZ3_OK=='2'", "BLUE", "Com NF vinculada, aguardando enviar retorno" )
   oBrowse:AddLegend( "!Empty(ZZ3->ZZ3_PEDIDO).AND.ZZ3->ZZ3_OK=='3'", "GREEN", "Processo Concluido" )
   //oBrowse:AddLegend( "!Empty(ZZ3->ZZ3_NUMPED)", "GREEN",    "Concluido" )
   oBrowse:Activate()
   RestArea(aArea)
RETURN
User Function FBFAT01I  // integracao IQVIA
   Local cPortal:="IQVIA"
   Local cArquivo:=""
   Local aArea   := GetArea()
   u_lfconout("")
   fLerAqruivo(cPortal,cArquivo)
   RestArea(aArea)
RETURN
Static Function fLerAqruivo(cPortal,cArquivo,cTipo)
   Local lret:=.T.
   Local aArquivos:={}
   Local nX:=0
   Local nY:=0
   lOCAL nT:=0
   Local _aHead:={}
   Local _aCols:={}
   Local aArqLinhas:={}
   Local cCaminho:=" "
   Local nQtReg7:=0
   Local cNomeArq:=''
   Local cZZ3_NUMSEQ := ''
   Local cDirIni := GetTempPath()
   Local cTipArq := "Todas extensões (*.*) | Arquivos imagem (*.png) | Arquivos imagem (*.jpg)"
   Local cTitulo := "Seleção de Múltiplos Arquivos para Processamento"
   Local lSalvar := .F.
   Local cArqSel := ""
   Local cIndustry_code
   Local cOrder_code
   Local aPedidos:={}
   ///*Variaveis API*/
   DEFAULT cArquivo :='C:\TOTVS\PEDCHS_07752236000476_000000000002083.TXT'
   DEFAULT cPortal:="IQVIA"
   DEFAULT cTipo :='1'
   u_lfconout("")
   If cTipo='0' //Tipo de leitura Arquivo
      //Se não estiver sendo executado via job
      If ! IsBlind()
         //Chama a função para buscar arquivos
         cArqSel := tFileDialog(;
         cTipArq,;                  // Filtragem de tipos de arquivos que serão selecionados
         cTitulo,;                  // Título da Janela para seleção dos arquivos
         ,;                         // Compatibilidade
         cDirIni,;                  // Diretório inicial da busca de arquivos
         lSalvar,;                  // Se for .T., será uma Save Dialog, senão será Open Dialog
         GETF_MULTISELECT;          // Se não passar parâmetro, irá pegar apenas 1 arquivo; Se for informado GETF_MULTISELECT será possível pegar mais de 1 arquivo; Se for informado GETF_RETDIRECTORY será possível selecionar o diretório
         )
         If ! Empty(cArqSel)
            aArquivos:=Separa(cArqSel,';',.f.)
         EndIf
      else
         AADD(aArquivos,cArquivo)
      EndIf
      For nT:=1 to Len(aArquivos)
         _aHead:={}
         _aCols:={}
         cCaminho:=aArquivos[nT]
         cNomeArq:=zNameFile(cCaminho)
         If  Empty(cNomeArq)
            // Nome não encontrado
         EndIf
         // If ExistCpo("ZZ3", xFilial("ZZ3") + cNomeArq)
         // Registro ja existe
         // EndIf
         cZZ3_NUMSEQ:=GetSx8Num("ZZ3","ZZ3_NUMSEQ")
         ConfirmSx8()
         AADD(_aHead,{'ZZ3_FILIAL',xFilial("ZZ3")})
         AADD(_aHead,{'ZZ3_NUMSEQ',cZZ3_NUMSEQ})
         AADD(_aHead,{'ZZ3_OK','0'})
         AADD(_aHead,{'ZZ3_TIPO','1'})
         AADD(_aHead,{'ZZ3_PORTAL',cPortal})
         AADD(_aHead,{'ZZ3_NMARQI',cNomeArq})
         Do Case
            Case cPortal=='IQVIA'
               //################################################################################################
               //                                              IQVIA
               //#################################################################################################
               aArqLinhas:={}
               AADD(_aHead,{'ZZ3_LAB',SubStr(cNomeArq, 3, 3)})
               aArqLinhas:=zlerAqrivo(cCaminho)
               For Ny:=1 to Len(aArqLinhas)
                  Do Case
                     Case SubStr(aArqLinhas[ny],1,1)=='1' //REGISTRO IDENTIFICADOR DE ARQUIVO – CABEÇALHO
                        //REGISTRO IDENTIFICADOR DE ARQUIVO – CABEÇALHO
                        //    Campo |Descrição                                          Posição         |Tipo      | Tamanho |Formatação Conteúdo
                        //                1    |Tipo de registro                       | 1              | 1       |1        |1        |FIXO: 1
                        //  cZZ3_CNPJCL= 2    |CNPJ do cliente   *                    | 2              | 2       |1        |4 -      |CNPJ do cliente (Loja)
                        // ZZ3_TIPFAT=  3    |Tipo de faturamento                    |16              | 16      |1        |1 –      |Dentro do Estado 2 – Fora do Estado
                        //ZZ3_APONTA=  4    |Apontador dapromoção*                  | 17             |17       |13 -      |Código do apontador cadastro no operador
                        //            5    | Código de controle operação IQVIA     | 30 |A |2 -Reservado IQVIA
                        //     Tamanho do Registro - 31*/
                        AADD(_aHead,{'ZZ3_CNPJCL',SubStr(aArqLinhas[ny],2,14)})
                        AADD(_aHead,{'ZZ3_TIPFAT',SubStr(aArqLinhas[ny],16,1)})
                        AADD(_aHead,{'ZZ3_CLIENT',posicione('SA1',1,xFilial('SA1')+SubStr(aArqLinhas[ny],2,14),"A1_COD")})
                     Case SubStr(aArqLinhas[ny],1,1)=='2'
                        //                                        DADOS DO PEDIDO 1
                        //Campo         Descrição                           Posição Tipo Tamanho  Formatação Conteúdo
                        //1             Tipo de registro                    1         N    1 -     FIXO: 2
                        //2 ZZ3_CODPRJ  Código do projeto                   2         A    1 -     Código interno IQVIA
                        //3             NR_SEQ_PEDIDO_OL*                   3         A    15 -    Número do pedido da IQVIA PDV
                        //4 ZZ3_CNPJCD CNPJ CD (Centro de distribuição) *  18        A    14 -    Número do CNPJ do operador deDestino
                        //5             Filler                              32        A     8 -     Preencher com zeros
                        // AADD(_aHead,{'ZZ3_CODPRJ',SubStr(aArqLinhas[ny],2,1)})
                        AADD(_aHead,{'ZZ3_PVOL',SubStr(aArqLinhas[ny],3,15)})
                        AADD(_aHead,{'ZZ3_CNPJDI',SubStr(aArqLinhas[ny],18,14)})
                     Case SubStr(aArqLinhas[ny],1,1)=='3' //FATURAMENTO
                        //______________________________________________________________________________________________________________________________________________________
                        //|                                                      FATURAMENTO
                        //|Campo         |Descrição    |Posição|Tipo|Tamanho| Formatação Conteúdo
                        //|1          |Tipo de registro | 1  |N   |  1|  - FIXO: 3
                        //|2 ZZ3_TIPPAG          |Tipo de pagamento  | 2  |A   |  1| -  0 – Não disponível
                        //|          |                  2 – A prazo
                        //|          |                  3 – Prazo Determinado
                        //|          |                  4 – Bonificação
                        //|          |                  5 – Crédito
                        //|3 ZZ3_CODPRZ       |Código prazo determi| 3  |   N |  4|   -Código do prazo determinado conforme tabela de prazos
                        //|4 ZZ3_NUMDIA                         |Número de dia prazo | 7    |   N |     3| - Número de dias do prazo determinado preencher com zeros à esquerda.
                        //|5 ZZ3_PVBONI                         |Número do pedido prin| 10   |   N |    15| Número do pedido que originou a bonificação
                        //|__________________________________________________________________________________________________________________________________________________________*/
                        ///*0 – Não disponível
                        //1 – À vista
                        //2 – A prazo
                        //3 – Prazo Determinado
                        //4 – Bonificação
                        //5 – Crédito*/
                        AADD(_aHead,{'ZZ3_TIPPAG',SubStr(aArqLinhas[ny],2,1)})
                        AADD(_aHead,{'ZZ3_CODPRZ',SubStr(aArqLinhas[ny],3,4)})
                        AADD(_aHead,{'ZZ3_NUMDIA',SubStr(aArqLinhas[ny],7,3)})
                        AADD(_aHead,{'ZZ3_PVBONI',SubStr(aArqLinhas[ny],10,15)})
                     Case SubStr(aArqLinhas[ny],1,1)=='4'  //DADOS DO PEDIDO 2
                        //_______________________________________________________________________________________________________________________________________________________________
                        //|              DADOS DO PEDIDO 2
                        //|Campo                        |Descrição                                   |Posição |Tipo| Tamanho| Formatação Conteúdo
                        //|1                             |Tipo de registro                            |1       | N  | 1      |FIXO: 4
                        //|2  ZZ3_PEDCLI                 |Número do pedido cliente*                   |2       | A  | 15     |Código do pedido do cliente para ser impresso na nota fiscal.
                        //|3                             |Filler                                      |17      |A   | 15     |Preencher com zeros
                        //|__________________________________________________________________________________________________________________________________________________________________
                        AADD(_aHead,{'ZZ3_PEDCLI',SubStr(aArqLinhas[ny],2,15)})
                     Case SubStr(aArqLinhas[ny],1,1)=='5'
                        //_______________________________________________________________________________________________________________________________________________________________
                        //|              DATA DO PEDIDO
                        //|Campo                         |Descrição                                   |Posição |Tipo| Tamanho| Formatação Conteúdo
                        //|1                             |Tipo de registro                            |1       | N  | 1      |FIXO: 5
                        //|2  ZZ3_PEDCLI                 |Data                                        |2       | N  | 8      |Data de de geração
                        //|3                             |Filler                                      |17      |A   | 22     |Preencher com zeros
                        //|__________________________________________________________________________________________________________________________________________________________________
                        AADD(_aHead,{'ZZ3_DATA',SubStr(aArqLinhas[ny],2,8)})
                     Case SubStr(aArqLinhas[ny],1,1)=='6'//HORA DO PEDIDO
                        //_______________________________________________________________________________________________________________________________________________________________
                        //|              DATA DO PEDIDO
                        //|Campo                         |Descrição                                   |Posição |Tipo| Tamanho| Formatação Conteúdo
                        //|1                             |Tipo de registro                            |1       | N  | 1      |FIXO: 5
                        //|2  ZZ3_PEDCLI                 |Hora                                        |2       | N  | 6      |HOra de de geração
                        //|3                             |Filler                                      |17      |A   | 22     |Preencher com zeros
                        //|__________________________________________________________________________________________________________________________________________________________________
                        AADD(_aHead,{'ZZ3_HORAPE',SubStr(aArqLinhas[ny],2,6)})
                     Case SubStr(aArqLinhas[ny],1,1)=='7'//ITENS DO PEDIDO
                        //                             ITENS DO PEDIDO
                        //________________________________________________________________________________________________________________________
                        // Campo|  Descrição          |Posição  |Tipo|  Tamanho|Conteúdo
                        //   1  |Tipo de registro*      |1          |  N | 1  -  |FIXO: 7
                        //   2  |Código EAN do produto  |2          |  N | 13    |Código EAN do produto
                        //   3  |Quantidade*          |15      |  N | 8    |Quantidade solicitada do produto
                        //   4  |Tipo da ocorrência  |23      |  N | 2    |Reservado IQVIA
                        //   5  |Campo de controle IQVIA|25      |  A | 7    |Código do produto no IQVIA PDV
                        //   6  |Desconto do item      |32      |  N | 4  -  |Desconto em porcentagem para ser aplicado ao item
                        //   7  |reço do item          |36      |  N | 10  -  |Preço líquido do item para faturamento
                        //____________________________________________________________________________________________________________________________
                        _aItens:={}
                        AADD(_aItens,{'ZZ4_FILIAL',xFilial("ZZ4") })
                        AADD(_aItens,{'ZZ4_NUMSEQ',cZZ3_NUMSEQ })
                        AADD(_aItens,{'ZZ4_EAN',SubStr(aArqLinhas[ny],2,13)})
                        AADD(_aItens,{'ZZ4_QTAORI',SubStr(aArqLinhas[ny],15,8)})
                        AADD(_aItens,{'ZZ4_PDVPRO',SubStr(aArqLinhas[ny],25,7)})
                        AADD(_aItens,{'ZZ4_DESCON',SubStr(aArqLinhas[ny],32,4)})
                        AADD(_aItens,{'ZZ4_PRECO',SubStr(aArqLinhas[ny],36,10)})
                        AADD(_aCols,_aItens)
                        nQtReg7++
                     Case SubStr(aArqLinhas[ny],1,1)=='8' //RODAPÉ
                        // RODAPÉ
                        //__________________________________________________________________________________________________
                        // Campo| Descrição          |Posição  |Tipo|Tamanho|Conteúdo
                        //     1|Tipo de registro      |1          |N   |1  - | FIXO: 8
                        //    2 |Quantidade de  itens  |2       |N   |2  - | Quantidade de registros tipo 7
                        //    3 |Filler              |4          |N   |28  - | Preencher com zeros
                        //__________________________________________________________________________________________________
                        AADD(_aHead,{'ZZ3_TOTITN',SubStr(aArqLinhas[ny],2,2)})
                     Case SubStr(aArqLinhas[ny],1,1)=='9' .AND. SubStr(aArqLinhas[ny],2,1)=='1'   //DADOS DO CLIENTE
                        //                             ITENS DO PEDIDO
                        //________________________________________________________________________________________________________________________
                        // Campo|  Descrição          |Posição  |Tipo|Tamanho|Conteúdo
                        //  1   |Tipo de registro       |1          |N   | 2 -   |FIXO: 91
                        //  2   |Nome Fantasia          |3          |A   |50 -   |Nome Fantasia do Cliente
                        //  3   |Razão Social           |53         |A   |50 -   |Razão Social do Cliente
                        //  4   |E-Mail                 |103        |A   |50 -   |E-Mail do Cliente
                        AADD(_aHead,{'ZZ3_CLNOME',SubStr(aArqLinhas[ny],3,50)})
                        AADD(_aHead,{'ZZ3_CLRAZA',SubStr(aArqLinhas[ny],53,50)})
                        AADD(_aHead,{'ZZ3_CLMAIL',SubStr(aArqLinhas[ny],103,50)})
                     Case SubStr(aArqLinhas[ny],1,1)=='9' .AND. SubStr(aArqLinhas[ny],2,1)=='2'   //DADOS COMPLEMENTAIS DO CLIENTE
                        //________________________________________________________________________________________________________________________
                        // Campo|  Descrição          |Posição  |Tipo|Tamanho|Conteúdo
                        //    1 |Tipo de registro       |1          |N   |2 -    |FIXO: 92
                        //    2 |Bandeira               |3          |A   |50 -   |Bandeira para agrupamento do CNPJ
                        //    3 |CEP                    |53         |A   |8 -    |CEP de Cadastro do CNPJ
                        //    4 |UF                     |61         |A   |2 -    |UF de Cadastro do CNPJ
                        //    5 |Cidade                 |63         |A   |50 -   |Cidade de Cadastro do CNPJ
                        //________________________________________________________________________________________________________________________
                        AADD(_aHead,{'ZZ3_CEP',SubStr(aArqLinhas[ny],53,8)})
                        AADD(_aHead,{'ZZ3_UF',SubStr(aArqLinhas[ny],61,2)})
                        AADD(_aHead,{'ZZ3_CIDADE',SubStr(aArqLinhas[ny],63,50)})
                     Case SubStr(aArqLinhas[ny],1,1)=='9' .AND. SubStr(aArqLinhas[ny],2,1)=='3'   //ENDEREÇO DO CLIENTE
                        //________________________________________________________________________________________________________________________
                        // Campo|  Descrição          |Posição|Tipo|Tamanho|Conteúdo
                        //    1 | Tipo de registro  |1   |N   |2   -  FIXO: 93
                        //    2 | Bairro              |3      |A   |50   -  Bairro de Cadastro do CNPJ
                        //    3 | Tipo              |53  |A  10   -  Tipo de Endereço: Rua, Avenida ou Alameda
                        //    4 | Logradouro          |63  |A  100   -  Logradouro de Cadastro do CNPJ
                        //    5 | Número  163  N  5   -  Número de Cadastro do CNPJ
                        //________________________________________________________________________________________________________________________
                        AADD(_aHead,{'ZZ3_BAIRRO',SubStr(aArqLinhas[ny],3,50)})
                        AADD(_aHead,{'ZZ3_TIPOEN',SubStr(aArqLinhas[ny],53,10)})
                        AADD(_aHead,{'ZZ3_LOGRAD',SubStr(aArqLinhas[ny],63,100)})
                        AADD(_aHead,{'ZZ3_NUMEND',SubStr(aArqLinhas[ny],163,5)})
                     Case SubStr(aArqLinhas[ny],1,1)=='9' .AND. SubStr(aArqLinhas[ny],2,1)=='4'   //OBSERVAÇÕES DO PEDIDO
                        AADD(_aHead,{'ZZ3_OBS',SubStr(aArqLinhas[ny],3,198)})
                  EndCase
               Next Ny
               //################################################################################################
               //                                              FIM CASE IQVIA
               //#################################################################################################
         EndCase
         fGrvTabs(_aHead,_aCols)
      Next nT
   ElseIf cTipo='1' //Api
      //_______________________________________________________________________________________________________________________
      //Campo                             |Tipo     |
      //__________________________________|_________|__________________________________________________________________________
      //id                              |Int   |Id do pedido na Fidelize
      //order_code                      |Int   |Código do pedido na Indústria
      //tradetools_created_at Datetime |Data/hora| da criação do pedido na Indústria
      //notification_obs                  |String   |Informação sobre o envio do pedido por notificação.
      //notification_status              |NotificationStatusEnum Status do sobre o envio por notificação de pedidos (SENDING, SENT ou FAILED)
      //industry_code                  |String   |Sigla da Indústria
      //customer_code                  |String   |CNPJ do Cliente
      //customer_alternative_code|      |String   |Código de cadastro do PDV na Indústria
      //customer_email                 |String   |EmaiL do Cliente
      //distribution_center_code          |String   |CNPJ do distribuidor
      //order_payment_term             |String   |Prazo Negociado
      //commercial_condition_code         |String   |Condição Comercial
      //customer_order_code             |String   |Código de pedido no Cliente
      //estination_customer             |String   |CNPJ ou CPF de destino
      //profit_share_margin             |Float   |Margem
      //is_free_good_discount          |Boolean  |Pedido bonificado (true or false)
      //recalculates_discount             |Boolean  |Recálculo de desconto (true or false)
      //customer_code_type             |String   |Tipo do cliente (PJ quando usado CNPJ / PF quando usado CPF)
      //indicator                      |String   |Indicador Comercial (Peculiaridade de alguns distribuidores.)
      //salesman_code                  |String   |Código do TeleOperador (Peculiaridade de alguns distribuidores.)
      //scheduled_delivery_order         |Boolean  |Venda com entrega programada
      //sends_either_value_or_discount  |Boolean  |Envia preço ou desconto (true or false)
      //source                         |OrderSourceEnum Origem do pedido (CANAL_AUTORIZADOR ou TRADETOOLS)
      //sends_only_discount:              |Boolean  |Envia somente desconto (true or false)
      //additional_information          |String   |Informação adicional
      //wholesaler_branch_code         |String   |CNPJ da Filial do distribuidor
      //wholesaler_code                 |String   |Código do atacadista (exemplo: CNPJ no Brasil)
      //status                          |OrderStatusEnum status do pedido
      //ean                              |String   |EAN do produto
      //gross_value                     |Float   |Valor bruto
      //industry_code                     |String   |Sigla da Indústria
      //amount                          |Int   |Quantidade do produto
      //discount_percentage             |Float   |Percentual do desconto
      //net_value Float                 |Valor    |líquido
      //monitored                      |Boolean  |Produto monitorado (true or false)
      cZZ3_NUMSEQ:=GetSx8Num("ZZ3","ZZ3_NUMSEQ")
      ConfirmSx8()
      AADD(_aHead,{'ZZ3_FILIAL',xFilial("ZZ3")})
      AADD(_aHead,{'ZZ3_NUMSEQ',cZZ3_NUMSEQ})
      AADD(_aHead,{'ZZ3_OK','0'})
      AADD(_aHead,{'ZZ3_TIPO','1'})
      AADD(_aHead,{'ZZ3_PORTAL',cPortal})
      aPametros:={}
      //Filtra pedidos
      // Formato de data "2020-04-01
      cNbegin_date:=dtos(dDatabase-30)
      cNbegin_date:=SubStr(cNbegin_date, 1, 4)+'-'+SubStr(cNbegin_date, 5, 2)+'-'+SubStr(cNbegin_date, 7, 2)
      cNend_date:=dtos(dDatabase+30)
      cNend_date:=SubStr(cNend_date, 1, 4)+'-'+SubStr(cNend_date, 5, 2)+'-'+SubStr(cNend_date, 7, 2)
      AADD(aPametros,{'nbegin_date',cNbegin_date})
      AADD(aPametros,{'nend_date',cNend_date})
      U_FBFAT06('Orders',aPametros,@aPedidos)
      For nX:=1 To Len(aPedidos)
         _aHead:={}
         _aCols:={}
         cIndustry_code:=aPedidos[nX]['industry_code']
         AADD(_aHead,{'ZZ3_LAB',cIndustry_code}) //industry_code                  |String   |Sigla da Indústria
         AADD(_aHead,{'ZZ3_CNPJCL',aPedidos[nX]['customer_code']}) //customer_code                  |String   |CNPJ do Cliente
         AADD(_aHead,{'ZZ3_CLIENT',posicione('SA1',1,xFilial('SA1')+aPedidos[nX]['customer_code'],"A1_COD")})
         //AADD(_aHead,{'ZZ3_TIPFAT',SubStr(aArqLinhas[ny],16,1)})
         //AADD(_aHead,{'ZZ3_PVOL',SubStr(aArqLinhas[ny],3,15)})
         //AADD(_aHead,{'ZZ3_TIPPAG',SubStr(aArqLinhas[ny],2,1)})
         //AADD(_aHead,{'ZZ3_CODPRZ',SubStr(aArqLinhas[ny],3,4)})
         //AADD(_aHead,{'ZZ3_NUMDIA',SubStr(aArqLinhas[ny],7,3)})
         //AADD(_aHead,{'ZZ3_PVBONI',SubStr(aArqLinhas[ny],10,15)})
         AADD(_aHead,{'ZZ3_CNPJDI',aPedidos[nX]['distribution_center_code']})  //distribution_center_code  String CNPJ do distribuidor
         cOrder_code:=aPedidos[nX]['customer_order_code']
         AADD(_aHead,{'ZZ3_PEDCLI',cOrder_code}) //customer_order_code String Código de pedido no Cliente
         //AADD(_aHead,{'ZZ3_DATA',SubStr(aArqLinhas[ny],2,8)}) //tradetools_created_at Datetime Data/hora da criação do pedido na Indústria
         //AADD(_aHead,{'ZZ3_HORAPE',SubStr(aArqLinhas[ny],2,6)})//tradetools_created_at Datetime Data/hora da criação do pedido na Indústria
         //AADD(_aHead,{'ZZ3_CLNOME',SubStr(aArqLinhas[ny],3,50)})
         //AADD(_aHead,{'ZZ3_CLRAZA',SubStr(aArqLinhas[ny],53,50)})
         //AADD(_aHead,{'ZZ3_CLMAIL',SubStr(aArqLinhas[ny],103,50)})
         aProdutos:=aPedidos[nX]['products']
         For nY:=1 To Len(aProdutos)
            _aItens:={}
            AADD(_aItens,{'ZZ4_FILIAL',xFilial("ZZ4") })
            AADD(_aItens,{'ZZ4_NUMSEQ',cZZ3_NUMSEQ })
            AADD(_aItens,{'ZZ4_EAN',aProdutos[nY]['ean']})
            AADD(_aItens,{'ZZ4_QTAORI',aProdutos[nY]['amount']})
            AADD(_aItens,{'ZZ4_PDVPRO',SubStr(aArqLinhas[ny],25,7)})
            AADD(_aItens,{'ZZ4_DESCON',aProdutos[nY]['discount_percentage']})
            AADD(_aItens,{'ZZ4_PRECO',aProdutos[nY]['net_value']})
            AADD(_aCols,_aItens)
         Next nY
         fGrvTabs(_aHead,_aCols)
         aPametros:={}
         //Método marcar pedido como importado
         AADD(aPametros,{'order_code',cOrder_code})
         AADD(aPametros,{'industry_code',cIndustry_code})
         U_FBFAT06('SetOrderAsImported',aPametros,@aPedidos)
      Next nX
   EndIf
RETURN lret
Static Function zNameFile(cString)
   Local aArea      := GetArea()
   Local cStringNov := ""
   Local nRat
   Local cStr:="\"
   Default cString  := ""
   u_lfconout("")
   //Se houver dados
   If ! Empty(cString)
      //Pega o conteúdo original e joga na nova variável
      nRat:=RAT(cStr,cString)
      cStringNov := SubStr(cString, nRat+1)
   EndIf
   RestArea(aArea)
Return cStringNov
Static Function zlerAqrivo(cCaminho)
   Local aRet:={}
   Local cLinAtu:=" "
   u_lfconout("")
   //Definindo o arquivo a ser lido
   oFile := FWFileReader():New(cCaminho)
   //Se o arquivo pode ser aberto
   If (oFile:Open())
      //Se não for fim do arquivo
      If ! (oFile:EoF())
         //Enquanto houver linhas a serem lidas
         While (oFile:HasLine())
            //Buscando o texto da linha atual
            cLinAtu := oFile:GetLine()
            //Mostrando a linha no console.log
            ConOut("Linha: " + cLinAtu)
            AADD(aRet,cLinAtu)
         EndDo
      EndIf
      //Fecha o arquivo e finaliza o processamento
      oFile:Close()
   EndIf
Return aRet
Static Function zConvNumerico(cSX3,cValor)
   Local nRet :=0
   Local nDecimal := GetSx3Cache(AllTrim(cSX3),"X3_DECIMAL")
   Local  nPos:=0
   u_lfconout("")
   If nDecimal>0
      nPos:=Len(cValor)-nDecimal
      nRet:=   Val(SubStr(cValor, 1,nPos)  +"."+SubStr(cValor, nPos+1))
   else
      nRet:=Val(cValor)
   EndIf
Return nRet
Static Function MenuDef()
   Local aRot := {}
   Local aSubRot := {}
   u_lfconout("")
   //Adicionando opções
   ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.FBFAT01' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
   ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.FBFAT01' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
   ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.FBFAT01' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
   ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.FBFAT01' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
   ADD OPTION aRot TITLE 'Cad. Integrador'  ACTION 'U_FBFAT03()'  OPERATION 4 ACCESS 0
   //Adiciona o arrya do submenu a opção do menu
   ADD OPTION aSubRot TITLE 'Ler Arquivo Manual'    ACTION 'StaticCall( FBFAT01, fLerAqruivo)'   OPERATION 4 ACCESS 0
   ADD OPTION aSubRot TITLE 'Ler Arquivo FTP'    ACTION 'StaticCall( FBFAT01, fFTP,"0")'   OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Ler Arquivo'    ACTION aSubRot         OPERATION 9 ACCESS 0
   ADD OPTION aRot TITLE 'Atender pedido'  ACTION 'StaticCall( FBFAT01, fCriaZZ5)'  OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Visualizar todas NFs'  ACTION 'U_FBFAT02()'  OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Incluir NF'  ACTION 'StaticCall( FBFAT01, fIncNota)'  OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Alterar NF'  ACTION 'StaticCall( FBFAT01, fAlterar)'  OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Excluir NF'  ACTION 'StaticCall( FBFAT01, fExcluir)'  OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Enviar NF Lab.'  ACTION 'StaticCall( FBFAT02, fEnvNfLab,ZZ3->ZZ3_NUMSEQ,.F.)'  OPERATION 4 ACCESS 0
   ADD OPTION aRot TITLE 'Imprime NF.'  ACTION 'U_FBFIN01()'  OPERATION 4 ACCESS 0
Return aRot
Static Function ModelDef()
   Local oModel         := Nil
   Local oStPai         := FWFormStruct(1, 'ZZ3')
   Local oStFilho     := FWFormStruct(1, 'ZZ4')
   Local aZZ4Rel        := {}
   u_lfconout("")
   //Definições dos campos
   oStPai:SetProperty('ZZ3_NUMSEQ',    MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
   oStPai:SetProperty('ZZ3_NUMSEQ',    MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'GetSXENum("ZZ3", "ZZ3_NUMSEQ")'))       //Ini Padrão
   // oStPai:SetProperty('ZZ2_CODART',   MODEL_FIELD_VALID,   FwBuildFeature(STRUCT_FEATURE_VALID,   'ExistCpo("ZZ1", M->ZZ2_CODART)'))      //Validação de Campo
   // oStFilho:SetProperty('ZZ3_CODCD',  MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
   // oStFilho:SetProperty('ZZ3_CODCD',  MODEL_FIELD_OBRIGAT, .F. )                                                                          //Campo Obrigatório
   // oStFilho:SetProperty('ZZ3_CODART', MODEL_FIELD_OBRIGAT, .F. )                                                                          //Campo Obrigatório
   //oStFilho:SetProperty('ZZ4_SEQITE', MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'u_zZ4seq()'))                         //Ini Padrão
   //Criando o modelo e os relacionamentos
   oModel := MPFormModel():New('FBFAT01M')
   oModel:AddFields('ZZ3MASTER',/*cOwner*/,oStPai)
   oModel:AddGrid('ZZ4DETAIL','ZZ3MASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence
   //Fazendo o relacionamento entre o Pai e Filho
   aAdd(aZZ4Rel, {'ZZ4_FILIAL','ZZ3_FILIAL'} )
   aAdd(aZZ4Rel, {'ZZ4_NUMSEQ',    'ZZ3_NUMSEQ'})
   oModel:SetRelation('ZZ4DETAIL', aZZ4Rel, ZZ4->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado
   //oModel:GetModel('ZZ3MASTER'):SetUniqueLine({"ZZ3_NMARQI"})    //Não repetir informações ou combinações {"CAMPO1","CAMPO2","CAMPOX"}
   oModel:SetPrimaryKey({})
   //Setando as descrições
   oModel:SetDescription("Cadastro de integração")
   oModel:GetModel('ZZ3MASTER'):SetDescription('Cadastro')
   oModel:GetModel('ZZ4DETAIL'):SetDescription('Itens')
Return oModel
Static Function ViewDef()
   Local oView        := Nil
   Local oModel        := FWLoadModel('FBFAT01')
   Local oStPai        := FWFormStruct(2, 'ZZ3')
   Local oStFilho    := FWFormStruct(2, 'ZZ4')
   u_lfconout("")
   //Criando a View
   oView := FWFormView():New()
   oView:SetModel(oModel)
   oView:AddField('VIEW_ZZ3',oStPai,'ZZ3MASTER')
   oView:AddGrid('VIEW_ZZ4',oStFilho,'ZZ4DETAIL')
   oView:CreateHorizontalBox('CABEC',30)
   oView:CreateHorizontalBox('GRID',70)
   oView:SetOwnerView('VIEW_ZZ3','CABEC')
   oView:SetOwnerView('VIEW_ZZ4','GRID')
   oView:EnableTitleView('VIEW_ZZ3','Cadastro Arquivo')
   oView:EnableTitleView('VIEW_ZZ4','Itens do Arquivo')
   oView:AddIncrementField( 'VIEW_ZZ4', 'ZZ4_SEQITE' )
   oView:SetCloseOnOk({||.T.})
   oStFilho:RemoveField('ZZ4_NUMSEQ')
   oStFilho:RemoveField('ZZ4_FILIAL')
   //oStFilho:RemoveField('ZZ3_CODCD')
Return oView
Static Function fCriaZZ5()
   u_lfconout("")
   If !Empty(ZZ3->ZZ3_PEDIDO).or.!Empty(ZZ3->ZZ3_PEDCLI)
      DbSelectArea("ZZ4")
      ZZ4->(DbSetOrder(1))
      ZZ4->(MsSeek(xFilial("ZZ4") + ZZ3->ZZ3_NUMSEQ))
      While !ZZ4->(Eof()) .and. ZZ4->(ZZ4_FILIAL + ZZ4_NUMSEQ) == xFilial("ZZ3") + ZZ3->ZZ3_NUMSEQ
         If  ZZ4->ZZ4_QTAORI <(ZZ4->ZZ4_QTATEN+ZZ4->ZZ4_QTNATE)
            FWAlertInfo("Informe a quantidade atendida." , "ATENÇÃO")
            Return Nil
         EndIf
         ZZ4->(DbSkip())
      Enddo
      If cTipo='0'.AND.cPortal=='IQVIA' //Tipo de leitura Arquivo
         //################################################################################################
         //                                              IQVIA
         //#################################################################################################
         U_FBFAT02('2',ZZ3->ZZ3_NUMSEQ,ZZ3->ZZ3_PORTAL)
      elseIf cTipo='1' .AND.cPortal=='ABBOTT'//Tipo de leitura api
         //################################################################################################
         //                                              ABBOTT
         //#################################################################################################
         U_FBFAT06('createResponse',aPametros,@aPedidos)
      Endif
   else
      FWAlertInfo("O Campo Pedido de Venda deve ser informado." , "ATENÇÃO")
   EndIf
Return Nil
Static Function fVisualizar()
   u_lfconout("")
   ZZ5->(DbSetOrder(1))
   if ZZ5->(DBSeek(xFilial("ZZ5") + ZZ3->ZZ3_NUMSEQ ))
      FWExecView('Visualizar NF', 'FBFAT02', MODEL_OPERATION_VIEW)
   else
      FWAlertInfo("Sem nota fiscal vinculada.." , "ATENÇÃO")
   EndIF
Return Nil
Static Function fAlterar()
   u_lfconout("")
   DbSelectArea("ZZ5")
   ZZ5->(DbSetOrder(1))
   if ZZ5->(DBSeek(xFilial("ZZ5") + ZZ3->ZZ3_NUMSEQ ))
      FWExecView('Alterar NF', 'FBFAT02', MODEL_OPERATION_UPDATE)
   else
      FWAlertInfo("Sem nota fiscal vinculada.." , "ATENÇÃO")
   EndIF
Return Nil
Static Function fExcluir()
   u_lfconout("")
   DbSelectArea("ZZ5")
   ZZ5->(DbSetOrder(1))
   if ZZ5->(DBSeek(xFilial("ZZ5") + ZZ3->ZZ3_NUMSEQ ))
      FWExecView('Excluir NF', 'FBFAT02', MODEL_OPERATION_DELETE)
   else
      FWAlertInfo("Sem nota fiscal vinculada.." , "ATENÇÃO")
   EndIF
Return Nil
Static Function fIncNota()
   Local cNota:=' '
   Local cSerie:= ' '
   Local cHora:=''
   u_lfconout("")
   If ZZ3->ZZ3_OK>'2'
      FWAlertInfo("Este arquivo ja possui NF" , "ATENÇÃO")
      Return Nil
   EndIf
   cHora:=SubStr(Time(), 1, 2)+SubStr(Time(), 4, 2)+SubStr(Time(), 7, 2)
   If !Empty(ZZ3->ZZ3_PEDIDO).or.!Empty(ZZ3->ZZ3_PEDCLI)
      If Pergunte("FBFAT01NF",.T.)
         cNota:= Padr(AllTrim(MV_PAR01),TamSx3("F2_DOC")    [1])
         cSerie:= Padr(AllTrim(MV_PAR02),TamSx3("F2_SERIE")    [1])
         SF2->(DbSetOrder(1))
         If SF2->(DBSeek(xFilial("SF2") + cNota +cSerie) )
            DbSelectArea("ZZ5")
            ZZ5->(DbSetOrder(1))
            if !ZZ5->(DBSeek(xFilial("ZZ5") + ZZ3->ZZ3_NUMSEQ ))
               Reclock("ZZ5",.T.)
               ZZ5->ZZ5_FILIAL:=ZZ3->ZZ3_FILIAL
               ZZ5->ZZ5_NUMSEQ:=ZZ3->ZZ3_NUMSEQ
               ZZ5-> ZZ5_CNPJCL:=ZZ3->ZZ3_CNPJCL
               ZZ5-> ZZ5_CNPJDI:=ZZ3->ZZ3_CNPJDI
               //ZZ5-> ZZ5_QTTOTN:=ZZ3->ZZ3_QTTOTN
               //ZZ5-> ZZ5_QTTOTA:=ZZ3->ZZ3_QTTOTA
               ZZ5->ZZ5_LAB:=ZZ3->ZZ3_LAB
               ZZ5-> ZZ5_DTSAID:=dDataBase
               ZZ5-> ZZ5_HRSAID:=cHora
               ZZ5->ZZ5_PEDCLI:=ZZ3->ZZ3_PEDCLI
               ZZ5->ZZ5_DTFATU:=ddatabase
               ZZ5->ZZ5_DTANF:=SF2->F2_EMISSAO
               ZZ5-> ZZ5_PVOL:=ZZ3->ZZ3_PVOL
               ZZ5->ZZ5_PEDIDO:=ZZ3->ZZ3_PEDIDO
               ZZ5->ZZ5_DTANF:=SF2->F2_EMISSAO
               ZZ5->ZZ5_HORARQ:=cHora
               ZZ5-> ZZ5_NOTAFI:=SF2->F2_DOC
               ZZ5-> ZZ5_SERIE:=SF2->F2_SERIE
               ZZ5->ZZ5_NOTA2:=SF2->F2_DOC
               ZZ5->ZZ5_SERIE2:=SF2->F2_SERIE
               ZZ5-> ZZ5_VLFRET:=SF2->F2_FRETE
               ZZ5-> ZZ5_SEGURO:=SF2->F2_SEGURO
               ZZ5->ZZ5_OUDESP:=SF2->F2_DESPESA
               ZZ5->ZZ5_ICMS:=SF2->F2_BASEICM
               ZZ5->ZZ5_VLICMS:=SF2->F2_VALICM
               ZZ5->ZZ5_ST:= SF2->F2_BASETST
               ZZ5->ZZ5_VALST:=SF2->F2_VALTST
               ZZ5->ZZ5_DATINC:=dDataBase
               ZZ5->ZZ5_HORARQ:=cHora
               Msunlock()
            EndIF
            DbSelectArea("SD2")
            SD2->(DbSetOrder(3))
            SD2->(MsSeek(xFilial("SD2") + cNota +cSerie))
            While !SD2->(Eof()) .and. SD2->(D2_FILIAL + D2_DOC+D2_SERIE) == xFilial("SD2") + cNota +cSerie
               DbSelectArea("ZZ6")
               ZZ6->(DbSetOrder(3))//ZZ6_FILIAL+ZZ6_NUMSEQ+ZZ6_CODDIS+ZZ6_ITEM
               if !ZZ6->(DBSeek(xFilial("ZZ5") + ZZ3->ZZ3_NUMSEQ+SD2->D2_COD+ SD2->D2_ITEM))
                  Reclock("ZZ6",.T.)
                  ZZ6->ZZ6_NUMSEQ:=ZZ3->ZZ3_NUMSEQ
                  ZZ6->ZZ6_FILIAL:=xFilial("ZZ6")
                  ZZ6->ZZ6_NOTA:=SD2->D2_DOC
                  ZZ6->ZZ6_SERIE:=SD2->D2_SERIE
                  ZZ6->ZZ6_CODDIS:=SD2->D2_COD
                  ZZ6->ZZ6_EAN:= posicione('SB1',1,xFilial('SB1')+SD2->D2_COD,"B1_CODGTIN")
                  ZZ6->ZZ6_ITEM:=SD2->D2_ITEM
                  ZZ6->ZZ6_QTATEN:=SD2->D2_QUANT
                  ZZ6->ZZ6_PRECO:=SD2->D2_TOTAL
                  ZZ6->ZZ6_DESCON:=SD2->D2_DESC
                  ZZ6->ZZ6_VLDESC:=SD2->D2_DESCON
                  Msunlock()
               EndIF
               SD2->(DbSkip())
            Enddo
            FWExecView('Alterar NF', 'FBFAT02', MODEL_OPERATION_UPDATE)
            Reclock("ZZ3",.F.)
            ZZ3->ZZ3_OK:='2'
            Msunlock()
         else
            FWAlertInfo("Verifique o filtro informado." , "ATENÇÃO")
         EndIf
      else
         FWAlertInfo("O Campo Pedido de Venda deve ser informado." , "ATENÇÃO")
      EndIf
   else
      FWAlertInfo("A Nota Fiscal " +cNota  + " ja esta vinculada em outro arquivo." , "ATENÇÃO")
   EndIf
Return Nil
//-------------------------------------------------------------------
User Function FBFAT01M()
   // COMP011M É o ID do modelo de dados de Autores/Interpretes
   u_lfconout("")
Return fPeMVC()
//-------------------------------------------------------------------
Static Function fPeMVC()
   Local aParam     := PARAMIXB
   Local xRet       := .T.
   Local oObj       := aParam[1]
   Local cIdPonto   := aParam[2]
   Local cClasse    := IIf( oObj<> NIL, oObj:ClassName(), '' )
   local aAreaZ3
   Local aAreaZ4
   u_lfconout("")
   If cClasse == 'FWFORMGRID'
   EndIf
   If     cIdPonto ==  'MODELPOS'
   ElseIf cIdPonto ==  'FORMPOS'
   ElseIf cIdPonto ==  'FORMLINEPRE'
      If aParam[5] == 'DELETE'
      EndIf
   ElseIf cIdPonto ==  'FORMLINEPOS'
   ElseIf cIdPonto ==  'MODELCOMMITTTS'
   ElseIf cIdPonto ==  'MODELCOMMITNTTS'
      aAreaZ3        := ZZ3->(GetArea())
      aAreaZ4    := ZZ4->(GetArea())
      //Posicionando no registro
      DbSelectArea("ZZ3")
      ZZ3->(DbSetOrder(1))
      ZZ3->(MsSeek(xFilial("ZZ3") + M->ZZ3_NUMSEQ))
      nZZ3_QTATEN:=0
      nZZ3_QTNATE:=0
      nZZ3_TOTINT:=0
      DbSelectArea("ZZ4")
      ZZ4->(DbSetOrder(1))
      ZZ4->(MsSeek(xFilial("ZZ4") + M->ZZ3_NUMSEQ))
      While !ZZ4->(Eof()) .and. ZZ4->(ZZ4_FILIAL + ZZ4_NUMSEQ) == xFilial("ZZ3") + M->ZZ3_NUMSEQ
         nZZ3_QTATEN+=ZZ4->ZZ4_QTATEN
         nZZ3_QTNATE+=ZZ4->ZZ4_QTNATE
         If nZZ3_QTATEN-nZZ3_QTNATE <=0
            nZZ3_TOTINT++
         EndIf
         ZZ4->(DbSkip())
      Enddo
      //Alterando o registro
      RecLock('ZZ3', .F.)
      ZZ3->ZZ3_QTATEN:=nZZ3_QTATEN
      ZZ3->ZZ3_QTNATE:=nZZ3_QTNATE
      ZZ3->ZZ3_TOTINT:=nZZ3_TOTINT
      ZZ3->(MsUnlock())
      RestArea(aAreaZ4)
      RestArea(aAreaZ3)
   ElseIf cIdPonto ==  'FORMCOMMITTTSPOS'
   ElseIf cIdPonto ==  'MODELCANCEL'
   ElseIf cIdPonto ==  'BUTTONBAR'
   ElseIf cIdPonto ==  'MODELVLDACTIVE'
   ElseIf cIdPonto ==  'MENUDEF'
   EndIf
Return xRet
Static function fFTP(cOperacao)
   Local aRetDir := {}
   Local aArqs:={}
   Local PATH:=GetTempPath()
   Local CFTPCURDIR
   Local nFTPCommand
   u_lfconout("")
   DbSelectArea("ZZ7")
   ZZ7->(DbSetOrder(1))
   ZZ7->(MsSeek(xFilial("ZZ7") + '000000001'))
   oFtp := tFTPClient():New()
   If cOperacao=='0' //Leitura
      oFtp:nControlPort:=21
      oFtp:bFireWallMode  := .F.
      oFtp:NCONNECTTIMEOUT := 30
      If oFtp:FTPConnect(AllTrim(ZZ7->ZZ7_HOST), Val(ZZ7->ZZ7_PORTA), AllTrim(ZZ7->ZZ7_LOGIN), AllTrim(ZZ7->ZZ7_SENHA))<>0
         FWAlertInfo("Nao foi possivel se conectar!!", "ATENÇÃO")
         Return NIL
      EndIf
      Sleep(3000)
      //Tenta mudar do diretorio corrente ftp, para o diretorio
      //especificado como parametro
      nFTPCommand := oFtp:GetCurDir(@cFTPCurDir)
      If oFtp:ChDir(AllTrim(ZZ7->ZZ7_FTPENT) + "/" ) <> 0
         nFTPCommand := oFtp:GetCurDir(@cFTPCurDir)
         FWAlertInfo("Nao foi possivel modificar diretório " + cFTPCurDir + " !!", "ATENÇÃO")
         Return NIL
      EndIf
      nFTPCommand := oFtp:GetCurDir(@cFTPCurDir)
      //Retorna apenas os arquivos contidos no local
      aRetDir := oFtp:Directory( "*.txt", .T. )
      If Empty( aRetDir )
         FWAlertInfo("Pasta Vazia!!", "ATENÇÃO")
         Return NIL
      EndIf
      //Tenta realizar o download de um item qualquer no array
      //Armazena no local indicado pela constante PATH
      if  oFtp:ReceiveFile ( cFTPCurDir + aRetDir[1][1],PATH + aRetDir[1][1])<>0
         FWAlertInfo("Nao foi possivel realizar o download!!", "ATENÇÃO")
         Return NIL
      EndIf
      If oFtp:DeleteFile( aArqs[n][1] )
         FWAlertInfo("Nao foi possivel deletar o arquivo!!", "ATENÇÃO")
         Return NIL
      EndIf
      FTPDISCONNECT ()
   ElseIf  cOperacao=='1' //Gravação
      if ! FTPCONNECT ( AllTrim(ZZ7->ZZ7_HOST), Val(ZZ7->ZZ7_PORTA) ,AllTrim(ZZ7->ZZ7_LOGIN),AllTrim(ZZ7->ZZ7_SENHA) )
         FWAlertInfo("Nao foi possivel se conectar!!", "ATENÇÃO")
         Return NIL
      EndIf
      FTPSetType(1)
      //Tenta mudar do diretorio corrente ftp, para o diretorio
      //especificado como parametro
      if ! FTPDIRCHANGE ( '/' + AllTrim(ZZ7->ZZ7_FTPSAI)  )
         FWAlertInfo("Nao foi possivel modificar diretório!!", "ATENÇÃO")
         Return NIL
      EndIf
      If FTPUpload(cOrigem, '/' + AllTrim(ZZ7->ZZ7_FTPSAI) )
         FWAlertInfo("Arquivo copiado para o FTP com sucesso!", "ATENÇÃO")
      Else
         FWAlertInfo("Falha ao copiar o arquivo para o FTP!", "ATENÇÃO")
      EndIf
      FTPDISCONNECT ()
   EndIf
Return NIL
Static function fGrvTabs(_aHead,_aCols)
   Local nZ:=0
   Local nx:=0
   u_lfconout("")
   //Posicionando no registro
   DbSelectArea('ZZ3')
   //Alterando o registro
   RecLock('ZZ3', .T.)
   For nZ:=1 to Len(_aHead)
      If GetSx3Cache(AllTrim(_aHead[nZ][1]),"X3_TIPO")=='C'
         &('ZZ3->' + _aHead[nZ][1])= LTRIM(_aHead[nZ][2])
      ElseIf GetSx3Cache(AllTrim(_aHead[nZ][1]),"X3_TIPO")=='D'
         &('ZZ3->' + _aHead[nZ][1])= stod(_aHead[nZ][2])
      ElseIf GetSx3Cache(AllTrim(_aHead[nZ][1]),"X3_TIPO")=='N'
         &('ZZ3->' + _aHead[nZ][1])= zConvNumerico(_aHead[nZ][1],_aHead[nZ][2])
      EndIf
   Next nZ
   ZZ3->(MsUnlock())
   //Posicionando no registro
   DbSelectArea('ZZ4')
   For nZ:=1 to Len(_aCols)
      //Alterando o registro
      RecLock('ZZ4', .T.)
      For nx:=1 to Len(_aCols[nx])
         If GetSx3Cache(AllTrim(_aCols[nZ][nx][1]),"X3_TIPO")=='C'
            &('ZZ4->' + _aCols[nZ][nx][1])= LTRIM(_aCols[nZ][nx][2])
         ElseIf GetSx3Cache(AllTrim(_aCols[nZ][nx][1]),"X3_TIPO")=='D'
            &('ZZ4->' + _aCols[nZ][nx][1])= stod(_aCols[nZ][nx][2])
         ElseIf GetSx3Cache(AllTrim(_aCols[nZ][nx][1]),"X3_TIPO")=='N'
            &('ZZ4->' + _aCols[nZ][nx][1])= zConvNumerico(_aCols[nZ][nx][1],_aCols[nZ][nx][2])
         EndIf
      Next nx
      ZZ4->(MsUnlock())
   Next nZ
   ZZ3->(MsUnlock())
Return NIL
