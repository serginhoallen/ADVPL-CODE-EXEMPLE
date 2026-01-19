#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/{Protheus.doc} MT120GOK
	(LOCALIZAÇÃO:Function A120PEDIDO - Função do Pedido de Compras e Autorização de Entrega responsavel pela inclusão, alteração, exclusão e cópia dos PCs.
	 EM QUE PONTO : Após a execução da função de gravação A120GRAVA e antes da contabilização do Pedido de compras / AE, Pode ser utilizado para qualquer tratamento que o usuario necessite realizar no PC antes da contabilização do mesmo.
	 Eventos)
	@type  Function
	@author AP6 IDE
	@since 05/08/10
	@version 1.0.4
	@see (https://tdn.totvs.com/pages/releaseview.action?pageId=6085477)
/*/

User Function MT120GOK()

	Local cPedido    :=  PARAMIXB[1] // Numero do Pedido
	Local lInclui    :=  PARAMIXB[2] // Inclusão
	Local lAltera    :=  PARAMIXB[3] // Alteração
	Local lExclusao  :=  PARAMIXB[4] // Exclusão

	_NomePrg 	:= funname()

	//Codigo do Usuario para tratamento do Pedido de compras antes da Contabilização.       



	If lInclui .or. lAltera  .or. ALLTRIM(_NomePrg) == "MATA094"
		//u_Mtaprova(cPedido)
	EndIf

Return

User Function MTaprova(cPedido)
	Local _cEmail	:= {}
	Local k

	//If(!fCStatus98(cPedido)) // Se não ter situação 98 executa o resto

		dbSelectArea("SC7")
		dbSetorder(1)
		dbSeek(xFilial("SC7")+Subs(cPedido,1,tamsx3("C7_NUM")[1]))

		cQuery := ''
		cQuery += "SELECT CR_USER "
		cQuery += "FROM "+RetSqlName("SCR")+" "
		cQuery += "WHERE D_E_L_E_T_ = ' ' "
		cQuery += "AND CR_STATUS = '02' "
		cQuery += "AND CR_NUM = '"+alltrim(cPedido)+"' "
		cquery += "AND CR_TIPO = 'PC' "
		cQuery += "AND CR_FILIAL = '"+xFilial("SCR")+"' "
		cQuery += "GROUP BY CR_USER "

		memowrite("C:\Temp\teste.txt",cQuery )

		cQuery := ChangeQuery(cQuery)
		If Select("TRB1") > 0
			dbSelectARea("TRB1")
			dbCloseArea()
		Endif
		TCQUERY cQuery NEW ALIAS "TRB1" //&cAlias

		dbSelectArea("TRB1")
		dbGoTop()

		While TRB1->(!eof())
			PSWOrder(1)
			If PSWSeek(TRB1->CR_USER ,.T.)
				_aRet := PSWRet(1)
				If Len(_aRet) <> 0
					aAdd(_cEmail,Alltrim(_aRet[1][14]))
				Endif
			EndIf

			TRB1->(dbSkip())
		EndDo
		//-------------- QUERY RESUMO PEDIDO - TONI ------------------
		cQuery1 := ''
		cQuery1 += "SELECT C7_FORNECE, C7_LOJA, SUM(((C7_QUANT-C7_QUJE)*C7_PRECO)+C7_VALIPI) AS TOTAL "
		cQuery1 += "FROM "+RetSqlName("SC7")+" "
		cQuery1 += "WHERE D_E_L_E_T_ = ' ' "
		cQuery1 += "AND C7_FILIAL = '"+xFilial("SC7")+"' "
		cQuery1 += "AND C7_NUM = '"+alltrim(cPedido)+"' "
		cQuery1 += "GROUP BY C7_FORNECE, C7_LOJA "

		memowrite("C:\Temp\teste2.txt",cQuery1 )

		cQuery1 := ChangeQuery(cQuery1)
		If Select("TRB2") > 0
			dbSelectARea("TRB2")
			dbCloseArea()
		Endif
		TCQUERY cQuery1 NEW ALIAS "TRB2" //&cAlias

		dbSelectArea("TRB2")
		dbGoTop()
		While TRB2->(!eof())
			nTOTAL   := TRB2->TOTAL
			cCodF    := TRB2->C7_FORNECE
			cLojaF   := TRB2->C7_LOJA
			TRB2->(dbSkip())
		EndDo

		dbSelectArea("SA2")
		dbSetorder(1)
		dbSeek(xFilial("SA2")+cCodF+cLojaF)
		cNOMEFOR := SA2->A2_NOME
		dbSkip()
		//----------------------------------------------------------------

		If len(_cEmail)>0
			For k:=1 to len(_cEmail)
				// Cria um novo processo...
				cProcess := OemToAnsi("001010")
				cStatus  := OemToAnsi("001011")
				oProcess := TWFProcess():New(cProcess,OemToAnsi("Aprovação de Pedido de Compras"))
				//Abre o HTML criado
				oProcess:NewTask(cStatus,"\WORKFLOW\wfAprova.HTML")
				oProcess:cSubject := " Aprovação de Pedido de Compras Pendentes"
				oProcess:bReturn  := ""
				oHTML    := oProcess:oHTML
				dbSelectArea("SC7")
				oHtml:ValByName("emissao",SC7->C7_EMISSAO)
				oHtml:ValByName("fornecedor",SC7->C7_FORNECE)
				oHtml:ValByName("pedido",SC7->C7_NUM)
				oHtml:ValByName("ntotal",nTOTAL)
				oHtml:ValByName("nomeforn",cNOMEFOR)

				oProcess:cTo := _cEmail[k]
				oHtml:ValByName("data",DTOC(Date()))
				oHtml:ValByName("hora",Time())

				oProcess:Start()
				oProcess:Finish()

				U_VDGRAVLG("PENDCOMPRA",_cEmail[k], " Aprovação de Pedido de Compras Pendentes "+SC7->C7_NUM,"","I")

			Next
		Else
			_xEmail	:=""
			// Cria um novo processo...
			cProcess := OemToAnsi("001010")
			cStatus  := OemToAnsi("001011")
			oProcess := TWFProcess():New(cProcess,OemToAnsi("Aprovação de Pedido de Compras"))
			//Abre o HTML criado
			oProcess:NewTask(cStatus,"\WORKFLOW\wfAprovado.HTML")
			oProcess:cSubject := "  Pedido de Compras Aprovado "
			oProcess:bReturn  := ""
			oHTML    := oProcess:oHTML
			dbSelectArea("SC7")
			oHtml:ValByName("emissao",SC7->C7_EMISSAO)
			oHtml:ValByName("fornecedor",SC7->C7_FORNECE)
			oHtml:ValByName("pedido",SC7->C7_NUM)
			oHtml:ValByName("ntotal",nTOTAL)
			oHtml:ValByName("nomeforn",cNOMEFOR)

			PSWOrder(1)
			If PSWSeek(SC7->C7_USER,.T.)
				_aRet := PSWRet(1)
				If Len(_aRet) <> 0
					_xEmail	:= Alltrim(_aRet[1][14])
				Endif
			EndIf

			oProcess:cTo := _xEmail
			oHtml:ValByName("data",DTOC(Date()))
			oHtml:ValByName("hora",Time())


			oProcess:Start()
			oProcess:Finish()

			U_VDGRAVLG("APROVACOMPRA",_xEmail, "  Pedido de Compras Aprovado "+SC7->C7_NUM,"","I")
		EndIf
	//EndIf

Return

/*Static Function fCStatus98(cPedido)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery += "SELECT CR_USER "
	cQuery += "FROM "+RetSqlName("SCR")+" "
	cQuery += "WHERE D_E_L_E_T_<>'*' "
	cQuery += "AND CR_STATUS = '98' "
	cQuery += "AND CR_NUM = '"+alltrim(cPedido)+"' "
	cquery += "AND CR_TIPO = 'PC' "
	cQuery += "AND CR_FILIAL = '"+xFilial("SCR")+"' "
	cQuery += "GROUP BY CR_USER "

	cQuery := ChangeQuery(cQuery)
	If Select("QRYSCR98") > 0
		dbSelectARea("QRYSCR98")
		dbCloseArea()
	Endif
	TCQUERY cQuery NEW ALIAS "QRYSCR98" //&cAlias

	dbSelectArea("QRYSCR98")
	dbGoTop()

	lRetorno:=QRYSCR98->(!eof())

Return lRetorno*/
