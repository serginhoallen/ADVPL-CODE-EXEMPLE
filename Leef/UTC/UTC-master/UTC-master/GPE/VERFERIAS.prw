#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

User Function VERFERIAS()


Local _aAreaAnt  := U_ML_SRArea ()
Local FimPAqui    := ""
Local DFimPAqui   := ""
Local DPRPAqui    := ""
//Local cAcessaSRA  := &("{ || " + ChkRH("GPER400","SRA","2") + "}")
Local lTemCpoProg
Local dDtIProg1
Local dDtIProg2
Local dDtIProg3
Local nDiasFer1 := 0
Local nDiasFer2	:= 0
Local nDiasFer3	:= 0
Local nDiasAbo1	:= 0
Local nDiasAbo2	:= 0
Local nDiasAbo3	:= 0
Local nCnt1		:= 0
Local Lend      := .f.
nTipFerias      := 1                          //  1-Nao programadas, 2-Programadas e 3-Ambas

Private oVerde 		:= LoadBitmap( GetResources(), "BR_VERDE" )
Private oVermelho   := LoadBitmap( GetResources(), "BR_VERMELHO" )
Private oAzul 		:= LoadBitmap( GetResources(), "BR_AZUL" )
Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO" )
Private oBranco     := LoadBitmap( GetResources(), "BR_BRANCO" )
Private oPreto      := LoadBitmap( GetResources(), "BR_PRETO" )
Private aTabFer   := {}    			          // Tabela para calculo dos dias de ferias
private _nLimDta := 45

aList := {}
xMarca := .F.
xLidos=0


cFilDe     := "0000"             //  Filial De
cFilAte    := "9999"              //  Filial Ate
cCcDe      := SPACE(15)                          //  Centro de Custo De
cCcAte     := "ZZZZZZZZZZZZZZZ"                 //  Centro de Custo Ate
cMatDe     := "      "                          //  Matricula De
cMatAte    := "ZZZZZZ"                          //  Matricula Ate
cNomDe    := "AAAAAA"
cNomAte   := "ZZZZZZ"

//If DTOS(DATE()) <> getmv("DZ_GERAFER")

_cQuery := " SELECT * "
_cQuery += " FROM " + RETSQLNAME ("SRF") + " SRF, "
_cQuery +=          + RETSQLNAME ("SRA") + " SRA "
_cQuery += " WHERE SRF.D_E_L_E_T_ <> '*'"
_cQuery += " AND   SRA.D_E_L_E_T_ <> '*'"
_cQuery += " AND RF_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'"
_cQuery += " AND RA_FILIAL = RF_FILIAL"
_cQuery += " AND RA_MAT = RF_MAT"
_cQuery += " AND RA_SITFOLH NOT IN ('D','A')"
_cQuery += " AND RA_CATFUNC IN ('H','M')"
_cQuery += " ORDER BY RF_FILIAL, RF_MAT"
tcquery _cQuery new alias _trb
tcsetfield("_trb","RF_DATABAS","D")
tcsetfield("_trb","RF_DATAINI","D")

_trb -> (dbgotop ())
do while ! _trb -> (eof ())

    aPeriodo:={}
    CANOMES := "201606"
	aTabFer := { 12, 0, 30, 2.5 }

	fTab_Fer(@aTabFer)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo dos Dias de Ferias Vencidas e a Vencer               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDiasVenc := nDiasProp := nDiasAbono := 0
	
	//Alterado dia 10/06/09 -
	nDiasVenc:=_trb->RF_DFERVAT
	nDiasProp:=_trb->RF_DFERAAT
	
	//----------------------------
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo dias de ferias pela data de inicio das ferias progrmadas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDiaVen	:= 0 												//Dias de Ferias qdo efetua programacao
	nDiaPro	:= 0
	If ! Empty(_trb->RF_DATAINI)
		Calc_Fer(_trb->RF_DATABAS,_trb->RF_DATAINI,@nDiaVen,@nDiaPro)
		nDiaVen := If (nDiaVen > aTabFer[3], aTabFer[3], nDiaVen)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo dias de  faltas                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDFaltaV:= _trb->RF_DFALVAT
	nDFaltaP:= _trb->RF_DFALAAT
	TabFaltas(@nDFaltaV)
	TabFaltas(@nDFaltaP)
	nDFaltaP := ((nDFaltaP / 30) * nDiasProp )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem da data do inicio da programacao das ferias         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDtIProg1 	:= _trb->RF_DATAINI
	dDtIProg2 	:= dDtIProg3 := CTOD("")
	nDiasFer1 	:= nDiasFer2 := nDiasFer3 := 0
	nDiasAbo1	:= nDiasAbo2 := nDiasAbo3 := 0
	
	
	//-- Prioriza as informacoes digitadas no novos cpos de program.
	If lTemCpoProg
		dDtIProg2 := _trb->RF_DATINI2
		dDtIProg3 := _trb->RF_DATINI3
		nDiasFer1 := _trb->RF_DFEPRO1
		nDiasFer2 := _trb->RF_DFEPRO2
		nDiasFer3 := _trb->RF_DFEPRO3
		nDiasAbo1 := _trb->RF_DABPRO1
		nDiasAbo2 := _trb->RF_DABPRO2
		nDiasAbo3 := _trb->RF_DABPRO3
	EndIf
	
	//-- Calcula dias de abono
	If _trb->RF_TEMABPE == "S" .And.  ! Empty(_trb->RF_DATAINI) .And. nDiasAbo1 = 0 .And. nDiasFer1 = 0
		nDiasAbo1	:=  (Min(nDiaVen-_trb->RF_DFERANT,aTabFer[3]) - nDFaltaV ) /3
		nDiasAbo1	:= Int(nDiasAbo1)
	EndIf
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Data Inicio                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(dDtIProg1) .Or. !Empty(dDtIProg2) .Or. !Empty(dDtIProg3)) .And. nTipFerias == 1
		dbSkip()
		Loop
	ElseIf Empty(dDtIProg1) .And. Empty(dDtIProg2) .And. Empty(dDtIProg3) .And. nTipFerias == 2
		dbSkip()
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Ferias Programdas no Intervalo Definido			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipFerias == 2 .And. (dDtIProg1 < dProgDe .Or. dDtIProg1 > dProgAte) .And.;
		(dDtIProg2 < dProgDe .Or. dDtIProg2 > dProgAte) .And.;
		(dDtIProg3 < dProgDe .Or. dDtIProg3 > dProgAte)
		dbSkip()
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Periodo Aquisitivo                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DFIMPAQUI := fCalcFimAq(_trb->RF_DATABAS)
	DPRPAQUI  := fCalcFimAq(DFIMPAQUI+1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Detalhe Para o Funcionario                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/*
	DET := Space(1)+SRF->RF_FILIAL+Space(4)+substr(SRA->RA_CC+Space(20),1,20)+Space(6)+SRA->RA_MAT+Space(3)+left(SRA->RA_NOME,30)+Space(2)
	DET += PadR(DtoC(SRA->RA_ADMISSA),10)+Space(2)+PadR(DtoC(SRF->RF_DATABAS),10)+Space(2)
	DET += PadR(DtoC(SRF->RF_DATABAS),10)+Space(2)+PadR(DtoC(DFIMPAQUI),10)+Space(2)
	DET += PadR(DtoC(DFIMPAQUI + 30),10)+Space(2)+PadR(DtoC(DPRPAQUI - 45) ,10)+Space(6)
	DET += Transform(nDiasVenc,"999.9")+Space(5)+Transform(nDFaltaV,"999.9")+Space(5)
	DET += Transform(nDiasProp,"999.9")+Space(5)+Transform(nDFaltaP,"999.9")+Space(5)
	DET += Transform(SRF->RF_DFERANT,"999.9")+Space(5)
	DET += Transform(nDiasVenc + nDiasProp - nDFaltaV - nDFaltaP - srf->rf_dferant,"999.9")+Space(1)
	*/
	
	_xCC  :=POSICIONE("SRA",1,_trb->rf_filial+_trb->RF_MAT,"RA_CC")
	_xNome:=POSICIONE("SRA",1,_trb->rf_filial+_trb->RF_MAT,"RA_NOME")
	_xAdm :=POSICIONE("SRA",1,_trb->rf_filial+_trb->RF_MAT,"RA_ADMISSA")
	_SitFolh:=POSICIONE("SRA",1,_trb->rf_filial+_trb->RF_MAT,"RA_SITFOLH")

	xMarca   := .F.
	
	iF (nDiasVenc + nDiasProp - nDFaltaV - nDFaltaP - _trb->rf_dferant) >= 45 .AND. _Sitfolh <> "F"                       //15
		
		If substr(dtos(DPRPAQUI - 45),1,6) <= substr(dtos(ddatabase),1,6)
			
			//		if  ddatabase  >= ((DPRPAQUI - 45) - _nLimDta )
			
			Aadd(aList, {_trb->RF_FILIAL    			 ,; 					//01
			_xCC		    	      ,;						//02
			_trb->RF_MAT  			  ,;						//03
			_xNome                    ,;						//04
			_xAdm                     ,;						//05
			DtoC(_trb->RF_DATABAS)	  ,;						//06
			DtoC(_trb->RF_DATABAS)+"-"+DtoC(DFIMPAQUI) ,;		//07
			DtoC(DFIMPAQUI + 30)			 ,;						//08
			DtoC(DPRPAQUI - 45)              ,;						//09
			Transform(nDiasVenc,"999.9")     ,;                     //10
			Transform(nDFaltaV,"999.9")      ,;                       //11
			Transform(nDiasProp,"999.9")     ,;                     //12
			Transform(nDFaltaP,"999.9")		 ,;                     //13
			Transform(_trb->RF_DFERANT,"999.9") ,;                   //14
			Transform(nDiasVenc + nDiasProp - nDFaltaV - nDFaltaP - _trb->rf_dferant,"999.9")})                        //15
			
		Endif
		
	Endif
	
	Dbselectarea("_trb")
	Dbskip()
	Loop
Enddo


If Len(aList) = 0
//	Msgstop("Nao existem Informacoes Referente a Ferias Vencidas para exibir, tecle Enter para Continuar.")
	Return
Endif


Private oDlg

Private aSize       := MsAdvSize()
Private oList
//Private oVerde 		:= LoadBitmap( GetResources(), "BR_VERDE" )
//Private oVermelho   := LoadBitmap( GetResources(), "BR_VERMELHO" )
//Private oAzul 		:= LoadBitmap( GetResources(), "BR_AZUL" )
//Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO" )


//FIL   CENTRO CUSTO               MAT.     NOME DO FUNCIONARIO              ADMISSAO     FERIAS     A Q U I S I T I V O      IDEAL       MAXIMA      VENCIDAS  VENCIDAS  PROPORC.  PROPORC.  FERIAS   PERC.       FUNCIONARIO

Define MsDialog oDlgM From 000,000 To 550,1110 Title "Funcionarios com 45 Dias de Ferias e Data Limite ate " + mesextenso(ddatabase) + "/"+alltrim(str(year(ddatabase))) Of oMainWnd Pixel
@ 005,005 Say "" Size 190,10 Of oDlgM Pixel
@ 015,005 ListBox oList Fields Header 'Filial','C.Custo','Matricula','Nome','Admissao','Data Base','Periodo Aquisitivo','Data Ideal','Data Maxima','Dias Vencidas','Faltas Vencidas','Dias Propor','Faltas Propor','Dias Antec','Saldo';
Size 045,250 Pixel Of oDlgM On dblClick( aList := SQtd(oList:nAt,aList), oList:Refresh())
oList:SetArray(aList)
oList:bLine:={|| { aList[oList:nAt,01], aList[oList:nAt,02], aList[oList:nAt,03], aList[oList:nAt,04],aList[oList:nAt,05],aList[oList:nAt,06],aList[oList:nAt,07],aList[oList:nAt,08],aList[oList:nAt,09],aList[oList:nAt,10],aList[oList:nAt,11],aList[oList:nAt,12],aList[oList:nAt,13],aList[oList:nAt,14],aList[oList:nAt,15]}}
oList:align:=3
oList:Refresh()

//@ 255,300 Say "Duplo clique = marca/desmarca " + Str(xlidos,10)

oBtn := tButton():New(255,480,'Sair'            ,oDlgM,{|| oDlgM:End()}                ,45,15,,,,.T.)

Activate MsDialog oDlgM Centered

//putmv("DZ_GERAFER",DTOS(DATE()))

U_ML_SRArea (_aAreaAnt)


//Endif

Return
