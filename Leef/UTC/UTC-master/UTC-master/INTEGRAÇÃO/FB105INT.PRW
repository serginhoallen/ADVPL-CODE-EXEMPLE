#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include 'fileio.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB105FIN
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Processo de venda de insumo
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 30/11/2015
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//          ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL
//+-----------------+----------+-------------------------------------------------------------------------------------------------------------------------------------------------
//|   Programador	|   Data   | Motivo da Alteracao
//+-----------------+----------+-------------------------------------------------------------------------------------------------------------------------------------------------
//+ 		aFilial := U_Qry2Array( cQuery )
//+-----------------+----------+-------------------------------------------------------------------------------------------------------------------------------------------------

User Function FB105INT()
	Local cEnter	:= CHR(13) + CHR(10)

	Local _cAlias 	  := GetNextAlias()
	Local _cQuery 	  := ""
	Local _cQryPed	  := ""
	Local _cQryFilial := ""
	Local _aAreaAnt	  := GetArea()

	Local aCampos	:= {"E1_PREFIXO", "E1_NUM",  "E1_VALOR"}
	Local aDados	:= {}
	Local aErro		:= {}
	Local aFilial	:= {}

	Local cPed		:= ""
	Local cPedAnt	:= ""
	Local cTipoForn	:= ""

	Local lPedVen 	:= .T.

	Private lMsHelpAuto := .F.
	Private lMsErroAuto := .F.
	Private cError      := ""
	Private cDir:=""
	Private cNome:="FB105INT"
	Private cDirLoc:=""
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})


	ErrorBlock(oLastError)
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()


	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
		nHdl := U__Sem101FAT("Transf_Nota_PROD")
		nHdl := 1
		If nHdl == 0
			ConOut(" TRANSFERENCIA - JA ESTA EM USO.")
			_cLogInt +=" TRANSFERENCIA - JA ESTA EM USO." + _cCRLF
			RESET ENVIRONMENT
			Return
		Endif

	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
		nHdl := U__Sem101FAT("Transf_Nota_PROT")
		If nHdl == 0
			ConOut("TRANSFERENCIA - JA ESTA EM USO.")
			_cLogInt +=" TRANSFERENCIA - JA ESTA EM USO." + _cCRLF
			RESET ENVIRONMENT
			Return
		Endif

	EndIf

	BEGIN SEQUENCE
		_cQuery := " SELECT * " + cEnter
		_cQuery += " FROM [SERVER4]." + _cServInt + "PEDVEN ISC5 "  + cEnter
		_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "PEDVENITENS AS ISC6 ON ISC5.C5_NUM = ISC6.C6_NUM " + cEnter
		_cQuery += " WHERE ISC5.IMPORT = 'N' " + cEnter
		_cQuery += "   AND ISC6.IMPORT = 'N' " + cEnter
		_cQuery += "   AND ISC5.C5_TIPO <> 'D' " + cEnter
		_cQuery += " ORDER BY ISC5.C5_NUM, ISC6.C6_ITEM " + cEnter


		_cLogInt +="QUERY LINHA 89" + _cCRLF
		_cLogInt +=_cQuery + _cCRLF
		TcQuery _cQuery new alias (_cAlias)

		//u_ShowTRB(_cAlias)
		(_cAlias)->(dbGoTop())

		dbSelectArea("SA1")
		SA1->(dbSetOrder(1))

		dbSelectArea("SA4")
		SA4->(dbSetOrder(1))

		dbSelectArea("SB1")
		SB1->(dbSetOrder(1))

		dbSelectArea("SF4")
		SF4->(dbSetOrder(1))

		dbSelectArea("SC5")
		SC5->(dbSetOrder(1))
		_cLogInt +="LINHA 101 ANTEES DO WHILE" + _cCRLF

		While !(_cAlias)->(EoF())

			lRet  := .T.
			aDados:= {}
			cPed  := (_cAlias)->C5_NUM

			If cPed <> cPedAnt

				_cLogInt +="cPed: " + cPed + _cCRLF
				_cLogInt +="cPedAnt: " +cPedAnt  + _cCRLF
				aErro := {"C5_NUM: " + cPed}
				lRet   := .T.
				cPedAnt:= cPed
				aFilial := {}

				_cQryFilial := " SELECT C5_FILIAL " + cEnter
				_cQryFilial += " FROM " + RetSQLName("SC5") + " SC5 " + cEnter
				_cQryFilial += " WHERE SC5.C5_NUM = '" + cPed + "' " + cEnter
				_cQryFilial += "   AND SC5.D_E_L_E_T_ <> '*' " + cEnter
				_cLogInt +="QUERY : " +_cQryFilial  + _cCRLF
				aFilial := U_Qry2Array( _cQryFilial )

				If !SA1->(MsSeek(xFilial("SA1") + (_cAlias)->C5_CLIENTE + (_cAlias)->C5_LOJACLI ) )
					lRet := .F.
					aAdd(aErro, "Cliente não cadastrado : " + (_cAlias)->C5_CLIENTE + "-" + (_cAlias)->C5_LOJACLI )
					_cLogInt +="Cliente não cadastrado : " + (_cAlias)->C5_CLIENTE + "-" + (_cAlias)->C5_LOJACLI   + _cCRLF
				EndIf

				If !Empty((_cAlias)->C5_TRANSP) .And. !SA4->(MsSeek(xFilial("SA4") +  (_cAlias)->C5_TRANSP ) )
					lRet := .F.
					aAdd(aErro, "Transportador não cadastrado : " + (_cAlias)->C5_TRANSP )
					_cLogInt +="Transportador não cadastrado : " + (_cAlias)->C5_TRANSP   + _cCRLF
				Else
					cTipoForn := SA4->A4_PESSOA
				EndIf

			EndIf

			If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->C6_PRODUTO ))
				lRet := .F.

				//Importa produtos
				u_ProcProduto()

				// Verifica se o produto especificado não existe após a importação
				If !SB1->(MsSeek(xFilial("SB1") + (_cAlias)->C6_PRODUTO ))
					aAdd(aErro, "Produto não cadastrado : " + ((_cAlias)->C6_PRODUTO ) )
					_cLogInt +="Produto não cadastrado : " + ((_cAlias)->C6_PRODUTO )  + _cCRLF
				Else
					lRet := .T.
				EndIf
			EndIf

			If !SF4->(MsSeek(xFilial("SF4") + (_cAlias)->C6_TES ))
				lRet :=  .F.
				_cLogInt += "TES não cadastrada : " + (_cAlias)->C6_TES
			EndIf

			(_cAlias)->(dbSkip())

			// Executa o cadastro
			If cPed <> (_cAlias)->C5_NUM
				lPedVen := .T.
				If lRet
					_cQryPed := " SELECT * " + cEnter
					_cQryPed += " FROM [SERVER4]." + _cServInt + "PEDVEN ISC5 "  + cEnter
					_cQryPed += " INNER JOIN [SERVER4]." + _cServInt + "PEDVENITENS AS ISC6 ON ISC5.C5_NUM = ISC6.C6_NUM " + cEnter
					_cQryPed += " WHERE ISC5.C5_NUM = '" + cPed +  "' " + cEnter
					_cQryPed += "   AND ISC5.IMPORT = 'N' " + cEnter
					_cQryPed += "   AND ISC6.IMPORT = 'N' " + cEnter
					_cQryPed += "   AND ISC5.C5_TIPO <> 'D' " + cEnter
					_cQryPed += " ORDER BY ISC5.C5_NUM, ISC6.C6_ITEM " + cEnter

					If cTipoForn == "J"
						lPedVen := .F.
					ElseIf cTipoForn == "F" .And. !Empty(aFilial)
						lPedVen := .F.
					EndIf
					_cLogInt +="	u_FB101FAT(_cQryPed) " + _cQryPed + _cCRLF
					u_FB101FAT(_cQryPed)

					If .T. .And. (_cAlias)->C5_FRETE <> 0 // lPedVen   <-- Alterar dps
						nTitulo := GetSXENum("SE1", "E1_NUM")

						aDados := { { "E1_PREFIXO"  , "CAP"					, NIL },;
						{ "E1_NUM"      , nTitulo				, NIL },;
						{ "E1_TIPO"     , "CAP"					, NIL },;
						{ "E1_PARCELA"  , "01"					, NIL },;
						{ "E1_NATUREZA" , (_cAlias)->C5_NATUREZ	, NIL },;
						{ "E1_CLIENTE"  , (_cAlias)->C5_CLIENTE , NIL },;
						{ "E1_LOJA" 	, (_cAlias)->C5_LOJACLI	, NIL },;
						{ "E1_EMISSAO"  , MsDate()				, NIL },;
						{ "E1_EMIS1"    , MsDate()				, NIL },;
						{ "E1_VENCTO"   , MsDate()				, NIL },;
						{ "E1_VENCREA"  , MsDate()				, NIL },;
						{ "E1_VENCORI"  , MsDate()				, NIL },;
						{ "E1_MOEDA"    , "1"					, NIL },;
						{ "E1_VALOR"    , (_cAlias)->C5_FRETE	, NIL } ;
						}

						lMsHelpAuto := .F.
						lMsErroAuto := .F.
						_cLogInt +="MsExecAuto( {  |x,y| FINA040(x,y)}, aDados, , 3)"+ _cCRLF
						MsExecAuto( {  |x,y| FINA040(x,y)}, aDados, , 3)

						If lMsErroAuto

							_cLogInt +="MostraErro"+ _cCRLF
							//MostraErro("\LogIntg\", "ErroIncCntsPagar.log")

							//	aErro := u_LeLogErro(1,"\LogIntg\ErroIncCntsReceber.log", aCampos )

							//u_EnviaWF("Erro na Criação de Título do Frete", aErro )
						Else
							ConfirmSX8()
						EndIf

					EndIf

				Else
					//u_EnviaWF("Erro Inclusão Pedido de Venda!", aErro)

				EndIf

			EndIf
			IF _cLogInt <>""
				U_LOGNOVO (cDir,cNome+ cPed,_cLogInt)
			EndIf
			_cLogInt:=""
		EndDo

		RestArea(_aAreaAnt)

		ErrorBlock(oLastError)
		RECOVER
		_cLogInt += oLastError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""


		ErrorBlock(oLastError)
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome ,_cLogInt)
	EndIf
Return