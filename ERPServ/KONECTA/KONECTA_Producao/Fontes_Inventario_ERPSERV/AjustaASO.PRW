#Include "rwmake.ch"
#Include "topconn.ch"
#Include "Protheus.ch"

User Function AjustaASO() 

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Geração ASOs para Admitidos "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Geração ASOs para Admitidos ") )   

//AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		Processa({|lEnd| fGeraAso_(),"Gerando Arquivo ... "})
Endif

Return( Nil )   

Static Function fGeraAso_()

Local nLinhas
Local dDataASO
Local cCodMedic
Local aArea := GetArea()
Local cFilTMY
Local cFilTMK
Local cFilTAF
Local cFilFunc
Local cMatFun 
Local cNomeFun 
Local cCPF 
Local cNumFich 
Local cIdTAF   
Local dDataADm


Private aFunc_ := {}
Private aLogFun:= {}

If cEmpAnt <> "02"
   MsgAlert("Este processo somente deve ser executado na empresa 02-KONECTA","Atencao")
   Return
EndIf   	

	*-------------------------------------*
	*    CARREGANDO FUNCIONARIOS x FUNCAO *
	*-------------------------------------*		
	cQuery := "	Select RE_EMPD,RE_FILIALD, RE_MATD, RE_EMPP, RE_FILIALP,RE_MATP FROM "+Retsqlname("SRE")+ " SRE "
	cQuery += "	WHERE D_E_L_E_T_ <> '*' "
	cQuery += "	AND RE_DATA >= '20220101' "     
	cQuery += "	AND RE_DATA <= '20220731' "     
	cQuery += "	AND RE_EMPD = '01' "  
	cQuery += " AND RE_EMPP = '02' "  
	cQuery += " ORDER BY RE_DATA, RE_EMPD,RE_FILIALD "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("SRENEW") > 0
	   SRENew->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "SRENEW"

    nLInhas := SRENEW->(RecCount())

    ProcRegua(nLinhas) 

	DbSelectArea("SRENEW")      
	While SRENew->(!Eof())
		
		IncProc("Carregando Funcionários")                                                                          

    	cFilFunc := alltrim(SRENEW->RE_FILIALP)
		cMatFun  := alltrim(SRENEW->RE_MATP)
		cFilOld  := alltrim(SRENEW->RE_FILIALD)
		cMatOld  := Alltrim(SRENEW->RE_MATD)
		cNumFich := ""

        //Verifica se tem ficha medica cadastrada
		DbSelectArea("TM0")
		DBSetOrder(3)
		If Dbseek(cFilFunc+cMatFun)
		   cNumFich := TM0_NUMFIC
		EndIf

        
        //Carrega matriz com Funcionários selecionados
		Aadd(aFunc_,{cFilFunc,cMatFun,cFilOld,cMatOld,cNumFich})

		DbSelectArea("SRENEW")
		SRENew->(DbSkip())

	EndDO  
   
	If Select("SRENEW") > 0
	   SRENew->(DbCloseArea())
	EndIF


For n := 1 to len(aFunc_)
	
    DbSelectArea("SRA")
	DbSetOrder(1)
	If Dbseek(aFunc_[n,1]+aFunc_[n,2])
		fBuscaAso(aFunc_[n,1],aFunc_[n,2],aFunc_[n,3],aFunc_[n,4],aFunc_[N,5])
    EndIF

NEXT	

MsgAlert("Processo finalizado com sucesso!!", "Atenção")

RETURN

Static Function fBuscaAso(cFilFun,cMatFun,cFilOld,cMatOld,cNumFich)

Local cQuery 
Local aExames := {}

cQuery := " SELECT TMY_NUMASO,TMY_EXAME,TMY_DTPROG,TMY_DTGERA,TMY_DTEMIS,TMY_INDPAR,TMY_CODUSU,TMY_NATEXA,TMY_INDEXA,TMY_DESCRI  FROM TM0010 TM0, TMY010 TMY "
cQuery += " WHERE TM0.TM0_FILFUN = '"+cFilOld+"' "
cQuery += " AND TM0.TM0_MAT = '"+cMatOld+"' "
cQuery += " AND TM0.TM0_NUMFIC = TMY.TMY_NUMFIC "
cQuery += " AND TMY.TMY_DTGERA >= '20210601' "
cQuery += " AND TM0.D_E_L_E_T_ <> '*' AND TMY.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY TM0.TM0_FILFUN, TM0.TM0_MAT "

cQuery := Changequery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TM0NEW",.T.,.T.)

DbSelectArea("TM0NEW")
DbGotop()
While !TM0NEW->(eof())

    cNumAso := TM0NEW->TMY_NUMASO
	dDataExa:= STOD(TM0NEW->TMY_DTGERA)
	dDataEmi:= STOD(TM0NEW->TMY_DTEMIS)
	cFuncao := Posicione("SRA",1,cFilFun+cMatFun,"RA_CODFUNC")
	cCodMedic:= TM0NEW->TMY_CODUSU
	cExame   := TM0NEW->TMY_EXAME
	cIndPar  := TM0NEW->TMY_INDPAR
	cNatEXA  := TM0NEW->TMY_NATEXA
	cIndexa  := TM0NEW->TMY_INDEXA
	cDescri  := TM0NEW->TMY_DESCRI

	fBuscaExame(cNumAso,@aExames)

	cCodNewAso := GravaAso(cFilFun,cNumFich,dDataExa,cCodMedic,cMatFun,cExame,dDataEmi,cIndPar,cNatExa,cIndExa,cDescri) 

	GravaExames(cFilFun,cMatFun,aExames,dDataExa,cFuncao,cCodNewAso)

    TM0NEW->(DbSkip())

ENDDO

If Select("TM0NEW") > 0
   TM0New->(DbCloseArea())
EndIF


RETURN


Static Function fBuscaExame(cNumAso,aExames)

Local cQuery 

cQuery := "SELECT TM5_FILIAL,TM5_NUMFIC,TM5_EXAME,TM5_ORIGEX,TM5_EXAREF,TM5_DTRESU,TM5_CODRES,TM5_INDRES,TM5_NATEXA,TM5_PCMSO FROM TM5010 "
cQuery += " WHERE TM5_NUMASO = '"+cNumAso+"' "
cQuery += " AND D_E_L_E_T_ <> '*' "

cQuery := Changequery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TM5NEW",.T.,.T.)

DbSelectArea("TM5NEW")
DbGotop()
While !eof()

  aAdd(aExames, { TM5_EXAME,TM5_DTRESU,TM5_CODRES,TM5_INDRES,TM5_NATEXA,TM5_ORIGEX,TM5_EXAREF})

  TM5NEW->(DbSkip())

ENDDO  

If Select("TM5NEW") > 0
   TM5New->(DbCloseArea())
EndIF

RETURN


Static Function GravaExames(cFilFunc,cMatFun,aExames,dDataExa,cFuncao,cNumAso)
Local cCodCBO := ""
Local nLinhas := Len(aExames)
Local nx
Local cFilTM5
Local cCodFicha := ""

ProcRegua(nLinhas) 
 

For nx := 1 to len(aExames)


	IncProc("Gravando exames complementares") 	
	Dbselectarea("SRJ")
	Dbsetorder(1)
	Dbseek(xFilial("SRJ")+cFuncao)
	cCodCBO := SRJ->RJ_CBO
	If !Empty(SRJ->RJ_CODCBO)
		cCodCBO := SRJ->RJ_CODCBO
	Endif

    DbSelectArea("TM0")
	DBSetOrder(3)
	If Dbseek(cFilFunc+cMatFun)
	   cCodFicha := TM0_NUMFIC
	Endif   	

	Dbselectarea("TM5")
	Dbsetorder(1)
	cFilTM5 := If (Empty(xFilial("TM5")),cFilTM5 := xFilial("TM5"),cFilFunc)
	If !Dbseek(cFilTM5+cCodFicha+DTOS(dDataExa)+aExames[nx,1])
		RecLock("TM5",.t.)
		TM5->TM5_FILIAL  := cFilTM5
		TM5->TM5_NUMFIC  := cCodFicha
		TM5->TM5_NUMASO := cNumASo
		TM5->TM5_EXAME   := aExames[nx,1]
		TM5->TM5_DTPROG  := dDataExa
		TM5->TM5_FORNEC  := Posicione("TMD",2,xFilial("TMD")+aExames[nx,1],"TMD_FORNEC") 
		TM5->TM5_LOJA    := Posicione("TMD",2,xFilial("TMD")+aExames[nx,1],"TMD_LOJA")
		TM5->TM5_FILFUN  := cFilFunc
		TM5->TM5_MAT     := cMatFun
		TM5->TM5_ORIGEX  := aExames[nx,6] 
		TM5->TM5_PCMSO   := "" 
		TM5->TM5_INDRES  := aExames[nx,4]
		TM5->TM5_NATEXA  := aExames[nx,5]
		TM5->TM5_CC      := Posicione("SRA",1,cFilFunc+cMatFun,"RA_CC") // cCusto
		TM5->TM5_CODFUN  := cFuncao
		TM5->TM5_CBO     := cCodCBO
		TM5->TM5_DTRESU  := Stod(aExames[nx,2])
		TM5->TM5_CODRES  := aExames[nx,3]
		TM5->TM5_EXAREF  := aExames[nx,7]
		TM5->TM5_CODDET  := "TRANSF"
		Msunlock('TM5')

	Endif

Next

Return .t.

Static Function GravaAso(cCodFil,cCodFicha,dDataExa,cCodMedic,cCodMat,cExame,dDataEmi,cIndPar,cNatExa,cIndExa,cDescri)

Local cNumASo    
Local cSaveFil   := cFilAnt

cFilAnt := cCodFil

cFilTM5 := If (Empty(xFilial("TMY")),cFilTM5 := Xfilial("TMY"),cFilTM5 := cCodFil) 

cNumAso := NEXTNUMASO()

cFilAnt := cSaveFil

DbSelectArea("TMY")
RecLock("TMY",.T.)


TMY->TMY_FILIAL := cFilTM5
TMY->TMY_NUMASO := cNumASo
TMY->TMY_NUMFIC := cCodFicha
TMY->TMY_EXAME  := cExame
TMY->TMY_DTPROG := dDataExa
TMY->TMY_DTGERA := dDataExa
TMY->TMY_DTEMISS:= dDataEmi
TMY->TMY_INDPAR := cIndPar
TMY->TMY_CODUSU := cCodMedic	
TMY->TMY_DESCRI := cDescri
TMY->TMY_NATEXA := cNatExa
TMY->TMY_INDEXA := cIndExa
TMY->TMY_TMC    := "T"
MSUNLOCK("TMY")

If __lSX8
	dbSelectArea("TMY")
	RollBackSX8()
	ConfirmSX8()
Endif

Return(cNumAso)



Static Function fBuscaMed(cNrCrmMed)

Local aMedico := {}
Local aArea   := GetArea()

Local cQuery 

CQuery := " SELECT TMK_CODUSU FROM " + RetSqlName("TMK")
cQuery += " WHERE D_E_L_E_T_ <> '*' AND TMK_NUMENT ='"+cNrCrmMed+"' "
cQuery := Changequery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMKNEW",.T.,.T.)

DbSelectArea("TMKNEW")
DbGotop()
While !eof()
   cCodMedic := TMKNEW->TMK_CODUSU
ENDdO   

If Select("TMKNEW") > 0
   TMKNew->(DbCloseArea())
EndIF


RestArea(aArea)

Return(cCodMedic)

