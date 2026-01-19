/*/{Protheus.doc} TRSF492
Efetua a exportacao de dados dos clientes.
@type function
 
@author Arthur Corso
@author Rhyan Macedo
@since 15/09/2016
@version 1.0
/*/
#Include 'Protheus.ch'
#Include 'Topconn.ch'
#Include 'Fileio.ch'
#Include 'RWMake.ch'
#Include 'Totvs.ch'
#Include 'Tbiconn.ch'

User Function TRSF492(aParam)
	
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Parambox()
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    Local aRet 		:= {}			  		// Guarda retorno do Parambox
    Local aParambox := {}		  			// Array com as perguntas
    Local bOk 		:= {||.T.}		  		// Validação dos campos
    Local aButtons 	:= {}		  			// "Outras ações"
    Local lCentered := .T.        			// Posicionamento central, se falso, utilizar posicionamento nPosX e nPosY.
    Local nPosX 	:= 0			  		// PosX
    Local nPosY 	:= 0			  		// PosY
    Local oDlg 		:= nil			  		// Objeto que cria a janela.
    Local cLoad 	:= "TRSF492_pbx"  		// Para iniciar com infos anteriores, botar nome arq aqui.
    Local lCanSave 	:= .T.         			// Se for usar cLoad, .T. para autorizar save.
    Local lUserSave := .T.	      			// Se eh por usuario as ultimas infos (cLoad), se .F., Traz em branco.
    Local lRet 		:= .F.			  		// Confirma ou Cancela a Janela.
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	//
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    Local cPath 	:= GetSrvProfString("RootPath", "\undefined") + "\system\"
    Local dDtIni	:= CToD("")
    Local dDtFim	:= CToD("")
    Local nH		:= 0
    Local nRad		:= 0
    Local nPer		:= 0
    Local cName		:= ""
    Local cCodExt	:= '000003'

    Private _lSchedule := .F.

    Conout('TRSF492')

    If ValType(aParam) == 'A' // Verifica se a chamada foi feita pelo Schedule

    	//RpcSetType(3)	// Não consome licensa
    	// RpcSetEnv(aParam[1],aParam[2],,,"TEC") // Empresa, Filial, Módulo
    	//RpcSetEnv(aParam[1],aParam[2], 'TRSC87', 'TRS@2020', 'TEC', , {'SX1', 'SX2', 'SX3', 'SX6', 'ZZE'}, , ,)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'TEC'  TABLES 'SX2'
    	
		ConOut("Preparando ambiente...")
    	
    	exportData( CtoD(""), CtoD(""), "", "", "", "")
    	
    	Return
    	
    	// ConOut(cValToChar(aParam[1]) + "-" + cValToChar(aParam[2]) + "-" + cValToChar(aParam[3]) + "-" + cValToChar(aParam[4]) + "-" + cValToChar(aParam[5]) + "-" + cValToChar(aParam[6]) + "-" + cValToChar(aParam[7]))
    	// ConOut(aParam[1])
    	// ConOut(aParam[2])
    	// ConOut(aParam[3])
    	// ConOut(aParam[4])
    	// ConOut(aParam[5])
    	// ConOut(aParam[6])
    	// ConOut(aParam[7])

  		// PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] TABLES 'SX1,SX2,SX3,SX6,ZZE' MODULO 'TEC'

    	Set(_SET_DATEFORMAT, 'dd/mm/yyyy')

    	_lSchedule := .T.
    	ConOut("Executando pelo Schedule")

    EndIf
    	
    If !_lSchedule // Manual

    	AADD( aParambox , { 1, "Nome do Arquivo"	, Space(50)		, "@!", "", "", ".T.", 50, .F.}) // GET
    	AADD( aParambox , { 6, "Local do arquivo"   , Space(50), , ,"AllwaysTrue()",95,.T.,"" ,"", GETF_LOCALHARD + GETF_RETDIRECTORY }) // FILE
	
    	If Parambox( aParambox, "Exportacao GoodData Clientes", @aRet, bOk, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
				
			cName	:= AllTrim(aRet[1])
			cPath 	:= AllTrim(aRet[2])
			
			// DebugOnly
	  		// cPath := '' 
	  		//

			oProcess := MsNewProcess():New({|| exportData( dDtIni, dDtFim, nPer, nRad, cPath, cName)}  , "Exportando" , "Aguarde..." , .F. )
	  		oProcess :Activate()

	  		// DebugOnly
			// U_TRSF512(cName + '.txt', cName + '.csv', cName + '.bat')
			//
	
		EndIf

	Else

		ConOut("Buscando Parametros")

		ZZE->(dbSetOrder(1)) // FILIAL + EXTRATOR

		ZZE->(MSSeek(xFilial("ZZE") + cCodExt))

		ConOut("Recebendo Parametros")
		// dDtIni := ZZE->ZZE_DTINI
		// dDtFim := ZZE->ZZE_DTFIM
		// nPer   := ZZE->ZZE_PERIOD
		// nRad   := ZZE->ZZE_NRAD
		cName  := Iif(Empty(ZZE->ZZE_NOME), ZZE->ZZE_NOME, cValToChar(ZZE->ZZE_NOME))

		// cPath := ''

		ConOut("Iniciando Extrator")
		exportData(dDtIni, dDtFim, nPer, nRad, cPath, cName)
		ConOut("Iniciando Upload")
		U_TRSF512('gdcliente.txt', 'gdcliente.csv', 'gdcliente.bat')


	EndIf

Return

Static Function exportData( dDtIni, dDtFim, nPer, nRad, cPath, cName)
		
	Local nL := 0
	Local nC := 0
	Local nH := -1
	Local nF := 0
	Local cTempDir := ''
	Local cFile := cPath + Iif(Empty(cName), 'gdcliente.csv', cName + ".csv")
	Local aPath := {}
	Local cEnter:= chr(13) + chr(10)
	Local dAux  := CToD("")
	Local cTemp := ''
	Local nLToW := 10
	Local nLine := 0
	Local cQuery:= ''
	Local aQuery:= {"A1_COD", "A1_NOME", "A1_MUN", "A1_EST", "A1_REGIAO"}
	Local aCab  := {"Codigo", "Nome", "Municipio", "Estado", "Regiao"}

	ConOut('Exportando dados...')

	aPath := StrToKArr(cFile, '\')	
	
	For nF := 1 To Len(aPath) - 1
			
		cTempDir += aPath[nF] + '\'
		
		If !ExistDir(cTempDir)
			
			MakeDir(cTempDir)
			
		EndIf
	
	Next
			
	ConOut('Arquivo: ' + cFile)

	If !File(cFile)
	
		nH := FCreate(cFile)
	
	Else
		
		FErase(cFile)
		// nH := FOpen(cFile, FO_READWRITE + FO_SHARED)
		nH := FCreate(cFile)
	
	EndIf

	ConOut("Handle:" + cValToChar(nH))

	If nH == -1
        
        ConOut("O Arquivo não foi criado:" + STR(FERROR()))

    EndIf

    FClose(nH)
		
	cQuery := "SELECT A1_COD, A1_NOME, A1_MUN, A1_EST, A1_REGIAO " + cEnter
	cQuery += "FROM " + RetSQLName("SA1") + " SA1 " + cEnter
	cQuery += "WHERE " + RetSqlCond("SA1") + " AND D_E_L_E_T_ = '' " + cEnter

	cQuery += "ORDER BY A1_COD "
	cQuery := ChangeQuery(cQuery)

	TCQuery cQuery New Alias "TRB"

	nL := TRB->(RecCount())
	TRB->(dbGoTop())

	If !_lSchedule

		oProcess :SetRegua2(nC)

	EndIf

	For nC := 1 To Len(aCab)

		// FWrite(nh, '"' + aCab[nC] + '"' + ';')
		cTemp += '"' + aCab[nC] + '"' + ';'

	Next

	// Escrever
	nH := FOpen(cFile, FO_READWRITE + FO_SHARED)
	FSeek(nH, 0, FS_END)
	ConOut("Handle: " + cValtoChar(nH))
	// ConOut("Problema ao gravar arquivo:" + STR(FERROR()))
	FWrite(nH, cTemp)
	cTemp := ''
	nLine := 0
	// 	

	// FWrite(nH, cEnter)
	cTemp += cEnter

	While !TRB->(EoF())

		If !_lSchedule

			oProcess :IncRegua2("Exportando  Clientes...")
			oProcess :SetRegua1(nC)

		EndIf

		For nC := 1 To Len(aQuery)

			If !_lSchedule

				oProcess :IncRegua1("Cliente: " + TRB->&(aQuery[1]))

			EndIf

			// FWrite(nH, '"' + AllTrim(TRB->&(aQuery[nC])) + '"' + ';')
			cTemp += '"' + AllTrim(TRB->&(aQuery[nC])) + '"' + ';'

		Next

		// FWrite(nH, cEnter)
		cTemp += cEnter
		nLine ++

		// Escrever
		If nLine >= nLToW .Or. Len(cTemp) >= 200

			FWrite(nH, cTemp)
			cTemp := ''
			nLine := 0

		EndIf
		//

		TRB->(dbSkip())

	End

	// Escrever
	FWrite(nH, cTemp)
	cTemp := ''
	nLine := 0
	//
	
	TRB->(dbCloseArea())

	FClose(nH)
			
Return