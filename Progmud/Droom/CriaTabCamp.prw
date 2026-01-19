#include 'tbiconn.ch'
#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TOTVS.ch"
#Include 'totvs.ch'
#INCLUDE "DBTREE.CH"
// ????????????????????????????????????????????????????????????????????????
// ?  Desenvolvido por: Sérgio Ortória Simões                             ?
// ?  Data: 23/04/2025                                                    ?
// ?  "Se ta funcionando então não mexe."                                 ?
// ?  Linkedin: http://shre.ink/sergiosimoes                              ? 
// ????????????????????????????????????????????????????????????????????????



//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????
//? Fonte para criação de tabelas e campo direto no dicionario sem SQL                                                              ?                                                                                                              
//? Ao efetuar o login, o fonte realiza mostra opções de importação via XLSX                                                        ?                                                                                                              
//? O excel DEVE ser uma copia completa das query das tabelas SX2,SIX,SX3,SX6,SX7 para ter funcionamento completo                   ?
//? Cabe o usuario Tecnico decidir se vai ser inteiro ou só os customizados                                                         ?
//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????


User Function importacadastro()

	Static lSA1 := .F.
	Static lSA2 := .F.
	Static lSB1 := .F.


	SetPrvt("oDlg1","oBSA1","oBSA2","oBSB1",)

	oDlg1  := MSDialog():New( 177,297,642,1069,"Migra base",,,.F.,,,,,,.T.,,,.T. )
	oBSA1  := TButton():New( 016,139,"Importa SA1"   ,oDlg1,{ || avisotab(oBSA1:LPROCESSING,oBSA2:LPROCESSING,oBSB1:LPROCESSING)},108,024,,,,.T.,,"",,,,.F. )
	oBSA2  := TButton():New( 053,139,"Importa SA2"   ,oDlg1,{ || avisotab(oBSA1:LPROCESSING,oBSA2:LPROCESSING,oBSB1:LPROCESSING)},108,024,,,,.T.,,"",,,,.F. )
	oBSB1  := TButton():New( 089,139,"Importa SB1"   ,oDlg1,{ || avisotab(oBSA1:LPROCESSING,oBSA2:LPROCESSING,oBSB1:LPROCESSING)},108,024,,,,.T.,,"",,,,.F. )
	oBCanc := TButton():New( 196,259,"Cancelar"      ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oBOk   := TButton():New( 196,319,"Ok"            ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)

Return
Static Function avisotab(lSA1,lSA2,lSB1)


	CriaArrExcel(lSA1,lSA2,lSB1)


return(.T.)

Static Function CriaArrExcel(lSA1,lSA2,lSB1)

	//RpcSetEnv("99","01")
	Local aArea     := FWGetArea()
	Local cDirIni   := GetTempPath()
	Local cTipArq   := 'Texto (*.txt) |  (*.txt)'
	Local cTitulo   := 'Seleção de Arquivos para Processamento'
	Local lSalvar   := .F.
	Local cArqSel   := ''
	Private cArqCSV := ""

	//Chama a função para buscar arquivos
	cArqSel := tFileDialog(;
		cTipArq,;  // Filtragem de tipos de arquivos que serão selecionados
	cTitulo,;  // Título da Janela para seleção dos arquivos
	,;         // Compatibilidade
	cDirIni,;  // Diretório inicial da busca de arquivos
	lSalvar,;  // Se for .T., será uma Save Dialog, senão será Open Dialog
	;          // Se não passar parâmetro, irá pegar apenas 1 arquivo; Se for informado GETF_MULTISELECT será possível pegar mais de 1 arquivo; Se for informado GETF_RETDIRECTORY será possível selecionar o diretório
	)

	//Se tiver o arquivo selecionado e ele existir
	If ! Empty(cArqSel) .And. File(cArqSel)
		//Faz a conversão de XLS para CSV
		cArqCSV := cArqSel

		//Se o arquivo XLS existir
		If File(cArqCSV)
			Processa({|| fImporta(cArqCSV,lSA1,lSA2,lSB1) }, 'Importando...')
		EndIf
	EndIf

	FWRestArea(aArea)

return(.T.)
/*/{Protheus.doc} fImporta
Função que processa o arquivo e realiza a importação para o sistema
@author Daniel Atilio
@since 16/07/2022
@version 1.0
@type function
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

Static Function fImporta(cArqSel,lSA1,lSA2,lSB1)

	Local nTotLinhas := 0
	Local cLinAtu    := ''
	Local nLinhaAtu  := 0
	Local nX   := 0
	Local nZ   := 0
	Local aLinha     := {}
	Local aSXArr     := {}
	Local oArquivo

	Private aDados         := {}
	Private lMSHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto    := .F.
	//Variáveis da Importação
	Private cSeparador := ';'


	//Definindo o arquivo a ser lido
	oArquivo := FWFileReader():New(cArqSel)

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
			oArquivo := FWFileReader():New(cArqSel)
			oArquivo:Open()

			for nX := 1 to len(aLinhas)

				//Incrementa na tela a mensagem
				nLinhaAtu++
				IncProc('Analisando linha ' + cValToChar(nLinhaAtu) + ' de ' + cValToChar(nTotLinhas) + '...')

				//Pegando a linha atual e transformando em array
				cLinAtu := oArquivo:GetLine()

				aLinha  := Separa(aLinhas[nX], cSeparador)

				//Se houver posições no array
				If Len(aLinha) > 0
					aadd(aSXArr ,{aLinha})
				EndIf

			next

			if !Empty(aSXArr) .AND. Len(aSXArr) >= 1

				if lSA1

					For nZ := 1 to len(aSXArr)
						DbSelectArea("SA1")
						DbSetOrder(1)
						RecLock("SA1",.T.)
						SA1->A1_COD	    := aSXArr[nZ][1][1]
						SA1->A1_LOJA	:= aSXArr[nZ][1][2]
						SA1->A1_NOME    := aSXArr[nZ][1][3]
						SA1->A1_PESSOA	:= aSXArr[nZ][1][4]
						SA1->A1_END	    := aSXArr[nZ][1][5]
						SA1->A1_NREDUZ	:= aSXArr[nZ][1][6]
						SA1->A1_BAIRRO	:= aSXArr[nZ][1][7]
						SA1->A1_TIPO	:= aSXArr[nZ][1][8]
						SA1->A1_EST	    := aSXArr[nZ][1][9]
						SA1->A1_CEP	    := aSXArr[nZ][1][10]
						SA1->A1_MUN	    := aSXArr[nZ][1][11]
						SA1->A1_CGC	    := aSXArr[nZ][1][12]
						SA1->A1_DDD	    := aSXArr[nZ][1][13]
						SA1->A1_TEL     := aSXArr[nZ][1][14]
						MSUNLock()
					next
					ALERT("Importado")
				Endif

				if lSA2
					For nZ := 1 to len(aSXArr)
						DbSelectArea("SA2")
						DbSetOrder(1)
						RecLock("SA2",.T.)
						SA2->A2_COD	    := aSXArr[nZ][1][1]
						SA2->A2_LOJA	:= aSXArr[nZ][1][2]
						SA2->A2_NOME    := aSXArr[nZ][1][3]
						SA2->A2_END 	:= aSXArr[nZ][1][4]
						SA2->A2_NREDUZ	:= aSXArr[nZ][1][6]
						SA2->A2_BAIRRO	:= aSXArr[nZ][1][5]
						SA2->A2_EST	    := aSXArr[nZ][1][7]
						SA2->A2_MUN	    := aSXArr[nZ][1][8]
						SA2->A2_CEP	    := aSXArr[nZ][1][9]
						SA2->A2_TIPO	:= aSXArr[nZ][1][10]
						SA2->A2_CGC	    := aSXArr[nZ][1][11]
						SA2->A2_DDD	    := aSXArr[nZ][1][12]
						SA2->A2_TEL	    := aSXArr[nZ][1][13]
						MSUNLock()
					next
					ALERT("Importado")
				Endif
				
			Endif

		Else
			MsgStop('Arquivo não tem conteúdo!', 'Atenção')
		EndIf

		//Fecha o arquivo
		oArquivo:Close()
	Else
		MsgStop('Arquivo não pode ser aberto!', 'Atenção')
	EndIf

return(.T.)

//Essa função foi baseada como referência no seguinte link: https://stackoverflow.com/questions/1858195/convert-xls-to-csv-on-command-line


