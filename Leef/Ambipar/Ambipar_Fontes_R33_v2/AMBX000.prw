#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBX000   ºAutor  ³ Experfite          º Data ³  06/26/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que permite editar parâmetros de fechamento         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBX000() 

Local cFilBkp := cFilAnt
Local cPerg   := 'AMBX000'

AjustaSX1(cPerg)

While .T.
	If Pergunte(cPerg,.T.)
		cFilAnt := mv_par01	
		GFEX000Par()
	Else
		Exit
	EndIf 
EndDo	

cFilAnt := cFilBkp

Return

Static Function GFEX000Par() 

	Local oDlg
	Local oGet
	Private dDatFin   := IIf( Empty(GetMv("MV_DATAFIN")), Ctod('')  , GetMv('MV_DATAFIN') )
	Private dDatFis   := IIf( Empty(GetMv("MV_DATAFIS")), Ctod('')  , GetMv('MV_DATAFIS') )
	Private dDatRec   := IIf( Empty(GetMv("MV_DATAREC")), Ctod('')  , GetMv('MV_DATAREC') )
	Private dUltDep   := IIf( Empty(GetMv("MV_ULTDEPR")), Ctod('')  , GetMv('MV_ULTDEPR') )
	Private dBlqMov   := IIf( Empty(GetMv("MV_DBLQMOV")), Ctod('')  , GetMv('MV_DBLQMOV') )

	DEFINE MsDialog oDlg Title "Parâmetros de Fechamento da Filial: " + cFilAnt From 0, 0 TO 175, 600 Of oDlg Pixel

	@   3,  3 Say "Dt.Financeiro"    Size 40, 7 Pixel Of oDlg
	@  15,  3 Say "Dt.Fiscal"        Size 40, 7 Pixel Of oDlg
	@  27,  3 Say "Dt.Rec.Bancária"  Size 40, 7 Pixel Of oDlg
	//@  39,  3 Say "Dt.Ult.Depreci."  Size 40, 7 Pixel Of oDlg
	@  39,  3 Say "Dt.Blq.Movto."    Size 40, 7 Pixel Of oDlg

	oGet := TGet():New(2 , 45, {|u| If(Pcount( )>0, dDatFin := u, dDatFin ) }, oDlg,  50,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"dDatFin",,,,)
	oGet:cToolTip := "Parâmetro MV_DATAFIN : " + GFEX000GTT("MV_DATAFIN")

	oGet := TGet():New(14, 45, {|u| If(Pcount( )>0, dDatFis := u, dDatFis ) }, oDlg,  50,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"dDatFis",,,,)
	oGet:cToolTip := "Parâmetro MV_DATAFIS : " + GFEX000GTT("MV_DATAFIS")

	oGet := TGet():New(26, 45, {|u| If(Pcount( )>0, dDatRec := u, dDatRec ) }, oDlg,  50,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"dDatRec",,,,)
	oGet:cToolTip := "Parâmetro MV_DATAREC : " + GFEX000GTT("MV_DATAREC")

	//oGet := TGet():New(38, 45, {|u| If(Pcount( )>0, dUltDep := u, dUltDep ) }, oDlg,  50,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"dUltDep",,,,)
	//oGet:cToolTip := "Parâmetro MV_ULTDEPR : " + GFEX000GTT("MV_ULTDEPR")

	oGet := TGet():New(38, 45, {|u| If(Pcount( )>0, dBlqMov := u, dBlqMov ) }, oDlg,  50,8,'@',,,,,,,.T.,,,{|| .T.},,,,,,,"dBlqMov",,,,)
	oGet:cToolTip := "Parâmetro MV_DBLQMOV : " + GFEX000GTT("MV_DBLQMOV")

	@ 70, 205 Button "&Salvar" Size 36, 13 Message 'Salvar Parâmetros' Pixel Action Eval({|oDlg| GFEX000SV(), oDlg:End()}, oDlg)
	@ 70, 250 Button "&Fechar" Size 36, 13 Message 'Fechar'            Pixel Action oDlg:End()

	Activate MsDialog oDlg Centered

Return

//-----------------------------------------------------

Static Function GFEX000SV()

Local cUserthiagos 	:= SubStr(Alltrim(GetMV("ZZ_ALTPAR")),1,6) //'000308'   
Local cUserLBarca	:= SubStr(Alltrim(GetMV("ZZ_ALTPAR")),8,6) //'000398'   
Local nPrzthiagos	:= Val(SubStr(Alltrim(GetMV("ZZ_DIASALT")),1,3)) //030
Local nPrzLBarca	:= Val(SubStr(Alltrim(GetMV("ZZ_DIASALT")),5,3)) //90
Local dDate			:= Date()

If __cUserID == cUserthiagos .or. __cUserID == cUserLBarca
	If __cUserID == cUserthiagos
		If (dDate - dDatFin) > nPrzthiagos
			Alert("Não é permitido retroagir o Parametro MV_DATAFIN em mais de "+Alltrim(Str(nPrzthiagos))+" dias.")
		/*
		ElseIf (dDate - dDatFis) > nPrzVilma
			Alert("Não é permitido retroagir o Parametro MV_DATAFIS em mais de "+Alltrim(Str(nPrzVilma))+" dias.")
		*/
		ElseIf (dDate - dDatRec) > nPrzthiagos			
			Alert("Não é permitido retroagir o Parametro MV_DATAREC em mais de "+Alltrim(Str(nPrzthiagos))+" dias.")
		ElseIf (dDate - dBlqMov) > nPrzthiagos
			Alert("Não é permitido retroagir o Parametro MV_DBLQMOV em mais de "+Alltrim(Str(nPrzthiagos))+" dias.")
		Else		
			PUTMV('MV_DATAFIN', dDatFin)
			PUTMV('MV_DATAFIS', dDatFis)
			PUTMV('MV_DATAREC', dDatRec)
			//PUTMV('MV_ULTDEPR', dUltDep)
			PUTMV('MV_DBLQMOV', dBlqMov)
	   EndIf
	Else
		If (dDate - dDatFin) > nPrzLBarca
			Alert("Não é permitido retroagir o Parametro MV_DATAFIN em mais de "+Alltrim(Str(nPrzLBarca))+" dias.")
		/*
		ElseIf (dDate - dDatFis) > nPrzLBarca
			Alert("Não é permitido retroagir o Parametro MV_DATAFIS em mais de "+Alltrim(Str(nPrzLBarca))+" dias.")
		*/
		ElseIf (dDate - dDatRec) > nPrzLBarca			
			Alert("Não é permitido retroagir o Parametro MV_DATAREC em mais de "+Alltrim(Str(nPrzLBarca))+" dias.")
		ElseIf (dDate - dBlqMov) > nPrzLBarca
			Alert("Não é permitido retroagir o Parametro MV_DBLQMOV em mais de "+Alltrim(Str(nPrzLBarca))+" dias.")
		Else		
			PUTMV('MV_DATAFIN', dDatFin)
			PUTMV('MV_DATAFIS', dDatFis)
			PUTMV('MV_DATAREC', dDatRec)
			PUTMV('MV_DBLQMOV', dBlqMov)
	   EndIf	
	EndIF
Else 
	Alert("Usuário sem acesso para gravar as Alterações")
	Return(.F.)
EndIf

Return

//-----------------------------------------------------

Static Function GFEX000GTT(cPar)

Return AllTrim( Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESCRIC") + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC1")   + ;
			    Posicione("SX6",1,xFilial("SX6")+cPar,"X6_DESC2"))   + ;
			    " | " + Alltrim(Posicione("SX6",1,xFilial("SX6")+cPar,"X6_VAR") )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aArea := GetArea()

PutSx1( cPerg, "01","Filial?             " ,"Filial?             " ,"Filial?             " ,"mv_ch1","C",TamSX3('D2_FILIAL')[1] ,0,0,"G","","DLB"   ,"033"   ,"N","mv_par01")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil                                       
