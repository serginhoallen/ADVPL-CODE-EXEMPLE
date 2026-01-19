#Include "Ctba500.Ch"
#Include "PROTHEUS.Ch"
#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB102FIN     º Autor ³ Bruno Silva        º Data ³  29/12/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³WF Integracao de titulos Virtuallis -> Protheus.            º±±
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para TNH                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB102FIN()
	// TRATAMENTO DE ERRO
	Private cErro


	Private cNome:="FB102FIN"
	Private cMailErro := ""
	Private _cServInt
	Private cDir:=""
	Private cDirLoc:=""
	Private _cLogInt:=""

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))

		Conout("Inicio da rotina FB102FIN - " + DTOC(Date())+' ' + Time())
				// ADICIONADO PARA NÃO COSUMIR LICENÇAS
		RPCSetType(3) //Nao consome licensas
		RpcSetEnv('01','01',,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automáticas
	//	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'FIN'  TABLES 'SE1,SE2'

	EndIf
	cMailErro := Alltrim(GetMv("MV_MAILFIN"))
	// Nome do banco intermediario
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	// Importacao Virtuallis > Protheus - Titulos a Receber


	Processa({|| FBIMPSE1()}, "Aguarde...")

	// Importacao Virtuallis > Protheus - Titulos a Pagar

	Processa({|| FBIMPSE2()}, "Aguarde...")

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		Conout("Final da rotina FB102FIN - " + DTOC(Date())+' ' + Time())
		RESET ENVIRONMENT
	EndIf

Return

// Rotina para importacao de titulos a receber
Static Function FBIMPSE1()

	Local cQry
	Local cEnt := Chr(13) + Chr(10)
	Local aErros := {}
	Local aArray := {}
	LOcal nW
	Local cFilAtu := cFilAnt // guarda a filial atual
	Local nAtual := 0
	Local nTotal := 0
	Local bError
	Local oError

	PRIVATE lMsErroAuto := .F.



	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	bError := ErrorBlock( { |oError| U_MyError( oError ) } )
	BEGIN SEQUENCE

		Conout("Buscando de titulos a receber - FBIMPSE1 - " + DTOC(Date())+' ' + Time())
		_cLogInt +="Buscando de titulos a receber - FBIMPSE1 - " + DTOC(Date())+' ' + Time() +cEnt
		// Selecao dos dados a serem importados
		cQry := " SELECT * FROM " + cEnt
		cQry += " [SERVER4]." + _cServInt + "CONTASRECEBER " + cEnt
		cQry += " WHERE IMPORT = 'N' " + cEnt
		cQry += " AND R_E_C_N_O_ = 0 " + cEnt
		_cLogInt +="QUERY EXECUTADA" + cEnt

		_cLogInt +=cQry + cEnt

		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TRB1", .F., .T.)

		dbSelectArea("SE1")
		SE1->(dbSetOrder(1)) // E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO

		dbSelectArea("TRB1")
		nTotal := TRB1->(RecCount())
		ProcRegua(nTotal)

		TRB1->(dbGoTop())
		While ! TRB1->(EOF())

			cFilAnt := TRB1->E1_FILIAL

			Conout("Processando titulo: " + TRB1->(E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO) + " - FBIMPSE1 - " + DTOC(Date())+' ' + Time())
			//	_cLogInt +="Processando titulo: " + TRB1->(E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO) + " - FBIMPSE1 - " + DTOC(Date())+' ' + Time()) + cEnt
			// Valida se o titulo nao existe na tabela SE1
			If SE1->(dbSeek( TRB1->(E1_FILIAL + E1_PREFIXO + E1_NUM) + PadL(Alltrim(TRB1->E1_PARCELA),2,'0') + TRB1->E1_TIPO ))
				cErro := ("O título " + TRB1->(E1_PREFIXO + E1_NUM) +  PadL(Alltrim(TRB1->E1_PARCELA),2,'0') + " da filial " + TRB1->E1_FILIAL +" já está importado.")
				_cLogInt +="O título " + TRB1->(E1_PREFIXO + E1_NUM) +  PadL(Alltrim(TRB1->E1_PARCELA),2,'0') + " da filial " + TRB1->E1_FILIAL +" já está importado." + cEnt
				Conout(cErro)
				//u_EnviaWF("Titulo a receber já importado - Rotina FBIMPSE1.",cErro, cMailErro)
				TRB1->(dbSkip())
				Loop
			EndIf
			nAtual++
			IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
			dDataBkp := dDatabase
			dDatabase := StoD(TRB1->E1_EMIS1)

			//{ "E1_LOJA"     , PadL(Alltrim(TRB1->E1_LOJA),2,'0')   , NIL },;

			// Cria registro na tabela
			aArray := { { "E1_FILIAL"   , TRB1->E1_FILIAL             , NIL },;
			{ "E1_PREFIXO"  , TRB1->E1_PREFIXO            , NIL },;
			{ "E1_NUM"      , TRB1->E1_NUM                , NIL },;
			{ "E1_PARCELA"  , PadL(Alltrim(TRB1->E1_PARCELA),2,'0'), NIL },;
			{ "E1_TIPO"     , TRB1->E1_TIPO               , NIL },;
			{ "E1_NATUREZ"  , TRB1->E1_NATUREZ            , NIL },;
			{ "E1_CLIENTE"  , TRB1->E1_CLIENTE            , NIL },;
			{ "E1_LOJA"     , TRB1->E1_LOJA               , NIL },;
			{ "E1_EMISSAO"  , StoD(TRB1->E1_EMISSAO)      , '.T.' },;
			{ "E1_VENCTO"   , StoD(TRB1->E1_VENCTO)       , NIL },;
			{ "E1_VENCREA"  , StoD(TRB1->E1_VENCREA)      , NIL },;
			{ "E1_EMIS1"    , dDatabase				      , '.T.' },;
			{ "E1_VENCORI"  , StoD(TRB1->E1_VENCORI)      , NIL },;
			{ "E1_VLCRUZ"   , TRB1->E1_VLCRUZ             , NIL },;
			{ "E1_VALOR"    , TRB1->E1_VALOR              , NIL } }

			MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)  // 3 - Inclusao , 4 - Alteração , 5 - Exclusão

			If lMsErroAuto
				_cLogInt += "******************************************************************************************************************************"
				_cLogInt += "MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)"
				aErro := GetAutoGRLog()
				For nW := 1 To Len(aErro)
					_cLogInt += aErro[nW] +CRLF
				Next nW
				_cLogInt += "******************************************************************************************************************************"
			EndIf
			dDatabase := dDataBkp

			If lMsErroAuto
				_cLogInt +="ERRO MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)"

				MostraErro(cDir, cNome + "_"+ TRB1->E1_NUM+"_ERRO.TXT" )


				If !Empty(cErro)
					//Alert(cErro)
					Conout(cErro)
					//u_EnviaWF("Erro - Rotina de importaçao de títulos a receber - FBIMPSE1.",aErros, cMailErro)
				EndIf

				cQry := " UPDATE [SERVER4]." + _cServInt + "[CONTASRECEBER] SET " + cEnt
				cQry += "     IMPORT  = 'E'," + cEnt
				cQry += "   IMPDATA = '"	+ DToC(MsDate()) + "', " + cEnt
				cQry += "   IMPHORA = '"	+ Time()         + "', " + cEnt
				cQry += "   R_E_C_N_O_ = "  + Str(SE1->(RecNo()))   + cEnt
				cQry += " WHERE " + cEnt
				cQry += " IMPORT  <> 'S'" + cEnt
				cQry += " AND E1_FILIAL    = '" + TRB1->E1_FILIAL + "'" + cEnt
				cQry += " AND E1_PREFIXO   = '" + TRB1->E1_PREFIXO + "'" + cEnt
				cQry += " AND E1_NUM       = '" + TRB1->E1_NUM + "'" + cEnt
				cQry += " AND E1_PARCELA   = '" + TRB1->E1_PARCELA + "'" + cEnt
				cQry += " AND E1_TIPO      = '" + TRB1->E1_TIPO + "'" + cEnt


				TCSQLExec (cQry)
				_cLogInt +=cQry + cEnt

				cErro := ""

			Else
				//MsgInfo("O título "+ TRB1->(E1_PREFIXO + E1_NUM + E1_PARCELA) + " foi incluído com sucesso!")
				Conout("O título "+ TRB1->(E1_PREFIXO + E1_NUM + E1_PARCELA) + " foi incluído com sucesso!")
				_cLogInt +="O título "+ TRB1->(E1_PREFIXO + E1_NUM + E1_PARCELA) + " foi incluído com sucesso!"
			Endif

			// Se importado, atualiza campo IMPORT da tabela CNTPAGAR
			If SE1->(dbSeek( TRB1->(E1_FILIAL + E1_PREFIXO + E1_NUM) + PadL(Alltrim(TRB1->E1_PARCELA),2,'0') + TRB1->E1_TIPO ))

				cQry := " UPDATE [SERVER4]." + _cServInt + "[CONTASRECEBER] SET " + cEnt
				cQry += "     IMPORT  = 'S'," + cEnt
				cQry += "   IMPDATA = '"	+ DToC(MsDate()) + "', " + cEnt
				cQry += "   IMPHORA = '"	+ Time()         + "', " + cEnt
				cQry += "   R_E_C_N_O_ = "  + Str(SE1->(RecNo()))   + cEnt
				cQry += " WHERE " + cEnt
				cQry += " IMPORT  <> 'S'" + cEnt
				cQry += " AND E1_FILIAL    = '" + TRB1->E1_FILIAL + "'" + cEnt
				cQry += " AND E1_PREFIXO   = '" + TRB1->E1_PREFIXO + "'" + cEnt
				cQry += " AND E1_NUM       = '" + TRB1->E1_NUM + "'" + cEnt
				cQry += " AND E1_PARCELA   = '" + TRB1->E1_PARCELA + "'" + cEnt
				cQry += " AND E1_TIPO      = '" + TRB1->E1_TIPO + "'" + cEnt

				_cLogInt +=cQry+ cEnt
				TCSQLExec (cQry)
			EndIf

			TRB1->(dbSkip())
		EndDo

		TRB1->(dbCloseArea())

		// Envia erros da importação
		If Len(aErros) > 0
			//u_EnviaWF("Erro - Importação de titulos a receber - FBIMPSE1.",aErros, cMailErro)
		EndIf

		//Restaura filial atual
		cFilAnt := cFilAtu

		RECOVER
		_cLogInt += "Erro ocorrido: " + cErro
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""

	END SEQUENCE
	ErrorBlock( bError )
	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return





// Rotina para importacao de titulos a pagar
Static Function FBIMPSE2()
	Local nW
	Local cQry
	Local cEnt := Chr(13) + Chr(10)
	Local aErros := {}
	LOCAl aArray := {}
	Local cErro := ""
	Local cFilAtu := cFilAnt // guarda a filial atual
	Local nAtual := 0
	Local nTotal := 0
	Local bError
	Local oError
	PRIVATE lMsErroAuto := .F.

	bError := ErrorBlock( { |oError| U_MyError( oError ) } )
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	BEGIN SEQUENCE

		Conout("Buscando de titulos a pagar - FBIMPSE2 - " + DTOC(Date())+' ' + Time())
		// Selecao dos dados a serem importados
		cQry := " SELECT * FROM " + cEnt
		cQry += " [SERVER4]." + _cServInt + "[CNTPAGAR] " + cEnt
		cQry += " WHERE IMPORT = 'N' " + cEnt
		//cQry += " AND R_E_C_N_O_ = 0 " + cEnt

		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TRB1", .F., .T.)

		dbSelectArea("SE2")
		SE2->(dbSetOrder(1)) // E2_FILIAL + E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE + E2_LOJA

		dbSelectArea("TRB1")
		nTotal := TRB1->(RecCount())
		ProcRegua(nTotal)
		TRB1->(dbGoTop())
		While ! TRB1->(EOF())

			cFilAnt := TRB1->E2_FILIAL

			Conout("Processando titulo: " + TRB1->(E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO) + " - FBIMPSE2 - " + DTOC(Date())+' ' + Time())

			// Valida se o titulo nao existe na tabela SE2
			If SE2->(dbSeek( TRB1->(E2_FILIAL + E2_PREFIXO + E2_NUM) + PadL(Alltrim(TRB1->E2_PARCELA),2,'0') + TRB1->E2_TIPO + TRB1->E2_FORNECE + PadL(Alltrim(TRB1->E2_LOJA),2,'0')  ))
				cErro := ("O título " + TRB1->(E2_PREFIXO + E2_NUM) +  PadL(Alltrim(TRB1->E2_PARCELA),2,'0') + " da filial " + TRB1->E2_FILIAL +" já está importado.")
				//Alert(cErro)
				Conout(cErro)
				//u_EnviaWF("Titulo a receber já importado - Rotina FBIMPSE2.",cErro, cMailErro)
				TRB1->(dbSkip())
				Loop
			EndIf
			nAtual++
			IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

			//{ "E2_LOJA"     , PadL(Alltrim(TRB1->E2_LOJA),2,'0')   , NIL },;


			// Cria registro na tabela
			aArray := { { "E2_FILIAL"   , TRB1->E2_FILIAL             , NIL },;
			{ "E2_PREFIXO"  , TRB1->E2_PREFIXO            , NIL },;
			{ "E2_NUM"      , TRB1->E2_NUM                , NIL },;
			{ "E2_PARCELA"  , PadL(Alltrim(TRB1->E2_PARCELA),2,'0'), NIL },;
			{ "E2_TIPO"     , TRB1->E2_TIPO               , NIL },;
			{ "E2_NATUREZ"  , TRB1->E2_NATUREZ            , NIL },;
			{ "E2_FORNECE"  , TRB1->E2_FORNECE            , NIL },;
			{ "E2_LOJA"     , TRB1->E2_LOJA               , NIL },;
			{ "E2_EMISSAO"  , StoD(TRB1->E2_EMISSAO)      , NIL },;
			{ "E2_VENCTO"   , StoD(TRB1->E2_VENCTO)       , NIL },;
			{ "E2_VENCREA"  , StoD(TRB1->E2_VENCREA)      , NIL },;
			{ "E2_EMIS1"    , StoD(TRB1->E2_EMIS1)        , '.T.' },;
			{ "E2_VENCORI"  , StoD(TRB1->E2_VENCORI)      , NIL },;
			{ "E2_VLCRUZ"   , TRB1->E2_VLCRUZ             , NIL },;
			{ "E2_IDCNAB"   , TRB1->E2_IDCNAB             , NIL },;
			{ "E2_VALOR"    , TRB1->E2_VALOR              , NIL } }

			MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			If lMsErroAuto

				IncProc("Erro  FINA050 " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
				_cLogInt += "******************************************************************************************************************************"
				_cLogInt += "MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)"
				aErro := GetAutoGRLog()
				For nW := 1 To Len(aErro)
					_cLogInt += aErro[nW] +CRLF
				Next nW
				_cLogInt += "******************************************************************************************************************************"
				MostraErro(cDir, cNome + "_"+ TRB1->E2_NUM+"_ERRO.TXT" )

				cQry := " UPDATE [SERVER4]." + _cServInt + "[CNTPAGAR] SET " + cEnt
				cQry += "     IMPORT  = 'E'," + cEnt
				cQry += "   IMPDATA = '"	+ DToC(MsDate()) + "', " + cEnt
				cQry += "   IMPHORA = '"	+ Time()         + "', " + cEnt
				cQry += "   R_E_C_N_O_ = "  + Str(SE2->(RecNo()))   + cEnt
				cQry += " WHERE " + cEnt
				cQry += " IMPORT  <> 'S'" + cEnt
				cQry += " AND E2_FILIAL    = '" + TRB1->E2_FILIAL + "'" + cEnt
				cQry += " AND E2_PREFIXO   = '" + TRB1->E2_PREFIXO + "'" + cEnt
				cQry += " AND E2_NUM       = '" + TRB1->E2_NUM + "'" + cEnt
				cQry += " AND E2_PARCELA   = '" + TRB1->E2_PARCELA + "'" + cEnt
				cQry += " AND E2_FORNECE   = '" + TRB1->E2_FORNECE + "'" + cEnt
				cQry += " AND E2_LOJA      = '" + TRB1->E2_LOJA + "'" + cEnt
				cQry += " AND E2_TIPO      = '" + TRB1->E2_TIPO + "'" + cEnt

				//	MemoWrite("C:\Temp\FBIMPSE2-Update5.txt",cQry )
				TCSQLExec (cQry)

				If !Empty(cErro)
					//Alert(cErro)
					Conout(cErro)
					//u_EnviaWF("Erro rotina FBIMPSE2.",aErros, cMailErro)
				EndIf
				cErro := ""

			Else
				//MsgInfo("O título "+ TRB1->(E2_PREFIXO + E2_NUM + E2_PARCELA) +" foi incluído com sucesso!")
				Conout("O título "+ TRB1->(E2_PREFIXO + E2_NUM + E2_PARCELA) +" foi incluído com sucesso!")
			Endif

			// Se importado, atualiza campo IMPORT da tabela CNTPAGAR

			//If SE2->(dbSeek( TRB1->(E2_FILIAL + E2_PREFIXO + E2_NUM) + PadL(Alltrim(TRB1->E2_PARCELA),2,'0') + TRB1->E2_TIPO + TRB1->E2_FORNECE + PadL(Alltrim(TRB1->E2_LOJA),2,'0')  ))
			If SE2->(dbSeek( TRB1->(E2_FILIAL + E2_PREFIXO + E2_NUM) + PadL(Alltrim(TRB1->E2_PARCELA),2,'0') + TRB1->E2_TIPO + TRB1->E2_FORNECE + TRB1->E2_LOJA  ))

				cQry := " UPDATE [SERVER4]." + _cServInt + "[CNTPAGAR] SET " + cEnt
				cQry += "     IMPORT  = 'S'," + cEnt
				cQry += "   IMPDATA = '"	+ DToC(MsDate()) + "', " + cEnt
				cQry += "   IMPHORA = '"	+ Time()         + "', " + cEnt
				cQry += "   R_E_C_N_O_ = "  + Str(SE2->(RecNo()))   + cEnt
				cQry += " WHERE " + cEnt
				cQry += " IMPORT  <> 'S'" + cEnt
				cQry += " AND E2_FILIAL    = '" + TRB1->E2_FILIAL + "'" + cEnt
				cQry += " AND E2_PREFIXO   = '" + TRB1->E2_PREFIXO + "'" + cEnt
				cQry += " AND E2_NUM       = '" + TRB1->E2_NUM + "'" + cEnt
				cQry += " AND E2_PARCELA   = '" + TRB1->E2_PARCELA + "'" + cEnt
				cQry += " AND E2_FORNECE   = '" + TRB1->E2_FORNECE + "'" + cEnt
				cQry += " AND E2_LOJA      = '" + TRB1->E2_LOJA + "'" + cEnt
				cQry += " AND E2_TIPO      = '" + TRB1->E2_TIPO + "'" + cEnt

				//MemoWrite("C:\Temp\FBIMPSE2-Update.txt",cQry )
				TCSQLExec (cQry)
			EndIf

			TRB1->(dbSkip())
		EndDo

		TRB1->(dbCloseArea())

		// Envia erros da importação
		If Len(aErros) > 0
			//u_EnviaWF("Erro - Importação de titulos a receber - FBIMPSE2.",aErros, cMailErro)
		EndIf

		//Restaura filial atual
		cFilAnt := cFilAtu

		RECOVER
		_cLogInt +="Erro ocorrido: " + cErro
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""

	END SEQUENCE
	ErrorBlock( bError )
	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return
