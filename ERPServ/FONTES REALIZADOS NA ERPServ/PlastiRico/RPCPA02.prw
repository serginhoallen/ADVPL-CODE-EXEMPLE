#INCLUDE "PROTHEUS.CH"
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#include "Rwmake.ch"
#INCLUDE "FWPrintSetup.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³ Funcao   ³ RPCPA02 ³ Autor ³ Andre / Introde        		  ³ Data 02/05/2023 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Tela Apontamento ordem de produção					                ³±±

Campos Criados para Projeto:
B1_XQTDPAL - N 12,2 - Quant.Unid.Palet

Tabela SZX - Tabela de Controle de leitura
ZX_FILIAL	-  xFilial("SZX")
ZX_STATUS	- C 1    Status 
ZX_DATA		- D 8    Data 
ZX_HORA		- C 5    Hora
ZX_NUMOP	- C 6    Nr.Ordem Produção
ZX_PRODUTO	- C 15   Codigo do produto
ZX_QUANTID	- N 12,2 Quantidade
ZX_IDETIQU	- C 6    Codigo da Etiqueta
ZX_USUARIO	- C 15   Nome do usuario
ZX_OBS		- C 80   Observação
ZX_DADETIQ	- C 120  Codigo de barras 

Indice -     (1) ZX_FILIAL + ZX_PRODUTO
Indice -     (2) ZX_FILIAL + ZX_IDETIQU + ZX_NUMOP

27/11/2023
Adicionar campo de Observação para sair no Excel

±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
*/
User Function RPCPA02()

	Private oFont2			:= TFont():New('Courier new',,-16,.F.,.T.)
	Private oFont3			:= TFont():New('Courier new',,-18,.F.,.T.)
	Private oFont5			:= TFont():New('Courier new',,-160,.F.,.T.)
	Private oOK 			:= LoadBitmap(GetResources(),'br_verde')
	Private oNO 			:= LoadBitmap(GetResources(),'br_vermelho')
	Private oFont4			:= TFont():New('Courier new',,-24,.F.,.T.)
	Private oGetBar			:= Nil
	Private cCodBar			:= Space(100)
	Private cQuery			:= ""
	Private lOkOP			:= .F.
	Private cNomUser 		:= Upper(USRRETNAME(RetCodUsr()))
	Private aBrowse			:= {}
	Private aLogAuto 		:= {}
	Private cLogTxt  		:= ""
	Private lMSHelpAuto     := .T.
	Private lAutoErrNoFile  := .T.
	Private lMsErroAuto     := .F.
	Private nCont			:= 0
	Private lLibInc	 		:= .F.
	Private cDataOP			:= ""

/*
	If !ParamBox( {;
		{1,"Data Apontamento"  ,aRetImp[1],,,,,70,.F.};
		},"Apontamento Ordem Produção", @aRetImp,,,,,,,,.T.,.T. )
		Return
	End If
*/
	cDataOP := DTOS(dDataBase) //dtos(date()) //DTOS(aRetImp[1])
	nCont	:= 0

	//Busca os dados ja Bipado na tabela
	cQuery	:= ExecQry()

	TCQUERY cQuery NEW ALIAS "TRBSZXA"


	dbSelectArea("TRBSZXA")
	TRBSZXA->(dbGoTop())

	While TRBSZXA->(!EOF())

		If TRBSZXA->ZX_STATUS = "1" .or. 'AJUDA:MVESTNEG' $ LEFT(TRBSZXA->OBSERRO,20)
			lOkOP := .T.
			nCont++
		Else
			lOkOP := .F.
		Endif

		aAdd(aBrowse,{lOkOP,;
			STOD(TRBSZXA->ZX_DATA),;
			TRBSZXA->ZX_HORA,;
			PADR(TRBSZXA->ZX_NUMOP,8),;
			PADR(TRBSZXA->ZX_PRODUTO,8),;
			Left(TRBSZXA->B1_DESC,20),;
			TRANSFORM(TRBSZXA->ZX_QUANTID,"@E 9,999,999.99"),;
			PADR(TRBSZXA->ZX_DADETIQ,25),;
			Alltrim(TRBSZXA->ZX_USUARIO),;
			TRBSZXA->STA_OP,;
			Left(TRBSZXA->OBSERRO,280) })	// 27/11/2023
		TRBSZXA->(DbSkip())

	Enddo

	TRBSZXA->(DbCloseArea())

	If Len(aBrowse) == 0
		aAdd(aBrowse,{.F., CTOD(" / / "), SPACE(10), SPACE(10), SPACE(10), SPACE(10), 0.00, SPACE(10), SPACE(10), SPACE(10), SPACE(80)})
	Endif

	aSize 		:= {}
	aObjects	:= {}

	aSize	:= MsAdvSize( .F. )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 2 }

	AAdd( aObjects, { 100, 100, .T., .F. } )
	AAdd( aObjects, { 100, 060, .T., .T. } )

	aPosObj	:= MsObjSize(aInfo,aObjects)
	aPosGet	:= MsObjGetPos((aSize[3]-aSize[1]),315,{{004,024,240,270}} )

	DEFINE MSDIALOG oTelOP FROM aSize[7],aSize[1] TO aSize[6],aSize[5] TITLE Alltrim(OemToAnsi("Apontamento Ordem Produção")) Pixel

	@ 002, 005 To aPosObj[1][3]-5, aPosObj[1][4]+4 Label Of oTelOP Pixel

	oSay  	:= TSay():New(015, 0010,{|| "Codigo Barras" },oTelOP,,oFont3,,,,.T.,)
	oGetBar	:= tGet():New(011.5, 0090,{|u| if(Pcount() > 0,cCodBar:=u,cCodBar) },oTelOP,200,15,"@!",{|| Apontar(cCodBar) },,,oFont2,,,.T.,,,,,,,,,,"cCodBar",,,,,.F.)

	oSay  	:= TSay():New(088,aPosGet[1][3]-85,{|| "Qtd. Pallets Lidos" },oTelOP,,oFont3,,,,.T.,)
	oGet3	:= tGet():New(005,aPosGet[1][3]-110,{|u| if(Pcount()>0,nCont:=u,nCont) },oTelOP,020,080,"@E99",,,,oFont5,,,.T.,,,{||lLibInc},,,,,,,"nCont",,,,,.F.)

//	@ 010,aPosGet[1][3]+40 Button "FECHAR"  size 55,20 action oTelOP:End() OF oTelOP PIXEL
//	@ 035,aPosGet[1][3]+40 Button "EXPORTAR EXCEL"  size 55,20 action Processa( {|| ExpExcel(aBrowse, oListBox) }, "AGUARDE GERANDO...") OF oTelOP PIXEL
	@ 040,090 Button "FECHAR"  size 55,20 action oTelOP:End() OF oTelOP PIXEL
	@ 040,150 Button "EXPORTAR EXCEL"  size 55,20 action Processa( {|| ExpExcel(aBrowse, oListBox) }, "AGUARDE GERANDO...") OF oTelOP PIXEL

	oListBox	:= twBrowse():New(0100,0005,aPosObj[1][4]-1,aPosObj[2][3]-100,,{" ","DATA","HORA","ORDEM PRODUÇÃO","CODIGO DO PRODUTO","DESCRIÇÃO","QUANTIDADE","ID ETIQUETA","USUARIO","STATUS","Obs."},,oTelOP,,,,,,,oFont2,,,,,.F.,,.T.,,.F.,,,)

	oListBox:SetArray(aBrowse)
	oListBox:bLine := {||{If(aBrowse[oListBox:nAt,01],oOK,oNO),;
		aBrowse[oListBox:nAt,02],;
		aBrowse[oListBox:nAt,03],;
		aBrowse[oListBox:nAt,04],;
		aBrowse[oListBox:nAt,05],;
		aBrowse[oListBox:nAt,06],;
		aBrowse[oListBox:nAt,07],;
		aBrowse[oListBox:nAt,08],;
		aBrowse[oListBox:nAt,09],;
		aBrowse[oListBox:nAt,10],;
		aBrowse[oListBox:nAt,11]}}	// 27/11/2023

//	oListBox:LREADONLY := .T. // Bloquear para não clicar no Acols

	oTelOP:Refresh()
	oListBox:Refresh()

	ACTIVATE MSDIALOG oTelOP centered

Return()



//========================================================================//
// 						ATUALIZAR ACOLS INCLUIR							  //
//========================================================================//
Static Function Apontar(cCodBar)

	Local aNewDados := {}
	Local cNumOp	:= Space(14)
	Local cIdEtiq	:= Space(15)
	Local nQtdPrd 	:= 0
	Static lAponta   := .F.

	If Empty(cCodBar)
		cCodBar := Space(100)
		oGetBar:Refresh()
		Return()
	Endif

	aNewDados := Separa(UPPER(Alltrim(STRTRAN(cCodBar," ",""))),"-",.T.)

	If Len(aNewDados) < 2
		MsgAlert("Código de Barras Inválido")
		cCodBar := Space(100)
		oGetBar:CTEXT = Space(100)
		oGetBar:Refresh()
		oGetBar:SetFocus()
		Return()
	Endif

	cNumOp	:= substr(aNewDados[2],1,6)	// Numero da OP
	nQtdPrd	:= getadvfval("SB1","B1_XQTDPAL",XFILIAL("SB1")+substr(aNewDados[1],1,6),1) //"100" //aNewDados[2]	// Quantidade
	cIdEtiq	:= StrZero(Val(Alltrim(substr(aNewDados[2],7,999))),06)	// ID


	//Busca os dados na Tabela de Controle de BIP na Produção
	DbSelectArea("SZX")
	DbSetOrder(3)
	DbSeek(xFilial("SZX") +cCodBar)
	If found()
		MsgAlert("ATENÇÃO","ETIQUETA JA BIPADA !")
		if !FWAlertYesNo("Etiqueta ja bipada, deseja apontala novamente?", "ATENÇÃO")
			cCodBar := Space(100)
			oGetBar:CTEXT = Space(100)
			oGetBar:Refresh()
			oGetBar:SetFocus()
			Return()
		else
			lAponta   := .T.
		Endif
	Endif


	// Realizar o Apontamento da OP
	ApontarOP(cNumOp, nQtdPrd, cIdEtiq)
	nCont  := 0

	//Busca os Dados na Tabela do BIP
	cQuery := ExecQry()
	aBrowse:= {}

	IncProc()

	TCQUERY cQuery NEW ALIAS "TRBSZXA"

	dbSelectArea("TRBSZXA")
	TRBSZXA->(dbGoTop())

	While TRBSZXA->(!EOF())

		If TRBSZXA->ZX_STATUS = "1" .or. 'AJUDA:MVESTNEG' $ LEFT(TRBSZXA->OBSERRO,20)
			lOkOP := .T.
			nCont++
		Else
			lOkOP := .F.
		Endif

		aAdd(aBrowse,{lOkOP,;
			STOD(TRBSZXA->ZX_DATA),;
			TRBSZXA->ZX_HORA,;
			SUBSTR(TRBSZXA->ZX_NUMOP,1,6),;
			TRBSZXA->ZX_PRODUTO,;
			Left(TRBSZXA->B1_DESC,20),;
			TRANSFORM(nQtdPrd,"@E 9,999,999.999"),;
			TRBSZXA->ZX_IDETIQU,;
			Alltrim(TRBSZXA->ZX_USUARIO),;
			TRBSZXA->STA_OP,;
			Left(TRBSZXA->OBSERRO,280) })	// 27/11/2023

		TRBSZXA->(DbSkip())

	Enddo

	TRBSZXA->(DbCloseArea())

	If Len(aBrowse) == 0
		aAdd(aBrowse,{.F., CTOD(" / / "), SPACE(10), SPACE(10), SPACE(10), SPACE(10), 0.00, SPACE(10), SPACE(10), SPACE(10), space(80)})
	Endif

	oListBox:SetArray(aBrowse)
	oListBox:bLine := {||{If(aBrowse[oListBox:nAt,01],oOK,oNO),;
		aBrowse[oListBox:nAt,02],;
		aBrowse[oListBox:nAt,03],;
		aBrowse[oListBox:nAt,04],;
		aBrowse[oListBox:nAt,05],;
		aBrowse[oListBox:nAt,06],;
		aBrowse[oListBox:nAt,07],;
		aBrowse[oListBox:nAt,08],;
		aBrowse[oListBox:nAt,09],;
		aBrowse[oListBox:nAt,10],;
		aBrowse[oListBox:nAt,11]}}	// 27/11/2023

	cCodBar := Space(100)
	oGetBar:CTEXT = Space(100)
	oGetBar:Refresh()
	oGetBar:SetFocus()
	oTelOP:Refresh()
	oListBox:GoPosition(1)

Return()




//==================================================================================================//
//   			                      			Executar Query   			         	    		//
//==================================================================================================//
Static Function ExecQry()


	//Parametros para Informar o Codigo do Usuario Gestor para gerar Relatorio
	cUsrRPCP02 := Alltrim(SUPERGETMV("ES_RPCP02", .F.,"000115/000183/000001"))


	//Query para Buscar os Dados na Tabela do BIP
	cQuery :=	" SELECT ZX_FILIAL, ZX_STATUS,						"
	cQuery +=	" CASE WHEN ZX_STATUS = '1' THEN 'APONTAMENTO OK'   "
	cQuery +=	" WHEN ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), ZX_OBS)),'')  LIKE '%AJUDA:MVESTNEG%'	THEN 'APONTAMENTO OK'
	cQuery +=	" WHEN ZX_STATUS = 2 THEN 'FALTA DE SALDO'			"
	cQuery +=	" ELSE 'NAO EXISTE OP' END 'STA_OP',				"
	cQuery +=	" ZX_DATA, ZX_HORA, ZX_NUMOP, ZX_PRODUTO,			"
	cQuery +=	" B1_DESC, ZX_QUANTID, ZX_DADETIQ, ZX_DADETIQ AS ZX_IDETIQU, ZX_USUARIO,		"
	cQuery +=	" ISNULL(CONVERT(VARCHAR(2047), CONVERT(VARBINARY(2047), ZX_OBS)),'') 'OBSERRO'	"	// 27/11/2023
	cQuery +=	" FROM "+RetSqlName("SZX")+" ZX	(NOLOCK)			"
	cQuery +=	" 	INNER JOIN "+RetSqlName("SB1")+" B1 (NOLOCK) ON "
	cQuery +=	" B1.D_E_L_E_T_ = ' ' AND B1_COD = ZX_PRODUTO		"
	cQuery +=	" WHERE ZX.D_E_L_E_T_ = ' '							"
	cQuery +=	" AND ZX_FILIAL = '"+xFilial("SZX")+"'				"
	cQuery +=	" AND ZX_DATA   = '"+cDataOP+"'						"

	if !(RetCodUsr() $ cUsrRPCP02)
		cQuery +=	" AND ZX_USUARIO= '"+cNomUser+"'				"
	Endif

	cQuery +=	" ORDER BY ZX.R_E_C_N_O_ DESC						"

Return(cQuery)




//==================================================================================================//
//   			                      			Apontar OP	     			         	    		//
//==================================================================================================//
Static Function ApontarOP(cNumOp, nQtdPrd, cIdEtiq)

	Local nAux		:= 0
	Local aVetor    := {}
	Local nOpc      := 3 // Apontar OP
	Local cParTot	:= ""
	Local nSalOP	:= 0
	Local lC2apont	:= .F.
	Local cInfo		:= ""
	Local nQtdApo	:= nQtdPrd
	Local cCodPrd	:= Space(15)

	SC2->(DbSetOrder(1),DbSeek(xFilial("SC2") + cNumOP ))

	cCodPrd	:= trim(SC2->C2_PRODUTO)
	cLocalc2:= SC2->C2_LOCAL
	nSalOP 	:= ( SC2->C2_QUANT - SC2->C2_QUJE )
	lC2apont := iif(  SC2->C2_QUJE >= SC2->C2_QUANT, .T., .F. )

	SB1->(DbSetOrder(1),DbSeek(xFilial("SB1") + cCodPrd ))
	IF FOUND()
		nQtdApo	:= SB1->B1_XQTDPAL + 1
	endif

	If Empty(SC2->C2_NUM)
		cStatOp := "3"	// Falta de Saldo
		cInfo := "Não existe ordem de produção "+Alltrim(cNumOP) + CRLF
		GravarSZX(cNumOp, nQtdApo, cIdEtiq, cStatOp, cInfo, cCodPrd )
		Return()
	Endif

	If nQtdApo > nSalOP .AND.  !lAponta
		cStatOp := "2"	// Falta de Saldo
		cInfo := "Ordem de Produção "+Alltrim(cNumOP)+" não possui Saldo Suficiente para apontar" + CRLF
		GravarSZX(cNumOp, nQtdApo, cIdEtiq, cStatOp, cInfo, cCodPrd )
		Return()
	ElseIf nQtdApo < nSalOP
		cParTot := "P"
	Else
		cParTot := "T"
	Endif

	cLogTxt	:= ""
	cNumOp  := cNumOp + SC2->C2_ITEM + SC2->C2_SEQUEN	//Numero da OP

	if lAponta .AND. lC2apont
		cStatOp := "2"	// Ja foi encerrada
		cInfo := "Ordem de Produção "+Alltrim(cNumOP)+" ja foi encerrada para apontar" + CRLF
		GravarSZX(cNumOp, nQtdApo, cIdEtiq, cStatOp, cInfo, cCodPrd )
		Return()
	endif
	
	if !lC2apont
		aVetor := {;
			{"D3_FILIAL"    , xFilial("SZX")       	,NIL},;
			{"D3_OP"        , cNumOP            	,NIL},;
			{"D3_EMISSAO"   , Date()             	,NIL},;
			{"D3_COD"       , cCodPrd           	,NIL},;
			{"D3_QUANT"     , nQtdApo          		,NIL},;
			{"D3_LOCAL"     , cLocalc2 		        ,NIL},;
			{"D3_PERDA"   	, 0			         	,NIL},;
			{"D3_PARCTOT"   , cParTot           	,NIL},;
			{"D3_OBS"	    , Substr(time(),1,5)	,NIL},;
			{"D3_TM"		, "001"		        	,NIL}}


		//Execauto padrão da APONTAMENTO DA PRODUCAO
		MSExecAuto({|x, y| mata250(x, y)},aVetor, nOpc )

		If lMsErroAuto
			//DisarmTransaction()

			Mostraerro()
			aLogAuto := GetAutoGRLog()

			For nAux := 1 To Len(aLogAuto)
				cLogTxt += aLogAuto[nAux] + CRLF
				cInfo := cLogTxt
			Next

			if Empty(alltrim(cInfo))
				cStatOp := "1"
				cInfo	:= Dtoc(Date())+" "+Substr(time(),1,5)
			else
				cStatOp := "2"
			Endif

			GravarSZX(cNumOp, nQtdApo, cIdEtiq, cStatOp, cInfo, cCodPrd )

		Else
			cStatOp := "1"
			cInfo	:= ""
			GravarSZX(cNumOp, nQtdApo, cIdEtiq, cStatOp, cInfo, cCodPrd )
		Endif
	endif
Return()




//==================================================================================================//
//                       			Gravar dados na tabela SZX	   			         	    		//
//==================================================================================================//
Static Function GravarSZX(cNumOp, nQtdApo, cIdEtiq, cStatOp, cInfo, cCodPrd )

	DbSelectArea("SZX")
	Reclock("SZX",.T.)

	SZX->ZX_FILIAL	:= xFilial("SZX")
	SZX->ZX_STATUS	:= cStatOp
	SZX->ZX_DATA	:= Date()
	SZX->ZX_HORA	:= Left(Time(),5)
	SZX->ZX_NUMOP	:= SUBSTR(cNumOp,1,6)
	SZX->ZX_PRODUTO	:= cCodPrd
	SZX->ZX_QUANTID	:= nQtdApo
	SZX->ZX_IDETIQU	:= cCodbar//cIdEtiq
	SZX->ZX_USUARIO	:= cNomUser
	SZX->ZX_OBS		:= cInfo
	SZX->ZX_DADETIQ	:= cCodBar

	Msunlock("SZX")

Return()




//==========================================================//
//                Exportar tela para Excel                  //
//==========================================================//
Static Function ExpExcel(aDadTel, oListBox)

	Local nX          	:= 0
	Local nY          	:= 0
	Local nAux        	:= 0
	Local cTime       	:= SUBSTR(TIME(),1,2) + SUBSTR(TIME(),4,2) + SUBSTR(TIME(), 7, 2)
	Local cArquivo    	:= "C:\Temp\"+'Rel_Tela_'+cTime+'.xls'
	Local cWorkSheet  	:= "Tela Apontamento OP"
	Local cTable	    	:= "Tela Apontamento OP"
	Local aColunas	  	:= {}
	Local aLinhaAux	 	:= {}
	Local nCont       	:= 0
	Local oFWMsExcel  	:= Nil
	Local oExcel      	:= Nil

	If !ExistDir("C:\Temp\\")
		MontaDir("C:\Temp\")
	EndIf


	oFWMsExcel := FWMSExcel():New()
	aColunas	        := {}

	For nAux := 1 To Len( oListBox:AHEADERS ) - 1
		aAdd(aColunas, oListBox:AHEADERS[nAux+1] )
	Next nAux

	oFWMsExcel:AddworkSheet(cWorkSheet)
	oFWMsExcel:AddTable(cWorkSheet, cTable)

	nAux := 0
	For nAux := 1 To Len(aColunas)
		oFWMsExcel:AddColumn(cWorkSheet, cTable, aColunas[nAux], 1, 1)
	Next

	aLinhaAux		:= Array( Len(oListBox:AHEADERS) - 1)

	For nX := 1 To Len(aDadTel)

		nCont++
		aLinhaAux		:= Array( Len(oListBox:AHEADERS) - 1)

		For nY := 1 To Len(aLinhaAux)

			aLinhaAux[nY]	:= aDadTel[nCont][nY+1]
			If nY = Len(aLinhaAux)
				oFWMsExcel:AddRow(cWorkSheet, cTable, aLinhaAux)
			Endif

		Next nY

	Next nX

	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)
	oExcel := MsExcel():New()
	oExcel:WorkBooks:Open(cArquivo)
	oExcel:SetVisible(.T.)
Return()
