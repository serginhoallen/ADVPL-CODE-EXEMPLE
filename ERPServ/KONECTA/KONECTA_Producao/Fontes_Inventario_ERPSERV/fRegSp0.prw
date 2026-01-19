#include "rwmake.ch"
#INCLUDE "protheus.ch"
#include "topconn.ch" 
#Define CRLF Chr(13) + Chr(10) 

User Function fRegSp0()

If MsgNoYes("Deseja realizar o tratamento do arquivo DIMEP ? ")
	fProcTxt_1()
EndIf

PONM010()

Return

Static Function fProcTxt_1()

Local cArquivo
Local nOpca := 0
Local aRegs	:={}

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Private lAbortPrint := .F.
Private aDest_ := {}

cCadastro := OemToAnsi("Tratamento de Arquivo Texto") 
cPerg     := Substr("PROCTXTARQ"+Space(10),1,10)

//aAdd(aRegs,{cPerg,"01","Caminho:   ","","","mv_cha","C",050,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//ValidPerg(aRegs,cPerg) 

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Este programa realiza o tratamento do arquivo da DIMEP "))  

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

IF nOpca == 1
		Processa({|lEnd| fProcTxt_2(),"Realizando tratamento..."})
Endif

Return     

Static Function fProcTxt_2()     

Local cArq_   		:= AllTrim(MV_PAR01)
Local __cEDILinTxt 	:= ""      
Local cArqD_        := "" 
Local cRep_			:= ""
Private aDds_ 		:= {}

If ! File(cArq_)
    Help(" ",1,"A210NOPEN")
	 Return
Endif

cDestSp0()

FT_FUSE(cArq_) 
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 

While !FT_FEOF()

			IncProc()

			
			If Empty(AllTrim(FT_FREADLN()))
				FT_FSKIP()
				Loop
			EndIf
			
			__cEDILinTxt := FT_FREADLN()
			
			If Substr(__cEDILinTxt,1,9) == "000000000"
				cRep_ := Substr(__cEDILinTxt,188,17)			
			EndIf      
			
			If !Empty(cRep_)
			
				If(nPos:=Ascan(aDest_,{|x| x[2] == cRep_ }))> 0
					nHandle := MSFCREATE(aDest_[nPos,3])
					cRep_	:= ""
				EndIf
			
			EndIf
						
			fWrite(nHandle,__cEDILinTxt+CRLF)         
			
			If Substr(__cEDILinTxt,1,9) == "999999999"
				FClose(nHandle)		
			EndIf      			                                       
			
			FT_FSKIP() 
EndDo
FT_FUSE()    

Return

Static Function cDestSp0()

Local aArea := GetArea()

dbSelectArea("SP0")
dbGoTop()
dbSetOrder(1)

While !EOF()

	aaDD(aDest_,{SP0->P0_RELOGIO,SP0->P0_REP,AllTrim(SP0->P0_ARQUIVO)})

	dbSkip()

EndDo

RestArea(aArea)
Return