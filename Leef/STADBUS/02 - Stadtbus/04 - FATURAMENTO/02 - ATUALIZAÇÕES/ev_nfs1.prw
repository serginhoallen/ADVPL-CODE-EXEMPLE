#include "rwmake.ch"

* ----------------------------------------------------------------- *
* Programa..: EV_NFS1.PRW                                           *
* Autora....: Maira                                                 *
* Data......: Setembro, 2008                                        *
* Nota......: Emissao Nota Fiscal de Servico Modelo 1 - Serie 1     *
* Uso.......: Stadtbus           PROTHEUS 10                        *
* ----------------------------------------------------------------- *

User Function EV_NFS1()

nomeprog  := "EV_NFS1"
nLastKey  := 0
nLin      := 0
i         := 0

//CONFIGURACOES PARA A EMISSAO PELO FATURAMENTO
private tamanho  := "G"
private limite   := 132
private titulo   := PADC("Nota Fiscal "+Alltrim(SM0->M0_NOMECOM),74)
private cDesc1   := PADC("Este programa ira emitir a Nota Fiscal de Entrada/Saida.",74)
private cDesc2   := PADC("Modelo 1 ou 1A.                                         ",74)
private cDesc3   := ""
private aReturn  := { "Zebrado" , 1,"Administracao", 1, 1, 1,"",1 }
private nomeprog := "EV_NFS1"
private nLastKey := 0
private nlin     := 0
private wnrel    := "EV_NFS1"
private cString  := ""
private nTamNf   := 72     // Apenas Informativo

// Ajusta parametros conforme local de chamada
Private cPerg   := Padr("EV_NF1",Len(SX1->X1_GRUPO))

cString:="SF2"

//VerIfica as perguntas selecionadas, busca o padrao da Nfiscal
_ValidPerg()
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.)

cString:="SF2"

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Set Device to Print

RptStatus({|| RptDetail()})

If aReturn[5] == 1
	Set Printer TO
	DbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamada da fun豫o RptDetail                              �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function RptDetail()

// NOTA FISCAL DE SAIDA
If mv_par04 == 2
	// CABECALHO DA NOTA FISCAL DE SAIDA
	DbSelectArea("SF2")
	DbSetOrder(1)  // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
	DbSeek(xFilial() + mv_par01 + mv_par03, .t.)
	
	// Itens de Venda da Nota Fiscal
	DbSelectArea("SD2")
	DbSetOrder(3)  // D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	DbSeek (xFilial () + mv_par01 + mv_par03)
	DbSelectArea("SF2")
	_cCODCLI  :=SF2->F2_CLIENTE
	_cClient  :=SF2->F2_CLIENTE
	
	_cCLIENTE :=SPACE(40) //SF2->F2_NOMCLI
	_cENDERECO:=SPACE(40) //SF2->F2_ENDCLI
	_cBAIRRO  :=SPACE(30) //SF2->F2_BAIRRO
	_cCIDADE  :=SPACE(30) //SF2->F2_CIDADE
	_cESTADO  :=SPACE(02) //SF2->F2_ESTADO
	_cCEP     :=SPACE(08) //SF2->F2_CEP
	_cFONE    :=SPACE(12) //SF2->F2_FONE
	_cFAX     :=SPACE(12) //SF2->F2_FAX
	_cCGC     :=SPACE(16) //SF2->F2_CGC
	_cINSCR   :=SPACE(10) //SF2->F2_INSCR
	_cCPF     :=SPACE(16) //SF2->F2_CPF
	
	//DADOS DO CLIENTE QUANDO FOR CLIENTE PADRAO
	If _cCODCLI=="000001"
		@ 240, 100 TO 540, 690 DIALOG oDlg2 TITLE "Dados do Cliente"
		@ 005, 005 Say "Nome Cliente   "
		@ 018, 005 Say "Endereco       "
		@ 031, 005 Say "Bairro         "
		@ 044, 005 Say "Cidade         "
		@ 057, 005 Say "Estado         "
		@ 070, 005 Say "C.E.P.         "
		@ 083, 005 Say "Fone           "
		@ 096, 005 Say "Fax            "
		@ 109, 005 Say "C.G.C.         "
		@ 122, 005 Say "Inscr Estadual "
		@ 135, 005 Say "C.P.F.         "
		@ 005, 050 GET _cCLIENTE  PICTURE "@!"
		@ 018, 050 GET _cENDERECO PICTURE "@!"
		@ 031, 050 GET _cBAIRRO   PICTURE "@!"
		@ 044, 050 GET _cCIDADE   PICTURE "@!"
		@ 057, 050 GET _cESTADO   PICTURE "@!"
		@ 070, 050 GET _cCEP      PICTURE "@R 99999-999"
		@ 083, 050 GET _cFONE     PICTURE "@R (999)9999-9999"
		@ 096, 050 GET _cFAX      PICTURE "@R (999)9999-9999"
		@ 109, 050 GET _cCGC      PICTURE "@R 99.999.999/9999-99"
		@ 122, 050 GET _cINSCR    PICTURE "@!"
		@ 135, 050 GET _cCPF      PICTURE "@R 999.999.999-99"
		@ 120, 250 BMPBUTTON TYPE 1 ACTION Close(oDlg2)
		ACTIVATE DIALOG oDlg2 CENTERED
	Endif
	
	// DADOS PARA TRANSPORTE
	_xDAT_PED    := CTOD("")
	_xCOD_TRANSP := SPACE(06)
	_xQTDE       := 01
	_xESPECIE    := "VOLUME"+SPACE(9)
	_xMARCA      := SPACE(30)
	_xPESO_BRUTO := 0
	_xPESO_LIQUID:= 0
	_xTPFRETE    := "D"
	_xTXT_PADRAO := SPACE(30)
	_xVEIC_MRC   := SPACE(30)
	_xUF         := SPACE(2)
	_xMARCA      := SPACE(30)
	_xModelo     := SPACE(20)
	_xAno        := SPACE(04)
	_xPlaca      := SPACE(07)
	
	@ 200, 100 TO 520, 530 DIALOG oDlg4 TITLE "Dados p/ Transporte"
	@ 005, 005 Say "Data do Pedido   :"
	@ 020, 005 Say "Cod. Transp.       :"
	@ 035, 005 Say "Quantidade         :"
	@ 050, 005 Say "Especie              :"
	@ 065, 005 Say "Marca                :"
	@ 080, 005 Say "Peso Bruto         :"
	@ 095, 005 Say "Peso Liquido      :"
	@ 110, 005 Say "Tipo Frete E / D :"
	@ 125, 005 Say "Texto Padrao     :"
	@ 005, 065 GET _xDAT_PED     PICTURE "99/99/99"
	@ 020, 065 GET _xCOD_TRANSP  PICTURE "@!" VALID .T. F3 "SA4"
	@ 035, 065 GET _xQTDE        PICTURE "@E 999.99"
	@ 050, 065 GET _xESPECIE     PICTURE "@!"
	@ 065, 065 GET _xMARCA       PICTURE "@!"
	@ 080, 065 GET _xPESO_BRUTO  PICTURE "@E 99,999.999"
	@ 095, 065 GET _xPESO_LIQUID PICTURE "@E 99,999.999"
	@ 110, 065 GET _xTPFRETE     PICTURE "@!"
	@ 125, 065 GET _xTXT_PADRAO  PICTURE "@!" VALID .T. F3 "SM4"
	@ 100, 170 BMPBUTTON TYPE 1 ACTION Close(oDlg4)
	ACTIVATE DIALOG oDlg4 CENTERED
	
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+mv_par01+mv_par03)
	While !Eof() .And. SF2->F2_DOC <= mv_par02 .and. SF2->F2_SERIE==mv_par03
		nLinIni:=nLin                       // Linha Inicial da Impressao
		If SF2->F2_SERIE # mv_par03         // Se a Serie do Arquivo for Diferente
			DbSelectArea("SF2")
			DbSkip()                         // do Parametro Informado !!!
			Loop
		Endif
		xNUM_NF    :=SF2->F2_DOC             // Numero
		xSERIE     :=SF2->F2_SERIE           // Serie
		xEMISSAO   :=SF2->F2_EMISSAO         // Data de Emissao
		xTOT_FAT   :=SF2->F2_VALFAT          // Valor Total da Fatura
		If xTOT_FAT== 0
			xTOT_FAT:= SF2->F2_VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE+SF2->F2_DESPESA
		Endif
		xLOJA      :=SF2->F2_LOJA            // Loja do Cliente
		xFRETE     :=SF2->F2_FRETE           // Frete
		xSEGURO    :=SF2->F2_SEGURO          // Seguro
		xDESPESA   :=SF2->F2_DESPESA         // Despesas Acessorias
		xBASE_ICMS :=SF2->F2_BASEICM         // Base   do ICMS
		xBASE_IPI  :=SF2->F2_BASEIPI         // Base   do IPI
		xVALOR_ICMS:=SF2->F2_VALICM          // Valor  do ICMS
		xICMS_RET  :=SF2->F2_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI :=SF2->F2_VALIPI          // Valor  do IPI
		xVALOR_MERC:=SF2->F2_VALMERC         // Valor  da Mercadoria
		xNUM_DUPLIC:=SF2->F2_DUPL            // Numero da Duplicata
		xPBRUTO    :=SF2->F2_PBRUTO          // Peso Bruto
		xPLIQUI    :=SF2->F2_PLIQUI          // Peso Liquido
		xTIPO      :=SF2->F2_TIPO            // Tipo do Cliente
		xBASE_ISS  :=SF2->F2_BASEISS         // Base do ISS
		xVALISS    :=SF2->F2_VALISS          // VALOR DO ISS
		xCLIENTE   :=SF2->F2_CLIENTE         // Codigo do Cliente
		xTIPO_CLI  :=SF2->F2_TIPOCLI         // Tipo de Cliente
		xCONDPAG   :=SF2->F2_COND            // Condicao de Pagamento
		xVENDEDOR  :=SF2->F2_VEND1           // Vendedor
		xNFCUPOM   :=SF2->F2_NFCUPOM         // NF Cupom
		//		xDESCONT   :=SF2->F2_DESCONT         // Valor Total do Desconto
		xDESCONT   := SF2->(F2_VALCSLL+F2_VALCOFI+F2_VALPIS+F2_VALIRRF)       // Valor Total do Desconto
		xPESSOA    := "J"
		_xTOTPERC  := 0
		
		xPED_VEND:={}                         // Numero do Pedido de Venda
		xITEM_PED:={}                         // Numero do Item do Pedido de Venda
		xNUM_NFDV:={}                         // nUMERO QUANDO HOUVER DEVOLUCAO
		xPREF_DV :={}                         // Serie  quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xUM      :={}                         // Unidade de Medida
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xPRE_UNI :={}                         // Preco Unitario de Venda
		xPRE_TAB :={}                         // Preco Unitario de Tabela
		xIPI     :={}                         // Porcentagem do IPI
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCF      :={}                         // Classificacao quanto natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		
		DbSelectArea("SD2")                  // * Itens de Venda da N.F.
		DbSetOrder(3)
		DbSeek(xFilial("SD2")+xNUM_NF+xSERIE)
		cPedAtu  :=SD2->D2_PEDIDO
		cItemAtu :=SD2->D2_ITEMPV
		While !Eof() .and. SD2->D2_DOC==xNUM_NF .and. SD2->D2_SERIE==xSERIE
			IF aScan(xPED_VEND ,SD2->D2_PEDIDO) == 0
				AADD(xPED_VEND ,SD2->D2_PEDIDO)         
			endif
			AADD(xITEM_PED ,SD2->D2_ITEMPV)
			AADD(xNUM_NFDV ,IIF(Empty(SD2->D2_NFORI),"",SD2->D2_NFORI))
			AADD(xPREF_DV  ,SD2->D2_SERIORI)
			AADD(xICMS     ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			AADD(xCOD_PRO  ,SD2->D2_COD)
			AADD(xUM       ,SD2->D2_UM)
			AADD(xQTD_PRO  ,SD2->D2_QUANT)     // Guarda as quant. da NF
			AADD(xPRE_UNI  ,SD2->D2_PRCVEN)
			AADD(xPRE_TAB  ,SD2->D2_PRUNIT)
			AADD(xIPI      ,IIF(Empty(SD2->D2_IPI),0,SD2->D2_IPI))
			AADD(xVAL_IPI  ,SD2->D2_VALIPI)
			AADD(xDESC     ,alltrim(SD2->D2_DESC))
			AADD(xVAL_MERC ,SD2->D2_TOTAL)
			AADD(xTES      ,SD2->D2_TES)
			AADD(xCF       ,SD2->D2_CF)
			AADD(xICM_PROD ,IIf(Empty(SD2->D2_PICM),0,SD2->D2_PICM))
			DbSelectArea("SD2")
			Dbskip()
		EndDo
		
		_MenNota := ""
		_Empenho := ""
		xNAT_CLI := {}                          // Natureza Financeira
		For I:=1 to Len(xPED_VEND)
			DbSelectArea("SC5")                     // * Desc. Generica do Produto
			DbSetOrder(1)
			If DbSeek(xFilial("SC5")+xPED_VEND[I])
				_MenNota := _MenNota +" "+ALLTRIM(SC5->C5_MENNOTA)
				_Empenho := _Empenho +" "+ALLTRIM(SC5->C5_EMPENHO)
				Aadd(xNAT_CLI , SC5->C5_NATCLI)
			EndIf
		Next I
		
		
		DbSelectArea("SB1")                     // * Desc. Generica do Produto
		DbSetOrder(1)
		xPESO_PRO :={}                          // Peso Liquido
		xPESO_UNIT:={}                          // Peso Unitario do Produto
		xDESCRICAO:={}                          // Descr. Produto
		xUNID_PRO :={}                          // Unidade do Produto
		xCOD_TRIB :={}                          // Codigo de Tributacao
		xMEN_TRIB :={}                          // Mensagens de Tributacao
		xCOD_FIS  :={}                          // Cogigo Fiscal
		xCLAS_FIS :={}                          // Classificacao Fiscal
		xMEN_POS  :={}                          // Mensagem da Posicao IPI
		xISS      :={}                          // Aliquota de ISS
		xTIPO_PRO :={}                          // Tipo do Produto
		xLUCRO    :={}                          // Margem de Lucro p/ ICMS Solidario
		xCLFISCAL :={}
		xPESO_LIQ :=0
		aAux      :={}
		aAuxSer   :={}
		I:=1
		_xPESO_LIQ:=0
		For I:=1 to Len(xCOD_PRO)
			DbSeek(xFilial()+xCOD_PRO[I])
			AADD(xPESO_PRO ,SB1->B1_PESO * xQTD_PRO[I])
			_xPESO_LIQ:=_xPESO_LIQ + xQTD_PRO[I]
			AADD(xPESO_UNIT, SB1->B1_PESO)
			AADD(xUNID_PRO ,SB1->B1_UM)
			AADD(xDESCRICAO,alltrim(SB1->B1_DESC))
			AADD(xCOD_TRIB ,SB1->B1_ORIGEM)
			If Ascan(xMEN_TRIB, SB1->B1_ORIGEM)==0
				AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
			Endif
			npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			If npElem == 0
				AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
			Endif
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
			AADD(xCOD_FIS,_CLASFIS)
			AADD(xISS    ,SB1->B1_ALIQISS)
			If SB1->B1_ALIQISS == 0
				AADD(aAux , I)
			Endif
			AADD(xTIPO_PRO,SB1->B1_TIPO)
			AADD(xLUCRO   ,SB1->B1_PICMRET)
		Next
		DbSelectArea("SE4")                    // Condicao de Pagamento
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+xCONDPAG)
		xDESC_PAG:=SE4->E4_DESCRI
		DbSelectArea("SA3")                    // Codigo do Vendedor
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+xVENDEDOR)
		xNOME_VEND:=SA3->A3_NREDUZ
		DbSelectArea("SC6")                    // * Itens de Pedido de Venda
		DbSetOrder(1)
		xPED_CLI :={}                          // Numero de Pedido
		xDESC_PRO:={}
		J:=Len(xPED_VEND)
		For I:=1 to J
			DbSeek(xFilial()+xPED_VEND[I]+xITEM_PED[I])
			AADD(xPED_CLI ,SC6->C6_PEDCLI)
			AADD(xDESC_PRO,alltrim(SC6->C6_DESCRI))
			AADD(xVAL_DESC,SC6->C6_VALDESC)
		Next
		If xTIPO=='N' .OR. xTIPO=='C' .OR. xTIPO=='P' .OR. xTIPO=='I' .OR. xTIPO=='S' .OR. xTIPO=='T' .OR. xTIPO=='O'
			DbSelectArea("SA1")                // * Cadastro de Clientes
			DbSetOrder(1)
			DbSeek(xFilial()+xCLIENTE+xLOJA)
			xCOD_CLI :=SA1->A1_COD             // Codigo do Cliente
			xNOME_CLI:=SA1->A1_NOME            // Nome
			xEND_CLI :=SA1->A1_END             // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO          // Bairro
			xCEP_CLI :=SA1->A1_CEP             // CEP
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xMUN_CLI :=SA1->A1_MUN             // Municipio
			xEST_CLI :=SA1->A1_EST             // Estado
			xPESSOA  :=SA1->A1_PESSOA          // Tipo Pessoa (F-Fisica,J-Juridica)
			xCGC_CLI :=SA1->A1_CGC             // CGC
			xINSC_CLI:=SA1->A1_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP          // Transportadora
			xTEL_CLI :=SA1->A1_TEL             // Telefone
			xFAX_CLI :=SA1->A1_FAX             // Fax
			xSUFRAMA :=SA1->A1_SUFRAMA         // Codigo Suframa
			xCALCSUF :=SA1->A1_CALCSUF         // Calcula Suframa
			xRG      :=SA1->A1_RG              // Rg do Cliente
			//			xNAT_CLI :=SA1->A1_NATUREZ         // Natureza do Cliente
			If !empty(xSUFRAMA) .and. xCALCSUF =="S"
				If XTIPO == 'D' .OR. XTIPO == 'B'
					zFranca := .F.
				Else
					zFranca := .T.
				Endif
			Else
				zfranca := .F.
			Endif
			If _cClient != space(06)
				DbSeek(xFilial()+_cClient+"01")
				_cEnd := SA1->A1_END
				_cNome:= SA1->A1_NOME
				_cMun := SA1->A1_MUN
				_cEst := SA1->A1_EST
				_cCGC := SA1->A1_CGC
				_cInsc:= SA1->A1_INSCR
			Else
				If _cCODCLI != "000001"
					_cEnd := ""
					_cNome:= ""
					_cMun := ""
					_cEst := ""
					_cCGC := ""
					_cInsc:= ""
				EndIf
			EndIf
		Else
			zFranca:=.F.
			DbSelectArea("SA2")                // * Cadastro de Fornecedores
			DbSetOrder(1)
			DbSeek(xFilial()+xCLIENTE+xLOJA)
			xCOD_CLI :=SA2->A2_COD             // Codigo do Fornecedor
			xNOME_CLI:=SA2->A2_NOME            // Nome Fornecedor
			xEND_CLI :=SA2->A2_END             // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO          // Bairro
			xCEP_CLI :=SA2->A2_CEP             // CEP
			xCOB_CLI :=""                      // Endereco de Cobranca
			xREC_CLI :=""                      // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN             // Municipio
			xEST_CLI :=SA2->A2_EST             // Estado
			xCGC_CLI :=SA2->A2_CGC             // CGC
			xPESSOA  :="J"                     // Tipo Pessoa (F-Fisica,J-Juridica)
			xINSC_CLI:=SA2->A2_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP          // Transportadora
			xTEL_CLI :=SA2->A2_TEL             // Telefone
			xFAX_CLI :=SA2->A2_FAX             // Fax
			//			xNAT_CLI :=SA2->A2_NATUREZ         // Natureza do Cliente
		Endif
		If xICMS_RET>0                        // Apenas se ICMS Retido > 0
			DbSelectArea("SF3")                // * Cadastro de Livros Fiscais
			DbSetOrder(4)
			DbSeek(xFilial()+SA1->A1_COD+SA1->A1_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
			If Found()
				xBSICMRET:=F3_VALOBSE
			Else
				xBSICMRET:=0
			Endif
		Else
			xBSICMRET:=0
		Endif
		DbSelectArea("SA4")                   // * Transportadoras
		DbSetOrder(1)
		DbSeek(xFilial("SA4") + _xCOD_TRANSP)
		IF FOUND()
			_xNOME_TRANSP:=SA4->A4_NOME           // Nome Transportadora
			_xEND_TRANSP :=SA4->A4_END            // Endereco
			_xMUN_TRANSP :=SA4->A4_MUN            // Municipio
			_xEST_TRANSP :=SA4->A4_EST            // Estado
			_xVIA_TRANSP :=SA4->A4_VIA            // Via de Transporte
			_xCGC_TRANSP :=SA4->A4_CGC            // CGC
			_xINSC_TRANSP:=SA4->A4_INSEST         // Inscricao Estadual
			_xTEL_TRANSP :=SA4->A4_TEL            // Fone
		Else
			_xNOME_TRANSP:=""
			_xEND_TRANSP :=""
			_xMUN_TRANSP :=""
			_xEST_TRANSP :=""
			_xVIA_TRANSP :=""
			_xCGC_TRANSP :=""
			_xINSC_TRANSP:=""
			_xTEL_TRANSP :=""
		Endif
		DbSelectArea("SE1")                   // * Contas a Receber
		DbSetOrder(1)
		xPARC_DUP  :={}                       // Parcela
		xVENC_DUP  :={}                       // Vencimento
		xVALOR_DUP :={}                       // Valor
		xDUPLICATAS:=IIF(DbSeek(xFilial()+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		Do While !eof() .and. SE1->E1_NUM==xNUM_DUPLIC .and. xDUPLICATAS==.T.
			AADD(xPARC_DUP ,SE1->E1_PARCELA)
			AADD(xVENC_DUP ,SE1->E1_VENCTO)
			AADD(xVALOR_DUP,SE1->E1_VALOR)
			DbSelectArea("SE1")
			DbSkip()
		EndDo
		DbSelectArea("SF4")                   // * Tipos de Entrada e Saida
		DbSetOrder(1)
		DbSeek(xFilial()+xTES[1])
		xNATUREZA:=SF4->F4_TEXTO              // Natureza da Operacao
		cFORMULA :=Formula(F4_FORMULA)
		
		Imp_uni()
		
		nLin := 0
		DbSelectArea("SF2")
		DbSkip()                // Passa para a proxima Nota Fiscal
	EndDo
	
	dbSelectArea("SF2")
	Retindex("SF2")
	dbSelectArea("SD2")
	Retindex("SD2")
	
	Set Device To Screen
	
Else
	dbSelectArea("SF1")
	dbSetOrder(1)  // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
	dbSeek (xFilial () + mv_par01 + mv_par03, .t.)
	dbSelectArea("SD1")                     // Itens da Nota Fiscal Entrada
	dbSetOrder(1)  // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	dbSeek (xFilial () + mv_par01 + mv_par03)
	cPedant := SD1->D1_PEDIDO
	dbSelectArea("SF1")
	While !eof() .and. SF1->F1_DOC <= mv_par02
		If SF1->F1_SERIE # mv_par03    // Se a Serie do Arquivo for Diferente
			DbSelectArea("SF1")
			DbSkip()                    // do Parametro Informado !!!
			Loop
		Endif
		nLinIni:=nLin                        // Linha Inicial da Impressao
		xNUM_NF    :=SF1->F1_DOC             // Numero
		xSERIE     :=SF1->F1_SERIE           // Serie
		xFORNECE   :=SF1->F1_FORNECE         // Cliente/Fornecedor
		_cCODCLI   :=SF1->F1_FORNECE         // Cliente/Fornecedor
		xEMISSAO   :=SF1->F1_EMISSAO         // Data de Emissao
		xTOT_FAT   :=SF1->F1_VALMERC+SF1->F1_VALIPI+SF1->F1_FRETE
		xLOJA      :=SF1->F1_LOJA            // Loja do Cliente
		xFRETE     :=SF1->F1_FRETE           // Frete
		xBASE_ICMS :=SF1->F1_BASEICM         // Base   do ICMS
		xBASE_IPI  :=SF1->F1_BASEIPI         // Base   do IPI
		xVALOR_ICMS:=SF1->F1_VALICM          // Valor  do ICMS
		xICMS_RET  :=SF1->F1_ICMSRET         // Valor  do ICMS Retido
		xBSICMRET  :=SF1->F1_BRICMS          // Base do ICMS Retido
		xVALOR_IPI :=SF1->F1_VALIPI          // Valor  do IPI
		xVALOR_MERC:=SF1->F1_VALMERC         // Valor  da Mercadoria
		xNUM_DUPLIC:=SF1->F1_DUPL            // Numero da Duplicata
		xCONDPAG   :=SF1->F1_COND            // Condicao de Pagamento
		xTIPO      :=SF1->F1_TIPO            // Tipo do Cliente
		xNFORI     :=SF1->F1_NFORIG          // NF Original
		xPREF_DV   :=SF1->F1_SERORIG         // Serie Original
		xNFCUPOM   :=""
		xVENDEDOR  :=""
		xDESCONT   :=0                       // Valor Total do Desconto
		_xTOTPERC  := 0
		
		DbSelectArea("SD1")                  // Itens N.F Compra
		DbSetOrder(1)
		DbSeek(xFilial()+xNUM_NF+xSERIE)
		cPedAtu  :=SD1->D1_PEDIDO
		cItemAtu :=SD1->D1_ITEMPC
		xPEDIDO  :={}                         // Numero do Pedido de Compra
		xITEM_PED:={}                         // Numero do Item do Pedido de Compra
		xNUM_NFDV:={}                         // nUMERO QUANDO HOUVER DEVOLUCAO
		xPREF_DV :={}                         // Serie  quando houver devolucao
		xICMS    :={}                         // Porcentagem do ICMS
		xCOD_PRO :={}                         // Codigo  do Produto
		xUM      :={}                         // Unidade de Medida
		xQTD_PRO :={}                         // Peso/Quantidade do Produto
		xPRE_UNI :={}                         // Preco Unitario de Venda
		xPRE_TAB :={}                         // Preco Unitario de Tabela
		xIPI     :={}                         // Porcentagem do IPI
		xPESOPROD:={}                         // Peso do Produto
		xVAL_IPI :={}                         // Valor do IPI
		xDESC    :={}                         // Desconto por Item
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_DESC:={}                         // Valor do Desconto
		xVAL_MERC:={}                         // Valor da Mercadoria
		xTES     :={}                         // TES
		xCF      :={}                         // Classificacao quanto natureza da Operacao
		xICMSOL  :={}                         // Base do ICMS Solidario
		xICM_PROD:={}                         // ICMS do Produto
		
		While !Eof() .and. SD1->D1_DOC==xNUM_NF .and. SD1->D1_SERIE==xSERIE
			AADD(xPEDIDO   ,SD1->D1_PEDIDO)
			AADD(xITEM_PED ,SD1->D1_ITEMPC)
			AADD(xNUM_NFDV ,IIF(Empty(SD1->D1_NFORI),"",SD1->D1_NFORI))
			AADD(xPREF_DV  ,SD1->D1_SERIORI)
			AADD(xICMS     ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			AADD(xCOD_PRO  ,SD1->D1_COD)
			AADD(xUM       ,SD1->D1_UM)
			AADD(xQTD_PRO  ,SD1->D1_QUANT)     // Guarda as quant. da NF
			AADD(xPRE_UNI  ,SD1->D1_VUNIT)
			AADD(xPRE_TAB  ,SD1->D1_VUNIT)
			AADD(xIPI      ,SD1->D1_IPI)
			AADD(xVAL_IPI  ,SD1->D1_VALIPI)
			AADD(xDESC     ,alltrim(SD1->D1_DESC))
			AADD(xVAL_MERC ,SD1->D1_TOTAL)
			AADD(xTES      ,SD1->D1_TES)
			AADD(xCF       ,SD1->D1_CF)
			AADD(xICM_PROD ,IIf(Empty(SD1->D1_PICM),0,SD1->D1_PICM))
			DbSelectArea("SD1")
			Dbskip()
		End
		
		DbSelectArea("SB1")                     // * Desc. Generica do Produto
		DbSetOrder(1)
		xDESC_PRO :={}                          // Descricao do Produto
		xMEN_POS  :={}                          // Mensagem da Posicao IPI
		xDESCRICAO:={}                          // Descr. Produto
		xCOD_TRIB :={}                          // Codigo de Tributacao
		xMEN_TRIB :={}                          // Mensagens de Tributacao
		xCOD_FIS  :={}                          // Cogigo Fiscal
		xCLAS_FIS :={}                          // Classificacao Fiscal
		xISS      :={}                          // Aliquota de ISS
		xTIPO_PRO :={}                          // Tipo do Produto
		xLUCRO    :={}                          // Margem de Lucro p/ ICMS Solidario
		xCLFISCAL :={}                          // Classificacao fiscal
		xUNID_PRO :={}                          // Unidade do Produto
		I:=1
		For I:=1 to Len(xCOD_PRO)
			DbSeek(xFilial()+xCOD_PRO[I])
			dbSelectArea("SB1")
			AADD(xDESC_PRO,alltrim(SB1->B1_DESC))
			AADD(xCOD_TRIB,SB1->B1_ORIGEM)
			If Ascan(xMEN_TRIB,SB1->B1_ORIGEM)==0
				AADD(xMEN_TRIB ,SB1->B1_ORIGEM)
			Endif
			AADD(xUNID_PRO ,SB1->B1_UM)
			AADD(xDESCRICAO,alltrim(SB1->B1_DESC))
			AADD(xMEN_POS  ,SB1->B1_POSIPI)
			If SB1->B1_ALIQISS > 0
				AADD(xISS,SB1->B1_ALIQISS)
			Endif
			AADD(xTIPO_PRO,SB1->B1_TIPO)
			AADD(xLUCRO   ,SB1->B1_PICMRET)
			AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
		Next
		DbSelectArea("SE4")                    // Condicao de Pagamento
		DbSetOrder(1)
		DbSeek(xFilial("SE4")+xCONDPAG)
		xDESC_PAG:=SE4->E4_DESCRI
		If xTIPO=="D"
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial()+xFORNECE)
			xCOD_CLI :=SA1->A1_COD             // Codigo do Cliente
			xNOME_CLI:=SA1->A1_NOME            // Nome
			xEND_CLI :=SA1->A1_END             // Endereco
			xBAIRRO  :=SA1->A1_BAIRRO          // Bairro
			xCEP_CLI :=SA1->A1_CEP             // CEP
			xCOB_CLI :=SA1->A1_ENDCOB          // Endereco de Cobranca
			xMUN_CLI :=SA1->A1_MUN             // Municipio
			xEST_CLI :=SA1->A1_EST             // Estado
			xPESSOA  :=SA1->A1_PESSOA          // Tipo Pessoa (F-Fisica,J-Juridica)
			xCGC_CLI :=SA1->A1_CGC             // CGC
			xINSC_CLI:=SA1->A1_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA1->A1_TRANSP          // Transportadora
			xTEL_CLI :=SA1->A1_TEL             // Telefone
			xFAX_CLI :=SA1->A1_FAX             // Fax
			xSUFRAMA :=SA1->A1_SUFRAMA         // Codigo Suframa
			xCALCSUF :=SA1->A1_CALCSUF         // Calcula Suframa
			xRG      :=SA1->A1_RG              // Rg do Cliente
			//			xNAT_CLI :=SA1->A1_NATUREZ         // Natureza do Cliente
		Else
			DbSelectArea("SA2")                // * Cadastro de Fornecedores
			DbSetOrder(1)
			DbSeek(xFilial()+xFORNECE+xLOJA)
			xCOD_CLI :=SA2->A2_COD             // Codigo do Fornecedor
			xNOME_CLI:=SA2->A2_NOME            // Nome Fornecedor
			xEND_CLI :=SA2->A2_END             // Endereco
			xBAIRRO  :=SA2->A2_BAIRRO          // Bairro
			xCEP_CLI :=SA2->A2_CEP             // CEP
			xCOB_CLI :=""                      // Endereco de Cobranca
			xREC_CLI :=""                      // Endereco de Entrega
			xMUN_CLI :=SA2->A2_MUN             // Municipio
			xEST_CLI :=SA2->A2_EST             // Estado
			xCGC_CLI :=SA2->A2_CGC             // CGC
			xPESSOA  :="J"                     // Tipo Pessoa (F-Fisica,J-Juridica)
			xINSC_CLI:=SA2->A2_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP          // Transportadora
			xTEL_CLI :=SA2->A2_TEL             // Telefone
			xFAX_CLI :=SA2->A2_FAX             // Fax
			//			xNAT_CLI :=SA2->A2_NATUREZ         // Natureza do Cliente
		Endif
		DbSelectArea("SF4")                   // * Tipos de Entrada e Saida
		DbSetOrder(1)
		DbSeek(xFilial()+xTES[1])
		xNATUREZA:=SF4->F4_TEXTO              // Natureza da Operacao
		_xTXT_PADRAO :="100"
		cFORMULA :=Formula(F4_FORMULA)
		xSEGURO  :=0
		xDESPESA :=0
		
		DbSelectArea("SE2")                   // * Contas a Pagar
		DbSetOrder(1)
		xPARC_DUP  :={}                       // Parcela
		xVENC_DUP  :={}                       // Vencimento
		xVALOR_DUP :={}                       // Valor
		xDUPLICATAS:=IIF(DbSeek(xFilial()+xSERIE+xNUM_DUPLIC,.T.),.T.,.F.) // Flag p/Impressao de Duplicatas
		Do While !eof() .and. SE2->E2_NUM==xNUM_DUPLIC .and. xDUPLICATAS==.T.
			AADD(xPARC_DUP ,SE2->E2_PARCELA)
			AADD(xVENC_DUP ,SE2->E2_VENCTO)
			AADD(xVALOR_DUP,SE2->E2_VALOR)
			DbSelectArea("SE2")
			DbSkip()
		EndDo
		
		Imp_uni()
		
		nLin:=0
		DbSelectArea("SF1")
		MsUnlock()
		DbSkip()                // Passa para a proxima Nota Fiscal
	EndDo
	
	dbSelectArea("SF1")
	Retindex("SF1")
	dbSelectArea("SD1")
	Retindex("SD1")
	Set Device To Screen
	
Endif

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamda da fun豫o ImpDet                                  �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function IMPDET()

nTamDet:=GetMv("MV_NUMITEN")             // Tamanho da Area de Detalhe
J:=1

nLin:=21

If xTipo != "I" .and. xTipo != "P"
	For I:=1 to Len(xCOD_PRO)
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial()+xTES[I])
		
		@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
		@ nLin, 010 PSAY xDESCRICAO[I]               // Desc. Produto
		//		@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
		@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
		@ nLin, 069 PSAY xUNID_PRO[I]                // Unid. Medida
		@ nLin, 074 PSAY xQTD_PRO[I]  PICTURE "@E 99,999.99"    // Qtde
		@ nLin, 087 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.99" // Vl. Unitario
		@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
		@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
		J:=J+1
		nLin:=nLin+1
	Next I
EndIf

If mv_par04 == 2
	DbSelectArea("SA1")                // * Cadastro de Clientes
	DbSetOrder(1)
	If DbSeek(xFilial()+xCLIENTE+xLOJA)
		If !Empty(SA1->A1_MENSAGE)
			_xMEN:=Formula(SA1->A1_MENSAGE)+SPACE(30)
			@ 150, 030 TO 260, 500 DIALOG oDlgx1 TITLE "Mensagem"
			@ 005, 005 Say "Mensagem: "
			@ 005, 045 GET _xMEN  Picture "@!" size 165,08
			@ 025, 130 BMPBUTTON TYPE 1 ACTION Close(oDlgx1)
			ACTIVATE DIALOG oDlgx1 CENTERED
			nLin:=nLin+2
			@ nLin, 000 PSAY _xMEN
		EndIf
	EndIf
	If !Empty(_MenNota)
		nLin:=nLin+2
		@ nLin, 000 PSAY Substr(_MenNota,1,60)
		If Len(Alltrim(_MenNota)) > 60
			nLin:=nLin+1
			@ nLin, 000 PSAY Substr(_MenNota,61,60)
			If Len(Alltrim(_MenNota)) > 120
				nLin:=nLin+1
				@ nLin, 000 PSAY Substr(_MenNota,121,60)
				If Len(Alltrim(_MenNota)) > 180
					nLin:=nLin+1
					@ nLin, 000 PSAY Substr(_MenNota,181,20)
				EndIf
			EndIf
		EndIf
	EndIf
	If !Empty(_Empenho)
		nLin:=nLin+2
		@ nLin, 000 PSAY "EMPENHO: "+_Empenho
	EndIf
EndIf

If mv_par04 == 2
	If Alltrim(SE1->E1_ORIGEM)=="LOJA010"
		DbSelectArea("SED")
		DbSetOrder(1)
		If DbSeek(xFilial("SED")+xNAT_CLI[1])
			_xTOTPERC := SED->ED_PERCPIS+SED->ED_PERCCOF+SED->ED_PERCCSL+SED->ED_PERCIRF
			// Retencao Impostos Federais
			If _xTOTPERC > 0
				nLin:=nLin+3
				@ nLin, 000 PSAY "RETENCAO IMPOSTOS FEDERAIS DE "+Transf(_xTOTPERC,"@E 99.99")+" %  R$ "+Transf(xDESCONT,"@E 999,999.99")
				xTOT_FAT += xDESCONT   // Rolo para atender tributacao (sigaloja nao trata Retencoes)
			Endif
			IF SED->ED_PERCINS > 0
				nLin:=nLin+3
				@ nLin, 000 PSAY ALLTRIM(SED->ED_DESCRIC)+" "+Transf(xTOT_FAT-(xTOT_FAT*(SED->ED_BASEINS/100)),"@E 999,999.99")
				nLin:=nLin+1
				@ nLin, 000 PSAY "INSS "+Transf(SED->ED_PERCINS,"@E 999.99")+" % "+Transf((xTOT_FAT-(xTOT_FAT*(SED->ED_BASEINS/100)))*(SED->ED_PERCINS/100),"@E 999,999.99")
			EndIf
		Endif
	EndIf
	If Alltrim(SE1->E1_ORIGEM)=="MATA460"
		_xTOTPERC := Round((SE1->E1_IRRF+SE1->E1_PIS+SE1->E1_COFINS+SE1->E1_CSLL)/SE1->E1_VALOR,2)
		If _xTOTPERC > 0
			nLin:=nLin+3
			@ nLin, 000 PSAY "RETENCAO IMPOSTOS FEDERAIS DE "+Transf(_xTOTPERC,"@E 99.99")+" %  R$ "+Transf(SE1->E1_IRRF+SE1->E1_PIS+SE1->E1_COFINS+SE1->E1_CSLL,"@E 999,999.99")
		EndIf
		IF SE1->E1_INSS > 0
			nLin:=nLin+3
			@ nLin, 000 PSAY "RETENCAO SEG SOCIAL BASE "+Transf(Round(SF2->F2_BASEINS/SF2->F2_VALBRUT/100,2),"@E 999,999.99")+"%  R$ "+Transf(SF2->F2_BASEINS,"@E 999,999.99")
			nLin:=nLin+1
			@ nLin, 000 PSAY "INSS "+Transf(Round(SE1->E1_INSS/SF2->F2_BASEINS*100,2),"@E 999.99")+" %  R$ "+Transf(SE1->E1_INSS,"@E 999,999.99")
		EndIf
	EndIf
Endif

// Desconto Mesmo
If _xTOTPERC <= 0 .And. xDESCONT > 0
	nLin:=nLin+3
	@ nLin, 000 PSAY "DESCONTO DE R$ "+Transf(xDESCONT,"@E 999,999.99")
Endif

If XTIPO == "D" .and. Len(xNUM_NFDV)>0
	nLin:=nLin+1
	@ nLin, 015 PSAY "NOTA FISCAL ORIGINAL NRO "+xPREF_DV[1]+xNUM_NFDV[1]
	For I:=2 to Len(XNUM_NFDV)
		@ nLin, (041+(I-1)*12) PSAY ", "+xPREF_DV[1]+xNUM_NFDV[I]
	Next
EndIf

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamda da fun豫o Imp_Uni                                 �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function Imp_uni()

Do While .T.
	SetPrc(0,0)                             // (Zera o Formulario)
	li:=00
	
	@ li, 000 PSAY Chr(15)                      // Compressao de Impressao
	@ li, 000 PSAY Chr(27)+"0"
	@ li, 000 PSAY Chr(27)+"x"+"0"
	If mv_par04 == 2
		@ li, 075 PSAY "XX"
	Else
		@ li, 086 PSAY "XX"
	Endif
	@ li, 112 PSAY xNUM_NF                      // Numero da Nota Fiscal
	li:=li+2
	@ li, 132 PSAY xNUM_NF                      // Numero da Nota Fiscal
	li:=li+4
	@ li, 000 PSAY xNATUREZA                    // Texto da Natureza Operacao
	@ li, 044 PSAY xCF[1] Picture"@R 9.999"     // Cod.  da Natureza Operacao
	@ li, 055 PSAY "0000000000"                 // Insc. Est. Subst. Tribut. ??
	li:=li+3
	
	//*----------------- INFORMA DADOS DO CLIENTE QUANDO FOR CLIENTE PADRAO
	//	If _cCODCLI=="000001"
	@ li, 000 PSAY If(_cCODCLI!="000001",xNOME_CLI,_cCLIENTE)       // Nome
	@ li, 061 PSAY If(_cCODCLI!="000001",xCOD_CLI ,_cCODCLI)        // Codigo Cliente
	If _cCODCLI=="000001"
		If !EMPTY(_cCGC)                       						// Se CGC do Cliente nao for Vazio
			@ li, 078 PSAY _cCGC Picture "@R 99.999.999/9999-99"
		Else
			@ li, 078 PSAY _cCPF Picture "@R 999.999.999-99"
		Endif
	Else
		If xPESSOA=="J" .and. !EMPTY(xCGC_CLI)                		// Se CGC do Cliente nao for Vazio
			@ li, 078 PSAY xCGC_CLI Picture "@R 99.999.999/9999-99"
		Endif
		If xPESSOA!="J" .and. !EMPTY(xCGC_CLI)                		// Se CGC do Cliente nao for Vazio
			@ li, 078 PSAY xCGC_CLI Picture "@R 999.999.999-99"
		Endif
	Endif
	@ li, 105 PSAY xEMISSAO                         											// Data Emissao
	li:=li+2
	@ li, 000 PSAY If(_cCODCLI!="000001",xEND_CLI,_cENDERECO)       							// Endereco
	@ li, 069 PSAY If(_cCODCLI!="000001",xBAIRRO ,_cBAIRRO)     								// Bairro
	@ li, 087 PSAY If(_cCODCLI!="000001",xCEP_CLI,_cCEP)  			Picture "@R 99999-999"     	// CEP
	//	@ li, 105 PSAY xEMISSAO                         											// Data Saida
	li:=li+2
	@ li, 000 PSAY If(_cCODCLI!="000001",xMUN_CLI,_cCIDADE)                           			// Municipio
	@ li, 053 PSAY If(_cCODCLI!="000001",xTEL_CLI,_cFONE) 			Picture "@R (999)9999-9999" // Telefone
	@ li, 071 PSAY If(_cCODCLI!="000001",xEST_CLI,_cESTADO)                           			// Estado
	@ li, 076 PSAY If(_cCODCLI!="000001",xINSC_CLI,_cINSCR)                            			// Inscricao Estadual
	//	@ li, 106 PSAY Left(Time(),5)                     // Hora Saida
	//	Endif
	li:=li+3
	nLin:=li
	
	Duplic()
	
	li:=li+3
	
	nLin:=li   // 21 na primeira
	nLinante:= li
	
	ImpDet()                // Detalhe da NF
	
	li:=nLinante+20
	If Len(Alltrim(cFormula))<>0
		@ li, 013 PSAY Left(cFORMULA,100)
	Endif
	
	Impostos()
	Exit
Enddo

@ li, 000 PSAY Chr(27)+"1"
@ li, 000 PSAY ""
@ li, 000 PSAY CHR(18)                  // Descompressao de Impressao
li:=li+6
@ li, 000 PSAY " "
SetPrc(0,0)                             // (Zera o Formulario)

//MS_FLUSH()

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamda da fun豫o Impostos                                �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function Impostos()

li := 43
If xTIPO=="I"
	@ li, 027 PSAY xVALOR_MERC PICTURE "@E 999,999,999.99"  // Valor do ICMS
	nlin:=nlin+1
ElseIf xTIPO=="P"
	nlin:=nlin+1
	@ li, 077 PSAY xVALOR_MERC PICTURE "@E 999,999,999.99"  // Valor IPI
	@ li, 103 PSAY xVALOR_MERC PICTURE "@E 999,999,999.99"  // Valor IPI
Else
	@ li, 003 PSAY xBASE_ICMS  PICTURE "@E 999,999,999.99"  // Base do ICMS
	@ li, 027 PSAY xVALOR_ICMS PICTURE "@E 999,999,999.99"  // Valor do ICMS
	@ li, 052 PSAY xBSICMRET   PICTURE "@E 999,999,999.99"  // Base ICMS Ret.
	@ li, 077 PSAY xICMS_RET   PICTURE "@E 999,999,999.99"  // Valor ICMS Ret.
	@ li, 103 PSAY xVALOR_MERC PICTURE "@E 999,999,999.99"  // Valor Tot. Prod.
	li:=li+2
	@ li, 003 PSAY xFRETE      PICTURE "@E 999,999,999.99"  // Valor Frete
	@ li, 027 PSAY xSEGURO     PICTURE "@E 999,999,999.99"  // Valor Seguro
	@ li, 052 PSAY xDESPESA    PICTURE "@E 999,999,999.99"  // Outras Despesas
	@ li, 077 PSAY xVALOR_IPI  PICTURE "@E 999,999,999.99"  // Valor IPI
	@ li, 103 PSAY xTOT_FAT    PICTURE "@E 999,999,999.99"  // Valor Total NF
EndIf
If mv_par04 == 2
	li:=li+3
	@ li, 000 PSAY _xNOME_TRANSP           // Nome da Transp.
	If _xTPFRETE=="E"                      // Frete por conta do
		@ li, 065 PSAY "1"                  // Emitente (1)
	ENDIF
	If _xTPFRETE=="D"                      //     ou
		@ li, 065 PSAY "2"                  // Destinatario (2)
	Endif
	@ li, 106 PSAY _xEST_TRANSP            // UF Transp.
	If !EMPTY(_xCGC_TRANSP)                // Se C.G.C. Transportador nao Vazio
		@ li, 110 PSAY _xCGC_TRANSP PICTURE "@R 99.999.999/9999-99"
	Endif
	li:=li+2
	@ li, 000 PSAY _xEND_TRANSP            // Endereco Transp.
	@ li, 065 PSAY Left(_xMUN_TRANSP,20)   // Municipio Transp.
	@ li, 106 PSAY _xEST_TRANSP            // UF Transp.
	@ li, 110 PSAY _xINSC_TRANSP           // Insc. Estadual Transp.
	li:=li+1
	@ li, 002 PSAY _xQTDE    PICTURE "@E 999.99"                // Quant. Volumes
	@ li, 017 PSAY _xESPECIE PICTURE "@!"                       // Especie
	@ li, 045 PSAY _xMARCA   PICTURE "@!"                       // Marca
	If _xPESO_LIQUID<>0
		@ li, 090 PSAY _xPESO_LIQUID PICTURE "@E 99,999.999"     // Peso Bruto
		@ li, 105 PSAY _xPESO_LIQUID PICTURE "@E 99,999.999"     // Peso Liquido Informado
	Else
		@ li, 090 PSAY _xPESO_LIQ    PICTURE "@E 99,999.999"     // Peso Bruto
		@ li, 105 PSAY _xPESO_LIQ    PICTURE "@E 99,999.999"     // Peso Liquido Calculado
	Endif
	li:=li+3
	if mv_par05 == 1
		@ li, 000 PSAY AllTrim(xVENDEDOR)
		@ li, 024 PSAY "Cond. Pagto:"
		@ li, 037 PSAY AllTrim(xCONDPAG)+" "+LEFT(xDESC_PAG,9)
	EndIf
Else
	li:=li+9
EndIf
li:=li+1
//        @ li, 000 PSAY "OBS1"
li:=li+1
//        @ li, 000 PSAY "OBS2"
li:=li+1
_xTEXTO:=Formula(_xTXT_PADRAO)
If Len(Alltrim(_xTEXTO))<>0
	@ li, 000 PSAY If(mv_par05==1,SUBSTR(_xTEXTO,01,58),"")
	li:=li+1
	@ li, 000 PSAY If(mv_par05==1,SUBSTR(_xTEXTO,59,58),"")
	li:=li+1
Else
	li:=li+1
Endif

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamda da fun豫o Duplic                                  �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function DUPLIC()

BB  :=1
xFim:=4
For BB:=1 to xFim
	If BB==1
		xCol:=004
		yCol:=020
		zCol:=038
	ElseIf BB==2
		xCol:=062
		yCol:=078
		zCol:=096
	ElseIf BB==3
		xCol:=004
		yCol:=020
		zCol:=038
	ElseIf BB==4
		xCol:=062
		yCol:=078
		zCol:=096
	Endif
	If xDUPLICATAS==.T. .and. BB<=Len(xVALOR_DUP)
		@ nLin, xCol PSAY xNUM_DUPLIC+If(!Empty(xPARC_DUP[BB]),"-"+xPARC_DUP[BB],"")
		@ nLin, yCol PSAY xVENC_DUP[BB]
		@ nLin, zCol PSAY xVALOR_DUP[BB] Picture("@E 999,999.99")
	Endif
	If BB==2 .Or. BB==4
		nLin:=nLin+1
	Endif
Next

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Cria Perguntas no SX1                                        �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function _validPerg()

cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
AADD(aRegs,{cPerg,"01","Da Nota Fiscal     ?","","","mv_ch1","C",09,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ate a Nota Fiscal  ?","","","mv_ch2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Da Serie           ?","","","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Tipo de Operacao   ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","NF. Entrada","","","","","NF. Saida","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Imprime Observacoes?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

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
