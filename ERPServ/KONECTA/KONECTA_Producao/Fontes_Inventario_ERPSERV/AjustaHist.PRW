#Include "topconn.ch"
#Include "Protheus.ch"

User Function AjustaHist() 

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Ajusta Histórico de verbas - 25-05-22 "
Local cPerg := "AJUSTAHIST"

Aadd(aRegs,{cPerg,"01","Arquivo Verbas      ?","","","mv_cha","C",30,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Arquivo Turnos      ?","","","mv_chb","C",30,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03","Atualizar Verbas    ?","","","mv_chc","N",1,0,0,"C","","mv_par03","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Atualizar Função    ?","","","mv_chd","N",1,0,0,"C","","mv_par04","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"05","Atualizar Turnos    ?","","","mv_che","N",1,0,0,"C","","mv_par05","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"06","Atualizar Sindicato ?","","","mv_chf","N",1,0,0,"C","","mv_par06","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"07","Gerar LOG           ?","","","mv_chg","N",1,0,0,"C","","mv_par07","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"08","Demitidos de    ?","","","mv_chc","D",008,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"09","Demitidos Ate   ?","","","mv_chd","D",008,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",""})


AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄnalÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Ajusta historico da base de dados ") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		Processa({|lEnd| fGeraHist(),"Gerando Arquivo ... "})
Endif

Return( Nil )   

Static Function fGeraHist()

Local cFileSRV  := Alltrim(mv_par01)
//Local cFileSRJ  := Alltrim(mv_par02)
Local cFileSR6  := Alltrim(mv_par02)


Local n
Local lGravaVer := ( MV_PAR03 == 1 )
Local lGravaFun := ( MV_PAR04 == 1 )
Local lGravaTur := ( MV_PAR05 == 1 )
Local lGravaSin := ( MV_PAR06 == 1 )
local aArea := Getarea()


Private lSintetico := ( MV_PAR07 == 2 )

Private aVerbas := {}
Private aFuncao := {}
Private aTurnos := {}
Private aVrbAlt := {}
Private aSindica:= {}
private aFunc   := {}
Private nTotfun := 0
Private dPerDe  := mv_par08
Private dPerAte := mv_par09



Private dDtAltera := Stod(AnoMes(dDatabase)+"01")

fCarSRV(cFileSRV)

//fCarSRJ(cFileSRJ)

fCarSR6(cFileSR6)

lOk := .T.
aVerNSRV := {}
Private cVerbaDe 


//Verifica se a verba do "de-para" tem no cadastro de verbas 
Dbselectarea("SRV")
For n := 1 to len(aVerbas)  

    If !DbSeek(xFilial("SRV")+aVerbas[n,2])
	   lOK := .F.
	   aAdd(aVerNSRV,{"SRV","Verba de destino não consta no cadastrado de Verbas:  Verba de " + aVerbas[n,1]+ " -> para " + aVerbas[n,2]})
	EndIf
    
	If n ==  1
     cVerbaDe := "'"+aVerbas[N,1]+"'"
    Else
	  cVerbaDe += ",'"+aVerbas[N,1]+"'"
    EndIf
Next

//Verifica se a funcao do "de-para" tem no cadastro de funcao
DbSelectArea("SR6")
For n := 1 to len(aTurnos)  

    If !DbSeek(xFilial("SR6")+aTurnos[n,2])
	   lOK := .F.
	   aAdd(aVerNSRV,{aTurnos[n,2],"Turno destino não consta no cadastrado de Turnos","SR6"})
	EndIf

Next

aADD(aSindica,{"20","01"})
aADD(aSindica,{"21","02"})
aADD(aSindica,{"22","01"})


If !lOk
	fImprime(aVernSRV,aVrbAlt)
    Return
EndIf


cQuery := "SELECT RA_FILIAL,RA_MAT,RA_CODFUNC,RA_SINDICA,RA_TNOTRAB,RA_SEQTURN,RA_REGRA FROM "+Retsqlname("SRA")
cQuery += "	WHERE D_E_L_E_T_ <> '*' "
cQuery += " AND RA_SITFOLH <> 'D' "
//cQuery += " AND RA_SITFOLH = 'D' "
//cQuery += "	AND RA_DEMISSA >= '"+dtos(dPerDe)+"' AND RA_DEMISSA <= '"+DTOS(dPerAte)+"'"
cQuery += " ORDER BY RA_FILIAL,RA_MAT "      
cQuery := CHANGEQUERY(cQuery) 
	           
If Select("SRANEW") > 0
   SRANew->(DbCloseArea())
EndIF                    	
	   
tcQuery cQuery New Alias "SRANEW"

nLInhas := fContaFun()

ProcRegua(nLinhas) 

DbSelectArea("SRANEW")      
DbGoTop()
While SRANew->(!Eof())


	cFilFunc := SRANEW->RA_FILIAL
	cMatFunc := SRANEW->RA_MAT
	nTotfun ++
   
	IncProc("Atualizando Funcionário  " + cFilFunc+'-'+cMatFunc)

//    	fVerRGB(cFilFunc,cMatFunc,lGravaVer)
//	  	fVerSRC(cFilFunc,cMatFunc,lGravaVer)
//    	fVerSRD(cFilFunc,cMatFunc,lGravaVer)
//		fVerSRF(cFilFunc,cMatFunc,lGravaVer)
//		fVerSR8(cFilFunc,cMatFunc,lGravaVer)
//      fVerSRK(cFilFunc,cMatFunc,lGravaVer)
//      fVerSR3(cFilFunc,cMatFunc,lGravaVer)
//      fVerSRQ(cFilFunc,cMatFunc,lGravaVer)
//	    fVerSRR(cFilFunc,cMatFunc,lGravaVer)
//      fVerSRT(cFilFunc,cMatFunc,lGravaVer)
//      fVerRHK(cFilFunc,cMatFunc,lGravaVer)

    cCodFunc := alltrim(SRANEW->RA_CODFUNC)
	cCodTurno:= SRANEW->RA_TNOTRAB
	cSeqTurno:= SRANEW->RA_SEQTURN
	cRegra   := SRANEW->RA_REGRA
	cCodSind := SRANEW->RA_SINDICA

	//Altera Turno de Trabalho
	If ( nPos :=  Ascan(aTurnos,{ |x| x[1] = cCodTurno}))  >  0
           
	    fGravaTur(cFilFunc,cMatFunc,cCodTurno,cSeqTurno,cRegra,aTurnos[nPos,2],lGravaTur)
		    
	EndIf


    //Altera funcao do Funcionario
/*
	If substr(cCodFunc,1,1) == "3"
	    cCodFunNew := "4"+substr(cCodFunc,2,4)
		DbSelectArea("SRJ")
		DbSetOrder(1)
		If DbSeek(xFilial("SRJ")+cCodFunNew)
			fGravaFun(cFilFunc,cMatFunc,cCodFunc,cCodFunNew,lGravaFun)
		Else
			aAdd(aVerNSRV,{"SRJ", "Funcao nova não cadastrada - Funcionario: " +cFilFunc+'-'+cMatFunc, cCodFunc,cCodFunNew })
		EndIf	
		DbSelectArea("SRANEW")
	EndIf


    //Altera Cadastro de Sindicato
	If ( nPos :=  Ascan(aSindica,{ |x| x[1] = cCodSind}))  >  0
        cNewSind := aSindica[nPos,2]
		DbSelectArea("RCE")
		DbSetOrder(1)
		If DbSeek(xFilial("RCE")+cNewSind)
	    	fGravaSin(cFilFunc,cMatFunc,cNewSind,cCodSind,lGravaSin)
		Else
			aAdd(aVerNSRV,{"RCE", "Sindicato novo não cadastrada - Funcionario: " +cFilFunc+'-'+cMatFunc, cCodSind,cNewSind })
        EndIf
		DbSelectArea("SRANEW")
	EndIf
*/

	DbSelectArea("SRANEW")
	SRANEW->(DbSkip())

EndDO

If lSintetico
	fImprime(aVerNSRV,aVrbAlt,aFunc)
	iF MsgYesNo(OemtoAnsi("Gerar arquivo CSV"),OemToAnsi("Atencao"))
		cArqSaida := U_fOpeArq()
		fGeraExcel(cArqSaida)
	EndIf

Else
	cArqSaida := U_fOpeArq()
	fGeraExcel(cArqSaida)

EndIf		


RestArea(aArea)

Return

Static Function fImprime(aDados,aVrbAlt,aFunc)


cDesc1  := 'Log de Ajuste das Verbas' 
cDesc2  := ''
cDesc3  := ''
cString := 'SX1'
aOrd    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Basicas                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn  := { 'Zebrado',1,'Administra‡„o',1,2,1,'',1 }
NomeProg := 'AJ_SRD'
At_Prg   := 'AJ_SRD'
nLastKey := 0
nTamanho := "G"
Li       := 0
ContFl   := 1

cTit := 'Log de alteração dos Funcionarios'
wCabec0 := 1 
wCabec1 := 'Tabela Descrição                                    '

WnRel  :='AJSRD'       //-- Nome Default do relatorio em Disco.
WnRel  :=SetPrint(cString,WnRel,,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd)
//rdem := aReturn[8]

Titulo := 'Log de Ajustes dos históricos ' 

If nLastKey == 27
   Return Nil
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return Nil
Endif

RptStatus({|| IMP_REL1(aDados,aVrbAlt) })

STATIC Function IMP_REL1(aDados,aVrbAlt)

Local N

SetRegua(Len(aDados))

aSort(aDados,,,{ |x,y| x[1]+x[2] < y[1]+y[2] })

For n := 1 to Len(aDados)
  IncRegua()
  Impr(aDados[n,1] + '    ' + aDados[n,2])
Next
Impr('')

SetRegua(Len(aVrbAlt))

aSort(aVrbAlt,,,{ |x,y| x[1]+x[2] < y[1]+y[2] })

Impr("Alteracões na tabela de Lançamentos mensais")
If Ascan(aVrbAlt,{|x| x[1] = "RGB"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "RGB"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("RGB - Não existe verba para alteracao na tabela de lançamentos mensais")
EndIf
Impr('')

Impr("Alteracões na tabela de resultado mensal")
If Ascan(aVrbAlt,{|x| x[1] = "SRC"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRC"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRC - Não existe verba para alteracao na tabela de resultado mensal")
EndIf
Impr('')
Impr("Alteracões na tabela de Ficha Financeira")
If Ascan(aVrbAlt,{|x| x[1] = "SRD"}) > 0 
  	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRD"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRD - Não existe verba para alteracao na tabela de Ficha Financeira")
EndIf
Impr('')

Impr("Alteracões na tabela de Programação de Ferias")
If Ascan(aVrbAlt,{|x| x[1] = "SRF"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRF"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRF - Não existe verba para alteracao na tabela de Programação de Ferias")
EndIf
Impr('')

Impr("Alteracões na tabela de Afastamentos")
If Ascan(aVrbAlt,{|x| x[1] = "SR8"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SR8"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SR8 - Não existe verba para alteracao na tabela de Afastamentos")
EndIf
Impr('')

Impr("Alteracões na tabela de Lançamentos Futuros")
If Ascan(aVrbAlt,{|x| x[1] = "SRK"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRK"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRK - Não existe verba para alteracao na tabela de Lançamentos Futuros")
EndIf
Impr('')


Impr("Alteracões na tabela de Mudança de Funcao")
If Ascan(aVrbAlt,{|x| x[1] = "SR3"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SR3"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SR3 - Não existe verba para alteracao na tabela de Mudança de Funcao")
EndIf
Impr('')

Impr("Alteracões na tabela de Pensao alimeticia")
If Ascan(aVrbAlt,{|x| x[1] = "SRQ"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRQ"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRQ - Não existe verba para alteracao na tabela de Pensao alimeticia")
EndIf
Impr('')

Impr("Alteracões na tabela de Ferias/Rescisão")
If Ascan(aVrbAlt,{|x| x[1] = "SRR"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRR"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRR - Não existe verba para alteracao na tabela de Ferias/Rescisão")
EndIf
Impr('')

Impr("Alteracões na tabela de Provisões")
If Ascan(aVrbAlt,{|x| x[1] = "SRT"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "SRT"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("SRT - Não existe verba para alteracao na tabela de Provisões")
EndIf
Impr('')

Impr("Alteracões na tabela de Beneficios")
If Ascan(aVrbAlt,{|x| x[1] = "RHK"}) > 0 
	For n := 1 to Len(aVrbAlt)
		IncRegua()
		If aVrbAlt[n,1] == "RHK"
			Impr(aVrbAlt[n,1] + '    '+aVrbAlt[n,2] +'   de-> ' + aVrbAlt[n,3] +' para -> ' +aVrbAlt[n,4])
		EndIf	
	Next
Else
  Impr("RHK - Não existe verba para alteracao na tabela de Beneficios")
EndIf

Impr('')
Impr('Alteracao no cadastro de Funcionarios')


SetRegua(Len(aFunc))

aSort(aFunc,,,{ |x,y| x[1]+x[2] < y[1]+y[2] })
cTab := ""
For n := 1 to Len(aFunc)
  IncRegua()
  If cTab <> aFunc[n,1]
     Impr("")
	 cTab := aFunc[n,1]
  EndIf
  Impr(aFunc[n,1] + '  ' + aFunc[n,2] +' De: ' + aFunc[n,3]+' Para: '+ aFunc[n,4])
Next
Impr('')
Impr('')


Set Device To Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(WnRel)
Endif

MS_Flush()

Return

Static Function fVerRGB(cFilFunc,cMatFunc,lGrava)

cQuery := "SELECT RGB_FILIAL,RGB_MAT,RGB_PD,RGB_PERIOD,RGB_SEMANA,RGB_SEQ,RGB_CC,R_E_C_N_O_ FROM "+RetSqlName("RGB")
cQuery += " WHERE RGB_FILIAL = '"+cFilFunc+"' AND RGB_MAT = '"+cMatFunc+"' "
cQuery += " AND RGB_PD IN("+cVERBADE+") "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY  RGB_FILIAL,RGB_MAT,RGB_PD,RGB_PERIOD,RGB_SEMANA,RGB_SEQ "

ChangeQuery(cQuery)

If SELECT("RGBNEW") > 0
   RGBNEW->(DbCloseArea())
EndIf   

tcQuery cQuery New Alias "RGBNEW"
Dbselectarea("RGBNEW")
dbGoToP()
While !RGBNEW->(EOF())
	
	cPdOld := RGBNEW->RGB_PD
	
    If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
		
		cPdNew   := aVerbas[nPos,2]

		If lGrava
			CCc      := RGBNEW->RGB_CC
			cPeriodo := RGBNEW->RGB_PERIOD 
			cSemana  := RGBNEW->RGB_SEMANA
			cSeq := fVerVerba("RGB",cFilFunc,cMatFunc,cPdNew,cPeriodo,cSemana,cCC)
			DbSelectArea("RGB")
			DbGoto(RGBNEW->R_E_C_N_O_)
			RecLock("RGB",.F.)
			IF EMPTY(RGB_POSTO)
			   RGB->RGB_POSTO := cPdOld
			EndIf   
			If !Empty(cSeq)
				RGB->RGB_SEQ := cSeq
			EndIf	
			RGB->RGB_PD  := cPdNew
			RGB->(Msunlock())
		EndIf
		iF lSintetico
			If Ascan(aVrbAlt, { |x| x[1] == "RGB"  .and. x[3] == cPdOld }) == 0
				aAdd(aVrbAlt,{"RGB", "Alterada Verba na tabela de Lançamentos mensais  ",cPdOld, cPdNew})
			EndIf
		Else
			aAdd(aFunc,{"RGB","Lançamentos Mensais (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,cPdNew})
		EndIF	

	EndIf	 
    
	RGBNEW->(DBSKIP())
End	
DbSelectArea("SRANEW")
Return		    

Static Function fVerSRC(cFilFunc,cMatFunc,lGrava)
Local cQuery

cQuery := "SELECT RC_FILIAL,RC_MAT,RC_PD,RC_PERIODO,RC_SEMANA,RC_SEQ,RC_CC,R_E_C_N_O_ FROM "+RetSqlName("SRC")
cQuery += " WHERE RC_FILIAL = '"+cFilFunc+"' AND RC_MAT = '"+cMatFunc+"' "
cQuery += " AND RC_PD IN("+cVERBADE+") "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY  RC_FILIAL,RC_MAT,RC_PD,RC_PERIODO,RC_SEMANA,RC_SEQ "

ChangeQuery(cQuery)

If SELECT("SRCNEW") > 0
   SRCNEW->(DbCloseArea())
EndIf   

tcQuery cQuery New Alias "SRCNEW"
Dbselectarea("SRCNEW")
dbGoToP()
While !SRCNEW->(EOF())

	cPdOld := SRCNEW->RC_PD

    If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
	
		cPdNew   := aVerbas[nPos,2]

        If lGrava
			CCc      := SRCNEW->RC_CC
			cPeriodo :=  SRCNEW->RC_PERIODO 
			cSemana  := SRCNEW->RC_SEMANA
			cSeq := fVerVerba("SRC",cFilFunc,cMatFunc,cPdNew,cPeriodo,cSemana,cCC)
			DbSelectArea("SRC")
			DbGoto(SRCNEW->R_E_C_N_O_)
			RecLock("SRC",.F.)
			IF EMPTY(RC_POSTO)
			SRC->RC_POSTO := cPdOld
			EndIf   
			If !Empty(cSeq)
				SRC->RC_SEQ := cSeq
			EndIf	
			SRC->RC_PD  := cPdNew
			SRC->(Msunlock())
		EndIf
		If lSintetico
					If Ascan(aVrbAlt, { |x| x[1] == "SRC"  .and. x[3] == cPdOld }) == 0
						aAdd(aVrbAlt,{"SRC", "Alterada Verba na tabela de Resultados do mês  ",cPdOld,aVerbas[nPos,2]})
					EndIf
		Else
					aAdd(aFunc,{"SRC","Resultado do calculo Mensal (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
		EndIF	

	EndIf	 
	
	SRCNEW->(DBSKIP())
End	

DbSelectArea("SRANEW")
Return		    


Static Function fVerSRD(cFilFunc,cMatFunc,lGrava)

Local cQuery

cQuery := "SELECT RD_FILIAL,RD_MAT,RD_PD,RD_PERIODO,RD_SEMANA,RD_SEQ,RD_CC,R_E_C_N_O_ FROM "+RetSqlName("SRD")
cQuery += " WHERE RD_FILIAL = '"+cFilFunc+"' AND RD_MAT = '"+cMatFunc+"' "
cQuery += " AND RD_PD IN("+cVERBADE+") "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY  RD_FILIAL,RD_MAT,RD_PD,RD_PERIODO,RD_SEMANA,RD_SEQ "

ChangeQuery(cQuery)

If SELECT("SRDNEW") > 0
   SRDNEW->(DbCloseArea())
EndIf   

tcQuery cQuery New Alias "SRDNEW"
Dbselectarea("SRDNEW")
dbGoToP()
While !SRDNEW->(EOF())

    cPdOld := SRDNEW->RD_PD

	If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0 

		cPdNew   := aVerbas[nPos,2]
		cPeriodo :=  SRDNEW->RD_PERIODO 

		If lGrava
			CCc      := SRDNEW->RD_CC
			cSemana  := SRDNEW->RD_SEMANA
			cSeq := fVerVerba("SRD",cFilFunc,cMatFunc,cPdNew,cPeriodo,cSemana,cCC)
			DbSelectArea("SRD")
			DbGoto(SRDNEW->R_E_C_N_O_)
			RecLock("SRD",.F.)
			IF EMPTY(RD_POSTO)
			SRD->RD_POSTO := cPdOld
			EndIf   
			If !Empty(cSeq)
				SRD->RD_SEQ := cSeq
			EndIf	
			SRD->RD_PD  := cPdNew
			SRD->(Msunlock())
        EndIf
		If lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "SRD"  .and. x[3] == cPdOld }) == 0
				aAdd(aVrbAlt,{"SRD", "Alterada Verba na tabela de Ficha Financeira ",cPdOld,aVerbas[nPos,2]})
				EndIf
		Else
				aAdd(aFunc,{"SRD","Ficha Financeira (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc+' - Periodo: '+cPeriodo,cPdOld,aVerbas[nPos,2]})
		EndIF	
	
	ENDIF
	

	SRDNEW->(DBSKIP())
End	

DbSelectArea("SRANEW")
Return		    


Static Function fVerSRF(cFilFunc,cMatFunc,lGrava)

Local cQuery

cQuery := "SELECT RF_FILIAL,RF_MAT,RF_PD,RF_DATABAS,R_E_C_N_O_ FROM "+RetSqlName("SRF")
cQuery += " WHERE RF_FILIAL = '"+cFilFunc+"' AND RF_MAT = '"+cMatFunc+"' "
cQuery += " AND RF_PD IN("+cVERBADE+") "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY  RF_FILIAL,RF_MAT,RF_PD,RF_DATABAS "

ChangeQuery(cQuery)

If SELECT("SRFNEW") > 0
   SRFNEW->(DbCloseArea())
EndIf   

tcQuery cQuery New Alias "SRFNEW"
Dbselectarea("SRFNEW")
dbGoToP()
While !SRFNEW->(EOF())

    cPdOld := SRFNEW->RD_PD

	If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0 

		cPdNew   := aVerbas[nPos,2]

		If lGrava
			DbSelectArea("SRF")
			DbGoto(SRFNEW->R_E_C_N_O_)
			RecLock("SRF",.F.)
			SRF->RF_PD  := cPdNew
			SRF->(Msunlock())
		ENDIF
		iF lSintetico
			If Ascan(aVrbAlt, { |x| x[1] == "SRF"  .and. x[3] == cPdOld }) == 0
				aAdd(aVrbAlt,{"SRF", "Alterada Verba na tabela de Programacao de Férias  " , cPdOld , aVerbas[nPos,2]})
			EndIf
        Else
			aAdd(aFunc,{"SRF","Programação de Ferias (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc+ ' - Periodo: '+DtoC(SRF->RF_DATABAS),cPdOld,aVerbas[nPos,2]})
		EndIF	
    ENDIF
	SRFNEW->(DBSKIP())
EndDO	

Dbselectarea("SRANEW")
RETURN

Static Function fVerSR8(cFilFunc,cMatFunc,lGrava)

Local cQuery

cQuery := "SELECT R8_FILIAL,R8_MAT,R8_PD,R_E_C_N_O_ FROM "+RetSqlName("SR8")
cQuery += " WHERE R8_FILIAL = '"+cFilFunc+"' AND R8_MAT = '"+cMatFunc+"' "
cQuery += " AND R8_PD IN("+cVERBADE+") "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY  R8_FILIAL,R8_MAT,R8_PD "

ChangeQuery(cQuery)

If SELECT("SR8NEW") > 0
   SR8NEW->(DbCloseArea())
EndIf   

tcQuery cQuery New Alias "SR8NEW"
Dbselectarea("SR8NEW")
dbGoToP()
While !SR8NEW->(EOF())

    cPdOld := SR8NEW->R8_PD

	If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0 

		cPdNew   := aVerbas[nPos,2]

		If lGrava
			DbSelectArea("SR8")
			DbGoto(SR8NEW->R_E_C_N_O_)
			RecLock("SR8",.F.)
			SR8->R8_PD  := cPdNew
			SR8->(Msunlock())
		ENDIF
			If lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "SR8"  .and. x[3] == cPdOld }) == 0
				aAdd(aVrbAlt,{"SR8", "Alterada Verba na tabela de Afastamentos ", cPdOld,aVerbas[nPos,2]})
				EndIf
	        Else
				aAdd(aFunc,{"SR8","Afastamentos (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
			EndIF	
  ENDIF
	SR8NEW->(DBSKIP())
EndDO	

Dbselectarea("SRANEW")
RETURN

Static Function fVerSRK(cFilFunc,cMatFunc,lGrava)

DbSelectArea("SRK")
DbSetOrder(1)
If Dbseek(cFilFunc+cMatFunc)
    While SRK->RK_FILIAL+SRK->RK_MAT == cFilFunc+cMatFunc .AND. !EOF()

        cPdOld := SRK->RK_PD

        If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
           
		    If lGrava 
		        RecLock("SRK",.F.)
			    SRK->RK_PD := aVerbas[nPos,2]
                SRK->(Msunlock())
			EndIf	
			iF lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "SRK"  .and. x[3] == cPdOld }) == 0
				aAdd(aVrbAlt,{"SRK", "Alterada Verba na tabela de lançamentos futuros  " , cPdOld,aVerbas[nPos,2]})
				EndIf
	        Else
				aAdd(aFunc,{"SRK","Lançamentos Futuros (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
			EndIF	

		EndIF
		SRK->(DbSkip())
    EndDo
EndIf

DbSelectArea("SRANEW")
Return		    

Static Function fVerSR3(cFilFunc,cMatFunc,lGrava)

DbSelectArea("SR3")
DbSetOrder(1)
If Dbseek(cFilFunc+cMatFunc)
    While SR3->R3_FILIAL+SR3->R3_MAT == cFilFunc+cMatFunc .AND. !EOF()

        If SR3->R3_PD == '000'
		   SR3->(DbSkip())
		   Loop
		EndIf   
		
		cPdOld := SR3->R3_PD

        If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
           
		    If lGrava 
		        RecLock("SR3",.F.)
			    SR3->R3_PD := aVerbas[nPos,2]
                SR3->(Msunlock())
			EndIf	
			If lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "SR3"  .and. x[3] == cPdOld }) == 0
					aAdd(aVrbAlt,{"SR3", "Alterada Verba na tabela de Histórico de salários  ", cPdOld,aVerbas[nPos,2]})
				EndIf
	        Else
				aAdd(aFunc,{"SR3","Historico de alteraçao salarial (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
			EndIF	

		EndIF
		SR3->(DbSkip())
    EndDo
EndIf

DbSelectArea("SRANEW")
Return		    

Static Function fVerSRQ(cFilFunc,cMatFunc,lGrava)

DbSelectArea("SRQ")
DbSetOrder(1)
If Dbseek(cFilFunc+cMatFunc)
    While SRQ->RQ_FILIAL+SRQ->RQ_MAT == cFilFunc+cMatFunc .AND. !EOF()

		cPdOld := SRQ->RQ_VERBFOL
        IF !Empty(cPdOld)
			If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
			
				If lGrava 
					RecLock("SRQ",.F.)
					SRQ->RQ_VERBFOL := aVerbas[nPos,2]
					SRQ->(Msunlock())
				EndIf	
				If lSintetico
					If Ascan(aVrbAlt, { |x| x[1] == "SRQ"  .and. x[3] == cPdOld }) == 0
						aAdd(aVrbAlt,{"SRQ", "Alterada Verba na tabela Pensao Alimenticia  ",cPdOld,aVerbas[nPos,2]})
					EndIf
				Else
					aAdd(aFunc,{"SRQ","Pensao alimenticia (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
				EndIF	

			EndIF
        EndIf

        cPdOld := SRQ->RQ_VERBFER

        IF !Empty(cPdOld)
			If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
			
				If lGrava 
					RecLock("SRQ",.F.)
					SRQ->RQ_VERBFER := aVerbas[nPos,2]
					SRQ->(Msunlock())
				EndIf	
				If lSintetico
					If Ascan(aVrbAlt, { |x| x[1] == "SRQ"  .and. x[3] == cPdOld }) == 0
						aAdd(aVrbAlt,{"SRQ", "Alterada Verba na tabela Pensao Alimenticia  ",cPdOld,aVerbas[nPos,2]})
					EndIf
				Else
					aAdd(aFunc,{"SRQ","Pensao alimenticia (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
				EndIF	


			EndIF
        EndIf

        cPdOld := SRQ->RQ_VERB131

        IF !Empty(cPdOld)
			If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
			
				If lGrava 
					RecLock("SRQ",.F.)
					SRQ->RQ_VERB131 := aVerbas[nPos,2]
					SRQ->(Msunlock())
				EndIf	
				If lSintetico
					If Ascan(aVrbAlt, { |x| x[1] == "SRQ"  .and. x[3] == cPdOld }) == 0
						aAdd(aVrbAlt,{"SRQ", "Alterada Verba na tabela Pensao Alimenticia  ",cPdOld,aVerbas[nPos,2]})
					EndIf
				Else
					aAdd(aFunc,{"SRQ","Pensao alimenticia (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
				EndIF	

			EndIF
        EndIf

        cPdOld := SRQ->RQ_VERB132

        IF !Empty(cPdOld)
			If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
			
				If lGrava 
					RecLock("SRQ",.F.)
					SRQ->RQ_VERB132 := aVerbas[nPos,2]
					SRQ->(Msunlock())
				EndIf	
				If lSintetico
					If Ascan(aVrbAlt, { |x| x[1] == "SRQ"  .and. x[3] == cPdOld }) == 0
						aAdd(aVrbAlt,{"SRQ", "Alterada Verba na tabela Pensao Alimenticia  ",cPdOld,aVerbas[nPos,2]})
					EndIf
				Else
					aAdd(aFunc,{"SRQ","Pensao alimenticia (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
				EndIF	

			EndIF
        EndIf

        cPdOld := SRQ->RQ_VERBPLR

        IF !Empty(cPdOld)
			If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
			
				If lGrava 
					RecLock("SRQ",.F.)
					SRQ->RQ_VERBPLR := aVerbas[nPos,2]
					SRQ->(Msunlock())
				EndIf	
				If lSintetico
					If Ascan(aVrbAlt, { |x| x[1] == "SRQ"  .and. x[3] == cPdOld }) == 0
						aAdd(aVrbAlt,{"SRQ", "Alterada Verba na tabela Pensao Alimenticia  ",cPdOld,aVerbas[nPos,2]})
					EndIf
				Else
					aAdd(aFunc,{"SRQ","Pensao alimenticia (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
				EndIF	

			EndIF
        EndIf

		SRQ->(DbSkip())
    EndDo
EndIf

DbSelectArea("SRANEW")
Return		    

Static Function fVerRHK(cFilFunc,cMatFunc,lGrava)

DbSelectArea("RHK")
DbSetOrder(1)
If Dbseek(cFilFunc+cMatFunc)
    While RHK->RHK_FILIAL+RHK->RHK_MAT == cFilFunc+cMatFunc .AND. !EOF()

        cPdOld := RHK->RHK_PD

        If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
           
		    If lGrava 
		        RecLock("RHK",.F.)
			    RHK->RHK_PD := aVerbas[nPos,2]
                RHK->(Msunlock())
			EndIf	
			iF lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "RHK"  .and. x[3] == cPdOld }) == 0
					aAdd(aVrbAlt,{"RHK","Alterada Verba na tabela de Beneficios  " ,cPdOld,aVerbas[nPos,2]})
				EndIf
			Else
				aAdd(aFunc,{"RHk","Beneficios (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
			EndIF	

		EndIF
		RHK->(DbSkip())
    EndDo
EndIf

DbSelectArea("SRANEW")
Return		    


Static Function fVerSRR(cFilFunc,cMatFunc,lGrava)

Local cQuery

cQuery := "SELECT RR_FILIAL,RR_MAT,RR_TIPO3,RR_PD,RR_PERIODO,RR_ROTEIR,RR_SEMANA,RR_SEQ,RR_CC,RR_DATA,R_E_C_N_O_ FROM "+RetSqlName("SRR")
cQuery += " WHERE RR_FILIAL = '"+cFilFunc+"' AND RR_MAT = '"+cMatFunc+"' "
cQuery += " AND RR_PD IN("+cVERBADE+") "
cQuery += " AND D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY  RR_FILIAL,RR_MAT,RR_TIPO3,RR_PERIODO,RR_ROTEIR,RR_DATA,RR_PD,RR_SEMANA,RR_SEQ "

ChangeQuery(cQuery)

If SELECT("SRRNEW") > 0
   SRRNEW->(DbCloseArea())
EndIf   

tcQuery cQuery New Alias "SRRNEW"
Dbselectarea("SRRNEW")
dbGoToP()
While !SRRNEW->(EOF())

    cPdOld := SRRNEW->RR_PD

	If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0 

		cPdNew   := aVerbas[nPos,2]

		If lGrava
			cPeriodo := SRRNEW->RR_PERIODO
			cCC      := SRRNEW->RR_CC
			cTipo3   := SRRNEW->RR_TIPO3
			cSemana  := SRRNEW->RR_SEMANA
			cSeq := fVerVerba("SRR",cFilFunc,cMatFunc,cPdNew,cPeriodo,cSemana,cCC,cTipo3)
		    DbSelectArea("SRR")
			DbGoto(SRRNEW->R_E_C_N_O_)
			RecLock("SRR",.F.)
            If !empty(cSeq)
				SRR->RR_SEQ:= cSeq
			EndIf	
			SRR->RR_PD := cPdNew
            SRR->(Msunlock())
		EndIf	
		iF lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "SRR"  .and. x[3] == cPdOld }) == 0
					aAdd(aVrbAlt,{"SRR", "Alterada Verba na tabela de Ferias/Rescisão  ",cPdOld,aVerbas[nPos,2]})
				EndIf
		Else
				aAdd(aFunc,{"SRR","Calculo de Ferias/Rescisao (Verba) - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
		EndIF	
    EndIf
   	SRRNEW->(DbSkip())
EndDo

Dbselectarea("SRANEW")
Return		    

Static Function fVerSRT(cFilFunc,cMatFunc,lGrava)

DbSelectArea("SRT")
DbSetOrder(1)
If Dbseek(cFilFunc+cMatFunc)
    While SRT->RT_FILIAL+SRT->RT_MAT == cFilFunc+cMatFunc .AND. !EOF()

        cPdOld := SRT->RT_VERBA

        If ( nPos :=  Ascan(aVerbas,{ |x| x[1] = cPdOld}))  >  0
           
		    If lGrava 
		        RecLock("SRT",.F.)
			    SRT->RT_VERBA := aVerbas[nPos,2]
                SRT->(Msunlock())
			EndIf	
			iF lSintetico
				If Ascan(aVrbAlt, { |x| x[1] == "SRT"  .and. x[3] == cPdOld }) == 0
					aAdd(aVrbAlt,{"SRT", "Alterada Verba na tabela de Provisoes  ",cPdOld,aVerbas[nPos,2]})
				EndIf
			Else
				aAdd(aFunc,{"SRT","Provisao de Ferias - Funcionario: "+cFilFunc+'-'+cMatFunc,cPdOld,aVerbas[nPos,2]})
			EndIF	


		EndIF
		SRT->(DbSkip())
    EndDo
EndIf
Dbselectarea("SRANEW")
Return		    

Static Function fGravaTur(cFilFunc,cMatFunc,cCodTurno,cSeqTurno,cRegra,cNewTurno,lGravaTur)

Local cFilSPJ := If (Empty(xFilial("SPJ")),xFilial("SPJ"),cFilFunc)

DbSelectArea("SPJ")
DBSetOrder(1)
If Dbseek(cFilSPJ+cNewTurno+cSeqTurno)

    If lGravaTur 
		DbSelectArea("SPF")
		DbSetOrder(1)
		RecLock("SPF",.T.)
		SPF->PF_FILIAL := cFilFunc
		SPF->PF_MAT    := cMatFunc
		SPF->PF_DATA   := dDataBase
		SPF->PF_TURNODE:= cCodTurno
		SPF->PF_SEQUEDE:= cSeqTurno
		SPF->PF_REGRADE:= cRegra
		SPF->PF_TURNOPA:= cNewTurno
		SPF->PF_SEQUEPA:= cSeqTurno
		SPF->PF_REGRAPA:= cRegra
		SPF->(Msunlock())

		DbSelectArea("SRA")
		DbSetOrder(1)
		DbSeek(cFilFunc+cMatFunc)
		RecLock("SRA",.F.)
		SRA->RA_TNOTRAB := cNewTurno
		SRA->(Msunlock())
	EndIf
    
	aAdd(aFunc,{"SPF", "Alteração de Turnos - Funcionario: " +cFilFunc+'-'+cMatFunc, cCodTurno,cNewTurno })


Else

   aAdd(aVerNSRV,{"SPJ","Turno ou Sequencia não cadastrado na tabela de Horário Padrão :",cNewTurno," - Seq: "+cSeqTurno})

EndIf

DbSelectArea("SRANEW")
Return

Static Function fGravaSin(cFilFunc,cMatFunc,cNewSind,cCodSind,lGravaSin)

If lGravaSin
	dbSelectArea("SRA")
	DbSetOrder(1)
	Dbseek(cFilFunc+cMatFunc)
	RecLock("SRA",.F.)
	SRA->RA_SINDICA := cNewSind
	SRA->(MsUnlock())
	fGravaSr9( "RA_SINDICA" , cNewSind , cCodSind, dDtAltera )
EndIf

aAdd(aFunc,{"SRA", "Alteração de Sindicato - Funcionario: " +cFilFunc+'-'+cMatFunc, cCodSind,cNewSind })

DbSelectArea("SRANEW")

Return


Static Function fGravaFun(cFilFunc,cMatFunc,cCodFunc,cCodFunNew,lGravaFun)

Local dDtUltSal := Ctod("")
Local dDataSal
Local cTipoAlt :="008"

If lGravaFun
    Dbselectarea("SRA")
	Dbsetorder(1)
	Dbseek(cFilFunc+cMatFunc)
	RecLock("SRA",.f.)
	SRA->RA_CODFUNC := cCodFunNew
	SRA->(Msunlock())

	DbSelectArea("SR7")
	dbSetOrder(1)
	Dbseek(cFilFunc+cMatFunc)
	While SR7->R7_FILIAL+SR7->R7_MAT == cFilFunc+cMatFunc .and. !eof()
		dDtUltSal := SR7->R7_DATA
		SR7->(dBSkip())
	EndDo
	If dDtUltSal >= dDtAltera
		dDataSal := dDtUltSal + 1
	Else
		dDataSal := dDtAltera
	EndIf

	RecLock("SR7",.t.)
	SR7->R7_FILIAL  := cFilFunc
	SR7->R7_MAT     := cMatFunc
	SR7->R7_DATA    := dDataSal
	SR7->R7_TIPO    := cTipoAlt
	SR7->R7_FUNCAO  := cCodFunNew
	SR7->R7_DESCFUN := POSICIONE("SRJ",1,xFilial("SRJ")+cCodFunNew,"RJ_DESC")
	SR7->R7_TIPOPGT := SRA->RA_TIPOPGT
	SR7->R7_CATFUNC := SRA->RA_CATFUNC
	SR7->R7_USUARIO := "SISTEMA"
	SR7->R7_SEQ     := "1"
	SR7->R7_CARGO   := SRA->RA_CARGO
	SR7->R7_DESCCAR := POSICIONE("SQ3",1,xFilial("SQ3")+SRA->RA_CARGO,"Q3_DESCSUM")	
	SR7->(MsUnLock())

	DbSelectArea("SR3")
	RecLock("SR3",.T.)
	SR3->R3_FILIAL  := cFilFunc
	SR3->R3_MAT     := cMatFunc
	SR3->R3_DATA    := dDataSal
	SR3->R3_TIPO    := cTipoAlt
	SR3->R3_SEQ     := "1"
	SR3->R3_PD      := "000"
	SR3->R3_DESCPD  := "SALARIO BASE"
	SR3->R3_VALOR   := SRA->RA_SALARIO
	SR7->(MsUnLock())

	dbSelectArea("TM0")
	dbSetOrder(3)
	If TM0->(Dbseek(cFilFunc+cMatFunc))
	Reclock("TM0",.F.)
	TM0->TM0_CODFUN := cCodFunNew
	TM0->(MsUnlock())
	EndIf

EndIf

aAdd(aFunc,{"SRA", "Alteração de Funcao - Funcionario: " +cFilFunc+'-'+cMatFunc, cCodFunc,cCodFunNew })

DbSelectArea("SRANEW")

Return



Static FUNCTION AjustaSx1(_aPerg)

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

Static Function fCarSRV(cFileSRV)

Local aDadosAnal := {}
Local nLinhas := 0

If !File(cFileSRV)
	MsgAlert(OemToAnsi("Arquivo nao encontrado ") + cFileSRV)  // "Arquivo nao encontrado "
	Return .T. //Retorna .T. porque a utilização da rotina independente da carga do arquivo.
Else
	
	nHdlTmp := fOpen(cFileSRV,0+64)

	FT_FUSE(cFileSRV)
	FT_FGOTOP()

    ProcRegua(nLinhas) 
    
	nLinhas ++
	
	While !FT_FEOF()

		IncProc("Carregando Verbas ")                                                                          

		xBuffer := FT_FREADLN()

	    If Empty( Strtran( xBuffer , ";" ) )
		    	EXIT
	    EndIf   
    	
    	aDadosAnal := ArqToArray(xBuffer,.T.,"%")  

        aAdd(aVerbas,{aDadosAnal[1],aDadosAnal[2]})

		FT_FSKIP()
	
	EndDo
	
	FT_FUSE() //Libera o arquivo	

EndIf

Return .t.

Static Function fCarSRJ(cFileSRJ)

Local aDadosAnal := {}
Local nLinhas := 0

If !File(cFileSRJ)
	MsgAlert(OemToAnsi("Arquivo Depara Funcao não encontrado ") + cFileSRJ)  // "Arquivo nao encontrado "
	//Return .T. //Retorna .T. porque a utilização da rotina independente da carga do arquivo.
Else
	
	nHdlTmp := fOpen(cFileSRJ,0+64)

	FT_FUSE(cFileSRJ)
	FT_FGOTOP()

    ProcRegua(nLinhas) 
    
	nLinhas ++
	
	While !FT_FEOF()

		IncProc("Carregando Funcoes ")                                                                          

		xBuffer := FT_FREADLN()

	    If Empty( Strtran( xBuffer , ";" ) )
		    	EXIT
	    EndIf   
    	
    	aDadosAnal := ArqToArray(xBuffer,.T.,"%")  

        aAdd(aFuncao,{aDadosAnal[1],aDadosAnal[2]})

		FT_FSKIP()
	
	EndDo
	
	FT_FUSE() //Libera o arquivo	

EndIf

Return

Static Function fCarSR6(cFileSR6)

Local aDadosAnal := {}
Local nLinhas := 0

If !File(cFileSR6)
	MsgAlert(OemToAnsi("Arquivo Depara Turnos não encontrado ") + cFileSR6)  // "Arquivo nao encontrado "
	//Return .T. //Retorna .T. porque a utilização da rotina independente da carga do arquivo.
Else
	
	nHdlTmp := fOpen(cFileSR6,0+64)

	FT_FUSE(cFileSR6)
	FT_FGOTOP()

    ProcRegua(nLinhas) 
    
	nLinhas ++
	
	While !FT_FEOF()

		IncProc("Carregando Funcoes ")                                                                          

		xBuffer := FT_FREADLN()

	    If Empty( Strtran( xBuffer , ";" ) )
		    	EXIT
	    EndIf   
    	
    	aDadosAnal := ArqToArray(xBuffer,.T.,"%")  

        aAdd(aTurnos,{aDadosAnal[1],aDadosAnal[2]})

		FT_FSKIP()
	
	EndDo
	
	FT_FUSE() //Libera o arquivo	

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ArqToArray | Autor ³  Analista           ³ Data ³16/08/2019³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que converte string com ponto e virgula para array. ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPAULAS                                                   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Static Function ArqToArray(cVar,lRetira,cCont)
Local aDados := {}
Local cDados := cVar 
Local cRes   := ""
Local nPos   := 0

	While !Empty(cDados)
	
		nPos := AT(";",cDados)
		
		If nPos == 0
			nPos := Len(cDados)+1 
		EndIf 
		
		If lRetira       
			cRes := StrTran( SubStr(cDados,1,nPos-1) , cCont , "" )
		Else
			cRes := SubStr(cDados,1,nPos-1)			
		EndIf
		
		aAdd( aDados , cRes )
		cDados := SubStr( cDados , nPos + 1 , Len(cDados) )
	
	EndDo

	//aDados[1]  := All(aDados[1]),3)
	
	
Return( aDados )   


Static Function  fVerVerba(cTab,cFilFunc,cMatFun,cPd,cPeriodo,cSemana,cCC,cTipo3)
Local cQuery
Local cSeq := " "
Local lSeq := .f.

If cTab == "RGB"
	cQuery := " SELECT RGB_SEQ AS SEQ FROM "+RetSqlName("RGB")
	cQuery += " WHERE RGB_FILIAL = '"+cFilFunc+"' AND RGB_MAT = '"+cMatFun+"' "
	cQuery += " AND RGB_PD = '"+cPD+"' AND RGB_PERIOD = '"+cPeriodo+"' "
	cQuery += " AND RGB_SEMANA = '"+cSemana+"' AND RGB_CC = '"+cCC+"' AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY RGB_SEQ "

ElseIf cTab == "SRC"
	cQuery := " SELECT RC_SEQ AS SEQ FROM "+RetSqlName("SRC")
	cQuery += " WHERE RC_FILIAL = '"+cFilFunc+"' AND RC_MAT = '"+cMatFun+"' "
	cQuery += " AND RC_PD = '"+cPD+"' AND RC_PERIODO = '"+cPeriodo+"' "
	cQuery += " AND RC_SEMANA = '"+cSemana+"' AND RC_CC = '"+cCC+"' AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY RC_SEQ "

ElseIf cTab == "SRD"
	cQuery := " SELECT RD_SEQ AS SEQ FROM "+RetSqlName("SRD")
	cQuery += " WHERE RD_FILIAL = '"+cFilFunc+"' AND RD_MAT = '"+cMatFun+"' "
	cQuery += " AND RD_PD = '"+cPD+"' AND RD_DATARQ = '"+cPeriodo+"' "
	cQuery += " AND RD_SEMANA = '"+cSemana+"' AND RD_CC = '"+cCC+"' AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY RD_SEQ "

ElseIf cTab == "SRR"
	cQuery := " SELECT RR_SEQ AS SEQ FROM "+RetSqlName("SRR")
	cQuery += " WHERE RR_FILIAL = '"+cFilFunc+"' AND RR_MAT = '"+cMatFun+"' "
	cQuery += " AND RR_TIPO3 = '"+cTipo3+"' "
	cQuery += " AND RR_PD = '"+cPD+"' AND RR_PERIODO = '"+cPeriodo+"' "
	cQuery += " AND RR_SEMANA = '"+cSemana+"' AND RR_CC = '"+cCC+"' AND D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY RR_SEQ "
EndIf

If Select("TAB_VRB") > 0
   TAB_VRB->(DbCloseArea())
EndIF                    	
	   
cQuery := ChangeQuery(cQuery)

tcQuery cQuery New Alias "TAB_VRB"

DbSelectArea("TAB_VRB")      
While TAB_VRB->(!Eof())
   lSeq := .t.
   cSeq := TAB_VRB->SEQ
   TAB_VRB->(Dbskip())
EndDo

If lSeq
   If cSeq == " "
      cSeq := "1"
   else
      cSeq := Str(Val(cSeq)+1,1)
   EndIf
EndIf

Return(cSeq)      		

Static Function fContaFun()
local cQuery
local nCont := 0

cQuery := "SELECT COUNT(*) AS CONT FROM "+RetSqlName("SRA")
cQUery += " WHERE RA_DEMISSA = ' ' AND D_E_L_E_T_ <> '*' "
ChangeQuery(cQuery)

If Select("SRACOUNT") > 0
   SRACOUNT->(DBCloseArea())
ENDIF

tcQuery cQuery New ALIAS "SRACOUNT"

dbSelectArea("SRACOUNT")
nCont := SRACOUNT->CONT

RETURN(nCont)


User Function fOpeArq()

	Local cSvAlias		:= Alias()
	Local cTipo			:= ".CSV"
	Local cNewPathArq	:= cGetFile( cTipo , "SELECIONE O ARQUIVO", , , , nOR(GETF_MULTISELECT, GETF_NETWORKDRIVE, GETF_LOCALHARD) )
    Local cRet
	If !Empty( cNewPathArq )
		If Len( cNewPathArq ) > 75
			MsgAlert( "O endereco completo do local onde está o ultrapassou o limite") // "O endereco completo do local onde está o arquivo do Word excedeu o limite de 75 caracteres!"
			Return
		Else
			Aviso( "Archivo selecionado|" , cNewPathArq , { "OK" } )
		EndIf
	Else
		Aviso("SELECAO CANCELADA" ,"SELECIONE O ARQUIVO.XML",{ "OK" } )//Aviso(STR0012 ,{ STR0010 } )
		Return
	EndIf

	// Limpa o parametro para a Carga do Novo Arquivo
	cRet := cNewPathArq

	dbSelectArea( cSvAlias )

Return(cRet)

Static Function fGeraExcel(cArq_)
Local lfez__ := .f.
Local nVz_  := 0
Local n 

Private oExcel 	 := FWMSEXCEL():NEW()  

If At(".",Alltrim(cArq_)) > 0 
	cArq_ := Substr(cArq_,1,At(".",Alltrim(cArq_))) + "XML"
Else
	cArq_ := AllTrim(cArq_) + ".XML"
EndIF   

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)


OEXCEL:ADDWORKSHEET	("FUNCIONARIO_HISTORICO") 
OEXCEL:ADDTABLE 	("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO")   
OEXCEL:ADDCOLUMN	("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",'TABELA'		,1 ,1)  
OEXCEL:ADDCOLUMN	("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",'DESCRICAO'	,1 ,1)  
OEXCEL:ADDCOLUMN	("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",'DE'			,1 ,1)  
OEXCEL:ADDCOLUMN	("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",'PARA'		,1 ,1)  

aSort(aFunc,,,{ |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] })

For n := 1 to len(aFunc)	

	lFez__ := .T. 
	nVz_++ 

	oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
				{aFunc[n,1],;
		         aFunc[n,2],;
				 aFunc[n,3],;											    	 
				 aFunc[n,4] };
				 )  												     												    
		
NEXT

//INCLUINDO O TOTALIZADOR
oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
																{sPACE(2),;
																"Total Funcionarios processados",;
													 			nTotfun,;
																Space(02)})

aSort(aVerNSRV,,,{ |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] })

If Len(aVerNSRV) > 0
	
	nVz_ := 0

	oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
																{sPACE(2),;
																sPACE(2),;
													 			Space(02),;
																Space(02)})

	For n := 1 to len(aVerNSRV)	

		lFez__ := .T. 
		nVz_++ 

		oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
					{aVerNSRV[n,1],;
					aVerNSRV[n,2],;
					aVerNSRV[n,3],;											    	 
					aVerNSRV[n,4] };
					)  												     												    
			
	NEXT

	//INCLUINDO O TOTALIZADOR
	oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
																	{sPACE(2),;
																	"Total eventos nao processados",;
																	nVz_,;
																	Space(02)})
EndIf

aSort(aVrbAlt,,,{ |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] })

If Len(aVrbAlt) > 0
	nVz_ := 0
	oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
																{sPACE(2),;
																sPACE(2),;
													 			Space(02),;
																Space(02)})

	
	For n := 1 to len(aVrbAlt)	

		lFez__ := .T. 
		nVz_++ 

		oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
					{aVrbAlt[n,1],;
					aVrbAlt[n,2],;
					aVrbAlt[n,3],;											    	 
					aVrbAlt[n,4] };
					)  												     												    
			
	NEXT

	//INCLUINDO O TOTALIZADOR
	oExcel:ADDROW("FUNCIONARIO_HISTORICO", "FUNCIONARIO_HISTORICO",;
																	{sPACE(2),;
																	"Total eventos alterados",;
																	nVz_,;
																	Space(02)})

EndIf


If lFez__	

	Alert("Arquivo Gerado no Diretorio " + cArq_) 

	/*
	CRIANDO E FECHANDO O ARQUIVO XML
	*/                                              
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cArq_ )
	
Else

	Alert("Nao existe informacao !")
	
EndIf

	
oExcel := FreeObj(oExcel)

Return     

