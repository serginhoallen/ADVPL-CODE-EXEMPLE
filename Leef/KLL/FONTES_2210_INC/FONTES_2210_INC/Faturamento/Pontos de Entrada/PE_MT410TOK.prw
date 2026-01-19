#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TBICONN.CH'

/*/{Protheus.doc} MT410TOK
Faz as validações finais do PV 
- Validações Mercedes

@type function
@author Rafael Scheibler
@since 03/12/2020
@version P12.1.25

@return lRet
/*/

user function MT410TOK()

Local lRet := .t.
Local lCliMB := IIF(ALLTRIM(M->C5_CLIENTE) $ GETMV("ES_CLIMB"),.T.,.F.)

if lCliMB .and. (INCLUI .OR. ALTERA)
    //Valida o campo Tipo Fornecedor
    if Empty(M->C5_TPFORNE)
        lRet := .f.
        MsgAlert("Este pedido deve ter o campo Tipo Fornecimento preenchido.","A T E N Ç Ã O")
    endif
endif

/*
   ---------------------------------------------------------------------------------
   CRISTIANO OLIVEIRA | ENVIA E-MAIL QUANDO INSERE UM PEDIDO DE VENDA  | 09/05/2022
   ---------------------------------------------------------------------------------
   Solicitacao: Preciso receber um e-mail quando o setor comercial insere um pedido. 
   Solicitante: Daniel Ribas
   ---------------------------------------------------------------------------------
   Layout: Pedido | Cliente | Data de Emissao | Vendedor | Cond.Pagto | Produto | 
           Quantidade Vendida | Valor a Entregar | Data de Entrega
   ---------------------------------------------------------------------------------
*/
/*
If lRet
    If INCLUI
        
        M->C5_NUM         trecho comentado por machado - leef - 28/09/23
        M->C5_CLIENTE     está inclompleto e gera erro no 2210
        M->C5_EMISSAO  

        MAILPV()
    EndIf
EndIf
*/
Return lRet

// Faz a seleção dos registros e armazena em um array
Static Function MAILPV(  )

	Local cQuery  := ""
	Local cAlias  := ""
	Local aUpdate := {}

	cAlias := GetNextAlias()

	cQuery := " SELECT R_E_C_N_O_ "
	cQuery += " FROM "+ RetSqlName("SB2")
	cQuery += " WHERE D_E_L_E_T_ = ' ' "
	cQuery += "   AND B2_FILIAL = '"+ aEmpFil[02] +"' "
	cQuery += "   AND ( B2_CM1 > 9999999 "
	cQuery += "    OR B2_VATU1 > 99999999 )"

    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAlias,.F.,.T. )

	While !(cAlias)->( Eof() )

		SB2->( dbGoTo( (cAlias)->R_E_C_N_O_ ) )

		aAdd( aUpdate, { SB2->B2_COD, SB2->B2_LOCAL, SB2->B2_QATU, SB2->B2_CM1, SB2->B2_VATU1 } )

		SB2->( RecLock("SB2",.F.) )
			If SB2->B2_CM1 > 9999999
				SB2->B2_CM1 := 0
			EndIf
			If SB2->B2_VATU1 > 99999999
				SB2->B2_VATU1 := 0
			EndIf
		SB2->( MsUnLock() )

		(cAlias)->( dbSkip() )

	End

	(cAlias)->( dbCloseArea() )

	If Len( aUpdate ) > 0
		EnviaMail( aUpdate )
	EndIf

Return

// Envia e-mail com as informações
Static Function EnviaMail( aDados )

	Local cMensagem := ""
	Local cLinha    := ""
	Local cError    := ""
	Local cAssunto  := "Limpeza SB2 - "+ DtoC( dDataBase )
	Local cServer	:= GetMV("MV_RELSERV" )
	Local cAccount	:= GetMv("MV_RELACNT")
	Local cPassword := GetMv("MV_RELPSW")
	Local lAuth	    := Getmv("MV_RELAUTH")
	Local cFrom     := Getmv("MV_RELFROM")
	Local cDest     := AllTrim( SuperGetMV("ES_MAILSB2",.F.,"")) //Destinatarios de e-mail
	Local lResult	:= .F.
	Local lMsgError := .F.
	Local nX        := 0

	If !Empty( cDest )

		cMensagem := "JOBM002 - Produtos alterados (valor zerado)"+ CHR(13) + CHR(10) + CHR(13) + CHR(10)
		cMensagem += "Produto          Local          Saldo        Custo Médio        Valor Atual"
		cMensagem += CHR(13) + CHR(10) + CHR(13) + CHR(10)

		For nX := 1 To Len( aDados )

			cLinha := aDados[ nX, 01 ] + Space(2)
			cLinha += aDados[ nX, 02 ] + Space(4)
			cLinha += Transform( aDados[ nX, 03 ], "@E 999,999,999.99" ) + Space(2)
			cLinha += Transform( aDados[ nX, 04 ], "@E 99,999,999,999.99" ) + Space(2)
			cLinha += Transform( aDados[ nX, 05 ], "@E 99,999,999,999.99" ) + CHR(13) + CHR(10)

			U_xConout(cLinha)

			cMensagem += cLinha

		Next

		// conectando-se com o servidor de e-mail
		CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult

		// fazendo autenticacao
		If lResult .And. lAuth

			lResult := MailAuth( cAccount, cPassword )
			If !lResult

				//Erro na conexao com o SMTP Server
				If lMsgError

					GET MAIL ERROR cError
					U_xConout("Erro de autenticacao no envio de e-mail " + cError)
				Endif
			Endif
		Else

			If !lResult
				//Erro na conexao com o SMTP Server
				If lMsgError
					GET MAIL ERROR cError
					U_xConout("Erro de conexao com servidor SMTP " + cError)
				Endif
			Endif

		EndIf

		// Enviando e-mail
		If lResult
			SEND MAIL FROM cFrom TO	cDest SUBJECT cAssunto BODY cMensagem RESULT  lResult

			If !lResult

				//Erro no envio do email
				GET MAIL ERROR cError
				U_xConout("Erro no envio do e-mail " + cError)
			EndIf
			DISCONNECT SMTP SERVER
		EndIf

	EndIf

Return
