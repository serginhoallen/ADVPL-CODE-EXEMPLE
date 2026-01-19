#INCLUDE "RWMAKE.CH"

USER FUNCTION LCMANAD() 
Local cArquivo
Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.
cCadastro := OemToAnsi("Importacao de Lancamentos Manad")
cPerg     := Substr("01LCMANAD"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Arquivo       ?","","","mv_chi","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Data Pgto     ?","","","mv_chm","D",008,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,cPerg)
Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV "))
AADD(aSays,OemToAnsi("LayOut 01: FILIAL - MATRICULA - VERBA - COD CC - VALOR"))

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
	Processa({|lEnd| Proc__(),"Importando..."})
Endif

Return( Nil )

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Carrega Regua Processamento	                                 �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
Static Function Proc__()

Local cMat_
Local cArqAtu	 	:= alltrim(mv_par01)
Local nLi__ 		:= 0
Local lFaz1__ 		:= .F.
Private dDtaPgto_ 	:= mv_par02
Private aVlrs_     	:= {}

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
	lFaz1__ := .F.
	
	__cEDILinTxt 	:= FT_FREADLN()
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,";;",";"))
	aArqTxt			:= Separa(__cEDILinTxt , ';' )
	
	If aArqTxt[1] $ "01/02/03/04/05"
		AAdd(aVlrs_,{AllTrim(StrZero(Val(aArqTxt[1]),2)),AllTrim(StrZero(Val(aArqTxt[2]),6)),AllTrim(aArqTxt[3]),AllTrim(aArqTxt[4]),AllTrim(aArqTxt[5])})	
	EndIf
	
	FT_FSKIP()   // Pula de linha
EndDo
FT_FUSE()    // Fecha o arquivo texto

ProcRegua(Len(aVlrs_))

If Len(aVlrs_) > 0
	
	dbSelectArea("SRD")
	dbSetorder(1)   //FILIAL + MATRICULA + DATARQ + PD
	dbGoTop()
	
	For y := 1 To Len(aVlrs_)
		
		If !(SRD->(dbSeek(AllTrim(aVlrs_[Y,1]) + AllTrim(aVlrs_[Y,2]) + MesAno(dDtaPgto_) + AllTrim(aVlrs_[Y,3]))))
			
			SRD->(RecLock("SRD",.T.))
			
			SRD->RD_FILIAL 	:= aVlrs_[Y,1]
			SRD->RD_MAT 	:= aVlrs_[Y,2]
			SRD->RD_DATPGT	:= dDtaPgto_
			SRD->RD_DATARQ	:= MesAno(dDtaPgto_)
			SRD->RD_PD		:= aVlrs_[Y,3]
			SRD->RD_CC		:= aVlrs_[Y,4]
			SRD->RD_SEMANA	:= SPACE(01)
			SRD->RD_TIPO1	:= "V"
			SRD->RD_TIPO2	:= "G"
			SRD->RD_HORAS	:= 0
			SRD->RD_VALOR	:= VAL(aVlrs_[Y,5])
			
			SRD->(MsUnLock())
			
		EndIf
			
	IncProc()	
	Next
	
EndIf

Return