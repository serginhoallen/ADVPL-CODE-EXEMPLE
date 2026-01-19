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

User Function FB103INT()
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

	Local _cEnter		:= CHR(13) + CHR(10)

	Private _cServInt
	Private nHdl := 1


	conout("## FB103INT - Inicio Importação Notas de Compra")


	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("## FB103INT - SCHEDULE - " + DTOC(Date()) +' '+ Time() )
		RPCSetType(3) //Nao consome licensas
		RpcSetEnv('01','01',,,,GetEnvServer(),{ })
		//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA2,SCQ,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SB2,SF8,SF2,SD2,SE1,SE2,SE3,SE4,SE5,SC1,STJ,CT1,SC2,SED,SEV,SB6,SX5'
	EndIf

	_cAlias := GetNextAlias()
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
		nHdl := U__Sem101FAT("Geracao_pre_Nota_PROD_NOVOooo")
		If nHdl == 0
			conout("## FB103INT - GERACAO PRE-NOTA - JA ESTA EM USO.")

			RESET ENVIRONMENT
			Return
		Endif

	Else
		nHdl := U__Sem101FAT("Geracao_pre_Nota_PROD_NOVOooo")
		If nHdl == 0
			conout("## FB103INT - GERACAO PRE-NOTA - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf



	conout("## CLASSIFICANDO NOTAS PENDENTES ")
	_NotasP()
	conout("## FB103INT - Consulta NOTACABEC PRODUTOR- " + DTOC(Date()) +' '+ Time() )

	_cQuery := " SELECT TOP 6 * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	//	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT = 'N' "  + _cEnter
	_cQuery += " AND SF1.TEMISPROP = 'N' " + _cEnter
	_cQuery += " AND SF1.F1_TIPO NOT IN ('C','D')  ORDER BY SF1.UTC_DATETIME"

	conout(_cQuery)
	conout("##")
	conout("##")

	MemoWrite("C:\Temp\FB103INTUM.txt", _cQuery)

	TcQuery _cQuery NEW ALIAS (_cAlias)

	dbSelectArea("SA1")
	dbSelectArea("SA2")
	dbSelectArea("SB1")
	dbSelectArea("SF4")

	(_cAlias)->(dbGoTop())

	conout("## FB103INT - Início de Processamento NOTACABEC PRODUTOR- " + DTOC(Date()) +' '+ Time() )

	While !((_cAlias)->(EoF()))

		conout("## FB103INT - Processando Nota PRODUTOR: " + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE  )

		aErro := {}
		cNota := (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
		/*If cNota <>  cNotaAnt
		lRet := .T.
		cNotaAnt := cNota
		If !(_cAlias)->F1_TIPO $ 'DB'

		SA2->(DbSetOrder(1))

		If !SA2->(MsSeek(xFilial("SA2") + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))
		lRet := .F.
		aAdd(aErro, "Fornecedor não cadastrado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
		ELse
		If SA2->A2_MSBLQL == "1"
		lRet := .F.
		aAdd(aErro, "Fornecedor bloqueado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
		conout("## FB103INT - Fornecedor Bloqueado" + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA + " - " + DTOC(Date()) +' '+ Time() )
		EndIf
		Endif

		Else

		SA1->(DbSetOrder(1))
		If !SA1->(MsSeek(xFilial("SA1") + (_cAlias)->F1_FORNECE+(_cAlias)->F1_LOJA))
		lRet := .F.
		aAdd(aErro, "Cliente não cadastrado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA )
		EndIf

		Endif
		Endif		*/

		/*	If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))
		conout("##")
		conout("## FB103INT - Importa Produto se não existir: " + (_cAlias)->D1_COD  )
		//Importa produtos
		U_FB101PCP()

		// Verifica se o produto especificado não existe após a importação
		If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))
		conout("## FB103INT - Não importou produto: " + (_cAlias)->D1_COD  )
		lRet := .F.
		aAdd(aErro, "FB103INT - Produto não cadastrado : " + ((_cAlias)->D1_COD ) )
		Else
		conout("## FB103INT - Produto Importado: " + (_cAlias)->D1_COD  )
		EndIf
		EndIf	*/


		//Sleep( 1 )

		//If cNota <> (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
		If lRet
			_cQryGera  := "SELECT TOP 6  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
			_cQryGera  += " WHERE SF1.IMPORT = 'N' "  + _cEnter
			_cQryGera  += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
			_cQryGera  += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME"  + _cEnter

			_cQryClass := "SELECT TOP 6  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
			_cQryClass += " WHERE SF1.IMPORT = 'P' "  + _cEnter
			_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
			_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME"  + _cEnter

			conout(_cQryGera)
			conout("##")
			conout("##Gerar ")
			conout("##FB103INT - Chamando rotina FB101INT - Gerar Pré-Nota PRODUTOR no Registro: " + cNota)
			///	U_FB101INT(_cQryGera)  // Gera Pre nota

			conout(_cQryClass)
			conout("##")
			conout("##Classificar ")
			conout("##FB103INT - Chamando rotina FB102INT - Classificar Pré-Nota PRODUTOR no Registro: " + cNota)
			U_FB102INT(_cQryClass) // Classificação de Pré-Nota

		Else
			If len(aErro) > 0
				//		u_EnviaWF("Processo de importação de Pré-Notas - "+ DTOC(Date()) +' '+ Time(), aErro, Alltrim(GetMv("ML_EMSKA")))
				aErro := {}
			EndIf
		EndIf
		//	Else
		//	If len(aErro) > 0
		//	u_EnviaWF("Processo de importação de Pré-Notas - "+ DTOC(Date()) +' '+ Time(), aErro, Alltrim(GetMv("ML_EMSKA")))
		//aErro := {}
		//EndIf
		//EndIf
		(_cAlias)->(dbSkip())
	EndDo
	(_cAlias)->(dbCloseArea())

	conout("## FB103INT - FIM de Processamento NOTACABEC PRODUTOR- " + DTOC(Date()) +' '+ Time() )
	conout("##")
	conout("##")

	_cAlias		:= GetNextAlias()


	conout("## FB103INT - Início de Processamento NOTACABEC CONTRA NOTA - " + DTOC(Date()) +' '+ Time() )


	_cQuery := " SELECT TOP 6  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	//_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT = 'N' "  + _cEnter
	_cQuery += " AND SF1.TEMISPROP = 'S' "
	_cQuery += " AND SF1.F1_NFORIG <> ''  "
	_cQuery += " AND SF1.F1_SERORIG <> '' "
	_cQuery += " AND SF1.F1_TIPO NOT IN ('C','D') ORDER BY SF1.UTC_DATETIME" "

	MemoWrite("C:\Temp\FB103INTDOIS.txt", _cQuery)

	conout("## FB103INT - Consulta NOTACABEC CONTRA NOTA - " + DTOC(Date()) +' '+ Time() )
	conout(_cQuery)
	conout("##")
	conout("##")

	TcQuery _cQuery NEW ALIAS (_cAlias)

	//U_ShowTRB(_cAlias)
	(_cAlias)->(dbGoTOp())

	dbSelectArea("SA1")
	dbSelectArea("SA2")
	dbSelectArea("SB1")
	dbSelectArea("SF4")
	cNotaAnt := ""


	lcDaniFlag := .F.
	While !((_cAlias)->(EoF()))
		//Sleep(0100 )

		conout("## FB103INT Processando CONTRA NOTA: "+ (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE)
		aErro := {}
		cNota := (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
		dbSelectArea("SF1")
		dbSetOrder(1)
		//If MsSeek( (_cAlias) ->F1_FILIAL + (_cAlias) ->F1_NFORIG + (_cAlias) ->F1_SERORIG + (_cAlias) ->F1_FORNECE + (_cAlias) ->F1_LOJA)

		conout("## FB103INT Encontrou Nota de Origem(NOTA DE PRODUTOR) Nota: " +(_cAlias)->F1_NFORIG + " Serie: " + (_cAlias)->F1_SERORIG )

		/*	If cNota <> cNotaAnt

		lRet := .T.
		cNotaAnt := cNota

		If !(_cAlias)->F1_TIPO $ 'DB'

		SA2->(DbSetOrder(1))

		If !SA2->(MsSeek(xFilial("SA2") + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))
		lRet := .F.
		conout("## FB103INT - Fornecedor não cadastrado: " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA + " - " + DTOC(Date()) +' '+ Time() )
		aAdd(aErro, "Fornecedor não cadastrado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
		ELse
		If SA2->A2_MSBLQL == "1"
		lRet := .F.
		aAdd(aErro, "Fornecedor bloqueado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
		conout("## FB103INT - Fornecedor bloqueado " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA + " - " + DTOC(Date()) +' '+ Time() )
		EndIf
		Endif

		Else

		SA1->(DbSetOrder(1))
		If !SA1->(MsSeek(xFilial("SA1") + (_cAlias)->F1_FORNECE+(_cAlias)->F1_LOJA))
		lRet := .F.
		conout("## FB103INT - Cliente não cadastrado: " +  (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA )
		aAdd(aErro, "Cliente não cadastrado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA )
		EndIf

		Endif
		Endif

		If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))
		conout("##")
		conout("## FB103INT - Importa Produto se não existir: " + (_cAlias)->D1_COD  )

		//Importa produtos
		u_ProcProduto()

		// Verifica se o produto especificado não existe após a importação
		If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))
		conout("##")
		conout("## FB103INT - Produto não foi cadastrado: " + (_cAlias)->D1_COD  )

		lRet := .F.
		aAdd(aErro, "FB103INT - Produto não cadastrado : " + ((_cAlias)->D1_COD ) )
		EndIf
		EndIf
		*/



		//	If cNota <> (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
		If lRet
			_cQryGera  := "SELECT TOP 6  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
			_cQryGera  += " WHERE SF1.IMPORT = 'N' "  + _cEnter
			_cQryGera  += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
			_cQryGera  += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME"   + _cEnter

			_cQryClass := "SELECT TOP 6  * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
			_cQryClass += " WHERE SF1.IMPORT = 'P' "  + _cEnter
			_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
			_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' ORDER BY SF1.UTC_DATETIME "  + _cEnter

			conout(_cQryGera)
			conout("##")
			conout("##Gerar ")
			conout("##FB103INT - Chamando rotina FB101INT - Gerar Pré-Nota CONTRA NOTA no Registro: " + cNota)
			aRetorno := U_FB101INT(_cQryGera)

			conout("##")
			conout("Retorno Número Nota: " + aRetorno[1,1])
			conout("Retorno Série  Nota: " + aRetorno[1,2])
			conout("Retorno V=Verdadeiro ou F=Falso: " + aRetorno[1,3])

			If aRetorno[1,3] == "V"
				conout("##")
				conout("##FB103INT - Chamando rotina FB102INT - Classificar Pré-Nota CONTRA NOTA no Registro: " + cNota)
				U_FB102INT(_cQryClass,aRetorno)
			EndIf
		Else
			If Len(aErro) > 0
				//	U_EnviaWF("Processo de importação de Pré-Notas - "+ DTOC(Date()) +' '+ Time(), aErro, Alltrim(GetMv("ML_EMSKA")))
			EndIf
		EndIf

		//	EndIf
		//	Else
		//	lcDaniFlag := .T.
		//conout("## FB103INT Finalizada nota - Se existir mais, irá iniciar as próximas." )
		//EndIf

		If lcDaniFlag
			(_cAlias)->(dbSkip())
			lcDaniFlag := .F.
		EndIf
		(_cAlias)->(dbSkip())
	EndDo
	(_cAlias)->(dbCloseArea())
	conout("## Ajuste de Notas complemento")
	_NotasP()
	U_FB116INT()
	If nHdl > 0
		conout("## FB103INT ROTINA FINALIZADA - IRÁ LIBERAR O SEMÁFORO"  + DTOC(Date()) +' '+ Time())
		conout("##")
		conout("##")
		U__Sem101FAT(nHdl)
		nHdl := 0
	Endif
	// AJUSTE NOTAS  INTEGRAÇÃO
	//_NotasP()
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		RpcClearEnv()
	EndIf
Return


User Function _Sem101FAT(_xParam)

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

Return 0

Static  Function _NotasP()
	Local cQuery:=""
	Local _cQryClass:=""
	Local aRetorno :={}
	Local _cEnter		:= CHR(13) + CHR(10)
	Local _cQuery:=""
	lOCAL cDtHora:=""
	cQuery +=  "SELECT SF1.IMPDATA AS IMPDATA ,SF1.IMPHORA AS IMPHORA,_SF1.F1_STATUS AS _F1_STATUS , SF1.F1_FILIAL AS F1_FILIAL ,SF1.F1_DOC AS F1_DOC,SF1.F1_SERIE AS F1_SERIE,SF1.F1_FORNECE AS F1_FORNECE,SF1.F1_LOJA AS F1_LOJA, _SF1.F1_DOC AS _F1_DOC,_SF1.F1_SERIE AS _F1_SERIE
	cQuery +=  " FROM [SERVER4]." + _cServInt + "NOTACABEC AS SF1 "
	cQuery +=  " INNER JOIN SF1010 AS _SF1 ON SF1.F1_FILIAL COLLATE DATABASE_DEFAULT = _SF1.F1_FILIAL "
	cQuery +=  "	AND SF1.F1_FORNECE COLLATE DATABASE_DEFAULT = _SF1.F1_FORNECE "
	cQuery +=  "	AND SF1.F1_EMISSAO COLLATE DATABASE_DEFAULT = _SF1.F1_EMISSAO "
	cQuery +=  "	AND SF1.F1_TIPO COLLATE DATABASE_DEFAULT = _SF1.F1_TIPO "
	cQuery +=  "		AND SF1.F1_VALBRUT = _SF1.F1_VALBRUT "
	cQuery +=  " WHERE SF1.IMPORT = 'P' "
	cQuery +=  "	AND _SF1.D_E_L_E_T_ <> '*' "
	cQuery +=  "	AND SF1.D_E_L_E_T_ <> '*' "
	cQuery +=  "	AND SF1.F1_TIDVIRT=''"



	TcQuery cQuery New Alias "QRY"

	dbSelectArea("QRY")
	While !QRY->(EOF()) //Enquando não for fim de arquivo
		conout("## _NotasP ENCOTRAMOS NOTAS PARA AJUSTAR ")
		cDtHora:= SubStr( IMPDATA,7, 4 ) + SubStr( IMPDATA,4, 2 ) + SubStr( IMPDATA,1, 2 ) + SubStr( IMPHORA,1, 2 ) + cValToChar(val(SubStr( IMPHORA,4, 2 ))+ 5)+SubStr( IMPHORA,7, 2 )


		IF QRY-> _F1_STATUS=='' .AND.  (DTOS(DATE())+ SUBSTR(TIME(), 1, 2) +SUBSTR(TIME(), 4, 2) + SUBSTR(TIME(), 7, 2)) >cDtHora
			conout("## DOCUMENTO AINDA NÃO CLASSIFICADO ")
			_cQryClass := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
			_cQryClass += " WHERE SF1.IMPORT = 'P' "  + _cEnter
			_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + QRY->F1_FILIAL + QRY->F1_DOC + QRY->F1_SERIE + QRY->F1_FORNECE + QRY->F1_LOJA + "'" + _cEnter
			_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' "  + _cEnter
			cSerNF := '1'
			cNumNF := NxtSX5Nota('1', NIL, '2')
			AADD(aRetorno,{cNumNF,cSerNF,"V"})
			conout("## CLASSIFICANDO DOCUMENTO DE ENTRADA INICIO  ")
			U_FB102INT(_cQryClass,aRetorno)
			conout("## CLASSIFICANDO DOCUMENTO DE ENTRADA  FIM ")
		Else


			_cQuery := " "
			_cQuery += "UPDATE "+_cServInt+"NOTACABEC SET IMPORT='S',F1_TIDVIRT = '"+ QRY->F1_DOC +"', F1_DOC = '"+ PADR(QRY->_F1_DOC,9," ") +"', F1_SERIE = '" + PADR(_F1_SERIE,3," ") + "' "
			_cQuery += "WHERE F1_DOC = '" + QRY->F1_DOC + "' "
			_cQuery += "AND F1_SERIE = '" + QRY->F1_SERIE + "' "
			_cQuery += "AND F1_FORNECE = '" + QRY->F1_FORNECE + "' "
			_cQuery += "AND F1_LOJA = '" + QRY->F1_LOJA + "' "

			TCSQLExec(_cQuery)




			_cQuery := ""
			_cQuery += "UPDATE "+_cServInt+"NOTAITENS SET IMPORT='S',D1_TIDVIRT = '"+ QRY->F1_DOC  +"', D1_DOC = '"+ PADR(QRY->_F1_DOC,9," ") +"', D1_SERIE = '" + PADR(QRY->_F1_SERIE,3," ") + "' "
			_cQuery += "WHERE D1_DOC = '" + QRY->F1_DOC + "' "
			_cQuery += "AND D1_SERIE = '" + QRY->F1_SERIE + "' "
			_cQuery += "AND D1_FORNECE = '" + QRY->F1_FORNECE + "' "
			_cQuery += "AND D1_LOJA = '" + QRY->F1_LOJA + "' "
			TCSQLExec(_cQuery)
			conout("## AJUSTE DE DOCUMENTO JA CLASSIFICADO." +  QRY->F1_DOC )


		EndIf
		QRY->(dbSkip()) //Anda 1 registro pra frente
	EndDo

	QRY->(dbCloseArea()) //Fecha a área de trabalho







Return




