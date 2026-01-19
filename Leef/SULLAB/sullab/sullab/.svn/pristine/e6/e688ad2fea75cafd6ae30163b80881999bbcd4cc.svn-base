#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#include "jpeg.ch"
#DEFINE CRLF Chr( 13)+Chr( 10)
User Function RMS_IMP()
Local aTipo			:={'N','B','D'}
Local cFile 		:= Space(10)
Local Nx := 1
Local kk := 1
Local Ni := 1
Local nItem := 1
Private Caminho 	:= "\system\XML\"
Do While .T.

	cCodBar := Space(100)
	DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 400,500 TITLE OemToAnsi(' Leitura Arquivo ') PIXEL	// "Movimenta‡„o Banc ria"

	@ 003,005 Say OemToAnsi("Arquivo:") Size 040,030
	@ 003,060 Get cCodBar  Picture "@!S80" Valid (AchaFile(@cCodBar),If(!Empty(cCodBar),_oPT00005:End(),.t.))  Size 150,030
	@ 135,060 Button OemToAnsi("Arquivo") Size 036,016 Action (GetArq(@cCodBar),_oPT00005:End())
	@ 135,110 Button OemToAnsi("Ok")  Size 036,016 Action (_oPT00005:End())
	@ 135,160 Button OemToAnsi("Sair")   Size 036,016 Action Fecha()
    @ 004,001 Jpeg File "g:\trabalho\teste.jpg" Size 100,150 Pixel Of _oPT00005
	Activate Dialog _oPT00005 CENTERED
	cFile := cCodBar
	If !File(cFile) .and. !Empty(cFile)
		MsgAlert("Arquivo Não Encontrado no Local de Origem Indicado!")
		Return
    Endif
    Importar(cFile)
    exit
Enddo
Return


Static Function Importar(cArqImpor)
    Local cLinha := ""  
    Local nLinha := 0
    Local aDados := {}
    Local nTamLinha := 0
    Local nTamArq:= 0
    Local i := 0

    //Valida arquivo
    If !file(cArqImpor)
        Aviso("Arquivo","Arquivo não selecionado ou invalido.",{"Sair"},1)
        Return
    Else     
        //+---------------------------------------------------------------------+
        //| Abertura do arquivo texto                                           |
        //+---------------------------------------------------------------------+
        nHdl := fOpen(cArqImpor)
    
        If nHdl == -1 
            IF FERROR()== 516 
                ALERT("Feche a planilha que gerou o arquivo.")
            EndIF
        EndIf
        
        //+---------------------------------------------------------------------+
        //| Verifica se foi possível abrir o arquivo                            |
        //+---------------------------------------------------------------------+
        If nHdl == -1
            cMsg := "O arquivo de nome "+cArqImpor+" nao pode ser aberto! Verifique os parametros."
            MsgAlert(cMsg,"Atencao!")
            Return
        Endif
        
        //+---------------------------------------------------------------------+
        //| Posiciona no Inicio do Arquivo                                      |
        //+---------------------------------------------------------------------+
        FSEEK(nHdl,0,0)
        
        //+---------------------------------------------------------------------+
        //| Traz o Tamanho do Arquivo TXT                                       |
        //+---------------------------------------------------------------------+
        nTamArq:=FSEEK(nHdl,0,2)
        
        //+---------------------------------------------------------------------+
        //| Posicona novamemte no Inicio                                        |
        //+---------------------------------------------------------------------+
        FSEEK(nHdl,0,0)
        
        //+---------------------------------------------------------------------+
        //| Fecha o Arquivo                                                     |
        //+---------------------------------------------------------------------+
        fClose(nHdl)
        FT_FUse(cArqImpor)  //abre o arquivo 
        FT_FGOTOP()         //posiciona na primeira linha do arquivo      
        nTamLinha := Len(FT_FREADLN()) //Ve o tamanho da linha
        FT_FGOTOP()
        
        //+---------------------------------------------------------------------+
        //| Verifica quantas linhas tem o arquivo                               |
        //+---------------------------------------------------------------------+
        nLinhas := nTamArq/nTamLinha
        
//        ProcRegua(nLinhas)
    
        aDados:={}  
        While !FT_FEOF() //Ler todo o arquivo enquanto não for o final dele
           
//            IncProc('Importando Linha: ' + Alltrim(Str(nCont)) )
          
            clinha := FT_FREADLN() 
    
            aadd(aDados,Separa(cLinha,";",.T.))

            FT_FSKIP()
        EndDo

        FT_FUse()
        fClose(nHdl)
    EndIf
    
//    ProcRegua(len(aDados))
    
    For i := 1 to len(aDados)
//Considerando que no arquivo txt contenha 2 colunas, mostre na tela linha a linha
//        alert(aDados[i,1] + " " + aDados[i,2])
		if SB1->(dbSetOrder(1), dbSeek(xFilial("SB1")+aDados[i,1]))
         	@ 005,005 Say OemToAnsi("CODIGO :" + aDados[i,1]) Size 040,030
			RecLock("SB1",.F.)
			SB1->B1_RMS := aDados[i,2]
			SB1->B1_RMSVIG := aDados[i,3]
   			MSUnLock()
		endif
    Next
    Aviso("Atenção","Importação com exito!",{"Ok"},1)
Return


Static Function AchaFile(cCodBar)
Local aCompl := {}
Local cCaminho := Caminho
Local lOk := .f.
Local oNf
Local oNfe
Local nArq := 1

If Empty(cCodBar)
	Return .t.
Endif

/*AAdd(aCompl,'_v1.10-procNFe.xml')
AAdd(aCompl,'-nfe.xml')
AAdd(aCompl,'.xml')
AAdd(aCompl,'-procnfe.xml')

For nC := 1 To Len(aCompl)
If File(cCaminho+AllTrim(cCodBar)+aCompl[nC])
cCodBar := AllTrim(cCaminho+AllTrim(cCodBar)+aCompl[nC])
lOk := .t.
Exit
Endif
Next

*/

aFiles := Directory(cCaminho+"\*.CSV", "D")

For nArq := 1 To Len(aFiles)
	cFile := AllTrim(cCaminho+aFiles[nArq,1])
	
	nHdl    := fOpen(cFile,0)
	nTamFile := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	If AT(AllTrim(cCodBar),AllTrim(cBuffer)) > 0
		cCodBar := cFile
		lOk := .t.
		Exit
	Endif
Next
If !lOk
	Alert("Nenhum Arquivo Encontrado, Por Favor Selecione a Opção Arquivo e Faça a Busca na Arvore de Diretórios!")
Endif
Return lOk

Static Function GetArq(cFile)
cFile:= cGetFile( "Arquivo CSV (*.csv) | *.csv", "Selecione o Arquivo CSV",,'\system\XML',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),, ) //Exerga Unidade Mapeadas - Poliester
Return cFile

StatiC Function Fecha()
Close(_oPT00005)
Return


