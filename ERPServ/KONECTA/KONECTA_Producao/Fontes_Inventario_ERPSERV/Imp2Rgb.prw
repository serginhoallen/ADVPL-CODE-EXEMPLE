#include "rwmake.ch"     
#include "topconn.ch"
User Function Imp2Rgb()

Local aIndexSRA	:= {}		//Variavel Para Filtro     
Local cPerg := Substr("XXXImp2Rgb"+Space(10),1,10)
Local aRegs := {}
Private aColsAnt	:= {}
Private bFiltraBrw	:= {|| NIL }		//Variavel para Filtro

aAdd(aRegs,{cPerg,'01' ,'MesAno          ?',''				 ,''			 ,'mv_ch1','C'  ,06     ,0      ,0     ,'G','                                ','mv_par01','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''})
AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)  

Private aRotina	:=	{	{	"Importar" , "U_ImpSzq", 0 , 4},; 
						{   "Manutencao","U_egpebalt",0,4},;        
						{   "Integrar","U_INTRGBX",0,6}}	

cCadastro := OemToAnsi("Integracoes Ponto") 
If !ChkVazio("SRA")
	Return( NIL )
Endif

dbSelectArea("SRA")
mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )

User Function egpebalt(cAlias,nReg,nOpcx)

Local a090nField := {}
Local aVirtual   := {}
Local aRegAltera := {}
Local aSitFunc	 := RetSituacao( SRA->RA_FILIAL , SRA->RA_MAT , .F. )
Local cMat       := SRA->RA_MAT
Local cNome      := SRA->RA_NOME
Local cFil__	 := SRA->RA_FILIAL
Local nCnt
Local nSavRec
Local oFont
Local oGroup

Pergunte("XXXImp2Rgb")
cAnoMes := Substr(Mv_par01,3,4)+Substr(mv_par01,1,2)

a090nField := {"SZQ_MAT","SZQ_PERIOD"}

nValLanc         := 0
nValCalc         := 0
nSavRec          := RecNo()
cAlias           := "SZQ"

dbSelectArea( cAlias )
DBsEToRDER(2) //SZQ_FILIAL+SZQ_MAT+ SZQ_PERIOD                                                                                                                                    
If !dbSeek( cFil__ + cMat + cAnoMes   )
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return( .F. )
Endif

nCnt := 0
While !Eof() .And. SZQ_FILIAL + SZQ_MAT + SZQ_PERIOD== cFil__ + cMat + cAnoMes 
		nCnt++
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"A040SLANC")
	dbSelectArea("SRA")
	dbGoTo(nSavRec)
	Return .F.
Endif

Private aTELA[0,0],aGETS[0],aHeader[0],Continua:=.F.,nUsado:=0
	
dbSelectArea("SX2")
dbSeek(cAlias)
dbSelectArea("SX3")
dbSeek(cAlias)
While !Eof() .And. (X3_ARQUIVO == cAlias)
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .and. aScan(a090nField,AllTrim(X3_CAMPO)) == 0
		nUsado++
		Aadd(aHeader,{ TRIM(X3Titulo()), X3_CAMPO, X3_PICTURE,	X3_TAMANHO, X3_DECIMAL, X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO } )
	Endif
	dbSkip()
EndDo
	
dbSelectArea(cAlias)
DBSETORDER(2)
dbSeek( cFil__ + cMat + cAnoMes   )
nOpcA := 0
Private aCols[nCnt,nUsado+1]

nCnt   :=0
nUsado :=0
While !Eof() .And. SZQ_FILIAL + SZQ_MAT + SZQ_PERIOD == cFil__ + cMat + cAnoMes 
		nCnt++
		nUsado:=0
		dbSelectArea("SX3")
		dbSeek(cAlias)
		While !Eof() .And. x3_arquivo == cAlias
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .and. aScan(a090nField,AllTrim(X3_CAMPO)) == 0
				If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
						nUsado++											
						aCols[nCnt,nUsado] := &(cAlias+"->"+X3_CAMPO)
				Endif
         Endif
			dbSkip()
		EndDo
		aCols[nCnt,nUsado+1] := .F.
		dbSelectArea(cAlias)
		// Guarda o Numero do Registro
		Aadd(aRegAltera,Recno())
	dbSkip()
EndDo

aColsAnt := aClone(aCols)
nOpca 	 := 0

DEFINE MSDIALOG oDlg TITLE OemToAnsi("Integracao (Ponto Eletronico)") From 9,0 To 28,80 OF oMainWnd  //"Valores Vari veis"
// Monta Cabecalho
@ 16.5, 	03.0  SAY OemToAnsi("Matricula:")  //"Matricula:"
@ 16.5, 	28.0  SAY OemToAnsi(cMat)
@ 16.5, 	55.0  SAY OemToAnsi("Nome:")  //"Nome:"
@ 16.5, 	82.0  SAY OemToAnsi(cNome)
@ 16.5,  160.0  SAY OemToAnsi("Periodo:") 
@ 16.5,  185.0  SAY OemToAnsi(cAnoMes)

oGet := MSGetDados():New(34,5,128,315,nOpcx,,,"",.T.,,,,1000)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||oDlg:End()})
If nOpcA == 1
	Begin Transaction
		gp090Grava(cAlias,aVirtual,aRegAltera)
		//Processa Gatilhos
		EvalTrigger()
	End Transaction
Endif

cAlias := "SRA"
dbSelectArea(cAlias)

Return Nil

Static Function Gp090Grava(cAlias,aVirtual,aRegAltera)

Local lTudoIgual	:= .F.
Local nX			:= 0.00
Local nY			:= 0.00
Local nRegAltera	:= 0.00 

Begin Transaction
	dbSelectArea(cAlias)
	If !Empty( aRegAltera )
		nRegAltera := Len(aRegAltera)
		For nX := 1 To nRegAltera

			If !aCols[nX,nUsado+1] .and. ( lTudoIgual := fCompArray( aCols[nX] , aColsAnt[nX]  ) )
				Loop
			Endif

			( cAlias )->( dbGoto( aRegAltera[nX] ) )
			RecLock(cAlias,.F.,.T.)
			
			If aCols[nX,nUsado+1]
				( cAlias )->( dbDelete() )
			Else
				For nY := 1 To Len(aHeader)
					cCampo := Trim(aHeader[nY,2])
					If Ascan(aVirtual,cCampo) # 0
						Loop
					Endif
					xConteudo := aCols[nX,nY]
					&cCampo := xConteudo
				Next nY
			Endif
		Next nX
		If Len(aCols) > nRegAltera  // Se Trata de Inclusao de Itens
			u_Gp090GrInc( cAlias , aVirtual , nRegAltera+1   )
		Endif
	Else
		u_Gp090GrInc( cAlias , aVirtual , 1   )
	Endif
	
End Transaction

Return( .T. )

User Function Gp090GrInc( cAlias , aVirtual , nIniciar  )

Local nHor1     := 0
Local nHorDec   := 0

dbSelectArea( cAlias )
For nX := nIniciar to Len(aCols)
	If !aCols[nX,nUsado+1]
		
		RecLock(cAlias,.T.)
		SZQ->SZQ_FILIAL	:= SRA->RA_FILIAL
		SZQ->SZQ_MAT	:= SRA->RA_MAT
      	SZQ->SZQ_PERIOD := cAnoMes
      
		For nY := 1 To Len(aHeader)
			cCampo := Trim(aHeader[nY,2])
			If Ascan(aVirtual,cCampo) # 0
				Loop
			Endif
			xConteudo := aCols[nX,nY]
			&cCampo := xConteudo
		Next nY
	Endif
Next nX

Return( NIL )          


/*
// REALIZANDO A IMPORTACAO DAS PLANILHAS
*/
User Function ImpSzq()

Local cArquivo
Local nOpca := 0
Local aRegs	:={}
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Private lAbortPrint := .F.                          

cCadastro := OemToAnsi("Importacao de Planilha CSV")
cPerg     := Substr("YImp2Rgb"+Space(10),1,10)

Aadd(aRegs,{cPerg,"01","Arquivo       ?","","","mv_cha","C",030,0,0,"G",""			,"mv_par01"	,""				,"","","","",""			,"","","","",""		,"","","",""}) 
Aadd(aRegs,{cPerg,"02","Sobrepoe      ?","","","mv_chb","N",001,0,0,"C",""			,"mv_par02"	,"1 - Sim"		,"","","","","2 - Nao"	,"","","","",""		,"","","",""}) 
Aadd(aRegs,{cPerg,"03","Somar         ?","","","mv_chc","N",001,0,0,"C",""			,"mv_par03"	,"1 - Sim"		,"","","","","2 - Nao"	,"","","","",""		,"","","",""}) 
Aadd(aRegs,{cPerg,"04","Tipo Horas    ?","","","mv_chd","N",001,0,0,"C",""			,"mv_par04"	,"1 - Descontos"		,"","","","","2 - Abonos"	,"","","","",""		,"","","",""}) 

AjustaSx1(aRegs) 	 	
Pergunte(cPerg,.F.)   

AADD(aSays,OemToAnsi("Este programa efetua importacao de arquivo CSV com o layout.:"))
AADD(aSays,OemToAnsi("Filial - Matricula - Nome"))
AADD(aSays,OemToAnsi("Competencia (MMAAAA) "))  
AADD(aSays,OemToAnsi("Codigo Verba"))  
AADD(aSays,OemToAnsi("Descricao Verba"))  
AADD(aSays,OemToAnsi("Qtd Horas (em centesimal)"))  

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
Private lTpPr2_			:= mv_par03
Private lTpPr3_			:= mv_par04 //TIPO DA INFORMACAO 1 - DESCONTOS / 2 - ABONOS 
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
	__cEDILinTxt 	:= AllTrim(StrTran(__cEDILinTxt,",","."))	
	aArqTxt			:= Separa(__cEDILinTxt , ';' ) 
	
	aADd(aDd__,{StrZero(Val(aArqTxt[1]),2),StrZero(Val(aArqTxt[2]),6),(Substr(StrZero(Val(aArqTxt[4]),6),3,4) + Substr(StrZero(Val(aArqTxt[4]),6),1,2)) ,aArqTxt[5],aArqTxt[7]})
	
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
				    
					aADd(aGrv__,{SRA->RA_FILIAL, SRA->RA_MAT,SRA->RA_CC,SRA->RA_PROCES,SRA->RA_CODFUNC,aDd__[y,4],Val(aDd__[y,5]),aDd__[y,3]})											    
				
				EndIf
				
				SRA->(DbSkip())
			EndDo
			
		EndIf
		
	Next
	
EndIf 

If Len(aGrv__) > 0 
	fGrvSZQ_()
EndIf

Return      

Static Function fGrvSZQ_()

Local nxn	  := 0  
Local cFil__  := ""
Local cMat__  := "" 
Local cCc__	  := ""
LOcal cPd__	  := ""
Local nSalB_  := 0 
Local cComp   := ""  
Local cProces := ""
Local cFunc   := ""

dbSelectArea("SZQ")
dbSetorder(1) //SZQ_FILIAL+SZQ_MAT+SZQ_PD+SZQ_PERIOD+SZQ_SEMANA
dbGoTop()

For nxn := 1 To Len(aGrv__) 

	cFil__ := aGrv__[nxn,1]
	cMat__ := aGrv__[nxn,2]
	cCc__  := aGrv__[nxn,3]
    cProces:= aGrv__[nxn,4]
    cFunc  := aGrv__[nxn,5]
	cPd__  := aGrv__[nxn,6]
	nSalB_ := aGrv__[nxn,7] 
	cComp  := aGrv__[nxn,8] 	
   
	If lTpPrc_ == 1

		If !SZQ->(DbSeek(AllTrim(cFil__) + AllTrim(cMat__) + AllTrim(cPd__) + AllTrim(cComp) + "01" + AllTrim(Str(lTpPr3_)) ))
			
			SZQ->(RecLock("SZQ",.T.))
		
		Else
			                         
			SZQ->(RecLock("SZQ",.F.))
		
		EndIf		       
			
			SZQ->SZQ_FILIAL	:= cFil__
			SZQ->SZQ_PROCES := cProces
			SZQ->SZQ_PERIOD := cComp
			SZQ->SZQ_SEMANA := "01"
			SZQ->SZQ_ROTEIR := "FOL"
			SZQ->SZQ_MAT    := cMat__
			SZQ->SZQ_PD		:= cPd__
			SZQ->SZQ_TIPO1  := "H"
			SZQ->SZQ_CC		:= cCc__
			SZQ->SZQ_CODFUN := cFunc 
			SZQ->SZQ_TIPREG := AllTrim(Str(lTpPr3_))			
			
			If lTpPr2_ == 1
				If lTpPr3_ == 1
					SZQ->SZQ_HORAS  := (SZQ->SZQ_HORAS + nSalB_)
				Else
					SZQ->SZQ_HORAS1  := (SZQ->SZQ_HORAS1 + nSalB_)
				EndIf
			Else     
				If lTpPr3_ == 1
					SZQ->SZQ_HORAS  := nSalB_
				Else
					SZQ->SZQ_HORAS1  := nSalB_				
				EndIf
			EndIf      
				
			SZQ->(MsUnLock())

	Else
	
		If !SZQ->(DbSeek(AllTrim(cFil__) + AllTrim(cMat__) + AllTrim(cPd__) + AllTrim(cComp) + "01" + AllTrim(Str(lTpPr3_)) ))
		
			SZQ->(RecLock("SZQ",.T.))	 
					
				SZQ->SZQ_FILIAL	:= cFil__
				SZQ->SZQ_PROCES := cProces
				SZQ->SZQ_PERIOD := cComp
				SZQ->SZQ_SEMANA := "01"
				SZQ->SZQ_ROTEIR := "FOL"
				SZQ->SZQ_MAT    := cMat__
				SZQ->SZQ_PD		:= cPd__
				SZQ->SZQ_TIPO1  := "H"
				SZQ->SZQ_CC		:= cCc__
				SZQ->SZQ_CODFUN := cFunc  	 
				SZQ->SZQ_TIPREG := AllTrim(Str(lTpPr3_))							
				
				If lTpPr2_ == 1  
					If lTpPr3_ == 1
						SZQ->SZQ_HORAS  := (SZQ->SZQ_HORAS + nSalB_)
					Else
						SZQ->SZQ_HORAS1  := (SZQ->SZQ_HORAS1 + nSalB_)					
					EndIf
				Else     
					If lTpPr3_ == 1
						SZQ->SZQ_HORAS  := nSalB_
					Else
						SZQ->SZQ_HORAS1  := nSalB_
					EndIf
				EndIf
				
			SZQ->(MsUnLock())
		
		EndIf 
	
	EndIf


Next
Return  

//* INTEGRANDO NA FOLHA DE PAGAMENTO *//
User Function INTRGBX()  

Local cQry0 	:= ""
Local cAnoMes 	:= ""   

If MsgYesNo("Esta ação irá integrar o resultados das planilhas importadas, tem certeza que quer continuar?","Atenção!")

	Pergunte("XXXImp2Rgb")
	cAnoMes := Substr(Mv_par01,3,4)+Substr(mv_par01,1,2)
	
	//PREPARANDO O ALIAS PARA GRAVACAO
	dbSelectArea("RGB")
	dbSetorder(1) //RGB_FILIAL+RGB_MAT+RGB_PD+RGB_PERIOD+RGB_SEMANA+RGB_SEQ+RGB_CONVOC
	dbGoTop()
	
		cQry0 := ""
		cQry0 += "SELECT SZQ_FILIAL, SZQ_PROCES, SZQ_PERIOD, SZQ_SEMANA, SZQ_ROTEIR, SZQ_MAT, SZQ_PD, SZQ_TIPO1, SZQ_CC, SZQ_CODFUN,SUM(SZQ_HORAS - SZQ_HORAS1) SALDO "
	    cQry0 += "FROM " + RETSQLNAME("SZQ")         
		cQry0 += " WHERE SZQ_PERIOD = '" + cAnoMes + "' " 
	    cQry0 += "GROUP BY SZQ_FILIAL, SZQ_PROCES, SZQ_PERIOD, SZQ_SEMANA, SZQ_ROTEIR, SZQ_MAT, SZQ_PD, SZQ_TIPO1, SZQ_CC, SZQ_CODFUN "  
	    cQry0 += "ORDER BY SZQ_FILIAL,SZQ_MAT " 
	    cQry0 := CHANGEQUERY(cQry0)                 
				                                   
		If Select("VRB_3") > 0
			dbSelectArea("VRB_3")
		    dbCloseArea()
		EndIf
			
		TCQUERY cQry0 NEW ALIAS "VRB_3" 
			                                                                   
		DBSelectArea("VRB_3") 
		dbGoTop()          
		While !VRB_3->(EOF())  
		
			If VRB_3->SALDO > 0    
					
				If !RGB->(DbSeek(AllTrim(VRB_3->SZQ_FILIAL) + AllTrim(VRB_3->SZQ_MAT) + AllTrim(VRB_3->SZQ_PD) + AllTrim(VRB_3->SZQ_PERIOD) + "01" ))
					
					RGB->(RecLock("RGB",.T.))
				
				Else
					                         
					RGB->(RecLock("RGB",.F.))
				
				EndIf
				
						RGB->RGB_FILIAL	:= VRB_3->SZQ_FILIAL
						RGB->RGB_PROCES := VRB_3->SZQ_PROCES
						RGB->RGB_PERIOD := VRB_3->SZQ_PERIOD
						RGB->RGB_SEMANA := "01"
						RGB->RGB_ROTEIR := "FOL"
						RGB->RGB_MAT    := VRB_3->SZQ_MAT
						RGB->RGB_PD		:= VRB_3->SZQ_PD
						RGB->RGB_TIPO1  := "H"
						RGB->RGB_TIPO2  := "I"
						RGB->RGB_CC		:= VRB_3->SZQ_CC
						RGB->RGB_CODFUN := VRB_3->SZQ_CODFUN  			
						RGB->RGB_HORAS  := VRB_3->SALDO
						
					RGB->(MsUnLock())
			
			EndIf
		
			VRB_3->(dbSkip())
		EndDo
					
		If Select("VRB_3") > 0 
			dbSelectArea("VRB_3")
		    dbCloseArea()
		EndIf   

		MsgAlert("Processo executado !")

Else
     
	MsgAlert("Processo cancelado !")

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

