#Include 'Protheus.ch'
#Include "TopConn.ch"

/*/{Protheus.doc} FB907TMK
Rotina executa para informar limite de crédito do cliente. Inserida nos campos cliente e loja.
@author Everson da Costa Almeida
@since 28/10/2016
@version 1.0
@param cRotina, character, Nome da rotina executora
@example U_FB907TMK( 'TMKA271' )
@return T, Retorno sempre verdadeiro pois mesmo se tratando da chamada via validação é somente informativa por enquanto
/*/
User Function FB908TMK(cCodItem)
	Local aArea := GetArea()
	Local cDescricao := ""
		
	If IsBlind() //caso a chamada é de um execauto	
		Return ""		
	Endif	

	cQuery := ""
	cQuery += " SELECT " + CRLF
	cQuery += " 	SB1.B1_REVATU " + CRLF
	cQuery += " FROM " + CRLF
	cQuery += " 	SB1010 SB1 " + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " 	SB1.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SB1.B1_FILIAL = '"+ xFilial( "SB1" )+"'" + CRLF
	cQuery += " 	AND SB1.B1_COD = '" + cCodItem + "' " + CRLF	
	
	TCQUERY cQuery NEW ALIAS TRB99
	
	If Trim(TRB99->B1_REVATU) == "A"
		cDescricao := "ALTA"
	ElseIf Trim(TRB99->B1_REVATU) == "M"
		cDescricao := "MEDIA
	ElseIf Trim(TRB99->B1_REVATU) == "B"
		cDescricao := "BAIXA"
	ElseIf Trim(TRB99->B1_REVATU) == "E"
		cDescricao := "EXCLUSIVO"	
	EndIf
	
	TRB99->( dbCloseArea() )
	
	RestArea( aArea )
	
Return cDescricao

