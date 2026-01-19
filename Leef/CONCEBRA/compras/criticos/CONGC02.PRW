#include "rwmake.ch" 
#INCLUDE "FiveWin.ch" 
/*============================================================================
* Programa....: CONGC02
* Objetivo....: Gatilho na Nota Fiscal de Entrada pelo Campo D1_OCORREM.
*             : Se D1_GRUPCRI estiver informado e D1_OCORREM == "S", abrirá uma                                                         
*             : tela para informacao da ocorrencia.
* Autor.......: Reiner
* Data........: Maio/2009
*-----------------------------------------------------------------------------
* Autor      |   Data   | Alteracao
*------------|----------|-----------------------------------------------------
*===========================================================================*/
User Function CONGC02()

Local aArea    := GetArea() 
Local aAreaSD1 := SD1->(GetArea()) 
Local cGrupCri := ACOLS[N,2]                      
Local cOcorren := M->D1_OCORREM
Local cOcor250 := Space(250)
Local cTitle   :=OemToAnsi("Ocorrência") 
Local cTitle1  :=OemToAnsi("Ocorrência: ")
Local oObsGC    

Private cInfOcor := .F.

DEFINE MSDIALOG oObsGC TITLE cTitle FROM 082,055 TO 200,650 PIXEL OF oMainWnd
      
       @ 05,018 Say OemToAnsi("Preencha a Ocorrência Referente ao Fornecedor abaixo: ") Size 200,008 of oObsGC PIXEL
       @ 15,018 Say OemToAnsi("Código :"+ca100For+"-"+cLoja+" Nome: "+SA2->A2_NOME)     Size 250,008 of oObsGC PIXEL
       @ 26,018 Say OemToAnsi(cTitle1)                                                  Size 040,008 of oObsGC PIXEL
       @ 26,055 MsGet cOcor250 Picture '@!'                                             Size 230,009 of oObsGC PIXEL
       @ 40,018 Say OemToAnsi("N.Fiscal:")                                              Size 040,008 of oObsGC PIXEL
       @ 40,055 Say cNFiscal Picture '@!'                                               Size 040,008 of oObsGC PIXEL
       @ 40,080 Say OemToAnsi("N.Serie:")                                               Size 040,008 of oObsGC PIXEL
       @ 40,105 Say cSerie Picture '@!'                                                 Size 040,008 of oObsGC PIXEL

       @ 45,260 BUTTON "Confirme"        Size 034,011 of oObsGC PIXEL ACTION F100Cont(cGrupCri,cOcor250,ca100For,cLoja,cNFiscal,cSerie,oObsGC)
        
ACTIVATE DIALOG oObsGC CENTERED   
         
If !cInfOcor 
   cOcorren := " "
EndIf   

// retorna area original
RestArea(aAreaSD1)
RestArea(aArea)

Return (cOcorren)   


Static Function F100Cont(cGrupCri,cOcor250,ca100For,cLoja,cNFiscal,cSerie,oObsGC)

If !Empty(cOcor250) 

   cInfOcor := .T.

	dbSelectArea("SAD") 
	dbSetOrder(2)
	If dbSeek(xFilial("SAD")+cGrupCri+ca100For+cLoja) 
	
      RecLock("SAD",.F.)  
	        SAD->AD_DTOCOR  := dDataBase
	        SAD->AD_NFSROCO := cNFiscal+"/"+cSerie
	        SAD->AD_OCORREN := cOcor250  
      MsUnLock()  
	          
      dbSelectArea("SZ4") 
      dbSetOrder(1)
      RecLock("SZ4",.T.)    
	       SZ4->Z4_FILIAL  := xFilial("SZ4") 
	       SZ4->Z4_GRUPCRI := cGrupCri 
	       SZ4->Z4_FORNECE := ca100For
	       SZ4->Z4_LOJA    := cLoja
	       SZ4->Z4_NFISCAL := cNFiscal       
	       SZ4->Z4_NSERIE  := cSerie 
	       SZ4->Z4_DTOCOR  := dDataBase
	       SZ4->Z4_OCORREN := cOcor250
      MsUnLock() 
       
      Close(oObsGC)
   Else 
      MsgBox(Substr(cUsuario,7,13) +", Não será possível informar ocorrência. Fornecedor X Grupo Critico não encontrado!","ALERT")  
   EndIf   
   
Else	
   MsgBox(Substr(cUsuario,7,13) +", inclua uma observação, ou finalize sem confirmar!","ALERT")  
EndIf
   
	       
Return	 

