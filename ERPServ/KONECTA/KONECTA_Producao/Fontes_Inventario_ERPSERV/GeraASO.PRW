#Include "rwmake.ch"
#Include "topconn.ch"
#Include "Protheus.ch"

User Function GeraASO() 

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Geração ASOs para Admitidos "
Local nTamFil := TAMSX3( "RA_FILIAL"  )[1]
cPerg := SUBSTR("GERAASO"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Filial De         ?","","","mv_cha","C",nTamFil,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"02","Filial Ate        ?","","","mv_chb","C",nTamFil,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"03","Admitidos de      ?","","","mv_chc","D",008,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Admitidos Ate     ?","","","mv_chd","D",008,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})


AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Geração ASOs para Admitidos ") )   

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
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

Local cFilDe   := MV_PAR01
Local cFilAte  := MV_PAR02
Local dAdmDe   := mv_par03
Local dAdmAte  := mv_par04
Local nLinhas
Local lTem_RA_XDTASO := ExistSx3("RA_XDTASO")
Local lTem_RA_XCODMED:= ExistSx3("RA_XCODMED")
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



//Se os campos dt aso e codigo do medico não existirem no cadastro de funcionários, usa o medico coordenador do ASO
If !lTem_RA_XDTASO .and. !lTem_RA_XCODMED
   cCodMedic	:= MDTASOCoord( dDataBase ) //Busca o código do Médico Coordenador do PCMSO
EndIf


Private aFunc_ := {}
Private aLogFun:= {}

	*-------------------------------------*
	*    CARREGANDO FUNCIONARIOS x FUNCAO *
	*-------------------------------------*		
	cQuery := ""
	If lTem_RA_XDTASO .and. lTem_RA_XCODMED
		cQuery := "	Select RA_FILIAL,RA_MAT, RA_NOMECMP, RA_CC, RA_CIC, RA_CODFUNC, RA_ADMISSA, RA_XDTASO,RA_XCODMED,RJ_DESC FROM "+Retsqlname("SRA")+ " SRA, "+Retsqlname("SRJ")+ " SRJ "
	Else
		cQuery := "	Select RA_FILIAL,RA_MAT, RA_NOMECMP, RA_CC, RA_CIC, RA_CODFUNC, RA_ADMISSA,RJ_DESC FROM "+Retsqlname("SRA")+ " SRA, "+Retsqlname("SRJ")+ " SRJ "
    EndIf
	cQuery += "	WHERE SRA.D_E_L_E_T_ <> '*'  AND SRJ.D_E_L_E_T_ <> '*'  "
	cQuery += "	AND SRA.RA_CODFUNC = SRJ.RJ_FUNCAO "		 
	cQuery += "	AND SRA.RA_DEMISSA = '' "      
	cQuery += "	AND SRA.RA_FILIAL >= '" + cFilDe +  "' "     
	cQuery += "	AND SRA.RA_FILIAL <= '" + cFilAte+  "' "     
	cQuery += "	AND SRA.RA_ADMISSA >= '" + Dtos(dAdmDe) +  "' "     
	cQuery += "	AND SRA.RA_ADMISSA <= '" + Dtos(dAdmAte) +  "' "     
	cQuery += "	AND SRA.RA_CATFUNC <> 'A' "  
	cQuery += " AND SRA.RA_SITFOLH <> 'D'  "  
	cQuery += " ORDER BY RA_FILIAL, RA_MAT "
	cQuery := CHANGEQUERY(cQuery) 
	           
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQuery New Alias "SRANEW"

    nLInhas := SRANEW->(RecCount())

    ProcRegua(nLinhas) 

	DbSelectArea("SRANEW")      
	While SRANew->(!Eof())
		
		IncProc("Carregando Funcionários")                                                                          

    	cFilFunc := SRANEW->RA_FILIAL
		cMatFun  := SRANEW->RA_MAT
		cNomeFun := SRANEW->RA_NOMECMP
		cCPF     := SRANEW->RA_CIC
		cNumFich := ""
		cIdTAF   := ""
		dDataAdm := Stod(SRANEW->RA_ADMISSA)

        //Verifica se tem ficha medica cadastrada
		DbSelectArea("TM0")
		DBSetOrder(3)
		If Dbseek(cFilFunc+cMatFun)
		   cNumFich := TM0_NUMFIC
		EndIf

        // verifica o código do Funcionários no TAF
		DbSelectArea("C9V")
		DBSetOrder(3)
		If DBSeek(cFilFunc+cCPF)
		   cIdTAF  := C9V->C9V_ID
        EndIf

		If lTem_RA_XDTASO .and. lTem_RA_XCODMED
            IF EMPTY(SRANEW->RA_XDTASO) .OR. EMPTY(SRANEW->RA_XCODMED)
		   		aAdd(aLogFun,{"ASO não será gerado, Medico ou Dt ASO não informado no Funcionário ",cFilFunc,cMatFun,cNomeFun,cNumFich,cIdTAF,dDataAdm,""})
	       		DbSelectArea("SRANEW")
				SRANew->(DbSkip())
		   		Loop
 			ENDIF
		    
            cCodMedic:= SRANEW->RA_XCODMED
			dDataASo := sTOD(SRANEW->RA_XDTASO)
		Else
		    dDataASO := dDataAdm -2
		ENDIF
		//Verifica se o medico esta cadastrado no cadastro do usuarios do SESMT
        DbSelectArea("TMK")
		DbSetOrder(1)
		cFilTMk := If (Empty(xFilial("TMK")),xFilial("TMK"),cFilFunc)
		If ! Dbseek(cFilTMK+cCodMedic)
		        aAdd(aLogFun,{"ASO não será gerado, codigo do Medico não cadastrado no SESMT",cFilFunc,cMatFun,cNomeFun,cNumFich,cIdTAF,dDataAdm,"" })
	       		DbSelectArea("SRANEW")
				SRANew->(DbSkip())
		   		Loop
		Else
		   If EMPTY(TMK->TMK_CIC) .OR. EMPTY(TMK->TMK_UF) 
     			aAdd(aLogFun,{"Não será gerado, CPF ou UF não cadastrado ",cFilFunc,cMatFun,cNomeFun,cNumFich,cIDTAF,dDataAdm," Médico: "+Alltrim(TMK->TMK_NOMUSU)})
	       		DbSelectArea("SRANEW")
				SRANew->(DbSkip())
		   		Loop
			EndIF
		EndIf    

        // verifica se já tem exame gerado no TAF
		DbSelectArea("C9V")
		DBSetOrder(3)
		If DBSeek(cFilFunc+cCPF)
		   cFilTAF := C9V->C9V_FILIAL
		   cIdTAF  := C9V->C9V_ID
	       DbSelectArea("C8B")
		   DbSetOrder(2)
		   If DbSeek(cFilTAF+cIDTAF)
		   		aAdd(aLogFun,{"ASO não será gerado, pois já está cadastrado no TAF ",cFilFunc,cMatFun,cNomeFun,cNumFich,cIDTAF,dDataAdm,"" })
	       		DbSelectArea("SRANEW")
				SRANew->(DbSkip())
		   		Loop
 			ENDIF

		Else   
           aAdd(aLogFun,{"ASO não será gerado, Funcionário não foi encontrado no TAF ",cFilFunc,cMatFun,cNomeFun,cNumFich,cIDTAF,dDataAdm,"" })
	       DbSelectArea("SRANEW")
		   SRANew->(DbSkip())
		   Loop
		EndIf
        
		//Verifica se tem ficha medica cadastrada
		DbSelectArea("TM0")
		DBSetOrder(3)
		If !Dbseek(cFilFunc+cMatFun)
			aAdd(aLogFun,{"ASO não será gerado, Ficha Médica não encontrado no módulo Medicina ",cFilFunc,cMatFun,cNomeFun,cNumFich,cIDTAF,dDataAdm,"" })
	        DbSelectArea("SRANEW")
		    SRANew->(DbSkip())
		   Loop
		Else
		   cNumFich := TM0_NUMFIC
		EndIf

		//Verifica se já tem ASO admissional no módulo Medicina e Segurança
		Dbselectarea("TMY")
		Dbsetorder(2)
		
		cFilTMY := If (Empty(xFilial("TMY")),xFilial("TMY"),cFilFunc)
   	    
		If Dbseek(cFilTMY+cNumFich)
		    aAdd(aLogFun,{"ASO não será gerado, pois já está gravado no módulo SIGAMDT",cFilFunc,cMatFun,cNomeFun,cNumFich,cIDTAF,dDataAdm,"" })
		    DbSelectArea("SRANEW")
		    SRANew->(DbSkip())
		   Loop
		EndIf

        
        //Carrega matriz com Funcionários selecionados
		Aadd(aFunc_,{cFilFunc,cMatFun,cNomeFun,dDataAdm,SRANEW->RA_CODFUNC,SRANEW->RJ_DESC,cNumFich,dDataASO,cCodMedic})

		DbSelectArea("SRANEW")
		SRANew->(DbSkip())
		

	EndDO  
   
	If Select("SRANEW") > 0
	   SRANew->(DbCloseArea())
	EndIF

    If Len(aFunc_) > 0
       //Monta tela para selecao dos funcionarios
	   fGeraMArk()
	Else 
	   //Se não tiver funcionarios selecionados, Imprime log com motivo
	   fImprime(aLogFun)
    EndIF

    RestArea(aArea)

Return     

Static Function fGeraMArk()

Local i
Local aArea := GetArea()
Local oDLG3,oPanelDlg3,oPnlPai
Local nOpca
Local oTempTRB

Private aSize := MsAdvSize(,.f.,430), aObjects := {}

Aadd(aObjects,{050,050,.t.,.t.})
Aadd(aObjects,{020,020,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

lInverte:= .f.
cMARCA  := GetMark()
lQuery := .t.

aDBF := {}
AADD(aDBF,{"RA_OK"    ,"C",02,0})
AADD(aDBF,{"RA_FILIAL" ,"C",If( TAMSX3("RA_FILIAL")[1] < 1, 2, TAMSX3("RA_FILIAL")[1] ),0})
AADD(aDBF,{"RA_MAT","C",06,0})
AADD(aDBF,{"RA_NOME","C",50,0})
AADD(aDBF,{"RA_ADMISSA","D",08,0})
AADD(aDBF,{"RA_CODFUNC","C",05,0})
AADD(aDBF,{"RJ_DESC","C",30,0})
AADD(aDBF,{"RA_DTEXAME","D",08,0})
AADD(aDBF,{"RA_MEDICO","C",12,0})
AADD(aDBF,{"TM0_NUMFIC","C",9,0})


aTRB1 := {}
AADD(aTRB1,{"RA_OK"    ,NIL," "          ,})
AADD(aTRB1,{"RA_FILIAL" ,NIL,"FILIAL"    ,}) 
AADD(aTRB1,{"RA_MAT",NIL,"MAT",}) 
AADD(aTRB1,{"RA_NOME",NIL,"NOME"+Space(12),}) 
AADD(aTRB1,{"RA_ADMISSA",NIL,"ADMISSAO",}) 
AADD(aTRB1,{"RA_CODFUNC",NIL,"COD. FUNCAO",}) 
AADD(aTRB1,{"RJ_DESC",NIL,"DESC. FUNCAO",}) 
AADD(aTRB1,{"RA_DTEXAME",NIL,"DATA EXAME",})
AADD(aTRB1,{"RA_MEDICO",NIL,"COD. MEDICO",}) 
AADD(aTRB1,{"TM0_NUMFIC",NIL,"FICHA MEDICA",}) 
cTRBSRA := GetNextAlias()

//Cria TRB
oTempTRB := FWTemporaryTable():New( cTRBSRA, aDBF )
oTempTRB:AddIndex( "1", {"RA_MAT"} )
oTempTRB:Create()

For i := 1 to Len(aFunc_)//Grava no TRB e verifica fornecedor

	dbSelectArea((cTRBSRA))
	dbGoTop()
	If !dbSeek(aFunc_[i][1]+aFunc_[I][2])
		RecLock((cTRBSRA),.T.)
		(cTRBSRA)->RA_OK     := cMarca
		(cTRBSRA)->RA_FILIAL  := aFunc_[i][1]
		(cTRBSRA)->RA_MAT     := aFunc_[i][2]
		(cTRBSRA)->RA_NOME    := aFunc_[i][3]
		(cTRBSRA)->RA_ADMISSA := aFunc_[i][4]
		(cTRBSRA)->RA_CODFUNC := aFunc_[i][5]
		(cTRBSRA)->RJ_DESC    := aFunc_[i][6]
		(cTRBSRA)->RA_DTEXAME := aFunc_[i][8] 
		(cTRBSRA)->RA_MEDICO  := aFunc_[i][9] 
		(cTRBSRA)->TM0_NUMFIC := aFunc_[i][7]
		MsUnlock((cTRBSRA))
	Endif
Next i

dbSelectArea((cTRBSRA))
dbGoTop()
nOpca := 2
DEFINE MSDIALOG oDlg3 TITLE OemToAnsi("Geracão dos ASOs para Funcionários Admitidos") From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd Pixel

	oPnlPai := TPanel():New(,,,oDlg3,,,,,,,)
		oPnlPai:Align := CONTROL_ALIGN_ALLCLIENT

		oPanelDlg3:= tPanel():New(01,01,,oPnlPai,,,,,,0,55)
			oPanelDlg3:Align := CONTROL_ALIGN_TOP

			@ 7,7   SAY OemToAnsi("Esta rotina seleciona os Funcionários de acordo com os filtros de Filial e Admissão") Of oPanelDlg3 Pixel  
			@ 15,7  SAY OemToAnsi("Será geradoos ASOs no módulo SIGAGPE e SIGATAF") Of oPanelDlg3 Pixel 

			
		    oMARK := MsSelect():NEW((cTRBSRA),"RA_OK",,aTRB1,@lINVERTE,@cMARCA,{ 0 , 0 , 100 , 100 },,,oPnlPai)
			oMARK:bMARK := {|| u_GeraMAQ(cMarca,lInverte)}
			//oMARK:bMARK := {|| .T.}
			oMARK:oBROWSE:lHASMARK := .T.
			oMARK:oBROWSE:lCANALLMARK := .T.
			oMARK:oBROWSE:bALLMARK := {|| U_GeraMaqINV(cMarca) }
			//oMARK:oBROWSE:bALLMARK := {|| .T. }
			oMark:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
/*
		If Len(aSMenu) > 0
			NgPopUp(asMenu,@oMenu3)
			oDlg3:bRClicked:= { |o,x,y| oMenu3:Activate(x,y,oPnlPai)}
		Endif
*/
		
ACTIVATE MSDIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{|| nOpca := 1,oDlg3:End()},{|| nOpca := 2,oDlg3:End()})CENTERED

If nOpca == 1
	
	//Grava ASOS
	IncluiExames()
    // Imprime log com resultados
	fImprime(aLogFun)

Endif

dbSelectArea((cTRBSRA))
oTempTRB:Delete()
RestArea(aArea)
lRefresh := .t.
Return .t.

Static Function IncluiExames()
Local aExames :={}
Local cCodFunc
Local cCodFicha
Local cCodFil
Local cCodMat
Local cNomeFun
Local nLinhas

nLInhas := (cTRBSRA)->(RecCount())

ProcRegua(nLinhas) 
 
DbSelectarea((cTRBSRA))
Dbgotop()
While !eof()
	If Empty((cTRBSRA)->RA_OK)
		Dbskip()
		Loop
	Endif
 
	IncProc("Gerando ASOs")                                                                          

	cCodFunc := (cTRBSRA)->RA_CODFUNC
	cCodFicha:= (cTRBSRA)->TM0_NUMFIC
	cCodFil  := (cTRBSRA)->RA_FILIAL
	cCOdMat  := (cTRBSRA)->RA_MAT
    cNomeFun := (cTRBSRA)->RA_NOME
	dDataExa := (cTRBSRA)->RA_DTEXAME
	cCodMedic:= (cTRBSRA)->RA_MEDICO
    dDataAdm := (cTRBSRA)->RA_ADMISSA
	cId_TAF := fBuscaIDC9V(cCodFil,cCodMat)

	cPcmso   := fBuscaPCMSO(dDataExa) 
	aExames  := fBuscaExames(cCodFunc,"A",.F.,.T.,.T.,.T.,cCodFicha,cCodFil)
	//Grava Exames complementares - Tabela TM5
	GravaExames(cCodFil,cCodMat,cCodFunc,aExames,cPcmso,dDataExa)
	//Grava ASO no Medcina - Tabela TMY
	GravaAso(cCodFil,cCodFicha,dDataExa,cCodMedic,cCodMat) 
	// Grava ASO no TAF - Tabelas C8B e C9W
	GravaTAF(cCodFil,cCodFicha,cCodMat,dDataExa,cCodMedic,aExames)
	
    aAdd(aLogFun,{"ASO gerado com sucesso ",cCodFil,cCodMat,cNomeFun,cCodFicha,cID_TAF,dDataAdm,""})

	
    DbSelectarea((cTRBSRA))
	DbSkip()

EndDO	
   
RETURN




Static Function GravaExames(cFilFunc,cMatFun,cFuncao,aExames,cPcmso,dDataExa)
Local cCodCBO := ""
Local nLinhas := Len(aExames)
Local nx
Local cFilTM5

ProcRegua(nLinhas) 
 

For nx := 1 to len(aExames)


	IncProc("Gerando exames complementares") 	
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
		TM5->TM5_EXAME   := aExames[nx,1]
		TM5->TM5_DTPROG  := dDataExa
		TM5->TM5_FORNEC  := Posicione("TMD",2,xFilial("TMD")+aExames[nx,1],"TMD_FORNEC") 
		TM5->TM5_LOJA    := Posicione("TMD",2,xFilial("TMD")+aExames[nx,1],"TMD_LOJA")
		TM5->TM5_FILFUN  := TM0->TM0_FILFUN
		TM5->TM5_MAT     := TM0->TM0_MAT
		TM5->TM5_ORIGEX  := "2" 
		TM5->TM5_PCMSO   := cPcmso 
		TM5->TM5_INDRES  := "1"
		TM5->TM5_NATEXA  := "1"
		TM5->TM5_CC      := Posicione("SRA",1,cFilFunc+cMatFun,"RA_CC") // cCusto
		TM5->TM5_CODFUN  := cFuncao
		TM5->TM5_CBO     := cCodCBO
		TM5->TM5_DTRESU  := dDataExa // DATA RESULTADO
		TM5->TM5_CODRES := "0001" // COD. RESULTADO
		Msunlock('TM5')

	Endif

Next

Return .t.

Static Function fBuscaExames(cFuncao,cTipoExa,lVerTM4,lRisc,lExaFil,lExaSau,cFichaFun,cCodFil)

Local aExames := {}, i

	Local cSeekProg := If ( Empty(xFilial("TON")), xFilial("TON")+cFuncao,cCodFil+cFuncao)
	Local cLoopProg := 'TON->TON_FILIAL+TON->TON_CODFUN == "' + cSeekProg + '"'
	Local lSigaMdtps := .f.
	Default cFuncao := ""
	Default aRiscos := {}
	Default cCliMdtps := ""
	Default lVerTM4 := .F.
	Default lRisc   := .F.
	Default lExaFil := .F.
	Default lExaSau := .F.
	Default cFichaFun := ""

	
	If cTipoExa == "A" .or. cTipoExa == "M" .or. cTipoExa == "D" .or. lRisc //Exames Por Risco
		For i := 1 to Len(aRiscos)//Verifica pelos riscos
			dbSelectArea("TN2")
			dbSetOrder(1)
			cFilTN2 := If (Empty(xFilial("TN2")),xFilial("TN2"),cCodFil)
			
			dbSeek(cFilTN2+aRiscos[i][1])
			While !eof() .and. xFilial("TN2") == TN2->TN2_FILIAL .and. aRiscos[i][1] == TN2->TN2_NUMRIS .And. !Empty(TN2->TN2_TIPOEX)

				If  (cTipoExa == "A" .and. !(TN2->TN2_TIPOEX $ "1 -6 -8 -9 -10 -11-12-13-14-15-16")) .or. ;
					(cTipoExa == "M" .and. !(TN2->TN2_TIPOEX $ "3 -10-11-12-13-14-15-16")) .or. ;
					(cTipoExa == "R" .and. !(TN2->TN2_TIPOEX $ "4 -11-12-16")) .or. ;
					(cTipoExa == "D" .and. !(TN2->TN2_TIPOEX $ "5 -7 -8 -9 -11-14-15")) .or. ;
					(cTipoExa == "P" .and. !(TN2->TN2_TIPOEX $ "2 -6 -7 -8 -11-12-13-14"))

					dbSelectArea("TN2")
					dbSkip()
					Loop
				Endif

				dbSelectArea("TM4")
				dbSetOrder(1)
				cFilTM4 := iF ( Empty(Xfilial("TM4")), Xfilial("TM4"),cCodFil)
				If dbSeek(cFilTM4+TN2->TN2_EXAME) .and. (aScan(aExames,{|x| Trim(Upper(x[1])) == TN2->TN2_EXAME}) == 0)
					aAdd(aExames,{TM4->TM4_EXAME, TM4->TM4_NOMEXA,TN2->TN2_FAIXA})
				Endif

				dbSelectArea("TN2")
				dbSkip()
			End
		Next i
	Endif

	If lVerTM4 .and. !IsInCallStack("MDTR870") .and. (cTipoExa == "D" .or. cTipoExa == "A")//Demissional ou admissional
		//Verifica na TM4 todos demissionais ou admissionais
		dbSelectArea("TM4")
		dbSetOrder(1)
		cFilTM4 := iF ( Empty(Xfilial("TM4")), Xfilial("TM4"),cCodFil)
		dbSeek(cFilTM4)
		While !eof() .and. cFilTM4 == TM4->TM4_FILIAL
			If (cTipoExa == "D" .and. TM4->TM4_DEMISS != "1") .or. (cTipoExa == "A" .and. TM4->TM4_ADMISS != "1")
				dbSelectArea("TM4")
				dbSkip()
				Loop
			Endif
			If (aScan(aExames,{|x| Trim(Upper(x[1])) == TM4->TM4_EXAME}) == 0)
				aAdd(aExames,{TM4->TM4_EXAME, TM4->TM4_NOMEXA,""})
			Endif
			dbSelectArea("TM4")
			dbSkip()
		End
		//Procura os exames adicionados ao funcionário pela rotina de Exames Demissionais
		dbSelectArea("TM5")
		dbSetOrder(1)//TM5_FILIAL+TM5_NUMFIC+DTOS(TM5_DTPROG)+TM5_EXAME

		cFilTM5 := iF ( Empty(Xfilial("TM5")), Xfilial("TM5"),cCodFil)
		
		dbSeek(cFilTM5 + cFichaFun )
		While !eof() .and. cFilTM5 == TM5->TM5_FILIAL  .and. TM5->TM5_NUMFIC == cFichaFun
			If (TM5->TM5_NATEXA == "5" .and. cTipoExa == "D")//Quando exame é grava pelo MDTA280 o TM5_NATEXA é 5
				dbSelectArea("TM4")
				dbSetOrder(1)
				dbSeek(cFilTM4 + TM5->TM5_EXAME)
					If (aScan(aExames,{|x| Trim(Upper(x[1])) == TM4->TM4_EXAME}) == 0)//Verifica se o exame já não existe no array
						aAdd(aExames,{TM4->TM4_EXAME, TM4->TM4_NOMEXA,""})
					Endif
			Endif
			TM5->(dbSkip())
		End
	Endif

	If !Empty(cFuncao) .and. NGCADICBASE("TON_CODEXA","A","TON",.F.) //Exames Por Funcao
		If !lSigaMdtps .or. (lSigaMdtps .and. !Empty(cCliMdtps))
			//Verifica no Exames por funcao
			dbSelectArea("TON")
			DbSetOrder(If(lSigaMdtPS,1,3))
			dbSeek(cSeekProg)
			While !Eof() .AND. &(cLoopProg)

				If  (cTipoExa == "A" .and. !(TON->TON_TIPOEX $ "1 -6 -8 -9 -10-11-12-13-14-15-16")) .or. ;
					(cTipoExa == "M" .and. !(TON->TON_TIPOEX $ "3 -10-11-12-13-14-15-16")) .or. ;
					(cTipoExa == "R" .and. !(TON->TON_TIPOEX $ "4 -11-12-16")) .or. ;
					(cTipoExa == "D" .and. !(TON->TON_TIPOEX $ "5 -7 -8 -9 -11-14-15")) .or. ;
					(cTipoExa == "P" .and. !(TON->TON_TIPOEX $ "2 -6 -7 -8 -11-12-13-14"))

					dbSelectArea("TON")
					dbSkip()
					Loop
				Endif

				dbSelectarea("TM4")
				dbSetorder(01)
				cFilTM4 := iF ( Empty(Xfilial("TM4")), Xfilial("TM4"),cCodFil)
				If dbSeek(cFilTM4+TON->TON_CODEXA) .and. (aScan(aExames,{|x| Trim(Upper(x[1])) == TON->TON_CODEXA}) == 0)
					aAdd(aExames,{TM4->TM4_EXAME, TM4->TM4_NOMEXA,TON->TON_FAIXA})
				Endif
				dbSelectArea("TON")
				dbSkip()
			End
		Endif
	Endif

	If lExaFil //Exames Por Filial
		nIndTN9  := 1  //TN9_FILIAL+TN9_EXAME+TN9_FAIXA
						
		cSeekTN9 :=  iF ( Empty(Xfilial("TN9")), Xfilial("TN9"),cCodFil)
		cCondTN9 := "TN9->TN9_FILIAL"
		If lSigaMdtps
			nIndTN9  := 3  //TN9_FILIAL+TN9_CLIENT+TN9_LOJA+TN9_EXAME+TN9_FAIXA
			cSeekTN9 := xFilial("TN9")+cCliMdtps
			cCondTN9 := "TN9->TN9_FILIAL+TN9->TN9_CLIENT+TN9->TN9_LOJA"
		Endif
		dbSelectArea("TN9")
		dbSetOrder(nIndTN9)
		dbSeek(cSeekTN9)
		While !Eof() .And. cSeekTN9 == &(cCondTN9) .And. !Empty(TN9->TN9_TIPOEX)

			If  (cTipoExa == "A" .and. !(TN9->TN9_TIPOEX $ "1 -6 -8 -9 -10-11-12-13-14-15-16")) .or. ;
				(cTipoExa == "M" .and. !(TN9->TN9_TIPOEX $ "3 -10-11-12-13-14-15-16")) .or. ;
				(cTipoExa == "R" .and. !(TN9->TN9_TIPOEX $ "4 -11-12-16")) .or. ;
				(cTipoExa == "D" .and. !(TN9->TN9_TIPOEX $ "5 -7 -8 -9 -11-14-15")) .or. ;
				(cTipoExa == "P" .and. !(TN9->TN9_TIPOEX $ "2 -6 -7 -8 -11-12-13-14"))

				dbSelectArea("TN9")
				dbSkip()
				Loop
			Endif

			dbSelectArea("TM4")
			dbSetOrder(1)
			cFilTM4 := iF ( Empty(Xfilial("TM4")), Xfilial("TM4"),cCodFil)
	
			If dbSeek(cFilTM4+TN9->TN9_EXAME) .and. (aScan(aExames,{|x| x[1] == TN9->TN9_EXAME}) == 0)
				aAdd(aExames,{TM4->TM4_EXAME, TM4->TM4_NOMEXA,TN9->TN9_FAIXA})
			Endif
			dbSelectArea("TN9")
			dbSkip()
		End
	Endif

	If lExaSau .and. !Empty(cFichaFun)
		//Busca exames por Programa de Saude
		dbSelectArea("TMN")
		dbSetOrder(2)
		cFilTMN := If (EmptY(Filial("TMN")),xFilial("TMN"),cCodFil)
		dbSeek(cFilTMN + cFichaFun)
		While !Eof() .AND. cFilTMN+cFichaFun == TMN->TMN_FILIAL+TMN->TMN_NUMFIC

			nIndTN8  := 1 //TN8_FILIAL+TN8_CODPRO
			cSeekTN8 := If ( Empty(xFilial("TN8")),xFilial("TN8"),cCodFil) + TMN->TMN_CODPRO
			cCondTN8 := "TN8->TN8_FILIAL+TN8->TN8_CODPRO"
			If lSigaMdtps
				nIndTN8  := 4 //TN8_FILIAL+TN8_CLIENT+TN8_LOJA+TN8_CODPRO
				cSeekTN8 := xFilial("TN8") + TMN->TMN_CLIENT + TMN->TMN_LOJA + TMN->TMN_CODPRO
				cCondTN8 := "TN8->TN8_FILIAL+TN8->TN8_CLIENT+TN8->TN8_LOJA+TN8->TN8_CODPRO"
			Endif
			dbSelectArea("TN8")
			dbSetOrder(nIndTN8)
			dbSeek( cSeekTN8 )
			While !Eof() .And. cSeekTN8 == &(cCondTN8) .And.!Empty(TN8->TN8_TIPOEX)

				If  (cTipoExa == "A" .and. !(TN8->TN8_TIPOEX $ "1 -6 -8 -9 -10-11-12-13-14-15-16")) .or. ;
					(cTipoExa == "M" .and. !(TN8->TN8_TIPOEX $ "3 -10-11-12-13-14-15-16")) .or. ;
					(cTipoExa == "R" .and. !(TN8->TN8_TIPOEX $ "4 -11-12-16")) .or. ;
					(cTipoExa == "D" .and. !(TN8->TN8_TIPOEX $ "5 -7 -8 -9 -11-14-15")) .or. ;
					(cTipoExa == "P" .and. !(TN8->TN8_TIPOEX $ "2 -6 -7 -8 -11-12-13-14"))

					dbSelectArea("TN8")
					dbSkip()
					Loop
				Endif

				dbSelectArea("TM4")
				dbSetOrder(1)
				cFilTM4 := iF ( Empty(Xfilial("TM4")), Xfilial("TM4"),cCodFil)
				If dbSeek(cFilTM4+TN8->TN8_EXAME) .and. (aScan(aExames,{|x| x[1] == TN8->TN8_EXAME}) == 0)
					aAdd(aExames,{TM4->TM4_EXAME, TM4->TM4_NOMEXA,TN8->TN8_FAIXA})
				Endif
				dbSelectArea("TN8")
				dbSkip()
			End
			dbSelectArea("TMN")
			dbSkip()
		End
	Endif

Return aExames


Static Function GravaAso(cCodFil,cCodFicha,dDataExa,cCodMedic,cCodMat)

Local cExame     := "NR7"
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
TMY->TMY_DTEMISS:= dDataBase
TMY->TMY_INDPAR := "1"
TMY->TMY_CODUSU := cCodMedic	
TMY->TMY_DESCRI := "EXAME ADMISSIONAL"
TMY->TMY_NATEXA := "1"
TMY->TMY_INDEXA := "1"
MSUNLOCK("TMY")

If __lSX8
	dbSelectArea("TMY")
	RollBackSX8()
	ConfirmSX8()
Endif



dbSelectArea("TM5")
If Dbseek(cFilTM5+cCodFicha)
	While TM5->TM5_FILIAL+TM5->TM5_NUMFIC == cFilTM5+cCodFicha
		RecLock("TM5",.f.)
		TM5->TM5_NUMASO := cNumASo
		Msunlock("TM5")
		DbSkip()
	EndDO
EndIF


Return


Static Function fBuscaPCMSO(dDataExa)
Local cPCMSO := ""

DbSelectArea( "TMW" )
DbSetOrder( 1 )
DbSeek( xFilial( 'TMW' ) )
While !Eof() .And. TMW->TMW_FILIAL == Xfilial( 'TMW' )
	If dDataExa >= TMW->TMW_DTINIC .And. dDataExa <= TMW->TMW_DTFIM
		cPCMSO := TMW->TMW_PCMSO
		Exit
	Endif
	Dbskip()
End

Return(cPcmso)				



Static Function GravaTAF(cCodFil,cCodFicha,cNumMat,dDataExa,cCodMedico,aExames)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaTAF  ³ Autor ³ Analista                ³ Data ³ 16/08/19 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o Registo do ASO no TAF                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Local cVersao
Local cID_C8B
Local nx
Local aCodMedCM7
Local cCodTab27 
Local cCodExa  
Local cDesExa 
Local cFilTMY 
Local cFilTMK
Local cSaveFil := cFilAnt

cFilAnt := cCodFil

DbSelectArea("TMY")
dbSetOrder(2)
cFilTMY := If ( Empty(xFilial("TMY")),xFilial("TMY"),cCodFil)
  
DbSeek(cFilTMY+cCodFicha,.T.)

cVersao := xFunGetVer()
cId_C9V := fBuscaIDC9V(cCodFil,cNumMat)


cCodResp	:= MDTASOCoord( dDataExa ) //Busca o código do Médico Coordenador do PCMSO

cFilTMK := If(Empty(xFilial("TMK")),xFilial("TMK"),cCodFil)

cNmMed := Posicione( "TMK", 1, cFilTMK + cCodMedico, "TMK_NOMUSU" )
cNrCrmMed := SubStr( Posicione( "TMK", 1, cFilTMK + cCodMedico, "TMK_NUMENT" ), 1, 8 )
cUfCrmMed := Posicione( "TMK", 1, cFilTMK + cCodMedico, "TMK_UF" )

	//Busca da informação a ser enviada na tag <cpfResp>
cCpfResp := Posicione( "TMK", 1, cFilTMK + cCodResp, "TMK_CIC" )

	//Busca da informação a ser enviada na tag <nmResp>
cNmResp := Posicione( "TMK", 1, cFilTMK+ cCodResp, "TMK_NOMUSU" )

	//Busca da informação a ser enviada na tag <nrCRM>
cNrCrmResp := SubStr( Posicione( "TMK", 1, cFilTMK + cCodResp, "TMK_NUMENT" ), 1, 8 )

	//Busca da informação a ser enviada na tag <ufCRM>
cUfCRMResp := Posicione( "TMK", 1, cFilTMK + cCodResp, "TMK_UF" )

aCodMedCM7 := fBuscaMed(cNrCrmMed,cNmMed,cUfCrmMed,cCpfResp) 


Dbselectarea("C8B")
cID_C8B := GETSXENUM( "C8B", "C8B_ID" ) 

RecLock("C8B",.T.)
C8B_FILIAL := cCodFil
C8B_ID     := cID_C8B
C8B_VERSAO := cVersao
C8B_FUNC   := cId_C9V
C8B_DTASO  := dDataExa
C8B_RESULT := "1"
C8B_CODMED := aCodMedCM7[1][1]
C8B_CRMUF  := aCodMedCM7[1][2]
C8B_EVENTO := "I"
C8B_ATIVO  := "1"
C8B_LOGOPE := "1"
C8B_DINSIS := dDataExa
C8B_CPFRES := cCpfResp
C8B_NOMRES := cNmResp
C8B_NRCRM  := cNrCrmResp
C8B_TPEXAM := "0"
C8B_NOMEVE := "S2200"

MSUNLOCK("C8B")

If __lSX8
	dbSelectArea("C8B")
	ConfirmSX8()
Endif

DbSelectArea("C9W")
For nx := 1 to Len(aExames)
    cCodTab27 := Posicione("TM4",1,xFilial("TM4")+aExames[nx,1],"TM4_PROCRE")
	cCodExa   := Posicione("V2K",2,xFilial("V2K")+cCodTab27,"V2K_ID")
	cDesExa   := ALLTRIM(Posicione("V2K",2,xFilial("V2K")+cCodTab27,"V2K_DESCRI"))
	   
    If !Dbseek(cCodFil+cID_C8B+cVersao+Dtos(dDataExa)+cCodExa)
	   RecLock("C9W",.T.)
	   C9W_FILIAL := cCodFil
	   C9W_ID     := cID_C8B
	   C9W_VERSAO := cVersao
	   C9W_DTEXAM := dDataExa
	   C9W_DESEXM := "" //cDesExa
	   C9W_CODPRO := cCodExa
	   C9W_ORDEXA := "1"
	   C9W_INDRES := "1"
	   MSUNLOCK("C9W")
	ENDIF
Next

cFilAnt := cSaveFil

Return


Static Function fImprime(aDados)


cDesc1  := 'Log de Geração dos Asos' 
cDesc2  := ''
cDesc3  := ''
cString := 'SX1'
aOrd    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Basicas                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReturn  := { 'Zebrado',1,'Administra‡„o',1,2,1,'',1 }
NomeProg := 'LOG_ASO'
At_Prg   := 'LOG_ASO'
nLastKey := 0
nTamanho := "G"
Li       := 0
ContFl   := 1

cTit := 'Log de geração de ASOs Admissionais'
wCabec0 := 1 
wCabec1 := 'Fil  Matric  Nome                                 Ficha Med.  Cod.TAF  Data ADM   Obs.'

WnRel  :='IMP_ASO'       //-- Nome Default do relatorio em Disco.
WnRel  :=SetPrint(cString,WnRel,,cTit,cDesc1,cDesc2,cDesc3,.F.,aOrd)
//rdem := aReturn[8]

Titulo := 'Log de geração dos ASOS Admissionais ' + DtoC(MV_PAR03) + ' A '  + DtoC(MV_PAR04)

If nLastKey == 27
   Return Nil
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return Nil
Endif

RptStatus({|| IMP_REL1(aDados) })

STATIC Function IMP_REL1(aDados)

local N

SetRegua(Len(aDados))


For n := 1 to Len(aDados)
  IncRegua()
  Impr(aDados[n,2] + '    ' + aDados[n,3]+ ' ' + Substr(aDados[n,4]+space(35),1,35) + '  ' + Substr(aDados[n,5]+space(9),1,9) +'   ' + Substr(aDados[n,6]+Space(6),1,6)+'  ' +dToC(aDados[n,7 ]) + '    ' +aDados[n,1 ]+ ' ' + aDados[n,8])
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

Static Function fBuscaMed(cNrCrmMed,cNomeMed,cUfCrmMed,cCpfResp)

Local aMedico := {}
Local aArea   := GetArea()

DbSelectArea("CM7")
DbSetOrder(2)
If Dbseek(xFilial('CM7')+cNrCrmMed)
   aAdd(aMedico,{CM7->CM7_ID,CM7->CM7_NRIUF})
Else
   cUfCrmMed := Posicione("C09",1,xFilial("C09")+cUfCrmMed,"C09_ID")
   RecLock("CM7",.T.)
   CM7->CM7_FILIAL := xFilial("CM7")
   CM7->CM7_ID     := GetSxeNum("CM7","CM7_ID") // cIDCM7 // VERIFICAR ESTE ITEM COM ERRO
   CM7->CM7_CODIGO := cNrCrmMed
   CM7->CM7_NOME   := cNomeMed
   CM7->CM7_NRIOC  := cNrCrmMed
   CM7->CM7_NRIUF  := cUfCrmMed
   CM7->CM7_CPF    := cCpfResp
   MSUNLOCK("CM7")
   aAdd(aMedico,{CM7->CM7_ID,CM7->CM7_NRIUF})
   iF __lSx8
      RollBackSX8()
	  ConfirmSX8()
	ENDIF  
ENDIF   

RestArea(aArea)

Return(aMedico)

Static Function fBuscaIDC9V(cCodFil,cNumMat)

Local cCPF := Posicione("SRA",1,cCodFil+cNumMat,"RA_CIC")
Local cID  := Posicione("C9V",3,cCodFil+cCPF,"C9V_ID")

Return(cID)

User Function GeraMAQ(cMarca,lInverte)
Return .t.

User Function GeraMaqINV(cMarca)
Local aArea := GetArea()

Dbselectarea((cTRBSRA))
Dbgotop()
While !eof()
	(cTRBSRA)->RA_OK := IF(RA_OK == "  ",cMARCA,"  ")
	Dbskip()
End

RestArea(aArea)
Return .t.
