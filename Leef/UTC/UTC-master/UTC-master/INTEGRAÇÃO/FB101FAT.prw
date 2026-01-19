#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/***
FB101FAT
IMPORTAÇÃO DOS PEDIDOS DE VENDAS
USA AS FUNÇÕES ABAIXO:
U_LELOGERRO
//u_EnviaWF
***/

User Function FB101FAT(_cQuery)
	Local aArray := {}
	Private cEnter := CHR(13) + CHR(10)
    Private _cCRLF 	   := Chr(13) + Chr(10)
	Private _cServInt

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando processo de importação de pedidos de venda - FB101FAT")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'FAT'  TABLES 'SC5,SC6'

		fImpPedVen(_cQuery)
	Else
		Processa({|| fImpPedVen(_cQuery) },"Importando Pedidos de venda...")
	EndIf

Return

Static Function fImpPedVen(_cQuery)

	Local _aCabec		:= {}
	Local _aItens		:= {}
	Local aItem			:= {}
	Local aFilial		:= {}
	Local aCampos 		:= {"C5_FILIAL", "C5_NUM", "C6_ITEM", "C6_PRODUTO" }

	//Local _cQuery		:= ""
	Local _cQryUp		:= ""
	Local _cQryPed		:= ""
	Local _cQryDel		:= ""
	Local _TRB:= ""

	Local cPed			:= ""
	Local cPedAnt	 	:= ""

	Local nCntFor		:= 0
	Local lExc			:= .F.

	Private lMsHelpAuto := .F.
	Private lMsErroAuto := .F.
	Private _cFilial	:= ""
	Private cDirLoc:=""
	Private _cLogInt := ""
	Private cDir:=""

	cDir:=U_CriarPasta(cDirLoc)
	//_cLogInt := U_CAB_LOG()

_cLogInt += 	U_CAB_LOG()
	BEGIN SEQUENCE
		If GetMV("MV_BASEINT") == "P"
			_cServInt := "IntegracaoServer.dbo."
			conout("##PRODUCAO - importação de pedidos de venda - FB101FAT")

		Else
			_cServInt := "IntegracaoServer_Prototipo.dbo."
			conout("##PROTOTIPO - importação de pedidos de venda - FB101FAT")

		EndIf

		_cLogInt += "ROTINA EXECUTADA EM " + _cServInt +_cCRLF

		//conout(_cQuery)
		TcQuery _cQuery new alias "_TRB"

		_TRB->(dbGoTop())

		dbSelectArea("SX3")
		SX3->(dbSetOrder(1))

		If SX3->(dbSeek("SC5"))
			While(SX3->(!EoF()) .And. ((SX3->X3_ARQUIVO == "SC5") .Or. (SX3->X3_ARQUIVO == "SC6")))

				If SX3->X3_TIPO == "D"
					TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
				End
				SX3->(dbSkip())

			EndDo
		EndIf

		While !_TRB->(EoF())
			conout("##Tem INFO - importação de pedidos de venda - FB101FAT")

			_cLogInt += "##Tem INFO - importação de pedidos de venda - FB101FAT" +_cCRLF

			cPed 	 := _TRB->C5_NUM
			_cFilial := _TRB->C5_FILIAL

			// Se o pedido existir, deleta o mesmo e seus itens
			_cLogInt += "Se o pedido existir, deleta o mesmo e seus itens" +_cCRLF

			If cPed <> cPedAnt
				_cFilAnt := cFilant
				conout("##Antes deleta")

				lExc := fDeletaPed(cPed)
				conout("##Depois deleta")

				// Alimenta Array do Pedido
				For nCntFor := 1 To SC5->(FCount())
					If !( SC5->(FieldName(nCntFor)) == "C5_NOME") .AND. !( SC5->(FieldName(nCntFor)) == "C5_TMENEXP") .AND. !( SC5->(FieldName(nCntFor)) == "C5_ECSEDEX") .AND. !( SC5->(FieldName(nCntFor)) == "C5_ECPRESN") .AND. !( SC5->(FieldName(nCntFor)) == "C5_VOLTAPS") ;
					.AND. !( SC5->(FieldName(nCntFor)) == "C5_SDOC") .AND. !( SC5->(FieldName(nCntFor)) == "C5_ECVINCU") .AND. !( SC5->(FieldName(nCntFor)) == "C5_SDOCSUB") .AND. !( SC5->(FieldName(nCntFor)) == "C5_TRCNUM");
					.AND. !( SC5->(FieldName(nCntFor)) == "C5_CODSAF") .AND. !( SC5->(FieldName(nCntFor)) == "C5_CLIRET") .AND. !( SC5->(FieldName(nCntFor)) == "C5_LOJARET")
						If !Empty(&("_TRB->" + SC5->(FieldName(nCntFor))))
							If ( SC5->(FieldName(nCntFor)) == "C5_VEICULO")
								aAdd(_aCabec,{ SC5->(FieldName(nCntFor)),  &("_TRB->" + SC5->(FieldName(nCntFor)))	,'.T.'})

							Else
								aAdd(_aCabec,{ SC5->(FieldName(nCntFor)),  &("_TRB->" + SC5->(FieldName(nCntFor)))	,Nil})
							EndIf
						EndIf
					EndIf

				Next nCntFor

			EndIf
			cPedAnt := cPed
			aItem := {}
			//U_ShowArray(_aCabec)
			// Alimenta Array do Itens
			For nCntFor := 1 To SC6->(FCount())
				If !( SC6->(FieldName(nCntFor)) == "C6_SDOC") .AND. !( SC6->(FieldName(nCntFor)) == "C6_SDOCORI") .AND. !( SC6->(FieldName(nCntFor)) == "C6_SDOCSD1") .AND. !( SC6->(FieldName(nCntFor)) == "C6_CSTPIS");
				.AND. !( SC6->(FieldName(nCntFor)) == "C6_SDOCDED") .AND. !( SC6->(FieldName(nCntFor)) == "C6_DATAEMB") .AND.  !( SC6->(FieldName(nCntFor)) == "C6_PENE") .AND.;
				!( SC6->(FieldName(nCntFor)) == "C6_CATEG") .AND. !( SC6->(FieldName(nCntFor)) == "C6_CTVAR") .AND. !( SC6->(FieldName(nCntFor)) == "C6_CULTRA") .AND. !( SC6->(FieldName(nCntFor)) == "C6_TPREPAS")
					If !( SC6->(FieldName(nCntFor)) == "C6_DESCSRV")
						If !( SC6->(FieldName(nCntFor)) == "C6_VDOBS")
							If !( SC6->(FieldName(nCntFor)) == "C6_MOPC")
								If ( SC6->(FieldName(nCntFor)) == "C6_OPER2")

									aHeader := {}
									nUsado := 0
									DbSelectArea('SX3')
									dbSetOrder(1)
									DbSeek('SC6')
									While !EOF() .And. X3_ARQUIVO == 'SC6'
										If X3Uso(SX3->X3_USADO) .And. cNivel >= X3_NIVEL
											nUsado++
											AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
											X3_TAMANHO, X3_DECIMAL, AllTrim(X3_VALID),;
											X3_USADO, X3_TIPO, X3_ARQUIVO } )
										EndIf
										DbSkip()
									EndDo
									conout('---------------------------------------------------------------------------------------')
									conout(_TRB->C6_OPER2)
									conout(_TRB->C5_CLIENTE)
									conout(_TRB->C5_LOJACLI)
									conout(_TRB->C6_PRODUTO)
									_cLogInt += _TRB->C6_OPER2 +_cCRLF
									_cLogInt += _TRB->C5_CLIENTE +_cCRLF
									_cLogInt += _TRB->C5_LOJACLI +_cCRLF
									_cLogInt += _TRB->C6_PRODUTO +_cCRLF

									IF Vazio(_TRB->C6_OPER2)
										_cLogInt += "_TRB->C6_OPER2  VAZIO PEGA VALOR DA TES "+ _TRB->C6_TES +_cCRLF
										cTEsInt := _TRB->C6_TES
									ELSE


										cTEsInt := MaTesInt(2,_TRB->C6_OPER2,_TRB->C5_CLIENTE,_TRB->C5_LOJACLI,IIF(_TRB->C5_TIPO$'D/B','F','C'), _TRB->C6_PRODUTO,"C6_TES")
										conout(cTEsInt)

										_cLogInt += "TES QUE SERA USADA " + cTEsInt +_cCRLF

									ENDIF
									SF4->(dbSetOrder(1))
									SF4->(MsSeek(xFilial("SF4")+cTEsInt))
									cd1Cf := SF4->F4_CF
									conout(cd1Cf)
									conout('---------------------------------------------------------------------------------------')

									If Vazio(cTEsInt) .Or. Vazio(cd1Cf)
										////u_EnviaWF("Erro operação.", "Erro ao vincular a Operação com o Produto. TES ou CF em branco! Registro: " + _TRB->C5_NUM,Alltrim(GetMv("ML_EMSKA2")) )
										_cLogInt += "Erro ao vincular a Operação com o Produto. TES ou CF em branco! Registro" + cTEsInt +_cCRLF
										Begin transaction
											_cQryUp := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN " + cEnter
											_cQryUp += " SET   IMPORT   	= 'E', "
											_cQryUp += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
											_cQryUp += "       IMPHORA = '"	+   Time() + "'" + cEnter
											_cQryUp += " WHERE " + cEnter
											_cQryUp += " 	   C5_FILIAL = '" + _cFilial + "'" + cEnter
											_cQryUp += "   AND C5_NUM   = '"  + cPed + "'" + cEnter
											_cQryUp += "   AND IMPORT = 'N' " + cEnter
											_cQryUp += cEnter
											_cQryUp += " UPDATE  [SERVER4]." + _cServInt + "PEDVENITENS " + cEnter
											_cQryUp += " SET   IMPORT   	= 'E', "
											_cQryUp += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
											_cQryUp += "       IMPHORA = '"	+   Time() + "'" + cEnter
											_cQryUp += " WHERE C6_FILIAL = '" + _cFilial + "'" + cEnter
											_cQryUp += "   AND C6_NUM   = '"  + cPed + "'" + cEnter
											_cQryUp += "   AND IMPORT = 'N' " + cEnter

											_cLogInt += " TABELAS PEDVEN E PEDVENITENS ALTERADAS PPARA ERRO "+_cCRLF
											TCSQLExec(_cQryUp)

										End transaction

										Return
									Else
										Begin transaction
											_cQryUp += " UPDATE  [SERVER4]." + _cServInt + "PEDVENITENS " + cEnter
											_cQryUp += " SET   C6_CF   	= '"+cd1Cf+"', "
											_cQryUp += "       C6_TES = '"	+   cTEsInt + "' " + cEnter
											_cQryUp += " WHERE C6_FILIAL = '" + _cFilial + "' " + cEnter
											_cQryUp += "   AND C6_NUM   = '"  + cPed + "' " + cEnter
											_cQryUp += "   AND C6_PRODUTO = '" + _TRB->C6_PRODUTO + "' "
											_cQryUp += "   AND IMPORT = 'N' " + cEnter
											_cLogInt += _cQryUp+_cCRLF
											//MemoWrite("C:\Temp\FB101FATUPDATE.txt", _cQryUp)
											TCSQLExec(_cQryUp)

										End transaction


										aAdd(aItem,{ _TRB->("C6_CF"),  cd1Cf	,Nil})
										aAdd(aItem,{ _TRB->("C6_TES")  ,  cTEsInt	,Nil})
										aAdd(aItem,{ _TRB->("C6_OPER2")   ,  &("_TRB->" + SC6->(FieldName(nCntFor)))   ,Nil})
									EndIf
								ElseIf	alltrim(_TRB->(fieldname(nCntFor))) == "C6_TES" .OR. alltrim(_TRB->(fieldname(nCntFor))) == "C6_CF"
									//nada pois já fez anteriormente desses dois campos, partindo da operação
								Else
									If !Empty(&("_TRB->" + SC6->(FieldName(nCntFor))))
										aAdd(aItem,{ SC6->(FieldName(nCntFor)),  &("_TRB->" + SC6->(FieldName(nCntFor)))	,Nil})
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			Next nCntFor

			aAdd(_aItens, aItem)

			_TRB->(dbSkip())

			// Executa o cadastro
			If cPed <> _TRB->C5_NUM
				lMsErroAuto := .F.
				lMsHelpAuto := .F.
				If lExc
					Begin TRANSACTION

						//u_ShowArray(_aCabec)
						//u_ShowArray(_aItens)
						cFilAnt  := _aCabec[1,2]
						conout("##Execauto filial:  - " +  _aCabec[1,2])
						_cLogInt += "EXECUTANDO MATA410 "+_cCRLF
						MSExecAuto({|x,y,z| MATA410(x,y,z)},_aCabec,_aItens,3)
						conout("Saiu?")

						cFilant := _cFilant
						If lMsErroAuto
							conout("Erro MsErro.")
							_cLogInt += "EXECUTANDO MATA410 COM ERRO  \LogIntg\ErroPedVen.log"+_cCRLF
							//MostraErro()
							MostraErro("\LogIntg\", "ErroPedVen.log")
							aErro := u_LeLogErro(1,"\LogIntg\ErroPedVen.log", aCampos )


							//u_EnviaWF("Erro na Inclusão do Pedido de Venda", aErro,Alltrim(GetMv("ML_EMSKA2")))
							conout("Erro MsErro2.")

							DisarmTransaction()
							Begin transaction
								_cQryUp := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN " + cEnter
								_cQryUp += " SET   IMPORT   	= 'E', "
								_cQryUp += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
								_cQryUp += "       IMPHORA = '"	+   Time() + "'" + cEnter
								_cQryUp += " WHERE " + cEnter
								_cQryUp += " 	   C5_FILIAL = '" + _cFilial + "'" + cEnter
								_cQryUp += "   AND C5_NUM   = '"  + cPed + "'" + cEnter
								_cQryUp += "   AND IMPORT = 'N' " + cEnter
								_cQryUp += cEnter
								_cQryUp += " UPDATE  [SERVER4]." + _cServInt + "PEDVENITENS " + cEnter
								_cQryUp += " SET   IMPORT   	= 'E', "
								_cQryUp += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
								_cQryUp += "       IMPHORA = '"	+   Time() + "'" + cEnter
								_cQryUp += " WHERE C6_FILIAL = '" + _cFilial + "'" + cEnter
								_cQryUp += "   AND C6_NUM   = '"  + cPed + "'" + cEnter
								_cQryUp += "   AND IMPORT = 'N' " + cEnter

								//MemoWrite("C:\Temp\FB101FATUPDATE.txt", _cQryUp)
								TCSQLExec(_cQryUp)


							End transaction

							//u_EnviaWF("Inclusão de pedidos de venda", aErro,Alltrim(GetMv("ML_EMSKA2")) )
						Else
							Begin transaction
								_cQryUp := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN " + cEnter
								_cQryUp += " SET   IMPORT  = 'T', "
								_cQryUp += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
								_cQryUp += "       IMPHORA = '"	+   Time() + "'" + cEnter
								_cQryUp += " WHERE " + cEnter
								_cQryUp += " 	   C5_FILIAL = '" + _cFilial + "'" + cEnter
								_cQryUp += "   AND C5_NUM   = '"  + cPed + "'" + cEnter
								_cQryUp += "   AND IMPORT = 'N' " + cEnter
								_cQryUp += cEnter
								_cQryUp += " UPDATE  [SERVER4]." + _cServInt + "PEDVENITENS " + cEnter
								_cQryUp += " SET   IMPORT  = 'T', "
								_cQryUp += "       IMPDATA = '"	+ DToC(MsDate()) + "',"
								_cQryUp += "       IMPHORA = '"	+   Time() + "'" + cEnter
								_cQryUp += " WHERE " + cEnter
								_cQryUp += " 	   C6_FILIAL = '" + _cFilial + "'" + cEnter
								_cQryUp += "   AND C6_NUM   = '"  + cPed + "'" + cEnter
								_cQryUp += "   AND IMPORT = 'N' " + cEnter

								//MemoWrite("C:\Temp\FB101FATUPDATE.txt", _cQryUp)
								TCSQLExec (_cQryUp)

							End TRANSACTION

						EndIf

					End TRANSACTION

				EndIf

				_aCabec := {}
				_aItens	:= {}

			EndIf

		EndDo

	END SEQUENCE
	IF _cLogInt <>""
		U_LOGNOVO (cDir,"FB101FAT",_cLogInt)
	EndIf

Return()

Static Function fDeletaPed(cPed)
	Local _aCabecDel	:= {}
	Local _aItensDel	:= {}
	Local aItemDel		:= {}

	Local aCampos 		:= {"C5_FILIAL", "C5_NUM", "C6_ITEM", "C6_PRODUTO" }

	Local _nI
	Local _cQuery		:= ""
	Local _cAlias 		:= GetNextAlias()
	Local _cQryUpDel	:= ""

	Local lRet	:= .T.

	Local _cFilialDel

	_cQuery := " SELECT * " + cEnter

	//Produção
	If GetMV("MV_BASEINT") == "P"
		_cQuery += " FROM [SERVER4].PROTHEUS_PRODUCAO.dbo." + RetSQLName("SC5") + " SC5 "  + cEnter
		_cQuery += " INNER JOIN [SERVER4].PROTHEUS_PRODUCAO.dbo." + RetSQLName("SC6") + " AS SC6 ON SC5.C5_NUM = SC6.C6_NUM " + cEnter
	Else
		//Protótipo
		_cQuery += " FROM [SERVER4].PROTHEUS_HOMOLOGACAO.dbo." + RetSQLName("SC5") + " SC5 "  + cEnter
		_cQuery += " INNER JOIN [SERVER4].PROTHEUS_HOMOLOGACAO.dbo." + RetSQLName("SC6") + " AS SC6 ON SC5.C5_NUM = SC6.C6_NUM " + cEnter
	EndIf

	_cQuery += " WHERE SC5.C5_NUM = '" + cPed +  "'" + cEnter
	_cQuery += " AND SC5.D_E_L_E_T_ <> '*' "
	_cQuery += " AND SC6.D_E_L_E_T_ <> '*' "
	_cQuery += " ORDER BY SC5.C5_NUM, SC6.C6_ITEM " + cEnter

	//MemoWrite("C:\Temp\FB101FATDELETE.txt", _cQuery)

	TcQuery _cQuery new alias (_cAlias)

	If (_cAlias)->(EoF())
		Return lRet
	EndIf
	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))

	If SX3->(dbSeek("SC5"))
		While(SX3->(!EoF()) .And. ((SX3->X3_ARQUIVO == "SC5") .Or. (SX3->X3_ARQUIVO == "SC6")))

			If SX3->X3_TIPO == "D"
				TcSetField(_cAlias ,SX3->X3_CAMPO,"D",8,0)
			End
			SX3->(dbSkip())

		EndDo
	EndIf

	While !(_cAlias)->(EoF())
		If (_cAlias)->C6_ITEM = "01" .OR. AllTrim((_cAlias)->C6_ITEM) = "1"

			_cFilialDel := (_cAlias)->C5_FILIAL

			// Alimenta Array do Pedido
			For _nI := 1 To SC5->(FCount())
				If !( SC5->(FieldName(_nI)) == "C5_NOME") .AND. !( SC5->(FieldName(_nI)) == "C5_TMENEXP") .AND. !( SC5->(FieldName(_nI)) == "C5_ECSEDEX") .AND. !( SC5->(FieldName(_nI)) == "C5_ECPRESN") .AND. !( SC5->(FieldName(_nI)) == "C5_VOLTAPS") ;
				.AND. !( SC5->(FieldName(_nI)) == "C5_SDOC") .AND. !( SC5->(FieldName(_nI)) == "C5_ECVINCU") .AND. !( SC5->(FieldName(_nI)) == "C5_SDOCSUB") .AND. !( SC5->(FieldName(_nI)) == "C5_TRCNUM");
				.AND. !( SC5->(FieldName(_nI)) == "C5_CODSAF") .AND. !( SC5->(FieldName(_nI)) == "C5_CLIRET") .AND. !( SC5->(FieldName(_nI)) == "C5_LOJARET")
					If !Empty(&("_TRB->" + SC5->(FieldName(_nI))))
						aAdd(_aCabecDel,{ SC5->(FieldName(_nI)),  &( _cAlias + "->" + SC5->(FieldName(_nI)))	,Nil})
					EndIf
				EndIf
			Next _nI

		EndIf

		aItemDel := {}

		// Alimenta Array do Itens
		For _nI := 1 To SC6->(FCount())
			If !( SC6->(FieldName(_nI)) == "C6_SDOC") .AND. !( SC6->(FieldName(_nI)) == "C6_SDOCORI") .AND. !( SC6->(FieldName(_nI)) == "C6_SDOCSD1") .AND. !( SC6->(FieldName(_nI)) == "C6_CSTPIS");
			.AND. !( SC6->(FieldName(_nI)) == "C6_SDOCDED") .AND. !( SC6->(FieldName(_nI)) == "C6_DATAEMB") .AND.  !( SC6->(FieldName(_nI)) == "C6_PENE") .AND.;
			!( SC6->(FieldName(_nI)) == "C6_CATEG") .AND. !( SC6->(FieldName(_nI)) == "C6_CTVAR") .AND. !( SC6->(FieldName(_nI)) == "C6_CULTRA") .AND. !( SC6->(FieldName(_nI)) == "C6_TPREPAS")

				If !( SC6->(FieldName(_nI)) == "C6_DESCSRV")
					If !( SC6->(FieldName(_nI)) == "C6_VDOBS")
						If !( SC6->(FieldName(_nI)) == "C6_MOPC")
							If !Empty(&("_TRB->" + SC6->(FieldName(_nI))))
								aAdd(aItemDel,{ SC6->(FieldName(_nI)),  &( _cAlias + "->" + SC6->(FieldName(_nI)))	,Nil})
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		Next _nI

		aAdd(_aItensDel, aItemDel)

		(_cAlias)->(dbSkip())
	EndDo

	lMsErroAuto := .F.
	lMsHelpAuto := .F.

	Begin TRANSACTION
		//u_ShowArray(_aCabecDel)
		//u_ShowArray(_aItensDel)

		cFilGuar := cFilAnt
		cFilAnt  := _aCabecDel[1,2]
		MSExecAuto({|x,y,z| MATA410(x,y,z)},_aCabecDel,_aItensDel,5)
		cFilAnt  := cFilGuar

		_aItensDel := {}
		_aCabecDel := {}

		If lMsErroAuto
			//MostraErro()

			MostraErro("\LogIntg\", "ErroDeletePedVen.log")

			aErro := u_LeLogErro(2,"\LogIntg\ErroDeletePedVen.log", aCampos )
			aAdd(aErro, "Filial: " + _cFilialDel + " || Pedido: " + cPed )
			lRet  := .F.

			DisarmTransaction()
			//u_EnviaWF("Exclusão de pedidos de venda", aErro,Alltrim(GetMv("ML_EMSKA2")) )

			_cQryUpDel := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN " + cEnter
			_cQryUpDel += " SET   IMPORT   	= 'E', "
			_cQryUpDel += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_cQryUpDel += "       IMPHORA = '"	+   Time() + "'" + cEnter
			_cQryUpDel += " WHERE " + cEnter
			_cQryUpDel += " 	   C5_FILIAL = '" + _cFilialDel + "'" + cEnter
			_cQryUpDel += "   AND C5_NUM   = '"  + cPed + "'" + cEnter
			_cQryUpDel += "   AND IMPORT = 'N' " + cEnter
			_cQryUpDel += cEnter
			_cQryUpDel += " UPDATE  [SERVER4]." + _cServInt + "PEDVENITENS " + cEnter
			_cQryUpDel += " SET   IMPORT   	= 'E', "
			_cQryUpDel += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_cQryUpDel += "       IMPHORA = '"	+   Time() + "'" + cEnter
			_cQryUpDel += " WHERE C6_FILIAL = '" + _cFilialDel + "'" + cEnter
			_cQryUpDel += "   AND C6_NUM   = '"  + cPed + "'" + cEnter
			_cQryUpDel += "   AND IMPORT = 'N' " + cEnter

			//MemoWrite("C:\Temp\FB101FATUPDATE.txt", _cQryUpDel)
			TCSQLExec(_cQryUpDel)
		EndIf
	End TRANSACTION

	lMsErroAuto := .F.
	lMsHelpAuto := .F.

	(_cAlias)->(dbcloseArea())

Return lRet
