#include "PROTHEUS.CH"     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³BOL005b   ºAutor  ³Microsiga           º Data ³  27/05/08   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³  Impressao boleto Bradesco.                                º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function BOL005B()      
***********************
local j, i

// Define as perguntas no SX1

aRegistros:={}
cPerg   :="BOL005"
AADD(aRegistros,{cPerg,"01","Prefixo             ?"," "," ","mv_ch1","C",03,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AADD(aRegistros,{cPerg,"02","Do titulo           ?"," "," ","mv_ch2","C",06,0,0,"G"," ","mv_par02"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AADD(aRegistros,{cPerg,"03","Ate titulo          ?"," "," ","mv_ch3","C",06,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AADD(aRegistros,{cPerg,"04","% de Juros ao Mês   ?"," "," ","mv_ch4","N",14,2,0,"G"," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AADD(aRegistros,{cPerg,"05","Nº Bordero          ?"," "," ","mv_ch5","C",06,0,0,"G"," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AADD(aRegistros,{cPerg,"06","Filtra por          ?"," "," ","mv_ch6","N",01,0,0,"C"," ","mv_par06","Numero"," "," "," "," ","Bordero"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
AADD(aRegistros,{cPerg,"07","Segunda Mensagem    ?"," "," ","mv_ch7","C",50,0,0,"G"," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

For i:=1 to Len(aRegistros)
    If !dbSeek(cPerg+aRegistros[i,2])
        RecLock("SX1",.T.)
        For j:=1 to FCount()
            If j <= Len(aRegistros[i])
                FieldPut(j,aRegistros[i,j])
            Endif
        Next
        MsUnlock()
    Endif
Next

If !Pergunte(cPerg,.T.)
	Return
EndIf

U_BOL005BA(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07, .t.)

Return

User Function BOL005BA(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,_RetPrint,oPrn)
*****************************************************************************************************

local _i
Local oPrn
Local cNFAtu	:=""
Local lContinua:=.T.
Local nValMin	:=SuperGetMV("VD_VLMINBL",.F.,100)
Local j
Local cEmailFin:=AllTrim(SuperGetMV("VDBOL005EM",.F.,"/C/D/"))

Local aDadosTit       := {}
Local aCodBarras      := {}

Private nRetencao	:= 0
Private nCBColuna  := GETMV("PV_BOL_CLN",,2)
Private nCBLargura := GETMV("PV_BOL_LRG",,0.028)
Private nCBAltura  := GETMV("PV_BOL_ATR",,1)


aComp:={}//array com os titulos de NCC de compemsação realizados para os boletos a serem impressos.
SetPrvt("AAC,ACRA,CNOMEREL,CFILE,CSAVSCR1,CSAVCUR1")
SetPrvt("CSAVROW1,CSAVCOL1,CSAVCOR1,ANOTA,CALIAS,CSAVSCR3")
SetPrvt("MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,CCOLOR")
SetPrvt("CTELA,AFILE,CSAVSCR,I,CSAVCOR,NOPCFILE")
SetPrvt("NOPCA,NTREGS,NMULT,NANT,NATU,NCNT")
SetPrvt("NTOTPORCEN,CSAV20,CSAV7,NDIA,CBARRA,CLINHA,cBarraImp,cBarraFim")
SetPrvt("NDIGITO,CCAMPO,NCONT,NVAL,instr1,instr2,cBarraImp4,X,NOSSONUM")

Private nLastKey     := 0
Private cPerguntas   := .F.
Private oFont, cCode
Private cBarraFim

nAjustaA	:= 2130// 2130
nAjustaB	:= 1050 // 990
nAjustaC	:= -50 // 190

cBarraImp 	:= space(50)
nHeight		:= 15
lBold		:= .F.
lUnderLine	:= .F.
lPixel		:= .T.
lPrint		:=.F.
nSedex 		:= 1
MsgInstr01	:= " "
MsgInstr02	:= " "
MsgInstr03	:= " "
MsgInstr04	:= " "
cBcoAgCtb	:= " "
cSubCta	:= ""
_PAR01	:= MV_PAR01
_PAR02	:= MV_PAR02
_PAR03	:= MV_PAR03
_PAR04	:= MV_PAR04
_PAR05	:= MV_PAR05
_PAR06	:= MV_PAR06
_PAR07	:= MV_PAR07
aDadosBanco := {}

oFont1 := TFont():New( "Times New Roman",,08,,.t.,,,,,.f. )
oFont2 := TFont():New( "Times New Roman",,10,,.t.,,,,,.f. )
oFont3 := TFont():New( "Times New Roman",,12,,.t.,,,,,.f. )
oFont4 := TFont():New( "Times New Roman",,14,,.t.,,,,,.f. )
oFont5 := TFont():New( "Times New Roman",,16,,.t.,,,,,.f. )

oFont6 := TFont():New( "HAETTENSCHWEILLER",,10,,.t.,,,,,.f. )

oFont8 := TFont():New( "Free 3 of 9" ,,44,,.t.,,,,,.f. )
oFont10:= TFont():New( "Free 3 of 9" ,,38,,.t.,,,,,.f. )

oFont11:= TFont():New( "Courier New" ,,10,,.t.,,,,,.f. )
oFont12:= TFont():New( "Courier New" ,,11,,.t.,,,,,.f. )
oFont13:= TFont():New( "Arial"       ,,06,,.f.,,,,,.f. )
oFont14:= TFont():New( "Courier New"   ,,09,,.T.,,,,,.f. )
oFont15:= TFont():New( "Arial"         ,,10,,.t.,,,,,.f. )
oFont16:= TFont():New( "Arial"         ,,10,,.f.,,,,,.f. )
oFont17:= TFont():New( "Arial"         ,,11,,.f.,,,,,.f. )
oFont18:= TFont():New( "Arial"         ,,09,,.T.,,,,,.f. )
oFont19:= TFont():New( "Arial"         ,,22,,.t.,,,,,.f. )
oFont20:= TFont():New( "Arial Black"   ,,16,,.f.,,,,,.f. )
oFont21:= TFont():New( "Arial"         ,,14,,.f.,,,,,.f. )
oFont22:= TFont():New( "Arial"         ,,11,,.t.,,,,,.f. )
oFont23:= TFont():New( "Arial Black"   ,,15.7,,.t.,,,,,.f. )
_BANCO := "237"

oPrn := TMSPrinter():New("Impressao Boleto")

oPrn:SetPage(8) // Legal 8 1/2 x 14 in
oPrn:SetPortrait()

If _RetPrint
	oPrn:Setup()
EndIf

cCodCed 	:= " "
_cPedOld 	:= " "
cContaCed	:= "080589"
cCarteira	:= "02"
  
cSet := Set(_SET_DATEFORMAT)
Set(_SET_DATEFORMAT,"dd/mm/yyyy")

// PESQUISA POR NÚMERO DE TITULO
if mv_par06 == 1
	dbSelectArea("SE1")
	SE1->(dbSetOrder(1))   // prefixo+numero
	SE1->(dbgotop())
	SE1->(dbSeek(xFilial("SE1")+mv_par01+mv_par02,.T.))

	While !Eof() .And. SE1->E1_FILIAL == xFilial("SE1") .And.;
		SE1->E1_PREFIXO == mv_par01 .and. SE1->E1_NUM <= mv_par03
		
			If(SE1->E1_SALDO=0 .AND. (SE1->E1_NUMBOR=='' .or. Empty(SE1->E1_NUMBOR))) // Se o boleto foi pago por outra forma de pagamento

				If(SE1->E1_PARCELA=='' .OR. EMPTY(SE1->E1_PARCELA))
					Aviso("Impressão de boleto","O boleto já foi quitado por outra forma de pagamento, não é possivel gerá-lo novamente."+CHR(13)+CHR(10)+CHR(13)+CHR(10)+" TÝtulo: "+SE1->E1_NUM,{"Ok"})
				Else
					Aviso("Impressão de boleto","O boleto já foi quitado por outra forma de pagamento, não é possivel gerá-lo novamente."+CHR(13)+CHR(10)+CHR(13)+CHR(10)+" TÝtulo: "+SE1->E1_NUM+" Parcela: "+SE1->E1_PARCELA,{"Ok"})
				endIf
				dbSkip()
				LOOP

			EndIf

		cBcoAgCtb	:= "2370367080589     " 
		cCodCedBol	:= "0367/80589-0"
		cSubCta		:= "010"

		dbSelectArea("SA6")
		dbSetOrder(1)
		dbseek(xFilial("SA6")+cBcoAgCtb)

		cProtest	:= SA6->A6_PROTEST
		nRetencao	:= SA6->A6_RETENCA

       	If cNFAtu<>SE1->E1_NUM
         	lContinua	:=U_VDBolMin()   /// verifica boleto minimo
         	cNFAtu		:=SE1->E1_NUM
		Endif
		
		If !lContinua
			
			CPara  := cEmailFin //"financeiro2@vedamotors.com.br"
			cMsg   := "Titulo : "+SE1->E1_NUM+"-"+SE1->E1_PARCELA+" com valor menor que R$ 100,00. Cliente: "+AllTrim(SE1->E1_CLIENTE)+" "+AllTrim(SE1->E1_LOJA)+" - "+AllTrim(SE1->E1_NOMCLI)+"."
	
			u_VDEnvMail(cMsg,'Titulo : '+SE1->E1_NUM,cPara,,)
		
			dbSelectArea("SE1")
			dbSkip()
			Loop

		Endif

		dbSelectArea("SEE")
		dbSetOrder(1)
		dbGoTop()
		dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta)

		cCodced		:= subs(SEE->EE_CODEMP,1,7)

		lImpdnovo := .f.


		/*
		If SE1->E1_IMPRESS == "S" .AND. !EMPTY(SE1->E1_NUMBCO)
			If Funname()=="VED315"
				bImpress:=.T.
			Else
				bImpress := msgyesno("Imprimir novamente o titulo "+SE1->E1_NUM+" "+SE1->E1_PARCELA+" ?","Aviso de Impressao")
			EndIf
			if bImpress == .f.
				dbSelectArea("SE1")
				dbSkip()
				Loop
			else
				lImpdnovo := .t.
				nossonum := SUBSTR(Alltrim(SE1->E1_NUMBCO),1,11)
			endif
		ELSE
			dbSelectArea("SEE")
			dbSetOrder(1)
			If dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta)

				RecLock("SEE",.F.)

	            // Verifica nosso numero valido.
				//_cNNumMax	:= U_VERIFNNUM(cBcoAgCtb,cSubCta,cCodCed)
				nossonum  	:= StrZero((1 + Val(subs(SEE->EE_FAXATU,1,11))),11)

	            // Andre - 28/11/2014 - Para nao deixar cair o sistema mais abaixo no codigo
					if empty(nossonum)
						alert("Não foi gerado o NOSSONUMERO, não é possivel continuar! Verifique o cadastro do cliente.")
						MsUnLock("SEE")
						RETURN(.f.)
					endif

				// CASO NOSSONUMERO FOR MENOR QUE A FAIXA ATUAL APLICA O MAX
				//If nossonum <= subs(_cNNumMax,1,11)
				//	nossonum	:= soma1(subs(_cNNumMax,1,11))
				//EndIf

				If subs(Alltrim(nossonum),1,11) > Alltrim(SUBSTR(SEE->EE_FAXFIM,1,11))
					Alert ("O nosso numero esta acima da faixa permitida, SERA ABORTADO, favor rever a faixa")
					Exit
				Else
					SEE->EE_FAXATU := NOSSONUM
				Endif

				// 14/12/15 - alterado para esse ponto para garantir a gravacao do nosso numero
				// antes de imprimir e liberar para outro boleto, para evitar a questao de varias
				// filiais estarem usando a mesma conta do banco
				IF EMPTY(SE1->E1_NUMBCO)
					RecLock("SE1",.F.)
						SE1->E1_NUMBCO := NOSSONUM//+DVN
					MsUnlock("SE1")
				ENDIF

				MsUnLock("SEE")
			EndIf

		Endif
		*/




		// GRAVA PORTADOR, SITUAÇÃO E BORDERÔ
		// GRAVA TABELA SEA
		IF EMPTY(SE1->E1_PORTADOR)
			dbSelectArea("SC5")
			dbSetOrder(1) // NUM
			IF dbSeek(XFILIAL("SC5")+SE1->E1_PEDIDO)
				// Pega Agência e Conta dos Parâmetros de Banco
				// - poderia pegar do cadastro de banco (risco de duplicidade de cadastro)
				dbSelectArea("SEE")
				dbSetOrder(1) // CODIGO
				dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta)
				// PROCESSA APENAS TÝTULOS DO BANCO CAD. NO PEDIDO.
				_banco := subs(cBcoAgCtb,1,3) //MRB 05/08/13
				BOL005BORD()
			ELSE
				dbSelectArea("SE1")
				dbSkip()
				Loop
			ENDIF
		ENDIF

		If SE1->E1_TIPO == "IR-"
			dbSelectArea("SE1")
			dbSkip()
			Loop
		Endif

		If SE1->E1_PORTADO <> "237"
			dbSelectArea("SE1")
			dbSkip()
			Loop
		Endif

		// Ajusta data vencimento real com o numero de dias da retencao.
		IF nRetencao > 0
			RecLock("SE1",.F.)
			dBase	:=	DataValida(SE1->E1_VENCTO,.T.)
			For j:=1 To nRetencao
				dBase := DataValida(dBase+1,.T.)
			Next j
			SE1->E1_VENCREA := dBase
			MsUnlock("SE1")
		EndIF

		///
		aDadosBanco  := {;
	   		SEE->EE_CODIGO,;                     // [1] Numero do Banco
	   		SubStr(AllTrim(SA6->A6_NOME),1,15),; // [2] Nome do Banco
	   		SubStr(SEE->EE_AGENCIA,1,4),;        // [3] Agência
	   		SubStr(SA6->A6_NUMCON,1,6),;         // [4] Conta Corrente
	   		SubStr(SA6->A6_DVCTA,1,1),;          // [5] Dígito da conta corrente
	   		SubStr(SEE->EE_CODCART,1,3),;        // [6] Carteira
	   		SubStr(SEE->EE_DVAGE,1,1);           // [7] Digito da Agencia
	   	}

		// atualiza campos nas faturas
		xRECNO    := SE1->(RECNO())
		PREFANT   := SE1->E1_PREFIXO
		NUMANT    := SE1->E1_NUM
		TIPOANT   := SE1->E1_TIPO
		CLIANT    := SE1->E1_CLIENTE
		LOJANT    := SE1->E1_LOJA

		// ----------------------------------------------------------------------------------

		MsgInstr01	:= se1->e1_instr1
		nVlrDesc	:= (SE1->E1_SALDO * (SE1->E1_DESCFIN / 30))/100
		MsgInstr03	:= " " //"CONCEDER DESCONTO DE R$"+ALLTRIM(transform(nVlrDesc, "@E 999,999.99"))+" AO DIA ATÉ A DATA DO VENCIMENTO."

		MsgInstr02	:= _par07
		MsgInstr04	:= _par04
		MsgInstr05	:= ""
		aComp:={}
		// ----------------------------------------------------------------------------------
		cPicVal:=PesqPict("SE5","E5_VALOR")
        nTamPre:=TamSx3("E5_PREFIXO")[1]
        nTamNum:=TamSx3("E5_NUMERO")[1]
        nTamPar:=TamSx3("E5_PARCELA")[1]
        nTamTip:=TamSx3("E5_TIPO")[1]
        nTamLoj:=TamSx3("E5_LOJA")[1]
			DbSelectArea("SE5")
			DbSetOrder(7)//Filial+Prefixo+Num+Parcela+Tipo+CLIENTE+LOJA
			DbGotop()
			cChavE5:=xFilial("SE5")+;
					SE1->E1_PREFIXO+;
					SE1->E1_NUM+;
					SE1->E1_PARCELA+;
					SE1->E1_TIPO+;
					SE1->E1_CLIENTE+;
					SE1->E1_LOJA
			IF DbSeek(cChavE5)
				While !SE5->(Eof()) .and. (cChavE5==SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA)
				    IF SE5->E5_MOTBX==PADR('CMP', LEN(SE5->E5_MOTBX)) .AND. SE5->E5_RECPAG==PADR('R',LEN(SE5->E5_RECPAG)) .and. Substr(SE5->E5_DOCUMEN,Len(Alltrim(SE5->E5_DOCUMEN))-nTamLoj-nTamTip+1,nTamTip)==Padr("NCC",nTamTip)
						AADD(aComp,{SE5->E5_DOCUMEN, SE5->E5_VALOR,Substr(SE5->E5_DOCUMEN,nTamPre+1,9),SE5->E5_FILIAL,SE5->E5_PREFIXO,SE5->E5_NUMERO,SE5->E5_PARCELA,SE5->E5_TIPO,SE5->E5_CLIFOR,SE5->E5_LOJA})
					ENDIF
				SE5->(DBSKIP())
				ENDDO
			ENDIF
        nValAb:=0
        cNccs:=""
		For _i:=1 to Len(aComp)
			nValAb+=aComp[_i,2]

			if !( Alltrim(aComp[_i,3]) $ cNccs )
				cNccs+=IIF(LEN(cNccs)>0,",","")+Alltrim(aComp[_i,3])
			endif
		Next _i
		if nValab > 0
			nValab := (SE1->E1_VALOR - SE1->E1_SALDO)
			MsgInstr05:="Abatimento de R$ "+Alltrim(transform(nValAb,cPicVal))+"  Ref NF Devolução "+cNccs
		Endif

		// ----------------------------------------------------------------------------------


		SA1->(dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,.f.))
		cNome := SA1->A1_NOME

		njuros := 0
//		njuros := (MsgInstr04/30)/100
//		njuros := Round(SE1->E1_VALOR * njuros,2)
		njuros := ALLTRIM(transf(SE1->E1_VALJUR,"@E 999,999.99"))

		nDiaMes		:= ""
		nDataBase	:= ""
		nFatorVen	:= ""
		nDiaMes		:=(Strzero(day(SE1->E1_VENCTO),2)+Strzero(month(SE1->E1_VENCTO),2)) // busca dia e mes para codigo de barra
		nDiaMesAno	:=(Strzero(day(SE1->E1_VENCTO),2)+Strzero(month(SE1->E1_VENCTO),2)+subs(Strzero(year(SE1->E1_VENCTO),4),3,2))

		nDataBase 	:= iif(SE1->E1_vencrea < cToD("22/02/2025"), cToD("07/10/1997"), cToD("29/05/2022"))
		nFatorVen	:= SE1->E1_VENCTO - nDataBase // acha a diferenca em dias para o fator de vencimento
		//nFatorVen	:= SE1->E1_vencTO - nDataBase // acha a diferenca em dias para o fator de vencimento

		nDia:=Str((SE1->E1_VENCTO - CTOD("01/01/"+Subs(STR(YEAR(SE1->E1_VENCTO),5),4,2)))+1,3)+Subs(STR(YEAR(SE1->E1_VENCTO),5),5,1)
		cLinha		:=""

		// APENAS CARTEIRA 18-019 (_par08==2)
		// 01-03  03  BANCO
		// 04-04  01  MOEDA
		// 05-05  01  RESTO MODULO 11
		// 06-09  04  FATORVEN
		// 10-17  08  SALDO
		// 18-19  02  SALDO (centavos)
		// 20-23  04  AGENCIA
		// 24-25  02  CARTEIRA
		// 26-36  11  NOSSONUM (sem dígito verificador)
		// 37-43  07  CONTA DO CEDENTE (SEM O DIGITO)
		// 44-44  01  ZERO

		
    	//cBarra:=/*SE1->E1_PORTADO*/'237'+;
    	//	If(SE1->E1_MOEDA==1,'9','0')+;
    	//	strzero(nFatorVen,4)+;
		//	SUBS(STRZERO(SE1->E1_SALDO,16,2),6,08)+;
		//	SUBS(STRZERO(SE1->E1_SALDO,16,2),15,2)+;
		//	"0367"+cCarteira+NOSSONUM+cContaCed+'0'
		//DVN := " "

		//DVN := CDigitoNosso()
		//DVN := BradeDigV("02 ",NOSSONUM)



		//CDigitoChave()
		

		//BOLLINDIG() //Calcula Linha de Digitacao

		nVlrAbat := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",1,,SE1->E1_CLIENTE,SE1->E1_LOJA)
		If !Empty(SE1->E1_NUMBCO) // Reimpressao

			cNroDoc := RTrim(SE1->E1_NUMBCO)	
	
		Else
			cNroDoc	:= RTrim(u_CNABNSN(aDadosBanco[1])) //StrZero(Val(SE1->E1_NUM),10)	// primeira vez
		EndIf

		//Monta codigo de barras
	    aCodBarras := GetCodBarr(;
	    	Subs(aDadosBanco[1],1,3) + '9'  ,;     // Banco
			Subs(aDadosBanco[3],1,4) ,;            // Agencia
			aDadosBanco[4] ,;                      // Conta
			aDadosBanco[5] ,;                      // Digito da Conta
			aDadosBanco[6] ,;                      // Carteira
			AllTrim(SE1->E1_NUM)+AllTrim(SE1->E1_PARCELA) ,; // Documento
			(SE1->E1_SALDO-nVlrAbat) ,;                 // Valor do Titulo
			SE1->E1_VENCTO ,;                      // Vencimento
			SEE->EE_CODEMP ,;                      // Convenio
			cNroDoc ,;                             // Sequencial
			Iif(SE1->E1_DECRESC > 0,.T.,.F.) ,;    // Se tem desconto
			SE1->E1_PARCELA	,;                     // Parcela
			aDadosBanco[3] ;                       // Agencia Completa
		)

		aDadosTit := {;
			AllTrim(SE1->E1_NUM)+"/"+AllTrim(SE1->E1_PARCELA) ,;  // [1] Número do título
			SE1->E1_EMISSAO ,;                               // [2] Data da emissão do título
			dDataBase ,;                                // [3] Data da emissão do boleto
			SE1->E1_VENCTO ,;                                // [4] Data do vencimento
			(SE1->E1_SALDO - nVlrAbat) ,;                    // [5] Valor do título
			aCodBarras[3] ,;                            // [6] Nosso número (Ver fórmula para calculo)
			SE1->E1_PREFIXO ,;                               // [7] Prefixo da NF
			SE1->E1_TIPO ;                                   // [8] Tipo do Titulo
		}

		dbSelectArea("SEE")
		dbSetOrder(1)
		dbgotop()
		dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta)

		cMsgProte	:= "O TITULO SERA PROTESTADO NO "+SA6->A6_PROTEST+"� DIA UTIL APOS O VENCIMENTO."

		oPrn:StartPage()

		//******************************************
		//  MONTA RECIBO DE ENTREGA    +560
		//******************************************

		// Monta linhas horizontais
		oPrn:Line(2220-nAjustaA, 0050, 2220-nAjustaA, 2380) // 2180

		oPrn:Line(2290-nAjustaA, 0050, 2291-nAjustaA, 2380)
		oPrn:Line(2360-nAjustaA, 0050, 2361-nAjustaA, 2380)
		oPrn:Line(2430-nAjustaA, 0050, 2431-nAjustaA, 2380)
		oPrn:Line(2500-nAjustaA, 0050, 2501-nAjustaA, 2380)
		oPrn:Line(2845-nAjustaA, 0050, 2846-nAjustaA, 2380)

		oPrn:Line(3050-nAjustaA, 0050, 3050-nAjustaA, 2380)

		oPrn:Line(3050-nAjustaA+160, 0000, 3050-nAjustaA+160, 2600)

		oPrn:Line(2570-nAjustaA, 1720, 2571-nAjustaA, 2380)
		oPrn:Line(2640-nAjustaA, 1720, 2641-nAjustaA, 2380)
		oPrn:Line(2710-nAjustaA, 1720, 2711-nAjustaA, 2380)
		oPrn:Line(2780-nAjustaA, 1720, 2781-nAjustaA, 2380)

		// Monta linha verticais
		oPrn:Line(2135-nAjustaA, 0560, 2215-nAjustaA, 0561) // 2020,,2100
		oPrn:Line(2135-nAjustaA, 0561, 2215-nAjustaA, 0562)
		oPrn:Line(2135-nAjustaA, 0563, 2215-nAjustaA, 0564)
		oPrn:Line(2135-nAjustaA, 0740, 2215-nAjustaA, 0741)
		oPrn:Line(2135-nAjustaA, 0741, 2215-nAjustaA, 0742)
		oPrn:Line(2135-nAjustaA, 0743, 2215-nAjustaA, 0744)

		oPrn:Line(2220-nAjustaA, 1720, 2845-nAjustaA, 1721) // 2100

		oPrn:Line(2360-nAjustaA, 0500, 2501-nAjustaA, 0501)
		oPrn:Line(2360-nAjustaA, 0900, 2501-nAjustaA, 0901)
		oPrn:Line(2360-nAjustaA, 1100, 2431-nAjustaA, 1101)
		oPrn:Line(2360-nAjustaA, 1400, 2501-nAjustaA, 1401)
		oPrn:Line(2430-nAjustaA, 0700, 2501-nAjustaA, 0701)

		cBitMap		:= "\logo\logobra.bmp"
		//                  lin   col                lar alt
		oPrn:SayBitmap( 2149-nAjustaA, 0050,cBitMap,300,070 )
		oPrn:Say( 2150-nAjustaA, 0580, "237-2"                  ,oFont21,100) // 2035
		//oPrn:Say( 2155-nAjustaA, 0800, cLinha                   ,oFont21,100) // 2040   17
		oPrn:Say( 2155-nAjustaA, 0800, aCodBarras[2]                   ,oFont21,100) // 2040   17

		oPrn:Say( 2225-nAjustaA, 0070, "Local de Pagamento "    ,oFont13,100  ) // 2110 (+115)
		oPrn:Say( 2225-nAjustaA, 1730, "Vencimento "            ,oFont13,100  )
		oPrn:Say( 2250-nAjustaA, 0090, "PAGAVEL PREFERENCIALMENTE NAS AGENCIAS BRADESCO.",oFont22,100  )   //Beneficiário
		oPrn:Say( 2250-nAjustaA, 1900, DTOC(SE1->E1_VENCTO)     ,oFont22,100  )   //Vencimento do Titulo

		oPrn:Say( 2295-nAjustaA, 0070, "Beneficiario "               ,oFont13,100  )
		oPrn:Say( 2295-nAjustaA, 1730, "Codigo Beneficiario "        ,oFont13,100  )
		oPrn:Say( 2320-nAjustaA, 0090, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Beneficiário
		oPrn:Say( 2320-nAjustaA, 1830, cCodCedBol ,oFont12,100)

		oPrn:Say( 2365-nAjustaA, 0070, "Data Documento "        ,oFont13,100  )
		oPrn:Say( 2365-nAjustaA, 0510, "Nº. Documento "         ,oFont13,100  )
		oPrn:Say( 2365-nAjustaA, 0910, "Especie Doc. "          ,oFont13,100  )
		oPrn:Say( 2365-nAjustaA, 1110, "Aceite "                ,oFont13,100  )
		oPrn:Say( 2365-nAjustaA, 1410, "Data do Processamento " ,oFont13,100  )
		oPrn:Say( 2365-nAjustaA, 1730, "Nosso Numero "          ,oFont13,100  )

		oPrn:Say( 2390-nAjustaA, 0090, DTOC(SE1->E1_EMISSAO)       , oFont12,100  )
		oPrn:Say( 2390-nAjustaA, 0540, SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA , oFont12,100  )
		oPrn:Say( 2390-nAjustaA, 0970, "DM"                     , oFont12,100  )
		oPrn:Say( 2390-nAjustaA, 1230, "Nao"                    , oFont12,100  )
		oPrn:Say( 2390-nAjustaA, 1440, DTOC(DDATABASE)          , oFont12,100  )

		/*If SE1->E1_MSFIL # '01'
			oPrn:Say( 2390-nAjustaA, 1830, cCarteira+"/"+NOSSONUM+"-"+DVN  , oFont12,100  )
		Else
			oPrn:Say( 2390-nAjustaA, 1830, cCarteira+"/"+NOSSONUM+"-"+DVN  , oFont12,100  )
		EndIf*/
		If SE1->E1_MSFIL # '01'
			oPrn:Say( 2390-nAjustaA, 1830, aDadosTit[6]  , oFont12,100  )
		Else
			oPrn:Say( 2390-nAjustaA, 1830, aDadosTit[6]  , oFont12,100  )
		EndIf
	

		oPrn:Say( 2435-nAjustaA, 0070, "Uso do Banco "          ,oFont13,100  )
		oPrn:Say( 2435-nAjustaA, 0510, "Carteira "			   ,oFont13,100  )
		oPrn:Say( 2435-nAjustaA, 0710, "Especie "               ,oFont13,100  )
		oPrn:Say( 2435-nAjustaA, 0910, "Quantidade "            ,oFont13,100  )
		oPrn:Say( 2435-nAjustaA, 1410, "Valor "                 ,oFont13,100  )
		oPrn:Say( 2435-nAjustaA, 1730, "Valor do Documento "    ,oFont13,100  )

		oPrn:Say( 2460-nAjustaA, 0550, cCarteira, oFont12,100  )   //Carteira
		oPrn:Say( 2460-nAjustaA, 0770, "R$"                     , oFont12,100  )
		oPrn:Say( 2460-nAjustaA, 2042, TRANSF(SE1->E1_VALOR,"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário

		oPrn:Say( 2505-nAjustaA, 0070, "Instruções "            ,oFont13,100  )
		oPrn:Say( 2505-nAjustaA, 1730, "(-) Desconto/Abatimento "          ,oFont13,100  )
		oPrn:Say( 2530-nAjustaA, 0090, se1->e1_hist             ,oFont18,100  )
		If SE1->E1_SALDO # SE1->E1_VALOR
			oPrn:Say( 2530-nAjustaA, 2042, TRANSF((SE1->E1_VALOR - SE1->E1_SALDO),"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário
		EndIf
//		oPrn:Say( 2610-nAjustaA, 0240, MsgInstr02               ,oFont18,100  )
//		oPrn:Say( 2645-nAjustaA, 0240, MsgInstr03               ,oFont18,100  )
//		oPrn:Say( 2695-nAjustaA, 0240, MsgInstr04               ,oFont18,100  )
		oPrn:Say( 2570-nAjustaA, 0090, "N�O DISPENSAR JUROS DE MORA" ,oFont18,100  )
		oPrn:Say( 2610-nAjustaA, 0090, " " ,oFont18,100  )
		oPrn:Say( 2680-nAjustaA, 0090, "COBRAR JUROS DE MORA DE R$ "+njuros+" AO DIA." ,oFont18,100  )
		//oPrn:Say( 2740-nAjustaA, 0090, MsgInstr03               ,oFont18,100  )
		//oPrn:Say( 2800-nAjustaA, 0090, MsgInstr05               ,oFont18,100  )
		oPrn:Say( 2740-nAjustaA, 0090, "MULTA DE " + Alltrim(Transform(Round(SE1->E1_VALOR*0.02,2),"@E 999,999.99")) + " APOS O VENCIMENTO "               ,oFont18,100  )
		oPrn:Say( 2800-nAjustaA, 0090, "SUJEITO A PROTESTO APOS 7 DIAS CORRIDOS DO VENCIMENTO"               ,oFont18,100  )

		oPrn:Say( 2575-nAjustaA, 1730, "(-) Outras deducoes "   ,oFont13,100  )
		oPrn:Say( 2645-nAjustaA, 1730, "(+) Mora/Multa/Juros "  ,oFont13,100  )
		oPrn:Say( 2715-nAjustaA, 1730, "(+) Outros Acrecimos "  ,oFont13,100  )
		oPrn:Say( 2785-nAjustaA, 1730, "(=) Valor Cobrado "     ,oFont13,100  )
		If SE1->E1_SALDO # SE1->E1_VALOR
			oPrn:Say( 2795-nAjustaA, 1975, TRANSF(SE1->E1_SALDO,"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário
		EndIf

		oPrn:Say( 2850-nAjustaA, 0070, "Pagador"                 ,oFont13,100  )
		oPrn:Say( 2890-nAjustaA, 0090, ALLTRIM(SE1->E1_CLIENTE) + " - " + ALLTRIM(cNome)+"  CNPJ/CPF:"+transform(SA1->A1_CGC,"@R 99.999.999/9999-99") , oFont12,100  )

		IF  Empty(SA1->A1_ENDCOB)
			oPrn:Say( 2930-nAjustaA, 0090, ALLTRIM(SA1->A1_END)+", "+SA1->A1_NUM, oFont12,100)
			oPrn:Say( 2970-nAjustaA, 0090, TRANSFORM(SA1->A1_CEP,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRRO)+" - "+ALLTRIM(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont12,100  )
		ELSE
			oPrn:Say( 2930-nAjustaA, 0090, ALLTRIM(SA1->A1_ENDCOB), oFont12,100)
			oPrn:Say( 2970-nAjustaA, 0090, TRANSFORM(SA1->A1_CEPC,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRROC)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont12,100  )
		ENDIF

		oPrn:Say( 3010-nAjustaA, 0070, "Data/Assinatura"                 ,oFont13,100  )
		oPrn:Say( 3010-nAjustaA, 1860, SE1->E1_VEND1,oFont18,100  )

		oPrn:Say( 2850-nAjustaA, 1900, "Recibo de Entrega"    ,oFont3,100  )


		//******************************************
		//  MONTA RECIBO DO Pagador -970
		//******************************************

		// Monta linhas horizontais
		oPrn:Line(2220-nAjustaB, 0050, 2220-nAjustaB, 2380) // 2180

		oPrn:Line(2290-nAjustaB, 0050, 2291-nAjustaB, 2380)
		oPrn:Line(2360-nAjustaB, 0050, 2361-nAjustaB, 2380)
		oPrn:Line(2430-nAjustaB, 0050, 2431-nAjustaB, 2380)
		oPrn:Line(2500-nAjustaB, 0050, 2501-nAjustaB, 2380)
		oPrn:Line(2845-nAjustaB, 0050, 2846-nAjustaB, 2380)

		oPrn:Line(3050-nAjustaB, 0050, 3050-nAjustaB, 2380)
		oPrn:Line(3050-nAjustaB+60, 0000, 3050-nAjustaB+060, 2600)

		oPrn:Line(2570-nAjustaB, 1720, 2571-nAjustaB, 2380)
		oPrn:Line(2640-nAjustaB, 1720, 2641-nAjustaB, 2380)
		oPrn:Line(2710-nAjustaB, 1720, 2711-nAjustaB, 2380)
		oPrn:Line(2780-nAjustaB, 1720, 2781-nAjustaB, 2380)

		// Monta linha verticais
		oPrn:Line(2135-nAjustaB, 0560, 2215-nAjustaB, 0561) // 2020,,2100
		oPrn:Line(2135-nAjustaB, 0561, 2215-nAjustaB, 0562)
		oPrn:Line(2135-nAjustaB, 0563, 2215-nAjustaB, 0564)
		oPrn:Line(2135-nAjustaB, 0740, 2215-nAjustaB, 0741)
		oPrn:Line(2135-nAjustaB, 0741, 2215-nAjustaB, 0742)
		oPrn:Line(2135-nAjustaB, 0743, 2215-nAjustaB, 0744)

		oPrn:Line(2220-nAjustaB, 1720, 2845-nAjustaB, 1721) // 2100

		oPrn:Line(2360-nAjustaB, 0500, 2501-nAjustaB, 0501)
		oPrn:Line(2360-nAjustaB, 0900, 2501-nAjustaB, 0901)
		oPrn:Line(2360-nAjustaB, 1100, 2431-nAjustaB, 1101)
		oPrn:Line(2360-nAjustaB, 1400, 2501-nAjustaB, 1401)
		oPrn:Line(2430-nAjustaB, 0700, 2501-nAjustaB, 0701)

		cBitMap		:= "\logo\logobra.bmp"
		//                  lin   col                lar alt
		oPrn:SayBitmap( 2149-nAjustaB, 0050,cBitMap,300,070 )
		oPrn:Say( 2150-nAjustaB, 0580, "237-2"                  ,oFont21,100) // 2035
		//oPrn:Say( 2155-nAjustaB, 0800, cLinha                   ,oFont21,100) // 2040   17
		oPrn:Say( 2155-nAjustaB, 0800, aCodBarras[2]                   ,oFont21,100) // 2040   17

		oPrn:Say( 2225-nAjustaB, 0070, "Local de Pagamento "    ,oFont13,100  ) // 2110 (+115)
		oPrn:Say( 2225-nAjustaB, 1730, "Vencimento "            ,oFont13,100  )
		oPrn:Say( 2250-nAjustaB, 0090, "PAGAVEL PREFERENCIALMENTE NAS AGENCIAS BRADESCO.",oFont22,100  )   //Beneficiário
		oPrn:Say( 2250-nAjustaB, 1900, DTOC(SE1->E1_VENCTO)     ,oFont15,100  )   //Vencimento do Titulo

		oPrn:Say( 2295-nAjustaB, 0070, "Beneficiario "               ,oFont13,100  )
		oPrn:Say( 2295-nAjustaB, 1730, "Codigo Beneficiario "        ,oFont13,100  )
		oPrn:Say( 2320-nAjustaB, 0090, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Beneficiário
		oPrn:Say( 2320-nAjustaB, 1830, cCodCedBol ,oFont12,100)

		oPrn:Say( 2365-nAjustaB, 0070, "Data Documento "        ,oFont13,100  )
		oPrn:Say( 2365-nAjustaB, 0510, "Nº. Documento "         ,oFont13,100  )
		oPrn:Say( 2365-nAjustaB, 0910, "Especie Doc. "          ,oFont13,100  )
		oPrn:Say( 2365-nAjustaB, 1110, "Aceite "                ,oFont13,100  )
		oPrn:Say( 2365-nAjustaB, 1410, "Data do Processamento " ,oFont13,100  )
		oPrn:Say( 2365-nAjustaB, 1730, "Nosso Numero "          ,oFont13,100  )

		oPrn:Say( 2390-nAjustaB, 0090, DTOC(SE1->E1_EMISSAO)       , oFont12,100  )
		oPrn:Say( 2390-nAjustaB, 0540, SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA , oFont12,100  )
		oPrn:Say( 2390-nAjustaB, 0970, "DM"                     , oFont12,100  )
		oPrn:Say( 2390-nAjustaB, 1230, "Nao"                    , oFont12,100  )
		oPrn:Say( 2390-nAjustaB, 1440, DTOC(DDATABASE)          , oFont12,100  )
		If SE1->E1_MSFIL # '01'
			oPrn:Say( 2390-nAjustaB, 1830, aDadosTit[6]  , oFont12,100  )
		Else
//			oPrn:Say( 2390-nAjustaB, 1970, NOSSONUM+"-"+DVN         , oFont12,100  )
			oPrn:Say( 2390-nAjustaB, 1830, aDadosTit[6] , oFont12,100  )
		EndIf

		oPrn:Say( 2435-nAjustaB, 0070, "Uso do Banco "          ,oFont13,100  )
		oPrn:Say( 2435-nAjustaB, 0510, "Carteira "			   ,oFont13,100  )
		oPrn:Say( 2435-nAjustaB, 0710, "Especie "               ,oFont13,100  )
		oPrn:Say( 2435-nAjustaB, 0910, "Quantidade "            ,oFont13,100  )
		oPrn:Say( 2435-nAjustaB, 1410, "Valor "                 ,oFont13,100  )
		oPrn:Say( 2435-nAjustaB, 1730, "Valor do Documento "    ,oFont13,100  )

		If SE1->E1_MSFIL # '01' // Filial Guaramirim
			oPrn:Say( 2460-nAjustaB, 0550, cCarteira, oFont12,100  )   //Carteira
		Else
			oPrn:Say( 2460-nAjustaB, 0550, cCarteira, oFont12,100  )   //Carteira
//			oPrn:Say( 2460-nAjustaB, 0560, "18-043"                 , oFont12,100  )   //Carteira
		End

		oPrn:Say( 2460-nAjustaB, 0770, "R$"                     , oFont12,100  )
		oPrn:Say( 2460-nAjustaB, 2042, TRANSF(SE1->E1_VALOR,"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário

		oPrn:Say( 2505-nAjustaB, 0070, "Instrucoes "            ,oFont13,100  )
		oPrn:Say( 2505-nAjustaB, 1730, "(-) Desconto/Abatimento "          ,oFont13,100  )
		oPrn:Say( 2530-nAjustaB, 0090, se1->e1_hist             ,oFont18,100  )
		If SE1->E1_SALDO # SE1->E1_VALOR
			oPrn:Say( 2530-nAjustaB, 2042, TRANSF((SE1->E1_VALOR - SE1->E1_SALDO),"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário
		EndIf
//		oPrn:Say( 2610-nAjustaB, 0240, MsgInstr02               ,oFont18,100  )
//		oPrn:Say( 2645-nAjustaB, 0240, MsgInstr03               ,oFont18,100  )
//		oPrn:Say( 2695-nAjustaB, 0240, MsgInstr04               ,oFont18,100  )
		oPrn:Say( 2570-nAjustaB, 0090, "NAO DISPENSAR JUROS DE MORA" ,oFont18,100  )
		oPrn:Say( 2610-nAjustaB, 0090, " " ,oFont18,100  )
		oPrn:Say( 2680-nAjustaB, 0090, "COBRAR JUROS DE MORA DE R$ "+njuros+" AO DIA." ,oFont18,100  )
		oPrn:Say( 2740-nAjustaB, 0090, "MULTA DE " + Alltrim(Transform(Round(SE1->E1_VALOR*0.02,2),"@E 999,999.99")) + " APOS O VENCIMENTO "                  ,oFont18,100  )
		oPrn:Say( 2800-nAjustaB, 0090, "SUJEITO A PROTESTO APOS 7 DIAS CORRIDOS DO VENCIMENTO"                ,oFont18,100  )

		oPrn:Say( 2575-nAjustaB, 1730, "(-) Outras deducoes "   ,oFont13,100  )
		oPrn:Say( 2645-nAjustaB, 1730, "(+) Mora/Multa/Juros "  ,oFont13,100  )
		oPrn:Say( 2715-nAjustaB, 1730, "(+) Outros Acrecimos "  ,oFont13,100  )
		oPrn:Say( 2785-nAjustaB, 1730, "(=) Valor Cobrado "     ,oFont13,100  )
		If SE1->E1_SALDO # SE1->E1_VALOR
			oPrn:Say( 2795-nAjustaB, 1975, TRANSF(SE1->E1_SALDO,"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário
		EndIf


		oPrn:Say( 2850-nAjustaB, 0070, "Pagador"                 ,oFont13,100  )
		oPrn:Say( 2890-nAjustaB, 0090, ALLTRIM(SE1->E1_CLIENTE) + " - " + ALLTRIM(cNome)+"  CNPJ/CPF:"+transform(SA1->A1_CGC,"@R 99.999.999/9999-99") , oFont12,100  )

		IF  Empty(SA1->A1_ENDCOB)
			oPrn:Say( 2930-nAjustaB, 0090, ALLTRIM(SA1->A1_END)+", "+SA1->A1_NUM, oFont12,100)
			oPrn:Say( 2970-nAjustaB, 0090, TRANSFORM(SA1->A1_CEP,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRRO)+" - "+ALLTRIM(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont12,100  )
		ELSE
			oPrn:Say( 2930-nAjustaB, 0090, ALLTRIM(SA1->A1_ENDCOB), oFont12,100)
			oPrn:Say( 2970-nAjustaB, 0090, TRANSFORM(SA1->A1_CEPC,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRROC)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont12,100  )
		ENDIF

		oPrn:Say( 3010-nAjustaB, 0070, "Beneficiario"                 ,oFont13,100  )
		oPrn:Say( 3010-nAjustaB, 0200, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Beneficiário

		oPrn:Say( 3000-nAjustaB, 1750, "Autenticação Mecanica"   ,oFont13,100  ) // 1730
		oPrn:Say( 2850-nAjustaB, 1900, "Recibo do Pagador"    ,oFont3,100  )


		//******************************************
		//  MONTA FICHA COMPENSAÇÃO    +560
		//******************************************

		// Monta linhas horizontais
		oPrn:Line(2220+nAjustaC, 0050, 2220+nAjustaC, 2380) // 2180

		oPrn:Line(2290+nAjustaC, 0050, 2291+nAjustaC, 2380)
		oPrn:Line(2360+nAjustaC, 0050, 2361+nAjustaC, 2380)
		oPrn:Line(2430+nAjustaC, 0050, 2431+nAjustaC, 2380)
		oPrn:Line(2500+nAjustaC, 0050, 2501+nAjustaC, 2380)
		oPrn:Line(2845+nAjustaC, 0050, 2846+nAjustaC, 2380)

		oPrn:Line(3050+nAjustaC, 0050, 3050+nAjustaC, 2380)

		oPrn:Line(2570+nAjustaC, 1720, 2571+nAjustaC, 2380)
		oPrn:Line(2640+nAjustaC, 1720, 2641+nAjustaC, 2380)
		oPrn:Line(2710+nAjustaC, 1720, 2711+nAjustaC, 2380)
		oPrn:Line(2780+nAjustaC, 1720, 2781+nAjustaC, 2380)

		// Monta linha verticais
		oPrn:Line(2135+nAjustaC, 0560, 2215+nAjustaC, 0561) // 2020,,2100
		oPrn:Line(2135+nAjustaC, 0561, 2215+nAjustaC, 0562)
		oPrn:Line(2135+nAjustaC, 0563, 2215+nAjustaC, 0564)
		oPrn:Line(2135+nAjustaC, 0740, 2215+nAjustaC, 0741)
		oPrn:Line(2135+nAjustaC, 0741, 2215+nAjustaC, 0742)
		oPrn:Line(2135+nAjustaC, 0743, 2215+nAjustaC, 0744)

		oPrn:Line(2220+nAjustaC, 1720, 2845+nAjustaC, 1721) // 2100

		oPrn:Line(2360+nAjustaC, 0500, 2501+nAjustaC, 0501)
		oPrn:Line(2360+nAjustaC, 0900, 2501+nAjustaC, 0901)
		oPrn:Line(2360+nAjustaC, 1100, 2431+nAjustaC, 1101)
		oPrn:Line(2360+nAjustaC, 1400, 2501+nAjustaC, 1401)
		oPrn:Line(2430+nAjustaC, 0700, 2501+nAjustaC, 0701)

//		oPrn:Say( 2150+nAjustaC, 0050, "BANCO DO BRASIL",oFont21,100)
		cBitMap		:= "\logo\logobra.bmp"
		//                 lin   col                lar alt
		oPrn:SayBitmap( 2149+nAjustaC, 0050,cBitMap,300,070 )
		oPrn:Say( 2150+nAjustaC, 0580, "237-2"                  ,oFont21,100) // 2035
		//oPrn:Say( 2155+nAjustaC, 0800, cLinha                   ,oFont21,100) // 2040   17
		oPrn:Say( 2155+nAjustaC, 0800, aCodBarras[2]                   ,oFont21,100) // 2040   17

		oPrn:Say( 2225+nAjustaC, 0070, "Local de Pagamento "    ,oFont13,100  ) // 2110 (+115)
		oPrn:Say( 2225+nAjustaC, 1730, "Vencimento "            ,oFont13,100  )
		oPrn:Say( 2250+nAjustaC, 0090, "PAGAVEL PREFERENCIALMENTE NAS AGENCIAS BRADESCO.",oFont22,100  )   //Beneficiário
		oPrn:Say( 2250+nAjustaC, 1900, DTOC(SE1->E1_VENCTO)     ,oFont15,100  )   //Vencimento do Titulo

		oPrn:Say( 2295+nAjustaC, 0070, "Beneficiario "               ,oFont13,100  )
		oPrn:Say( 2295+nAjustaC, 1730, "Codigo Beneficiário "        ,oFont13,100  )
		oPrn:Say( 2320+nAjustaC, 0090, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Beneficiário

		oPrn:Say( 2320+nAjustaC, 1830, cCodCedBol ,oFont12,100)

		oPrn:Say( 2365+nAjustaC, 0070, "Data Documento "        ,oFont13,100  )
		oPrn:Say( 2365+nAjustaC, 0510, "Nº. Documento "         ,oFont13,100  )
		oPrn:Say( 2365+nAjustaC, 0910, "Especie Doc. "          ,oFont13,100  )
		oPrn:Say( 2365+nAjustaC, 1110, "Aceite "                ,oFont13,100  )
		oPrn:Say( 2365+nAjustaC, 1410, "Data do Processamento " ,oFont13,100  )
		oPrn:Say( 2365+nAjustaC, 1730, "Nosso Numero "          ,oFont13,100  )

		oPrn:Say( 2390+nAjustaC, 0090, DTOC(SE1->E1_EMISSAO)       , oFont12,100  )
		oPrn:Say( 2390+nAjustaC, 0540, SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA , oFont12,100  )
		oPrn:Say( 2390+nAjustaC, 0970, "DM"                     , oFont12,100  )
		oPrn:Say( 2390+nAjustaC, 1230, "Nao"                    , oFont12,100  )
		oPrn:Say( 2390+nAjustaC, 1440, DTOC(DDATABASE)          , oFont12,100  )
		If SE1->E1_MSFIL # '01'
			oPrn:Say( 2390+nAjustaC, 1830, aDadosTit[6]  , oFont12,100  )
		Else
			oPrn:Say( 2390+nAjustaC, 1830, aDadosTit[6]  , oFont12,100  )
//			oPrn:Say( 2390+nAjustaC, 1970, NOSSONUM+"-"+DVN         , oFont12,100  )
		EndIf

		oPrn:Say( 2435+nAjustaC, 0070, "Uso do Banco "          ,oFont13,100  )
		oPrn:Say( 2435+nAjustaC, 0510, "Carteira "			   ,oFont13,100  )
		oPrn:Say( 2435+nAjustaC, 0710, "Especie "               ,oFont13,100  )
		oPrn:Say( 2435+nAjustaC, 0910, "Quantidade "            ,oFont13,100  )
		oPrn:Say( 2435+nAjustaC, 1410, "Valor "                 ,oFont13,100  )
		oPrn:Say( 2435+nAjustaC, 1730, "Valor do Documento "    ,oFont13,100  )

		If SE1->E1_MSFIL # '01' // Filial Guaramirim
			oPrn:Say( 2460+nAjustaC, 0550, cCarteira, oFont12,100  )   //Carteira
		Else
			oPrn:Say( 2460+nAjustaC, 0550, cCarteira, oFont12,100  )   //Carteira
//			oPrn:Say( 2460+nAjustaC, 0560, "18-043"                 , oFont12,100  )   //Carteira
		End

		oPrn:Say( 2460+nAjustaC, 0770, "R$"                     , oFont12,100  )
		oPrn:Say( 2460+nAjustaC, 2042, TRANSF(SE1->E1_VALOR,"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário

		oPrn:Say( 2505+nAjustaC, 0070, "Instrucoes "            ,oFont13,100  )
		oPrn:Say( 2505+nAjustaC, 1730, "(-) Desconto/Abatimento "          ,oFont13,100  )
		oPrn:Say( 2530+nAjustaC, 0090, se1->e1_hist             ,oFont18,100  )
		If SE1->E1_SALDO # SE1->E1_VALOR
			oPrn:Say( 2530+nAjustaC, 2042, TRANSF((SE1->E1_VALOR - SE1->E1_SALDO),"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário
		EndIf
//		oPrn:Say( 2610+nAjustaC, 0240, MsgInstr02               ,oFont18,100  )
//		oPrn:Say( 2645+nAjustaC, 0240, MsgInstr03               ,oFont18,100  )
//		oPrn:Say( 2695+nAjustaC, 0240, MsgInstr04               ,oFont18,100  )
		oPrn:Say( 2570+nAjustaC, 0090, "NAO DISPENSAR JUROS DE MORA" ,oFont18,100  )
		oPrn:Say( 2610+nAjustaC, 0090, " " ,oFont18,100  )
		oPrn:Say( 2680+nAjustaC, 0090, "COBRAR JUROS DE MORA DE R$ "+njuros+" AO DIA." ,oFont18,100  )
		oPrn:Say( 2740+nAjustaC, 0090,  "MULTA DE " + Alltrim(Transform(Round(SE1->E1_VALOR*0.02,2),"@E 999,999.99")) + " APOS O VENCIMENTO "                  ,oFont18,100  )
		oPrn:Say( 2800+nAjustaC, 0090, "SUJEITO A PROTESTO APOS 7 DIAS CORRIDOS DO VENCIMENTO"                ,oFont18,100  )

		oPrn:Say( 2575+nAjustaC, 1730, "(-) Outras deduções "   ,oFont13,100  )
		oPrn:Say( 2645+nAjustaC, 1730, "(+) Mora/Multa/Juros "  ,oFont13,100  )
		oPrn:Say( 2715+nAjustaC, 1730, "(+) Outros Acrecimos "  ,oFont13,100  )
		oPrn:Say( 2785+nAjustaC, 1730, "(=) Valor Cobrado "     ,oFont13,100  )
		If SE1->E1_SALDO # SE1->E1_VALOR
			oPrn:Say( 2795+nAjustaC, 1975, TRANSF(SE1->E1_SALDO,"@E 999,999.99") , oFont12,100  )   //Codigo do Beneficiário
		EndIf

		oPrn:Say( 2850+nAjustaC, 0070, "Pagador"                 ,oFont13,100  )
		oPrn:Say( 2890+nAjustaC, 0090, ALLTRIM(SE1->E1_CLIENTE) + " - " + ALLTRIM(cNome)+"  CNPJ/CPF:"+transform(SA1->A1_CGC,"@R 99.999.999/9999-99")  , oFont12,100  )

		IF  Empty(SA1->A1_ENDCOB)
			oPrn:Say( 2930+nAjustaC, 0090, ALLTRIM(SA1->A1_END)+", "+SA1->A1_NUM, oFont12,100)
			oPrn:Say( 2970+nAjustaC, 0090, TRANSFORM(SA1->A1_CEP,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRRO)+" - "+ALLTRIM(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont12,100  )
		ELSE
			oPrn:Say( 2930+nAjustaC, 0090, ALLTRIM(SA1->A1_ENDCOB), oFont12,100)
			oPrn:Say( 2970+nAjustaC, 0090, TRANSFORM(SA1->A1_CEPC,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRROC)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont12,100  )
		ENDIF

		oPrn:Say( 3010+nAjustaC, 0070, "Pagador/Avalista"                 ,oFont13,100  )

		oPrn:Say( 3070+nAjustaC, 1600, "Autenticação Mecanica"   ,oFont13,100  ) // 1730
		oPrn:Say( 3070+nAjustaC, 1860, "Ficha de Compensacao"    ,oFont3,100  )

		/*
		±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
		±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
		±±³Fun‡…o    ³MSBAR       ³ Autor ³ ALEX SANDRO VALARIO ³ Data ³  06/99   ³±±
		±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
		±±³Descri‡…o ³ Imprime codigo de barras                                   ³±±
		±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
		±±³Parametros³ 01 cTypeBar String com o tipo do codigo de barras          ³±±
		±±³          ³ 				"EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"    ³±±
		±±³          ³ 				"INT25","MAT25,"IND25","CODABAR","CODE3_9"    ³±±
		±±³          ³ 02 nRow		Numero da Linha em centimentros               ³±±
		±±³          ³ 03 nCol		Numero da coluna em centimentros  		      ³±±
		±±³          ³ 04 cCode		String com o conteudo do codigo               ³±±
		±±³          ³ 05 oPr		Obejcto Printer                               ³±±
		±±³          ³ 06 lcheck	Se calcula o digito de controle               ³±±
		±±³          ³ 07 Cor 		Numero  da Cor, utilize a "common.ch"         ³±±
		±±³          ³ 08 lHort		Se imprime na Horizontal                      ³±±
		±±³          ³ 09 nWidth	Numero do Tamanho da barra em centimetros     ³±±
		±±³          ³ 10 nHeigth	Numero da Altura da barra em milimetros       ³±±
		±±³          ³ 11 lBanner	Se imprime o linha em baixo do codigo         ³±±
		±±³          ³ 12 cFont		String com o tipo de fonte                    ³±±
		±±³          ³ 13 cMode		String com o modo do codigo de barras CODE128 ³±±
		±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
		±±³ Uso      ³ ImpressÆo de etiquetas c¢digo de Barras para HP e Laser    ³±±
		±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
		±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
		ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
		*/
		MSBAR("INT25",26.0 , 1.0,alltrim(aCodBarras[1]),oPrn,.f.,NIL,.T.,0.0295,1.3,NIL,NIL,NIL,LPRINT) //28.0

		//oPrn:FWMSBAR("INT25" /*cTypeBar*/,;
		//65/*nRow1*/ ,;
		//nCBColuna/*nCol*/,;
		//aCodBarras[1]/*cCode*/,;
		//oPrn/*oPrint*/,;
		//.F./*lCheck*/,;
		///*Color*/,;
		//.T./*lHorz*/,;
		//nCBLargura/*nWidth*/,;
		//nCBAltura/*nHeigth*/,;
		//.F./*lBanner*/,;
		//"Arial"/*cFont*/,;
		//NIL/*cMode*/,;
		//.F./*lPrint*/,;
		//1/*nPFWidth*/,;
		//1/*nPFHeigth*/,;
		//.F./*lCmtr2Pix*/)
		
		cNumBco := aCodBarras[3]


		oPrn:EndPage()


		//TODO: atualizar para banco itaú
		If Empty(AllTrim(SE1->E1_NUMBCO)) // Somente atualiza faixa se não for reimpressão de boleto
			DbSelectArea("SEE")
			RecLock("SEE",.F.)
			If !(RTrim(SEE->EE_CODIGO) $ "237/341") // A função CNABNSN já se encarrega de atualizar o campo o campo EE_FAXATU
				SEE->EE_FAXATU := StrZero(Val(SEE->EE_FAXATU) + 1,10)
			EndIf
			DbUnlock()
		EndIf


		//  GRAVACAO DO NOSSO NUMERO NO SE1 E NO SEE
		If SE1->E1_IMPRESS <> "S"
			RecLock("SE1",.F.)
				SE1->E1_IMPRESS := "S"
			MsUnlock()
		ENDIF
/*
		RecLock("SE1",.F.)
	
		//SE1->E1_NUMBCO := NOSSONUM+DVN
		SE1->E1_NUMBCO := cNumBco			
		MsUnlock()

		IF EMPTY(SE1->E1_NUMBCO)
			RecLock("SE1",.F.)
			SE1->E1_NUMBCO := cNumBco
			MsUnlock()
		ENDIF
	*/
		dbSelectArea("SE1")
		dbSkip()
	End
endif

oPrn:Print()
SetPgEject(.F.)
MS_Flush()

Set(_SET_DATEFORMAT,cSet)

RETURN(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±³Fun‡…o    ³ BOLLINDIG³ Autor ³ Marcelo B. Abe        ³ Data ³ 25.04.95 ³±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±³Descri‡…o ³ Faz o Calculo da Linha Digitavel.                          ³±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±³Uso       ³ BOLLINDIG                                                  ³±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
// Substituido pelo assistente de conversao do AP5 IDE em 01/08/00 ==> FUNCTION BOLLINDIG
Static FUNCTION BOLLINDIG()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do Primeiro Campo.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLinha:=""
nDigito:=0

cCampo:=/*SE1->E1_PORTADO*/'237'+if(SE1->E1_MOEDA==1,'9','0')+SUBS(cBarra,19,5)
Digito()
cLinha:=cLinha+/*SE1->E1_PORTADO*/'237'+If(SE1->E1_MOEDA==1,'9','0')+Subs(cBarra,19,1)+"."+Subs(cBarra,20,4)+Str(nDigito,1)+Space(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do Segundo Campo.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampo:=Subs(cBarra,24,10)
Digito()
cLinha:=cLinha+Subs(cBarra,24,5)+"."+Subs(cBarra,29,1)+subs(cBarra,30,4)+Str(nDigito,1)+Space(2)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do Terceiro Campo.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampo := subs(cBarra,34,10)
Digito()
cLinha:=cLinha+SUBSTR(cCampo,1,5)+"."+SUBSTR(cCampo,6,5)+Str(nDigito,1)+Space(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do Quarto Campo.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// dv codigo barras + fator vencto + valor
If Val(Subs(cBarra,05,14))==0 .OR. SE1->E1_MOEDA != 1
	cCampo:="            000"
Else
	cCampo:=Str(Val(Subs(cBarra,05,14)),14)
Endif
cLinha:=cLinha+subs(cBarraFim,5,1)+" "+cCampo
li := 0

Return(.T.)

//========================================================================
// DIGITO                                                     ³±±
//========================================================================
Static FUNCTION DIGITO()

local i

nCont:=0
cCampo:=StrZero(Val(cCampo),10)
For i:=1 to Len(cCampo)
	If (i%2) != 0
		nCont:=nCont+(Val(Subs(cCampo,i,1))*1)
	Else
		If Val(Subs(cCampo,i,1))*2 >= 10
			nVal:=Val(Subs(cCampo,i,1))*2
			nCont:=nCont+(Val(Subs(Str(nVal,2),1,1))+Val(Subs(Str(nVal,2),2,1)))
		Else
			nCont:=nCont+(Val(Subs(cCampo,i,1))*2)
		Endif
	Endif
Next i
nDigito:=Abs(If(nCont%10==0,0,(nCont%10)-10))
Return(.t.)

//========================================================================
// CDIGITOCHAVE
//========================================================================
Static Function CDigitoChave()
******************************
nCont:=0
cBarraImp 	:= space(43)
cBarraImp	:= Subs(cBarra,1,43)

CalculaModulo11()

nCont1  := int(nCont  / 11)
nCont2	:= ncont1 * 11
nResto  := ncont - ncont2
//nResto := MOD(ncont,11)
nDigitoImp := 11 - nResto

if nResto <= 1 .or. nResto > 9
	nDigitoImp := 1
EndIf

cBarraFim := subs(cBarra,1,4) + strzero(nDigitoImp,1) + subs(cBarra,5,43)
Return

//========================================================================
// CALCULAMODULO11
//========================================================================
Static Function CalculaModulo11
*******************************
nCont	:= 0.00
nCont	:= nCont+(Val(Subs(cBarraImp,43,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp,42,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp,41,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp,40,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp,39,1))*6)
nCont	:= nCont+(Val(Subs(cBarraImp,38,1))*7)
nCont	:= nCont+(Val(Subs(cBarraImp,37,1))*8)
nCont	:= nCont+(Val(Subs(cBarraImp,36,1))*9)
nCont	:= nCont+(Val(Subs(cBarraImp,35,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp,34,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp,33,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp,32,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp,31,1))*6)
nCont	:= nCont+(Val(Subs(cBarraImp,30,1))*7)
nCont	:= nCont+(Val(Subs(cBarraImp,29,1))*8)
nCont	:= nCont+(Val(Subs(cBarraImp,28,1))*9)

nCont	:= nCont+(Val(Subs(cBarraImp,27,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp,26,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp,25,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp,24,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp,23,1))*6)
nCont	:= nCont+(Val(Subs(cBarraImp,22,1))*7)
nCont	:= nCont+(Val(Subs(cBarraImp,21,1))*8)
nCont	:= nCont+(Val(Subs(cBarraImp,20,1))*9)
nCont	:= nCont+(Val(Subs(cBarraImp,19,1))*2)

nCont	:= nCont+(Val(Subs(cBarraImp,18,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp,17,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp,16,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp,15,1))*6)
nCont	:= nCont+(Val(Subs(cBarraImp,14,1))*7)
nCont	:= nCont+(Val(Subs(cBarraImp,13,1))*8)

nCont	:= nCont+(Val(Subs(cBarraImp,12,1))*9)
nCont	:= nCont+(Val(Subs(cBarraImp,11,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp,10,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp,09,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp,08,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp,07,1))*6)

nCont	:= nCont+(Val(Subs(cBarraImp,06,1))*7)
nCont	:= nCont+(Val(Subs(cBarraImp,05,1))*8)
nCont	:= nCont+(Val(Subs(cBarraImp,04,1))*9)
nCont	:= nCont+(Val(Subs(cBarraImp,03,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp,02,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp,01,1))*4)

Return
//========================================================================
// CDIGITONOSS0
//========================================================================
Static Function CDigitoNosso()
******************************
nCont:=0
cBarraImp3 	:= space(11)
cBarraImp3	:= Subs(cBarra,25,11)
cCarteira	:= "02"
CalNosso()

cDigito := mod(nCont,11)

nDig := iif(cDigito == 1, "P", iif(cDigito == 0 , "0", strzero(11-cDigito,1)))

Return(nDig)

//========================================================================
// CALCNOSSO
//========================================================================
Static Function CalNosso
*******************************
nCont	:= 0
nCont	:= nCont+(Val(Subs(cBarraImp3,11,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp3,10,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp3,09,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp3,08,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp3,07,1))*6)
nCont	:= nCont+(Val(Subs(cBarraImp3,06,1))*7)
nCont	:= nCont+(Val(Subs(cBarraImp3,05,1))*2)
nCont	:= nCont+(Val(Subs(cBarraImp3,04,1))*3)
nCont	:= nCont+(Val(Subs(cBarraImp3,03,1))*4)
nCont	:= nCont+(Val(Subs(cBarraImp3,02,1))*5)
nCont	:= nCont+(Val(Subs(cBarraImp3,01,1))*6)
nCont	:= nCont+(Val(Subs(cCarteira,02,1))*7)
nCont	:= nCont+(Val(Subs(cCarteira,01,1))*2)
Return

Static Function BOL005BORD()
*****************************
cBordero	:= "B"+subs(dtos(ddatabase),4,1)+subs(dtos(ddatabase),5,2)+subs(dtos(ddatabase),7,2)
cBanco		:= _BANCO
cAgencia	:= SEE->EE_AGENCIA
cConta		:= SEE->EE_CONTA

dbSelectArea("SE1") //Contas a receber
RecLock("SE1",.F.)
  	SE1->E1_PORTADO := cBanco
  	SE1->E1_AGEDEP  := cAgencia
  	SE1->E1_CONTA   := cConta
	se1->e1_numbor  := cBordero
 	se1->e1_databor := dDataBase
	se1->e1_situaca := '1'
MsUnlock("SE1")

dbSelectArea("SEA") // TITULOS ENVIADO AO BANCO
dbSetOrder(1)
dbGoTop()
dbseek(xfilial('SEA')+cBordero+se1->e1_prefixo+se1->e1_num+se1->e1_parcela+se1->e1_tipo)
while !eof() .and. sea->ea_filial==xfilial('SEA') .and.;
    cBordero 		== sea->ea_NUMBOR .and.;
    se1->e1_prefixo == sea->ea_prefixo .and.;
    se1->e1_num     == sea->ea_num     .and.;
    se1->e1_parcela == sea->ea_parcela .and.;
    se1->e1_tipo    == sea->ea_tipo

    reclock('SEA',.f.)
    dbdelete()
    msunlock('SEA')
	DbSelectArea("SEA")
    DbSkip()
EndDo
dbSelectArea("SEA")

if !dbseek(xfilial('SEA')+cBordero+se1->e1_prefixo+se1->e1_num+se1->e1_parcela+se1->e1_tipo)
	reclock('SEA',.T.)
Else
	reclock('SEA',.F.)
EndIf
	sea->ea_filial  := xfilial('SEA')
	sea->ea_prefixo := se1->e1_prefixo
	sea->ea_num     := se1->e1_num
	sea->ea_parcela := se1->e1_parcela
	sea->ea_tipo    := se1->e1_tipo
	sea->ea_portado := SE1->E1_PORTADO
	sea->ea_agedep  := SEE->EE_AGENCIA
	sea->ea_numcon  := SEE->EE_CONTA
	sea->ea_numbor  := cBordero
	sea->ea_databor := ddatabase
	sea->ea_cart    := 'R'
msunlock('SEA')
Return




/*/{Protheus.doc} BradeDigV
Faz o Calculo dos digitos verificadores do Banco Bradesco
@author Paulo Cesar Camata
@since 16/12/2016
@param cCarteira, characters, c�digo da carteria
@param cNossoNum, characters, descri��o
@type functio
/*/
Static Function BradeDigV(cCarteira,cNossoNum)

	Local aConstCalc := {2, 3, 4, 5, 6, 7}

	Local nI := 0
	Local nRet := 0
	Local nCount := 0
	Local nValComp := 0
	Local nValorMod := 0

	Local cRet := ""
	Local cLinha := ""

	cLinha := Right(cCarteira,2) + cNossoNum

	For nI:= Len(cLinha) to 1 Step -1

		nCount++
		nValComp += aConstCalc[nCount] * Val(SubStr(cLinha, nI, 1))

		If nCount == Len(aConstCalc)
			nCount := 0
		EndIf

	Next

	nRet := nValComp%11
	nValorMod := 11 - nRet

	cRet := IIf(nValorMod>=11,"0",IIf(nValorMod>=10,"P",AllTrim(cValToChar(nValorMod))))

Return cRet




/*/{Protheus.doc} GetCodBarr
Gera código de barras
@author TOTVS
@since 19/02/2019
@version 1.0
@return array, dados do código de barras
@param cBanco, characters, banco
@param cAgencia, characters, agencia
@param cConta, characters, conta
@param cDacCC, characters, dígito da conta
@param cCarteira, characters, carteira
@param cNroDoc, characters, número do documento
@param nValor, numeric, valor
@param dvencimento, date, vencimento
@param cConvenio, characters, código do convênio
@param cSequencial, characters, sequencial
@param lDesconto, , sinaliza se há desconto
@param cCdParcela, , parcela
@param cAgCompleta, , agência completa
@type function
/*/
Static Function GetCodBarr(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor,dvencimento,cConvenio,cSequencial,lDesconto,cCdParcela,cAgCompleta)

	Local cNNum     := ""
	Local cNrDoc    := ""
	Local cPrCpo    := ""
	Local cSgCpo    := ""
	Local cTrCpo    := ""
	Local cDigito   := ""
	Local cLinDig   := ""
	Local cCodEmp   := StrZero(Val(SubStr(cConvenio,1,6)),6)
	Local cNumSeq   := StrZero(Val(Right(cSequencial,5)),5)
	Local cFatVenc  := ""
	Local cDvPrCpo  := ""
	Local cDvSgCpo  := ""
	Local cDvTrCpo  := ""
	Local cDvGeral  := ""
	Local cSuperDig := ""
	Local cNossoNum := ""
	Local cNNumSDig := ""
	Local cCpoLivre := ""
	Local cCBSemDig := ""
	Local cCodBarra := ""
	Local nValorFim := StrZero((nValor*100),10)

	If SubStr(cBanco,1,3) == '341'
	   cCarteira := Right(cCarteira,3)
	Else
	   cCarteira := Right(cCarteira,2)
	EndIf

	cCdParcela := NumParcela(cCdParcela)

	//Fator Vencimento - POSICAO DE 06 A 09
	//cFatVenc := StrZero(dvencimento - CtoD("07/10/1997"),4)
	cFatVenc := StrZero(dvencimento - CtoD("14/01/2025"),4)

	//-------- Definicao da LINHA DIGITAVEL (Representacao Numerica)
	//	Campo 1			Campo 2			Campo 3			Campo 4		Campo 5
	//	AAABC.CCDDX		DDDDD.DDFFFY	FGGGG.GGHHHZ	K			UUUUVVVVVVVVVV

	//Campo Livre (Definir campo livre com cada banco)

	If SubStr(cBanco,1,3) == "001"  // Banco do brasil

		If Len(AllTrim(cConvenio)) == 7
			//Nosso Numero sem digito
			cNNumSDig := AllTrim(cConvenio)+StrZero(Val(cSequencial),10)
			//Nosso Numero com digito
			cNNum := cNNumSDig
			//Nosso Numero para impressao
			cNossoNum := cNNumSDig

			//cCpoLivre := "000000"+cNNumSDig+AllTrim(cConvenio)+StrZero(Val(cSequencial),10)+ cCarteira
			cCpoLivre := "000000"+cNNumSDig+cCarteira

		Else
			//Nosso Numero sem digito
			cNNumSDig := cCodEmp+cNumSeq
			//Nosso Numero com digito
			cNNum := cNNumSDig + modulo11(cNNumSDig,SubStr(cBanco,1,3))
			//Nosso Numero para impressao
			cNossoNum := cNNumSDig +"-"+ modulo11(cNNumSDig,SubStr(cBanco,1,3))

			cCpoLivre := cNNumSDig+cAgencia + StrZero(Val(cConta),8) + cCarteira

		EndIf

	ElseIf SubStr(cBanco,1,3) == "033"

		cNumSeq := StrZero(Val(cNumSeq),12)
		//Nosso Numero sem digito
		cNNumSDig := cNumSeq
		//Nosso Numero
		cNNum := cNumSeq
		//Nosso Numero para impressao
		cNossoNum := cNNumSDig +"-"+ Mod11033(cNNumSDig,2,9)

		cCpoLivre := "9" + cCodEmp + cNNumSDig + Mod11033(cNNumSDig,2,9) + "0" + cCarteira

	ElseIf SubStr(cBanco,1,3) == "389" // Banco mercantil
		//Nosso Numero sem digito
		cNNumSDig := "09"+cCarteira+ StrZero(Val(cSequencial),6)
		//Nosso Numero
		cNNum := "09"+cCarteira+ StrZero(Val(cSequencial),6) + modulo11(cAgencia+cNNumSDig,SubStr(cBanco,1,3))
		//Nosso Numero para impressao
		cNossoNum := "09"+cCarteira+ StrZero(Val(cSequencial),6) +"-"+ modulo11(cAgencia+cNNumSDig,SubStr(cBanco,1,3))

		cCpoLivre := cAgencia + cNNum + StrZero(Val(SubStr(cConvenio,1,9)),9)+Iif(lDesconto,"0","2")

	ElseIf SubStr(cBanco,1,3) == "237" // Banco bradesco

		cNrDoc := Left(cSequencial,Len(cSequencial)-1) //Right(cSequencial,11)

		//Nosso Numero sem digito
		cNNumSDig := Right(cCarteira,2) + cNrDoc

		//Nosso Numero
		//cNNum := cNNumSDig + AllTrim( Str( modulo11( cNNumSDig ) ) )
		cNNum := Right(cCarteira,2) + cSequencial //cNNumSDig + AllTrim( modulo11( cNNumSDig  ) )

		//Nosso Numero para impressao
		//cNossoNum := cCarteira + '/' + SubStr(cNrDoc,1,2)+"/"+SubStr(cNrDoc,3,9) + '-' + AllTrim( Str( modulo11( cNNumSDig ) ) )
		//cNossoNum := Right(cCarteira,2) + '/'+ Right(cNrDoc,11) + '-' + AllTrim( modulo11( cNNumSDig,"237" ) )
		cNossoNum := Right(cCarteira,2) + '/' + Left(cSequencial,Len(cSequencial)-1) + '-' + Right(cSequencial,1)

	    
	    //cCpoLivre := StrZero(Val(SubStr(cAgencia,1,3)),4) + Right(cCarteira,2) + cNrDoc + StrZero(Val(cConta),7) + "0"
		cCpoLivre := cAgencia+ Right(cCarteira,2) + cNrDoc + StrZero(Val(cConta),7) + "0"

	ElseIf SubStr(cBanco,1,3)$("341") // Banco Itau

		cNrDoc := Left(cSequencial,Len(cSequencial)-1) //Right(cSequencial,11)

		//Nosso Numero sem digito
		//cNNumSDig := cCarteira+StrZero(Val(/*cNroDoc*/cSequencial),/*6*/8)/*+ cCdParcela*/
		cNNumSDig := cCarteira + cNrDoc

		//Nosso Numero
		//cNNum := cCarteira + StrZero(Val(/*cNroDoc*/cSequencial),/*6*/8) /*+cCdParcela*/ + AllTrim( Str( modulo10( StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5)+cNNumSDig ) ) )
		cNNum := cCarteira + cSequencial

		//Nosso Numero para impressao
		//cNossoNum := cCarteira+"/"+StrZero(Val(/*cNroDoc*/cSequencial),/*6*/8)/*+cCdParcela*/ +'-' + AllTrim( Str( modulo10( StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5) + cNNumSDig ) ) )
		cNossoNum := cCarteira + '/' + Left(cSequencial,Len(cSequencial)-1) + '-' + Right(cSequencial,1)

		//cCpoLivre := cNNumSDig+AllTrim( Str( modulo10( StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5)+cNNumSDig ) ) )+StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5)+AllTrim( Str( modulo10( StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5) ) ) )+"000"
		cCpoLivre := cNNumSDig + AllTrim( Str( modulo10( StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5)+cNNumSDig ) ) )+StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5)+AllTrim( Str( modulo10( StrZero(Val(cAgencia),4) + StrZero(Val(cConta),5) ) ) )+"000"


	ElseIf SubStr(cBanco,1,3) == "453" // Banco Rural
		//Nosso Numero sem digito
		cNNumSDig := StrZero(Val(cSequencial),7)
		//Nosso Numero
		cNNum := cNNumSDig + AllTrim( Str( modulo10( cNNumSDig ) ) )
		//Nosso Numero para impressao
		cNossoNum := cNNumSDig +"-"+ AllTrim( Str( modulo10( cNNumSDig ) ) )

		cCpoLivre := "0"+StrZero(Val(cAgencia),3) + StrZero(Val(cConta),10)+cNNum+"000"

	ElseIf SubStr(cBanco,1,3) == "399"  // Banco HSBC
		//Nosso Numero sem digito
		cNNumSDig := StrZero(Val(SubStr(cConvenio,1,5)),5)+StrZero(Val(cSequencial),5)
		//Nosso Numero
		cNNum := cNNumSDig + modulo11(cNNumSDig,SubStr(cBanco,1,3))
		//Nosso Numero para impressao
		cNossoNum := cNNumSDig +"-"+ modulo11(cNNumSDig,SubStr(cBanco,1,3))

		cCpoLivre := cNNum+StrZero(Val(cAgencia),4) + StrZero(Val(cConta),7)+"001"

	ElseIf SubStr(cBanco,1,3) == "422"  // Banco Safra
		//Nosso Numero sem digito
		cNNumSDig := StrZero(Val(cSequencial),8)
		//Nosso Numero
		cNNum := cNNumSDig + modulo11(cNNumSDig,SubStr(cBanco,1,3))
		//Nosso Numero para impressao
		cNossoNum := cNNumSDig +"-"+ modulo11(cNNumSDig,SubStr(cBanco,1,3))

		cCpoLivre := "7"+StrZero(Val(cAgencia),4) + StrZero(Val(cConta),10)+cNNum+"2"

	ElseIf SubStr(cBanco,1,3) == "479" // Banco Boston
		cNumSeq := StrZero(Val(cSequencial),8)
		cCodEmp := StrZero(Val(SubStr(cConvenio,1,9)),9)
		//Nosso Numero sem digito
		cNNumSDig := StrZero(Val(cSequencial),8)
		//Nosso Numero
		cNNum := cNNumSDig + modulo11(cNNumSDig,SubStr(cBanco,1,3))
		//Nosso Numero para impressao
		cNossoNum := cNNumSDig +"-"+ modulo11(cNNumSDig,SubStr(cBanco,1,3))

		cCpoLivre := cCodEmp+"000000"+cNNum+"8"

	ElseIf SubStr(cBanco,1,3) == "409" // Banco Unibanco
		cNumSeq := StrZero(Val(cSequencial),10)
		cCodEmp := StrZero(Val(SubStr(cConvenio,1,9)),9)
		//Nosso Numero sem digito
		cNNumSDig := StrZero(Val(cSequencial),10)
		//Nosso Numero
		cDigito := modulo11(cNNumSDig,SubStr(cBanco,1,3))
		//Calculo do super digito
		cSuperDig := modulo11("1"+cNNumSDig + cDigito,SubStr(cBanco,1,3))
		cNNum := "1"+cNNumSDig + cDigito + cSuperDig
		//Nosso Numero para impressao
		cNossoNum := "1/" + cNNumSDig + "-" + cDigito + "/" + cSuperDig

		// O codigo fixo "04" e para a combranco som registro
		cCpoLivre := "04" + SubStr(DtoS(dvencimento),3,6) + StrZero(Val(StrTran(cAgCompleta,"-","")),5) + cNNumSDig + cDigito + cSuperDig

	EndIf

	//Dados para Calcular o Dig Verificador Geral
	cCBSemDig := cBanco + cFatVenc + nValorFim + cCpoLivre
	//Codigo de Barras Completo
	cCodBarra := cBanco + Modulo11(cCBSemDig) + cFatVenc + nValorFim + cCpoLivre

	//Digito Verificador do Primeiro Campo
	cPrCpo := cBanco + SubStr(cCodBarra,20,5)
	cDvPrCpo := AllTrim(Str(Modulo10(cPrCpo)))

	//Digito Verificador do Segundo Campo
	cSgCpo := SubStr(cCodBarra,25,10)
	cDvSgCpo := AllTrim(Str(Modulo10(cSgCpo)))

	//Digito Verificador do Terceiro Campo
	cTrCpo := SubStr(cCodBarra,35,10)
	cDvTrCpo := AllTrim(Str(Modulo10(cTrCpo)))

	//Digito Verificador Geral
	cDvGeral := SubStr(cCodBarra,5,1)

	//Linha Digitavel
	cLinDig := SubStr(cPrCpo,1,5) + "." + SubStr(cPrCpo,6,4) + cDvPrCpo + " "   //primeiro campo
	cLinDig += SubStr(cSgCpo,1,5) + "." + SubStr(cSgCpo,6,5) + cDvSgCpo + " "   //segundo campo
	cLinDig += SubStr(cTrCpo,1,5) + "." + SubStr(cTrCpo,6,5) + cDvTrCpo + " "   //terceiro campo
	cLinDig += " " + cDvGeral              //dig verificador geral
	cLinDig += "  " + SubStr(cCodBarra,6,4)+SubStr(cCodBarra,10,10)  // fator de vencimento e valor nominal do titulo
	//cLinDig += "  " + cFatVenc +nValorFim  // fator de vencimento e valor nominal do titulo

Return({cCodBarra,cLinDig,cNossoNum})


/*/{Protheus.doc} NumParcela
Ajusta a parcela
@author TOTVS
@since 19/02/2019
@version 1.0
@return cRet, código da parcela
@param cParcela, characters, parcela a ser ajustada
@type function
/*/
Static Function NumParcela(cParcela)
	Local cRet := ""
	If ASC(cParcela) >= 65 .Or. ASC(cParcela) <= 90
		cRet := StrZero(Val(Chr(ASC(cParcela)-16)),2)
	Else
		cRet := StrZero(Val(cParcela),2)
	EndIf
Return(cRet)



/*/{Protheus.doc} Modulo10
Cálculo de dígito verificador conforme regra do Módulo 10
@author TOTVS
@since 19/02/2019
@version 1.0
@return D, dígito verificador
@param cData, characters, description
@type function
/*/
Static Function Modulo10(cData)
	Local L,D,P := 0
	Local B     := .F.
	L := Len(cData)
	B := .T.
	D := 0 // Dígito verificador
	While L > 0
	   P := Val(SubStr(cData, L, 1))
	   If (B)
	      P := P * 2
	      If P > 9
	         P := P - 9
	      End
	   End
	   D := D + P
	   L := L - 1
	   B := !B
	End
	D := 10 - (Mod(D,10))
	If D = 10
	   D := 0
	End
Return(D)

/*/{Protheus.doc} Modulo11
Cálculo de dígito verificador conforme regra do Módulo 11
@author TOTVS
@since 21/11/2006
@return D, dígito verificador
@param cData, characters, String a ser obtido o dígito verificador
@param cBanc, characters, banco de origem
@type function
/*/
Static Function Modulo11(cData,cBanc)

	Local L, D, P := 0

	If cBanc == "001"  // Banco do brasil
		L := Len(cdata)
		D := 0
		P := 10
		While L > 0
			P := P - 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 2
			   P := 10
			EndIf
			L := L - 1
		EndDo
		D := mod(D,11)
		If D == 10
		   D := "X"
		Else
		   D := AllTrim(Str(D))
		EndIf

	 ElseIf cBanc == "341" .Or. cBanc == "453" .Or. cBanc == "399" .Or. cBanc == "422" // Itau/Mercantil/Rural/HSBC/Safra
	 	L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
			   P := 1
			EndIf
			L := L - 1
		EndDo
		D := 11 - (mod(D,11))
		If (D == 10 .Or. D == 11) .And. (cBanc == "341" .Or. cBanc == "422")
			D := 1
		EndIf
		If (D == 1 .Or. D == 0 .Or. D == 10 .Or. D == 11) .And. (cBanc == "289" .Or. cBanc == "453" .Or. cBanc == "399")
			D := 0
		EndIf
		D := AllTrim(Str(D))

	ElseIf cBanc == "237"
		L := Len(cdata)
		D := 0
		P := 2
		While L > 0
			D := D + Val(SubStr(cdata, L, 1)) * P
			P := P + 1
			L := L - 1
			IF P = 8
				P:= 2
			EndIf
		EndDo
		If mod(D,11) = 0
			D := str(0)
		Else
			D := str(11 - (mod(D,11)))
		EndIf
		If D = str(10)
			D := "P"
		EndIf
		D := AllTrim(D)

	ElseIf cBanc == "389" //Mercantil
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			EndIf
			L := L - 1
		EndDo
		D := mod(D,11)
		If D == 1 .Or. D == 0
			D := 0
		Else
			D := 11 - D
		EndIf
		D := AllTrim(Str(D))

	ElseIf cBanc == "479"  //Boston
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
			   P := 1
			EndIf
			L := L - 1
		EndDo
		D := Mod(D*10,11)
		If D == 10
			D := 0
		EndIf
		D := AllTrim(Str(D))

	ElseIf cBanc == "409"  //Unibanco
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			EndIf
			L := L - 1
		EndDo
		D := Mod(D*10,11)
		If D == 10 .Or. D == 0
			D := 0
		EndIf
		D := AllTrim(Str(D))

	ElseIf cBanc == "748"// Sicredi
		L := Len(cdata)
		D := 0
		P := 2
		While L > 0
			D := D + Val(SubStr(cdata, L, 1)) * P
			P := P + 1
			L := L - 1
			If P = 8
				P:= 2
			EndIf
		EndDo
		If mod(D,11) = 0
			D := str(0)
		Else
			D := str(11 - (mod(D,11)))
		EndIf
		If D = str(10)
			D := "P"
		EndIf
		D := AllTrim(D)

	Else
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			EndIf
			L := L - 1
		EndDo
		D := 11 - (mod(D,11))
		If (D == 10 .Or. D == 11)
			D := 1
		EndIf
		D := AllTrim(Str(D))

	EndIf

Return(D)

/*/{Protheus.doc} Mod11033
Cálcula dígito verificador com base no Módulo 11.
Onde:
	módulo 11, com pesos nPeso1 (inicial) a nPeso2 (final), que
	serão utilizados no multiplicador dos dígitos, apanhados da
	direita para a esquerda. Tal multiplicador será reciclado e
	voltará para nPeso1, quando o limite (nPeso2) for atingido.

@author TOTVS
@since 01/08/2002
@return cRet, cígito verificador conforme regra do Módulo 11
@param cStr, characters, description
@param nPeso1, numeric, description
@param nPeso2, numeric, description
@type function
/*/
Static Function Mod11033(cStr,nPeso1,nPeso2)

	Local nI := 0
	Local nTot := 0
	Local nMul := nPeso1
	Local cRet := ""

	For nI := Len(cStr) to 1 Step -1
	    nTot += Val(SubStr(cStr,nI,1)) * nMul
	    nMul := IIF(nMul=nPeso2, nPeso1, nMul+1)
	Next

	cRet := IIF(nTot%11 < 2, "0", Str(11-(nTot%11),1))

Return cRet
