#INCLUDE "Protheus.ch"
#include "rwmake.ch"
#Include "TOPCONN.CH"

User Function fUraManad()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Ajusta Base para o MANAD"
cPerg := SUBSTR("URAXX0001"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Filial De     		?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"02","Filial Ate    		?","","","mv_chb","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"03","Competencia(MMAAAA) ?","","","mv_chc","C",006,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
//Aadd(aRegs,{cPerg,"04","Comp Ate(AAAAMM)   	?","","","mv_chd","C",006,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})   
Aadd(aRegs,{cPerg,"04","Tipo                ?","","","mv_che","N",001,0,0,"C","","mv_par04","IR","","","","","INSS","","","","","","","","",""})

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Este programa atualiza as Bases para o MANAD") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		//Processa({|lEnd| AtuBs___(),"Atualizando... "})
		MsAguarde({|lEnd| AtuBs___(@lEnd)},"Filtrando...","Filtrando colaboradores...",.T.)
Endif

Return( Nil )   

Static Function AtuBs___(lEnd)

Local aArea 	:= GetArea()
Local cQry__	:= ""
Private cFilDe_	:= mv_par01
Private cFilAte_:= mv_par02
Private _SqlVrb	:= ""
Private _cVRBS	:= ""
Private cComp__	:= Substr(MV_PAR03,3,4) + Substr(MV_PAR03,1,2)
Private cVRB__	:= Iif(MV_PAR04==1,"822","821") //821:INSS - 822:IR
Private aVrbs_	:= {}
Private aDds_	:= {}
Private aGrv_	:= {}
Private aLog__	:= {}

If cVRB__ == "822" // BASE DE IR
	MsgAlert("Aguardando validacao do complemento de INSS")
	Return
EndIf

*-------------------------------------------------*
//FUNCAO -> CARREGANDO VERBAS NO ARRAY - aVrbs_  //
*-------------------------------------------------*
fCarXVrbs()

_SqlVrb := "("
For nx := 1 to Len(_cVRBS) Step 3
   If Substr(_cVRBS,nx,3) != "***" .And. !Empty(Substr(_cVRBS,nx,3))
	   If _SqlVrb == "("
    	  _SqlVrb += "'"
	   Else
    	  _SqlVrb += "','"
	   EndIF
	   _SqlVrb += Substr(_cVRBS,nx,3) 
	EndIF   
Next
_SqlVrb += "')"  

cQry__ := "SELECT B.RD_FILIAL,B.RD_MAT FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SRD") + " B "
cQry__ += "WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' "
cQry__ += "AND B.RD_DATARQ = '" + cComp__ + "' "
cQry__ += "AND A.RA_CATFUNC = 'M' "
cQry__ += "AND A.RA_FILIAL = B.RD_FILIAL "
cQry__ += "AND A.RA_MAT = B.RD_MAT " 
cQry__ += "AND B.RD_PD IN " + _SqlVrb 
cQry__ += "AND A.RA_FILIAL >= '" + cFilDe_ + "' AND A.RA_FILIAL <= '" + cFilAte_ + "' "
cQry__ += "AND B.RD_FILIAL+B.RD_MAT "
		
cQry__ += "	NOT IN (SELECT RD_FILIAL+RD_MAT FROM " + RETSQLNAME("SRD")
cQry__ += "	WHERE D_E_L_E_T_ <> '*' "
cQry__ += "AND RD_DATARQ = '" + cComp__ + "' "
If cVRB__ == "821" // PESQUISANDO BASE DE INSS
	cQry__ += "AND (RD_PD = '707' OR RD_PD = '821') "           
ElseIf cVRB__ == "822" // PESQUISANDO BASE DE IR
	cQry__ += "AND (RD_PD = '707' OR RD_PD = '822') "
EndIf
cQry__ += "GROUP BY RD_FILIAL,RD_MAT,RD_PD) "
		
cQry__ += "GROUP BY B.RD_FILIAL,B.RD_MAT "
cQry__ := ChangeQuery(cQry__)			
				
If Select("ARQ1") > 0
	dbSelectArea("ARQ1")
	dbCloseArea("ARQ1")
EndIf
	
TcQuery cQry__ new Alias "ARQ1"

DbSelectArea("ARQ1")
DbGotop()	
While ARQ1->(!eof())
	
	aaDd(aDds_,{ARQ1->RD_FILIAL,ARQ1->RD_MAT})

	ARQ1->(dbSkip()) 
EndDo      

If Select("ARQ1") > 0 
	dbSelectArea("ARQ1")
	dbCloseArea("ARQ1")
EndIf

*-------------------*
//CHAMANDO FUNCOES //
*-------------------*
If Len(aDds_) > 0 

	MsAguarde({|lEnd| fAltSrd_(@lEnd)},"Etapa 01: Calculando...","Realizando o calculo da nova Base...",.T.)
		
	If Len(aGrv_) > 0 
		
		MsAguarde({|lEnd| fGrvSRD_(@lEnd)},"Etapa 02: Gravando...","Gravando nova Base na Ficha Financeira...",.T.)
	EndIf
	
	If Len(aLog__) > 0 
		MsAguarde({|lEnd| fImpLog__(@lEnd)},"Etapa 03: Log...","Gerando LOG para conferencia...",.T.)
	EndIf
	
	msgAlert("Processo Concluido !")
	
Else
	msgAlert("Processo nao concluido !")
EndIF

RestArea(aArea)
Return

*--------------------------------------------------*
//FUNCAO -> GERANDO VERBA COMPLEMENTAR PARA BASE  //
*--------------------------------------------------*
Static Function fAltSrd_(lEnd)

Local _aArea 	:= GetArea()
Local cSRD1_	:= ""
Local nxn		:= 0
Local nProv__	:= 0 
Local nDesc__	:= 0 
Local _cCCSRD	:= ""
Local _dDtgPgt	:= CTOD("//")

For nxn := 1 To Len(aDds_)
	
	nProv__	 := 0 
	nDesc__	 := 0 
	_cCCSRD	 := ""
	_dDtgPgt := CTOD("//")

	cSRD1_ := " SELECT * FROM " + RETSQLNAME("SRD") + " A, " + RETSQLNAME("SRV") + " B "
	cSRD1_ += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' "
	cSRD1_ += " AND A.RD_FILIAL = '" + aDds_[nxn,1] + "' "
	cSRD1_ += " AND A.RD_MAT = '" + aDds_[nxn,2] + "' "
	cSRD1_ += " AND A.RD_PD IN " + _SqlVrb 
	cSRD1_ += " AND A.RD_DATARQ = '" + cComp__ + "' "
	cSRD1_ += " AND A.RD_PD = B.RV_COD "
	cSRD1_ += " AND (B.RV_TIPOCOD = '1' OR B.RV_TIPOCOD = '2') " 
	cSRD1_ += " ORDER BY A.RD_PD, B.RV_TIPOCOD "
	cSRD1_ := ChangeQuery(cSRD1_)			
				
	If Select("ARQ2") > 0
		dbSelectArea("ARQ2")
		dbCloseArea("ARQ2")
	EndIf
		
	TcQuery cSRD1_ new Alias "ARQ2"
	
	DbSelectArea("ARQ2")
	DbGotop()	
	While ARQ2->(!eof())
		
		If ARQ2->RV_TIPOCOD == "1"
			nProv__ += ARQ2->RD_VALOR
		ElseIf ARQ2->RV_TIPOCOD == "2"
			nDesc__ += ARQ2->RD_VALOR
		EndIf 
	
		_cCCSRD	 := ARQ2->RD_CC
		_dDtgPgt := STOD(ARQ2->RD_DATPGT) 
	
		ARQ2->(dbSkip()) 
	EndDo      
	
	If Select("ARQ2") > 0 
		dbSelectArea("ARQ2")
		dbCloseArea("ARQ2")
	EndIf
	
	If (nProv__ - nDesc__) > 0 
		aAdD(aGrv_,{aDds_[nxn,1],aDds_[nxn,2],(nProv__ - nDesc__),_cCCSRD,_dDtgPgt})
	Else
		aAdD(aGrv_,{aDds_[nxn,1],aDds_[nxn,2],(nDesc__ - nProv__),_cCCSRD,_dDtgPgt})
	EndIf
	
Next

RestArea(_aArea)
Return

*------------------------------------------------*
//FUNCAO -> GRAVANDO VERBA COMPLEMENTAR - MANAD //
*------------------------------------------------*
Static Function fGrvSRD_(lEnd)

Local _XaArea 	:= GetArea()
Local xnx		:= 0 

/*
CONTEUDO DO ARRAY - AGRV_
[1] - FILIAL
[2] - MATRICULA
[3] - VALOR
[4] - CC
[5] - DATA PAGAMENTO
*/

DbSelectArea("SRD")
dbGoTop()
dbSetOrder(6) //RD_FILIAL, RD_MAT, RD_PD, RD_ROTEIR, RD_DATPGT, R_E_C_N_O_, D_E_L_E_T_

For xnx := 1 To Len(aGrv_)

	If !(SRD->(DbSeek(aGrv_[xnx,1]+aGrv_[xnx,2]+cVRB__)))
	
		SRD->(RecLock("SRD",.T.))
			SRD->RD_FILIAL	:= aGrv_[xnx,1]
			SRD->RD_MAT		:= aGrv_[xnx,2]
			SRD->RD_PD		:= cVRB__
			SRD->RD_TIPO1	:= "V"
			SRD->RD_VALOR	:= aGrv_[xnx,3]
			SRD->RD_DATARQ	:= cComp__
			SRD->RD_DATPGT	:= aGrv_[xnx,5]
			SRD->RD_CC		:= aGrv_[xnx,4]
			SRD->RD_TIPO2 	:= "I" 
			SRD->RD_MES		:= Substr(cComp__,5,2)
			SRD->RD_STATUS 	:= "A"
		SRD->(MsUnLock())
		
		aaDd(aLog__,{aGrv_[xnx,1],aGrv_[xnx,2],cVRB__,aGrv_[xnx,3]})
		
	EndIf
	
Next

RestArea(_XaArea)
Return

*---------------------------------------*
//FUNCAO -> CARREGANDO ARRAY - aVrbs_  //
*---------------------------------------*
Static Function fCarXVrbs()

Local _aArea 	:= GetArea()
Local cQry 		:= ""

cQry := "SELECT * FROM " + RETSQLNAME("SRV") 
cQry += " WHERE D_E_L_E_T_ <> '*' "

If cVRB__ == "821" // PESQUISANDO BASE DE INSS
	cQry += " AND RV_INSS = 'S' AND RV_REF13 <> 'S' "
ElseIf cVRB__ == "822" // PESQUISANDO BASE DE IR
	cQry += " AND RV_IR = 'S' "
EndIf

cQry += " ORDER BY RV_COD "
cQry := ChangeQuery(cQry)			
				
If Select("ARQ") > 0
	dbSelectArea("ARQ")
	dbCloseArea("ARQ")
EndIf
	
TcQuery cQry new Alias "ARQ"

DbSelectArea("ARQ")
DbGotop()	
While ARQ->(!eof())
	
	_cVRBS += ARQ->RV_COD
	
	ARQ->(dbSkip()) 
EndDo      

If Select("ARQ") > 0 
	dbSelectArea("ARQ")
	dbCloseArea("ARQ")
EndIf
	
RestArea(_aArea)
Return

*---------------------------------------*
//FUNCAO -> GERANDO LOG DE CONFERENCIA //
*---------------------------------------*
Static Function fImpLog__(lEnd)

Local X_aArea 	:= GetArea()
Local wsw 		:= 0 
Local cArq_		:= "C:\TEMP\LOGMANAD.CSV"
Local cCabec    := ""
Local cLinha	:= ""

/*
	CONTEUDO DO ARRAY - aLog__
	[1] - FILIAL
	[2] - MATRICULA
	[3] - VERBA
	[4] - VALOR
*/
nHandle  := MSFCREATE(cArq_)

IF FERROR() # 0 .OR. nHandle < 0
	HELP("",1,"GPM600HAND")
	FCLOSE(nHandle)
	RETURN NIL
ENDIF

cCabec := "FILIAL;MATRICULA;VERBA;VALOR;"
FWRITE(nHandle,cCabec+Chr(13)+chr(10))

For wsw := 1 To Len(aLog__)
	cLinha := aLog__[wsw,1] + ";" + aLog__[wsw,2] + ";" + aLog__[wsw,3] + ";" + Transform(aLog__[wsw,4], "@E 99,999.99") + ";"
	FWRITE(nHandle,cLinha+Chr(13)+chr(10))
Next

fClose(nHandle)

msgAlert("Log gerado no caminho: " + cArq_)
RestArea(X_aArea)
Return
