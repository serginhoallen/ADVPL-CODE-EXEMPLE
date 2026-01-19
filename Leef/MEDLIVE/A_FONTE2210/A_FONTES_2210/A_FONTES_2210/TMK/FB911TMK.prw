//Bibliotecas
#Include "TOTVS.ch"
#Include "TopConn.ch"

//Posições do Array
Static nPosCodigo := 1 //Coluna B no Excel
Static nPosLojCli := 2 //Coluna C no Excel
Static nPosPORTAL := 3//Coluna D no Excel


User Function FB911TMK()
	Local aArea     := GetArea()
	Private cArqOri := ""

	//Mostra o Prompt para selecionar arquivos
	cArqOri := tFileDialog( "CSV files (*.csv) ", 'Seleção de Arquivos', , , .F., )

	//Se tiver o arquivo de origem
	If ! Empty(cArqOri)

		//Somente se existir o arquivo e for com a extensão CSV
		If File(cArqOri) .And. Upper(SubStr(cArqOri, RAt('.', cArqOri) + 1, 3)) == 'CSV'
			Processa({|| fImporta() }, "Importando...")
		Else
			MsgStop("Arquivo e/ou extensão inválida!", "Atenção")
		EndIf
	EndIf

	RestArea(aArea)
Return

/*-------------------------------------------------------------------------------*
/ .|. .F.u.n.c.:. . .f.I.m.p.o.r.t.a. . . . . . . . . . . . . . . . . . . . . . ./]+
'                                         |
 | Desc:  Função que importa os dados                                            |
*-------------------------------------------------------------------------------*/

Static Function fImporta()
	Local aArea      := GetArea()
	Local cArqLog    := "zImpCSV_" + dToS(Date()) + "_" + StrTran(Time(), ':', '-') + ".log"
	Local nTotLinhas := 0
	Local cLinAtu    := ""
	Local nLinhaAtu  := 0
	Local aLinha     := {}
	Local oArquivo
	Local aLinhas
	Local cCodFilial:=" "
	Local cCodCli   := ""
	Local cLojCli   := ""
	Local cPortal  := ""
	Private cDirLog    := GetTempPath() + "x_importacao\"
	Private cLog       := ""

	//Se a pasta de log não existir, cria ela
	If ! ExistDir(cDirLog)
		MakeDir(cDirLog)
	EndIf

	//Definindo o arquivo a ser lido
	oArquivo := FWFileReader():New(cArqOri)

	//Se o arquivo pode ser aberto
	If (oArquivo:Open())

		//Se não for fim do arquivo
		If ! (oArquivo:EoF())

			//Definindo o tamanho da régua
			aLinhas := oArquivo:GetAllLines()
			nTotLinhas := Len(aLinhas)
			ProcRegua(nTotLinhas)

			//Método GoTop não funciona (dependendo da versão da LIB), deve fechar e abrir novamente o arquivo
			oArquivo:Close()
			oArquivo := FWFileReader():New(cArqOri)
			oArquivo:Open()

			//Enquanto tiver linhas
			While (oArquivo:HasLine())

				//Incrementa na tela a mensagem
				nLinhaAtu++
				
				IncProc("Analisando linha " + cValToChar(nLinhaAtu) + " de " + cValToChar(nTotLinhas) + "...")

				//Pegando a linha atual e transformando em array
				cLinAtu := oArquivo:GetLine()
				aLinha  := StrTokArr(cLinAtu, ";")

				//Se não for o cabeçalho (encontrar o texto "Código" na linha atual)
				If   "A1_" $  UPPER(cLinAtu)
					cLog += "- Lin" + cValToChar(nLinhaAtu) + ", linha não processada - cabeçalho;" + CRLF
				Else

					//Zera as variaveis
					cCodCli   := PADR(ALLTRIM(aLinha[nPosCodigo]), TAMSX3("A1_COD")[1])
					cLojCli   := ALLTRIM(aLinha[nPosLojCli])
					cPortal   := ALLTRIM(aLinha[nPosPORTAL])
					DbSelectArea('SA1')
					SA1->(DbSetOrder(1)) // Filial + Código + Loja
					//Se conseguir posicionar no Cliente
					If SA1->(DbSeek(xFilial("SA1")+ cCodCli + cLojCli))
						cLog += "+ Lin" + cValToChar(nLinhaAtu) + ", Cliente [" + cCodCli + cLojCli + " - " +;
							"o portal  foi alterado, antes: [" + Alltrim(AI0->AI0_PORTAL) + "], agora: [" + Alltrim(cPortal) + "];" + CRLF

						DbSelectArea('AI0')
						AI0->(DbSetOrder(1)) // Filial + Código + Loja
						//Se conseguir posicionar no Cliente
						If AI0->(DbSeek(xFilial("AI0")+ cCodCli + cLojCli))
							//Realiza a alteração do Cliente
							RecLock('AI0', .F.)
							AI0->AI0_PORTAL  := cPortal
							AI0->(MsUnlock())
						else
							//Realiza a alteração do Cliente
							RecLock('AI0', .T.)
							AI0->AI0_FILIAL  := cCodFilial
							AI0->AI0_CODCLI  := cCodCli
							AI0->AI0_LOJA    := cLojCli
							AI0->AI0_PORTAL  := cPortal
							AI0->(MsUnlock())
						EndIf
						//Fechando a tabela de Produtos
						AI0->(DbCloseArea())
					Else
						cLog += "- Lin" + cValToChar(nLinhaAtu) + ", Cliente e loja [" + cCodCli + cLojCli + "] não encontrados no Protheus;" + CRLF
					EndIf
					SA1->(DbCloseArea())

				EndIf

			EndDo

			//Se tiver log, mostra ele
			If ! Empty(cLog)
				cLog := "Processamento finalizado, abaixo as mensagens de log: " + CRLF + cLog
				MemoWrite(cDirLog + cArqLog, cLog)
				ShellExecute("OPEN", cArqLog, "", cDirLog, 1)
			EndIf

		Else
			MsgStop("Arquivo não tem conteúdo!", "Atenção")
		EndIf

		//Fecha o arquivo
		oArquivo:Close()
	Else
		MsgStop("Arquivo não pode ser aberto!", "Atenção")
	EndIf

	RestArea(aArea)
Return
