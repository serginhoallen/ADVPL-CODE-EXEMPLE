#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "RWMAKE.CH"

/*/-----------------------------------------------------------
{Protheus.doc} AMBA051()
Amarração Servico x Centro de Custo

Uso: AMBIPAR

@sample
//U_AMBA051()

@author Anderson Fernandes - Logithink         
@since 27/08/2021
@version 1.0
-----------------------------------------------------------/*/
User Function AMBA051()
    chkfile("ZZD")
    AxCadastro("ZZD","Servico x Centro de Custo","U_AMBA51E()","U_AMBA51I()")
Return

User Function AMBA51I()
Local lRet := .T.

DbSelectAre("SX5")
SX5->(DbSetOrder(1))
If SX5->(!dbSeek(xFilial('SX5')+'L4'+AllTrim(M->ZZD_SERVIC)))
    If MsgYesNo('Confirma cadastro de serviço na tabela SX5 - L4? Novo serviço '+AllTrim(M->ZZD_SERVIC)+' Descrição: '+ AllTrim(M->ZZD_DESCRI)) 
        RecLock("SX5", .T.)
            SX5->X5_FILIAL      := xFilial('SX5')
            SX5->X5_TABELA      := 'L4'
            SX5->X5_CHAVE       := AllTrim(M->ZZD_SERVIC)
            SX5->X5_DESCRI      := AllTrim(M->ZZD_DESCRI)
            SX5->X5_DESCSPA     := AllTrim(M->ZZD_DESCRI)
            SX5->X5_DESCENG     := AllTrim(M->ZZD_DESCRI)
        SX5->(MsUnlock())
    EndIf   
EndIf

DbSelectAre("SX5")
ZZD->(DbSetOrder(1))
If ZZD->(dbSeek(xFilial('ZZD')+AllTrim(M->ZZD_SERVIC)))
    MsgStop("Serviço ja cadastrado, nesta filial.","ATENCAO")
    lRet := .F.
EndIf    

Return lRet

User Function AMBA51E()
Local lRet := .T.

DbSelectAre("SX5")
SX5->(DbSetOrder(1))
If SX5->(dbSeek(xFilial('SX5')+'L4'+AllTrim(ZZD->ZZD_SERVIC)))
    If MsgYesNo("Deseja excluir também da tabela SX5 - L4? ") 
        RecLock("SX5", .f.)
            SX5->(DbDelete())
        SX5->(MsUnlock())
    EndIf
EndIf

Return lRet

//fUNÇÃO TEMPORARIA PARA PRIMEIRA CARGA NA TABELA ZZD
User Function ImpL4xX5()
Private aHeader   := {}
Private aLog	  := {}
Private cArquivo  := Space(100)

@ 200,1 TO 390,390 DIALOG oLeTxt TITLE OemToAnsi("Rotina de atualização ZZD   - Via Excel")
@ 07,10 TO 090,190
@ 10,013 Say "Escolha as planilhas para processamento. C Custo x Serviço"
@ 24,013 Button OemToAnsi("Planilha ZZD") Size 65,12 Action AbreArq() Object btnProc
@ 24,083 Get cArquivo SIZE 100,10 PICTURE "@!" WHEN .F.


@ 71,118 BMPBUTTON TYPE 01 ACTION fProcessa(cArquivo)
@ 71,148 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)

Activate Dialog oLeTxt Centered	

Return

Static Function AbreArq()
Local cTipo :=""
Local cFile :=""

cTipo :="Arquivos de Texto *.CSV        |*.CSV | "
cFile :=cGetFile(cTipo,"Arquivos de Texto",0,"\",.T.,GETF_LOCALHARD + GETF_LOCALFLOPPY)
cArquivo := cFile
Return .T.

//////////
Static Function fProcessa()
    Processa({|lEnd| Carrega()},'Carregando dados da planilha...')
Return
/////////

Static Function Carrega()
Local lLibera 	:= .T.
Local I         :=  0

Private aServ     := {}

	If Empty(cArquivo) 
		Alert("Favor escolher uma planilha.")
		lLibera := .F.
	Else
		//////////
		//leitura e verificação do arquivo DE/PARA
		cArq	:= alltrim(cArquivo)
		nHdl    := fOpen(cArq,0)
		FT_FUSE(cArq)
		FT_FGoTop()

        // Retorna o nÃºmero de linhas do arquivo
        nLast := FT_FLastRec()
        ProcRegua(nLast)	

        FT_FGoTop() 
		cBuf := Alltrim(FT_FREADLN())

		//Percorre o arquivo 
		While !FT_FEOF(cArq)
			I++
            IncProc(I)
			iF I >= 2  
				cBuf    := Alltrim(FT_FREADLN(cArq))
				aVal 	:= Strtokarr(cBuf, ";")   
                cFili   := Alltrim(aVal[7])     
                cServ   := StrZero(Val(aVal[2]),3)   
                cDesc   := Alltrim(aVal[3])   
                cCCusto := Alltrim(aVal[4]) 
                cItem   := Alltrim(aVal[5]) 
                cClasse := Alltrim(aVal[6]) 

                DbSelectArea("ZZD")
                RecLock("ZZD",.T.)
                    ZZD->ZZD_FILIAL     := cFili
                    ZZD->ZZD_SERVIC     := cServ
                    ZZD->ZZD_DESCRI     := cDesc   
                    ZZD->ZZD_CC         := cCCusto                   
                    ZZD->ZZD_ITCTA      := cItem
                    ZZD->ZZD_CLVL       := cClasse             
                ZZD->(MsUnlock())
            EndIf
			// Pula para proxima linha
			FT_FSKIP()
		End                
    EndIf
	MsgInfo( "Fim do processo." , "Fim" )
	
Return    
