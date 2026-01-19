#INCLUDE "RWMAKE.CH" 

USER FUNCTION IMPSRJ() 

Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.
cCadastro := OemToAnsi("Importacao de Planilha CSV")
cPerg     := Substr("3IMPSP4X"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Arquivo       ?","","","mv_chi","C",030,0,0,"G",""			,"mv_par01"	,""				,"","","","",""			,"","","","",""		,"","","",""}) 
AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV com o layout.:")) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
	Processa({|lEnd| IrlProc__(),"Importando..."})
Endif

Return( Nil )

Static Function IrlProc__()

Local nxn				:= 0
Private cArqAtu	 		:= alltrim(mv_par01)
Private __cEDILinTxt	:= ""
Private aArqTxt			:= {}  
Private aDd__			:= {} 
Private aLogx_			:= {}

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
	aArqTxt			:= Separa(__cEDILinTxt , ';' ) 
	
	aADd(aDd__,{aArqTxt[1],aArqTxt[2],aArqTxt[3],aArqTxt[4]})
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

ProcRegua(Len(aDd__))

dbSelectArea("SRJ")
dbSetorder(1) 
dbGoTop()

If Len(aDd__) > 0
	
	For nxn := 1 To Len(aDd__) 
	
			
		If !(SRJ->(dbSeek(Space(05) + StrZero(Val(aDd__[nxn,1]),5) )))
			SRJ->(RecLock("SRJ",.T.))
		Else    
			SRJ->(RecLock("SRJ",.F.))	
		EndIf
		
			
		SRJ->RJ_FILIAL  := Space(05)
		SRJ->RJ_FUNCAO  := StrZero(Val(aDd__[nxn,1]),5)
		SRJ->RJ_DESC	:= aDd__[nxn,2] 		
		SRJ->RJ_CPLFUN	:= aDd__[nxn,3]
		SRJ->RJ_CODCBO	:= aDd__[nxn,4] 		
		
		SRJ->(MsUnLock()) 

	Next
	
EndIf 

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
