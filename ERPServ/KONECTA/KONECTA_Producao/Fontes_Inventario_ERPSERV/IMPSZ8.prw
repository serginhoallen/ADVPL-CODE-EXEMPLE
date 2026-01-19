#include "rwmake.ch"
#Include "topconn.ch"  
#DEFINE CRLF CHR(13)+CHR(10)

User Function IMPSZ8(aParam)

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("IMPSZ8XXX"+SPACE(10),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia 

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]

EndIf                 

If !_lJob 

	Private lAbortPrint := .F.
	Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("VR - Importa Dias/Valor de Adiantamento") 
	
	Aadd(aRegs,{cPerg,"01","Caminho Arq ?","","","mv_ch1","C",050,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	
	ValidPerg(aRegs,cPerg)    
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("VR - Importa Dias/Valor de Adiantamento"))  
	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
		
	FormBatch( cCadastro, aSays, aButtons )
		
	If nOpca == 1
		Processa({|lEnd| ImpArq__(),"Importando..."})
	Endif
	
Else 

   ImpArq__(_lJob, _cEmp, _cFil)

EndIF

Return Nil

*------------------------------------*
//INICIANDO A IMPORTACAO DO ARQUIVO    //
*------------------------------------*
Static Function ImpArq__()

Local cArqAtu		:= ""
Private aSZ8_     	:= {}      
Private cChvNew		:= ""    
Private nQtd__		:= 0 
Private aRet__		:= {}
Private lGrv__		:= .T.
Private cFil__ 		:= ""
Private cMat__		:= ""
Private dDta__		:= CTOD("//")
Private cTipo__		:= ""
Private cRef__		:= ""
Private nNro__		:= 0 


cArqAtu := AllTrim(mv_par01)

If !File(cArqAtu)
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
				FT_FSKIP()
				Loop
			EndIf
			
			__cEDILinTxt := FT_FREADLN()   
			     
			aAdD(aSZ8_,{Separa(__cEDILinTxt,";")	})   
			
			nQtd__++
			
			/*
			  1 - FILIAL
			  2 - MATRICULA
			  3 - DATA
			  4 - TIPO (0- SUBTRAI/1-SOMA)
			  5 - REFERENCIA (0-VALOR/1-QUANTIDADE)
			  6 - VALOR/QUANTIDADE
			  		
			*/
						
			FT_FSKIP()   
EndDo
FT_FUSE()   

dbSelectArea("SRA")
dbSetOrder(1)
dbGotop()

For n := 1 to Len(aSZ8_) 
     
	 cFil__ 		:= ""
	 cMat__		:= ""
	dDta__		:= CTOD("//")
	cTipo__		:= ""
	cRef__		:= ""
	nNro__		:= 0 

	lGrv__  		:= .T.                     
	cFil__ 		:= StrZero(Val(aSZ8_[n,1,1]),2)
 	cMat__		:= StrZero(Val(aSZ8_[n,1,2]),6)
	cChvNew   := cFil__+ cMat__
	
	If dbSeek(Substr(cChvNew,1,8))
	     While SRA->(!EOF()	.And. (SRA->RA_FILIAL + SRA->RA_MAT) == Substr(cChvNew,1,8)) 
	     
	  		If !Empty(SRA->RA_DEMISSA) .And. SRA->RA_AFASFGT <> '5'
	     		aADd(aRet__,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,"DEMITIDO"})
	     		lGrv__	:= .F.
	     	EndIf    
	     	
	   		If !Empty(SRA->RA_DEMISSA) .And. SRA->RA_AFASFGT == '5'
	     		aADd(aRet__,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,"TRANSFERIDO"})
	     		lGrv__	:= .F.
	     	EndIf    	
	     	
	     	SRA->(dbSkip())
	     EndDo 
	Else
		aADd(aRet__,{cFil__,cMat__,"","NAO LOCALIZADO"})
		lGrv__	:= .F.
	EndIf
	
	If lGrv__
	
		dDta__		:= CTOD(aSZ8_[n,1,3])
		cTipo__		:= AllTrim(aSZ8_[n,1,4])
		cRef__		:= AllTrim(aSZ8_[n,1,5])
		 nNro__		:= Val(StrTran(AllTrim(aSZ8_[n,1,6]),",","."))
	
		fGrvSZ8__()
	EndIf

Next
dbCloseArea("SRA")    
MsgAlert("Rotina concluida com sucesso !")  

If Len(aRet__) > 0 
	fImpLog_()
	//MsgAlert("Impressao de LOG em desenvolvimento !")
EndIf
	
Return

/*//////////////////////////////////////////////////////////////////
// NESTE MOMENTO E INICIADO A GRAVACAO DOS DADOS NA TABELA SZ8   ///
//////////////////////////////////////////////////////////////////*/

Static Function fGrvSZ8__()

Local aArea___ 	:= GetArea()
Local xn 		:= 0 
Local cChvSZ8_ 	:= ""    

dbSelectArea("SZ8")
dbSetOrder(1)
dbGoTop()

cChvSZ8_ := cFil__ + cMat__ + dtos(dDta__)

If !SZ8->(DbSeek(cChvSZ8_) )  
	RecLock("SZ8",.T.)   
		Z8_FILIAL	:= cFil__
		Z8_MAT		:= cMat__
		Z8_DATA		:= dDta__
		Z8_TIPO		:= cTipo__
		Z8_REF		:= cRef__
		Z8_FLAG		:= "0"
		
		If cRef__ == "1"
			Z8_QUANT	 := nNro__
		ElseIf cRef__ == "0"
			Z8_VLR 		:= nNro__
		EndIf
		
   	SZ8->(MsUnLock())
Else

	aADd(aRet__,{cFil__,cMat__,"","DUPLICADO"})
	
EndIf    

RestArea(aArea___)
Return


/*/////////////////////////////////////////////////
// NESTE MOMENTO E INICIADO A IMPRESSAO DO LOG  ///
/////////////////////////////////////////////////*/

Static Function fImpLog_()

Local cDesc1  := "Log de Registros Importados "
Local cDesc2  := "Sera impresso de acordo com os parametros solicitados pelo"
Local cDesc3  := "usuario."
Local cString := "SX1"                
Private aReturn := {"Zebrado", 1,"Administra‡„o", 2, 2, 1, "",1 }
Private NomeProg:= "GPEIMP"
Private aLinha  := { },nLastKey := 0
Private Titulo
Private AT_PRG   :="GPEIMP    "
Private wCabec0  := 1
Private wCabec1  := "Filial  Matricula            Nome                                        Status"
Private Contfl   := 1
Private Li       := 0
Private nTamanho := "M"

cTit   :=  " Log de Registros Importados "
wnrel:="XGPEIMP"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,,cTit,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho)
Titulo := " Log de Registros Importados "

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| RumImp_(@lEnd,wnRel,cString)},titulo)

Return    

Static Function RumImp_(lEnd,WnRel,cString)
Local nLInLog

For nLinLog := 1 to len(aRet__)
		  
      cDet:= aRet__[nLinLog,1]+ "       " + aRet__[nLinLog,2]+"           "+aRet__[nLinLog,3]+"                " +aRet__[nLinLog,4]
      ImpR(cDet)
    	  
Next    

Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()
    
Return

