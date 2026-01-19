#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"
#Define CRLF CHR(13)+CHR(10)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ura131_   ³ Autor ³                       ³ Data ³ 99.99.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function Ura131_()

Local aArea := GetArea() 
Local cMsgNoYes := "Deseja selecionar os sindicatos para realização deste calculo ? "   
Local cPerg := Substr("URA001X"+Space(10),1,10)
Local aRegs := {}

If MsgNoYes( OemToAnsi( cMsgNoYes ) , "" )

	aAdd(aRegs,{cPerg,"01","Selecione Sindicatos"," " ," ","mv_ch1","C",30,0,0,"G","U_cSind_()","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	ValidPerg(aRegs,cPerg)
	Pergunte(cPerg)		
		                

//	u_cSind_()
	
EndIF     

GPEM250()

RestArea(aArea)
Return              


User Function cSind_(l1Elem , lTipoRet) 

Local __cArea__ := GetArea()
Local _xSindic  := ""
Local cTitulo   :=""
Local MvPar 
Local l1Elem
Local MvParDef  :=""
Private aCat    :={}
Private lTipoRet:= .T.   

l1Elem :=  .F.

cAlias := Alias() 					 // Salva Alias Anterior

IF lTipoRet
	oWnd := GetWndDefault()
	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno
EndIF

dbSelectArea("RCE") 
	dbGoTop()
	While !Eof() 
		Aadd(aCat,RCE->RCE_CODIGO + " - " + Alltrim(RCE->RCE_DESCRI))
		MvParDef+=RCE->RCE_CODIGO
	dbSkip()
Enddo


IF lTipoRet
	IF f_Opcoes(@MvPar,"Selecione os Sindicatos",aCat,MvParDef,12,49,l1Elem,2,10,.T.) 
		&MvRet   := mvpar	
	EndIF
EndIF

For nx := 1 to Len(mvpar) Step 2
   If Substr(mvpar,nx,2) != "*"
	   _xSindic += Substr(mvpar,nx,2) + "/"
	EndIF   
Next

PutMv( "MV_XSINDIC", _xSindic ) 

RestArea(__cArea__)
Return

User Function fCalc131_()

Local __cArea__ := GetArea()
Local cVar__ := ""   

cVar__ := GetMv("MV_XSINDIC")

If !(SRA->RA_SINDICA $ cVar__)
	FinalFun()
EndIf

RestArea(__cArea__)

Return