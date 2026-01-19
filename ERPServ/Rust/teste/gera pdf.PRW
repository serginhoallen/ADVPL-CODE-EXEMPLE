// Gera um relatório em PDF

#INCLUDE "topconn.ch"
#INCLUDE "SHELL.CH"
#INCLUDE "Protheus.ch"                                
#INCLUDE "TBICONN.CH"
#INCLUDE "FWPrintSetup.ch"

#DEFINE IMP_SPOOL 2
                                                                          

User Function FWiRelPad
Private oPrinter      
PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01"


oFont1 := TFont():New( "Courier New", , -18, .T.)

If oPrinter == Nil
     lPreview := .T.
     oPrinter      := FWMSPrinter():New('walney',6,.F.,,.T.)
     oPrinter:SetPortrait()
     //oPrinter:Setup()
     oPrinter:SetPaperSize(9)
     oPrinter:SetMargin(60,60,60,60)
     oPrinter:cPathPDF :="C:\TEMP\"       
EndIf       

oPrinter:StartPage()
oPrinter:Box(10,10,400,501)
oPrinter:Say( 10, 10, "texto para visualização", oFont1, 1400, CLR_HRED)
        
oPrinter:EndPage()


If lPreview
     oPrinter:Preview()
EndIf                      

FreeObj(oPrinter)
oPrinter := Nil


Return