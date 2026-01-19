#INCLUDE "Protheus.ch"
#INCLUDE "Topconn.ch"
#include "rwmake.ch"

#DEFINE ENTER chr(13)+chr(10)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMATUSZF

Função para carga no Cadastro de Produtos SISGR X Protheus - SZF

@author    Joaquim Novaes Jr
@version   12
@since     24/08/2021
/*/
//------------------------------------------------------------------------------------------

User Function AMATUSZF()
	Local oDlg
//Local oGetFil
	Local oGetFile
	Local cFile 	:= Space(100)
	Local cTitulo 	:= "Carga no Cadastro de Produtos SISGR x Protheus"
	Local cExtens 	:= "Arquivos CSV | *.CSV"
	Local cTitle	:= ''
	Local cText		:= ''
	Local cDesc		:= ''
	Local lSalvar
	Local nFiltros

	cText	:= 'Selecao de CSV'
	cDesc	:= 'Arquivo'
	lSalvar := .T.
	nFiltros :=nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY)

	@ 200,001 TO 405,366 DIALOG oDlg TITLE cTitle
	@ 003,003 TO 098,182

	@ 010,015 SAY cText PIXEL OF oDlg
//@ 025,015 SAY "AAAAMM de Referencia:"
	@ 025,015 SAY cDesc PIXEL OF oDlg
	@ 035,015 MSGET oGetFile VAR cFile SIZE 140,006 PIXEL OF oDlg
//nOR( GETF_LOCALHARD, GETF_LOCALFLOPPY, GETF_RETDIRECTORY )
	@ 033,160 BUTTON "..." SIZE 012,012 ACTION {|| cFile := cGetFile(cExtens,cTitulo,,,lSalvar,nFiltros)} PIXEL OF oDlg

	@ 060,098 BUTTON "Continuar" SIZE 035,012 ACTION Processa({|| ATUAL_SZF(cFile)},"Realizando Carga no Cadastro ...") PIXEL OF oDlg
	@ 060,140 BUTTON "Sair" SIZE 035,012 ACTION Close(oDlg) PIXEL OF oDlg

	ACTIVATE DIALOG oDlg CENTERED
Return


Static Function ATUAL_SZF(cFile)

	Local nHandle := FOPEN(cFile,2) //FT_FUse(cFile)
	Local aCampos := {}
	Local aValores := {}
	Local nLast := 0
	Local nJ := 0
	Local lPri := .T.
	Local nLinha := 1
	Local cProd_Protheus := ""
	Local cProd_Inexistente := ""
    Local oFont
    Local oMemo
    Local oDlg

// Se houver erro de abertura abandona processamento
	if nHandle = -1
		Aviso("Atencao!!!","Erro na abertura do arquivo CSV. Certifique-se que o mesmo nao se encontra aberto ou corrompido...",{"Ok"})
		return
	endif

	SZF->(dbSetOrder(1))
	SB1->(dbSetOrder(1))

// Retorna o número de linhas do arquivo
	nLast := FSEEK(nHandle,0,2) //FT_FLastRec()
	ProcRegua(nLast)

// Posiciona na primeria linha
	FSEEK(nHandle,0,0)

	While nJ <= nLast

		cRegVal := ""
		cConteudo := ""
		If nJ <> 1
			aValores := {}
		EndIf
		While nJ <= nLast .AND. cRegVal <> CHR(13)+CHR(10)
			IncProc()

			FREAD(nHandle, @cRegVal,1)

			nJ += 1
			If cRegVal<> ";" .and. cRegVal<> CHR(13)
				cConteudo += cRegVal
			Else
				If cregVal == CHR(13)
					If cConteudo <> ""
						If lPri
							AADD(aCampos,cConteudo)
						Else
							AADD(aValores,cConteudo)
						Endif
					EndIf
					If !lPri
						nLinha += 1 //Linha da planilha CSV

						cProd_Protheus := Padr(aValores[2],TamSX3("ZF_CODPROT")[1])
						If SB1->(dbSeek(xFilial("SB1")+cProd_Protheus))
							cProd_Externo  := Padr(aValores[1],TamSX3("ZF_CODEXTE")[1])

							If !SZF->(dbSeek(xFilial("SZF")+cProd_Externo+cProd_Protheus))
								RecLock("SZF",.T.)
								SZF->ZF_FILIAL := xFilial("SZF")
								SZF->ZF_CODEXTE := cProd_Externo
								SZF->ZF_CODPROT := cProd_Protheus
							Else
								RecLock("SZF",.F.)
							EndIf
							SZF->ZF_DESCPRO := SB1->B1_DESC
							MsUnlock()
						Else
							cProd_Inexistente += IIF(Empty(cProd_Inexistente),"",Chr(13)+Chr(10))
							cProd_Inexistente += "Linha CSV: "+StrZero(nLinha,4)+" - Código Produto: "+cProd_Protheus
						EndIf
					EndIf
					cFim:=cRegVal
					FREAD(nHandle, @cRegVal,1)
					nJ += 1
					IncProc()
					cFim += cRegVal
					cRegVal:=cFim
					lPri := .F.
				ElseIF cRegVal== ";"
					If lPri
						AADD(aCampos,cConteudo)
						//lPri := .F.
					Else
						//Adiciona ultima coluna no array
						AADD(aValores,cConteudo)
					Endif
					cConteudo := ""
				Endif

			Endif
		Enddo
	End

	// Fecha o Arquivo
	fClose(nHandle)//FT_FUSE() //FIM DA LEITURA DO TXT

	//Exibe tela de erro
	If !Empty(cProd_Inexistente)
		Define Font oFont Name "Mono AS" Size 5, 12

		Define MsDialog oDlg Title "Produtos Protheus não Cadastrados" From 3, 0 to 340, 417 Pixel

		@ 5, 5 Get oMemo Var cProd_Inexistente Memo Size 200, 145 Of oDlg Pixel
		oMemo:bRClicked := { || AllwaysTrue() }
		oMemo:oFont     := oFont

		Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
		
		Activate MsDialog oDlg Center
	EndIf


Return
