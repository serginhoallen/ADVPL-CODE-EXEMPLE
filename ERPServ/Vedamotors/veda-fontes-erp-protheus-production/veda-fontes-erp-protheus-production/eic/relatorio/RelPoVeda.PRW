#Include "Protheus.ch"

/*
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºPrograma ³ RRelPoVeda     ºAutor³ Fernando Pereira    	   º Data ³ 20/08/2025   º±±
	±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºDesc.    ³ Gera Excel Relatorio Processos Abertos                                 º±±
	±±º         ³ Tabela SW3, SW5, SW7, SW9                                              º±±
	±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºParam    ³                                                          		         º±±
	±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºUso      ³ Veda Motors                                                            º±±
	±±ÌÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±º                 												                 º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±º  Programador  ³  Data   ³ Motivo da Alteracao                                    º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±º               ³         ³                                                        º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//****************************
User Function RelPoVeda()
//****************************
	//Local   aPergs 	  := {}
	Local   nTpRel    := 2
	//Local   cTable    := ""

	Private oFwMsEx   := NIL
	Private cWorkSheet:= ""
	Private bFileFat  := {|| cDir:=ChoseMapDir(),If(Empty(cDir),cDir:=Space(200),Nil)}
	Private oDlg      := Nil
	Private cArq      := "RelPOVeda_"+DtoS(dDataBase), cRel:="Relação de PO - VedaMotors - IMPORT"
	Private cDir      := Space(250)
	Private cPerg     := ""
	Private aArea     := GetArea()
	Private lRetor    := .T.
	Private lSair     := .F.
	Private lTudOk    := .T.
	Private aStru     := {}
	private cArqTrb2  := CriaTrab(NIL,.F.)
	Private cCamposCSV:= ""
	Private cDadosCSV := ""
	Private cMsg      := ""
	Private cArqTxt   := ""
	Private nSomaMoeda:= 0
	Private nSomaVreal:= 0
	Private cCadastro := "Analise Processos EIC"
	Private nQtdDoc   := 0
	Private cNrdoc    := ""
	Private aRadio    := {}
	Private oRadio    := NIL
	Private nRadio    := 1
	Private nOk       := 1
	Private	cPGILi 	  := ""

	Private	cNrLi     := ""
	Private	dDtLi     := CtoD("  /  /  ")
	Private cObs      := ""
	Private nTotQtd_P := 0
	Private nTotVal_P := 0
	Private nTotLiq_P := 0
	Private c_NREmb   := ""
	Private c_NRInv   := ""

	lEnd := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cPerg := Avkey("RELPO","X1_GRUPO")

	ValidPerg(nTpRel)

	If !Pergunte(cPerg)
		Return (.T.)
	EndIf

	//+-----------------------------------------------------------------------------------//
	//| Definição da janela e seus conteúdos
	//+-----------------------------------------------------------------------------------//

	DEFINE MSDIALOG oDlg TITLE cRel FROM 0,0 TO 175,368 OF oDlg PIXEL

	@ 06,06 TO 65,180 LABEL "Dados do arquivo" OF oDlg PIXEL

	@ 15, 10 SAY   "Nome do Arquivo"  SIZE 45,7 PIXEL OF oDlg
	@ 25, 10 MSGET cArq               SIZE 60,08 PIXEL OF oDlg

	@ 40, 10 SAY "Diretorio de gravação"  SIZE  65, 7 PIXEL OF oDlg
	@ 50, 10 MSGET cDir PICTURE "@!"      SIZE 150, 8 WHEN .F. PIXEL OF oDlg
	@ 50,162 BUTTON "..."                 SIZE  13,10 PIXEL OF oDlg ACTION Eval(bFileFat)

	DEFINE SBUTTON FROM 70,10 TYPE 1  OF oDlg ACTION (ValiRel("ok")) ENABLE
	DEFINE SBUTTON FROM 70,50 TYPE 2  OF oDlg ACTION (ValiRel("cancel")) ENABLE

	ACTIVATE MSDIALOG oDlg CENTER

	If lSair
		Return .T.
	EndIf

	Processa({||GerExcel()},"Prepara Arquivo Temporário....")

	If lTudOk

		cMsg := "Relatório gerado com sucesso!"

		MsgInfo(cMsg,"Atenção")
		lAbre := MsgYesNo("Deseja Abrir o arquivo em Excel?","Atenção")

		If lAbre

			If ! ApOleClient( 'MsExcel' )
				MsgStop(" MsExcel nao instalado ")
				Return
			EndIf

			//If nRadio == 1

			cArqTxt := Alltrim(cArq) + ".xls"

			LjMsgRun("Gerando o arquivo relatorio lancamentos Manuais em EXCEL.", cCadastro, {|| oFwMsEx:GetXMLFile( cArqTxt ) } )

			If __CopyFile( cArqTxt, cDir + cArqTxt )
				If ApOleClient('MsExcel')
					oExcelApp := MsExcel():New()
					oExcelApp:WorkBooks:Open( cDir + cArqTxt )
					oExcelApp:SetVisible(.T.)
				else
					MsgInfo( "Microsoft Excel não instalado, arquivo " + cArqTxt + " foi salvo na pasta " + cDir )
				endif
			Else
				MsgInfo( "Arquivo não copiado para o diretório dos arquivos temporários do usuário." )
			Endif

		EndIf

	EndIf

Return .T.


//***************************
Static Function GerEXCEL()
//***************************

	// monta arquivo analitico

	aAdd(aStru,{"PONUM "    ,"C",20,0})  // Numero do PO         	- W3_PO_NUM - W3_SEQ = 0
	aAdd(aStru,{"COD_P"  	,"C",15,0})  // Cod Produto 			- W3_COD_I
	aAdd(aStru,{"POSPO"   	,"C",04,0})  // Ordem Dentro PO			- W3_POSICAO
	aAdd(aStru,{"DES_P"  	,"C",30,0})  // Descricao do Produto	- B1_DESC
	aAdd(aStru,{"QTDPO"   	,"N",15,3})  // Quantidade 				- W3_QTDE
	aAdd(aStru,{"UN_P"	    ,"C",02,0})  // Unidade de medida		- B1_UM
	aAdd(aStru,{"VRUNT"     ,"N",15,3})  // Valor Unitario 			- W3_PRECO
	aAdd(aStru,{"VRTOT"     ,"N",15,3})  // Valor Total 			- W3_PRECO * W3_QUANT
	aAdd(aStru,{"PSOLUN"    ,"N",15,6})  // Peso Liq Unit 			- W3_PESOL
	aAdd(aStru,{"PSOLTT"    ,"N",15,6})  // Peso Liq Total 			- W3_PESOL * W3_QUANT
	aAdd(aStru,{"TIPO_P"    ,"C",03,0})  // Tipo Produto			- B1_TIPO
	aAdd(aStru,{"NCM_P"     ,"C",08,0})  // NCM Produto				- W3_TEC
	aAdd(aStru,{"NREMB"     ,"C",15,0})  // NR Embarque				- W7_HAWB
	aAdd(aStru,{"NRINV"     ,"C",15,0})  // NR Invoice				- W8_INVOICE
	aAdd(aStru,{"FILIAL"    ,"C",04,0})  // Filial     				- W3_FILIAL

	dbcreate(cArqTrb2,aStru)
	dbUseArea(.T.,,cArqTrb2,"TRB2",.F.,.F.)
	index on PONUM to &(cArqTrb2+"1")

	set index to &(cArqTrb2+"1")

	Processa({|lEnd|GerarArq()})

	SW3->(dbclosearea())
	SW8->(dbclosearea())

Return .T.

//**********************************
Static Function GerarArq()
//********************************

	**************************************
	***** Seleciona Os PO´s para Impressao
	**************************************
	dbSelectArea("SW8")
	cIndex := CriaTrab("",.F.)
	cKey   := 'W8_FILIAL+W8_PO_NUM+W8_POSICAO+W8_COD_I'

	cCondicao := 'W8_FILIAL>="'+mv_par01+'".And.W8_FILIAL<="'+mv_par02+'"'
	cCondicao += '.And.W8_PO_NUM>="'+mv_par05+'".And.W8_PO_NUM<="'+mv_par06+'"'

	IndRegua("SW8",cIndex,cKey,,cCondicao)
	dbSelectArea("SW8")

	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF

	dbGoTop()
	ProcRegua(LastRec())

	***************************************

	dbSelectArea("SW3")
	cIndex := CriaTrab("",.F.)
	cKey   := 'W3_FILIAL+W3_PO_NUM+W3_POSICAO+W3_COD_I'

	cCondicao := 'W3_FILIAL>="'+mv_par01+'".And.W3_FILIAL<="'+mv_par02+'"'
	cCondicao += '.And.DTOS(W3_DT_ENTR)>="'+DTOS(mv_par03)+'".And.DTOS(W3_DT_ENTR)<="'+DTOS(mv_par04)+'"'
	cCondicao += '.And.W3_PO_NUM>="'+mv_par05+'".And.W3_PO_NUM<="'+mv_par06+'"'
	cCondicao += '.And.W3_SEQ = 0'

	IndRegua("SW3",cIndex,cKey,,cCondicao)
	dbSelectArea("SW3")

	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF

	dbGoTop()
	ProcRegua(LastRec())

	************************************************************************

	While !Eof()

		c_areaW3 := Getarea()

		DbSelectArea("SW8")
		If DbSeek(xFilial("SW8")+SW3->W3_PO_NUM+SW3->W3_POSICAO+SW3->W3_COD_I)
			c_NREmb  := SW8->W8_HAWB
			c_NRInv  := SW8->W8_INVOICE
		Endif

		RestArea(c_areaW3)

		IncProc("Proc: "+SW3->W3_PO_NUM)
		DbSelectArea("TRB2")


		RecLock("TRB2",.T.)
		TRB2->PONUM   := SW3->W3_PO_NUM
		TRB2->COD_P   := SW3->W3_COD_I
		TRB2->POSPO   := SW3->W3_POSICAO
		TRB2->DES_P   := Posicione('SB1',1,xFilial('SB1')+SW3->W3_COD_I,"B1_DESC")
		TRB2->QTDPO   := SW3->W3_QTDE
		TRB2->UN_P    := Posicione('SB1',1,xFilial('SB1')+SW3->W3_COD_I,"B1_UM")
		TRB2->VRUNT   := SW3->W3_PRECO
		TRB2->VRTOT   := SW3->W3_PRECO * SW3->W3_QTDE
		TRB2->PSOLUN  := SW3->W3_PESOL
		TRB2->PSOLTT  := SW3->W3_PESOL * SW3->W3_QTDE
		TRB2->TIPO_P  := Posicione('SB1',1,xFilial('SB1')+SW3->W3_COD_I,"B1_TIPO")
		TRB2->NCM_P   := SW3->W3_TEC
		TRB2->NREMB   := c_NREmb
		TRB2->NRINV   := c_NRInv
		TRB2->FILIAL  := xFilial("SW3")
		TRB2->(MsUnlock())

		nTotQtd_P += SW3->W3_QTDE
		nTotVal_P += SW3->W3_PRECO * SW3->W3_QTDE
		nTotLiq_P += SW3->W3_PESOL * SW3->W3_QTDE

		c_NREmb  := ""
		c_NRInv  := ""

		dbSelectArea("SW3")
		SW3->(dbSkip())

	Enddo

	*********************************
	*** Seleciona Formato Relatório
	*********************************
	*********************************
	If nOk = 1

		MsAguarde({||GerRelEXCEL()},"Aguarde","Gerando Relatório Excel !"+CHR(13)+CHR(10)+"Comissão de Agentes ..."      ,.F.)

	Endif

Return .T.

//**********************************
Static Function GerRelEXCEL()
//**********************************

	cWorkSheet := "Importação"
	cTable     := "Relatorio POs com Datas de Entrega de "+DtoC(MV_PAR03) + " Até "+DtoC(MV_PAR04)
	oFwMsEx    := FWMsExcel():New()

	oFwMsEx:AddWorkSheet( cWorkSheet )
	oFwMsEx:AddTable( cWorkSheet, cTable )

	oFwMsEx:AddColumn( cWorkSheet, cTable , "Nr PO "					, 1,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Cod Prod"					, 1,1)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Ordem PO" 					, 2,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Descr Prod"				, 1,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Quant"						, 3,1)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Un"						, 2,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Vr Unit"					, 3,1)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Vr Tot."					, 3,1)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Peso Liq Unit"	   			, 3,1)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Peso Liq Total "			, 3,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Tipo "						, 2,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "NCM"						, 2,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Embarque	"				, 1,2)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Invoice "					, 1,1)
	oFwMsEx:AddColumn( cWorkSheet, cTable , "Filial Orig " 	  			, 2,2)

	dbSelectArea("TRB2")
	DBGOTOP()

	ProcRegua(LastRec())

	While !TRB2->(Eof())

		IncProc("Fil: "+TRB2->FILIAL+" Emb: "+Alltrim(TRB2->NREMB))

		aParam := {}

		aadd(aParam, TRB2->PONUM)
		aadd(aParam, TRB2->COD_P)
		aadd(aParam, TRB2->POSPO)
		aadd(aParam, TRB2->DES_P)
		aadd(aParam, Transform(TRB2->QTDPO ,"@E 999,999,999.99"))
		aadd(aParam, TRB2->UN_P)
		aadd(aParam, Transform(TRB2->VRUNT ,"@E 999,999,999.99"))
		aadd(aParam, Transform(TRB2->VRTOT ,"@E 999,999,999.99"))
		aadd(aParam, Transform(TRB2->PSOLUN,"@E 999,999,999.99"))
		aadd(aParam, Transform(TRB2->PSOLTT,"@E 999,999,999.99"))
		aadd(aParam, TRB2->TIPO_P)
		aadd(aParam, TRB2->NCM_P)
		aadd(aParam, TRB2->NREMB)
		aadd(aParam, TRB2->NRINV)
		aadd(aParam, TRB2->FILIAL	)

		oFwMsEx:AddRow(cWorkSheet,cTable, aParam)

		TRB2->(DBSKIP())

		If Eof()

		    aParam := {}
		aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, " ")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			oFwMsEx:AddRow(cWorkSheet,cTable, aParam)

		    aParam := {}
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, "Qtd Tot: ")
			aadd(aParam, Transform(nTotQtd_P,"@E 999,999,999.99"))
			aadd(aParam, " ")
			aadd(aParam, "Vlr Tot: ")
			aadd(aParam, Transform(nTotVal_P,"@E 999,999,999.99"))
			aadd(aParam, "P.Liq Tot: ")
			aadd(aParam, Transform(nTotLiq_P,"@E 999,999,999.99"))
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			oFwMsEx:AddRow(cWorkSheet,cTable, aParam)

		    aParam := {}
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, " ")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, "===============================================")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			aadd(aParam, " ")
			oFwMsEx:AddRow(cWorkSheet,cTable, aParam)


		Endif

	EndDo

	oFwMsEx:AddTable( cWorkSheet, cTable )

	oFwMsEx:Activate()

	TRB2->(dbCloseArea())

Return

	//+-----------------------------------------------------------------------------------//
	//|Funcao....: ValidPerg()
	//|Descricao.: Valida a existencia das perguntas, criando caso não exista
	//|Observação:
	//+-----------------------------------------------------------------------------------//

//********************************
Static Function ValidPerg(xTp)
//********************************

	Local sAlias := Alias()
	Local aRegs := {}
	Local i,j

	aAdd(aRegs,{cPerg,"01","Filial De"         ,"","","mv_ch1" ,"C",02,0,0,"G","u_RelVd('01')","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","","","",""})
	aAdd(aRegs,{cPerg,"02","Filial Ate"        ,"","","mv_ch2" ,"C",02,0,0,"G","u_RelVd('02')","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","","","",""})
	aAdd(aRegs,{cPerg,"03","Data Entr De "     ,"","","mv_ch3" ,"D",08,0,0,"G","u_RelVd('03')","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","@D",""})
	aAdd(aRegs,{cPerg,"04","Data Entr Ate" 	   ,"","","mv_ch4" ,"D",08,0,0,"G","u_RelVd('04')","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","@D",""})
	aAdd(aRegs,{cPerg,"05","PO De "            ,"","","mv_ch5" ,"C",20,0,0,"G","u_RelVd('05')","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SW2","","","","",""})
	aAdd(aRegs,{cPerg,"06","PO Ate" 	       ,"","","mv_ch6" ,"C",20,0,0,"G","u_RelVd('06')","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SW2","","","","",""})

	dbSelectArea("SX1")
	SX1->(dbSetOrder(1))

	For i:=1 to Len(aRegs)
		If !SX1->(dbSeek(cPerg+aRegs[i,2]))
			SX1->(RecLock("SX1",.T.))
			For j:=1 to FCount()
				If j <= Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			SX1->(MsUnlock())
		Endif
	Next

	dbSelectArea(sAlias)

Return

	//+-----------------------------------------------------------------------------------//
	//|Funcao....: U_RelVd()
	//|Descricao.: Valida datas informadas nas perguntas
	//|Observação:
	//+-----------------------------------------------------------------------------------//

//******************************
User Function Relvd(cMV)
//******************************
	Local cRet     := .T.
	Local cTitulo  := "Inconsistencia de Dados"
	Local c_TRB    := Getarea()

	Do Case

	Case cMV == '01'

		If !Empty(MV_PAR02) .AND. MV_PAR01 > MV_PAR02
			Aviso( cTitulo, "Filial inicial não pode ser maior que o Final", {"Ok"} )
			cRet := .F.
		EndIf

	Case cMV == '02'

		If Empty(MV_PAR02)
			Aviso( cTitulo, "Filial final deve ser informada", {"Ok"} )
			cRet:=.F.
		Endif

		If !Empty(MV_PAR01) .AND. MV_PAR01 > MV_PAR02
			Aviso( cTitulo, "Filial final não pode ser menor que o Inicial", {"Ok"} )
			cRet := .F.
		EndIf

	Case cMV == '03'

		If !Empty(MV_PAR03) .AND. MV_PAR03 > MV_PAR04
			Aviso( cTitulo, "Data Final não pode ser maior que o Final", {"Ok"} )
			cRet := .F.
		EndIf

	Case cMV == '04'

		If Empty(MV_PAR04)
			Aviso( cTitulo, "Data Final deve ser informado", {"Ok"} )
			cRet := .F.
		EndIf

	Case cMV == '05'

		If !Empty(MV_PAR05)

			DbSelectArea("SW2")
			DbSetOrder(1)

			If !DbSeek(xFilial("SW2")+MV_PAR05)

				Aviso( cTitulo, "Cod PO nao Existe", {"Ok"} )
				cRet := .F.

			EndIf

		Endif

	Case cMV == '06'

		If !Empty(MV_PAR06)

			DbSelectArea("SW2")
			DbSetOrder(1)

			If !DbSeek(xFilial("SW2")+MV_PAR06) .and. Upper(substr(MV_PAR06,1,1)) <> "Z"

				Aviso( cTitulo, "Cod PO nao Existe", {"Ok"} )
				cRet := .F.
			EndIf

		EndIf

		If Empty(MV_PAR05 + MV_PAR06)
			Aviso( cTitulo, "Favor informar PO o Relatório", {"Ok"} )
			cRet := .F.
		Endif

	End Case

	RestArea(c_TRB)

Return(cRet)


	//+-----------------------------------------------------------------------------------//
	//|Funcao....: ValiRel()
	//|Descricao.: Valida informações de gravação
	//|Observação:
	//+-----------------------------------------------------------------------------------//

//**********************************
Static Function ValiRel(cValida)
//**********************************
	Local lCancela

	If cValida = "ok"
		If Empty(Alltrim(cArq))
			MsgInfo("O nome do arquivo deve ser informado","Atenção")
			lRetor := .F.
		ElseIf Empty(Alltrim(cDir))
			MsgInfo("O diretório deve ser informado","Atenção")
			lRetor := .F.
		ElseIf Len(Alltrim(cDir)) <= 3
			MsgInfo("Não se pode gravar o arquivo no diretório raiz, por favor, escolha um subdiretório.","Atenção")
			lRetor := .F.
		Else
			oDlg:End()
			lRetor := .T.
		EndIf
	Else
		lCancela := MsgYesNo("Deseja cancelar a geração da View de Importação ?","Atenção")
		If lCancela
			oDlg:End()
			lRetor := .T.
			lSair  := .T.
		Else
			lRetor := .F.
		EndIf
	EndIf

Return(lRetor)

	//+-----------------------------------------------------------------------------------//
	//|Funcao....: ChoseMapDir()
	//|Descricao.: Localiza diretório de gravação
	//|Observação:
	//+-----------------------------------------------------------------------------------//

//********************************
Static Function ChoseMapDir()
//********************************

	Local cTitle:= "Geração de arquivo"
	Local cMask := "Formato *|*.*"
	Local cFile := ""
	Local nDefaultMask := 0
	Local cDefaultDir  := "C:\"
	Local nOptions:= GETF_LOCALHARD+GETF_NETWORKDRIVE+GETF_RETDIRECTORY

	cFile:= cGetFile( cMask, cTitle, nDefaultMask, cDefaultDir,.F., nOptions)

Return(cFile)
