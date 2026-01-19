#INCLUDE "PROTHEUS.CH"
/*/
A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
A+A+AsA„A„A„A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A„A
A+A+AFunAiAzo    A IBAKDXCTB A Autor A Cesar Motta Mussi    A Data A 17.05.99 AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„AA„A„A„A„A„A„A„AA„A„A„A„A„A„A„A„A„A
A+A+ADescriAiAzo A Kardex Contabil                                            AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+ASintaxe   A INREL18                                                      AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+APar’metrosA                                                              AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+A Uso      A Ibasa                                                        AA+A+
A+A+AA„A„A„A„A„A„A„A„A„A„AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
AYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYA
/*/
//*AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
//*A Incluido as perguntas no dicionario do advanced              A
//*AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A


USER FUNCTION IBAKDXCTB()

	//**************************************************************************
	//*
	//* ZERA TOTALIZADORES
	//*
	Private TId_fisfin := {}
	Private TAc_fisfin := {}
	Private TId_contab := {}
	Private TAc_contab := {}

	//*************************************************************************
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Define Variaveis                                                               A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	Private CbTxt     :=""
	Private CbCont    :=""
	Private cabec1    :=""
	Private cabec2    :=""
	Private wnrel     :=""
	Private titulo    := "KARDEX CONTABIL "
	Private cDesc1    := "Este programa ira emitir o Kardex com as movimentacoes fisicas"
	Private cDesc2    := "financeiras e CONTABEIS dos produtos p/o fechamento do estoque"
	Private cDesc3    := "com a contabilidade (Diferenca do Balancete x Inv.Mod.7)"
	Private tamanho   := "G"
	Private limite    := 132
	Private cString   := "CT2"
	Private lContinua := .T.
	Private aOrd      := {}

	Private aReturn   := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	Private nomeprog  :="INREL18"
	Private aLinha    := { }
	Private nLastKey  := 0
	Private cPerg     :="INRE18"
	Private	nLin      := 55

	//---------------------------------------------------------------------------
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Verifica as perguntas selecionadas                           A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	pergunte("INRE18",.F.)
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Variaveis utilizadas para parametros                         A
	//A mv_par01            // Do Produto                            A
	//A mv_par02            // Ate o Produto                         A
	//A mv_par03            // Ordem                                 A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Envia controle para a funcao SETPRINT                        A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	wnrel:="INREL18"

	dbSelectArea("CT2")
	wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho)

	If nLastKey == 27
		dbSetFilter()
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey==27
		dbSetFilter()
		Return
	Endif

	Do Case
		Case MV_PAR03 == 1
		clinhas := 55
		Case MV_PAR03 == 2
		clinhas := 72
		Case MV_PAR03 == 3
		clinhas := 88
	ENDCASE

	RptStatus({|| U_CR08Imp(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
A+A+AsA„A„A„A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A„A
A+A+AFunAiA|o    A CR08Imp  A Autor A Cesar Motta Mussi     A Data A 17.05.99 AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„AA„A„A„A„A„A„A„AA„A„A„A„A„A„A„A„A„A
A+A+ADescriAiA|o A Chamada do Relatorio                                       AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+A Uso      A Ibasa                                                        AA+A+
A+A+AA„A„A„A„A„A„A„A„A„A„AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
AYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYA
/*/

User Function CR08Imp(Cabec1,Cabec2,Titulo,nLin)

	Local CbTxt:=""
	Local CbCont:=""
	Local cabec1:=""
	Local cabec2:=""
	Local titulo := "KARDEX CONTABIL "
	Local cDesc1 := "Este programa ira emitir o Kardex com as movimentacoes fisicas"
	Local cDesc2 := "financeiras e CONTABEIS dos produtos p/o fechamento do estoque"
	Local cDesc3 := "com a contabilidade (Diferenca do Balancete x Inv.Mod.7)"
	Local tamanho:= "M"
	Local limite := 132
	Local lContinua := .T.
	Local cPedant:=""
	Local cTrab:=""
	Local cDescOrdem:=""
	Local lFirst:=".T."
	Local lImp := .F.
	Local aOrd   := {}
	Local aCampos:={}
	Local aTam   :={}
	Local cTipo  := ""

	Local nPos := 0
	Local xPos := 0
	Local Lim_Ctb := 0
	Local nTipo:= 15
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Variaveis utilizadas para Impressao do Cabecalho e Rodape    A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	Local li       := 80
	cbtxt    := SPACE(10)
	cbcont   := 0
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Monta o cabelho do relatorio                                 A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	cabec1 := " "
	cabec2 := " "
	Private m_pag    := 1
	Private vcabec1 := "************************* Fisico / Financeiro *************************** ************************ Contabilidade ************************"
	Private vcabec2 := "--Data---- TES CF- ------OF----- --Docum/Ser-- Lc E/S ---Qtde.--- ----Custo(R$)--- ---Vlr.Ctbil.--- --Cta.Deb.--- ---Cta.Cred.--- ----Historico----"
	
	Private oTempTable 

	//                  DD/MM/AA 999 999 999999.99.999 XXXXXX-XXX XX XXX 9.999.999 999.999.999,99 999.999.999,99 XXXXXXXXXXXXXX XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXX"
	//                  012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//                            1         2         3         4         5         6         7         8         9        10        11        12        13

	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Define array para arquivo de trabalho                        A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	aTam:=TamSX3("B2_COD")
	AADD(aCampos,{ "TB_ALIAS" ,"C", 3     , 0     } )
	AADD(aCampos,{ "TB_COD"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_DTDIGIT")
	AADD(aCampos,{ "TB_DATA" ,"D",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_TES")
	AADD(aCampos,{ "TB_TES" ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_CF")
	AADD(aCampos,{ "TB_CF" ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_OP")
	AADD(aCampos,{ "TB_OF"  ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_DOC")
	AADD(aCampos,{ "TB_DOC"  ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_SERIE")
	AADD(aCampos,{ "TB_SERIE"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_LOCAL")
	AADD(aCampos,{ "TB_LOCAL"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_TP")
	AADD(aCampos,{ "TB_TIPO"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D3_QUANT")
	AADD(aCampos,{ "TB_QUANT"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_CUSTO")
	AADD(aCampos,{ "TB_VLRTOT"   ,"N",aTam[1],aTam[2] } )
	AADD(aCampos,{ "TB_VALORF"   ,"N",aTam[1],aTam[2] } )
	AADD(aCampos,{ "TB_VALORC"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("CT2_DEBITO")
	AADD(aCampos,{ "TB_CTAD"   ,"C",aTam[1],aTam[2] } )
	AADD(aCampos,{ "TB_CTAC"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("CT2_HIST")
	AADD(aCampos,{ "TB_HIST"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("CTL_KEY")
	AADD(aCampos,{ "TB_CTLK"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("CT2_KEY")
	AADD(aCampos,{ "TB_CTL2"   ,"C",aTam[1],aTam[2] } )

	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Monta arquivo de trabalho para emitir o relatorio            A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	
	oTempTable := FWTemporaryTable():New( "IBASTB", aCampos ) //-> Objeto FWTemporaryTable
	oTempTable:Create()

	IndRegua("IBASTB",cTrab,"TB_COD+DTOS(TB_DATA)",,,"Selecionando Registros...")
	SetRegua(7)
	
	//Atualiza dados do SD1
	dbSelectArea("SD1")
	dbSetOrder(6)
	Dbseek(xFilial("SD1")+DTOS(mv_par04))          // Procura a Data Inicial
	IncRegua("Atualizando Movimentos de Entrada - SD1")
	IF EOF()
		mvpar04 := mv_par04 + 1
		Dbseek(xFilial("SD1")+DTOS(mvpar04))          // Procura a Data Inicial
		DO WHILE EOF() .and. mvpar04 <= mv_par05
			mvpar04 := mvpar04 + 1
			Dbseek(xFilial("SD1")+DTOS(mvpar04))          // Procura a Data Inicial
		ENDDO
	ENDIF

	*********************************************
	*Monta o Loop Principal para gravacao do IBASTB
	*********************************************
	DO WHILE ! EOF() .and. D1_DTDIGIT <= mv_par05
		IF D1_COD >= MV_PAR01 .AND. D1_COD <= MV_PAR02 
			wtbalias  := "SD1"
			wtbcod    := D1_COD
			wtbdata   := D1_DTDIGIT
			wtbtes    := D1_TES
			wtbcf     := D1_CF
			wtbof     := D1_OP
			wtbdoc    := D1_DOC
			wtbserie  := D1_SERIE
			wtblocal  := D1_LOCAL
			wtbtipo   := IF(VAL(D1_TES) < 500,"E","S")
			wtbquant  := D1_QUANT
			wtbvlrtot := D1_TOTAL
			wtbvalorf := D1_CUSTO
			wtbvalorc := 0
			wtbctad   := SPACE(1)
			wtbctac   := SPACE(1)
			wtbhist   := SPACE(1)
			wtbkeyl   := SPACE(1)
			wtbkey2   := SPACE(1)
	
			DbSelectArea("SF4")
			DbSeek(xfilial("SF4")+wtbtes)
			IF SF4->F4_ESTOQUE == "S"
				GRAVA()
			ENDIF
		ENDIF
		dBSelectArea("SD1")
		DbSkip()
		IF EOF()
			EXIT
		ENDIF
	ENDDO
	*
	* Fim da atualizacao de Dados do SD1
	*
	****************************************************************************
	*
	* Atualiza dados do SD2
	*
	IncRegua("Atualizando Movimentos de Saida - SD2")
	dbSelectArea("SD2")
	//SetRegua(5000)            // Total de Elementos da regua
	dbSetOrder(5)
	Dbseek(xFilial("SD2")+DTOS(mv_par04))          // Procura a Data Inicial

	IF EOF()
		mvpar04 := mv_par04 +1
		Dbseek(xFilial("SD2")+DTOS(mvpar04))          // Procura a Data Inicial
		DO WHILE EOF() .and. mvpar04 <= mv_par05
			mvpar04 := mvpar04 +1
			Dbseek(xFilial("SD2")+DTOS(mvpar04))          // Procura a Data Inicial
		ENDDO
	ENDIF
	*********************************************
	*Monta o Loop Principal para gravacao do IBASTB
	*********************************************
	DO WHILE ! EOF() .and. D2_EMISSAO <= mv_par05

		IF D2_COD >= MV_PAR01 .AND. D2_COD <= MV_PAR02 
			wtbalias  := "SD2"
			wtbcod    := D2_COD
			wtbdata   := D2_EMISSAO
			wtbtes    := D2_TES
			wtbcf     := D2_CF
			wtbof     := SPACE(1)
			wtbdoc    := D2_DOC
			wtbserie  := D2_SERIE
			wtblocal  := D2_LOCAL
			wtbtipo   := IF(VAL(D2_TES) < 500,"E","S")
			wtbquant  := D2_QUANT
			wtbvlrtot := D2_TOTAL
			wtbvalorf := D2_CUSTO1
			wtbvalorc := 0
			wtbctad   := SPACE(1)
			wtbctac   := SPACE(1)
			wtbhist   := SPACE(1)
			wtbkeyl   := SPACE(1)
			wtbkey2   := SPACE(1)
	
			DbSelectArea("SF4")
			DbSeek(xfilial()+wtbtes)
			IF SF4->F4_ESTOQUE == "S"
				GRAVA()
			ENDIF
		ENDIF
		dBSelectArea("SD2")
		DbSkip()
		IF EOF()
			EXIT
		ENDIF
	ENDDO
	*
	* Fim da atualizacao de Dados do SD2
	*
	****************************************************************************
	*
	*
	IncRegua("Atualizando Movimentos Internos - SD3")
	dbSelectArea("SD3")
	dbSetOrder(6)
	Dbseek(xFilial("SD3")+DTOS(mv_par04))          // Procura a Data Inicial
	IF EOF()
		mvpar04 := mv_par04 +1
		Dbseek(xFilial("SD3")+DTOS(mvpar04))          // Procura a Data Inicial
		DO WHILE EOF() .and. mvpar04 <= mv_par05
			mvpar04 := mvpar04 +1
			Dbseek(xFilial("SD3")+DTOS(mvpar04))          // Procura a Data Inicial
		ENDDO
	ENDIF

	*********************************************
	*Monta o Loop Principal para gravacao do IBASTB
	*********************************************
	DO WHILE ! EOF() .and. D3_EMISSAO <= mv_par05
		IF D3_COD >= MV_PAR01 .AND. D3_COD <= MV_PAR02 
			wtbalias  := "SD3"
			wtbcod    := D3_COD
			wtbdata   := D3_EMISSAO
			wtbtes    := D3_TM
			wtbcf     := D3_CF
			wtbof     := D3_OP
			wtbdoc    := D3_DOC
			wtbserie  := SPACE(1)
			wtblocal  := D3_LOCAL
			wtbtipo   := IF(VAL(D3_TM) < 500,"E","S")
			wtbquant  := D3_QUANT
			wtbvlrtot := D3_CUSTO1
			wtbvalorf := D3_CUSTO1
			wtbvalorc := 0
			wtbctad   := SPACE(1)
			wtbctac   := SPACE(1)
			wtbhist   := SPACE(1)
			wtbkeyl   := SPACE(1)
			wtbkey2   := SPACE(1)
	
			IF D3_ESTORNO <> "S"
				GRAVA()
			EndIf
        ENDIF
		dBSelectArea("SD3")
		DbSkip()
		IF EOF()
			EXIT
		ENDIF
		//Incregua()
	ENDDO
	*
	* Fim da atualizacao de Dados do SD3
	*
	****************************************************************************
	*
	* Atualiza dados do CT2
	*
	IncRegua("Atualizando Movimentos Contabeis - CT2")
	dbSelectArea("CT2")
	//SetRegua(5000)            // Total de Elementos da regua
	dbSetOrder(1)
	Dbseek(xFilial("CT2")+DTOS(mv_par04))          // Procura a Data Inicial
	IF EOF()
		mvpar04 := mv_par04 +1
		Dbseek(xFilial("CT2")+DTOS(mvpar04))          // Procura a Data Inicial
		DO WHILE EOF() .and. mvpar04 <= mv_par05
			mvpar04 := mvpar04 +1
			Dbseek(xFilial("CT2")+DTOS(mvpar04))          // Procura a Data Inicial
		ENDDO
	ENDIF
	*********************************************
	*Monta o Loop Principal para gravacao do IBASTB
	*********************************************
	DO WHILE ! EOF() .and. CT2_DATA <= Lastday(mv_par05)

		*************************************************************************
		* SOMENTE QUANDO MOVIMENTA NO MINIMO UMA CONTA DE ESTOQUE
		*
		IF LEFT(CT2_CREDIT,3) == "115" .OR. LEFT(CT2_DEBITO,3) == "115" //.OR. LEFT(CT2_CREDIT,1) == "5" .OR. LEFT(CT2_DEBITO,1) == "5"
			* ok ! VAI PROCESSAR
		ELSE
			DBSKIP()
			LOOP
		ENDIF
		*
		* Montagem para o CT2
		*
		*********************
		DbSelectArea("CTL")
		DbSetOrder(1)
		DbSeek(xFilial("CTL")+CT2->CT2_LP)

		cAlias	:= CTL->CTL_ALIAS
		nOrder	:= VAL(CTL->CTL_ORDER)
		cCTLKey  := CTL->CTL_KEY

		DbSelectArea("CT2")
		cCT2Key  := CT2->CT2_KEY

		// Busco o Alias e Posiciono
		IF !empty(cCT2Key) .and. cAlias $ "SD1|SD2|SD3"
			DbSelectArea(cAlias)
			DbSetOrder(nOrder)
			DbSeek(cCT2Key)
			wtbAlias  := "CT2"
			wtbof     := "Lote "+CT2->CT2_LOTE
			wtbdoc    := CT2->CT2_DOC
			wtbvalorc := CT2->CT2_VALOR
			wtbctad   := CT2->CT2_DEBITO
			wtbctac   := CT2->CT2_CREDIT
			wtbhist   := CT2->CT2_HIST
			wtbtes    := SPACE(1)
			wtbcf     := SPACE(1)
			wtbserie  := SPACE(1)
			wtblocal  := SPACE(1)
			wtbtipo   := SPACE(1)
			wtbquant  := 0
			wtbvlrtot := 0
			wtbvalorf := 0
			wtbkeyl   := cCTLKey
			wtbkey2   := cCT2Key

			wtbMovEst := ""

			If Found()
				If cAlias == "SD1"
					wtbdoc    := D1_DOC
					wtbserie  := D1_SERIE
					wtbcod    := D1_COD
					wtbdata   := D1_DTDIGIT
					wtbtes    := D1_TES
					wtbMovEst := Posicione("SF4",1,xfilial("SF4")+wtbtes,"F4_ESTOQUE")
				ElseIf cAlias == "SD2"
					wtbdoc    := D2_DOC
					wtbserie  := D2_SERIE
					wtbcod    := D2_COD
					wtbdata   := D2_EMISSAO
					wtbtes    := D2_TES
					wtbMovEst := Posicione("SF4",1,xfilial("SF4")+wtbtes,"F4_ESTOQUE")
				ElseIf cAlias == "SD3"
					wtbdoc    := D3_DOC
					wtbcod    := D3_COD
					wtbdata   := D3_EMISSAO
					wtbtes    := D3_TM
					wtbMovEst := "S"
				Endif

				IF wtbdata >= mv_par04 .and. wtbdata <= mv_par05 .and. wtbMovEst == "S" .and. wtbcod >= MV_PAR01 .and. wtbcod <= MV_PAR02
					GRAVA()
				ENDIF
			Endif
		Endif

		dBSelectArea("CT2")
		DbSkip()
		IF EOF()
			EXIT
		ENDIF

	ENDDO
	*
	* Fim da atualizacao de Dados do CT2
	*
	****************************************************************************
	*
	* IMPRESSAO DO RELATORIO
	*

	DbselectArea("IBASTB")
	DbGoTop()

	IncRegua()

	CABEC(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	@PROW()+1,000 PSAY repl("-",130)

	Do While !Eof()
		**************************************************************************
		*
		* ZERA ACUMULADORES
		*
		Id_fisfin := {}
		Ac_fisfin := {}
		Id_contab := {}
		Ac_contab := {}
		*
		*************************************************************************
		mcod := TB_COD

		DbSelectArea("SB1")
		DbSeek(xfilial("SB1")+IBASTB->TB_COD)
		IF !empty(mv_par06)
			IF SB1->B1_TIPO # mv_par06
				DbSelectArea("IBASTB")
				Do While mcod == TB_COD
					dbskip()
				Enddo
				Loop
			ENDIF
		ENDIF
		mdesc1 := SUBSTR(B1_DESC,1,100)
		@prow()+1,000 PSAY mcod + "-" + ALLTRIM(mdesc1)+" / "+SB1->B1_TIPO

		@PROW()+1,000 PSAY VCABEC1
		@PROW()+1,000 PSAY VCABEC2

		DbSelectArea("IBASTB")
		Do While mcod == TB_COD

			DbSelectArea("IBASTB")
			@PROW()+1,000 PSAY TB_DATA             Picture "@D"
			@PROW()  ,011 PSAY TB_TES              Picture "@X"
			@PROW()  ,015 PSAY TB_CF               Picture "@X"
			@PROW()  ,019 PSAY TB_OF               Picture "@X"
			@PROW()  ,033 PSAY TB_DOC+"/"+TB_SERIE Picture "@X"
			@PROW()  ,048 PSAY TB_LOCAL            Picture "XX"
			@PROW()  ,051 PSAY TB_TIPO             Picture "@X"
			@PROW()  ,055 PSAY TB_QUANT            Picture "@E 99,999.99"
			@PROW()  ,069 PSAY TB_VALORF           Picture "@E 9,999,999.99"
			@PROW()  ,086 PSAY TB_VALORC           Picture "@E 9,999,999.99"
			@PROW()  ,100 PSAY TB_CTAD             Picture "@X"
			@PROW()  ,115 PSAY TB_CTAC             Picture "@X"
			@PROW()  ,130 PSAY SUBSTR(TB_HIST,1,30)           Picture "@X"
			**********************************************************************
			*
			* Alimenta acumuladores
			*
			IF ABS(TB_VALORF) > 0
				npos := ASCAN(Id_fisfin,TB_TIPO)
				IF npos <= 0
					AADD(Id_fisfin,TB_TIPO)
					AADD(Ac_fisfin,TB_VALORF)
				ELSE
					Ac_fisfin[npos] := Ac_fisfin[npos] + TB_VALORF
				ENDIF
			ENDIF
			IF ABS(TB_VALORC) > 0
				IF !EMPTY(TB_CTAD)
					xpos := ASCAN(Id_contab,TB_CTAD+"D")
					IF xpos <= 0
						AADD(Id_contab,TB_CTAD+"D")
						AADD(Ac_contab,TB_VALORC)
					ELSE
						Ac_contab[xpos] := Ac_contab[xpos] + TB_VALORC
					ENDIF
				ENDIF
				IF !EMPTY(TB_CTAC)
					ypos := ASCAN(Id_contab,TB_CTAC+"C")
					IF ypos <= 0
						AADD(Id_contab,TB_CTAC+"C")
						AADD(Ac_contab,TB_VALORC)
					ELSE
						Ac_contab[ypos] := Ac_contab[ypos] + TB_VALORC
					ENDIF
				ENDIF
			ENDIF
			**********************************************************************
			*
			* Alimenta Totalizadores
			*
			IF ABS(TB_VALORF) > 0
				npos := ASCAN(TId_fisfin,TB_TIPO+SB1->B1_TIPO)
				IF npos <= 0
					AADD(TId_fisfin,TB_TIPO+SB1->B1_TIPO)
					AADD(TAc_fisfin,TB_VALORF)
				ELSE
					TAc_fisfin[npos] := TAc_fisfin[npos] + TB_VALORF
				ENDIF
			ENDIF
			IF ABS(TB_VALORC) > 0
				IF !EMPTY(TB_CTAD)
					xpos := ASCAN(TId_contab,TB_CTAD+"D")
					IF xpos <= 0
						AADD(TId_contab,TB_CTAD+"D")
						AADD(TAc_contab,TB_VALORC)
					ELSE
						TAc_contab[xpos] := TAc_contab[xpos] + TB_VALORC
					ENDIF
				ENDIF
				IF !EMPTY(TB_CTAC)
					ypos := ASCAN(TId_contab,TB_CTAC+"C")
					IF ypos <= 0
						AADD(TId_contab,TB_CTAC+"C")
						AADD(TAc_contab,TB_VALORC)
					ELSE
						TAc_contab[ypos] := TAc_contab[ypos] + TB_VALORC
					ENDIF
				ENDIF
			ENDIF
			***********************************************
			DbselectArea("IBASTB")
			OLD_DATA := TB_DATA
			Dbskip()
			//Incregua()

			IF OLD_DATA <> TB_DATA .or. mcod <> TB_COD
				*******************************************************************
				* Imprime ACUMULADORES
				*******************************************************************
				Lim_Ctb := LEN(Id_contab)
				FOR npos := 1 to LEN(Id_fisfin)
					@prow()+1,030 PSAY Id_fisfin[npos] Picture "XXX"
					@prow()  ,035 PSAY Ac_fisfin[npos] Picture "@E 9,999,999.99"
					IF npos <= Lim_Ctb
						DbSelectArea("CT1")
						DbSetOrder(1)
						DbSeek(xfilial("CT1")+substr(Id_contab[npos],1,15))
						@prow(),050 PSAY Id_contab[npos] Picture "@X"
						@prow(),072 PSAY Ac_contab[npos] Picture "@E 9,999,999.99"
						@PROW(),088 PSAY CT1->CT1_DESC01 PICTURE "@X"
					ENDIF
				NEXT npos
				FOR xpos := npos to Lim_Ctb
					DbSelectArea("CT1")
					DbSetOrder(1)
					DbSeek(xfilial("CT1")+substr(Id_contab[xpos],1,15))
					@prow()+1,050 PSAY Id_contab[xpos] Picture "@X"
					@prow()  ,072 PSAY Ac_contab[xpos] Picture "@E 9,999,999.99"
					@PROW()  ,088 PSAY CT1->CT1_DESC01 PICTURE "@X"
				NEXT xpos
				@PROW()+1,000 PSAY repl("=",130)
				**************************************************************
				**************************************************************
				*
				* ZERA ACUMULADORES
				*
				Id_fisfin := {}
				Ac_fisfin := {}
				Id_contab := {}
				Ac_contab := {}
				*
				*************************************************************
				DbSelectArea("IBASTB")
			ENDIF

			IF PROW() >= clinhas
				Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				@PROW()+1,000 PSAY VCABEC1
				@PROW()+1,000 PSAY VCABEC2
			ENDIF
		Enddo
		If prow() >= clinhas
			Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			LOOP
		Endif
		*******************************************************************
		* Imprime ACUMULADORES
		*******************************************************************
		Lim_Ctb := LEN(Id_contab)
		FOR npos := 1 to LEN(Id_fisfin)
			@prow()+1,030 PSAY Id_fisfin[npos] Picture "XXX"
			@prow()  ,035 PSAY Ac_fisfin[npos] Picture "@E 9,999,999.99"
			IF npos <= Lim_Ctb
				DbSelectArea("CT1")
				DbSetOrder(1)
				DbSeek(xfilial("CT1")+substr(Id_contab[npos],1,15))
				@prow(),050 PSAY Id_contab[npos] Picture "@X"
				@prow(),072 PSAY Ac_contab[npos] Picture "@E 9,999,999.99"
				@PROW(),088 PSAY CT1->CT1_DESC01 PICTURE "@X"
			ENDIF
		NEXT npos
		FOR xpos := npos to Lim_Ctb
			DbSelectArea("CT1")
			DbSetOrder(1)
			DbSeek(xfilial("CT1")+substr(Id_contab[xpos],1,15))
			@prow()+1,050 PSAY Id_contab[xpos] Picture "@X"
			@prow()  ,072 PSAY Ac_contab[xpos] Picture "@E 9,999,999.99"
			@PROW()  ,088 PSAY CT1->CT1_DESC01 PICTURE "@X"
		NEXT xpos
		@PROW()+1,000 PSAY repl("=",130)
		**************************************************************
		IF PROW() >= clinhas
			Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			@PROW()+1,000 PSAY VCABEC1
			@PROW()+1,000 PSAY VCABEC2
		ENDIF
		DbselectArea("IBASTB")
	Enddo
	IncRegua()
	*******************************************************************
	* Imprime ACUMULADORES
	*******************************************************************
	Lim_Ctb := LEN(TId_contab)
	FOR npos := 1 to LEN(TId_fisfin)
		@prow()+1,025 PSAY TId_fisfin[npos] Picture "@X"
		@prow()  ,034 PSAY TAc_fisfin[npos] Picture "@E 9,999,999.99"
		IF npos <= Lim_Ctb
			DbSelectArea("CT1")
			DbSetOrder(1)
			DbSeek(xfilial("CT1")+substr(TId_contab[npos],1,15))
			@prow(),051 PSAY TId_contab[npos] Picture "@X"
			@prow(),072 PSAY TAc_contab[npos] Picture "@E 9,999,999.99"
			@PROW(),088 PSAY CT1->CT1_DESC01 PICTURE "@X"
		ENDIF
	NEXT npos
	FOR xpos := npos to Lim_Ctb
		DbSelectArea("CT1")
		DbSetOrder(1)
		DbSeek(xfilial("CT1")+substr(TId_contab[xpos],1,15))
		@prow()+1,051 PSAY TId_contab[xpos] Picture "@X"
		@prow()  ,072 PSAY TAc_contab[xpos] Picture "@E 9,999,999.99"
		@PROW()  ,088 PSAY CT1->CT1_DESC01 PICTURE "@X"
	NEXT xpos
	@PROW()+1,000 PSAY repl("=",130)
	**************************************************************

	roda(cbcont,cbtxt,Tamanho)

	IF mv_par07 == 1
		//If ! ApOleClient( 'MsExcel' )
		//	MsgStop('MsExcel nA£o instalado!')
		//Else
		ExpExcel( cTrab )
		//EndIf

	Endif

	fErase(cTrab+".DBF")
	fErase(cTrab+OrdBagExt())

	dbSelectArea("IBASTB")
	dBCLOSEAREA()

	set device to screen
	If aReturn[5] == 1
		Set Printer To
		dbCommitAll()
		ourspool(wnrel)
	Endif

	MS_FLUSH()
	*****************************************************************************
STATIC FUNCTION GRAVA
	*
	* GRAVA OS DADOS NO IBASTB
	*
	*****************************************************************************
	DbSelectArea("IBASTB")
	IF (WTBVALORF+WTBVALORC) > 0

		_nMult := 1

		IF Alltrim(wtbctad) == "9000000006" .and. wtbAlias == "CT2"
			_nMult := -1
		ENDIF

		IF Alltrim(wtbctac) =="9000000006" .and. wtbAlias == "CT2"
			_nMult := 1
		ENDIF

		IF wtbAlias == "SD1" .or. wtbAlias == "SD2" ////////
			_nMult := -1
		ENDIF

		IF wtbAlias == "SD3" .and. Left(wtbcf,2) == "DE"  /////
			_nMult := -1
		ENDIF

		If wtbAlias == "CT2" .and. Left(wtbhist,10) == "REQ. P/ OP" /////
			_nMult := -1
		EndIf

		If wtbAlias == "CT2" .and. Left(wtbhist,7) == "REQ MOD" /////
			_nMult := -1
		EndIf

		If wtbAlias == "CT2" .and. Left(wtbhist,16) == "VLR REQ. CONSUMO" /////
			_nMult := -1
		EndIf

		IF LEFT(wtbcf,2) == "PR"
			_nMult := -1
		ENDIF

		IBASTB->(DBAppend(.f.))
			TB_ALIAS  := wtbAlias
			TB_COD    := wtbcod
			TB_DATA   := wtbdata
			TB_TES    := wtbtes
			TB_CF     := wtbcf
			TB_OF     := wtbof
			TB_DOC    := wtbdoc
			TB_SERIE  := wtbserie
			TB_LOCAL  := wtblocal
			TB_TIPO   := wtbtipo
			TB_QUANT  := wtbquant
			TB_VALORF := wtbvalorf * _nMult
			TB_VALORC := wtbvalorc * _nMult //
			TB_VLRTOT := wtbvlrtot
			TB_CTAD   := wtbctad
			TB_CTAC   := wtbctac
			TB_HIST   := wtbhist
			TB_CTLK   := wtbkeyl
			TB_CT2K   := wtbkey2
		IBASTB->(DBCommit())
		
	ENDIF
RETURN(.T.)





*********************uso para IBASD2CTB**************************************
STATIC FUNCTION GRAVA2()
*
* GRAVA OS DADOS NO IBASTB
*
*****************************************************************************
	DbSelectArea("IBASTB")
	IF (WTBVALORF+WTBVALORC) > 0

		_nMult := 1

		IF Alltrim(wtbctad) == "9000000006" .and. wtbAlias == "CT2"
			_nMult := -1
		ENDIF

		IF Alltrim(wtbctac) =="9000000006" .and. wtbAlias == "CT2"
			_nMult := 1
		ENDIF

		IF wtbAlias == "SD2" ////////
			_nMult := -1
		ENDIF

		IF LEFT(wtbcf,2) == "PR"
			_nMult := -1
		ENDIF

		IBASTB->(DBAppend(.f.))
			TB_ALIAS  := wtbAlias
			TB_COD    := wtbcod
			TB_DATA   := wtbdata
			TB_TES    := wtbtes
			TB_CF     := wtbcf
			TB_OF     := wtbof
			TB_DOC    := wtbdoc
			TB_SERIE  := wtbserie
			TB_LOCAL  := wtblocal
			TB_TIPO   := wtbtipo
			TB_QUANT  := wtbquant
			TB_VALORF := wtbvalorf * _nMult
			TB_VALORC := wtbvalorc * _nMult
			TB_VLRTOT := wtbvlrtot * _nMult
			TB_CTAD   := wtbctad
			TB_CTAC   := wtbctac
			TB_HIST   := wtbhist
			TB_CTLK   := wtbkeyl
			TB_CT2K   := wtbkey2
	
			TB_VALICM := wtbVicm * _nMult
			TB_VALIPI := wtbVipi * _nMult
			TB_VALIMP5:= wtbVpis * _nMult
			TB_VALIMP6:= wtbVcof * _nMult
			TB_ICMSRET:= wtbViret * _nMult
		IBASTB->(DBCommit())
	ENDIF
RETURN(.T.)


//



/*
A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
A+A+A‰AAAAAAAAAAA‘AAAAAAAAAAA‹AAAAAAAA‘AAAAAAAAAAAAAAAAAAAAA‹AAAAAAA‘AAAAAAAAAAAAAA
A+A+AºPrograma  A ExpExcel AºAutor  AMicrosiga           Aº Data A  06/16/16 AºA+A+
A+A+A0AAAAAAAAAAA˜AAAAAAAAAAAsAAAAAAAAAAAAAAAAAAAAAAAAAAAAAsAAAAAAAAAAAAAAAAAAAAA¹A
A+A+AºDesc.     A                                                            AºA+A+
A+A+Aº          A                                                            AºA+A+
A+A+A0AAAAAAAAAAA˜AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA¹A+A
A+A+AºUso       A Ibasa                                                      AºA+A+
A+A+AˆAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA¼A+A+
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
AYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYA
*/

Static Function ExpExcel( cArqBD )

	Local _aArea    := GetArea()

	DbSelectArea("IBASTB")

	cArqBD := cArqBd + ".CSV"

	Copy to &cArqBD VIA "DBFCDXADS"

	CPYS2T(GetSrvProfString("STARTPATH", "")+cArqBD,AllTrim(GetTempPath()),.T.)
	cArqLocal := AllTrim(GetTempPath()) + cArqBD

	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open(cArqLocal)
	oExcelApp:SetVisible(.T.)

	RestArea(_aArea)

Return(.t.)

/*
A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
A+A+A‰AAAAAAAAAAA‘AAAAAAAAAAA‹AAAAAAAA‘AAAAAAAAAAAAAAAAAAAAA‹AAAAAAA‘AAAAAAAAAAAAAA
A+A+AºPrograma  AIBASD2CTB AºAutor  AMicrosiga           Aº Data A  06/15/16 AºA+A+
A+A+A0AAAAAAAAAAA˜AAAAAAAAAAAsAAAAAAAAAAAAAAAAAAAAAAAAAAAAAsAAAAAAAAAAAAAAAAAAAAA¹A
A+A+AºDesc.     A                                                            AºA+A+
A+A+Aº          A                                                            AºA+A+
A+A+A0AAAAAAAAAAA˜AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA¹A+A
A+A+AºUso       A Ibasa                                                      AºA+A+
A+A+AˆAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA¼A+A+
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
AYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYA
*/

USER FUNCTION IBASD2CTB()

	//**************************************************************************
	//*
	//* ZERA TOTALIZADORES
	//*
	Private TId_fisfin := {}
	Private TAc_fisfin := {}
	Private TId_contab := {}
	Private TAc_contab := {}

	//*************************************************************************
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Define Variaveis                                             A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	Private CbTxt:=""
	Private CbCont:=""
	Private cabec1:=""
	Private cabec2:=""
	Private wnrel:=""
	Private titulo := "SAIDAS(SD2) x CONTABIL "
	Private cDesc1 := "Este programa ira emitir o Kardex com as movimentacoes fisicas"
	Private cDesc2 := "financeiras e CONTABEIS dos produtos p/o fechamento do estoque"
	Private cDesc3 := "com a contabilidade (Diferenca do Balancete x Inv.Mod.7)"
	Private tamanho:= "G"
	Private limite := 132
	Private cString:= "CT2"
	Private lContinua := .T.
	Private aOrd   := {}

	Private aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	Private nomeprog:="INREL18"
	Private aLinha  := { }
	Private nLastKey := 0
	Private cPerg   :="INRE18"
	Private nLin   := 55

	//---------------------------------------------------------------------------

	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Verifica as perguntas selecionadas                           A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	pergunte("INRE18",.F.)
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Variaveis utilizadas para parametros                         A
	//A mv_par01            // Do Produto                            A
	//A mv_par02            // Ate o Produto                         A
	//A mv_par03            // Ordem                                 A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Envia controle para a funcao SETPRINT                        A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	wnrel:="INREL18"

	dbSelectArea("CT2")
	wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho)

	If nLastKey == 27
		dbSetFilter()
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey==27
		dbSetFilter()
		Return
	Endif

	Do Case
		Case MV_PAR03 == 1
		clinhas := 55
		Case MV_PAR03 == 2
		clinhas := 72
		Case MV_PAR03 == 3
		clinhas := 88
	ENDCASE

	RptStatus({|| U_CRSD2Imp(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
A+A+AsA„A„A„A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A‚A„A„A„A„A„A„A„A„A
A+A+AFunAiA|o    A CRSD2Imp  A Autor A Cesar Motta Mussi     A Data A 17.05.99 AA+A
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„AA„A„A„A„A„A„A„AA„A„A„A„A„A„A„A„A„A
A+A+ADescriAiA|o A Chamada do Relatorio                                       AA+A+
A+A+AƒA„A„A„A„A„A„A„A„A„A„A…A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+A Uso      A INREL08                                                      AA+A+
A+A+AA„A„A„A„A„A„A„A„A„A„AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A+A
AYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYAYA
/*/

User Function CRSD2Imp

	Local CbTxt:=""
	Local CbCont:=""
	Local cabec1:=""
	Local cabec2:=""
	Local titulo := "SAIDAS(SD2) x CONTABIL "
	Local cDesc1 := "Este programa ira emitir o Kardex com as movimentacoes fisicas"
	Local cDesc2 := "financeiras e CONTABEIS dos produtos p/o fechamento do estoque"
	Local cDesc3 := "com a contabilidade (Diferenca do Balancete x Inv.Mod.7)"
	Local tamanho:= "M"
	Local limite := 132
	Local lContinua := .T.
	Local cPedant:=""
	Local cTrab:=""
	Local cDescOrdem:=""
	Local lFirst:=".T."
	Local lImp := .F.
	Local aOrd   := {}
	Local aCampos:={}
	Local aTam   :={}
	Local cTipo  := ""

	Local nPos := 0
	Local xPos := 0
	Local Lim_Ctb := 0
	Local nTipo:= 15
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Variaveis utilizadas para Impressao do Cabecalho e Rodape    A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	Local li       := 80
	cbtxt    := SPACE(10)
	cbcont   := 0
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Monta o cabelho do relatorio                                 A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	cabec1 := " "
	cabec2 := " "
	Private m_pag    := 1
	Private vcabec1 := "************************* Fisico / Financeiro *************************** ************************ Contabilidade ************************"
	Private vcabec2 := "TES CF- ------OF----- Produto/Descricao------- Lc E/S --Qtde.-- --Vlr Doc(R$)- --Custo(R$)--- --Vlr.Ctbil.-- ---Cta.Deb.--- --Cta.Cred.---- ----Historico----"
	//Private vcabec2 := "--Data-- TES CF- ------OF----- --Docum/Ser-- Lc E/S --Qtde.-- --Custo(R$)--- --Vlr.Ctbil.-- ---Cta.Deb.--- --Cta.Cred.---- ----Historico----"
	//                 DD/MM/AA  999 999 999999.99.999 XXXXXXXXX-XXX XX XXX 9.999.999 999.999.999,99 999.999.999,99 XXXXXXXXXXXXXX XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXX"
	//                 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//                           1         2         3         4         5         6         7         8         9        10        11        12        13
	
	Private oTempTable2
	
	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Define array para arquivo de trabalho                        A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	aTam:=TamSX3("B2_COD")
	AADD(aCampos,{ "TB_ALIAS" ,"C", 3     , 0     } )
	AADD(aCampos,{ "TB_COD"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_DTDIGIT")
	AADD(aCampos,{ "TB_DATA" ,"D",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_TES")
	AADD(aCampos,{ "TB_TES" ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_CF")
	AADD(aCampos,{ "TB_CF" ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_OP")
	AADD(aCampos,{ "TB_OF"  ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_DOC")
	AADD(aCampos,{ "TB_DOC"  ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_SERIE")
	AADD(aCampos,{ "TB_SERIE"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_LOCAL")
	AADD(aCampos,{ "TB_LOCAL"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_TP")
	AADD(aCampos,{ "TB_TIPO"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("D3_QUANT")
	AADD(aCampos,{ "TB_QUANT"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D2_VALICM")
	AADD(aCampos,{ "TB_VALICM"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D2_VALIPI")
	AADD(aCampos,{ "TB_VALIPI"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D2_VALIMP5")
	AADD(aCampos,{ "TB_VALIMP5"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D2_VALIMP6")
	AADD(aCampos,{ "TB_VALIMP6"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D2_ICMSRET")
	AADD(aCampos,{ "TB_ICMSRET"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("D1_CUSTO")
	AADD(aCampos,{ "TB_VLRTOT"   ,"N",aTam[1],aTam[2] } )
	AADD(aCampos,{ "TB_VALORF"   ,"N",aTam[1],aTam[2] } )
	AADD(aCampos,{ "TB_VALORC"   ,"N",aTam[1],aTam[2] } )

	aTam:=TamSX3("CT2_DEBITO")
	AADD(aCampos,{ "TB_CTAD"   ,"C",aTam[1],aTam[2] } )
	AADD(aCampos,{ "TB_CTAC"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("CT2_HIST")
	AADD(aCampos,{ "TB_HIST"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("CTL_KEY")
	AADD(aCampos,{ "TB_CTLK"   ,"C",aTam[1],aTam[2] } )

	aTam:=TamSX3("CT2_KEY")
	AADD(aCampos,{ "TB_CTL2"   ,"C",aTam[1],aTam[2] } )


	//AsA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„
	//A Monta arquivo de trabalho para emitir o relatorio            A
	//AA„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A„A
	
	oTempTable2 := FWTemporaryTable():New( "IBASTB", aCampos ) //-> Objeto FWTemporaryTable
	oTempTable2:Create()	
	
	IndRegua("IBASTB",cTrab,"DTOS(TB_DATA)+TB_DOC+TB_SERIE",,,"Selecionando Registros...")
	Setregua(7)
	*
	*
	*
	****************************************************************************
	*
	* Atualiza dados do SD2
	*
	IncRegua()
	dbSelectArea("SD2")
	dbSetOrder(5)
	Dbseek(xFilial("SD2")+DTOS(mv_par04))          // Procura a Data Inicial

	IF EOF()
		mvpar04 := mv_par04 +1
		Dbseek(xFilial("SD2")+DTOS(mvpar04))          // Procura a Data Inicial
		DO WHILE EOF() .and. mvpar04 <= mv_par05
			mvpar04 := mvpar04 +1
			Dbseek(xFilial("SD2")+DTOS(mvpar04))          // Procura a Data Inicial
		ENDDO
	ENDIF
	*********************************************
	*Monta o Loop Principal para gravacao do IBASTB
	*********************************************
	IncRegua()
	DO WHILE ! EOF() .and. D2_EMISSAO <= mv_par05

		wtbalias  := "SD2"
		wtbcod    := D2_COD
		wtbdata   := D2_EMISSAO
		wtbtes    := D2_TES
		wtbcf     := D2_CF
		wtbof     := SPACE(1)
		wtbdoc    := D2_DOC
		wtbserie  := D2_SERIE
		wtblocal  := D2_LOCAL
		wtbtipo   := IF(VAL(D2_TES) < 500,"E","S")
		wtbquant  := D2_QUANT

		//adicionado conforme solicitacao Karine -23/06/2016
		wtbVicm   := D2_VALICM
		wtbVipi   := D2_VALIPI
		wtbVpis   := D2_VALIMP5
		wtbVcof   := D2_VALIMP6
		wtbViret  := D2_ICMSRET

		wtbvlrtot := D2_TOTAL + D2_VALIPI + D2_ICMSRET
		wtbvalorf := D2_CUSTO1
		wtbvalorc := 0
		wtbctad   := SPACE(1)
		wtbctac   := SPACE(1)
		wtbhist   := SPACE(1)
		wtbkeyl   := SPACE(1)
		wtbkey2   := SPACE(1)

		DbSelectArea("SF4")
		DbSeek(xfilial()+wtbtes)
		GRAVA2()

		DbSelectArea("SD2")
		DbSkip()

		IF EOF()
			EXIT
		ENDIF

	ENDDO
	*
	* Fim da atualizacao de Dados do SD2
	*
	****************************************************************************
	****************************************************************************
	*
	* Atualiza dados do CT2
	*
	dbSelectArea("CT2")
	dbSetOrder(1)
	Dbseek(xFilial("CT2")+DTOS(mv_par04))          // Procura a Data Inicial
	IF EOF()
		mvpar04 := mv_par04 +1
		Dbseek(xFilial("CT2")+DTOS(mvpar04))          // Procura a Data Inicial
		DO WHILE EOF() .and. mvpar04 <= mv_par05
			mvpar04 := mvpar04 +1
			Dbseek(xFilial("CT2")+DTOS(mvpar04))          // Procura a Data Inicial
		ENDDO
	ENDIF
	*********************************************
	*Monta o Loop Principal para gravacao do IBSSTB
	*********************************************
	Incregua()
	DO WHILE ! EOF() .and. CT2_DATA <= Lastday(mv_par05)  // vai ate o ultimo dia do mAªs

		*************************************************************************
		* SOMENTE QUANDO LanA§amento CONTABIL A© relativo ao SD2
		*
		DbSelectArea("CTL")
		DbSetOrder(1)
		DbSeek(xFilial("CTL")+CT2->CT2_LP)

		IF eof() .or. CTL->CTL_ALIAS <> "SD2"
			DbSelectArea("CT2")
			DBSKIP()
			LOOP
		ENDIF
		*
		* Montagem para o CT2
		*
		*********************
		cAlias	:= CTL->CTL_ALIAS
		nOrder	:= VAL(CTL->CTL_ORDER)
		cCTLKey := CTL->CTL_KEY

		DbSelectArea("CT2")
		cCT2Key  := CT2->CT2_KEY

		// Busco o Alias e Posiciono
		IF !empty(cCT2Key)
			DbSelectArea(cAlias)
			DbSetOrder(nOrder)
			DbSeek(cCT2Key)
			wtbAlias  := "CT2"
			wtbof     := "Lote "+CT2->CT2_LOTE
			wtbdoc    := CT2->CT2_DOC
			wtbvalorc := CT2->CT2_VALOR
			wtbctad   := CT2->CT2_DEBITO
			wtbctac   := CT2->CT2_CREDIT
			wtbhist   := CT2->CT2_HIST
			wtbtes    := SPACE(1)
			wtbcf     := SPACE(1)
			wtbserie  := SPACE(1)
			wtblocal  := SPACE(1)
			wtbtipo   := SPACE(1)
			wtbquant  := 0

			//adicionado conforme solicitacao Karine -23/06/2016
			wtbVicm   := 0
			wtbVipi   := 0
			wtbVpis   := 0
			wtbVcof   := 0
			wtbViret  := 0

			wtbvalorf := 0
			wtbvlrtot := 0
			wtbkeyl   := cCTLKey
			wtbkey2   := cCT2Key

			If Found()
				wtbdoc    := D2_DOC
				wtbserie  := D2_SERIE
				wtbcod    := D2_COD
				wtbdata   := D2_EMISSAO
			Else
				wtbdata   := CTOD("  /  /  ")
			Endif
			IF wtbdata >= mv_par04 .and. wtbdata <= mv_par05
				GRAVA2()
			ENDIF

		Endif

		dBSelectArea("CT2")
		DbSkip()
		IF EOF()
			EXIT
		ENDIF
		//Incregua()
	ENDDO
	*
	* Fim da atualizacao de Dados do CT2
	*
	****************************************************************************
	*
	* IMPRESSAO DO RELATORIO
	*
	IncRegua()
	DbselectArea("IBASTB")
	DbGoTop()

	CABEC(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	@PROW()+1,000 PSAY repl("-",130)

	Do While !Eof()
		**************************************************************************
		*
		* ZERA ACUMULADORES
		*
		Id_fisfin := {}
		Ac_fisfin := {}
		Id_contab := {}
		Ac_contab := {}
		*
		*************************************************************************
		DbselectArea("IBASTB")
		mcod := DTOS(IBASTB->TB_DATA)+IBASTB->TB_DOC+IBASTB->TB_SERIE

		@prow()+1,000 PSAY "Documento"+IBASTB->TB_DOC+"/"+IBASTB->TB_SERIE+" Data: "+DTOC(IBASTB->TB_DATA)

		@PROW()+1,000 PSAY VCABEC1
		@PROW()+1,000 PSAY VCABEC2

		Do While mcod == DTOS(IBASTB->TB_DATA)+IBASTB->TB_DOC+IBASTB->TB_SERIE

			DbSelectArea("SB1")
			DbSeek(xfilial("SB1")+IBASTB->TB_COD)

			DbSelectArea("IBASTB")
			@PROW()+1,000 PSAY TB_TES              Picture "@X"
			@PROW()  ,004 PSAY TB_CF               Picture "@X"
			@PROW()  ,008 PSAY TB_OF               Picture "@X"
			@PROW()  ,021 PSAY ALLTRIM(TB_COD)+"/"+LEFT(SB1->B1_DESC,25-Len(Alltrim(TB_COD))) Picture "@X"
			@PROW()  ,048 PSAY TB_LOCAL            Picture "XX"
			@PROW()  ,051 PSAY TB_TIPO             Picture "@X"
			@PROW()  ,055 PSAY TB_QUANT            Picture "@E 999,999.999"
			@PROW()  ,065 PSAY TB_VLRTOT           Picture "@E 9,999,999.99"
			@PROW()  ,077 PSAY TB_VALORF           Picture "@E 9,999,999.99"
			@PROW()  ,089 PSAY TB_VALORC           Picture "@E 9,999,999.99"
			@PROW()  ,106 PSAY TB_CTAD             Picture "@X"
			@PROW()  ,121 PSAY TB_CTAC             Picture "@X"
			@PROW()  ,136 PSAY SUBSTR(TB_HIST,1,30)           Picture "@X"
			**********************************************************************
			*
			* Alimenta acumuladores
			*
			IF ABS(TB_VALORF) > 0
				npos := ASCAN(Id_fisfin,TB_TIPO)
				IF npos <= 0
					AADD(Id_fisfin,TB_TIPO)
					AADD(Ac_fisfin,TB_VALORF)
				ELSE
					Ac_fisfin[npos] := Ac_fisfin[npos] + TB_VALORF
				ENDIF
			ENDIF
			IF ABS(TB_VALORC) > 0
				IF !EMPTY(TB_CTAD)
					xpos := ASCAN(Id_contab,TB_CTAD+"D")
					IF xpos <= 0
						AADD(Id_contab,TB_CTAD+"D")
						AADD(Ac_contab,TB_VALORC)
					ELSE
						Ac_contab[xpos] := Ac_contab[xpos] + TB_VALORC
					ENDIF
				ENDIF
				IF !EMPTY(TB_CTAC)
					ypos := ASCAN(Id_contab,TB_CTAC+"C")
					IF ypos <= 0
						AADD(Id_contab,TB_CTAC+"C")
						AADD(Ac_contab,TB_VALORC)
					ELSE
						Ac_contab[ypos] := Ac_contab[ypos] + TB_VALORC
					ENDIF
				ENDIF
			ENDIF
			**********************************************************************
			*
			* Alimenta Totalizadores
			*
			IF ABS(TB_VALORF) > 0
				npos := ASCAN(TId_fisfin,TB_TIPO+SB1->B1_TIPO)
				IF npos <= 0
					AADD(TId_fisfin,TB_TIPO+SB1->B1_TIPO)
					AADD(TAc_fisfin,TB_VALORF)
				ELSE
					TAc_fisfin[npos] := TAc_fisfin[npos] + TB_VALORF
				ENDIF
			ENDIF
			IF ABS(TB_VALORC) > 0
				IF !EMPTY(TB_CTAD)
					xpos := ASCAN(TId_contab,TB_CTAD+"D")
					IF xpos <= 0
						AADD(TId_contab,TB_CTAD+"D")
						AADD(TAc_contab,TB_VALORC)
					ELSE
						TAc_contab[xpos] := TAc_contab[xpos] + TB_VALORC
					ENDIF
				ENDIF
				IF !EMPTY(TB_CTAC)
					ypos := ASCAN(TId_contab,TB_CTAC+"C")
					IF ypos <= 0
						AADD(TId_contab,TB_CTAC+"C")
						AADD(TAc_contab,TB_VALORC)
					ELSE
						TAc_contab[ypos] := TAc_contab[ypos] + TB_VALORC
					ENDIF
				ENDIF
			ENDIF
			***********************************************
			DbselectArea("IBASTB")
			Dbskip()
			//Incregua()

			/*IF OLD_DATA <> TB_DATA
			*******************************************************************
			* Imprime ACUMULADORES
			*******************************************************************
			Lim_Ctb := LEN(Id_contab)
			FOR npos := 1 to LEN(Id_fisfin)
			@prow()+1,030 PSAY Id_fisfin[npos] Picture "XXX"
			@prow()  ,034 PSAY Ac_fisfin[npos] Picture "@E 9,999,999.99"
			IF npos <= Lim_Ctb
			DbSelectArea("CT1")
			DbSetOrder(1)
			DbSeek(xfilial("CT1")+substr(Id_contab[npos],1,15))
			@prow(),050 PSAY Id_contab[npos] Picture "@X"
			@prow(),070 PSAY Ac_contab[npos] Picture "@E 9,999,999.99"
			@PROW(),085 PSAY CT1->CT1_DESC01 PICTURE "@X"
			ENDIF
			NEXT npos
			FOR xpos := npos to Lim_Ctb
			DbSelectArea("CT1")
			DbSetOrder(1)
			DbSeek(xfilial("CT1")+substr(Id_contab[xpos],1,15))
			@prow()+1,050 PSAY Id_contab[xpos] Picture "@X"
			@prow()  ,070 PSAY Ac_contab[xpos] Picture "@E 9,999,999.99"
			@PROW()  ,085 PSAY CT1->CT1_DESC01 PICTURE "@X"
			NEXT xpos
			@PROW()+1,000 PSAY repl("=",130)
			**************************************************************
			**************************************************************
			*
			* ZERA ACUMULADORES
			*
			Id_fisfin := {}
			Ac_fisfin := {}
			Id_contab := {}
			Ac_contab := {}
			*
			*************************************************************
			DbSelectArea("IBASTB")
			ENDIF
			*/
			IF PROW() >= clinhas
				Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				@PROW()+1,000 PSAY VCABEC1
				@PROW()+1,000 PSAY VCABEC2
			ENDIF
		Enddo
		If prow() >= clinhas
			Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			LOOP
		Endif
		*******************************************************************
		* Imprime ACUMULADORES
		*******************************************************************
		Lim_Ctb := LEN(Id_contab)
		FOR npos := 1 to LEN(Id_fisfin)
			@prow()+1,030 PSAY Id_fisfin[npos] Picture "XXX"
			@prow()  ,035 PSAY Ac_fisfin[npos] Picture "@E 9,999,999.99"
			IF npos <= Lim_Ctb
				DbSelectArea("CT1")
				DbSetOrder(1)
				DbSeek(xfilial("CT1")+substr(Id_contab[npos],1,15))
				@prow(),051 PSAY Id_contab[npos] Picture "@X"
				@prow(),072 PSAY Ac_contab[npos] Picture "@E 9,999,999.99"
				@PROW(),088 PSAY CT1->CT1_DESC01 PICTURE "@X"
			ENDIF
		NEXT npos
		FOR xpos := npos to Lim_Ctb
			DbSelectArea("CT1")
			DbSetOrder(1)
			DbSeek(xfilial("CT1")+substr(Id_contab[xpos],1,15))
			@prow()+1,051 PSAY Id_contab[xpos] Picture "@X"
			@prow()  ,072 PSAY Ac_contab[xpos] Picture "@E 9,999,999.99"
			@PROW()  ,088 PSAY CT1->CT1_DESC01 PICTURE "@X"
		NEXT xpos
		@PROW()+1,000 PSAY repl("=",130)
		**************************************************************
		IF PROW() >= clinhas
			Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			@PROW()+1,000 PSAY VCABEC1
			@PROW()+1,000 PSAY VCABEC2
		ENDIF
		DbselectArea("IBASTB")
	Enddo
	*******************************************************************
	* Imprime ACUMULADORES
	*******************************************************************
	Lim_Ctb := LEN(TId_contab)
	FOR npos := 1 to LEN(TId_fisfin)
		@prow()+1,025 PSAY TId_fisfin[npos] Picture "@X"
		@prow()  ,035 PSAY TAc_fisfin[npos] Picture "@E 9,999,999.99"
		IF npos <= Lim_Ctb
			DbSelectArea("CT1")
			DbSetOrder(1)
			DbSeek(xfilial("CT1")+substr(TId_contab[npos],1,15))
			@prow(),051 PSAY TId_contab[npos] Picture "@X"
			@prow(),072 PSAY TAc_contab[npos] Picture "@E 9,999,999.99"
			@PROW(),088 PSAY CT1->CT1_DESC01 PICTURE "@X"
		ENDIF
	NEXT npos
	FOR xpos := npos to Lim_Ctb
		DbSelectArea("CT1")
		DbSetOrder(1)
		DbSeek(xfilial("CT1")+substr(TId_contab[xpos],1,15))
		@prow()+1,051 PSAY TId_contab[xpos] Picture "@X"
		@prow()  ,072 PSAY TAc_contab[xpos] Picture "@E 9,999,999.99"
		@PROW()  ,088 PSAY CT1->CT1_DESC01 PICTURE "@X"
	NEXT xpos
	@PROW()+1,000 PSAY repl("=",130)
	**************************************************************

	roda(cbcont,cbtxt,Tamanho)

	//IF mv_par07 == 1
		//If ! ApOleClient( 'MsExcel' )
			//MsgStop('MsExcel nA£o instalado!')
		//Else
			ExpExcel( cTrab )
		//EndIf
	//Endif

	fErase(cTrab+".DBF")
	fErase(cTrab+OrdBagExt())

	dbSelectArea("IBASTB")
	dBCLOSEAREA()

	set device to screen
	If aReturn[5] == 1
		Set Printer To
		dbCommitAll()
		ourspool(wnrel)
	Endif

	MS_FLUSH()
