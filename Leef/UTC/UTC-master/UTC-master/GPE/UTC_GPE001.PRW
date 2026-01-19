#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOPCONN.CH'


User function Exemp992()
	Local     aPergs := {}
	Local     aRet := {}
	Local     cBoxProd := SPACE(15)
	Local bOK			:= {|| .T.}
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local cLoad		:= "IP002CP.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local aFiliais := { "0-Ambas","1-0101","2-0103"}
	aAdd(aPergs,    {2,"Filila", "0",aFiliais ,50, "",.T.})// MV_PAR01
	aAdd(aPergs,{1,"De Matricula " ,Space(15),"@E 999999"   ,"","","", 50,.T.})     // MV_PAR02
	aAdd(aPergs,  {1,"Até Matricula",Space(15),"@E 999999"   ,"","","", 50,.T.})
	aAdd(aPergs,  {1,"De Data demissão"  ,Ctod(Space(8)),"","","","",50,.F.})
	aAdd(aPergs, {1,"Até Data demissão"  ,Ctod(Space(8)),"","","","",50,.F.})
	aAdd(aPergs,{1,"% Retorno S",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"% Retorno N",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"% Retorno T",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Zero faltas",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Até 9 horas ",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Até 18 horas",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Até 27 horas",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Até 36 horas",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Mais de 36 horas",0,"@E 9,999.99","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Dias de contrato",0,"@E 9999","","","",20,.F.}) // Tipo numérico
	aAdd(aPergs,{1,"Processo",0,"@E 999999","","","",20,.F.}) // Tipo numérico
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
		Processa({|| Exemp993()}, "Filtrando...") 
	else
	endif

return 

static function Exemp993()
LOcal i
	Local aArea       := GetArea()
	Local oBrowse
	Local cFunBkp     := FunName()
	Local cArquivo    := "\teste"+GetDBExtension()
	Local cArqs       := ""
	Local aStrut      := {}
	Local aBrowse     := {}
	Local aSeek       := {}
	Local aIndex      := {}
	Local CTITULO     :="CALCULO DO PPR"
	Local aValores := {}
	Private cAliasTmp := "TMP"
	Private aRotina		:= MenuDef()
	//Pode se usar também a FWTemporaryTable

	//Criando a estrutura que terá na tabela
	aAdd(aStrut, {"TMP_FILIAL", "C", 06, 0} )
	aAdd(aStrut, {"TMP_MAT", "C", 06, 0} )
	aAdd(aStrut, {"TMP_NOME", "C", 50, 2} )
	aAdd(aStrut, {"TMP_DTADM", "C", 10, 0} )
	aAdd(aStrut, {"TMP_DTDEM", "C", 10, 0} )
	aAdd(aStrut, {"TMP_TPRES", "C", 03, 0} )
	aAdd(aStrut, {"TMP_RET", "C", 01, 0} )
	aAdd(aStrut, {"TMP_CONTR1", "C", 08, 0} )
	aAdd(aStrut, {"TMP_CONTR2", "C", 08, 0} )
	aAdd(aStrut, {"TMP_SLARIO", "N", 10, 2} )
	//Se o arquivo dbf / ctree existir, usa ele
	If Select(cAliasTmp) == 0
		If File(cArquivo)
			DbUseArea(.T., "DBFCDX", cArquivo, cAliasTmp, .T., .F.)

			//Senão, cria uma temporária
		Else
			//Criando a temporária
			cArqs := CriaTrab( aStrut, .T. )        
			DbUseArea(.T., "DBFCDX", cArqs, cAliasTmp, .T., .F.)

			MsgInfo("Arquivo criado '"+cArqs+GetDBExtension()+"'", "Atenção")
		EndIf
	EndIf

	//Definindo as colunas que serão usadas no browse
	aAdd(aBrowse, {"Filial",    "TMP_FILIAL", "C", 06, 0, "@!"})
	aAdd(aBrowse, {"Matricula", "TMP_MAT", "C", 06, 0, "@!"})
	aAdd(aBrowse, {"Nome",     "TMP_NOME", "C", 50, 0, "@!"})
	aAdd(aBrowse, {"Data admissão",      "TMP_DTADM", "C", 10, 0, "@!"})
	aAdd(aBrowse, {"Data demissão",      "TMP_DTDEM", "C", 10, 0, "@!"})




	aValores:=fSRA010()

	For i:= 1 to len(aValores)
		If RecLock(cAliasTmp,.t.)
			TMP->TMP_FILIAL    := aValores[i,1]
			TMP->TMP_MAT 	  := aValores[i,2]
			TMP->TMP_NOME  := aValores[i,3]
			TMP->TMP_DTADM := aValores[i,4]
			TMP->TMP_DTDEM := aValores[i,5]

			MsUnLock()
		Endif
	Next
	dbSelectArea("TMP")
	TMP->(DbGoTop())



	//aAdd(aBrowse, {"Valor",     "TMP_NOME", "N", 10, 0, "@E 9,999,999.99"})
	/*SELECT PH_QUANTC,
	SPH010.PH_DATA 
	FROM  SPH010 INNER JOIN
	SRA010 ON SPH010.PH_MAT = SRA010.RA_MAT AND SPH010.PH_FILIAL = SRA010.RA_FILIAL AND 
	SPH010.PH_DATA <= SRA010.RA_DEMISSA INNER JOIN
	SP9010 ON SPH010.PH_PD = SP9010.P9_CODIGO
	WHERE (SPH010.PH_PD IN ('007', '008', '008', '009', '010', '011', '012', '013', '014', '019', '020', '021', '032', '032', '033', '034', '035')) AND RA_SITFOLH = 'D'
	UNION ALL
	SELECT PH_QUANTC,SPH010.PH_DATA 
	FROM  SPH010 INNER JOIN
	SRA010 ON SPH010.PH_MAT = SRA010.RA_MAT AND SPH010.PH_FILIAL = SRA010.RA_FILIAL INNER JOIN
	SP9010 ON SPH010.PH_PD = SP9010.P9_CODIGO
	WHERE (SPH010.PH_PD IN ('007', '008', '008', '009', '010', '011', '012', '013', '014', '019', '020', '021', '032', '032', '033', '034', '035')) AND RA_SITFOLH <> 'D'*/

	SetFunName("zTmpCad")

	aAdd(aIndex, "TMP_COD" )    

	//Criando o browse da temporária
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias(cAliasTmp)
	oBrowse:SetQueryIndex(aIndex)



	oBrowse:SetTemporary(.T.)
	oBrowse:SetFields(aBrowse)
	oBrowse:DisableDetails()
	oBrowse:SetDescription(cTitulo)
	oBrowse:Activate()

	SetFunName(cFunBkp)
	RestArea(aArea)
	Return Nil

	cSql := fSRA010(  )





static function fPH_QUANTC()
	local cQuery := ""
	Local aValores:={}
	cQuery +=  "SELECT "
	cQuery +=  "        PH_QUANTC, "
	cQuery +=  "        SPH010.PH_DATA "
	cQuery +=  "FROM "
	cQuery +=  "        SPH010 "
	cQuery +=  "INNER JOIN "
	cQuery +=  "        SRA010 "
	cQuery +=  "ON "
	cQuery +=  "        SPH010.PH_MAT    = SRA010.RA_MAT "
	cQuery +=  "AND     SPH010.PH_FILIAL = SRA010.RA_FILIAL "
	cQuery +=  "AND     SPH010.PH_DATA  <= SRA010.RA_DEMISSA "
	cQuery +=  "INNER JOIN "
	cQuery +=  "        SP9010 "
	cQuery +=  "ON "
	cQuery +=  "        SPH010.PH_PD = SP9010.P9_CODIGO "
	cQuery +=  "WHERE "
	cQuery +=  "        ( "
	cQuery +=  "                SPH010.PH_PD IN ('007', "
	cQuery +=  "                                     '008', "
	cQuery +=  "                                     '008', "
	cQuery +=  "                                     '009', "
	cQuery +=  "                                     '010', "
	cQuery +=  "                                     '011', "
	cQuery +=  "                                     '012', "
	cQuery +=  "                                     '013', "
	cQuery +=  "                                     '014', "
	cQuery +=  "                                     '019', "
	cQuery +=  "                                     '020', "
	cQuery +=  "                                     '021', "
	cQuery +=  "                                     '032', "
	cQuery +=  "                                     '032', "
	cQuery +=  "                                     '033', "
	cQuery +=  "                                     '034', "
	cQuery +=  "                                     '035')) "
	cQuery +=  "AND     RA_SITFOLH = 'D' "
	cQuery +=  " "
	cQuery +=  "UNION ALL "
	cQuery +=  " "
	cQuery +=  "SELECT "
	cQuery +=  "        PH_QUANTC, "
	cQuery +=  "        SPH010.PH_DATA "
	cQuery +=  "FROM "
	cQuery +=  "        SPH010 "
	cQuery +=  "INNER JOIN "
	cQuery +=  "        SRA010 "
	cQuery +=  "ON "
	cQuery +=  "        SPH010.PH_MAT    = SRA010.RA_MAT "
	cQuery +=  "AND     SPH010.PH_FILIAL = SRA010.RA_FILIAL "
	cQuery +=  "INNER JOIN "
	cQuery +=  "        SP9010 "
	cQuery +=  "ON "
	cQuery +=  "        SPH010.PH_PD = SP9010.P9_CODIGO "
	cQuery +=  "WHERE "
	cQuery +=  "        ( "
	cQuery +=  "                SPH010.PH_PD IN ('007', "
	cQuery +=  "                                     '008', "
	cQuery +=  "                                     '008', "
	cQuery +=  "                                     '009', "
	cQuery +=  "                                     '010', "
	cQuery +=  "                                     '011', "
	cQuery +=  "                                     '012', "
	cQuery +=  "                                     '013', "
	cQuery +=  "                                     '014', "
	cQuery +=  "                                     '019', "
	cQuery +=  "                                     '020', "
	cQuery +=  "                                     '021', "
	cQuery +=  "                                     '032', "
	cQuery +=  "                                     '032', "
	cQuery +=  "                                     '033', "
	cQuery +=  "                                     '034', "
	cQuery +=  "                                     '035')) "
	cQuery +=  "AND     RA_SITFOLH <> 'D' "
	cQuery +=  " "

return cQuery

static function fSRA010()


	Local aArea  := GetArea()
	Local nAtual := 0
	Local nTotal := 0
	local cQuery := ""
	Local aValores:={}


	local cQuery := ""

	cQuery +=  "SELECT RA_FILIAL "
	cQuery +=  "	,RA_MAT "
	cQuery +=  "	,RA_NOME "
	cQuery +=  "	,RA_ADMISSA "
	cQuery +=  "	,RA_DEMISSA "
	cQuery +=  "	,SUBSTRING(RCC010.RCC_CONTEU, 1, 2) + '-' + SUBSTRING(RCC010.RCC_CONTEU, 3, 18) AS TIPO_RECISAO "
	cQuery +=  "	,SRA010.RA_RETORNO AS RETORNO "
	cQuery +=  "	,RA_VCTOEXP "
	cQuery +=  "	,RA_VCTEXP2 "
	cQuery +=  "	,SRA010.RA_SALARIO  "
	cQuery +=  "	,SRA010.RA_SITFOLH 	 "
	cQuery +=  "	,SRA010.RA_CATFUNC  "
	cQuery +=  "	,COALESCE(SUM(SR8010.R8_DURACAO), 0) AS MATERN_DOENÇA "
	cQuery +=  "FROM SRA010 "
	cQuery +=  "LEFT OUTER JOIN SR8010 ON SRA010.RA_MAT = SR8010.R8_MAT "
	cQuery +=  "	AND SRA010.RA_FILIAL = SR8010.R8_FILIAL "
	cQuery +=  "	AND SR8010.D_E_L_E_T_ = '' "
	cQuery +=  "LEFT OUTER JOIN SRG010 ON SRA010.RA_FILIAL = SRG010.RG_FILIAL "
	cQuery +=  "	AND SRA010.RA_MAT = SRG010.RG_MAT "
	cQuery +=  "	AND SRG010.D_E_L_E_T_ = '' "
	cQuery +=  "LEFT OUTER JOIN RCC010 ON RIGHT('000' + SRG010.RG_TIPORES, 3) = RIGHT('000' + RCC010.RCC_SEQUEN, 3) "
	cQuery +=  "	AND RCC010.D_E_L_E_T_ = '' "
	cQuery +=  "	AND RCC010.RCC_CODIGO = 'S043' "
	cQuery +=  "WHERE SRA010.D_E_L_E_T_ = '' "
	cQuery +=  "GROUP BY SRA010.RA_MAT "
	cQuery +=  "	,SRA010.RA_NOME "
	cQuery +=  "	,SRA010.RA_ADMISSA "
	cQuery +=  "	,SRA010.RA_DEMISSA "
	cQuery +=  "	,SRA010.RA_VCTOEXP "
	cQuery +=  "	,SRA010.RA_VCTEXP2 "
	cQuery +=  "	,SRA010.RA_SALARIO "
	cQuery +=  "	,SRA010.RA_FILIAL "
	cQuery +=  "	,SRA010.RA_SITFOLH "
	cQuery +=  "	,SRA010.RA_CATFUNC,RCC_CONTEU,	RA_RETORNO "

	Count To nTotal
	ProcRegua(nTotal)
	TcQuery cQuery New Alias cAliasTMP

	dbSelectArea(cAliasTMP)

	While !cAliasTMP->(EOF())
		aAdd(aValores, {cAliasTMP->RA_FILIAL,cAliasTMP->RA_MAT,cAliasTMP->RA_NOME,(cAliasTMP->RA_ADMISSA),(cAliasTMP->RA_DEMISSA)})
		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

		cAliasTMP->(dbSkip())
	EndDo
	cAliasTMP->(dbCloseArea())


return aValores

Static Function MenuDef()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	Local aRotina1 := {}
	
		
	
	AADD(aRotina, {"Cancelar"			, "U_EXEM992I"		, 0, 2, 0, .F. })
	
	AADD(aRotina, {"Gerar"			, "U_EXEM992I"		, 0, 3, 0, Nil })
	

	
	
Return( aRotina )