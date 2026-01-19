#include "rwmake.ch"

* ---------------------------------------------------------------------------- *
* Programa..: Ev_NfDiv.prw                                                     *
* Autor.....: Eleandro/Maira                                                   *
* Data......: Setembro, 2004                                                   *
* Nota......: Emissao Nota Fiscal de Entrada /  Saida                          *
* Uso.......: Divibom                                                          *
* ---------------------------------------------------------------------------- *

User function EV_NFDIV()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Da Nota Fiscal                       ³
//³ mv_par02             // Ate a Nota Fiscal                    ³
//³ mv_par03             // Da Serie                             ³
//³ mv_par04             // Nota Fiscal de Entrada/Saida         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_toticmp  := 0
_toticmt  := 0
xCF2      := ""
xCF3      := ""
xNATUR2   := ""
xNATUR3   := ""
_nVia     := 0
xTOTINDE  := 0
xTOTACRE  := 0
xTOTDESC  := 0
xQTDUN    := 0
CbTxt     := ""
CbCont    := ""
nOrdem    := 0
Alfa      := 0
ultrec    := 0
Z         := 0
M         := 0
tamanho   := "G"
limite    := 220
nLin      := 0
nLastKey  := 0
titulo    := PADC("Nota Fiscal - Nfiscal",74)
cDesc1    := PADC("Este programa ira emitir a Nota Fiscal de Entrada/Saida",74)
cDesc2    := ""
cDesc3    := PADC("da Nfiscal",74)
cNatureza := ""
aReturn   := { "Especial", 1,"Administracao", 1, 2, 1,"",1 }
nomeprog  := "nfiscal"
cPerg     := "NFSIGW"
lContinua := .T.
xFlag     := 0
wnrel     := "NFSIGW"
xDTSAIDA  := dDataBase
xHRSAIDA  := Substr(Time(),1,2)+Substr(Time(),4,2)
_cPLaca   := ""
xEST_TRANSP:=""
xCGC_TRANSP:=""
xEND_TRANSP:=""
xMUN_TRANSP:=""
xEST_TRANSP:=""
xINS_TRANSP:=""
_wVez      := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tamanho do Formulario de Nota Fiscal (em Linhas)          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamNf:=72               // Apenas Informativo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas, busca o padrao da Nfiscal           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)      // Pergunta no SX1
cString:="SF2"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Posicao do Formulario na Impressora                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do Processamento da Nota Fiscal                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RptDetail() })
Return

static Function RptDetail()

If mv_par04 == 2
	dbSelectArea("SF2")                // * Cabecalho da Nota Fiscal Saida
	dbSetOrder(1)
	dbSeek(xFilial("SF2")+mv_par01+mv_par03,.t.)
	
	dbSelectArea("SD2")                // * Itens de Venda da Nota Fiscal
	dbSetOrder(10)
	dbSeek(xFilial("SD2")+mv_par01+mv_par03)
	cPedant := SD2->D2_PEDIDO
Else
	dbSelectArea("SF1")                // * Cabecalho da Nota Fiscal Entrada
	DbSetOrder(1)
	dbSeek(xFilial("SF1")+mv_par01+mv_par03,.t.)
	
	dbSelectArea("SD1")                // * Itens da Nota Fiscal de Entrada
	dbSetOrder(3)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If mv_par04 == 2
	dbSelectArea("SF2")
	do While !eof() .and. SF2->F2_DOC <= mv_par02 .and. lContinua .And. xFilial("SF2")==SF2->F2_FILIAL
		
		If SF2->F2_SERIE # mv_par03    // Se a Serie do Arquivo for Diferente
			DbSkip()                    // do Parametro Informado !!!
			Loop
		Endif
		
		IF lAbortPrint
			@ 00,01 PSAY "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		
		nLinIni:=nLin                         // Linha Inicial da Impressao
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicio de Levantamento dos Dados da Nota Fiscal              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// * Cabecalho da Nota Fiscal
		
		xNUM_NF     := SF2->F2_DOC             // Numero
		xSERIE      := SF2->F2_SERIE           // Serie
		xEMISSAO    := SF2->F2_EMISSAO         // Data de Emissao
		xTOT_FAT    := SF2->F2_VALBRUT
		xVAL_FAT    := SF2->F2_VALFAT          // Valor Total da Fatura
		xCLIENTE    := SF2->F2_CLIENTE         // Codigo do cliente
		xLOJA       := SF2->F2_LOJA            // Loja
		
		If xTOT_FAT == 0
			xTOT_FAT := SF2->F2_VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE+SF2->F2_DESPESA
		Endif
		
		xFRETE      := SF2->F2_FRETE           // Frete
		xSEGURO     := SF2->F2_SEGURO          // Seguro
		xDESPESA    := SF2->F2_DESPESA         // Despesa
		xBASE_ICMS  := SF2->F2_BASEICM         // Base   do ICMS
		xBASE_IPI   := SF2->F2_BASEIPI         // Base   do IPI
		xVALOR_ICMS := SF2->F2_VALICM          // Valor  do ICMS
		xICMS_RET   := SF2->F2_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI  := SF2->F2_VALIPI          // Valor  do IPI
		xVALOR_MERC := SF2->F2_VALMERC         // Valor  da mercadoria
		//xTOT_FAT    := SF2->F2_VALFAT          // Valor  da fatura
		
		xNUM_DUPLIC := SF2->F2_DUPL            // Numero da Duplicata
		xCOND_PAG   := SF2->F2_COND            // Condicao de Pagamento
		xPBRUTO     := SF2->F2_PBRUTO          // Peso Bruto
		xPLIQUI     := SF2->F2_PLIQUI          // Peso Liquido
		xTIPO       := SF2->F2_TIPO            // Tipo do Cliente
		xESPECIE    := SF2->F2_ESPECI1         // Especie 1 no Pedido
		xVOLUME     := SF2->F2_VOLUME1         // Volume 1 no Pedido
		xCARGA      := SF2->F2_CARGA           // Codigo da carga
		xSEQCAR     := SF2->F2_SEQCAR          // Sequencia da carga
		_cPlaca     := ""                      // Placa do veiculo
		
		if !empty(xCARGA)
			// Cargas
			dbselectarea("DAK")
			dbsetorder(1)
			if dbseek(xFilial("DAK") + xCARGA + xSEQCAR)
				_cCaminh := DAK->DAK_CAMINH    // Codigo do veiculo
				_cPlaca  := ""
				// Veiculos
				dbselectarea("DA3")
				dbsetorder(1)
				if dbseek(xFilial("DA3") + _cCaminh )
					_cPlaca := DA3->DA3_PLACA
				endif
			endif
		endif
		
		dbSelectArea("SD2")                   // * Itens de Venda da N.F.
		dbSetOrder(10)
		dbSeek(xFilial("SD2")+xNUM_NF+xSERIE)
		
		cPedAtu  := SD2->D2_PEDIDO
		cItemAtu := SD2->D2_ITEMPV
		
		xPED_VEND:={}                         // Numero do Pedido de Venda
		xITEM_PED:={}                         // Numero do Item do Pedido de Venda
		xNUM_NFDV:={}                         // nUMERO QUANDO HOUVER DEVOLUCAO
		xPREF_DV :={}                         // Serie  quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xCODBAR  :={}                         // Codigo barras produto
		xPRE_UNI :={}                         // Preco Unitario de Venda
		xPRE_TAB :={}                         // Preco Unitario de Tabela
		xVAL_ACR :={}                         // Valor do Acrescimo Financeiro
		xIPI     :={}                         // Porcentagem do IPI
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_ACRE:={}                         // Valor do acrescimo
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCF      :={}                         // Classificacao quanto natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // Aliquota de icms do produto
		xVLR_ICMP:={}                         // Valor do icms do produto
		xICMSRET :={}                         // Valor do icms retido
		xDESCIND :={}                         // Desconto por indenizacao
		_cFormula:={}                         // Array da formula
		
		do while !eof() .and. SD2->D2_DOC==xNUM_NF .and. SD2->D2_SERIE==xSERIE
			If SD2->D2_SERIE # mv_par03        // Se a Serie do Arquivo for Diferente
				Dbselectarea("SD2")
				DbSkip()                        // do Parametro Informado !!!
				Loop
			Endif
			AADD(xPED_VEND ,SD2->D2_PEDIDO)
			AADD(xITEM_PED ,SD2->D2_ITEMPV)
			AADD(xNUM_NFDV ,IIF(Empty(SD2->D2_NFORI),"",SD2->D2_NFORI))
			AADD(xPREF_DV  ,SD2->D2_SERIORI)
			AADD(xICMS     ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			AADD(xCOD_PRO  ,SD2->D2_COD)
			AADD(xQTD_PRO  ,SD2->D2_QUANT)     // Guarda as quant. da NF
			AADD(xPRE_UNI  ,SD2->D2_PRCVEN)
			AADD(xPRE_TAB  ,SD2->D2_PRUNIT)
			AADD(xVAL_ACR  ,SD2->D2_VALACRS)
			AADD(xIPI      ,IIF(Empty(SD2->D2_IPI),0,SD2->D2_IPI))
			AADD(xVAL_IPI  ,SD2->D2_VALIPI)
			AADD(xDESC     ,SD2->D2_DESC)
			AADD(xVAL_DESC ,SD2->D2_DESCON)
			AADD(xVAL_ACRE ,SD2->D2_VALACRS)
			AADD(xVAL_MERC ,SD2->D2_TOTAL)
			AADD(xTES      ,SD2->D2_TES)
			AADD(xCF       ,SD2->D2_CF)
			AADD(xICM_PROD ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			AADD(xVLR_ICMP ,iif(empty(SD2->D2_VALICM),0,SD2->D2_VALICM))
			AADD(xICMSRET  ,SD2->D2_ICMSRET)
			AADD(xDESCIND  ,SD2->D2_DESIND)
			
			dbselectarea("SB1")
			dbsetorder(1)
			if dbseek(xFilial("SB1")+SD2->D2_COD)
				AADD(xCODBAR, SB1->B1_CODBAR)
			endif
			
			dbselectarea("SD2")
			dbskip()
			
		Enddo
		
		dbSelectArea("SB1")                     // * Desc. Generica do Produto
		dbSetOrder(1)
		xPESO_PRO :={}                          // Peso Liquido
		xPESO_UNIT:={}                          // Peso Unitario do Produto
		xDESCRICAO:={}                          // Descricao do Produto
		xUNID_PRO :={}                          // Unidade do Produto
		xQTD_EMB  :={}
		xCOD_TRIB :={}                          // Codigo de Tributacao
		xMEN_TRIB :={}                          // Mensagens de Tributacao
		xCOD_FIS  :={}                          // Cogigo Fiscal
		xCLAS_FIS :={}                          // Classificacao Fiscal
		xMEN_POS  :={}                          // Mensagem da Posicao IPI
		xISS      :={}                          // Aliquota de ISS
		xTIPO_PRO :={}                          // Tipo do Produto
		xLUCRO    :={}                          // Margem de Lucro p/ ICMS Solidario
		xCLFISCAL :={}
		xPESO_LIQ := 0
		xPrcCons  :={}                          // Preco ao Consumidor
		xICM_PAUTA:={}                          // Icms de pauta
		I:=1
		
		For I:=1 to Len(xCOD_PRO)
			
			dbSeek(xFilial()+xCOD_PRO[I])
			AADD(xPESO_PRO ,SB1->B1_PESO * xQTD_PRO[I])
			xPESO_LIQ  := xPESO_LIQ + xPESO_PRO[I]
			AADD(xPESO_UNIT , SB1->B1_PESO)
			AADD(xUNID_PRO ,SB1->B1_UM)
			AADD(xQTD_EMB ,SB1->B1_QE)
			AADD(xDESCRICAO ,SB1->B1_DESC)
			AADD(xCOD_TRIB ,SB1->B1_ORIGEM)
			If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
			Endif
			
			npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			
			if npElem == 0
				AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
			endif
			
			npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			
			DO CASE
				CASE npElem == 1
					_CLASFIS := "A"
				CASE npElem == 2
					_CLASFIS := "B"
				CASE npElem == 3
					_CLASFIS := "C"
				CASE npElem == 4
					_CLASFIS := "D"
				CASE npElem == 5
					_CLASFIS := "E"
				CASE npElem == 6
					_CLASFIS := "F"
			ENDCASE
			
			nPteste := Ascan(xCLFISCAL,_CLASFIS)
			If nPteste == 0
				AADD(xCLFISCAL,_CLASFIS)
			Endif
			
			AADD(xCOD_FIS ,_CLASFIS)
			If SB1->B1_ALIQISS > 0
				AADD(xISS ,SB1->B1_ALIQISS)
			Endif
			AADD(xTIPO_PRO ,SB1->B1_TIPO)
			AADD(xLUCRO    ,SB1->B1_PICMRET)
			AADD(xPRCCONS  ,SB1->B1_PRCCONS)
			AADD(xICM_PAUTA,SB1->B1_VLR_ICM)
			
			// Calculo do Peso Liquido da Nota Fiscal
			
			xPESO_LIQUID:=0                                 // Peso Liquido da Nota Fiscal
			For w:=1 to Len(xPESO_PRO)
				xPESO_LIQUID:=xPESO_LIQUID+xPESO_PRO[w]
			Next
			
		Next
		
		dbSelectArea("SC5")                            // * Pedidos de Venda
		dbSetOrder(1)
		
		xPED        := {}
		xPESO_BRUTO := 0
		xP_LIQ_PED  := 0
		xPED_CLI    := {}
		
		For I:=1 to Len(xPED_VEND)
			
			dbSeek(xFilial("SC5")+xPED_VEND[I])
			If ASCAN(xPED_CLI,xPED_VEND[I])==0
				dbSeek(xFilial("SC5")+xPED_VEND[I])
				xTIPO_CLI   :=SC5->C5_TIPOCLI            // Tipo de Cliente
				xCOD_MENS   :=SC5->C5_MENPAD             // Codigo da Mensagem Padrao
				xMENSAGEM   :=SC5->C5_MENNOTA            // Mensagem para a Nota Fiscal
				xTPFRETE    :=SC5->C5_TPFRETE            // Tipo de Entrega
				xCONDPAG    :=SC5->C5_CONDPAG            // Condicao de Pagamento
				xPESO_BRUTO :=SC5->C5_PBRUTO             // Peso Bruto
				xP_LIQ_PED  :=xP_LIQ_PED + SC5->C5_PESOL // Peso Liquido
				xCOD_VEND   := {SC5->C5_VEND1,;          // Codigo do Vendedor 1
				SC5->C5_VEND2,;          // Codigo do Vendedor 2
				SC5->C5_VEND3,;          // Codigo do Vendedor 3
				SC5->C5_VEND4,;          // Codigo do Vendedor 4
				SC5->C5_VEND5}           // Codigo do Vendedor 5
				xDESC_NF    := {SC5->C5_DESC1,;          // Desconto Global 1
				SC5->C5_DESC2,;          // Desconto Global 2
				SC5->C5_DESC3,;          // Desconto Global 3
				SC5->C5_DESC4}           // Desconto Global 4
				AADD(xPED,xPED_VEND[I])
			Endif
			
			If xP_LIQ_PED >0
				xPESO_LIQ := xP_LIQ_PED
			Endif
			
		Next
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa da Condicao de Pagto               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("SE4")                    // Condicao de Pagamento
		dbSetOrder(1)
		dbSeek(xFilial("SE4")+xCONDPAG)
		xDESC_PAG := SE4->E4_DESCRI
		xCONDDIA  := SE4->E4_COND
		xPER_ACRS := SE4->E4_ACRSFIN
		
		dbSelectArea("SC6")                    // * Itens de Pedido de Venda
		dbSetOrder(1)
		xDESC_PRO:={}                          // Descricao aux do produto
		xDESCRICAO:={}                         // descricao no pedido de venda
		xUNI_PED :={}                          // Unidade do pedido
		
		J:=Len(xPED_VEND)
		For I:=1 to J
			dbSeek(xFilial("SC6")+xPED_VEND[I]+xITEM_PED[I])
			AADD(xDESCRICAO, SC6->C6_DESCRI)
			//AADD(xDESC_PRO, SC6->C6_DESCRI)
			AADD(xVAL_DESC, SC6->C6_VALDESC)
			AADD(xUNI_PED , SC6->C6_UM)
		Next
		
		If xTIPO=='N' .OR. xTIPO=='C' .OR. xTIPO=='P' .OR. xTIPO=='I' .OR. xTIPO=='S' .OR. xTIPO=='T' .OR. xTIPO=='O'
			
			dbSelectArea("SA1")                // * Cadastro de Clientes
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+xCLIENTE+xLOJA)
			
			xCOD_CLI :=SA1->A1_COD             // Codigo do Cliente
			xNOME_CLI:=SA1->A1_NOME            // Nome
			xNOME_FAN:=SA1->A1_NREDUZ          // Nome Fantasia
			xEND_CLI :=SA1->A1_END             // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO          // Bairro
			xCEP_CLI :=SA1->A1_CEP             // CEP
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xREC_CLI :=SA1->A1_ENDENT          // Endereco de Entrega
			xMUN_CLI :=SA1->A1_MUN             // Municipio
			xEST_CLI :=SA1->A1_EST             // Estado
			xINSC_CLI:=SA1->A1_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP          // Transportadora
			xTEL_CLI :=SA1->A1_TEL             // Telefone
			xFAX_CLI :=SA1->A1_FAX             // Fax
			xSUFRAMA :=SA1->A1_SUFRAMA         // Codigo Suframa
			xCALCSUF :=SA1->A1_CALCSUF         // Calcula Suframa
			xMenNotx :=SA1->A1_MSGNOTA
			xDESCLI  :=SA1->A1_DESCONT         // Desconto do Cliente
			xCGC_CLI :=SA1->A1_CGC             // CGC
			xGRP_CLI :=SA1->A1_GRPVEN          // Grupo de clientes
			xUSA_BAR :=SA1->A1_USABAR          // Usa codigo de barras S/N
			
			dbSelectArea("SA1")
			
			// Alteracao p/ Calculo de Suframa
			if !empty(xSUFRAMA) .and. xCALCSUF =="S"
				IF XTIPO == 'D' .OR. XTIPO == 'B'
					zFranca := .F.
				else
					zFranca := .T.
				endif
			Else
				zfranca:= .F.
			endif
			
		Else
			
			zFranca:=.F.
			dbSelectArea("SA2")                // * Cadastro de Fornecedores
			dbSetOrder(1)
			dbSeek(xFilial("SA2")+xCLIENTE+xLOJA)
			xCOD_CLI :=SA2->A2_COD             // Codigo do Fornecedor
			xNOME_CLI:=SA2->A2_NOME            // Nome Fornecedor
			xNOME_FAN:=SA2->A2_NREDUZ          // Nome Fantasia
			xEND_CLI :=SA2->A2_END             // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO          // Bairro
			xCEP_CLI :=SA2->A2_CEP             // CEP
			xCOB_CLI :=""                      // Endereco de Cobranca
			xREC_CLI :=""                      // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN             // Municipio
			xEST_CLI :=SA2->A2_EST             // Estado
			xCGC_CLI :=SA2->A2_CGC             // CGC
			xGRP_CLI := ""                     // Grupo de clientes
			xINSC_CLI:=SA2->A2_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP          // Transportadora
			xTEL_CLI :=SA2->A2_TEL             // Telefone
			xFAX_CLI :=SA2->A2_FAX             // Fax
			xDESCLI  :=0
			xMenNotx :=" "
			xUSA_BAR :=""
			
		Endif
		
		dbSelectArea("SA3")                   // * Cadastro de Vendedores
		dbSetOrder(1)
		xVENDEDOR:={}                         // Nome do Vendedor
		I:=1
		J:=Len(xCOD_VEND)
		For I:=1 to J
			dbSeek(xFilial()+xCOD_VEND[I])
			Aadd(xVENDEDOR,SA3->A3_NREDUZ)
		Next
		
		If xICMS_RET > 0                         // Apenas se ICMS Retido > 0
			dbSelectArea("SF3")                   // * Cadastro de Livros Fiscais
			dbSetOrder(4)
			dbSeek(xFilial("SF3")+SA1->A1_COD+SA1->A1_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
			If Found()
				xBSICMRET:=F3_BASERET
			Else
				xBSICMRET:=0
			Endif
		Else
			xBSICMRET:=0
		Endif
		
		dbSelectArea("SA4")                   // * Transportadoras
		dbSetOrder(1)
		dbSeek(xFilial("SA4")+SF2->F2_TRANSP)
		
		xNOM_TRANSP := SA4->A4_NOME           // Nome Transportadora
		xEND_TRANSP := SA4->A4_END            // Endereco
		xMUN_TRANSP := SA4->A4_MUN            // Municipio
		xEST_TRANSP := SA4->A4_EST            // Estado
		xVIA_TRANSP := SA4->A4_VIA            // Via de Transporte
		xCGC_TRANSP := SA4->A4_CGC            // CGC
		xINS_TRANSP := SA4->A4_INSEST         // Inscricao Estadual
		xTEL_TRANSP := SA4->A4_TEL            // Fone
		
		dbSelectArea("SE1")                   // * Contas a Receber
		dbSetOrder(1)
		xPARC_DUP  :={}                       // Parcela
		xVENC_DUP  :={}                       // Vencimento
		xVALOR_DUP :={}                       // Valor
		xDUPLICATAS:=IIF(dbSeek(xFilial("SE1")+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		do while !eof() .and. SE1->E1_NUM==xNUM_DUPLIC .and. xDUPLICATAS==.T.
			If !("NF " $ SE1->E1_TIPO)
				dbSkip()
				Loop
			endif
			AADD(xPARC_DUP ,SE1->E1_PARCELA)
			AADD(xVENC_DUP ,SE1->E1_VENCTO)
			AADD(xVALOR_DUP,SE1->E1_VALOR)
			dbSkip()
		enddo
		
		dbSelectArea("SF4")                   // * Tipos de Entrada e Saida
		DbSetOrder(1)
		dbSeek(xFilial()+xTES[1])
		xNATUREZA:=SF4->F4_TEXTO              // Natureza da Operacao
		xMENTES  :=SF4->F4_MENSAGE
		
		Imprime()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Termino da Impressao da Nota Fiscal                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nLin:=0
		dbSelectArea("SF2")
		dbSkip()                      // passa para a proxima Nota Fiscal
		
	EndDo
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LIMPA CONTEUDO DO PARAMETRO 'MV_NF1'  -  ACRESCENTADO POR EVANDRO  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX6")
	DbSeek(xFilial("SX6")+"MV_NF1")
	If Found()
		RecLock("SX6",.F.)
		SX6->X6_CONTEUD := Space(06)
		MsUnlock()
	Endif
	
Else
	
	dbSelectArea("SF1")              // * Cabecalho da Nota Fiscal Entrada
	dbsetorder(1)
	dbSeek(xFilial("SF1")+mv_par01+mv_par03,.t.)
	do While !eof() .and. SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE <= xFilial("SF1")+mv_par02+mv_par03
		
		if SF1->F1_SERIE # mv_par03    // Se a Serie do Arquivo for Diferente
			DbSkip()                    // do Parametro Informado !!!
			Loop
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa  regua de impressao                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		IF lAbortPrint
			@ 00,01 PSAY "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		
		nLinIni:=nLin                         // Linha Inicial da Impressao
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicio de Levantamento dos Dados da Nota Fiscal              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		xNUM_NF     :=SF1->F1_DOC             // Numero
		xSERIE      :=SF1->F1_SERIE           // Serie
		xFORNECE    :=SF1->F1_FORNECE         // Cliente/Fornecedor
		xLOJA       :=SF1->F1_LOJA            // Loja do Cliente
		xEMISSAO    :=SF1->F1_EMISSAO         // Data de Emissao
		xTOT_FAT    :=SF1->F1_VALBRUT         // Valor Bruto da Compra
		xFRETE      :=SF1->F1_FRETE           // Frete
		xSEGURO     :=SF1->F1_SEGURO          // Seguro
		xDESPESA    :=SF1->F1_DESPESA         // Despesa
		xBASE_ICMS  :=SF1->F1_BASEICM         // Base   do ICMS
		xBASE_IPI   :=SF1->F1_BASEIPI         // Base   do IPI
		xBSICMRET   :=SF1->F1_BRICMS          // Base do ICMS Retido
		xVALOR_ICMS :=SF1->F1_VALICM          // Valor  do ICMS
		xICMS_RET   :=SF1->F1_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI  :=SF1->F1_VALIPI          // Valor  do IPI
		xVALOR_MERC :=SF1->F1_VALMERC         // Valor  da Mercadoria
		xNUM_DUPLIC :=SF1->F1_DUPL            // Numero da Duplicata
		xCOND_PAG   :=SF1->F1_COND            // Condicao de Pagamento
		xTIPO       :=SF1->F1_TIPO            // Tipo do Cliente
		xTPFRETE    :="C"
		
		dbSelectArea("SD1")                   // * Itens da N.F. de Compra
		dbSetOrder(1)
		dbSeek(xFilial("SD1")+xNUM_NF+xSERIE+xFORNECE+xLOJA)
		
		cPedAtu  := SD1->D1_PEDIDO
		cItemAtu := SD1->D1_ITEMPC
		
		xPEDIDO  :={}                         // Numero do Pedido de Compra
		xITEM_PED:={}                         // Numero do Item do Pedido de Compra
		xNUM_NFDV:={}                         // Numero quando houver devolucao
		xPREF_DV :={}                         // Serie  quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xDESCRICAO:={}                        // Descricao no SD1
		xPRE_UNI :={}                         // Preco Unitario de Compra
		xPRE_TAB :={}                         // Preco de tabela (unitario)
		xVAL_ACR :={}                         // Valor do Acrescimo Financeiro
		xIPI     :={}                         // Porcentagem do IPI
		xPESOPROD:={}                         // Peso do Produto
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_ACRE:={}                         // Valor do acrescimo
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCF      :={}                         // Classificacao quanto natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		xVLR_ICMP:={}                         // Valor do icms do produto
		xDESCIND :={}                         // Desconto de indenizacao
		xICMSRET :={}
		
		do while !eof() .and. SD1->D1_DOC==xNUM_NF .and. SD1->D1_SERIE==xSERIE .and. SD1->D1_FORNECE==xFORNECE .and. SD1->D1_LOJA==xLOJA
			if SD1->D1_SERIE # mv_par03        // Se a Serie do Arquivo for Diferente
				dbSkip()                        // do Parametro Informado !!!
				loop
			endif
			
			AADD(xPEDIDO ,SD1->D1_PEDIDO)           // Ordem de Compra
			AADD(xITEM_PED ,SD1->D1_ITEMPC)         // Item da O.C.
			AADD(xNUM_NFDV ,IIF(Empty(SD1->D1_NFORI),"",SD1->D1_NFORI))
			AADD(xPREF_DV  ,SD1->D1_SERIORI)        // Serie Original
			AADD(xICMS     ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			AADD(xCOD_PRO  ,SD1->D1_COD)            // Produto
			AADD(xQTD_PRO  ,SD1->D1_QUANT)          // Guarda as quant. da NF
			AADD(xDESCRICAO,SD1->D1_DESCRI)         // Descricao no SD1
			AADD(xPRE_UNI  ,SD1->D1_VUNIT)          // Valor Unitario
			AADD(xPRE_TAB  ,SD1->D1_VUNIT)
			AADD(xIPI      ,SD1->D1_IPI)            // % IPI
			AADD(xVAL_IPI  ,SD1->D1_VALIPI)         // Valor do IPI
			AADD(xVAL_ACR  , 0)
			AADD(xPESOPROD ,SD1->D1_PESO)           // Peso do Produto
			AADD(xDESC     ,SD1->D1_DESC)           // % Desconto
			AADD(xVAL_MERC ,SD1->D1_TOTAL)          // Valor Total
			AADD(xTES      ,SD1->D1_TES)            // Tipo de Entrada/Saida
			AADD(xCF       ,SD1->D1_CF)             // Codigo Fiscal
			AADD(xICM_PROD ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			
			DbSelectArea("SD1")
			dbskip()
			
		enddo
		
		dbSelectArea("SB1")                     // * Desc. Generica do Produto
		dbSetOrder(1)
		xUNID_PRO  :={}                         // Unidade do Produto
		xQTD_EMB   :={}
		xDESC_PRO  :={}                         // Descricao do Produto
		xMEN_POS   :={}                         // Mensagem da Posicao IPI
		//xDESCRICAO :={}                         // Descricao do Produto
		xCOD_TRIB  :={}                         // Codigo de Tributacao
		xMEN_TRIB  :={}                         // Mensagens de Tributacao
		xCOD_FIS   :={}                         // Cogigo Fiscal
		xCLAS_FIS  :={}                         // Classificacao Fiscal
		xISS       :={}                         // Aliquota de ISS
		xTIPO_PRO  :={}                         // Tipo do Produto
		xLUCRO     :={}                         // Margem de Lucro p/ ICMS Solidario
		xCLFISCAL  :={}
		xSUFRAMA   :=""
		xCALCSUF   :=""
		
		I:=1
		For I:=1 to Len(xCOD_PRO)
			
			dbSeek(xFilial()+xCOD_PRO[I])
			dbSelectArea("SB1")
			
			AADD(xDESC_PRO ,SB1->B1_DESC)
			AADD(xUNID_PRO ,SB1->B1_UM)
			AADD(xCOD_TRIB ,SB1->B1_ORIGEM)
			AADD(xQTD_EMB,SB1->B1_QE)
			If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
			Endif
			//AADD(xDESCRICAO ,SB1->B1_DESC)
			AADD(xMEN_POS  ,SB1->B1_POSIPI)
			If SB1->B1_ALIQISS > 0
				AADD(xISS,SB1->B1_ALIQISS)
			Endif
			AADD(xTIPO_PRO ,SB1->B1_TIPO)
			AADD(xLUCRO    ,SB1->B1_PICMRET)
			
			npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			
			if npElem == 0
				AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
			endif
			
			npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			
			DO CASE
				CASE npElem == 1
					_CLASFIS := "A"
				CASE npElem == 2
					_CLASFIS := "B"
				CASE npElem == 3
					_CLASFIS := "C"
				CASE npElem == 4
					_CLASFIS := "D"
				CASE npElem == 5
					_CLASFIS := "E"
				CASE npElem == 6
					_CLASFIS := "F"
			EndCase
			
			nPteste := Ascan(xCLFISCAL,_CLASFIS)
			If nPteste == 0
				AADD(xCLFISCAL,_CLASFIS)
			Endif
			AADD(xCOD_FIS ,_CLASFIS)
			
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa da Condicao de Pagto               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("SE4")                    // Condicao de Pagamento
		dbSetOrder(1)
		dbSeek(xFilial("SE4")+xCOND_PAG)
		xCONDDIA  := SE4->E4_COND
		xDESC_PAG := SE4->E4_DESCRI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento se for uma devolucao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If xTIPO == "D"
			
			dbSelectArea("SA1")                // * Cadastro de Clientes
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+xFORNECE+xLOJA)
			xCOD_CLI :=SA1->A1_COD             // Codigo do Cliente
			xCLIENTE :=SA1->A1_COD
			xLOJA    :=SA1->A1_LOJA
			xNOME_CLI:=SA1->A1_NOME            // Nome
			xNOME_FAN:=SA1->A1_NREDUZ          // Nome Fantasia
			xEND_CLI :=SA1->A1_END             // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO          // Bairro
			xCEP_CLI :=SA1->A1_CEP             // CEP
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xREC_CLI :=SA1->A1_ENDENT          // Endereco de Entrega
			xMUN_CLI :=SA1->A1_MUN             // Municipio
			xEST_CLI :=SA1->A1_EST             // Estado
			xCGC_CLI :=SA1->A1_CGC             // CGC
			xGRP_CLI :=SA1->A1_GRPVEN          // Grupo de clientes
			xINSC_CLI:=SA1->A1_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP          // Transportadora
			xTEL_CLI :=SA1->A1_TEL             // Telefone
			xFAX_CLI :=SA1->A1_FAX             // Fax
			xUSA_BAR :=SA1->A1_USABAR          // Usa codigo de barras SN
			
		Else
			
			dbSelectArea("SA2")                // * Cadastro de Fornecedores
			dbSetOrder(1)
			dbSeek(xFilial("SA2")+xFORNECE+xLOJA)
			xCLIENTE :=xFORNECE
			xCOD_CLI :=SA2->A2_COD                // Codigo do Cliente
			xNOME_CLI:=SA2->A2_NOME               // Nome
			xNOME_FAN:=SA2->A2_NREDUZ             // Nome Fantasia
			xEND_CLI :=SA2->A2_END                // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO             // Bairro
			xCEP_CLI :=SA2->A2_CEP                // CEP
			xCOB_CLI :=""                         // Endereco de Cobranca
			xREC_CLI :=""                         // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN                // Municipio
			xEST_CLI :=SA2->A2_EST                // Estado
			xCGC_CLI :=SA2->A2_CGC                // CGC
			xGRP_CLI := ""                        // Grupo de clientes
			xINSC_CLI:=SA2->A2_INSCR              // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP             // Transportadora
			xTEL_CLI :=SA2->A2_TEL                // Telefone
			xFAX     :=SA2->A2_FAX                // Fax
			xUSA_BAR :=""
			
		EndIf
		
		dbSelectArea("SE1")                   // * Contas a Receber
		dbSetOrder(1)
		xPARC_DUP  :={}                       // Parcela
		xVENC_DUP  :={}                       // Vencimento
		xVALOR_DUP :={}                       // Valor
		xDUPLICATAS:=IIF(dbSeek(xFilial("SE1")+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		do while !eof() .and. SE1->E1_NUM==xNUM_DUPLIC .and. xDUPLICATAS==.T.
			AADD(xPARC_DUP ,SE1->E1_PARCELA)
			AADD(xVENC_DUP ,SE1->E1_VENCTO)
			AADD(xVALOR_DUP,SE1->E1_VALOR)
			dbSkip()
		enddo
		
		dbSelectArea("SF4")                  // * Tipos de Entrada e Saida
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+xTES[1])
		xNATUREZA:=SF4->F4_TEXTO             // Natureza da Operacao
		xMENTES  :=SF4->F4_MENSAGE
		
		xNOM_TRANSP  :=" "                   // Nome Transportadora
		xEND_TRANSP  :=" "                   // Endereco
		xMUN_TRANSP  :=" "                   // Municipio
		xEST_TRANSP  :=" "                   // Estado
		xVIA_TRANSP  :=" "                   // Via de Transporte
		xCGC_TRANSP  :=" "                   // CGC
		xINS_TRANSP  :=" "                   // Inscricao Estadual
		xTEL_TRANSP  :=" "                   // Fone
		xTPFRETE     :=" "                   // Tipo de Frete
		xVOLUME      := 0                    // Volume
		xESPECIE     :=" "                   // Especie
		xPESO_LIQ    := 0                    // Peso Liquido
		xPESO_BRUTO  := 0                    // Peso Bruto
		xCOD_MENS    :=" "                   // Codigo da Mensagem
		xMENSAGEM    :=" "                   // Mensagem da Nota
		xPESO_LIQUID :=" "
		
		Imprime()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Termino da Impressao da Nota Fiscal                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		nLin:=0
		dbSelectArea("SF1")
		dbSkip()                     // e passa para a proxima Nota Fiscal
		
	EndDo
	
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento do Programa da Nota Fiscal                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SF2")
Retindex("SF2")
dbSelectArea("SF1")
Retindex("SF1")
dbSelectArea("SD2")
Retindex("SD2")
dbSelectArea("SD1")
Retindex("SD1")
Set Device To Screen

SetPgEject(.F.)

If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                   FUNCOES ESPECIFICAS                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPDET   ³ Autor ³   Marcos Simidu       ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Linhas de Detalhe da Nota Fiscal              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function IMPDET

nTamDet :=GetMv("MV_NUMITEN")            // Tamanho da Area de Detalhe

I:=1
J:=1
_nL := 0

xB_ICMS_SOL:=0          // Base  do ICMS Solidario
xV_ICMS_SOL:=0          // Valor do ICMS Solidario
xQTDUN     :=0
xTOTINDE   :=0
xTOTACRE   :=0
xTOTDESC   :=0

xVARCF:=xCF[1]
xFLAG:=1
If .Not. Empty(xCF2)
	xFLAG:=0
EndIf

_toticmp:=0
_toticmt:=0

For I :=1 to Len(xCOD_PRO)
	
	If I <= Len(xCOD_PRO)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Controle do proximo formulario - 27 itens por folha          ³
		//³ Preparado para ate 12 folhas na mesma nota fiscal            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		if _nL==025 .or. _nL==050 .or. _nL==075 .or. _nL= 100 .or. _nL==125 .or. _nL==150 .or. ;
			_nL==175 .or. _nL==200 .or. _nL==225 .or. _nL==250 .or. _nL==275 .or. _nL==300
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime mensagem proximo formulario ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Prxfolha()
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime o cabecalho da nota fiscal  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin:=0
			Cabecalho()
			
			
			nLin := 19
			_nL :=0
			
		endif
		
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial("SF4")+xTES[I])
		xISS_OK:=SF4->F4_ISS
		If xISS_OK <> "S"
			If xVARCF<>xCF[I] .Or. xFLAG==0
				Do Case
					Case xFLAG==0
						@ nLin, 008 PSAY xCF[I]+" - "+Left(xNATUREZA,15)
						_nL := _nL + 1
					Case xFLAG==1 .And. .Not. Empty(xCF2)
						@ nLin, 008 PSAY xCF2+" - "+Left(xNATUR2,15)
						_nL := _nL + 1
						
					Case xFLAG==2 .And. .Not. Empty(xCF3)
						@ nLin, 008 PSAY xCF3+" - "+Left(xNATUR3,15)
						_nL := _nL + 1
						
				EndCase
				xVARCF:=xCF[I]
				xFLAG :=XFLAG+1
				nLin  :=nLin+1
			EndIf
			
			do case
				case trim(xCOD_PRO[I])=="999999" .and. alltrim(xDESCRICAO[I])=="CONSERVADORA"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento na emissao da nf para CONSERVADORAS³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					@ nlin, 018 PSAY xDESCRICAO[I]
					@ nLin, 083 PSAY xUNID_PRO[I]
					@ nLin, 088 PSAY xQTD_PRO[I]       Picture "9999"
					@ nLin, 094 PSAY xPRE_UNI[I]       Picture "@E 99,999.99"
					@ nLin, 113 PSAY xVAL_MERC[I]      Picture "@E 999,999.99"
					dbselectarea("ST9")
					dbsetorder(10)
					if dbseek(xFilial("ST9")+xCLIENTE+xLOJA+xNUM_NF)
						do while ultrec <= recno() .and. ultrec <> 0
							dbskip()
						enddo
						dbselectarea("ST7")
						dbsetorder(1)
						dbseek(xFilial("ST7")+ST9->T9_FABRICA)
						nLin := nLin + 1
						@ nlin, 018  PSAY "MODELO   : "+ST9->T9_NOME
						nLin := nLin + 1
						@ nlin, 018  PSAY "MARCA    : "+ST7->T7_NOME
						nLin := nLin + 1
						@ nlin, 018  PSAY "TIPO     : "+str(ST9->T9_TAMPAS,2)+" TAMPAS"
						nLin := nLin + 1
						@ nlin, 018  PSAY "COR      : "+ST9->T9_COR
						nLin := nLin + 1
						@ nlin, 018  PSAY "NR.SERIE : "+ST9->T9_SERIE
						nLin := nLin + 1
						@ nlin, 018  PSAY "NR.ATIVO : "+ST9->T9_CODIMOB
						nLin := nLin + 2
						@ nlin, 018  PSAY "OBS: EMPRESTIMO CONFORME CONTRATO DE COMODATO"
					endif
					
				case trim(xCOD_PRO[I])=="999999" .and. alltrim(xDESCRICAO[I])=="QUIOSQUE"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento na emissao da nf para QUIOSQUE ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					@ nlin, 018 PSAY xDESCRICAO[I]
					@ nLin, 083 PSAY xUNID_PRO[I]
					@ nLin, 088 PSAY xQTD_PRO[I]       Picture "9999"
					@ nLin, 094 PSAY xPRE_UNI[I]       Picture "@E 99,999.99"
					@ nLin, 113 PSAY xVAL_MERC[I]      Picture "@E 999,999.99"
					dbselectarea("ST9")
					dbsetorder(10)
					if dbseek(xFilial("ST9")+xCLIENTE+xLOJA+xNUM_NF)
						do while ultrec <= recno() .and. ultrec <> 0
							dbskip()
						enddo
						dbselectarea("ST7")
						dbsetorder(1)
						dbseek(xFilial("ST7")+ST9->T9_FABRICA)
						nLin := nLin + 1
						@ nlin, 018  PSAY "MARCA    : "+ST7->T7_NOME
						nLin := nLin + 1
						@ nlin, 018  PSAY "TIPO     : "+str(ST9->T9_TAMPAS,3)+" JANELAS"
						nLin := nLin + 1
						@ nlin, 018  PSAY "COR      : "+ST9->T9_COR
						nLin := nLin + 1
						@ nlin, 018  PSAY "NR.ATIVO : "+ST9->T9_CODIMOB
						nLin := nLin + 2
						@ nlin, 018  PSAY "OBS: EMPRESTIMO CONFORME CONTRATO DE COMODATO"
						ultrec := recno()
					endif
					
				otherwise
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento na emissao da nf NORMAL        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					@ nLin, 000  PSAY subs(xCOD_PRO[I],1,6)
					@ nLin, 007  PSAY xQTD_PRO[I]              Picture "9999"
					@ nLin, 013  PSAY xUNID_PRO[I]
					@ nLin, 018  PSAY left(xDESCRICAO[I],35)
					if mv_par04==2 .and. xUSA_BAR == "S"
						@ nLin, 057  PSAY xCODBAR[I]
					endif
					@ nLin, 071  PSAY xCF[I]
					@ nLin, 077  PSAY xCOD_TRIB[I]+SF4->F4_SITTRIB
					@ nLin, 082  PSAY xUNID_PRO[I]
					@ nLin, 087  PSAY xQTD_PRO[I]              Picture "9999"
					@ nLin, 094  PSAY xPRE_TAB[I]              Picture "@E 99,999.99"
					
					if mv_par04 == 2
						if xDESCIND[I] > 0
							// Valor do desconto normal e/ou indenizacão
							@ nLin, 104  PSAY xVAL_DESC[I]           Picture "@E@Z 9999.99"
						else
							// Desconto normal
							@ nLin, 106  PSAY xDESC[I]+xdesc_nf[1]  Picture "@E@Z 99.99%"
						endif
						@ nLin, 113  PSAY xVAL_MERC[I]             Picture "@E 999,999.99"
						
						if xICM_PROD[I] > 0
							@ nLin, 125  PSAY xICM_PROD[I]          Picture "99"
						endif
						
						xTOTDESC:=xTOTDESC+xVAL_DESC[I]
						xTOTACRE:=xTOTACRE+xVAL_ACRE[I]
						xTOTINDE:=xTOTINDE+xDESCIND[I]
						
					else
						
						@ nLin, 113  PSAY xVAL_MERC[I]             Picture "@E 999,999.99"
						
					endif
					
			endcase
			
			J:=J+1
			nLin :=nLin+1
			_nL := _nL + 1
			
			xQTDUN := xQTDUN + xQTD_PRO[I]
			
		endif
		
	endif
	
Next


Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CLASFIS  ³ Autor ³   Marcos Simidu       ³ Data ³ 16/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Array com as Classificacoes Fiscais           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function CLASFIS

@ nLin,006 PSAY "Classificacao Fiscal"
nLin := nLin + 1
For nCont := 1 to Len(xCLFISCAL) .And. nCont <= 12
	nCol := If(Mod(nCont,2) != 0, 06, 33)
	@ nLin, nCol PSAY xCLFISCAL[nCont] + "-"
	@ nLin, nCol + 05 PSAY Transform(xCLAS_FIS[nCont],"@r 99.99.99.99.99")
	nLin := nLin + If(Mod(nCont,2) != 0, 0, 1)
Next

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPMENP  ³ Autor ³   Marcos Simidu       ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao Mensagem Padrao da Nota Fiscal                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function IMPMENP
If !Empty(xCOD_MENS)
	@ nLin, 000 PSAY FORMULA(xCOD_MENS)
	nLin := nLin + 1
Endif
If !Empty(xMENTES)
	@ nLin, 000 PSAY FORMULA(xMENTES)
	nLin := nLin + 1
EndIf
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MENSOBS  ³ Autor ³   Marcos Simidu       ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao Mensagem no Campo Observacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function MENSOBS

nTamObs:=65
nCol:=01
If ( !empty(UPPER(SUBSTR(xMENSAGEM,1,nTamObs))) )
	@ nLin, nCol PSAY UPPER(SUBSTR(xMENSAGEM,1,nTamObs))
	nlin := nlin + 1
EndIf
If ( !empty(UPPER(SUBSTR(xMENSAGEM,(nTamObs+1),nTamObs))) )
	@ nLin, nCol PSAY UPPER(SUBSTR(xMENSAGEM,(nTamObs+1),nTamObs))
	nlin := nlin + 1
EndIf
If ( !empty(UPPER(SUBSTR(xMENSAGEM,((nTamObs*2)+1),nTamObs))) )
	@ nLin, nCol PSAY UPPER(SUBSTR(xMENSAGEM,((nTamObs*2)+1),nTamObs))
	nLin := nLin + 1
EndIf
Return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRIME  ³ Autor ³   Marcos Simidu       ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a Nota Fiscal de Entrada e de Saida                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico RDMAKE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function Imprime

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Digita Data e Hora da Saida Nota Fiscal               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if mv_par04 == 2 .and. _wvez == 1
	xDTSAIDA := dDataBase
	xHRSAIDA := Substr(Time(),1,2)+Substr(Time(),4,2)
	@ 200, 100 TO 300, 400 DIALOG oDlg1 TITLE "Data e Hora Saida"
	@ 005, 005 Say "Data da Saida  : "
	@ 020, 005 Say "Hora da Saida  : "
	@ 005, 050 GET xDTSAIDA PICTURE "@!" SIZE 40,20
	@ 020, 050 GET xHRSAIDA PICTURE "@R 99:99"
	@ 017, 110 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
Endif
_wvez:=2


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se tem mais de 1 Nat. Operacao      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Wx:=2
xCF2:=""
xCF3:=""
xNATUR2:=""
xNATUR3:=""
Do While .T.
	If Wx> Len(xCOD_PRO)
		Exit
	Endif
	If xCF[1]<>xCF[Wx]
		If xCF2==""
			xCF2:=xCF[Wx]
			dbSelectArea("SF4")                   // * Tipos de Entrada e Saida
			DbSetOrder(1)
			dbSeek(xFilial("SF4")+xTES[Wx])
			xNATUR2:=SF4->F4_TEXTO                // Natureza da Operacao
		Else
			xCF3:=xCF[Wx]
			dbSelectArea("SF4")                   // * Tipos de Entrada e Saida
			DbSetOrder(1)
			dbSeek(xFilial("SF4")+xTES[Wx])
			xNATUR3:=SF4->F4_TEXTO                // Natureza da Operacao
		EndIf
	Endif
	Wx:=Wx+1
Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Cabecalho da N.F.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cabecalho()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados dos Produtos Vendidos (Detalhe)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin := 18
ImpDet()             // Detalhe da NF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mensagem no corpo da nota fiscal     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !empty(GETMV("ML_MSGNF1"))
	@ 043, 020 PSAY GETMV("ML_MSGNF1")
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo dos Impostos                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 046, 010 PSAY xBASE_ICMS            Picture "@E@Z 999,999.99"     // Base do ICMS
@ 046, 028 PSAY xVALOR_ICMS           Picture "@E@Z 999,999.99"     // Valor do ICMS
@ 046, 112 PSAY xVALOR_MERC           Picture "@E@Z 999,999.99"     // Valor Tot. Prod.

@ 048, 013 PSAY xFRETE                Picture "@E@Z 999,999.99"     // Valor do Frete
@ 048, 041 PSAY xSEGURO               Picture "@E@Z 999,999.99"     // Valor Seguro
@ 048, 065 PSAY xDESPESA              Picture "@E@Z 999,999.99"     // Valor Despesa
@ 048, 097 PSAY xVALOR_IPI            Picture "@E@Z 999,999.99"     // Valor do IPI
@ 048, 112 PSAY xTOT_FAT              Picture "@E@Z 999,999.99"     // Valor Total NF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao Dados da Transportadora  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 051, 000 PSAY xNOM_TRANSP
@ 051, 075 PSAY IIf(xTPFRETE=='C',"1","2")                     // Frete por conta do Emitente(1) ou Destinatario(2)
if mv_par04 == 2
	@ 051, 081 PSAY _cPLaca                                     // Placa do Veiculo
endif
@ 051, 101 PSAY xEST_TRANSP                                    // Estado da Transportadora
@ 051, 107 PSAY xCGC_TRANSP Picture "@R 99.999.999/9999-99"

@ 053, 000 PSAY xEND_TRANSP                                    // Endereco  da Transportadora
@ 053, 061 PSAY xMUN_TRANSP                                    // Municipio da Transportadora
@ 053, 104 PSAY xEST_TRANSP                                    // Estado da Transportadora
@ 053, 110 PSAY xINS_TRANSP                                    // Inscricao Estadual

@ 055, 004 PSAY xQTDUN  Picture "@E@Z 999,999.99"              // Quant. Volumes
@ 055, 021 PSAY "DESCRITOS ACIMA" Picture "@!"                 // Especie
@ 055, 048 PSAY "KIBON"                                        // Marca
@ 055, 094 PSAY xPESO_BRUTO  Picture "@E@Z 999,999.99"         // Peso Bruto
@ 055, 115 PSAY xPESO_LIQUID Picture "@E@Z 999,999.99"         // Peso Liquido

if mv_par04==2
	// saida
	@ 058, 000 PSAY "Cond.Pgto: " + trim(xCONDDIA) + " dias " + space(03) + "Vencimento: "+iif(!empty(xVENC_DUP),dtoc(XVENC_DUP[1]),"")
else
	// entrada
	If Len(xNUM_NFDV) > 0  .and. !Empty(xNUM_NFDV[1])
		@ 058, 000 PSAY "Nota Fiscal Original No. " + xNUM_NFDV[1] + "-" + xPREF_DV[1]
	Endif
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver DESCONTO destaca na nota fiscal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if xTOTINDE > 0
	@ 59, 000 PSAY "TOTAL INDENIZACOES  => "+transform(xTOTINDE, "@E 999,999.99")
endif
if xTOTDESC > 0
	@ 60, 000 PSAY "TOTAL DOS DESCONTOS => "+transform(xTOTDESC - xTOTINDE, "@E 999,999.99")
endif

If !Empty(xMENTES)
	@ 061, 000 PSAY Substr(FORMULA(xMENTES),01,55)
	@ 062, 000 PSAY Substr(FORMULA(xMENTES),56,55)
Endif

If ( !empty(UPPER(SUBSTR(xMENSAGEM,01,55))) )
	@ 063, 000 PSAY UPPER(SUBSTR(xMENSAGEM,01,55))
	@ 064, 000 PSAY UPPER(SUBSTR(xMENSAGEM,56,50))
Endif

If ( !empty(SA1->A1_MSGNOTA) ) .and. subs(xCF[1],1,1)#"1"
	@ 065, 001 PSAY Left(xMenNotx,55)     // Mensagem do Cliente
Endif

@ 066, 000 PSAY "..."
@ 067, 000 PSAY ""
@ 068, 000 PSAY ""

SetPrc(0,0)                     // (Zera o Formulario)

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PRXFOLHA ³ Autor ³  Eleandro Casagrande  ³ Data ³ 17/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Proxima folha na impressao da nf / Cont. proximo formulario³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static function Prxfolha()

@ 048, 051 PSAY " ****  CONTINUA NO PROXIMO FORMULARIO **** "
@ 050, 051 PSAY " ****  CONTINUA NO PROXIMO FORMULARIO **** "

@ 066, 000 PSAY "..."
@ 067, 000 PSAY ""
@ 068, 000 PSAY ""

SetPrc(0,0)                     // (Zera o Formulario)

return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CABECALHO³ Autor ³  Eleandro Casagrande  ³ Data ³ 17/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao do cabecalho da nota fiscal                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Nfiscal                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static function Cabecalho()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se tem mais de 1 Nat. Operacao      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Wx:=2
xCF2:=""
xCF3:=""
xNATUR2:=""
xNATUR3:=""
Do While .T.
	If Wx> Len(xCOD_PRO)
		Exit
	Endif
	If xCF[1]<>xCF[Wx]
		If xCF2==""
			xCF2:=xCF[Wx]
			dbSelectArea("SF4")                   // * Tipos de Entrada e Saida
			DbSetOrder(1)
			dbSeek(xFilial("SF4")+xTES[Wx])
			xNATUR2:=SF4->F4_TEXTO                // Natureza da Operacao
		Else
			xCF3:=xCF[Wx]
			dbSelectArea("SF4")                   // * Tipos de Entrada e Saida
			DbSetOrder(1)
			dbSeek(xFilial("SF4")+xTES[Wx])
			xNATUR3:=SF4->F4_TEXTO                // Natureza da Operacao
		EndIf
	Endif
	Wx:=Wx+1
Enddo



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Cabecalho da N.F.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 001, 000 PSAY Chr(27)+"0"                    // 1/8 Matricial ( 1/6 = chr(27)+"2"
@ 001, 000 PSAY Chr(15)                        // Compressao de Impressao

If mv_par04 == 2
	@ 003, 076 PSAY "X"
Else
	@ 003, 090 PSAY "X"
Endif

@ 003, 116 PSAY xNUM_NF                        // Numero da Nota Fiscal
@ 003, 137 PSAY xNUM_NF                        // Numero da Nota Fiscal

If xCF2==""
	@ 007, 000 PSAY xNATUREZA                                // Texto  da Nat. Operacao
	@ 007, 044 PSAY xCF[1] Picture"@R 9.999"                 // Codigo da Nat. Operacao
Else
	@ 007, 000 PSAY "CONFORME ABAIXO"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao dos Dados do Cliente      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 008, 025 PSAY xNOME_FAN                                   // Nome Fantasia

@ 010, 000 PSAY xNOME_CLI                                   // Nome do Cliente
@ 010, 058 PSAY "CODIGO: " + xCOD_CLI                       // Cod. do Cliente
If !EMPTY(xCGC_CLI)                                         // Se o C.G.C. do Cli/Forn nao for Vazio
	@ 010, 080 PSAY xCGC_CLI Picture "@R 99.999.999/9999-99"
Endif
@ 010, 115 PSAY xEMISSAO                                    // Data da Emissao

@ 012, 000 PSAY xEND_CLI                                    // Endereco
@ 012, 071 PSAY xBAIRRO                                     // Bairro
@ 012, 097 PSAY xCEP_CLI Picture "@R 99999-999"             // CEP
@ 012, 115 PSAY xDTSAIDA                                    // Data da Saida

@ 014, 000 PSAY xMUN_CLI                                    // Municipio
@ 014, 045 PSAY xTEL_CLI                                    // Telefone
@ 014, 070 PSAY xEST_CLI                                    // U.F.
@ 014, 080 PSAY xINSC_CLI                                   // Insc. Estadual
@ 014, 117 PSAY Left(xHRSAIDA,2)+":"+Right(xHRSAIDA,2)      // Hora da Saida

Return

