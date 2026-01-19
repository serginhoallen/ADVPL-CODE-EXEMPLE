#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TBICONN.CH'

/*/-----------------------------------------------------------------/
{Protheus.doc} JOBM002
Rotina para execução via Schedule
Varrer o SB2, identificando registros com o CM "estourado" (B2_CM1 e B2_VATU1),
logar os valores existentes e zera-los, no final do processo enviar o LOG por
email para uma lista contante em parametro.

@type  User Function
@author Jean Rehermann - Solutio IT
@since 29/10/2020
@param aParam Array[2] - { [1] Empresa / [2] Filial }
@return Nil
/-----------------------------------------------------------------/*/

User Function JOBM002( aParam )

	Default aParam := {"01","0101"}
	Prepare Environment Empresa aParam[01] Filial aParam[02]

	U_xConout( "Rotina JOBM002" )
	U_xConout(	"Empresa logada: " + aParam[01] )
	U_xConout( "Filial logada: " + aParam[02] )

	U_xConout( "JOBM002 - " + DtoC( Date() ) + " - " + Time() + " - Processando saldos SB2" )
	JOBM2_1( aParam )
	U_xConout( "JOBM002 - Verificação finalizada!" )

	Reset Environment

Return NIL

// Faz a seleção dos registros e armazena em um array
Static Function JOBM2_1( aEmpFil )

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
