#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include 'fileio.ch'

/*
Integração NF entrada complementar
Usa os fontes abaixo:
U__SEM101FAT
U_PROCPRODUTO
U_FB117INT
U_FB118INT
//u_EnviaWF
*/

User Function FB116INT()
	Local aErro			:= {}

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
	Private nHdl := 0



	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando Processo de geração e classificação de pré-notas - FB116INT - " + DTOC(Date()) +' '+ Time() )
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA2,SCQ,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SB2,SF8,SF2,SD2,SE1,SE2,SE3,SE4,SE5,SC1,STJ,CT1,SC2,SED,SEV,SB6,SX5'
	EndIf

	conout("## FB116INT - Carregando parametro MV_BASEINT " + DTOC(Date()) +' '+ Time() )

	_cAlias := GetNextAlias()
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
		nHdl := U__Sem101FAT("Complemento_dev_pre_Nota_PROD")
		If nHdl == 0
			conout("COMPLEMENTO dev PRE-NOTA - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

	Else
		nHdl := U__Sem101FAT("Complemento_dev_pre_Nota_PROT")
		If nHdl == 0
			conout("COMPLEMENTO - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	conout("## FB116INT - Gerando Query NOTACABEC - " + DTOC(Date()) +' '+ Time() )

	_cQuery := " SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE =  SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT = 'N' "  + _cEnter
	_cQuery += " AND SF1.TEMISPROP = 'N' "
	_cQuery += " AND SF1.F1_NFORIG <> ''  "
	_cQuery += " AND SF1.F1_SERORIG <> '' "
	_cQuery += " AND SF1.F1_TIPO = 'C' "

	conout(_cQuery +' - '+ DTOC(Date()) +' '+ Time() )

	MemoWrite("C:\Temp\FB116INTUM.txt", _cQuery)

	TcQuery _cQuery NEW ALIAS (_cAlias)

	dbSelectArea("SA1")
	dbSelectArea("SA2")
	dbSelectArea("SB1")
	dbSelectArea("SF4")

	(_cAlias)->(dbGoTop())


	While !((_cAlias)->(EoF()))

		conout("## FB116INT - Processando: " + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + " - " + DTOC(Date()) +' '+ Time() )

		aErro := {}

		conout(Len((_cAlias)->F1_SERIE))
		conout(cNota)
		cNota := (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA

		If cNota <>  cNotaAnt
			lRet := .T.
			cNotaAnt := cNota

			SA2->(DbSetOrder(1))

			If !SA2->(MsSeek(xFilial("SA2") + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))
				lRet := .F.
				aAdd(aErro, "Fornecedor não cadastrado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
			ELse
				If SA2->A2_MSBLQL == "1"
					lRet := .F.
					aAdd(aErro, "Fornecedor bloqueado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
					conout("## FB116INT - Fornecedor bloqueado " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA + " - " + DTOC(Date()) +' '+ Time() )
				EndIf
			Endif

		Endif

		If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))

			//Importa produtos
			u_ProcProduto()

			// Verifica se o produto especificado não existe após a importação
			If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))
				lRet := .F.
				aAdd(aErro, "FB116INT - Produto não cadastrado : " + ((_cAlias)->D1_COD ) )
			EndIf
		EndIf


		(_cAlias)->(dbSkip())
		If cNota <> (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
			If lRet
				_cQryGera  := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
				_cQryGera  += " WHERE SF1.IMPORT = 'N' "  + _cEnter
				_cQryGera  += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
				_cQryGera  += "   AND SF1.D_E_L_E_T_ <> '*' "  + _cEnter

				_cQryClass := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
				_cQryClass += " WHERE SF1.IMPORT = 'N' "  + _cEnter
				_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
				_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' "  + _cEnter

				U_FB117INT(_cQryGera)  // Gera Pre nota

				conout("FB116INT - Chamando rotina FB111INT - "+ DTOC(Date())+ ' '+ Time())
				conout(_cQryClass)
				U_FB118INT(_cQryClass) // Classificação de Pré-Nota

			Else
				If len(aErro) > 0
					//u_EnviaWF("Processo de importação de Pré-Notas - "+ DTOC(Date()) +' '+ Time(), aErro, Alltrim(GetMv("ML_EMSKA")))
					aErro := {}
				EndIf
			EndIf
		Else
			If len(aErro) > 0
				//u_EnviaWF("Processo de importação de Pré-Notas - "+ DTOC(Date()) +' '+ Time(), aErro, Alltrim(GetMv("ML_EMSKA")))
				aErro := {}
			EndIf
		EndIf

	EndDo
	(_cAlias)->(dbCloseArea())

	_cAlias		:= GetNextAlias()

	_cQuery := " SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 " + _cEnter
	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "NOTAITENS SD1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_FORNECE = SF1.F1_FORNECE AND SD1.D1_LOJA = SF1.F1_LOJA "
	_cQuery += " WHERE SF1.IMPORT = 'N' "  + _cEnter
	_cQuery += " AND SF1.TEMISPROP = 'S' "
	_cQuery += " AND SF1.F1_NFORIG <> ''  "
	_cQuery += " AND SF1.F1_SERORIG <> '' "
	_cQuery += " AND SF1.F1_TIPO = 'C' "

	MemoWrite("C:\Temp\FB116INTDOIS.txt", _cQuery)

	conout(_cQuery + " " + DTOC(Date()) +' '+ Time() )

	TcQuery _cQuery NEW ALIAS (_cAlias)

	//U_ShowTRB(_cAlias)
	(_cAlias)->(dbGoTOp())

	dbSelectArea("SA1")
	dbSelectArea("SA2")
	dbSelectArea("SB1")
	dbSelectArea("SF4")
	cNotaAnt := ""
	conout("##Montou Query")
	lcDaniFlag := .F.
	While !((_cAlias)->(EoF()))

		conout("##Entrou QUery")
		conout("Processando NF: "+ (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA + " " + DTOC(Date()) +' '+ Time() )
		aErro := {}
		cNota := (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
		SF2->(dbSetOrder(1))

		SA2->(dbSetOrder(1))
		SA2->(MsSeek(xfilial('SA2')+(_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))

		SA1->(DbSetOrder(3))
		SA1->(MsSeek(xFilial("SA1") + SA2->A2_CGC ))


		conout(cNota)
		conout(Len((_cAlias)->F1_SERIE))
		conout((_cAlias)->F1_FILIAL +(_cAlias)->F1_NFORIG + (_cAlias)->F1_SERORIG + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA)
		If SF1->(MsSeek((_cAlias)->F1_FILIAL +(_cAlias)->F1_NFORIG + (_cAlias)->F1_SERORIG + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))
			conout("##Achou Nota - FB116INT")
			If cNota <> cNotaAnt

				lRet := .T.

				cNotaAnt := cNota
				conout('tipo')
				If !(_cAlias)->F1_TIPO $ 'DB'

					SA2->(DbSetOrder(1))

					If !SA2->(MsSeek(xFilial("SA2") + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))
						lRet := .F.
						aAdd(aErro, "Fornecedor não cadastrado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
					ELse
						If SA2->A2_MSBLQL == "1"
							lRet := .F.
							aAdd(aErro, "Fornecedor bloqueado : " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA  )
							conout("## FB116INT - Fornecedor bloqueado " + (_cAlias)->F1_FORNECE + "-" + (_cAlias)->F1_LOJA + " - " + DTOC(Date()) +' '+ Time() )
						EndIf
					Endif

				Else
					SA2->(dbSetOrder(1))
					SA2->(MsSeek(xfilial('SA2')+(_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA))

					SA1->(DbSetOrder(3))
					If !SA1->(MsSeek(xFilial("SA1") + SA2->A2_CGC ))
						lRet := .F.
						aAdd(aErro, "Cliente não cadastrado : " + SA1->A1_COD + "-" + SA2->A1_LOJA )
					EndIf

				Endif
			Endif
			conout('produto')
			If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))

				//Importa produtos
				u_ProcProduto()

				// Verifica se o produto especificado não existe após a importação
				If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->D1_COD ))
					lRet := .F.
					aAdd(aErro, "FB116INT - Produto não cadastrado : " + ((_cAlias)->D1_COD ) )
				EndIf
			EndIf


			(_cAlias)->(dbSkip())
			conout('nota')
			If cNota <> (_cAlias)->F1_FILIAL + (_cAlias)->F1_DOC + (_cAlias)->F1_SERIE + (_cAlias)->F1_FORNECE + (_cAlias)->F1_LOJA
				If lRet
					_cQryGera  := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
					_cQryGera  += " WHERE SF1.IMPORT = 'N' "  + _cEnter
					_cQryGera  += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
					_cQryGera  += "   AND SF1.D_E_L_E_T_ <> '*' "  + _cEnter

					_cQryClass := "SELECT * FROM [SERVER4]." + _cServInt + "NOTACABEC SF1 "  + _cEnter
					_cQryClass += " WHERE SF1.IMPORT = 'P' "  + _cEnter
					_cQryClass += "   AND SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE + SF1.F1_FORNECE + SF1.F1_LOJA = '" + cNota + "'" + _cEnter
					_cQryClass += "   AND SF1.D_E_L_E_T_ <> '*' "  + _cEnter
					aRetorno := U_FB117INT(_cQryGera)
					conout(aRetorno[1,1])
					conout(aRetorno[1,2])
					conout(aRetorno[1,3])
					If aRetorno[1,3] == "V"
						conout("##Schedule V - FB116INT")
						U_FB118INT(_cQryClass,aRetorno)

						//cQuery := " "
						//cQuery += "UPDATE "+_cServInt+"NOTACABEC SET F1_TIDVIRT = '"+ aRetorno[1,4] +"', F1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', F1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
						//cQuery += "WHERE F1_DOC = '" + aRetorno[1,4] + "' "
						//cQuery += "AND F1_SERIE = '" + aRetorno[1,5] + "' "
						//TCSQLExec(cQuery)
						//cQuery := ""
						//cQuery += "UPDATE "+_cServInt+"NOTAITENS SET D1_TIDVIRT = '"+ aRetorno[1,4] +"', D1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', D1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
						//cQuery += "WHERE D1_DOC = '" + aRetorno[1,4] + "' "
						//cQuery += "AND D1_SERIE = '" + aRetorno[1,5] + "' "
						//TCSQLExec(cQuery)
						//cQuery := ""

					EndIf
				Else
					If Len(aErro) > 0
						//u_EnviaWF("Processo de importação de Pré-Notas - "+ DTOC(Date()) +' '+ Time(), aErro, Alltrim(GetMv("ML_EMSKA")))
					EndIf
				EndIf

			EndIf
			conout('produto')
		Else
			lcDaniFlag := .T.
		EndIf

		If lcDaniFlag
			(_cAlias)->(dbSkip())
			lcDaniFlag := .F.
		EndIf

	EndDo
	(_cAlias)->(dbCloseArea())

	If nHdl > 0
		//conout("LIBEROU")
		U__Sem101FAT(nHdl)
		nHdl := 0
	Endif


Return
