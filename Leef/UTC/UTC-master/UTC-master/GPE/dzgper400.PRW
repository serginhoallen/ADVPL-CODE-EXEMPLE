#INCLUDE "PROTHEUS.CH"
#include "ap5mail.ch"
#INCLUDE "GPER400.CH"
#include "topconn.ch"

user Function dzGPER400(_mail,_CC)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cString := "SRA"        // alias do arquivo principal (Base)
Local aOrd    := {STR0001,STR0002,STR0016,STR0017,STR0018,STR0019}//"Centro de Custo"###"Matricula"###"Nome"###"C.Custo + Nome"###"Filial + Dt.Base"###"Filial + Dt.Inicio"
Local cDesc1  := STR0003	//"Rela‡„o de Programa‡„o de F‚rias."
Local cDesc2  := STR0004	//"Ser  impresso de acordo com os parametros solicitados pelo"
Local cDesc3  := STR0005	//"usuario."
Local aGetArea:= getArea()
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := {STR0006,1,STR0007,2,2,1,"",1 }	//"Zebrado"###"Administra‡„o"
Private NomeProg := "GPER400"
Private aLinha   := { }
Private nLastKey := 0
Private cPerg    :=  padr("GPR400",len(SX1->X1_GRUPO)," ")
Private cIndCond
//private _nLimDta := getmv("AL_LIMPFER")
private _nLimDta := 30
Private nTipFerias := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo   := STR0008	//"RELA€O DE PROGRAMA€O DE FeRIAS"
Private AT_PRG   := "GPER400"
Private Wcabec0  := 2
private _sArqLog := "\system\prog_ferias.log"
private _sArqExc := "\system\prog_ferias.csv"
fErase(_sArqLog)
fErase(_sArqExc)

PRIVATE Wcabec4:="-------------------------------------------------------------------------------------------------------------------------------------------------------- "
PRIVATE Wcabec1:="                                                                                  DATA                      P E R I O D O         D A T A        TOTAL   "
PRIVATE Wcabec2:=" FIL   CENTRO CUSTO             MAT.     NOME DO FUNCIONARIO                     ADMISSAO                A Q U I S I T I V O    M A X I M A              "
PRIVATE Wcabec3:="-------------------------------------------------------------------------------------------------------------------------------------------------------- "

//Private Wcabec1  := STR0009	//"                                                                       DATA       DTA.BASE           P E R I O D O         DT.LIMITE    DT.LIMITE     FERIAS    FALTAS     FERIAS     FALTAS     TOTAL    1a PARCELA 13o"
_Log(Wcabec4)
_Log(Wcabec1)
//Private Wcabec2  := STR0010	//"FIL   CENTRO DE CUSTO   MATRICULA   NOME FUNCIONARIO                 ADMISSAO      FERIAS         A Q U I S I T I V O        IDEAL        MAXIMA     VENCIDAS   VENCIDAS   PROPORC.   PROPROC.   FERIAS        %%"
_Log(Wcabec2)
_Log(Wcabec3)
Private CONTFL   := 1
Private LI       := 0
Private nTamanho := "G"
_l2:=";;;;DATA;P E R I O D O;;D A T A;TOTAL"
_LogExc(_l2)
_l3:="FIL;CENTRO CUSTO;MAT;NOME DO FUNCIONARIO;ADMISSAO;A Q U I S I T I V O;;M A X I M A"
_LogExc(_l3)

/*
DATA       DTA.BASE       P E R I O D O       DT.LIMITE   DT.LIMITE     FERIAS    FALTAS    FERIAS    FALTAS   TOTAL   13o SAL.
FIL   CENTRO CUSTO   MAT.     NOME DO FUNCIONARIO              ADMISSAO     FERIAS     A Q U I S I T I V O      IDEAL       MAXIMA     VENCIDAS  VENCIDAS  PROPORC.  PROPROC.  FERIAS   PERC.    ASSINATURA DO FUNCIONARIO
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------*

***************************************************************************************************************************************************************************************************************************
01    123456789      123456   123456789012345678901234567890  99/99/9999  99/99/9999  99/99/9999  99/99/9999  99/99/9999  99/99/9999    999.9     999.9     999.9     999.9     999.9    99.99
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
1a -  P R O G R A M A C A O  D E  F E R I A S ______/______/______  A  ______/______/______  D.FER.|______|D.AB.|______|  ___________________________
2a -  P R O G R A M A C A O  D E  F E R I A S ______/______/______  A  ______/______/______  D.FER.|______|D.AB.|______|  ___________________________
3a -  P R O G R A M A C A O  D E  F E R I A S ______/______/______  A  ______/______/______  D.FER.|______|D.AB.|______|  ___________________________
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21
*/

Private Normal    := 0
Private Descanso  := 0
Private cPerFeAc  := If(cPaisLoc=="URU","S",GetMv("MV_FERPAC",,"N")) // Ferias por ano civil
Private aTabFer   := {}    			          // Tabela para calculo dos dias de ferias
Private aCodFol   := If(cPaisLoc=="BRA",ARRAY(1),{})		          // Incializada para nao ser carregada em Calc_Fer
Private nPeriodo  := 1
_sQuery := ""

_sQuery :="SELECT * FROM SRA010 SRA, SRF010 SRF"
_sQuery +=" WHERE SRA.D_E_L_E_T_ <> '*'"
_sQuery +=" AND SRF.D_E_L_E_T_ <> '*'"
_sQuery +=" AND RA_FILIAL = RF_FILIAL"
_sQuery +=" AND RA_MAT = RF_MAT"
_sQuery +=" AND RA_SITFOLH <> 'D'"
_sQuery +=" AND RA_CATFUNC IN ('H','M')"  
_sQuery +=" AND RF_STATUS = '1'"  
_sQuery +=" ORDER BY RA_FILIAL,RA_NOME"
		
tcquery _sQuery new alias _TRB1
		
_trb1 -> (dbgoTop ())
		
Do While !Eof()


		aPeriodo:={}
		CANOMES := "201606"
		aTabFer := { 12, 0, 30, 2.5 }
		
		fTab_Fer(@aTabFer)
		
		
		nDiasVenc := nDiasProp := nDiasAbono := 0
		/*
		Calc_Fer(SRF->RF_DATABAS,dDataBase,@nDiasVenc,@nDiasProp)
		If nDiasVenc > 0 .And. _trb1->RF_DFERANT > 0
		nDiasVenc	:= Max(nDiasVenc - _trb1->RF_DFERANT, 0)
		Elseif nDiasVenc == 0 .And. nDiasProp > 0 .And. _trb1->RF_DFERANT > 0
		nDiasProp   :=  Max(nDiasProp - _trb1->RF_DFERANT, 0)
		Endif
		*/
		//Alterado dia 10/06/09 -
		nDiasVenc:=_trb1->RF_DFERVAT
		nDiasProp:=_trb1->RF_DFERAAT
		//----------------------------
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo dias de ferias pela data de inicio das ferias progrmadas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


        //-----------------------------------------------------------------------------------

		nDiasVenc := nDiasProp := nDiasAbono := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo dias de ferias pela data de inicio das ferias progrmadas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDiaVen	:= 0 												//Dias de Ferias qdo efetua programacao
		nDiaPro	:= 0

		nDiasVenc := SRF->RF_DFERVAT
		nDiasProp := SRF->RF_DFERAAT

		If nDiasVenc > 0 .And. SRF->RF_DFERANT > 0
			nDiasVenc	:= Max(nDiasVenc - SRF->RF_DFERANT, 0)
		Elseif nDiasVenc == 0 .And. nDiasProp > 0 .And. SRF->RF_DFERANT > 0
			nDiasProp   :=  Max(nDiasProp - SRF->RF_DFERANT, 0)
		Endif

		If ! Empty(SRF->RF_DATAINI)
			// aPerFerias - Mnemonico tipo Publico com os Periodos de Ferias
			nDiaVen := SRF->RF_DFERVAT
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo dias de  faltas                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDFaltaV:= SRF->RF_DFALVAT
		nDFaltaP:= SRF->RF_DFALAAT
		TabFaltas(@nDFaltaV)
		TabFaltas(@nDFaltaP)
		nDFaltaP := ((nDFaltaP / 30) * nDiasProp )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem da data do inicio da programacao das ferias         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dDtIProg1 	:= SRF->RF_DATAINI
		dDtIProg2 	:= dDtIProg3 := CTOD("")
		nDiasFer1 	:= nDiasFer2 := nDiasFer3 := 0
		nDiasAbo1	:= nDiasAbo2 := nDiasAbo3 := 0
		lUnicoPer	:= .F.

		//-- Prioriza as informacoes digitadas no novos cpos de program.
		If lTemCpoProg
			dDtIProg2 := SRF->RF_DATINI2
			dDtIProg3 := SRF->RF_DATINI3
			nDiasFer1 := SRF->RF_DFEPRO1
			nDiasFer2 := SRF->RF_DFEPRO2
			nDiasFer3 := SRF->RF_DFEPRO3
			nDiasAbo1 := SRF->RF_DABPRO1
			nDiasAbo2 := SRF->RF_DABPRO2
			nDiasAbo3 := SRF->RF_DABPRO3
			lUnicoPer := If(  (nDiasFer1+nDiasAbo1) == nDiaVen , .T., lUnicoPer)
		EndIf





        //------------------------------
/*
		nDiaVen	:= 0 												//Dias de Ferias qdo efetua programacao
		nDiaPro	:= 0
		If ! Empty(_trb1->RF_DATAINI)
			Calc_Fer(_trb1->RF_DATABAS,_trb1->RF_DATAINI,@nDiaVen,@nDiaPro)
			nDiaVen := If (nDiaVen > aTabFer[3], aTabFer[3], nDiaVen)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo dias de  faltas                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDFaltaV:= _trb1->RF_DFALVAT
		nDFaltaP:= _trb1->RF_DFALAAT
		TabFaltas(@nDFaltaV)
		TabFaltas(@nDFaltaP)
		nDFaltaP := ((nDFaltaP / 30) * nDiasProp )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem da data do inicio da programacao das ferias         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dDtIProg1 	:= _trb1->RF_DATAINI
		dDtIProg2 	:= dDtIProg3 := CTOD("")
		nDiasFer1 	:= nDiasFer2 := nDiasFer3 := 0
		nDiasAbo1	:= nDiasAbo2 := nDiasAbo3 := 0
		
		
		//-- Prioriza as informacoes digitadas no novos cpos de program.
		If lTemCpoProg
			dDtIProg2 := _trb1->RF_DATINI2
			dDtIProg3 := _trb1->RF_DATINI3
			nDiasFer1 := _trb1->RF_DFEPRO1
			nDiasFer2 := _trb1->RF_DFEPRO2
			nDiasFer3 := _trb1->RF_DFEPRO3
			nDiasAbo1 := _trb1->RF_DABPRO1
			nDiasAbo2 := _trb1->RF_DABPRO2
			nDiasAbo3 := _trb1->RF_DABPRO3
		EndIf
		
		//-- Calcula dias de abono
		If _trb1->RF_TEMABPE == "S" .And.  ! Empty(_trb1->RF_DATAINI) .And. nDiasAbo1 = 0 .And. nDiasFer1 = 0
			nDiasAbo1	:=  (Min(nDiaVen-_trb1->RF_DFERANT,aTabFer[3]) - nDFaltaV ) /3
			nDiasAbo1	:= Int(nDiasAbo1)
		EndIf
*/

//--------------------------------------

			//-- Calcula dias de abono
			If SRF->RF_TEMABPE == "S" .And.  ! Empty(SRF->RF_DATAINI) .And. nDiasAbo1 = 0 .And. nDiasFer1 = 0
				nDiasAbo1	:=  (Min(nDiaVen-SRF->RF_DFERANT,nDiasDir) - nDFaltaV ) /3
				nDiasAbo1	:= Int(nDiasAbo1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se Ferias forem  gozadas em  um  unico periodo, proporcionaliza³
				//³ o abono pecuniario, se nao, utiliza o que for informado nos cam³
				//³ pos de dias de ferias e abono de cada  periodo                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf SRF->RF_TEMABPE == "S" .And. lUnicoPer
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Garantir que os dias de gozo e abono pecuniario estejam iguais ³
				//³ ao total de dias de ferias vencidas antes de fazer a proporcio-³
				//³ nalizacao dos dias de abono pecuniario em funcao das faltas no ³
				//³ periodo aquisitivo.                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   		nDiasAbo1	:= int( ( nDiaVen - nDFaltaV ) / 3 )
			EndIf
		
//---------------------------------------		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Data Inicio                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (!Empty(dDtIProg1) .Or. !Empty(dDtIProg2) .Or. !Empty(dDtIProg3)) .And. nTipFerias == 1
			dbSelectArea( "_trb1" )
			dbSkip()
		ElseIf Empty(dDtIProg1) .And. Empty(dDtIProg2) .And. Empty(dDtIProg3) .And. nTipFerias == 2
			dbSelectArea( "_trb1" )
			dbSkip()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste Ferias Programdas no Intervalo Definido			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nTipFerias == 2 .And. (dDtIProg1 < dProgDe .Or. dDtIProg1 > dProgAte) .And.;
			(dDtIProg2 < dProgDe .Or. dDtIProg2 > dProgAte) .And.;
			(dDtIProg3 < dProgDe .Or. dDtIProg3 > dProgAte)
			dbSelectArea( "_trb1" )
			dbSkip()
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Periodo Aquisitivo                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DFIMPAQUI := fCalcFimAq(stod(_trb1->RF_DATABAS))
		DPRPAQUI  := fCalcFimAq(DFIMPAQUI+1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprimir as duas linhas do funcionario na mesma pagina       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LI > 56
			LI  := 70 ; DET := ""
			IMPR(DET,"C")
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Detalhe Para o Funcionario                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If _trb1->RF_DVENPEN > 0 .And. !Empty(_trb1->RF_IVENPEN)
			DET := Space(1)+_trb1->RF_FILIAL+Space(4)+substr(_trb1->RA_CC+space(20),1,20)+Space(6)+_trb1->RA_MAT+Space(3)+left(_trb1->RA_NOME,30)+Space(2)
			DET += PadR(DtoC(_trb1->RA_ADMISSA),10)+Space(2)+PadR(DtoC(_trb1->RF_IVENPEN),10)+Space(2)
			DET += PadR(DtoC(_trb1->RF_IVENPEN),10)+Space(2)+PadR(DtoC(_trb1->RF_FVENPEN),10)+Space(2)
			DET += PadR(DtoC(_trb1->RF_FVENPEN + 30),10)+Space(2)+PadR(DtoC(DFIMPAQUI - 45) ,10)+Space(6)
			DET += Transform(_trb1->RF_DVENPEN,"999.9")+Space(5)+Transform(0,"999.9")+Space(5)
			DET += Transform(0,"999.9")+Space(5)+Transform(0,"999.9")+Space(5)
			DET += Transform(_trb1->RF_DVENPEN,"999.9")+Space(1)
			DET += "|______|"
			IMPR(DET,"C")
			DET := ""
			IMPR(DET,"C")
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprimir as duas linhas do funcionario na mesma pagina       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LI > 56
			LI  := 70 ; DET := ""
			IMPR(DET,"C")
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Detalhe Para o Funcionario                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//
		//                                                                 DATA       DTA.BASE       P E R I O D O       DT.LIMITE    TOTAL   13o SAL.
		// FIL   CENTRO CUSTO   MAT.     NOME DO FUNCIONARIO              ADMISSAO     FERIAS     A Q U I S I T I V O      IDEAL                        ASSINATURA DO FUNCIONARIO
		
		DET := Space(1)+_trb1->RF_FILIAL+Space(4)+_trb1->RA_CC+Space(5)+Space(6)+_trb1->RA_MAT+Space(3)+left(_trb1->RA_NOME,30)+Space(10) // FIL   CENTRO CUSTO   MAT.     NOME DO FUNCIONARIO
		_l1:=_trb1->RF_FILIAL+";"+_trb1->RA_CC+";"+_trb1->RA_MAT+";"+left(_trb1->RA_NOME,30)+";"
		DET += PadR(_trb1->RA_ADMISSA,10)+Space(12)                                        //DATA ADMISSAO     DTA BASE FERIAS
		_l1+=_trb1->RA_ADMISSA+";"
		DET += PadR(stod(_trb1->RF_DATABAS),10)+Space(2)+PadR(Dtoc(DFIMPAQUI),10)+Space(4) //P E R I O D O A Q U I S I T I V O
		_l1+= _trb1->RF_DATABAS+";"+Dtoc(DFIMPAQUI)+";"
//		DET += PadR((DPRPAQUI - 45) ,10)+Space(6) //DT.LIMITE IDEAL
        _ndias:=(((nDiasVenc+nDiasProp) - nDFaltaV )- _trb1->rf_dferant) - 1
		DET += PadR((DPRPAQUI - _nDias) ,10)+Space(6) //DT.LIMITE IDEAL
//		_l1+=Dtoc(DFIMPAQUI - _ndias)+";"
		_l1+=Dtoc(DPRPAQUI - _ndias)+";"
		DET += Transform((nDiasVenc+nDiasProp) - nDFaltaV - _trb1->rf_dferant,"999.9")+Space(1)
		_l1+=Transform((nDiasVenc+nDiasprop) - nDFaltaV - _trb1->rf_dferant,"999,99")
		
		
		if  ddatabase  >= ((DPRPAQUI - 30) - _nLimDta )
			_Log(DET)
			_LogExc(_l1)
			//       MSGALERT("GEREI LOG PARA " + DET)
		Endif
		
		
		If _trb1->RF_PERC13S > 0
			DET += TransForm(_trb1->RF_PERC13S,"999.99")
		Else
			DET += "|______|"
		Endif
		IMPR(DET,"C")
		DET := " "
		IMPR(DET,"C")
		//-- Programacao ferias
		For nCnt1 := 1 To nPeriodo
			dDtIniProg := If(nCnt1 == 1, dDtIProg1, If(nCnt1 == 2, dDtIProg2, dDtIProg3))
			nDiasFePro := If(nCnt1 == 1, If (nDiasFer1 = 0 , nDiaVen,nDiasFer1), If(nCnt1 == 2, nDiasFer2, nDiasFer3))
			nDiasAbono := If(nCnt1 == 1, nDiasAbo1, If(nCnt1 == 2, nDiasAbo2, nDiasAbo3))
			
			//-- Abater Dias de Abono quando  nao houver os campos de programacao com dias ou quando
			//-- existir os campos e estiver zerado.
			If nCnt1 == 1 .And. ! Empty(_trb1->RF_DATAINI) .And. ;
				(! lTemCpoProg ) .Or. ( lTemCpoProg .And. _trb1->RF_DFEPRO1 = 0  .And. _trb1->RF_DABPRO1 = 0 )
				nDiasFePro -= ( _trb1->RF_DFERANT + nDFaltaV + nDiasAbono)
			Endif
			nDiasFePro := Max(nDiasFePro, 0)
			nDiasFePro := Min(nDiasFePro,aTabFer[3])
			DET		   := Space(70)+ if(nCnt1 == 1,STR0025,if(nCnt1 == 2,STR0026,STR0027))//"1a -  P R O G R A M A C A O  D E  F E R I A S"#"2a -  P R O G R A M A C A O  D E  F E R I A S"#"3a -  P R O G R A M A C A O  D E  F E R I A S"
			//-- Periodo de gozo de ferias
			If !Empty(dDtIniProg)
				If nDiasFePro  > 0
					dDataAte	:= DtoC(dDtIniProg+nDiasFePro-1)
				ElseIf nDiaVen > 0
					dDataAte	:= DtoC(dDtIniProg+nDiaVen  -1)
				Else
					dDataAte	:= "______/______/______"
				Endif
				DET	+= PadC(DtoC(dDtIniProg),20)+STR0014+PadC(dDataAte,20)   //"  A  "
			Else
				DET        += STR0015	//"______/______/______  A  ______/______/______"
			EndIf
			If nDiasFePro > 0
				DET += Space(1)+STR0028+Space(2)+ TransForm(nDiasFePro,"999.9") + space(3)
			Else
				DET += Space(1)+STR0028+space(2)+ "|______|" //"D.Ferias
			EndIf
			If nDiasAbono > 0
				DET += space(02)+STR0029+ space(1)+ TransForm(nDiasAbono,"999.9") + Space(3)//"D.AB."
			Elseif nDiasAbono = 0 .And. _trb1->RF_TEMABPE == "S" .And. nDiasFePro = 0
				DET += space(02)+STR0029+ space(3)+ STR0030+SPACE(3)//"D.AB."
			Else
				DET += space(02)+STR0029+ space(1)+ "|______|" //"D.AB."
			Endif
			DET += Space(2)
			DET += Replicate("_", 27)
			IMPR(DET,"C")
			DET := ""
			IMPR(DET,"C")
		Next nCnt1
		
		
	
	cFiAnt   := _trb1->RA_FILIAL
	cCcAnt   := _trb1->RA_CC
	_CcAnt   := _trb1->RA_CC
	
	dbSelectArea( "_trb1" )
	dbSkip()
Enddo

_trb1 -> (dbclosearea ())

private _aArq := {}
private _aArqExc := {}
AADD(_aArq  ,"\system\prog_ferias.log")
AADD(_aArq  ,"\system\prog_ferias.csv")
pText := "arquivo contendo dados de progamação de ferias com riscos "
pText += "considerando "+Alltrim(str(_nLimDta))+" dias de verificação"
pTit  := "progamação de ferias "+Alltrim(SM0->M0_NOMECOM)
pTo	  := "rosiane.dullius@utcleaf.com.br;debora.rodrigues@utcleaf.com.br;scheila.ertel@utcleaf.com.br;fernando@cipnet.com.br;deidi.boeck@utcleaf.com.br" 
xCC   := " "

//U_dz_enmail(pText,pTit,pTo,xCC,,_aArq,)
U_SendMail (pTo, pTit, pText, _aArq)

//dz_enmail(pText,pTit,pTo,pCC,pBC,vaArq,_cFrom)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nOrdem == 5 .Or. nOrdem == 6 // Ordem por Programa‡Æo de F‚rias
	fErase(cArqNtx  + "*.*" )
EndIf

return

Static Function _Log(_sTexto)

Local _nHdl    := 0
If file (_sArqLog)
	_nHdl = fOpen(_sArqLog, 1)
Else
	_nHdl = fCreate(_sArqLog, 0)
Endif

fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
fWrite(_nHdl, _sTexto + chr (13) + chr (10))
fClose(_nHdl)

Return

Static Function _LogExc(_sTexto)

Local _nHdl    := 0
If file (_sArqExc)
	_nHdl = fOpen(_sArqExc, 1)
Else
	_nHdl = fCreate(_sArqExc, 0)
Endif

fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
fWrite(_nHdl, _sTexto + chr (13) + chr (10))
fClose(_nHdl)

Return
