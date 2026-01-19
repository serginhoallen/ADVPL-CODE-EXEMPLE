#include "rwmake.ch"

* ----------------------------------------------------------------- *
* Programa..: EV_NFST.PRW                                           *
* Autora....: Maira                                                 *
* Data......: Setembro, 2008                                        *
* Nota......: Emissao Nota Fiscal de Servico Serie T                *
* Uso.......: Stadtbus                                              *
* ----------------------------------------------------------------- *

User Function EV_NFST()

CbTxt     := ""
CbCont    := ""
cTipo     := ""
nOrdem    := 0
Alfa      := 0
Z         := 0
M         := 0
nomeprog  := "EV_NFST"
nLastKey  := 0
lContinua := .T.
nLin      := 0
i         := 0
cRot      := FunName()
_xVLFRETE := 0

//CONFIGURACOES PARA A EMISSAO PELO FATURAMENTO
private tamanho  := "G"
private limite   := 132
private titulo   := PADC("Nota Fiscal "+Alltrim(SM0->M0_NOMECOM),74)
private cDesc1   := PADC("Este programa ira emitir a Nota Fiscal de Entrada/Saida.",74)
private cDesc2   := PADC("de Servico - Serie T                                    ",74)
private cDesc3   := ""
private aReturn  := { "Zebrado" , 1,"Administracao", 1, 1, 1,"",1 }
private nomeprog := "EV_NFST"
private nLastKey := 0
private lContinua:= .T.
private nlin     := 0
private nOrdem   := 0
private wnrel    := "EV_NFST"
private cString  := ""
//Tamanho do Formulario de Nota Fiscal (em Linhas)
private nTamNf:=72     // Apenas Informativo

// Ajusta parametros conforme local de chamada
private _sNfIni  := ""
private _sNfFim  := ""
private _sSerie  := ""
private _sEntSai := ""
Private cPerg    := Padr("EV_NFS",Len(SX1->X1_GRUPO))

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

// 'Venda balcao'
If "LOJA010" $ funname ()
	_sNfIni  := SL1 -> L1_DOC
	_sNfFim  := SL1 -> L1_DOC
	_sSerie  := SL1 -> L1_SERIE
	_sEntSai := "S"
Else
	_sNfIni  := mv_par01
	_sNfFim  := mv_par02
	_sSerie  := mv_par03
	_sEntSai := IIf(mv_par04==1,"E","S")
EndIf

// CABECALHO DA NOTA FISCAL DE SAIDA
If _sEntSai == "S"
	DbSelectArea("SF2")
	DbSetOrder(1)  // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
	DbSeek(xFilial() + _sNfIni + _sSerie, .t.)
	
	// Itens de Venda da Nota Fiscal
	DbSelectArea("SD2")
	DbSetOrder(3)  // D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	DbSeek (xFilial () + _sNfIni + _sSerie)
	DbSelectArea("SF2")
	_cCODCLI:=SF2->F2_CLIENTE
	_cClient:=SF2->F2_CLIENTE
	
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
	If _cCODCLI=="000001" .And. ( alltrim(funname())  $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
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
	
	If _sSerie == "UNI"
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
	Else
		@ 200, 100 TO 520, 530 DIALOG oDlg4 TITLE "Dados p/ Transporte"
		@ 005, 005 Say "Veiculo Marca    :"
		@ 020, 005 Say "Modelo           :"
		@ 035, 005 Say "Ano              :"
		@ 050, 005 Say "Placa            :"
		@ 065, 005 Say "UF               :"
		@ 005, 065 GET _xMARCA       PICTURE "@!"
		@ 020, 065 GET _xMODELO      PICTURE "@!"
		@ 035, 065 GET _xANO         PICTURE "9999"
		@ 050, 065 GET _xPLACA       PICTURE "@!"
		@ 065, 065 GET _xUF          PICTURE "@!"
		@ 100, 170 BMPBUTTON TYPE 1 ACTION Close(oDlg4)
		ACTIVATE DIALOG oDlg4 CENTERED
	Endif
	While !Eof() .And. SF2->F2_DOC <= _sNfFim .and. lContinua
		nLinIni:=nLin                       // Linha Inicial da Impressao
		If SF2->F2_SERIE # _sSerie         // Se a Serie do Arquivo for Diferente
			DbSelectArea("SF2")
			DbSkip()                         // do Parametro Informado !!!
			Loop
		Endif
		xNUM_NF    :=SF2->F2_DOC             // Numero
		xSERIE     :=SF2->F2_SERIE           // Serie
		xEMISSAO   :=SF2->F2_EMISSAO         // Data de Emissao
		xTOT_FAT   :=SF2->F2_VALFAT          // Valor Total da Fatura
		If xTOT_FAT== 0
			xTOT_FAT:= SF2->F2_VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE
		Endif
		xLOJA      :=SF2->F2_LOJA            // Loja do Cliente
		xFRETE     :=SF2->F2_FRETE           // Frete
		xSEGURO    :=SF2->F2_SEGURO          // Seguro
		//If _xTes40 == .t.
		//	xBASE_ICMS := 0
		//	IIF(VAL(xNUM_NF)< 100000,_xNtVinc := "0" + STR((VAL(xNUM_NF) - 1),5),_xNtVinc := STR((VAL(xNUM_NF) - 1),6))
		//Else
		xBASE_ICMS :=SF2->F2_BASEICM         // Base   do ICMS
		IIF(VAL(xNUM_NF)< 100000,_xNtVinc := "0" + STR((VAL(xNUM_NF) + 1),5),_xNtVinc := STR((VAL(xNUM_NF) + 1),6))
		//EndIf
		xBASE_IPI  :=SF2->F2_BASEIPI         // Base   do IPI
		xVALOR_ICMS:=SF2->F2_VALICM          // Valor  do ICMS
		xICMS_RET  :=SF2->F2_ICMSRET         // Valor  do ICMS Retido
		xVALOR_IPI :=SF2->F2_VALIPI          // Valor  do IPI
		xVALOR_MERC:=SF2->F2_VALMERC         // Valor  da Mercadoria
		xNUM_DUPLIC:=SF2->F2_DUPL            // Numero da Duplicata
		xPARCELA   :=SPACE(02)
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
		_xTOTPERC  := 0
		
		DbSelectArea("SD2")                  // * Itens de Venda da N.F.
		DbSetOrder(3)
		DbSeek(xFilial("SD2")+xNUM_NF+xSERIE)
		cPedAtu  :=SD2->D2_PEDIDO
		cItemAtu :=SD2->D2_ITEMPV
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
		_xCONT   := 0
		_xCONTF  := 0
		While !Eof() .and. SD2->D2_DOC==xNUM_NF .and. SD2->D2_SERIE==xSERIE

			IF aScan(xPED_VEND,SD2->D2_PEDIDO) == 0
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
			If Left(SD2->D2_COD,1) <> "F"
				_xCONT   := _xCONT + 1
			Else
				_xCONTF  := 1
			EndIf
			DbSelectArea("SD2")
			Dbskip()
		Enddo
		If _xCONT <= 10
			_xVEZ := 1   // Um Formulario
		ElseIf _xCONT > 10 .And. _xCONT <= 20
			_xVEZ := 2   // Dois Formularios
		ElseIf _xCONT > 20 .And. _xCONT <= 30
			_xVEZ := 3   // Tres Formularios
		ElseIf _xCONT > 30 .And. _xCONT <= 40
			_xVEZ := 4   // Quatro Formularios
		ElseIf _xCONT > 40 .And. _xCONT <= 50
			_xVEZ := 5   // Cinco Formularios
		ElseIf _xCONT > 50 .And. _xCONT <= 60
			_xVEZ := 6   // Seis Formularios
		Else
			_xVEZ := 7   // Sete Formularios
		Endif
		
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
			//npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			//If npElem == 0
			AADD(xCLAS_FIS  ,SB1->B1_POSIPI)
			//Endif
			//npElem := ascan(xCLAS_FIS,SB1->B1_POSIPI)
			//DO CASE
			//	CASE npElem == 1
			//		_CLASFIS := "A"
			//	CASE npElem == 2
			//		_CLASFIS := "B"
			//	CASE npElem == 3
			//		_CLASFIS := "C"
			//	CASE npElem == 4
			//		_CLASFIS := "D"
			//	CASE npElem == 5
			//		_CLASFIS := "E"
			//	CASE npElem == 6
			//		_CLASFIS := "F"
			//ENDCASE
			//nPteste := Ascan(xCLFISCAL,_CLASFIS)
			//If nPteste == 0
			//	AADD(xCLFISCAL,_CLASFIS)
			//Endif
			//AADD(xCOD_FIS,_CLASFIS)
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
			If Len(xNAT_CLI) == 0
				/***************************************************************************************************************/
				/* ALTERADO EM 21/11/2012 **************************************************************************************/
				/* ALTERADO EM 21/11/2012  *************************************************************************************/
				If !Empty(SC5->C5_NATCLI)
					Aadd(xNAT_CLI , SC5->C5_NATCLI)      // Natureza do Cliente
				Else
					Aadd(xNAT_CLI , SA1->A1_NATUREZ)      // Natureza do Cliente
				EndIf
			EndIf
			If !empty(xSUFRAMA) .and. xCALCSUF =="S"
				If XTIPO == 'D' .OR. XTIPO == 'B'
					zFranca := .F.
				Else
					zFranca := .T.
				Endif
			Else
				zfranca := .F.
			Endif
			If _cClient <> "      "
				DbSeek(xFilial()+_cClient+"01")
				_cEnd := SA1->A1_END
				_cNome:= SA1->A1_NOME
				_cMun := SA1->A1_MUN
				_cEst := SA1->A1_EST
				_cCGC := SA1->A1_CGC
				_cInsc:= SA1->A1_INSCR
			Else
				If _cCODCLI<>"000001"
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
			xINSC_CLI:=SA2->A2_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP          // Transportadora
			xTEL_CLI :=SA2->A2_TEL             // Telefone
			xFAX_CLI :=SA2->A2_FAX             // Fax
			If Len(xNAT_CLI) == 0
				Aadd(xNAT_CLI , SA2->A2_NATUREZ)      // Natureza do Cliente
			EndIf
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
		_xNOTA := 1
		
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
	dbSeek (xFilial () + _sNfIni + _sSerie, .t.)
	dbSelectArea("SD1")                     // Itens da Nota Fiscal Entrada
	dbSetOrder(1)  // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	dbSeek (xFilial () + _sNfIni + _sSerie)
	cPedant := SD1->D1_PEDIDO
	dbSelectArea("SF1")
	While !eof() .and. SF1->F1_DOC <= _sNfFim .and. lContinua
		If SF1->F1_SERIE # _sSerie    // Se a Serie do Arquivo for Diferente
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
		xPARCELA   :=SPACE(02)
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
		_xCONT   := 0
		_xCONTF  := 0
		
		While !Eof() .and. SD1->D1_DOC==xNUM_NF .and. SD1->D1_SERIE==xSERIE
			AADD(xPEDIDO   ,SD1->D1_PEDIDO)
			AADD(xITEM_PED ,SD1->D1_ITEMPC)
			AADD(xNUM_NFDV ,IIF(Empty(SD1->D1_NFORIG),"",SD1->D1_NFORIG))
			AADD(xPREF_DV  ,SD1->D1_SERORIG)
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
			If Left(SD1->D1_COD,1) <> "F"
				_xCONT   := _xCONT + 1
			Else
				_xCONTF  := 1
			EndIf
			DbSelectArea("SD1")
			Dbskip()
		End
		If _xCONT <= 10
			_xVEZ := 1   // Um Formulario
		ElseIf _xCONT > 10 .And. _xCONT <= 20
			_xVEZ := 2   // Dois Formularios
		ElseIf _xCONT > 20 .And. _xCONT <= 30
			_xVEZ := 3   // Tres Formularios
		ElseIf _xCONT > 30 .And. _xCONT <= 40
			_xVEZ := 4   // Quatro Formularios
		ElseIf _xCONT > 40 .And. _xCONT <= 50
			_xVEZ := 5   // Cinco Formularios
		ElseIf _xCONT > 50 .And. _xCONT <= 60
			_xVEZ := 6   // Seis Formularios
		Else
			_xVEZ := 7   // Sete Formularios
		Endif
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
			If Len(xNAT_CLI) == 0
				Aadd(xNAT_CLI , SA1->A1_NATUREZ)      // Natureza do Cliente
			EndIf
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
			xINSC_CLI:=SA2->A2_INSCR           // Inscricao estadual
			xTRAN_CLI:=SA2->A2_TRANSP          // Transportadora
			xTEL_CLI :=SA2->A2_TEL             // Telefone
			xFAX_CLI :=SA2->A2_FAX             // Fax
			If Len(xNAT_CLI) == 0
				Aadd(xNAT_CLI , SA2->A2_NATUREZ)      // Natureza do Cliente
			EndIf
		Endif
		DbSelectArea("SF4")                   // * Tipos de Entrada e Saida
		DbSetOrder(1)
		DbSeek(xFilial()+xTES[1])
		xNATUREZA:=SF4->F4_TEXTO              // Natureza da Operacao
		_xTXT_PADRAO :="100"
		cFORMULA :=Formula(F4_FORMULA)
		xSEGURO  :=0
		_xNOTA := 1
		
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

DbSelectArea("SX1")
DbSeek("LJR11003")
If Found()
	RecLock("SX1",.F.)
	Replace X1_PRESEL With 2
	DbUnlock()
Endif

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamda da fun豫o ImpDet                                  �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function IMPDET()
nTamDet:=GetMv("MV_NUMITEN")             // Tamanho da Area de Detalhe
J:=1
_contnot := 0
_xVLFRETE :=0

If _xNOTA == 1
	If _xVez == 1 .AND. _xCONTF == 1
		_Itens := 11
	Else
		_Itens := 10
	EndIf
	_contnot := 0
	I:=1
	For I:=1 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			_xVLFRETE :=0
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !(  alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 074 PSAY xQTD_PRO[I]  PICTURE "@E 99,999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
				
			Else
				
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY Left(xDESCRICAO[I],42)               // Desc. Produto
				@ nLin, 055 PSAY xQTD_PRO[I]  PICTURE "@E 99,999.999"    // Qtde
				//  @ nLin, 072 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.99" // Vl. Unitario
				@ nLin, 072 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY (xQTD_PRO[I]*xPRE_UNI[I]) PICTURE "@E 999,999.99" // Vl. Total
				
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
		Endif
	Next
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
	
	DbSelectArea("SE1")                    // Contas a Receber
	DbSetOrder(2)
	DbSeek(xFilial("SE1")+xCLIENTE+xLOJA+xSERIE+xNUM_DUPLIC+xPARCELA+"NF",.f.)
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
		// Desconto Mesmo
		If _xTOTPERC <= 0 .And. xDESCONT > 0
			nLin:=nLin+3
			@ nLin, 000 PSAY "DESCONTO DE R$ "+Transf(xDESCONT,"@E 999,999.99")
		Endif
	Endif
	If Alltrim(SE1->E1_ORIGEM)=="MATA460"
		_xTOTPERC := Round((SE1->E1_IRRF+SE1->E1_PIS+SE1->E1_COFINS+SE1->E1_CSLL)/SE1->E1_VALOR*100,2)
		If _xTOTPERC > 0
			nLin:=nLin+3
			@ nLin, 000 PSAY "RETENCAO IMPOSTOS FEDERAIS DE "+Transf(_xTOTPERC,"@E 99.99")+" %  R$ "+Transf(SE1->E1_IRRF+SE1->E1_PIS+SE1->E1_COFINS+SE1->E1_CSLL,"@E 999,999.99")
		EndIf
		IF SE1->E1_INSS > 0
			nLin:=nLin+3
			@ nLin, 000 PSAY "RETENCAO SEG SOCIAL BASE "+Transf(Round(SF2->F2_BASEINS/SF2->F2_VALBRUT*100,2),"@E 999,999.99")+"%  R$ "+Transf(SF2->F2_BASEINS,"@E 999,999.99")
			nLin:=nLin+1
			@ nLin, 000 PSAY "INSS "+Transf(Round(SE1->E1_INSS/SF2->F2_BASEINS*100,2),"@E 999.99")+" %  R$ "+Transf(SE1->E1_INSS,"@E 999,999.99")
		EndIf
	EndIf
	/*
	_aAreaSL1 := SL1->(GetArea())
	DbSelectArea("SL1")
	DbSetOrder(2)
	If DbSeek(xFilial("SL1")+xSERIE+xNUM_NF)
	If SL1->L1_QTFUNC > 0  // Quantidade de Funcionarios
	nLin:=nLin+3
	@ nLin, 000 PSAY "REFERENTE USO DE "+Alltrim(Transf(SL1->L1_QTFUNC,"@E 999,999,999"))+" FUNCIONARIOS."
	Endif
	If AllTrim(xCONDPAG)=="102"  // EMPENHO
	DbSelectArea("SL4")
	DbSetOrder(1)
	If DbSeek(xFilial("SL4")+SL1->L1_NUM)
	nLin:=nLin+2
	@ nLin, 000 PSAY "EMPENHO "+SL4->L4_NUMCART
	EndIf
	EndIf
	Endif
	RestArea(_aAreaSL1)
	*/
ElseIf _xNOTA == 2
	If _xVez == 2 .AND. _xCONTF == 1
		_Itens := 21
	Else
		_Itens := 20
	EndIf
	_contnot := 0
	I:=11
	For I:=11 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			//xISS_OK:=SF4->F4_ISS
			//If xISS_OK #"S"
			_xVLFRETE:=0
			//If Left(xCOD_PRO[I],01)<>"F"
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 076 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
			Else
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 057 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 071 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
			//Else
			//	_xVLFRETE:=xVAL_MERC[I]
			//Endif
			//Endif
		Endif
	Next
ElseIf _xNOTA == 3
	If _xVez == 3 .AND. _xCONTF == 1
		_Itens := 31
	Else
		_Itens := 30
	EndIf
	_contnot := 0
	I:=21
	For I:=21 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			//xISS_OK:=SF4->F4_ISS
			//If xISS_OK #"S"
			_xVLFRETE:=0
			//If Left(xCOD_PRO[I],01)<>"F"
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 076 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
			Else
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 057 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 071 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
			//Else
			//	_xVLFRETE:=xVAL_MERC[I]
			//Endif
			//Endif
		Endif
	Next
ElseIf _xNOTA == 4
	If _xVez == 4 .AND. _xCONTF == 1
		_Itens := 41
	Else
		_Itens := 40
	EndIf
	_contnot := 0
	I:=31
	For I:=31 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			//xISS_OK:=SF4->F4_ISS
			//If xISS_OK #"S"
			_xVLFRETE:=0
			//If Left(xCOD_PRO[I],01)<>"F"
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 076 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
			Else
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 057 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 071 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
			//Else
			//	_xVLFRETE:=xVAL_MERC[I]
			//Endif
			// Endif
		Endif
	Next
ElseIf _xNOTA == 5
	If _xVez == 5 .AND. _xCONTF == 1
		_Itens := 51
	Else
		_Itens := 50
	EndIf
	_contnot := 0
	I:=41
	For I:=41 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			//xISS_OK:=SF4->F4_ISS
			//If xISS_OK #"S"
			_xVLFRETE:=0
			//If Left(xCOD_PRO[I],01)<>"F"
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !(alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 076 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
			Else
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 057 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 071 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
			//Else
			//	_xVLFRETE:=xVAL_MERC[I]
			//Endif
			//Endif
		Endif
	Next
ElseIf _xNOTA == 6
	If _xVez == 6 .AND. _xCONTF == 1
		_Itens := 61
	Else
		_Itens := 60
	EndIf
	_contnot := 0
	I:=51
	For I:=51 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			//xISS_OK:=SF4->F4_ISS
			//If xISS_OK #"S"
			_xVLFRETE:=0
			//If Left(xCOD_PRO[I],01)<>"F"
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 076 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
			Else
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 057 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 071 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
			//Else
			//	_xVLFRETE:=xVAL_MERC[I]
			//Endif
			//Endif
		Endif
	Next
ElseIf _xNOTA == 7
	If _xVez == 7 .AND. _xCONTF == 1
		_Itens := 71
	Else
		_Itens := 70
	EndIf
	_contnot := 0
	I:=61
	For I:=61 to _Itens
		If I<=Len(xCOD_PRO)
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial()+xTES[I])
			//xISS_OK:=SF4->F4_ISS
			//If xISS_OK #"S"
			_xVLFRETE:=0
			//If Left(xCOD_PRO[I],01)<>"F"
			
			//TRATAMENTO CONFORME O LAYOUT DA NOTA
			If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 015 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 072 PSAY xCLAS_FIS[I] PICTURE "@E 99.9999"    //Class. Fiscal
				@ nLin, 064 PSAY xCOD_TRIB[I]                // Sit. Tributaria
				@ nLin, 070 PSAY xUNID_PRO[I]                // Unid. Medida
				@ nLin, 076 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 086 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 103 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
				@ nLin, 116 PSAY xICM_PROD[I] PICTURE "99"            // Aliq.  ICMS
			Else
				@ nLin, 000 PSAY Left(xCOD_PRO[I],09) PICTURE "@R 999999"   // Codigo Produto
				@ nLin, 009 PSAY xDESCRICAO[I]               // Desc. Produto
				@ nLin, 057 PSAY xQTD_PRO[I]  PICTURE "@E 999.999"    // Qtde
				@ nLin, 071 PSAY xPRE_UNI[I]  PICTURE "@E 999,999.999" // Vl. Unitario
				@ nLin, 089 PSAY xVAL_MERC[I] PICTURE "@E 999,999.99" // Vl. Total
			EndIf
			
			J:=J+1
			_contnot := _contnot + 1
			nLin:=nLin+1
			//Else
			//	_xVLFRETE:=xVAL_MERC[I]
			//Endif
			//Endif
		Endif
	Next
Endif

Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Chamda da fun豫o Imp_Uni                                 �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function Imp_uni()
_xsultex := 1
Do While .T.
	If _xsultex == 1
		SetPrc(0,0)                             // (Zera o Formulario)
		li:=03
	ElseIf _xsultex == 4
		li:= li + 9
	Else
		li:= li + 11
	Endif
	
	_xsultex := _xsultex + 1
	@ li, 000 PSAY Chr(15)                      // Compressao de Impressao
	@ li, 000 PSAY Chr(27)+"0"
	@ li, 000 PSAY Chr(27)+"x"+"0"
	
	If _sEntSai == "S"
		@ li, 068 PSAY "XX"
	Else
		@ li, 084 PSAY "XX"
	Endif
	
	@ li, 097 PSAY xNUM_NF                      // Numero da Nota Fiscal
	// @ li, 103 PSAY _xNota Picture "9"
	// @ li, 104 PSAY "/"
	// @ li, 105 PSAY _xVez Picture "9"
	li:=li+2
	@ li, 115 PSAY xNUM_NF                      // Numero da Nota Fiscal
	// @ li, 122 PSAY _xNota Picture "9"
	// @ li, 123 PSAY "/"
	// @ li, 124 PSAY _xVez  Picture "9"
	
	li:=li+4
	
	@ li, 000 PSAY xNATUREZA                    // Texto da Natureza Operacao
	@ li, 040 PSAY xCF[1] Picture"@R 9.999"     // Cod.  da Natureza Operacao
	@ li, 051 PSAY "0000000000"                 // Insc. Est. Subst. Tribut. ??
	
	li:=li+3
	
	//*----------------- INFORMA DADOS DO CLIENTE QUANDO FOR CLIENTE PADRAO
	If _cCODCLI=="000001" .And. ( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
		@ li, 000 PSAY _cCLIENTE               // Nome
		//@ li, 061 PSAY _cCODCLI                // Codigo Cliente
		
		If !EMPTY(_cCGC)                       // Se CGC do Cliente nao for Vazio
			@ li, 068 PSAY _cCGC Picture "@R 99.999.999/9999-99"
		Else
			@ li, 068 PSAY _cCPF Picture "@R 999.999.999-99"
		Endif
		@ li, 093 PSAY xEMISSAO                         // Data Emissao
		li:=li+2
		@ li, 000 PSAY _cENDERECO                       // Endereco
		@ li, 049 PSAY _cBAIRRO                         // Bairro
		@ li, 075 PSAY _cCEP  Picture"@R 99999-999"     // CEP
		@ li, 093 PSAY xEMISSAO                         // Data Saida
		li:=li+2
		@ li, 000 PSAY _cCIDADE                           // Municipio
		@ li, 043 PSAY _cFONE Picture"@R (999)9999-9999"  // Telefone
		@ li, 064 PSAY _cESTADO                           // Estado
		@ li, 068 PSAY _cINSCR                            // Inscricao Estadual
		@ li, 093 PSAY Left(Time(),5)                     // Hora Saida
	Else
		//*---------------------------------------- IMPRIME DADOS DO CLIENTE
		@ li, 000 PSAY xNOME_CLI              // Nome
		//@ li, 061 PSAY xCOD_CLI               // Codigo Cliente
		
		If xPESSOA=="J"
			If !EMPTY(xCGC_CLI)                // Se CGC do Cliente nao for Vazio
				@ li, 068 PSAY xCGC_CLI Picture"@R 99.999.999/9999-99"
			Else
				@ li, 068 PSAY " "              // Caso seja vazio
			Endif
		Else
			If !EMPTY(xCGC_CLI)                // Se CPF do Cliente nao for Vazio
				@ li, 068 PSAY xCGC_CLI Picture"@R 999.999.999-99"
			Else
				@ li, 068 PSAY " "              // Caso seja vazio
			Endif
		Endif
		@ li, 093 PSAY xEMISSAO                         // Data Emissao
		li:=li+2
		@ li, 000 PSAY xEND_CLI                         // Endereco
		@ li, 049 PSAY xBAIRRO                          // Bairro
		@ li, 075 PSAY xCEP_CLI Picture"@R 99999-999"   // CEP
		@ li, 093 PSAY xEMISSAO                         // Data Saida
		li:=li+2
		@ li, 000 PSAY xMUN_CLI                         // Municipio
		@ li, 043 PSAY xTEL_CLI                         // Telefone
		@ li, 064 PSAY xEST_CLI                         // Estado
		@ li, 068 PSAY xINSC_CLI                        // Inscricao Estadual
		@ li, 093 PSAY Left(Time(),5)                   // Hora Saida
	Endif
	li:=li+3
	nLin:=li
	If _xNOTA == 1 .And. _xVEZ == 1
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	ElseIf _xNOTA == 2 .And. _xVEZ == 2
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	ElseIf _xNOTA == 3 .And. _xVEZ == 3
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	ElseIf _xNOTA == 4 .And. _xVEZ == 4
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	ElseIf _xNOTA == 5 .And. _xVEZ == 5
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	ElseIf _xNOTA == 6 .And. _xVEZ == 6
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	ElseIf _xNOTA == 7 .And. _xVEZ == 7
		If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
			Duplic()
		EndIf
	Endif
	
	li:=li+1
	
	nLin:=li   // 21 na primeira
	nLinante:= li
	_contnot := 0
	
	ImpDet()                // Detalhe da NF
	
	li:=nLinante+20
	If Len(Alltrim(cFormula))<>0
		@ li, 013 PSAY Left(cFORMULA,100)
	Endif
	// Mensagem que a nota Continua
	If _xVEZ > _xNOTA
		li:=li+2
		@ li, 000 PSAY Chr(27)+"1"
		@ li, 000 PSAY ""
		li:=li+1
		@ li, 000 PSAY Chr(27)+"0"
		@ li, 000 PSAY Chr(27)+"x"+"0"
		@ li, 005 PSAY "XXXXXXXXX"
		@ li, 028 PSAY "XXXXXXXXX"
		@ li, 049 PSAY "XXXXXXXXX"
		@ li, 074 PSAY "XXXXXXXXX"
		@ li, 100 PSAY "XXXXXXXXX"
		li:=li+2
		@ li, 002 PSAY "XXXXXXXXX"
		@ li, 025 PSAY "XXXXXXXXX"
		@ li, 046 PSAY "XXXXXXXXX"
		@ li, 071 PSAY "XXXXXXXXX"
		@ li, 053 PSAY "     XXXXXXXXX"
		@ li, 053 PSAY "     XXXXXXXXX"
		li:=li+7
		@ li, 002 PSAY "********* CONTINUA NA PAGINA SEGUINTE ***********"
		li:=li+2
		@ li, 000 PSAY AllTrim(xVENDEDOR)
		@ li, 024 PSAY "Cond. Pagto:"
		@ li, 037 PSAY AllTrim(xCONDPAG)+" "+LEFT(xDESC_PAG,9)
		li:=li+3
		_xTEXTO:=Formula(_xTXT_PADRAO)
		If Len(Alltrim(_xTEXTO))<>0
			@ li, 000 PSAY SUBSTR(_xTEXTO,01,58)
			li:=li+1
			@ li, 000 PSAY SUBSTR(_xTEXTO,59,58)
			li:=li+1
			If FlagTes == .t.
				@ li, 000 PSAY _cNome
				@ li, 042 PSAY "CFE.NF.N.:"
				@ li, 052 PSAY _xNtVinc
				li:=li+1
				@ li, 000 PSAY Left(_cEnd,33)
				@ li, 035 PSAY Left(_cMun,20)
				@ li, 055 PSAY "/"
				@ li, 056 PSAY _cEst
				li:=li+1
				@ li, 000 PSAY "CNPJ: "
				@ li, 007 PSAY _cCGC  Picture "@R 99.999.999/9999-99"
				@ li, 037 PSAY "IE: "
				@ li, 041 PSAY _cInsc
			EndIf
		Else
			li:=li+1
		Endif
		li:=li+1
	Endif
	//	If _xNOTA == 1 .And. _xVEZ == 1
	Impostos()
	Exit    // Sai do Do While
	/*	ElseIf _xNOTA == 2 .And. _xVEZ == 2
	Impostos()
	Exit    // Sai do Do While
	ElseIf _xNOTA == 3 .And. _xVEZ == 3
	Impostos()
	Exit    // Sai do Do While
	ElseIf _xNOTA == 4 .And. _xVEZ == 4
	Impostos()
	Exit    // Sai do Do While
	ElseIf _xNOTA == 5 .And. _xVEZ == 5
	Impostos()
	Exit    // Sai do Do While
	ElseIf _xNOTA == 6 .And. _xVEZ == 6
	Impostos()
	Exit    // Sai do Do While
	ElseIf _xNOTA == 7 .And. _xVEZ == 7
	Impostos()
	Exit    // Sai do Do While
	Endif
	*/
	_xNOTA := _xNOTA + 1
Enddo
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

//FAZ O CONTROLE DOS DIVERSOS LAYOUTS
If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
	
	li:=li+2
	@ li, 000 PSAY Chr(27)+"1"
	@ li, 000 PSAY ""
	li:=li+2
	@ li, 000 PSAY Chr(27)+"0"
	@ li, 000 PSAY Chr(27)+"x"+"0"
	@ li, 008 PSAY xBASE_ICMS  PICTURE "@E 999,999,999.99"  // Base do ICMS
	@ li, 030 PSAY xVALOR_ICMS PICTURE "@E 999,999,999.99"  // Valor do ICMS
	@ li, 065 PSAY xBSICMRET   PICTURE "@E 999,999,999.99"  // Base ICMS Ret.
	@ li, 088 PSAY xICMS_RET   PICTURE "@E 999,999,999.99"  // Valor ICMS Ret.
	@ li, 114 PSAY xVALOR_MERC - _xVLFRETE PICTURE "@E 999,999,999.99"  // Valor Tot. Prod.
	li:=li+2
	//If mv_par03 == 2
	If _sEntSai == "S"
		@ li, 005 PSAY _xVLFRETE   PICTURE "@E 999,999,999.99"  // Valor Frete
	Else
		@ li, 005 PSAY xFRETE   PICTURE "@E 999,999,999.99"  // Valor Frete
	EndIf
	@ li, 029 PSAY xSEGURO     PICTURE "@E 999,999,999.99"  // Valor Seguro
	@ li, 065 PSAY 0           PICTURE "@E 999,999,999.99"  // Outras Despesas
	@ li, 088 PSAY xVALOR_IPI  PICTURE "@E 999,999,999.99"  // Valor IPI
	@ li, 000 PSAY Chr(18)                      // Descompressao de Impressao
	@ li, 070 PSAY xTOT_FAT    PICTURE "@E 999,999,999.99"  // Valor Total NF
	@ li, 000 PSAY Chr(15)                      // Compressao de Impressao
	li:=li+3
	//If mv_par03 == 2
	//If _sEntSai == "S"
	@ li, 000 PSAY _xNOME_TRANSP           // Nome da Transp.
	If _xTPFRETE=="E"                      // Frete por conta do
		@ li, 077 PSAY "1"                  // Emitente (1)
	ENDIF
	If _xTPFRETE=="D"                      //     ou
		@ li, 077 PSAY "2"                  // Destinatario (2)
	Endif
	@ li, 106 PSAY _xEST_TRANSP            // UF Transp.
	If !EMPTY(_xCGC_TRANSP)                // Se C.G.C. Transportador nao Vazio
		@ li, 110 PSAY _xCGC_TRANSP PICTURE "@R 99.999.999/9999-99"
	Else
		@ li, 110 PSAY " "                  // Caso seja vazio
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
		@ li, 094 PSAY _xPESO_LIQUID PICTURE "@E 99,999.999"     // Peso Bruto
		@ li, 100 PSAY _xPESO_LIQUID PICTURE "@E 99,999.999"     // Peso Liquido Informado
	Else
		@ li, 094 PSAY _xPESO_LIQ    PICTURE "@E 99,999.999"     // Peso Bruto
		@ li, 100 PSAY _xPESO_LIQ    PICTURE "@E 99,999.999"     // Peso Liquido Calculado
	Endif
	li:=li+3//2
	@ li, 000 PSAY AllTrim(xVENDEDOR)
	@ li, 024 PSAY "Cond. Pagto:"
	@ li, 037 PSAY AllTrim(xCONDPAG)+" "+LEFT(xDESC_PAG,9)
	li:=li+1
	//        @ li, 000 PSAY "OBS1"
	li:=li+1
	//        @ li, 000 PSAY "OBS2"
	li:=li+1
	_xTEXTO:=Formula(_xTXT_PADRAO)
	If Len(Alltrim(_xTEXTO))<>0
		@ li, 000 PSAY SUBSTR(_xTEXTO,01,58)
		li:=li+1
		@ li, 000 PSAY SUBSTR(_xTEXTO,59,58)
		li:=li+1
		If FlagTes == .t.
			@ li, 000 PSAY _cNome
			@ li, 042 PSAY "CFE.NF.N.:"
			@ li, 052 PSAY _xNtVinc
			li:=li+1
			@ li, 000 PSAY Left(_cEnd,33)
			@ li, 035 PSAY Left(_cMun,20)
			@ li, 055 PSAY "/"
			@ li, 056 PSAY _cEst
			li:=li+1
			@ li, 000 PSAY "CNPJ: "
			@ li, 007 PSAY _cCGC Picture "@R 99.999.999/9999-99"
			@ li, 037 PSAY "IE: "
			@ li, 041 PSAY _cInsc
		EndIf
	Else
		li:=li+1
	Endif
	
Else  //TRATAMENTO PARA OS 2 LAYOUTS DIFERENTES
	
	li:=li+2
	@ li, 000 PSAY Chr(27)+"1"
	@ li, 000 PSAY ""
	
	//INICIO DAS OBSERVACOES
	If !( alltrim(funname()) $ "LOJA010/LOJR110/LOJR130/EV_NFST" )
		li:=li+3
	Else
		li:=li+8
	EndIf
	
	@ li, 000 PSAY Chr(27)+"0"
	@ li, 000 PSAY Chr(27)+"x"+"0"
	//   @ li, 008 PSAY "OBS1"
	li:=li+1
	//   @ li, 000 PSAY "OBS2"
	li:=li+1
	//   @ li, 000 PSAY "OBS3"
	//IMPRIME O TOTAL DA NOTA NESTA LINHA
	@ li, 087 PSAY xTOT_FAT    PICTURE "@E 999,999.99"  // Valor Total NF
	li:=li+1
	//    @ li, 000 PSAY "OBS4"
	li:=li+1
	//    @ li, 000 PSAY "OBS5"
	
	//INICIO DOS IMPOSTOS - Tratamento para os 2 layouts
	li:=li+3
	If alltrim(_sSerie) $ "1/3/15"
		@ li, 000 PSAY xBASE_ISS   PICTURE "@E 999,999,999.99"  // Base de Calculo do ISS
		@ li, 035 PSAY xISS[1]     PICTURE "@E 999,999,999.99"  // Aliquota do ISS (para todos os produtos sera o mesmo)
		@ li, 076 PSAY xVALISS     PICTURE "@E 999,999,999.99"  // Valor do ISS
	Else
		@ li, 000 PSAY xBASE_ICMS  PICTURE "@E 99,999.99"  // Base de Calculo do ICMS
		@ li, 025 PSAY "000000000" PICTURE "@E 99,999.99"  // Aliquota do ICMS
		@ li, 050 PSAY xVALOR_ICMS PICTURE "@E 99,999.99"  // Valor do ICMS
		@ li, 084 PSAY xTOT_FAT    PICTURE "@E 99,999.99"  // Total da Fatura
	EndIf
	
	//IMPRESSAO DAS INFORMACOES DA TRANSPORTADORA
	li:=li+5
	@ li, 010 PSAY _xMARCA     PICTURE "@!"   // Marca
	@ li, 038 PSAY _xMODELO    PICTURE "@!"   // Modelo
	@ li, 063 PSAY _xANO       PICTURE "9999" // Ano
	@ li, 090 PSAY _xPLACA     PICTURE "@!"   // Placa
	
	li:=li+2
	@ li, 000 PSAY SPACE(1)    PICTURE "@!"   //Certificado de Propriedade
	@ li, 080 PSAY _xUF        PICTURE "@!"   // UF Transp.
	
	li:=li+13
	
EndIf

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
		@ nLin, xCol PSAY xNUM_DUPLIC+"-"+xPARC_DUP[BB]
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
