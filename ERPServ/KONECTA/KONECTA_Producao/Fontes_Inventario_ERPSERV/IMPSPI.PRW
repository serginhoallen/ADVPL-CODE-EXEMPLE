#INCLUDE "RWMAKE.CH" 

USER FUNCTION IMPSPI() 
Local cArquivo
Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.
cCadastro := OemToAnsi("Importacao de Planilha CSV")
cPerg     := Substr("3IMPSPIX"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Arquivo       ?","","","mv_chi","C",030,0,0,"G",""			,"mv_par01"	,""				,"","","","",""			,"","","","",""		,"","","",""}) 
Aadd(aRegs,{cPerg,"02","Sobrepoe      ?","","","mv_chi","N",001,0,0,"C",""			,"mv_par02"	,"1 - Sim"		,"","","","","2 - Nao"	,"","","","",""		,"","","",""}) 
AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV com o layout.:"))
AADD(aSays,OemToAnsi("Filial - Matricula - Nome"))
AADD(aSays,OemToAnsi("Data (Ultimo dia do periodo de ponto)"))  
AADD(aSays,OemToAnsi("Codigo Evento"))  
AADD(aSays,OemToAnsi("Descricao Evento"))  
AADD(aSays,OemToAnsi("Qtd Horas"))  
AADD(aSays,OemToAnsi("Qtd Horas Valorizadas"))  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
	Processa({|lEnd| IrlProc__(),"Importando..."})
Endif

Return( Nil )

Static Function IrlProc__()

Private cArqAtu	 		:= alltrim(mv_par01)
Private lTpPrc_			:= mv_par02
Private __cEDILinTxt	:= ""
Private aArqTxt			:= {}  
Private aGrv__			:= {}  
Private aDd__			:= {} 
Private cChv__			:= ""  
Private cFilt__			:= ""

If ! File(cArqAtu)
	Help(" ",1,"A210NOPEN")
	Return
Endif

FT_FUSE(cArqAtu) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC())
FT_FGOTOP() // Posiciona no inicio do arquivo texto
Private aFunc := {}

While !FT_FEOF()
	
	IncProc()
	
	//-- Verifica se a linha atual esta vazia
	If Empty(AllTrim(FT_FREADLN()))
		FT_FSKIP()//Caso a linha esteja vazia - pula para a proxima
		Loop
	EndIf
	
	aArqTxt := {}
	
	__cEDILinTxt 	:= FT_FREADLN()
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";"))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,":","."))
	aArqTxt			:= Separa(__cEDILinTxt , ';' ) 
	
	aADd(aDd__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[2]),6),aArqTxt[3],CTOD(aArqTxt[4]),StrZero(Val(aArqTxt[5]),3),aArqTxt[6],aArqTxt[7],aArqTxt[8]})
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

ProcRegua(Len(aDd__))

If Len(aDd__) > 0
	
	dbSeLectArea("SRA")
	dbSetOrder(1)      //RA_FILIAL+RA_MAT
	dbGoTop()
	
	For y := 1 To Len(aDd__)
		
		cChv__	:= aDd__[y,1] + aDd__[y,2]  //RA_FILIAL+RA_MAT
			
		cFilt__	:= "SRA->RA_FILIAL + SRA->RA_MAT"
		
		If SRA->(dbSeek(cChv__))
			
			While SRA->(!EOF()) .And. cChv__ == &cFilt__
				
				If Empty(SRA->RA_DEMISSA)
				    
					aADd(aGrv__,{SRA->RA_FILIAL, SRA->RA_MAT,SRA->RA_CC,aDd__[y,5],aDd__[y,4],Val(aDd__[y,7]),Val(aDd__[y,8]) })											    
				
				EndIf
				
				SRA->(DbSkip())
			EndDo
			
		EndIf
		
	Next
	
EndIf 

If Len(aGrv__) > 0 
	fGrvSPi_()
EndIf

Return      

Static Function fGrvSPi_()

Local aArea := GetArea()  
Local nxn	:= 0  
Local cFil__:= ""
Local cMat__:= "" 
Local cCc__	:= ""
LOcal cPd__	:= ""
Local nSalB_:= 0 
Local nSalV_:= 0 

dbSelectArea("SPI")
dbSetorder(1)
dbGoTop()

For nxn := 1 To Len(aGrv__) 

	cFil__ := aGrv__[nxn,1]
	cMat__ := aGrv__[nxn,2]
	cCc__  := aGrv__[nxn,3]
	cPd__  := aGrv__[nxn,4]
	dDta__ := aGrv__[nxn,5]
	nSalB_ := aGrv__[nxn,6] 
	nSalBV_:= aGrv__[nxn,7] 	
   
	If lTpPrc_ == 1

		If !(SPI->(dbSeek(cFil__ + cMat__)))
			
			SPI->(RecLock("SPI",.T.))
		
		Else
			                         
			SPI->(RecLock("SPI",.F.))
		
		EndIf
		
			SPI->PI_FILIAL 	:= cFil__
			SPI->PI_MAT 	:= cMat__
			SPI->PI_DATA	:= dDta__ 
			SPI->PI_PD		:= cPd__
			SPI->PI_CC		:= cCc__ 
			SPI->PI_QUANT	:= nSalB_ 
			SPI->PI_QUANTV	:= nSalBV_ 
			
			SPI->(MsUnLock()) 

	Else
	
		If !(SPI->(dbSeek(cFil__ + cMat__)))
		
			SPI->(RecLock("SPI",.T.))
			
			SPI->PI_FILIAL 	:= cFil__
			SPI->PI_MAT 	:= cMat__
			SPI->PI_DATA	:= dDta__ 
			SPI->PI_PD		:= cPd__
			SPI->PI_CC		:= cCc__ 
			SPI->PI_QUANT	:= nSalB_ 
			SPI->PI_QUANTV	:= nSalBV_ 
			
			SPI->(MsUnLock())
		
		EndIf 
	
	EndIf


Next

RestArea(aArea)
Return  


//* AJUSATNDO GRUPO DE PERGUNTAS *//
Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
