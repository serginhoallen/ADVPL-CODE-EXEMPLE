#INCLUDE "RWMAKE.CH" 

USER FUNCTION fImpHOf__() 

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
AADD(aSays,OemToAnsi("Filial - Matricula - Data Inicial - Data Final"))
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
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,"-",""))
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,"%",""))

	If Len(AllTrim(__cEDILinTxt)) > 0
		aArqTxt := Separa(__cEDILinTxt , ';' ) 	
		If Len(aArqTxt) == 3 
			aADd(aGrv__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[2]),6),CTOD(aArqTxt[3]),CTOD("//")})
		ElSeIf Len(aArqTxt) == 4 
			aADd(aGrv__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[2]),6),CTOD(aArqTxt[3]),CTOD(aArqTxt[4])})
		EndIf
	EndIf
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

ProcRegua(Len(aGrv__))

If Len(aGrv__) > 0 
	fGrvSZB_()
	cMsg := "Rotina executada com sucesso !"
	Aviso( "Atencao", cMsg, { "OK" } ) 
EndIf

Return      

Static Function fGrvSZB_()

Local nxn		:= 0  
Local cFil__	:= ""
Local cMat__	:= "" 
Local dDta1__
Local dDta2__


dbSelectArea("SZB")
dbSetorder(1) //ZB_FILIAL+ZB_MAT+DTOS(ZB_DATAINI)
dbGoTop()

For nxn := 1 To Len(aGrv__) 

	cFil__ := aGrv__[nxn,1]
	cMat__ := aGrv__[nxn,2]
	dDta1__:= aGrv__[nxn,3]
	dDta2__:= aGrv__[nxn,4]
	
	If lTpPrc_ == 1

		If !(SZB->(dbSeek(cFil__ + cMat__ + DTOS(dDta1__))))
			
			SZB->(RecLock("SZB",.T.))
		
		Else
			                         
			SZB->(RecLock("SZB",.F.))
		
		EndIf
		
			SZB->ZB_FILIAL 	:= cFil__
			SZB->ZB_MAT 	:= cMat__
			SZB->ZB_DATA	:= Date() 
			SZB->ZB_DATAINI	:= dDta1__
			SZB->ZB_DATAFIM	:= dDta2__ 
			
			SZB->(MsUnLock()) 

	Else
	
		If !(SZB->(dbSeek(cFil__ + cMat__)))
		
			SZB->(RecLock("SZB",.T.))
			
			SZB->ZB_FILIAL 	:= cFil__
			SZB->ZB_MAT 	:= cMat__
			SZB->ZB_DATA	:= Date() 
			SZB->ZB_DATAINI	:= dDta1__
			SZB->ZB_DATAFIM	:= dDta2__ 
			
			SZB->(MsUnLock())
		
		EndIf 
	
	EndIf


Next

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
