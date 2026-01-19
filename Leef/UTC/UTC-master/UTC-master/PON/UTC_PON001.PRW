#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOPCONN.CH'


User function UTC_PON001()

	Local     aRet := {}

	Local bOK			:= {|| .T.}
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local cLoad		:= "IP002CP.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local     aPergs := {}
	Private      bRet := .T.
	aAdd(aPergs,{1,"De Matricula " ,Space(15),"@E 999999"   ,"","","", 50,.T.})     // MV_PAR01
	aAdd(aPergs,  {1,"Até Matricula",Space(15),"@E 999999"   ,"","","", 50,.T.}) // MV_PAR02
	aAdd(aPergs,  {1,"De  período"  ,Ctod(Space(8)),"","","","",50,.F.}) // MV_PAR03
	aAdd(aPergs, {1,"Até  período"  ,Ctod(Space(8)),"","","","",50,.F.}) // MV_PAR04
	aAdd(aPergs,{1,"Periodo de Apontamento	",Space(16),"@!","","","",50,.F.})  // MV_PAR05
	// 1 - MsGet [ParamBox]
	// [2] : Descrição
	// [3] : String contendo o inicializador do campo
	// [4] : String contendo a Picture do campo
	// [5] : String contendo a validação
	// [6] : Consulta F3
	// [7] : String contendo a validação When
	// [8] : Tamanho do MsGet
	// [9] : Flag .T./.F. Parâmetro Obrigatório ?

	If ParamBox(aPergs ,"Parametros ",aRet,bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )

		cFil := FWFilial()
		cQuery:=" UPDATE SP8010 SET "
		cQuery+=" P8_PAPONTA='" + AllTrim(cValToChar(aRet[5])) + "'" 
		cQuery+=" WHERE  P8_MAT>='" + AllTrim(cValToChar(aRet[1])) + "'"
		cQuery+=" AND P8_MAT>='" + AllTrim(cValToChar(aRet[2])) + "'"
		cQuery+=" AND P8_DATA<='" + DTOS(aRet[3]) + "'" 
		cQuery+=" AND P8_DATA<='" + DTOS(aRet[4]) + "' "
		cQuery+=" AND P8_FILIAL='" + "01"+ cFil  + "' "
		Processa({||  U_fUTC_UPD(cQuery,bRet)}, "Aguarde...") 

		IF bRet
			MsgInfo( "O Periodo de Apontamento foi alterdo com sucesso ", "Periodo de Apontamento" )
		Else
			MsgStop("Ocorreu erro no processamento, contatar o setor de TI","ERRO Periodo de Apontamento")
		EndIf

	else


	endif

return (nil)

