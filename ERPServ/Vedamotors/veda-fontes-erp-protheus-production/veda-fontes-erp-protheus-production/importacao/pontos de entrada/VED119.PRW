#include "rwmake.ch"
#include "topconn.ch"         

User Function VED119()

/**********************************************************************************************************************************************************
Data...........: 21.04.2006
Descricao…: PROGRAMA PARA IMPORTACAO DE ARQUIVO CEP - CAPABILIDADE
***********************************************************************************************************************************************************/

	/*Private oLerTxt
	
	//variaveis globais
	primeirapalavra 	:= ''
	tamanhopp		:= 0
    contbegin			:= 0
    primeirobegin		:= .t.
    codpro				:= space(15)
    op						:= space(11)
    operador			:= space(40)
    datateste			:= space(08)
    
    
	cArq1     := 'c:\cep\correto.txt'

	@ 200,1 TO 380,400 DIALOG oLerTxt TITLE OemToAnsi("Importacao CEP")
	@ 02,10 TO 080,390
	@ 10,018 Say " Este programa ira ler o conteudo dos arquivos textos, conforme"
	@ 18,018 Say " os parametros definidos pelo usuario, para importar o CEP."
	@ 40,018 Say "Arquivo Atual: "
	@ 40,060 GET cArq1
	@ 80,128 BMPBUTTON TYPE 01 ACTION LerTxt()
	@ 80,158 BMPBUTTON TYPE 02 ACTION Close(oLerTxt)

	Activate Dialog oLerTxt Centered

Return


Static Function LerTxt

	Private nHdl    := fOpen(cArq1)

	Private cEOL    := "CHR(13)+CHR(10)"
	If Empty(cEOL)
    	cEOL := CHR(13)+CHR(10)
	Else
    	cEOL := Trim(cEOL)
	    cEOL := &cEOL
	Endif

	If nHdl == -1
    	MsgAlert("O arquivo de nome "+cArq1+" nao pode ser aberto! Verifique os parametros.","Atencao!")
	    Return
	Endif

	Processa({|| LerDados() },"Processando...")
Return

Static Function LerDados

	Public nTamFile, nTamLin, nBtLidos
	Public cBuffer, nItem


	nTamFile  := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	nTamLin   := 70+Len(cEOL)
	cBuffer   := Space(nTamLin) // Variavel para criacao da linha do registro para leitura

	ProcRegua(nTamFile) // Numero de registros a processar
	nBtLidos  := fRead(nHdl,@cBuffer,nTamLin) // Leitura da primeira linha do arquivo texto
	
	While nBtLidos >= nTamLin.or. nBtLidos = 70
		IncProc("Bytes Processados Arquivo Atual: " + strzero(nBtLidos,6) + "/" + strzero(nTamFile,6))
		
		if Substr(cBuffer,1,1) = ":" // verificar se a linha posicionada é a linha de um BEGIN ou END
				
				if Substr(cBuffer,1,1) = ":BEGIN" .and. primeirobegin //para verificar se é o primeiro begin
					contbegin += 1
					if contbegin == 2 
						primeirobegin := .f.
					endif
				endif
				
				nBtLidos := fRead(nHdl,@cBuffer,nTamLin) //Leitura da proxima linha do arquivo texto
			else
				Palavra() // alimenta dados da primeira palavra
				if primeirapalavra == "Prompt" .and. primeirobegin //executa apenas para o primeiro begin
						AlimentaPrompt()						
				endif
				return
		endif
			    
	EndDo     
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	fClose(nHdl)
	Alert("Importacao finalizado com sucesso...")
      
Return        

//****************************************************************************************************************************************
Static Function Inicilializa()
	primeirapalavra 	:= "" 
	tamanhopp		:= 0
Return

//****************************************************************************************************************************************
Static Function Palavra()
	pos := 2
	While Substr(cBuffer,pos,1) != " "
		primeirapalavra	:= primeirapalavra + Substr(cBuffer,pos,1)
		tamanhopp		+= 1
		pos					+= 1
	EndDo
Return

//****************************************************************************************************************************************
Static Function AlimentaPrompt()
	pos := tamanhopp
	cPrompt := ""
	While Substr(cBuffer,pos,1) != ","
			pos
			cPrompt += cPrompt + 
			pos		+= 1		
	EndDo		*/
Return