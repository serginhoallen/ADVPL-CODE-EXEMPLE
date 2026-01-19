#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: ImportaCli.PRW                                                            ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 26/05/2021                                                           ##
// Objetivo..: Faz a leitura de uma tabela csv para importar clientes               ##
//					                                            					##
// ###################################################################################

User Function CliZen()
    
    Private oTelaIni
	Private cArquivo := ""
	Private cCaminho := "" 
	Private oFile1 	  := Nil
	Private oDest 	  := Nil
	Private oConfirm  := Nil
 
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'ATF'

	@ 200,001 TO 430,300 DIALOG oTelaIni TITLE 'Importação de Clientes'
	@ 002,002 TO 040,150 OF oTelaIni Pixel

	@ 005,008 Say "Arquivo de Importacao CSV"  OF oTelaIni Pixel

	@ 014,008 MSGET  oFile1 VAR cArquivo WHEN .F. SIZE 100,09  OF oTelaIni Pixel

	@ 014,114 BUTTON "Abrir"    SIZE 30,11  ACTION (fSelecFile(@cArquivo,@cCaminho))               OF oTelaIni Pixel
	@ 095,085 BUTTON "Cancelar" SIZE 30,12  ACTION (oTelaIni:End()) Message "Cancelar Importacao"  OF oTelaIni Pixel
	@ 095,118 BUTTON oConfirm PROMPT "Confirmar" 	SIZE 30,12 	ACTION ( IIF(fValida(),oTelaIni:End(),) ) Message "Confirmar Importacao"  OF oTelaIni Pixel

	Activate Dialog oTelaIni Centered 
Return

Static Function fSelecFile(cArquivo,cCaminho)

	Local cTipoArq := "Arquivo (*.CSV)        | *.CSV | " // Tipo do Arquivo
	Local aFile    := {}                                  // Array com o Arquivo

    cCaminho := cGetFile(cTipoArq,"Escolha o caminho do Arquivo")
	aFile := Directory(cCaminho)
	cArquivo := aFile[1][1]
Return

Static Function fValida()
	
    Local lRet := .T.	

	If Empty(cArquivo) 
		If Empty(cArquivo)
			Aviso("Escolha o arquivo de Importacao","Clique no botao Abrir e selecione um arquivo.",{"OK"})
			Return .F.
		EndIf
	Else
        MsgRun("Aguarde! Incluindo Clientes...", "Atenção!",{|| fExcImport() })
	EndIf
Return lRet

Static Function fExcImport()

	Local nOk       := Nil
	Local aDadosCli := {}
	Local aTmp      := {}
	Local nRegua    := 0
	Local nPerReg   := 0
	Local nInc      := 0
	Local nLinhaB   := 0
	Local nCnt      := 0
	Local cLinha    := ''
	Local oCliente

	If (nOk := FT_FUse(AllTrim(Alltrim(cCaminho)))) == -1
		help(" ",1,"NOFILEIMPOR")
		Return
	EndIf

	nRegua := FT_FLASTREC()
	Procregua(nRegua)
	FT_FGOTOP()
	nPerReg  := 0
	nInc     := 100 / nRegua
	nCnt	 := 0		
	
	While !FT_FEOF()

		nPerReg += nInc
		Incproc("Carregando Arquivo... "+Str(nPerReg,6,2)+"%")
		cLinha 	:= FT_FREADLN()
		nCnt++

		aTmp := {}
		aTmp := separa(cLinha,';',.T.) //Coluna 1: DE	Coluna 2: PARA
		
		If !( Len(aTmp)>0 )
			FT_FSKIP()
			Loop
		EndIf
		
		//Se a linha for a Linha 1 (cabeçalho) pula para a proxima
		If nCnt == 1
			FT_FSKIP()
			Loop
		EndIf

        // Se array com elementos tods em branco, lê próximo registro
		If Alltrim(aTmp[01]) + Alltrim(aTmp[02]) + Alltrim(aTmp[03]) + Alltrim(aTmp[04]) + Alltrim(aTmp[05]) + ;
           	Alltrim(aTmp[06]) + Alltrim(aTmp[07]) + Alltrim(aTmp[08]) + Alltrim(aTmp[09]) + Alltrim(aTmp[10]) + ;
           	Alltrim(aTmp[11]) + Alltrim(aTmp[12]) + Alltrim(aTmp[13]) == ""
		   	nLinhaB += 1
		   	If nLinhaB >=15
		   	   Exit
		   	Else
		   	   FT_FSKIP()
		   	   Loop
		   	Endif
		EndIf
		
		aadd(aDadosCli,{aTmp}) 
		FT_FSKIP()          
	EndDo

	FT_FUSE()

	oCliente := cadastroDeCliente():new() 
	oCliente:execAutoCliente(aDadosCli)
	freeobj(oCliente) 

Return
