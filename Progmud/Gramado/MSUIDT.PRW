#Include "TOTVS.ch"

/*/{Protheus.doc} MSUIDT
Exemplo de como abrir um arquivo dtc (ctree) via programação
@type user function
@author Atilio
@since 19/01/2024
/*/

User Function MSUIDT()

	RpcSetEnv('99', '01')
	Local aArea     := FWGetArea()
	Local cRDD      := "CTREECDX"
	Local cQuery    := ""
	Local cAliasArq := GetNextAlias()
	Local aArquivos := {	"\x_temp\sc50101_bkp.dtc"}//,;
		//	"\x_temp\SC6.dtc",;
		//	"\x_temp\SC7.dtc",;
		//	"\x_temp\SC8.dtc",;
		//	"\x_temp\CT2.dtc",;
		//	"\x_temp\SD1.dtc",;
		//	"\x_temp\SD2.dtc",;
		//	"\x_temp\SD3.dtc",;
		//	"\x_temp\SE1.dtc",;
		//	"\x_temp\SE2.dtc",;
		//	"\x_temp\SE5.dtc",;
		//	"\x_temp\SEF.dtc",;
		//	"\x_temp\SF1.dtc",;
		//	"\x_temp\SF2.dtc",;
		//	"\x_temp\FIP.dtc",;
		//	"\x_temp\FIS.dtc",;
		//	"\x_temp\FK5.dtc",;
		//	"\x_temp\I16.dtc",;
		//	"\x_temp\SIG.dtc",;
		//	}

	Local nX := 0

	For nX := 1 to len(aArquivos)

		cTab := UPPER(SUBSTR(aArquivos[nX],9,3))
		//Somente se o arquivo existir
		If File(aArquivos[nX])

			//Abre o arquivo CTREE
			DbUseArea(.T., cRDD, aArquivos[nX], cAliasArq, .F., .F.)

			//Se tiver dados, exibe uma mensagem
			If ! (cAliasArq)->(EoF())

				IF cTab == "SC5"
					cQuery += " UPDATE SC5010 " + CRLF
					cQuery += " SET C5_MSUIDT = BAT.C5_MSUIDT " + CRLF
					cQuery += " FROM SC5010 SC5 " + CRLF
					cQuery += " JOIN "+aArquivos[nX]+" BAT ON SC5.C5_NUM = BAT.C5_NUM " + CRLF
					cQuery += " WHERE SC5.C5_NUM = '"+(cAliasArq)->C5_NUM+"' " + CRLF
					cQuery += " AND SC5.D_E_L_E_T_ <> '*' " + CRLF
					cQuery += " AND BAT.D_E_L_E_T_ <> '*'; " + CRLF
					nErro := Tcsqlexec(cQryDad)
					if nErro == 0
						ALERT("Tabela " + cTab + ' Importada !')
					endif
					IF nErro <> 0
						TcSqlError()
						ALERT(cTab+" ERRO!") // diz qual tabela deu erro de chave primaria
					ENDIF
				ENDIF

				(aArquivos[nX])->(DbSkip())
			Else
				FWAlertInfo("Não tem dados!", "Arquivo: " + cArquiAtu)
			EndIf
			(aArquivos[nX])->(DbCloseArea())
		EndIf

		FWRestArea(aArea)

	next
Return
