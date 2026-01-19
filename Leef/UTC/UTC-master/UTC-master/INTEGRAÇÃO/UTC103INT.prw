#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include 'fileio.ch'

/*
Integração NF entrada de compras
Usa os fontes abaixo:
U__SEM101FAT
U_FB101PCP
U_FB101INT
U_FB102INT
U_ENVIAWF
U_PROCPRODUTO
*/

user function FUTC103INT

	Local aTables:= {"SF1","SD1","SA1","SA2","SCQ","SB1","SF4","SB8","SC7","SC5","SC6","SD5","SB2","SF8","SF2","SD2","SE1","SE2","SE3","SE4","SE5","SC1","STJ","CT1","SC2","SED","SEV","SB6","SX5"}

	if rpcSetEnv("01","01","integracao","totvs@virtuallis",,GetEnvServer(),aTables,) //Abertura do ambiente em rotinas automáticas
		cAcesso     := ''
		__cInternet := nil
		oMainWnd    := tWindow():new(1,1,1,1)
		u_UTC103INT()
		rpcClearEnv()
	endif

return

User Function UTC103INT()
	Local aErro			:= {}
	Local lRet          := .T.
	Local _cAlias		:= ""
	Local _cQuery		:= ""
	Local _cQryGera		:= ""
	Local _cQryClass	:= ""
	Local aRetorno      := {}
	Local cNota			:= ""
	Local cNotaAnt	 	:= ""
	Local lcDaniFlag    := .F.
	Local aTables:= {"SF1","SD1","SA1","SA2","SCQ","SB1","SF4","SB8","SC7","SC5","SC6","SD5","SB2","SF8","SF2","SD2","SE1","SE2","SE3","SE4","SE5","SC1","STJ","CT1","SC2","SED","SEV","SB6","SX5"}
	Local _cEnter		:= CHR(13) + CHR(10)
	Local cSemafro:=""
	Private _cServInt
	Private nHdl := 1


	conout("## UTC103INT - Inicio Importação Notas de Compra")


	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("## UTC103INT - SCHEDULE - " + DTOC(Date()) +' '+ Time() )
		RPCSetType(3)  //Nao consome licensas
		RpcSetEnv("01","0101","integracao","totvs@virtuallis",,GetEnvServer(),aTables,) //Abertura do ambiente em rotinas automáticas
		//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD '"totvs@virtuallis"' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA2,SCQ,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SB2,SF8,SF2,SD2,SE1,SE2,SE3,SE4,SE5,SC1,STJ,CT1,SC2,SED,SEV,SB6,SX5'
	EndIf

	_cAlias := GetNextAlias()
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf



	conout("## CLASSIFICANDO NOTAS PENDENTES ")
	//_NotasP()
	conout("## UTC103INT - Consulta NOTACABEC PRODUTOR- " + DTOC(Date()) +' '+ Time() )

	_Ajusta()

	_cQuery := " SELECT TOP 1 * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	//	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT = 'N' "  + _cEnter
	_cQuery += " AND SF1.TEMISPROP = 'N' " + _cEnter
	_cQuery += " AND SF1.F1_TIDVIRT = '' " + _cEnter
	_cQuery += " AND SF1.F1_TIPO NOT IN ('C','D')  ORDER BY SF1.UTC_DATETIME;"

	conout(_cQuery)
	conout("##")
	conout("##")


	TcQuery _cQuery NEW ALIAS (_cAlias)

	dbSelectArea("SA1")
	dbSelectArea("SA2")
	dbSelectArea("SB1")
	dbSelectArea("SF4")

	(_cAlias)->(dbGoTop())

	conout("## UTC103INT - Início de Processamento NOTACABEC PRODUTOR- " + DTOC(Date()) +' '+ Time() )
	Sleep( 2000)
	While !((_cAlias)->(EoF()))
		conout("## UTC103INT - Processando Nota PRODUTOR: " + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE  )

		aErro := {}
		cNota := (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA


		cSemafro:="PreNota"+ ALLTRIM(cNota)
		nHdl := _SemUTC103(cSemafro)
		If nHdl == 0

			conout("## FB103INT - GERACAO PRE-NOTA - JA ESTA EM USO.")
			Sleep( 5000)
			RESET ENVIRONMENT
			Return
		Else
			_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTACABEC  "
			_cQuery +=" SET IMPORT ='I'  WHERE"
			_cQuery +=" IMPORT ='N'"
			_cQuery +=" AND F1_FILIAL ='"+ (_cAlias)->F1_FILIAL + "'"
			_cQuery +=" AND F1_DOC ='"+ (_cAlias)->F1_DOC+ "'"
			_cQuery +=" AND F1_SERIE ='"+(_cAlias)->F1_SERIE +"'"
			_cQuery +=" AND F1_FORNECE ='"+ (_cAlias)->F1_FORNECE+ "'"
			_cQuery +=" AND F1_LOJA ='" + (_cAlias)->F1_LOJA+ "'"
			_cQuery +=" AND F1_TIDVIRT = '' "

			If TCSQLExec(_cQuery) < 0
				conout("TCSQLError() " + TCSQLError())
				lRet 	:= .F.

			EndIf
			nSleep:= Randomize( 500, 2000 )
			conout("## Aguarde " + cvaltochar(nSleep) )
			Sleep(  nSleep)

			If lRet
				_cQryGera  := "SELECT  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
				_cQryGera  += " WHERE SF1.IMPORT = 'I' "  + _cEnter
				_cQryGera  += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
				_cQryGera  += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME"  + _cEnter

				_cQryClass := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
				_cQryClass += " WHERE SF1.IMPORT = 'P' "  + _cEnter
				_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
				_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME"  + _cEnter

				conout(_cQryGera)
				conout("##")
				conout("##Gerar ")
				conout("##UTC103INT - Chamando rotina FB101INT - Gerar Pré-Nota PRODUTOR no Registro: " + cNota)
				U_UTC101INT(_cQryGera)  // Gera Pre nota

				conout(_cQryClass)
				conout("##")
				conout("##Classificar ")
				conout("##UTC103INT - Chamando rotina FB102INT - Classificar Pré-Nota PRODUTOR no Registro: " + cNota)
				U_UTC102INT(_cQryClass) // Classificação de Pré-Nota
			EndIf
			(_cAlias)->(dbSkip())

			If nHdl > 0
				_SemUTC103(nHdl)
				nHdl := 0
			Endif
		Endif
		If nHdl > 0
			_SemUTC103(nHdl)
			nHdl := 0
		Endif
	EndDo
	(_cAlias)->(dbCloseArea())
	conout("## UTC103INT - FIM de Processamento NOTACABEC PRODUTOR- " + DTOC(Date()) +' '+ Time() )
	conout("##")
	conout("##")
	_cAlias		:= GetNextAlias()

	conout("## UTC103INT - Início de Processamento NOTACABEC CONTRA NOTA - " + DTOC(Date()) +' '+ Time() )

	nSleep:= Randomize( 50, 2000 )
	conout("## Aguarde " + cvaltochar(nSleep) )
	Sleep(  nSleep)
	_cQuery := " SELECT TOP 1 * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	//	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT = 'N' "  + _cEnter
	_cQuery += " AND SF1.TEMISPROP = 'S' " + _cEnter
	_cQuery += " AND SF1.F1_NFORIG <> ''  " + _cEnter
	_cQuery += " AND SF1.F1_SERORIG <> '' " + _cEnter
	_cQuery += " AND SF1.F1_TIDVIRT = '' " + _cEnter
	_cQuery += " AND SF1.F1_TIPO NOT IN ('C','D')  ORDER BY SF1.UTC_DATETIME;"


	conout("## UTC103INT - Consulta NOTACABEC CONTRA NOTA - " + DTOC(Date()) +' '+ Time() )
	conout(_cQuery)
	conout("##")
	conout("##")

	TcQuery _cQuery NEW ALIAS (_cAlias)


	(_cAlias)->(dbGoTOp())

	dbSelectArea("SA1")
	dbSelectArea("SA2")
	dbSelectArea("SB1")
	dbSelectArea("SF4")
	cNotaAnt := ""


	lcDaniFlag := .F.

	While !((_cAlias)->(EoF()))


		conout("## UTC103INT Processando CONTRA NOTA: "+ (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE)
		aErro := {}
		cNota := (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA


		cSemafro:="PreNota"+ AllTrim(cNota)
		nHdl := _SemUTC103(cSemafro)
		If nHdl == 0
			conout("## FB103INT - GERACAO PRE-NOTA - JA ESTA EM USO.")
			Sleep( 5000)
			RESET ENVIRONMENT
			Return

		Else
			_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTACABEC  "
			_cQuery +=" SET IMPORT ='I'  WHERE"
			_cQuery +=" IMPORT ='N'"
			_cQuery +=" AND F1_FILIAL ='"+ (_cAlias)->F1_FILIAL + "'"
			_cQuery +=" AND F1_DOC ='"+ (_cAlias)->F1_DOC+ "'"
			_cQuery +=" AND F1_SERIE ='"+(_cAlias)->F1_SERIE +"'"
			_cQuery +=" AND F1_FORNECE ='"+ (_cAlias)->F1_FORNECE+ "'"
			_cQuery +=" AND F1_LOJA ='" + (_cAlias)->F1_LOJA+ "'"
			_cQuery += "AND F1_TIDVIRT = '' "
			_cQuery += " AND TEMISPROP = 'S' "
			_cQuery += " AND F1_NFORIG <> ''  "
			_cQuery += " AND F1_SERORIG <> '' "

			If TCSQLExec(_cQuery) < 0
				conout("TCSQLError() " + TCSQLError())
				lRet 	:= .F.
			EndIf
			nSleep:= Randomize( 500, 2000 )
			conout("## Aguarde " + cvaltochar(nSleep) )
			Sleep(  nSleep)



			dbSelectArea("SF1")
			dbSetOrder(1)
			conout("## UTC103INT Encontrou Nota de Origem(NOTA DE PRODUTOR) Nota: " +(_cAlias)->F1_NFORIG + " Serie: " + (_cAlias)->F1_SERORIG )

			If lRet
				_cQryGera  := "SELECT  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
				_cQryGera  += " WHERE SF1.IMPORT = 'I' "  + _cEnter
				_cQryGera  += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
				_cQryGera  += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME"   + _cEnter

				_cQryClass := "SELECT  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
				_cQryClass += " WHERE SF1.IMPORT = 'P' "  + _cEnter
				_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
				_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME "  + _cEnter

				conout(_cQryGera)
				conout("##")
				conout("##Gerar ")
				conout("##UTC103INT - Chamando rotina FB101INT - Gerar Pré-Nota CONTRA NOTA no Registro: " + cNota)
				aRetorno := U_UTC101INT(_cQryGera)

				conout("##")
				conout("Retorno Número Nota: " + aRetorno[1,1])
				conout("Retorno Série  Nota: " + aRetorno[1,2])
				conout("Retorno V=Verdadeiro ou F=Falso: " + aRetorno[1,3])

				If aRetorno[1,3] == "V"
					conout("##")
					conout("##UTC103INT - Chamando rotina FB102INT - Classificar Pré-Nota CONTRA NOTA no Registro: " + cNota)
					U_UTC102INT(_cQryClass,aRetorno)
				EndIf

			EndIf
			If lcDaniFlag
				(_cAlias)->(dbSkip())
				lcDaniFlag := .F.
			EndIf
			(_cAlias)->(dbSkip())

			If nHdl > 0
				_SemUTC103(nHdl)
				nHdl := 0
			Endif

		EndIf

		If nHdl > 0
			_SemUTC103(nHdl)
			nHdl := 0
		Endif
	EndDo
	(_cAlias)->(dbCloseArea())

	//_Ajusta()

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		RpcClearEnv()
	EndIf
Return
Static Function _SemUTC103(_xParam)

	local _nHdl      := 0
	local _sArq      := ""
	local _sDados    := ""
	local _nTamDado  := 20
	local _lTenta    := .T.
	local _sProcesso := ""

	//conout("Função: SEM101FAT 01")

	// Se o parametro informado for do tipo caracter, entendo que seja a descricao/codigo
	// do processo a ser bloqueado. Usarei esse codigo na criacao do arquivo de bloqueio.
	// Se o parametro informado for do tipo numero, entendo que seja o 'handle' do
	// arquivo de lock criado na chamada anterior e que deverah, portanto, ser desbloqueado.
	if valtype (_xParam) == "C"
		_sProcesso = _xParam
		_sArq := "\semaforo\" + procname () + "_" + alltrim (_xParam) + ".lck"
	elseif valtype (_xParam) == "N"
		FClose (_xParam)
		return 0
	else
		msgconout ("Programa " + procname () + " recebeu parametro incorreto da funcao " + procname (1))
		return 0
	endif

	//conout("Função: SEM101FAT 02")

	// Cria o arquivo, caso ainda nao exista.
	if !file (_sArq)
		_nHdl = FCreate (_sArq)
		if _nHdl == -1
			conout ("Erro na criacao do arquivo de semaforo " + _sArq)
			return 0
		else
			FClose (_nHdl)

		endif
	endif

	//conout("Função: SEM101FAT 03")

	// Tenta abrir o arquivo para gravacao
	_lTenta = .T.
	do while _lTenta

		//conout("Função: SEM101FAT LOOP")

		_nHdl = FOpen (_sArq, FO_WRITE + FO_DENYWRITE)
		if _nHdl == -1
			conout("Nao consegui abrir para gravacao")
			Return 0
			//_nHdl = FOpen (_sArq, FO_READ + FO_SHARED)
			//if _nHdl == -1
			//      conout ("Processo '" + _sProcesso + "' bloqueado. Nao foi possivel abrir o arquivo de bloqueio para saber qual o usuario que esta' bloqueando. Nome do arquivo: " + _sArq)
			//      return 0

			//else
			//      FClose (_nHdl)
			//      Return _nHdl
			//endif
		else
			//            conout ("consegui abrir para gravacao")
			_sDados := padr (left ("Geração Ordem de Serviço",     _nTamDado), _nTamDado, " ")
			_sDados += padr (left (getcomputername (),             _nTamDado), _nTamDado, " ")
			_sDados += padr (left (dtoc (date ()) + "-" + time (), _nTamDado), _nTamDado, " ")
			_sDados += padr (left (procname (1),                   _nTamDado), _nTamDado, " ")
			fwrite (_nHdl, _sDados)
			return _nHdl
		endif
	enddo

	//conout("Função: SEM101FAT FIM")

Return

Static Function _Ajusta()
	Local _cQryClass:=""
	Local cDocF1:=""
	Local _cEnter		:= CHR(13) + CHR(10)
	Local aRetorno:={}
	Local cDir:=""
	Local cNome:="UTC103INT_"
	Local cDirLoc:=""
	Local _cLogInt := ""
	Local bCont:= .F.
	Local _cSemafro:=""
	Local bSF1:= .F.
	Local _cQuery:=""
	Local _cNota:=""
	Local _nHdl := 0
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	_cQuery := " SELECT TOP 1  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	//	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT NOT IN ('N','S','E')  AND DATEDIFF(MINUTE,UTC_DATETIME,GETDATE())>10 "  + _cEnter
	TcQuery _cQuery NEW ALIAS QRY
	_cLogInt:="SQL QUE SERA EXECUTADO:" + _cEnter
	_cLogInt:=_cQuery + _cEnter

	While !(QRY->(EoF()))

		_cNota := QRY->F1_FILIAL + QRY->F1_DOC + QRY->F1_SERIE + QRY->F1_FORNECE + QRY->F1_LOJA
		_cSemafro:="AJUSTAPRENOTA"+ ALLTRIM(_cNota)
		_nHdl := _SemUTC103(_cSemafro)

		If _nHdl == 0
			conout("## FB103INT - GERACAO PRE-NOTA - JA ESTA EM USO.")
			Sleep( 5000)
		Else

			cDir:=U_CriarPasta(cDirLoc)
			_cLogInt += 	U_CAB_LOG()
			bCont:= .T.
			If AllTrim(QRY->F1_ESPECIE)="NFP" .AND. Empty(QRY->F1_TIDVIRT)
				cDocF1:=QRY->F1_DOC
			ElseIf Empty(QRY->F1_TIDVIRT)
				cDocF1:=QRY->F1_DOC
			Else
				cDocF1:=QRY->F1_TIDVIRT
			EndIf
			cNome:=cNome + cDocF1
			_cLogInt:="ESPECIE DA NOTA " + QRY->F1_ESPECIE + _cEnter
			_cLogInt:="F1_TIDVIRT DA NOTA " + QRY->F1_ESPECIE + _cEnter


			_cQuery := "SELECT * FROM SF1010 s WHERE

			_cQuery +="(s.F1_FILIAL='"+ QRY->F1_FILIAL + "' "
			_cQuery +=" AND s.F1_DOC='"+ QRY->F1_DOC + "' "
			_cQuery +=" AND s.F1_SERIE='"+ QRY->F1_FORNECE+ "' "
			_cQuery +=" AND s.F1_FORNECE='"+ QRY->F1_FORNECE+ "' "
			_cQuery +=" AND s.F1_LOJA='" + QRY->F1_LOJA+ "'"
			_cQuery +=" AND s.F1_EMISSAO='" + QRY->F1_EMISSAO+ "') OR "
			_cQuery +="(s.F1_FILIAL='"+ QRY->F1_FILIAL + "' "
			_cQuery +=" AND s.F1_FORNECE='"+ QRY->F1_FORNECE+ "' "
			_cQuery +=" AND s.F1_LOJA='" + QRY->F1_LOJA+ "'"
			_cQuery +=" AND s.F1_EMISSAO='" + QRY->F1_EMISSAO+ "'
			_cQuery +=" AND s.F1_ESPECIE='" + QRY->F1_ESPECIE+ "'"
			_cQuery +=" AND s.F1_VALBRUT IN(" + str(QRY->F1_VALBRUT)+ ",0))"

			TcQuery _cQuery New Alias "_SF1"
			dbSelectArea('_SF1')

			While !_SF1->(EOF())

				bSF1:= .T.
				_cLogInt:="ENCONTRADO NOTA : " + QRY->F1_FILIAL+cDocF1+QRY->F1_SERIE+QRY->F1_FORNECE+QRY->F1_LOJA + _cEnter


				If _SF1->F1_STATUS="A"
					/*                                                    */
					_cLogInt:="DOCUMENTO JA CLASSIFICADO." + _cEnter
					_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTACABEC  "
					_cQuery +=" SET IMPORT ='S'  WHERE"
					_cQuery +="  F1_FILIAL ='"+ _SF1->F1_FILIAL + "'"
					_cQuery +=" AND F1_DOC ='"+ cDocF1+ "'"
					_cQuery +=" AND F1_SERIE IN('"+_SF1->F1_SERIE +"','')"
					_cQuery +=" AND F1_FORNECE ='"+ _SF1->F1_FORNECE+ "'"
					_cQuery +=" AND F1_LOJA ='" + _SF1->F1_LOJA+ "'"
					_cLogInt:="***************************************************************"+ _cEnter
					_cLogInt:=_cQuery+ _cEnter
					_cLogInt:="***************************************************************"+ _cEnter
					If TCSQLExec(_cQuery) < 0
						conout("TCSQLError() " + TCSQLError())
						lRet 	:= .F.
					Else
						_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTAITENS  "
						_cQuery +=" SET IMPORT ='S'  WHERE"
						_cQuery +=" D1_FILIAL ='"+ _SF1->F1_FILIAL + "'"
						_cQuery +=" AND D1_DOC ='"+ cDocF1+ "'"
						_cQuery +=" AND D1_SERIE IN('"+_SF1->F1_SERIE +"','')"
						_cQuery +=" AND D1_FORNECE ='"+ _SF1->F1_FORNECE+ "'"
						_cQuery +=" AND D1_LOJA ='" + _SF1->F1_LOJA+ "'"
						_cLogInt:="***************************************************************"+ _cEnter
						_cLogInt:=_cQuery+ _cEnter
						_cLogInt:="***************************************************************"+ _cEnter
						If TCSQLExec(_cQuery) < 0
							conout("TCSQLError() " + TCSQLError())
							lRet 	:= .F.
							_cLogInt:="ERRO NO SQL:"+ _cEnter
							_cLogInt:=_cQuery + _cEnter
						Else
							lRet 	:= .T.
						EndIf
					EndIf
				Else
					/*                                                    */
					_cLogInt:="DOCUMENTO NÃO CLASSIFICADO." + _cEnter

					_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTACABEC  "
					_cQuery +=" SET IMPORT ='P'  WHERE"
					_cQuery +=" F1_FILIAL ='"+ _SF1->F1_FILIAL + "'"
					_cQuery +=" AND F1_DOC ='"+ cDocF1+ "'"
					_cQuery +=" AND F1_SERIE ='"+_SF1->F1_SERIE +"'"
					_cQuery +=" AND F1_FORNECE ='"+ _SF1->F1_FORNECE+ "'"
					_cQuery +=" AND F1_LOJA ='" + _SF1->F1_LOJA + "'"
					_cLogInt:="***************************************************************"+ _cEnter
					_cLogInt:=_cQuery+ _cEnter
					_cLogInt:="***************************************************************"+ _cEnter
					If TCSQLExec(_cQuery) < 0
						conout("TCSQLError() " + TCSQLError())
						lRet 	:= .F.
						_cLogInt:="ERRO NO SQL:"+ _cEnter
						_cLogInt:=_cQuery+ _cEnter
					Else
						lRet 	:= .T.
						_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTAITENS  "
						_cQuery +=" SET IMPORT ='P'  WHERE"
						_cQuery +=" D1_FILIAL ='"+ _SF1->F1_FILIAL + "'"
						_cQuery +=" AND D1_DOC ='"+ cDocF1+ "'"
						_cQuery +=" AND D1_SERIE ='"+_SF1->F1_SERIE +"'"
						_cQuery +=" AND D1_FORNECE ='"+ _SF1->F1_FORNECE+ "'"
						_cQuery +=" AND D1_LOJA ='" + _SF1->F1_LOJA + "'"
						_cLogInt:="***************************************************************"+ _cEnter
						_cLogInt:=_cQuery+ _cEnter
						_cLogInt:="***************************************************************"+ _cEnter
						If TCSQLExec(_cQuery) < 0
							conout("TCSQLError() " + TCSQLError())
							lRet 	:= .F.
							_cLogInt:="ERRO NO SQL:" + _cEnter
							_cLogInt:=_cQuery + _cEnter
						Else
							lRet 	:= .T.
						EndIf
					EndIf
					_cLogInt:="CHAMA TELA DE CLASSIFICAÇÃO"
					_cQryClass := "SELECT  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "
					_cQryClass += " WHERE SF1.IMPORT = 'P' "
					_cQryClass +=" AND F1_DOC ='"+ cDocF1+ "'"
					_cQryClass +=" AND F1_SERIE ='"+_SF1->F1_SERIE +"'"
					_cQryClass +=" AND F1_FORNECE ='"+ _SF1->F1_FORNECE+ "'"
					_cQryClass +=" AND F1_LOJA ='" + _SF1->F1_LOJA + "'"
					_cLogInt:=_cQryClass
					AADD(aRetorno,{cDocF1,_SF1->F1_SERIE,"V"})
					_cLogInt:="INICIO U_UTC102INT " + _cEnter
					U_UTC102INT(_cQryClass,aRetorno)
					_cLogInt:="FIM U_UTC102INT " + _cEnter
				EndIf
				_SF1->(dbSkip())
			EndDo
			_SF1->(dbCloseArea())


			If Empty(QRY->F1_TIDVIRT) .AND. !bSF1
				_cLogInt:="QRY->F1_TIDVIRT EM BRANCO: + _cEnter
				_cLogInt:="O DOCUMENTO SERA ENVIADO NOVAMENTE PARA A INTEGRAÇÃO:
				_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTACABEC"
				_cQuery +=" SET IMPORT ='N' ,F1_TIDVIRT='' WHERE"
				_cQuery +=" F1_FILIAL ='"+ QRY->F1_FILIAL + "'"
				_cQuery +=" AND F1_DOC ='"+ cDocF1+ "'"
				_cQuery +=" AND F1_SERIE ='"+QRY->F1_SERIE +"'"
				_cQuery +=" AND F1_FORNECE ='"+ QRY->F1_FORNECE+ "'"
				_cQuery +=" AND F1_LOJA ='" + QRY->F1_LOJA+ "'"
				_cLogInt:="***************************************************************"+ _cEnter
				_cLogInt:=_cQuery+ _cEnter
				_cLogInt:="***************************************************************"+ _cEnter
				If TCSQLExec(_cQuery) > 0
					conout("TCSQLError() " + TCSQLError())
					lRet 	:= .F.
				ELSE
					_cQuery :=" UPDATE [SERVER4]." + _cServInt + "NOTAITENS  "
					_cQuery +=" SET IMPORT ='N'  WHERE"
					_cQuery +=" D1_FILIAL ='"+ QRY->F1_FILIAL + "'"
					_cQuery +=" AND D1_DOC ='"+ cDocF1+ "'"
					_cQuery +=" AND D1_SERIE ='"+QRY->F1_SERIE +"'"
					_cQuery +=" AND D1_FORNECE ='"+ QRY->F1_FORNECE+ "'"
					_cQuery +=" AND D1_LOJA ='" + QRY->F1_LOJA+ "'"
					If TCSQLExec(_cQuery) < 0
						conout("TCSQLError() " + TCSQLError())
						lRet 	:= .F.
					Else
						lRet 	:= .T.
					EndIf
				EndIf

			Else
				_cLogInt:="QRY->F1_TIDVIRT COM VALOR: "+ _cEnter

			Endif


			QRY->(dbSkip())
			conout(_cLogInt)
			/*IF _cLogInt <>"" .AND. bCont = .T.
			U_LOGNOVO (cDir,cNome,_cLogInt)
			_cLogInt:=""
			EndIf*/
			If _nHdl > 0
				_SemUTC103(_nHdl)
				_nHdl := 0
			Endif
		EndIf

		If _nHdl > 0
			_SemUTC103(_nHdl)
			_nHdl := 0
		Endif
	EndDo
	QRY->(dbCloseArea())

Return





