#include "rwmake.ch"

* ----------------------------------------------------------------- *
* Programa..: EV_NFCA.PRW                                           *
* Autor.....: Maira                                                 *
* Data......: Julho, 2009                                           *
* Nota......: Emissao Nota Fiscal de Servico Serie A                *
* Uso.......: Conesul                                               *
* ----------------------------------------------------------------- *

User Function EV_NFCA()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Da Nota Fiscal                       ³
//³ mv_par02             // Ate a Nota Fiscal                    ³
//³ mv_par03             // Da Serie                             ³
//³ mv_par04             // Nota Fiscal de Entrada/Saida         ³
//³ mv_par05             // Imprime Unitario   Nf Saida ?        ³
//³ mv_par06             // Imprime Quantidade Nf Saida ?        ³
//³ mv_par07             // Imprime Total      Nf Saida ?        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_xTOTFOL     := 1
_xFOLHA      := 1
_xLINPFOL    := 22
_dDATASAI    := Ctod("")
_cHORASAI    := Space(5)
_cOBS01      := Space(060)
_cOBS02      := Space(060)
_cOBS03      := Space(060)
_cOBS04      := Space(060)
_cOBS05      := Space(060)
_cOBS06      := Space(060)
_cOBS07      := Space(060)
_nVlrTotal   := 0.00
xREFERENTE   := ""

tamanho  := "G"
limite   := 132
titulo   := PADC("Nota Fiscal de Servicos - "+Alltrim(SM0->M0_NOMECOM),74)
cDesc1   := PADC("Este programa ira emitir a Nota Fiscal de Entrada/Saida.",74)
cDesc2   := ""
cDesc3   := ""
aReturn  := { "Zebrado" , 1,"Administracao", 1, 1, 1,"",1 }
nomeprog := "NFISCAL"
cPerg    := Padr("EV_NFA",Len(SX1->X1_GRUPO))
nLastKey := 0
lContinua:= .T.
nlin     := 0
nOrdem   := 0
wnrel    := "SIGANF"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tamanho do Formulario de Nota Fiscal (em Linhas)          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamNf:=72     // Apenas Informativo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica as perguntas selecionadas, busca o padrao da Nfiscal           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

If mv_par04 == 1
	cString:="SF1"
Else
	cString:="SF2"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + Alltrim(wnrel) + '.##r')

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

VerImp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do Processamento da Nota Fiscal                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RptDetail()})
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()

If mv_par04 == 2
	DbSelectArea("SF2")                // Cabecalho da Nota Fiscal Saida
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+mv_par01+mv_par03,.T.)
Else
	DbSelectArea("SF1")                // Cabecalho da Nota Fiscal Entrada
	DbSetOrder(1)
	DbSeek(xFilial("SF1")+mv_par01+mv_par03,.T.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Val(mv_par02)-Val(mv_par01))

If mv_par04 == 2
	DbSelectArea("SF2")
	Do While !Eof() .And. xFilial("SF2")==SF2->F2_FILIAL .And. SF2->F2_DOC <= mv_par02 .And. lContinua
		
		If SF2->F2_SERIE <> mv_par03
			DbSelectArea("SF2")
			DbSkip()
			Loop
		Endif
		
		If lAbortPrint
			@ 00,01 PSAY "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicio de Levantamento dos Dados da Nota Fiscal              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xNUM_NF     := SF2->F2_DOC             // Numero
		xSERIE      := SF2->F2_SERIE           // Serie
		xEMISSAO    := SF2->F2_EMISSAO         // Data de Emissao
		xTOT_FAT    := SF2->F2_VALBRUT          // Valor Total da Fatura **F2_VALFAT -> F2_VALBRUT
		xTOT_DUP    := SF2->F2_VALFAT          // Valor Total da Fatura
		If xTOT_FAT == 0
			xTOT_FAT := SF2->F2_VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE+SF2->F2_DESPESA
		Endif
		xCLIENTE    := SF2->F2_CLIENTE         //COD CLIENTE
		xLOJA       := SF2->F2_LOJA            // Loja do Cliente
		xFRETE      := SF2->F2_FRETE           // Frete
		xSEGURO     := SF2->F2_SEGURO          // Seguro
		xDESPESA    := SF2->F2_DESPESA         // Despesas acessorias
		xBASE_ICMS  := SF2->F2_BASEICM         // Base   do ICMS
		xBASE_IPI   := SF2->F2_BASEIPI         // Base   do IPI
		xVALOR_ICMS := SF2->F2_VALICM          // Valor  do ICMS
		xICMS_RET   := SF2->F2_ICMSRET         // Valor  do ICMS Retido
		xBSICMRET   := SF2->F2_BRICMS          // Base do ICMS Retido
		xVALOR_IPI  := SF2->F2_VALIPI          // Valor  do IPI
		xVALOR_MERC := SF2->F2_VALMERC         // Valor  da Mercadoria
		xVLR_DESCTO := SF2->F2_DESCONT         // Valor do desconto da nota
		xNUM_DUPLIC := SF2->F2_DUPL            // Numero da Duplicata
		xCOND_PAG   := SF2->F2_COND            // Condicao de Pagamento
		xTIPO       := SF2->F2_TIPO            // Tipo do Cliente
		xRETPIS     := SF2->F2_VALPIS          // Valor retencao de PIS
		xRETCOF     := SF2->F2_VALCOFI         // Valor retencao de COFINS
		xRETCSL     := SF2->F2_VALCSLL         // Valor retencao de CSLL
		xBASE_ISS   := SF2->F2_BASEISS         // Valor da Base do ISS
		xVALOR_ISS  := SF2->F2_VALISS          // Valor do ISS
		xVALOR_IRRF := SF2->F2_VALIRRF         // Valor do IRRF
		xVALOR_INSS := SF2->F2_VALINSS         // Valor do INSS
		xTOT_SERVICO:= 0                       // Valor Total dos Servicos
		_xCiap      := .F.
		_cOBS01     := ""
		_cOBS02     := ""
		_cOBS03     := ""
		_cOBS04     := ""
		_cOBS05     := ""
		_cOBS06     := ""
		_cOBS07     := ""
		_xITENS     := 0
		_xTOTFOL    := 0
		_lOkTela    := .T.
		
		DbSelectArea("SD2")                   // Itens de Venda da N.F.
		DbOrderNickName('_D2CFO')
		DbSeek(xFilial("SD2")+xNUM_NF+xSERIE)
		_xCFANT  := SD2->D2_CF
		_lMAISCFO:= .F.
		xPED_VEND:={}                         // Numero do Pedido de Venda
		xITEM_PED:={}                         // Numero do Item do Pedido de Venda
		xNUM_NFDV:={}                         // Numero quando houver devolucao
		xPREF_DV :={}                         // Serie quando houver devolucao
		xITEM_DV :={}                         // Item quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xIMPMM   :={}                         // Imprime mao de obra e materiais
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xPRE_UNI :={}                         // Preco Unitario de Venda
		xPRE_TAB :={}                         // Preco Unitario de Tabela
		xIPI     :={}                         // Porcentagem do IPI
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xDESCON  :={}                         // Valor Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCF      :={}                         // ClassIficacao quanto natureza da Operacao
		xNATUREZA:={}                         // Descricao da natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		xDESC_SUF:={}                         // Desconto suframa por produto
		xOPER    :={}                         // Operacao
		xSIT_TRIB:={}                         // Situacao Tributaria
		xCLFISCAL:={}                         // Classificacao fiscal
		xCLAS_FIS:={}                         // ClassIficacao Fiscal
		xVAL_INS :={}                         // Valor do inss
		XALI_ISS :={}                         // Aliquota ISS
		aFormulas:={}                         // Array das formulas
		aDadosCom:={}                         // Array com dados
		
		Do While !Eof() .And. SD2->D2_DOC==xNUM_NF .And. SD2->D2_FILIAL==xFilial("SF2") .And. SD2->D2_SERIE==xSERIE
			If SD2->D2_SERIE <> mv_par03
				DbSelectArea("SD2")
				DbSkip()
				Loop
			Endif
			AADD(xPED_VEND ,SD2->D2_PEDIDO)
			AADD(xITEM_PED ,SD2->D2_ITEMPV)
			AADD(xNUM_NFDV ,IIf(Empty(SD2->D2_NFORI),"",SD2->D2_NFORI))
			AADD(xPREF_DV  ,SD2->D2_SERIORI)
			AADD(xITEM_DV  ,SD2->D2_ITEMORI)
			AADD(xICMS     ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			AADD(xCOD_PRO  ,SD2->D2_COD)
			AADD(xIMPMM    , posicione("SB1",1, xFilial("SB1") + SD2 -> D2_COD, "B1_IMPMM"))
			AADD(xQTD_PRO  ,SD2->D2_QUANT)
			AADD(xPRE_UNI  ,SD2->D2_PRCVEN)
			AADD(xPRE_TAB  ,SD2->D2_PRUNIT)
			AADD(xIPI      ,IIf(Empty(SD2->D2_IPI),0,SD2->D2_IPI))
			AADD(xVAL_IPI  ,SD2->D2_VALIPI)
			AADD(xDESC     ,SD2->D2_DESC)
			AADD(xDESCON   ,SD2->D2_DESCON)
			AADD(xVAL_MERC ,SD2->D2_TOTAL)
			AADD(xDESC_SUF, SD2->D2_DESCZFR)
			AADD(xTES      ,SD2->D2_TES)
			AADD(xCF       ,SD2->D2_CF)
			AADD(xICM_PROD ,IIf(Empty(SD2->D2_PICM), 0, SD2->D2_PICM))
			aAdd(xVAL_INS  ,SD2->D2_VALINS)
			AADD(xALI_ISS  ,SD2->D2_ALIQISS)
			
			If _xCFANT <> SD2->D2_CF
				_lMAISCFO   := .T.
				_xITENS     += 3
			Endif
			
			DbSelectArea("SF4")		// Tipos de Entrada e Saída
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+SD2->D2_TES)
			AADD(xSIT_TRIB , SF4->F4_SITTRIB)    // Situacao Tributaria
			AADD(xOPER     , "")                 // Tipo Movimento
			AADD(xNATUREZA , SF4->F4_TEXTO)      // Natureza da Operacao
			
			_xFORMULA1 := SF4->F4_MSGOBS1
			_xFORMULA2 := SF4->F4_MSGOBS2
			If !Empty(_xFORMULA1) .Or. !Empty(_xFORMULA2)
				If aScan(aFormulas, _xFORMULA1)==0
					aAdd(aFormulas, _xFORMULA1)
				EndIf
				If aScan(aFormulas, _xFORMULA2)==0
					aAdd(aFormulas, _xFORMULA2)
				EndIf
			Endif
			_xITENS     += 1
			
			DbSelectArea("SD2")
			DbSkip()
		Enddo
		
		_xTOTFOL := (_xITENS / _xLINPFOL)      // Nao Inteiro
		_xTOTFOLI:= Int(_xITENS / _xLINPFOL)   // Inteiro
		If _xTOTFOL <> _xTOTFOLI
			_xTOTFOL := _xTOTFOLI + 1
		Endif
		
		DbSelectArea("SB1")                        // Desc. Generica do Produto
		DbSetOrder(1)
		xPESO_PRO  := {}                           // Peso Liquido
		xPESO_PROB := {}                           // Peso BRUTO
		xPESO_UNIT := {}                           // Peso Unitario do Produto
		xUNID_PRO  := {}                           // Unidade do Produto
		xCOD_TRIB  := {}                           // Codigo de Tributacao
		xMEN_TRIB  := {}                           // Mensagens de Tributacao
		xCOD_FIS   := {}                           // Cogigo Fiscal
		xMEN_POS   := {}                           // Mensagem da Posicao IPI
		xISS       := {}                           // Aliquota de ISS
		xTIPO_PRO  := {}                           // Tipo do Produto
		xLUCRO     := {}                           // Margem de Lucro p/ ICMS Solidario
		xPESO_LIQ  := 0                            // Peso liquido
		xPESO_BRU  := 0                            // Peso bruto
		xREDINSS   := {}                           // Reducao aliquota INSS
		
		For I:=1 to Len(xCOD_PRO)
			
			DbSeek(xFilial("SB1")+xCOD_PRO[I])
			AADD(xPESO_PRO  ,SB1->B1_PESO  * xQTD_PRO[I])
			xPESO_LIQ  := xPESO_LIQ + xPESO_PRO[I]
			AADD(xPESO_UNIT ,SB1->B1_PESO)
			AADD(xUNID_PRO  ,SB1->B1_UM)
			AADD(xCOD_TRIB  ,SB1->B1_ORIGEM)
			If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
			Endif
			AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
			
			If SB1->B1_ALIQISS > 0
				AADD(xISS ,SB1->B1_ALIQISS)
			Endif
			AADD(xTIPO_PRO ,SB1->B1_TIPO)
			AADD(xLUCRO    ,SB1->B1_PICMRET)
			If SB1->B1_INSS=="S" .AND. SB1->B1_MAOOBRA==0 .AND. MV_PAR04==2
				AADD(xREDINSS  ,100)
			Else
				AADD(xREDINSS  ,SB1->B1_MAOOBRA)
			EndIf
		Next
		
		DbSelectArea("SC5")                            // Pedidos de Venda
		DbSetOrder(1)
		
		xPED        := {}
		xP_BRU_PED  := 0
		xP_LIQ_PED  := 0
		xPED_SAND   := ""
		
		For I:=1 to Len(xPED_VEND)
			
			DbSeek(xFilial("SC5")+xPED_VEND[I])
			
			If Ascan(xPED,xPED_VEND[I])==0
				DbSeek(xFilial("SC5")+xPED_VEND[I])
				xTIPO_CLI   :=SC5->C5_TIPOCLI            // Tipo de Cliente
				xPED_SAND   :=SC5->C5_NUM                // Nro Nosso Pedido
				xCOD_VEND   :=SC5->C5_VEND1              // Codigo do Vendedor
				//xOBS_PED    :=SC5->C5_MENNOTA            // Mensagem para a Nota Fiscal
				//xMENSAGEM   :=SC5->C5_MENNOTA            // Mensagem para a Nota Fiscal
				xTPFRETE    :=SC5->C5_TPFRETE            // Tipo de Entrega
				xCONDPAG    :=SC5->C5_CONDPAG            // Condicao de Pagamento
				xP_BRU_PED  :=SC5->C5_PBRUTO             // Peso Bruto
				xP_LIQ_PED  :=xP_LIQ_PED + SC5->C5_PESOL // Peso Liquido
				xDESC_NF := {SC5->C5_DESC1,;             // Desconto Global 1
				SC5->C5_DESC2,;                          // Desconto Global 2
				SC5->C5_DESC3,;                          // Desconto Global 3
				SC5->C5_DESC4}                           // Desconto Global 4
				AADD(xPED,xPED_VEND[I])
				xDESC1      := SC5->C5_DESC1
				xDESC2      := SC5->C5_DESC2
				xDESC3      := SC5->C5_DESC3
				xDESC4      := SC5->C5_DESC4
				xCONDPAG    := SC5->C5_CONDPAG
				xREFERENTE  := SC5->C5_MENNOTA
			Endif
			
			If xP_LIQ_PED > 0
				xPESO_LIQ := xP_LIQ_PED
			Endif
			
			If xP_BRU_PED > 0
				xPESO_BRU := xP_BRU_PED
			Endif
			
			
		Next
		
		// Ao que se refere a nota fiscal
		xREFENTE := sc5 -> c5_mennota
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa da Condicao de Pagto               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xDESC_PAG := ""
		DbSelectArea("SE4")                    // Condicao de Pagamento
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+xCONDPAG)
		If Found()
			xDESC_PAG := SE4->E4_DESCRI
		Endif
		
		DbSelectArea("SC6")                    // Itens de Pedido de Venda
		DbSetOrder(1)
		xPED_CLI  := {}                        // Numero de Pedido
		xDESC_PRO := {}                        // Descricao aux do produto
		J:=Len(xPED_VEND)
		For I:=1 to J
			DbSeek(xFilial("SC6")+xPED_VEND[I]+xITEM_PED[I])
			AADD(xPED_CLI  ,SC6->C6_PEDCLI)
			AADD(xDESC_PRO ,SC6->C6_DESCRI)
			AADD(xVAL_DESC ,SC6->C6_VALDESC)
		Next
		
		xENDC_CLI := ""
		xBAIRROC  := ""
		xCEPC_CLI := ""
		xMUNC_CLI := ""
		xESTC_CLI := ""
		
		If xTIPO=='N' .Or. xTIPO=='C' .Or. xTIPO=='P' .Or. xTIPO=='I' .Or. xTIPO=='S' .Or. xTIPO=='T' .Or. xTIPO=='O'
			xCOD_CLI  := ""            // Codigo do Cliente
			xNOME_CLI := ""            // Nome
			xCGC_CLI  := ""            // CGC
			xINSC_CLI := ""            // Inscricao estadual
			xEND_CLI  := ""            // Endereco
			xBAIRRO   := ""            // Bairro
			xCEP_CLI  := ""            // CEP
			xMUN_CLI  := ""            // Municipio
			xEST_CLI  := ""            // Estado
			xTEL_CLI  := ""            // Telefone
			xFAX_CLI  := ""            // Fax
			xDDD      := ""            // DDD
			xDDI      := ""		       // DDI
			xENDC_CLI := ""            // Endereco de cobranca
			xBAIRROC  := ""            // Bairro de cobranca
			xCEPC_CLI := ""            // Cep de cobranca
			xMUNC_CLI := ""            // Municipio de cobranca
			xESTC_CLI := ""            // Estado de cobranca
			xTIPO_CLI := ""            // Tipo do cliente
			//
			DbSelectArea("SA1")
			DbSetOrder(1)
			If DbSeek(xFilial("SA1")+xCLIENTE+xLOJA)
				xCOD_CLI  := SA1->A1_COD           // Codigo do Cliente
				xNOME_CLI := SA1->A1_NOME          // Nome
				xCGC_CLI  := SA1->A1_CGC           // CGC
				xINSC_CLI := SA1->A1_INSCR         // Inscricao estadual
				xEND_CLI  := SA1->A1_END           // Endereco
				xBAIRRO   := SA1->A1_BAIRRO        // Bairro
				xCEP_CLI  := SA1->A1_CEP           // CEP
				xMUN_CLI  := SA1->A1_MUN           // Municipio
				xEST_CLI  := SA1->A1_EST           // Estado
				xTEL_CLI  := SA1->A1_TEL           // Telefone
				xFAX_CLI  := SA1->A1_FAX           // Fax
				xDDD      := SA1->A1_DDD           // DDD
				xDDI      := SA1->A1_DDI           // DDI
				xENDC_CLI := SA1->A1_ENDCOB        // Endereco COBRANCA
				xBAIRROC  := SA1->A1_BAIRROC       // Bairro COBRANCA
				xCEPC_CLI := SA1->A1_CEPC          // CEP COBRANCA
				xMUNC_CLI := SA1->A1_MUNC          // Municipio COBRANCA
				xESTC_CLI := SA1->A1_ESTC   	   // ESTADO DE COBRANCA
				xTIPO_CLI := SA1->A1_TIPO          // Tipo do cliente
				xPESSOA   := SA1->A1_PESSOA        // Tipo de Pessoa F-Fisica ou J-Juridica
				xISSDUPL  := SA1->A1_RECISS        // Cliente Recolhe (S) ou Nao (N) o ISS devido
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dados Transportadora                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xTRAN_CLI:= SA1->A1_TRANSP             // Transportadora
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dados Suframa                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xSUFRAMA := SA1->A1_SUFRAMA            // Codigo Suframa
			xCALCSUF := SA1->A1_CALCSUF            // Calcula Suframa
			xCODMUN  := SA1->A1_CODMUN             // Codigo do municipio de zona franca
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dados Cobranca                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xCOB_CLI := SA1->A1_ENDCOB             // Endereco de Cobranca
			
			// Alteracao p/ Calculo de Suframa
			If !Empty(xSUFRAMA) .And. xCALCSUF =="S"
				If XTIPO == 'D' .Or. XTIPO == 'B'
					zFranca := .F.
				Else
					zFranca := .T.
				Endif
			Else
				zFranca:= .F.
			Endif
			
		Else
			
			xCODMUN  :=""
			xCOB_CLI :=""
			xSUFRAMA :=""
			xCALCSUF :=""
			xCODMUN  :=""
			zFranca  :=.F.
			
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+xCLIENTE+xLOJA)
			xCOD_CLI := SA2->A2_COD               // Codigo do Fornecedor
			xNOME_CLI:= SA2->A2_NOME              // Nome Fornecedor
			xEND_CLI := SA2->A2_END               // Endereco
			xBAIRRO  := SA2->A2_BAIRRO            // Bairro
			xCEP_CLI := SA2->A2_CEP               // CEP
			xCOB_CLI := ""                        // Endereco de Cobranca
			xREC_CLI := ""                        // Endereco de Entrega
			xMUN_CLI := SA2->A2_MUN               // Municipio
			xEST_CLI := SA2->A2_EST               // Estado
			xCGC_CLI := SA2->A2_CGC               // CGC
			xINSC_CLI:= SA2->A2_INSCR             // Inscricao estadual
			xTRAN_CLI:= SA2->A2_TRANSP            // Transportadora
			xTEL_CLI := SA2->A2_TEL               // Telefone
			xFAX_CLI := SA2->A2_FAX               // Fax
			xNUM     := ""
			xENDC_CLI:= ""
			xBAIRROC := ""
			xCEPC_CLI:= ""
			xMUNC_CLI:= ""
			xESTC_CLI:= ""
			xDDI     := ""
			xDDD     := ""
		Endif
		
		
		DbSelectArea("SE1")                      // Contas a Receber
		DbSetOrder(1)
		xPARC_DUP  := {}                         // Parcela
		xVENC_DUP  := {}                         // Vencimento
		xVALOR_DUP := {}                         // Valor
		xDUPLICATAS:= IIf(DbSeek(xFilial("SE1")+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		Do While !Eof() .And. SE1->E1_NUM==xNUM_DUPLIC .and. SE1->E1_PREFIXO==xSERIE .And. xDUPLICATAS==.T.
			If !("NF" $ SE1->E1_TIPO)
				DbSkip()
				Loop
			Endif
			AADD(xPARC_DUP ,SE1->E1_PARCELA)
			AADD(xVENC_DUP ,SE1->E1_VENCREA)
			If xPESSOA == "J"
				If xISSDUPL == "1"   // 1=SIM 2=NAO
					/***********************************************************************************/
					/*ALTERADO EM 07-11-2013 ***********************************************************/
					/*SOLICITANTE : JOSE FERNANDO ******************************************************/
					
					AADD(xVALOR_DUP,(SE1->E1_VALOR-SE1->E1_IRRF-SE1->E1_INSS-SE1->E1_PIS-SE1->E1_COFINS-SE1->E1_CSLL-SE1->E1_ISS))
				Else
					AADD(xVALOR_DUP,(SE1->E1_VALOR-SE1->E1_IRRF-SE1->E1_INSS-SE1->E1_PIS-SE1->E1_COFINS-SE1->E1_CSLL))
				EndIf
			Else
				AADD(xVALOR_DUP,(SE1->E1_VALOR-SE1->E1_IRRF-SE1->E1_INSS))
			EndIf
			DbSkip()
		Enddo
		
		Imprime()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Termino da Impressao da Nota Fiscal                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		IncRegua()
		
		nlin:=0
		DbSelectArea("SF2")
		DbSkip()
		
	Enddo
	
Else
	
	zFranca   := .F.
	xNum      := ""
	xENDC_CLI := ""
	
	DbSelectArea("SF1")              // Cabecalho da Nota Fiscal Entrada
	DbSeek(xFilial("SF1")+mv_par01+mv_par03,.T.)
	Do While !Eof() .And. SF1->F1_FILIAL == xFilial("SF1").And. SF1->F1_DOC <= mv_par02 .And. SF1->F1_SERIE == mv_par03 .And. lContinua
		If SF1->F1_SERIE <> mv_par03
			DbSkip()
			Loop
		Endif
		If SF1->F1_FORMUL <> 'S'
			DbSkip()
			Loop
		Endif
		
		If lAbortPrint
			@ 00,01 PSAY "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicio de Levantamento dos Dados da Nota Fiscal              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xNUM_NF     := SF1->F1_DOC             // Numero
		xSERIE      := SF1->F1_SERIE           // Serie
		xFORNECE    := SF1->F1_FORNECE         // Cliente/Fornecedor
		xLOJA       := SF1->F1_LOJA            // Loja do Cliente
		xEMISSAO    := SF1->F1_EMISSAO         // Data de Emissao
		xTOT_FAT    := SF1->F1_VALBRUT         // Valor Bruto da Compra
		xTOT_DUP    := SF1->F1_VALBRUT         // Valor Total da Fatura
		xFRETE      := SF1->F1_FRETE           // Frete
		xSEGURO     := SF1->F1_SEGURO          // Seguro
		xDESPESA    := SF1->F1_DESPESA         // Despesa acessoria
		xBASE_ICMS  := SF1->F1_BASEICM         // Base   do ICMS
		xBASE_IPI   := SF1->F1_BASEIPI         // Base   do IPI
		xBSICMRET   := SF1->F1_BRICMS          // Base do ICMS Retido
		xVALOR_ICMS := SF1->F1_VALICM          // Valor  do ICMS
		xICMS_RET   := SF1->F1_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI  := SF1->F1_VALIPI          // Valor  do IPI
		xVALOR_MERC := SF1->F1_VALMERC         // Valor  da Mercadoria
		xNUM_DUPLIC := SF1->F1_DUPL            // Numero da Duplicata
		xCOND_PAG   := SF1->F1_COND            // Condicao de Pagamento
		xTIPO       := SF1->F1_TIPO            // Tipo do Cliente
		xVLR_DESCTO := SF1->F1_DESCONT         // Valor do desconto da nota
		xBASE_ISS   := 0                       // Valor da Base do ISS
		xVALOR_ISS  := 0                       // Valor do ISS
		xVALOR_IRRF := 0                       // Valor do IRRF
		xVALOR_INSS := 0                       // Valor do INSS
		xTOT_SERVICO:= 0                       // Valor Total dos Servicos
		xRETPIS     := 0
		xRETCOF     := 0
		xRETCSL     := 0
		
		_cOBS01     := ""
		_cOBS02     := ""
		_cOBS03     := ""
		_cOBS04     := ""
		_cOBS05     := ""
		_cOBS06     := ""
		_cOBS07     := ""
		_xITENS     := 0
		_xTOTFOL    := 0
		_lOkTela    := .T.
		
		DbSelectArea("SD1")                    // Itens da N.F. de Compra
		DbOrderNickName('_D1CFO')
		DbSeek(xFilial("SD1")+xNUM_NF+xSERIE+xFORNECE+xLOJA)
		_xCFANT  := SD1->D1_CF
		_lMAISCFO:= .F.
		
		xPEDIDO  :={}                         // Numero do Pedido de Compra
		xITEM_PED:={}                         // Numero do Item do Pedido de Compra
		xNUM_NFDV:={}                         // Numero quando houver devolucao
		xPREF_DV :={}                         // Serie quando houver devolucao
		xITEM_DV :={}                         // Item quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xIMPMM   :={}                         // Imprime Mao de obra e materiais
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xPRE_UNI :={}                         // Preco Unitario de Compra
		xIPI     :={}                         // Porcentagem do IPI
		xPESOPROD:={}                         // Peso do Produto
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xDESCON  :={}                         // Valor Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCF      :={}                         // ClassIficacao quanto natureza da Operacao
		xNATUREZA:={}                         // Descricao da natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		xDESC_PRO:={}                         // Descricao do Produto
		xOPER    :={}                         // Operacao
		xSIT_TRIB:={}                         // Situacao Tributaria
		xVOLUME  :=0                          // Quantidade de volumes
		xCLFISCAL:={}                         // Classificacao fiscal
		xCLAS_FIS:={}                         // ClassIficacao Fiscal
		xPED_CLI :={}                         // Numero de Pedido
		xVAL_INS :={}                         // Valor do inss
		aFormulas:={}                         // Array das formulas
		aDadosCom:={}                         // Array dados
		
		Do While !Eof() .And. SD1->D1_FILIAL == SF1->F1_FILIAL .And. SD1->D1_DOC==xNUM_NF
			If SD1->D1_SERIE <> mv_par03 .Or. SD1->D1_FORNECE+SD1->D1_LOJA <> xFORNECE+xLOJA
				DbSkip()
				Loop
			Endif
			
			AADD(xPEDIDO   ,SD1->D1_PEDIDO)         // Ordem de Compra
			AADD(xPED_CLI  ,"")
			AADD(xITEM_PED ,SD1->D1_ITEMPC)         // Item da O.C.
			AADD(xNUM_NFDV ,IIf(Empty(SD1->D1_NFORI),"",SD1->D1_NFORI))
			AADD(xPREF_DV  ,SD1->D1_SERIORI)        // Serie Original
			AADD(xITEM_DV  ,SD1->D1_ITEMORI)
			AADD(xICMS     ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			AADD(xCOD_PRO  ,SD1->D1_COD)            // Produto
			//AADD(xIMPMM    , posicione("SB1",1,xFilial("SB1") + SD1 -> D1_COD, "B1_IMPMM"))
			AADD(xDESC_PRO ,IIf(Empty(SD1->D1_DESCRI),"",SD1->D1_DESCRI))
			AADD(xQTD_PRO  ,SD1->D1_QUANT)          // Guarda as quant. da NF
			AADD(xPRE_UNI  ,SD1->D1_VUNIT)          // Valor Unitario
			AADD(xIPI      ,SD1->D1_IPI)            // % IPI
			AADD(xVAL_IPI  ,SD1->D1_VALIPI)         // Valor do IPI
			AADD(xPESOPROD ,SD1->D1_PESO)           // Peso do Produto
			AADD(xDESC     ,SD1->D1_DESC)           // % Desconto
			AADD(xVAL_MERC ,SD1->D1_TOTAL)          // Valor Total
			AADD(xTES      ,SD1->D1_TES)            // Tipo de Entrada/Saida
			AADD(xVAL_DESC ,SD1->D1_VALDESC)        // Valor do Desconto
			AADD(xCF       ,SD1->D1_CF)             // Codigo Fiscal
			AADD(xICM_PROD ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			xVOLUME  := xVOLUME + SD1->D1_QUANT
			
			If _xCFANT <> SD1->D1_CF
				_lMAISCFO   := .T.
				_xITENS     += 3
			Endif
			
			DbSelectArea("SF4") 	            	// Tipos de Entrada e Saída
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+SD1->D1_TES)
			AADD(xSIT_TRIB , SF4->F4_SITTRIB)       // Situacao Tributaria
			AADD(xOPER     , "")                    // Tipo Movimento
			AADD(xNATUREZA , SF4->F4_TEXTO)         // Natureza da Operacao
			
			_xFORMULA1 := SF4->F4_MSGOBS1
			_xFORMULA2 := SF4->F4_MSGOBS2
			If !Empty(_xFORMULA1) .Or. !Empty(_xFORMULA2)
				If aScan(aFormulas, _xFORMULA1)==0
					aAdd(aFormulas, _xFORMULA1)
				EndIf
				If aScan(aFormulas, _xFORMULA2)==0
					aAdd(aFormulas, _xFORMULA2)
				EndIf
			Endif
			
			_xITENS     += 1
			
			DbSelectArea("SD1")
			Dbskip()
			
		Enddo
		
		_xTOTFOL := (_xITENS / _xLINPFOL)        // Nao Inteiro
		_xTOTFOLI:= Int(_xITENS / _xLINPFOL)     // Inteiro
		If _xTOTFOL <> _xTOTFOLI
			_xTOTFOL := _xTOTFOLI + 1
		Endif
		
		DbSelectArea("SB1")                      // Desc. Generica do Produto
		DbSetOrder(1)
		xUNID_PRO :={}                           // Unidade do Produto
		xMEN_POS  :={}                           // Mensagem da Posicao IPI
		xCOD_TRIB :={}                           // Codigo de Tributacao
		xMEN_TRIB :={}                           // Mensagens de Tributacao
		xCOD_FIS  :={}                           // Cogigo Fiscal
		xISS      :={}                           // Aliquota de ISS
		xTIPO_PRO :={}                           // Tipo do Produto
		xLUCRO    :={}                           // Margem de Lucro p/ ICMS Solidario
		xPESO_PRO :={}
		xPESO_LIQ := 0
		xSUFRAMA  :=""
		xCALCSUF  :=""
		xESPECIE  :=""
		
		For I:=1 to Len(xCOD_PRO)
			
			DbSeek(xFilial("SB1")+xCOD_PRO[I])
			DbSelectArea("SB1")
			
			AADD(xUNID_PRO ,SB1->B1_UM)
			AADD(xCOD_TRIB ,SB1->B1_ORIGEM)
			If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
			Endif
			AADD(xMEN_POS  ,SB1->B1_POSIPI)
			If SB1->B1_ALIQISS > 0
				AADD(xISS,SB1->B1_ALIQISS)
			Endif
			AADD(xTIPO_PRO ,SB1->B1_TIPO)
			AADD(xLUCRO    ,SB1->B1_PICMRET)
			AADD(xPESO_PRO ,SB1->B1_PESO  * xQTD_PRO[I])
			xPESO_LIQ  := xPESO_LIQ + xPESO_PRO[I]
			
			If !( SB1->B1_UM $ xESPECIE )
				xESPECIE += IIf(!Empty(xESPECIE),"/","") + SB1->B1_UM
			Endif
			AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
			
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa da Condicao de Pagto               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xDESC_PAG := ""
		DbSelectArea("SE4")                    // Condicao de Pagamento
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+xCOND_PAG)
		If Found()
			xDESC_PAG := SE4->E4_DESCRI
		Endif
		
		xENDC_CLI := ""
		xBAIRROC  := ""
		xCEPC_CLI := ""
		xMUNC_CLI := ""
		xESTC_CLI := ""
		xTIPO_CLI := ""
		
		If xTIPO == "D" .Or. xTIPO == "B"
			
			DbSelectArea("SA1")                   // Cadastro de Clientes
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+xFORNECE+xLOJA)
			xCOD_CLI :=SA1->A1_COD                // Codigo do Cliente
			xCliente :=SA1->A1_COD                // Codigo do Cliente
			xNOME_CLI:=SA1->A1_NOME               // Nome
			xEND_CLI :=SA1->A1_END                // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO             // Bairro
			xCEP_CLI :=SA1->A1_CEP                // CEP
			xCOB_CLI :=SA1->A1_ENDCOB             // Endereco de Cobranca
			xREC_CLI :=SA1->A1_ENDENT             // Endereco de Entrega
			xMUN_CLI :=SA1->A1_MUN                // Municipio
			xEST_CLI :=SA1->A1_EST                // Estado
			xCGC_CLI :=SA1->A1_CGC                // CGC
			xINSC_CLI:=SA1->A1_INSCR              // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP             // Transportadora
			xTEL_CLI :=SA1->A1_TEL                // Telefone
			xFAX_CLI :=SA1->A1_FAX                // Fax
			xDDD     :=SA1->A1_DDD                // DDD
			xDDI     :=SA1->A1_DDI                // DDI
			xENDC_CLI:=SA1->A1_ENDCOB
		Else
			DbSelectArea("SA2")                   // Cadastro de Fornecedores
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+xFORNECE+xLOJA)
			xCOD_CLI :=SA2->A2_COD                // Codigo do Cliente
			xCliente :=SA2->A2_COD                // Codigo do Cliente
			xNOME_CLI:=SA2->A2_NOME               // Nome
			xEND_CLI :=SA2->A2_END                // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO             // Bairro
			xCEP_CLI :=SA2->A2_CEP                // CEP
			xCOB_CLI :=""                         // Endereco de Cobranca
			xREC_CLI :=""                         // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN                // Municipio
			xEST_CLI :=SA2->A2_EST                // Estado
			xCGC_CLI :=SA2->A2_CGC                // CGC
			xINSC_CLI:=SA2->A2_INSCR              // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP             // Transportadora
			xTEL_CLI :=SA2->A2_TEL                // Telefone
			xFAX_CLI :=SA2->A2_FAX                // Fax
			xNUM     := ""
			xENDC_CLI:= ""
			xBAIRROC := ""
			xCEPC_CLI:= ""
			xMUNC_CLI:= ""
			xESTC_CLI:= ""
			xDDD     := ""
			xDDI     := ""
		Endif
		
		DbSelectArea("SE2")                    // Contas a Pagar
		DbSetOrder(1)
		xPARC_DUP  := {}                       // Parcela
		xVENC_DUP  := {}                       // Vencimento
		xVALOR_DUP := {}                       // Valor
		xDUPLICATAS:= IIf(DbSeek(xFilial("SE2")+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		Do While !Eof() .And. SE2->E2_NUM==xNUM_DUPLIC .And. xDUPLICATAS==.T.
			If (xCOD_CLI <> SE2->E2_FORNECE) .Or. (xSERIE <> SE2->E2_PREFIXO)
				DbSkip()
				Loop
			Endif
			AADD(xPARC_DUP ,SE2->E2_PARCELA)
			AADD(xVENC_DUP ,SE2->E2_VENCTO)
			AADD(xVALOR_DUP,SE2->E2_VALOR)
			DbSelectArea("SE2")
			DbSkip()
		Enddo
		
		Imprime()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Termino da Impressao da Nota Fiscal                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		IncRegua()
		
		nlin:=0
		DbSelectArea("SF1")
		DbSkip()
		
	Enddo
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento do Programa da Nota Fiscal                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SF2")
Retindex("SF2")
DbSelectArea("SF1")
Retindex("SF1")
DbSelectArea("SD2")
Retindex("SD2")
DbSelectArea("SD1")
Retindex("SD1")
DbSelectArea("SB1")
Retindex("SB1")

Set Device To Screen

SetPgEject(.F.)

If aReturn[5] == 1
	Set Printer TO
	DbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Programa                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  VERIMP  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Set/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ VerIfica posicionamento de papel na Impressora             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerImp()

nlin:= 0
If aReturn[5]==2
	nOpc  := 1
	Do While .T.
		SetPrc(0,0)
		DbCommitAll()
		If MsgYesNo("Fomulario esta posicionado ? ")
			nOpc := 1
		ElseIf MsgYesNo("Tenta Novamente ? ")
			nOpc := 2
		Else
			nOpc := 3
		Endif
		Do Case
			Case nOpc==1
				lContinua:=.T.
				Exit
			Case nOpc==2
				Loop
			Case nOpc==3
				lContinua:=.F.
				Return
		EndCase
	Enddo
Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Impressao de Linhas de Servicos da Nota Fiscal             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IMPSER()

nTamDet := GETMV("MV_NUMITEN")         // Tamanho da Area de Detalhe

// Ao que se refere o servico
if !empty (xREFERENTE)
	@ nLin, 009 psay xREFERENTE
	nLin++
endif

For I:=1 to nTamDet
	If I<= Len(xCOD_PRO)
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial("SF4")+xTES[I])
		xISS_OK:=SF4->F4_ISS
		If xISS_OK == "S"
			if mv_par04 == 2
				If mv_par06 == 1
					// Saida e imprime quantidade = Sim
					@ nLin, 007 PSAY xQTD_PRO[I]           Picture "@E 9999,999.99"
				EndIf
				@ nLin, 022 PSAY (Left(xUNID_PRO[I],03))
				@ nLin, 030 PSAY (Left(xDESC_PRO[I],60))
				@ nLin, 096 PSAY Left(xCOD_PRO[I],15)
				If mv_par05 == 1
					// Saida e imprime unitario = Sim
					@ nLin, 110 PSAY xPRE_UNI[I]           Picture "@E 999,999.9999"
				EndIf
				If mv_par07 == 1
					// Saida e imprime total = Sim
					@ nLin, 131 PSAY xVAL_MERC[I]      PICTURE "@E 999,999,999.99"
				EndIf
			endif
			if mv_par04 == 1
				// Entrada
				@ nLin, 007 PSAY xQTD_PRO[I]           Picture "@E 9999,999.99"
				@ nLin, 022 PSAY (Left(xUNID_PRO[I],03))
				@ nLin, 030 PSAY (Left(xDESC_PRO[I],60))
				@ nLin, 096 PSAY Left(xCOD_PRO[I],15)
				@ nLin, 110 PSAY xPRE_UNI[I]           Picture "@E 999,999.9999"
				@ nLin, 131 PSAY xVAL_MERC[I]          PICTURE "@E 999,999,999.99"
			endif
			xTOT_SERVICO += xVAL_MERC[I]           // Valor Total dos Servicos
			nLin++
			if mv_par04 == 2
				if xIMPMM[I] == "N"
					// nao imprime mao-de-obra e materiais
				else
					_nMOD := (xVAL_MERC[I] * xREDINSS[I]) / 100
					@ nLin, 030 PSAY "MAO DE OBRA ("+STR(xREDINSS[i],6,2) + ")" + "......................."
					@ nLin, 080 PSAY _nMOD          PICTURE "@E 999,999.99"
					nLin++
					_nPER := 100 - xREDINSS[I]
					_nMAT := xVAL_MERC[I] - _nMOD
					//					@ nLin, 030 PSAY "MATERIAIS ( "+STR(_nPER,5,2) + ")" + "........................."
					@ nLin, 030 PSAY "MATERIAIS/EQUIPTOS ( "+STR(_nPER,5,2) + ")" + "................"
					@ nLin, 080 PSAY _nMAT          PICTURE "@E 999,999.99"
					nLin++
				endif
				
				xALI_INSS := 11.00
				if xVAL_INS[I] > 0 .AND. xVALOR_INSS >= GETMV("MV_VLRETIN")
					@ nLin, 030 PSAY "RETENCAO PARA A PREVIDENCIA SOCIAL ("+STR(xALI_INSS,5,2) + ")" + "...."
					@ nLin, 080 PSAY xVAL_INS[I] PICTURE "@E 999,999.99"
					nLin++
				endif
			endif
		endif
	endif
next

nlin++

if xVALOR_ISS > 0 .AND. xBASE_ISS > 0
	@ nLin, 030 PSAY "ISS RETIDO NA FONTE (" +STR(round((xVALOR_ISS/xBASE_ISS)*100,2),5,2) + ")" + "................"
	@ nLin, 080 PSAY xVALOR_ISS PICTURE "@E 999,999.99"
	nLin++
endif

If Alltrim(xCLIENTE) == "000152"

	// valor do imposto de renda
	_ALIQIRF := 1.50
	
	if xVALOR_IRRF > 0
		@ nLin, 030 PSAY "RETENCAO DE IR (" +STR(_ALIQIRF,5,2) + ")" + "....................."
		@ nLin, 080 PSAY xVALOR_IRRF PICTURE "@E 999,999.99"
		nLin++
	endif
	
Else

	// valor do imposto de renda
	_ALIQIRF := 1.00
	
	if xVALOR_IRRF > 0
		@ nLin, 030 PSAY "IMPOSTO DE RENDA NA FONTE (" +STR(_ALIQIRF,5,2) + ")" + ".........."
		@ nLin, 080 PSAY xVALOR_IRRF PICTURE "@E 999,999.99"
		nLin++
	endif

Endif

if (xRETPIS+xRETCOF+xRETCSL) > 0
	@ nLin, 030 PSAY "PIS, COFINS E CSLL RETIDOS ................"
	@ nLin, 080 PSAY xRETPIS+xRETCOF+xRETCSL PICTURE "@E 999,999.99"
	nLin++
endif


Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Impressao Mensagem no Campo Observacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OBS()

If zFranca
	_xDeducao := 0.00
	For _ix := 1 to Len(xDESC_SUF)
		_xDeducao += xDESC_SUF[_ix]
	Next
	If _xDeducao > 0
		_xALIQICM := xICMS[1]
		nlin :=nlin+1
		@ nLin, nCol PSAY "DEDUCAO DO ICMS - "+Transf(_xALIQICM,"@E 99.99")+" %..."
		@ nlin, 055  PSAY _nVlrTotal - xTOT_FAT Picture "@E 99,999,999.99"
		nlin :=nlin+1
		@ nLin, nCol PSAY "VALOR LIQUIDO ............"
		@ nlin, 055  PSAY xTOT_FAT    Picture "@E 99,999,999.99"
		If !Empty(xSUFRAMA) .And. !Empty(xCODMUN)
			nlin :=nlin+1
			@ nLin, nCol PSAY "REGISTRO NO SUFRAMA SOB No. "+xSUFRAMA
		Endif
	Endif
ElseIf !Empty(xSUFRAMA) .And. !Empty(xCODMUN)
	nlin :=nlin+1
	@ nLin, nCol PSAY "REGISTRO NO SUFRAMA SOB No. "+xSUFRAMA
Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Impressao do Parcelamento das Duplicacatas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Duplic()

nlin    := nlin + 1
nCol    := 012
nAjuste := 0



// So imprime as duplicata no Ultimo Formulario
//If _xFOLHA == _xTOTFOL
For BB:= 1 to 8
	//If !CsmIsPar(BB)  // Impar
	//	nlin   := nlin + 1
	//	nCol   := 139
	//	nAjuste:= 0
	//Endif
	If xDUPLICATAS==.T. .And. BB<=Len(xVALOR_DUP)
		@ nlin, nCol + nAjuste       PSAY xNUM_NF+IIf(Alltrim(xPARC_DUP[BB])=="","","-"+xPARC_DUP[BB])
		@ nlin, nCol + 11 + nAjuste  PSAY xVALOR_DUP[BB] Picture "@E 999,999.99"
		@ nlin, nCol + 24 + nAjuste  PSAY xVENC_DUP[BB]
		nAjuste := nAjuste + 34
	Endif
Next
//Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ Imprime a Nota Fiscal de Entrada e de Saida                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico RDMAKE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imprime()

nCol      := 000
nQtdcol   := 060
For nX := 1 to Len(aFormulas)
	xFORMULA  := aFormulas[nX]
	nColini   := 1
	_lcontinua:= .T.
	If !Empty(xFORMULA)
		_lcontinua:= .T.
	Else
		_lcontinua:= .F.
	Endif
	Do While  _lcontinua
		If !Empty(Substr(FORMULA(xFORMULA),nColini,nQtdcol))
			aAdd(aDadosCom, Upper(Substr(FORMULA(xFORMULA),nColini,nQtdcol)))
			nColini += nQtdcol
		Else
			_lcontinua := .F.
		Endif
	Enddo
Next nX



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cabecalho()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao da Fatura/Duplicata       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nlin:=18
Duplic()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados dos Produtos Vendidos         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nlin:=25
// Complemento de IPI / ICMS
If xTIPO <> "I" .And. xTIPO <> "P"
	ImpSer()                  // Dados dos Servicos
Endif

nlin:=nlin+1

// Carrega Observacoes digitadas na tela no array

if !Empty(_cOBS01)
	aAdd(aDadosCom, _cOBS01)
endif
if !Empty(_cOBS02)
	aAdd(aDadosCom, _cOBS02)
endif
if !Empty(_cOBS03)
	aAdd(aDadosCom, _cOBS03)
endif
if !Empty(_cOBS04)
	aAdd(aDadosCom, _cOBS04)
endif
if !Empty(_cOBS05)
	aAdd(aDadosCom, _cOBS05)
endif
if !Empty(_cOBS06)
	aAdd(aDadosCom, _cOBS06)
endif
if !Empty(_cOBS07)
	aAdd(aDadosCom, _cOBS07)
endif

// 9 numero maximo de linhas do array = 7 das observacoes e 2 do tes

nLin  := 67
_pula := 9 - len(adadoscom)

for _w:=1 to len(adadoscom)
	@ nLin, 009 psay aDadoscom[_w]
	nLin++
next _w

nLin := nLin + _pula    // nao precisaria porque força a linha 80 abaixo

//

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais da NF                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nlin := 74
if xTOT_SERVICO > 0
	@ nlin, 060  PSAY xVALOR_ISS       	Picture "@E@R 999,999,999.99"  	// Valor do ISS
	@ nlin, 090  PSAY xTOT_SERVICO     	Picture "@E@R 999,999,999.99"  	// Valor Total dos Servicos
	@ nlin, 128  PSAY xTOT_FAT     		Picture "@E@R 999,999,999.99"  	// Valor Total NF
endif

@ 80, 132 psay xNUM_NF
@ 81, 000 PSAY ""
@ 82, 000 PSAY ""
@ 83, 000 PSAY ""
@ 84, 000 PSAY ""
@ 85, 000 PSAY ""
@ 86, 000 PSAY ""
@ 87, 000 PSAY ""
@ 88, 000 PSAY ""

SetPrc(0,0)                       // (Zera o Formulario)

Return .T.



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho da N.F.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function Cabecalho()
SetPrc(0,0)                           // (Zera o Formulario)
nlin := 0
@ 00, 000 PSAY Chr(27)+"0"            // impressao em oitavos   2 = sextos
@ 00, 001 PSAY Chr(15)                // Compressao de Impressao

nlin := 4
If mv_par04 == 1
	@ nlin, 116 PSAY "XX"
else
	@ nlin, 099 PSAY "XX"
endif
@ nlin, 138 PSAY xNUM_NF                           // Numero da Nota Fiscal


nlin:=9
If !_lMAISCFO
	@ nLin, 009 PSAY Left(xNATUREZA[1],40)              // Texto  da Natureza de Operacao
	@ nLin, 068 PSAY xCF[1]          Picture "@R 9.999"  // Codigo da Natureza de Operacao
Else
	@ nLin, 009 PSAY "CONFORME ABAIXO"
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao dos Dados do Cliente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nlin:=nlin+3

@ nLin, 009 PSAY Left(Alltrim(xNOME_CLI) + " ( "+xCLIENTE + "-" + xLOJA+" ) ",88)          //Nome do Cliente
If !Empty(xCGC_CLI)
	If Len(Alltrim(xCGC_CLI))>11
		@ nlin, 104 PSAY xCGC_CLI Picture "@R 99.999.999/9999-99"
	Else
		@ nlin, 104 PSAY xCGC_CLI Picture "@R 999.999.999-99"
	Endif
Endif

@ nlin, 137 PSAY xEMISSAO              // Data da Emissao do Documento

nlin:=nlin+2

@ nLin, 009 PSAY Left(Alltrim(xEND_CLI),60)             // Endereco
@ nlin, 083 PSAY xBAIRRO                                // Bairro
@ nlin, 118 PSAY xCEP_CLI Picture "@R 99999-999"        // CEP

If _lOkTela
	_dDATASAI := Ctod("")                // DDataBase
	_cHORASAI := Space(5)                // Left(Time(),5)
	_cOBS01   := Space(60)
	_cOBS02   := Space(60)
	_cOBS03   := Space(60)
	_cOBS04   := Space(60)
	_cOBS05   := Space(60)
	_cOBS06   := Space(60)
	_cOBS07   := Space(60)
	
	@ 150, 100 TO 400, 530 DIALOG oDlg1 TITLE "Dados Adicionais                    N.F. "+xNUM_NF+"-"+xSERIE
	@ 005, 005 Say "Data da Saida   "
	@ 015, 005 Say "Hora da Saida   "
	@ 025, 005 Say "Observacao 01   "
	@ 035, 005 Say "Observacao 02   "
	@ 045, 005 Say "Observacao 03   "
	@ 055, 005 Say "Observacao 04   "
	@ 065, 005 Say "Observacao 05   "
	@ 075, 005 Say "Observacao 06   "
	@ 085, 005 Say "Observacao 07   "
	
	@ 005, 060 GET _dDATASAI  Picture "@!"                             SIZE  53, 11
	@ 015, 060 GET _cHORASAI  Picture "@R 99:99"                       SIZE  53, 11
	@ 025, 060 GET _cOBS01    Picture "@!"                             SIZE 125, 11
	@ 035, 060 GET _cOBS02    Picture "@!"                             SIZE 125, 11
	@ 045, 060 GET _cOBS03    Picture "@!"                             SIZE 125, 11
	@ 055, 060 GET _cOBS04    Picture "@!"                             SIZE 125, 11
	@ 065, 060 GET _cOBS05    Picture "@!"                             SIZE 125, 11
	@ 075, 060 GET _cOBS06    Picture "@!"                             SIZE 125, 11
	@ 085, 060 GET _cOBS07    Picture "@!"                             SIZE 125, 11
	@ 100, 155 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
	
Endif
@ nlin, 137 PSAY _dDATASAI                 // Data da Saida do Documento

nlin:=nlin+2

@ nLin, 009 PSAY xMUN_CLI                  // Municipio

_xTelFAx := Alltrim(xDDD)+" "
_xTelFAx += Alltrim(xTEL_CLI)

@ nlin, 073 PSAY _xTelFAx
@ nlin, 094 PSAY xEST_CLI                  // U.F.
@ nlin, 100 PSAY xINSC_CLI                 // Insc. Estadual
@ nlin, 137 PSAY _cHORASAI   Picture "@R 99:99"


Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()

cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
AADD(aRegs,{cPerg,"01","Da Nota Fiscal      ?","","","mv_ch1","C",09,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ate a Nota Fiscal   ?","","","mv_ch2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Da Serie            ?","","","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Tipo de Operacao    ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","NF. Entrada","","","","","NF. Saida","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Imprime Unitario NFS?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Imprime Quantid. NFS?","","","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Imprime Total    NFS?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais da NF                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Rodape1()

nlin := 53
nCom := 138
nlin:=nlin+3
@ nlin, 008  PSAY Replicate("*",14)  // Base do ICMS
@ nlin, 032  PSAY Replicate("*",14)  // Valor do ICMS
@ nlin, 064  PSAY Replicate("*",14)  // Base ICMS Ret.
@ nlin, 088  PSAY Replicate("*",14)  // Valor  ICMS Ret.
@ nlin, 120  PSAY Replicate("*",14)  // Valor Tot. Prod.
nlin:=nlin+1
@ nlin, nCom PSAY "CONTINUA NO PROXIMO FORMULARIO.  FOLHA: "+AllTrim(Str(_xFOLHA))+" DE "+AllTrim(Str(_xTOTFOL))
nlin:=nlin+1
@ nlin, 008  PSAY Replicate("*",14)  // Valor do Frete
@ nlin, 032  PSAY Replicate("*",14)  // Valor Seguro
@ nlin, 064  PSAY Replicate("*",14)  // Despesa acessoria
@ nlin, 088  PSAY Replicate("*",14)  // Valor do IPI
@ nlin, 120  PSAY Replicate("*",14)  // Valor Total NF
nlin:=nlin+1

SetPrc(0,0)                              // (Zera o Formulario)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ROTINA   ³ Autor ³  Eleandro Casagrande  ³ Data ³ Set/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina que chama Rodape e Cabecalho NF Entrada / Saida     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico RDMAKE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Rotina()

// Aqui testes de Quebra de Folhas (uma mesma NF)
// x linhas por folha
_xVAR1 := (_xNUMLIN / _xLINPFOL)      // Nao Inteiro
_xVAR2 := Int(_xNUMLIN / _xLINPFOL)   // Inteiro
If _xVAR1 == _xVAR2
	_lOkTela := .F.
	Rodape1()      // Fecha Folha Imprimindo Rodape com Asteristicos
	_xFOLHA += 1   // Contador de Folhas
	Cabecalho()    // Abre Nova Folha Imprimindo Cabecalho (sem abrir tela dos dados adicionais)
	nlin:=27
Endif

Return
