#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A140EXC

Ponto de Entrada que exclusão de pré-nota.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function A140EXC()

	Local lRet := .T.
	
	//Exclui parcelas thompson vinculadas a pré-nota
	U_SZL_A140EXC(cNFiscal,cSerie,cA100For,cLoja,cTipo)

	//Exclui número do chamado
	APAGA_CHAMADO()
	
Return(lRet)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} SZL_A140EXC

Função que trata exclusão de parcelas thompson vinculadas a pré-nota.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function SZL_A140EXC(cNFiscal,cSerie,cA100For,cLoja,cTipo)

	Local cQuery := ""
	Local cAlias := GetNextAlias()
	Local aArea := GetArea()

	//Trata exclusão de Movimentos da tabela SZL - Parcelas Thompson
	cQuery := "SELECT SZL.R_E_C_N_O_ SZLRECNO"+Chr(13)+Chr(10)
	cQuery += " FROM "+RetSqlName("SZL")+" SZL"+Chr(13)+Chr(10)
	cQuery += " WHERE"+Chr(13)+Chr(10)
	cQuery += " ZL_FILIAL = '"+xFilial("SZL")+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZL_DOC = '"+cNFiscal+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZL_SERIE = '"+cSerie+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZL_FORNECE = '"+cA100For+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZL_LOJA = '"+cLoja+"' AND"+Chr(13)+Chr(10)
	cQuery += " ZL_TIPO = '"+cTipo+"' AND"+Chr(13)+Chr(10)
	cQuery += " SZL.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
	cQuery += " ORDER BY ZL_SEQ"
	dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	If !(cAlias)->(Eof())
		While !(cAlias)->(Eof())
			SZL->(dbGoTo((cAlias)->SZLRECNO))

			If SZL->(RecLock("SZL",.F.))
				SZL->(dbDelete())
				MsUnlock()
			EndIf

			(cAlias)->(dbSkip())
		End
	EndIf
	(cAlias)->(dbCloseArea())

	RestArea(aArea)

Return


//----------------------------------------------------------------------
/*/{Protheus.doc} APAGA_CHAMADO

Função para limpar número do chamado da tabela de nota do monitor.

@author    Joaquim Novaes Jr
@version   12
@since     08/11/2024
/*/
//----------------------------------------------------------------------

Static Function APAGA_CHAMADO()

	If !Empty(SF1->F1_CHVNFE)
		ZNF->(dbSetOrder(1))
		If ZNF->(dbSeek(xFilial("ZNF")+SF1->F1_CHVNFE)) //.AND. !Empty(ZNF->ZNF_ZZCHAM)
			If ZNF->(RecLock("ZNF",.F.))
				ZNF->ZNF_DOC       := ''
				ZNF->ZNF_SERIE     := ''
				ZNF->ZNF_ZZSTNF    := ''
				ZNF->ZNF_ZZCHAM	:= CriaVar('ZNF_ZZCHAM',.F.)
				ZNF->(MsUnLock())
			EndIf
		EndIf
	EndIf

Return
