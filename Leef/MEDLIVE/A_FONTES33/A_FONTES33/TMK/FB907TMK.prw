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
User Function FB907TMK( cRotina )
	Local cCliente := ""
	Local cLoja := ""
	Local cQuery := ""
	Local nLimite := 0
	Local nAviso := GetMV( "FS_LCREDIT" )
	Local nX := 0
	Local sRet := ""
	
	Default cRotina := ""

	If IsBlind() .OR. FWIsInCallStack( "U_FB101EDI" ) .OR. FWIsInCallStack( "U_TMKVFIM" ) .OR.;
		FWIsInCallStack( "U_CN120PED" ) .OR. FWIsInCallStack( "U_CN120ENVL" ) .OR. FWIsInCallStack( "U_CN120ITM" ) .OR.;
		 FWIsInCallStack( "U_CN120PDM" ) //caso a chamada é de um execauto

		Return .T.	
	
	Endif
	
	If FWIsInCallStack( "U_FB501TMK" )
	
		Return .T.
	
	Endif
	
	If Empty( cRotina )
	
		Return .T.
	
	Endif

	If cRotina == "MATA410"
		
		cCliente := M->C5_CLIENTE
		cLoja := M->C5_LOJACLI	
	
	ElseIf cRotina == "TMKA271"
	
		cCliente := M->UA_CLIENTE
		cLoja := M->UA_LOJA
	
	ElseIf cRotina == "CNTA100"
	
		cCliente := M->CN9_CLIENT
		cLoja := M->CN9_LOJACL	
	
	Endif

	cQuery := ""
	cQuery += " SELECT " + CRLF
	cQuery += " 	SUM( SE1.E1_SALDO ) AS SALDO " + CRLF
	cQuery += " FROM " + CRLF
	cQuery += " 	SE1010 SE1 " + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " 	SE1.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SE1.E1_FILIAL = '"+ xFilial( "SE1" )+"'" + CRLF
	cQuery += " 	AND SE1.E1_CLIENTE = '" + cCliente + "' " + CRLF
	cQuery += " 	AND SE1.E1_LOJA = '" + cLoja + "' " + CRLF
	cQuery += " 	AND SE1.E1_SALDO > 0 " + CRLF
	
	TCQUERY cQuery NEW ALIAS TRB
	
	If TRB->SALDO > 0
	
		SA1->( dbSetOrder( 1 ) )
		SA1->( MsSeek( xFilial( "SA1" ) + cCliente + cLoja) )
		
		nLimite := SA1->A1_LC
		
		nX := ( ( TRB->SALDO * 100 ) / nLimite )
		
		If nX >= 99
		
			MsgInfo( "O cliente ultrapassou 99% do seu limite de crédito!", "Atenção!!" )
			
		ElseIf nX >= nAviso
		
			MsgInfo( "O cliente atingiu " + AllTrim( Transform( nX, "@E 99,999" ) ) + "% do seu limite de crédito!", "Atenção!!" )
			
		Endif
		
	Endif
	
	TRB->( dbCloseArea() )

Return .T.


