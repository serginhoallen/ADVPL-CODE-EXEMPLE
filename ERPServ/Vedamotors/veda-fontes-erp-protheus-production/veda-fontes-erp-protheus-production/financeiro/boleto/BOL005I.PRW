#include "rwmake.ch"

/*
{Protheus.doc} BOL005I
	(Impressao boleto banco Itau)
	@type  Function
	@author MRTI - Soluções
	@since 05/02/2020
	@version 2.50
	@param 	param_name, param_type, param_descr
			MV_PAR01	C			Prefixo
			MV_PAR02	C			Do titulo
			MV_PAR03	C			Ate titulo
			MV_PAR04	N			% de Juros ao Mês
			MV_PAR05	C			Nº Bordero
			MV_PAR06	N			Filtra por
			MV_PAR07	C			Segunda Mensagem
	@return 
	@example
	(BOL005IA(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07, _RetPrint))
	@see ()
	*/

User Function BOL005I()
***********************

	LOCAL J, I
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

	U_BOL005IA(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,.T.)

Return

User Function BOL005IA(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07, _RetPrint,oBol)
******************************************************************************************************
	LOCAL _i
	Local cNFAtu	:=""
	Local lContinua:=.T.
	Local nValMin	:=SuperGetMV("VD_VLMINBL",.F.,100)
	Local j
	Local cEmailFin:=AllTrim(SuperGetMV("VDBOL005EM",.F.,"/C/D/"))
	//Local njuros	:= 0
	//Local nMulta	:= 0

	Local lUsaNGF := SuperGetMv("VD_NGF001", .F., .T.) //LMB
	Local aKeysSEA := {}

	Private nRetencao	:= 0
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
	Private nAjustaA	:= 2130// 2130
	Private nAjustaB	:= 1050 // 990
	Private nAjustaC	:= -50

	Private cBarraImp 	:= space(50)
	Private nHeight		:= 15
	Private lBold		:= .F.
	Private lUnderLine	:= .F.
	Private lPixel		:= .T.
	Private lPrint		:=.F.
	Private nSedex 		:= 1
	Private MsgInstr01	:= " "
	Private MsgInstr02	:= " "
	Private MsgInstr03	:= " "
	Private MsgInstr04	:= " "
	Private MsgInstr05  := " "
	Private cBcoAgCtb	:= " "
	Private cCodCedBol	:= " "
	Private DVN			:= " "
	Private _PAR01	:= MV_PAR01
	Private _PAR02	:= MV_PAR02
	Private _PAR03	:= MV_PAR03
	Private _PAR04	:= MV_PAR04
	Private _PAR05	:= MV_PAR05
	Private _PAR06	:= MV_PAR06
	Private _PAR07	:= MV_PAR07

	Private oFont1 := TFont():New( "Times New Roman",,08,,.t.,,,,,.f. )
	Private oFont2 := TFont():New( "Times New Roman",,10,,.t.,,,,,.f. )
	Private oFont3 := TFont():New( "Times New Roman",,12,,.t.,,,,,.f. )
	Private oFont4 := TFont():New( "Times New Roman",,14,,.t.,,,,,.f. )
	Private oFont5 := TFont():New( "Times New Roman",,16,,.t.,,,,,.f. )

	Private oFont6 := TFont():New( "HAETTENSCHWEILLER",,10,,.t.,,,,,.f. )

	Private oFont8 := TFont():New( "Free 3 of 9" ,,44,,.t.,,,,,.f. )
	Private oFont10:= TFont():New( "Free 3 of 9" ,,38,,.t.,,,,,.f. )

	Private oFont11:= TFont():New( "Courier New" ,,10,,.t.,,,,,.f. )
	Private oFont12:= TFont():New( "Courier New" ,,11,,.t.,,,,,.f. )
	Private oFont13:= TFont():New( "Arial"       ,,06,,.f.,,,,,.f. )
	Private oFont14:= TFont():New( "Courier New"   ,,08,,.F.,,,,,.f. )
	Private oFont15:= TFont():New( "Arial"         ,,10,,.t.,,,,,.f. )
	Private oFont16:= TFont():New( "Arial"         ,,10,,.f.,,,,,.f. )
	Private oFont17:= TFont():New( "Arial"         ,,11,,.f.,,,,,.f. )
	Private oFont18:= TFont():New( "Arial"         ,,09,,.T.,,,,,.f. )
	Private oFont19:= TFont():New( "Arial"         ,,22,,.t.,,,,,.f. )
	Private oFont20:= TFont():New( "Arial Black"   ,,16,,.f.,,,,,.f. )
	Private oFont21:= TFont():New( "Arial"         ,,14,,.f.,,,,,.f. )
	Private oFont22:= TFont():New( "Arial"         ,,11,,.t.,,,,,.f. )
	Private oFont23:= TFont():New( "Arial Black"   ,,15.7,,.t.,,,,,.f. )
	Private _BANCO := "341"

	oBol := TMSPrinter():New("Impressao Boleto")
	oBol:SetPage(8) // Legal 8 1/2 x 14 in
	oBol:SetPortrait()

	If _RetPrint .And. !lUsaNGF //LMB
		oBol:Setup()
	EndIf

	cCodCed 	:= " "
	_cPedOld 	:= " "

	cSet := Set(_SET_DATEFORMAT)
	Set(_SET_DATEFORMAT,"dd/mm/yyyy")


// PESQUISA POR NÚMERO DE TITULO
	if _par06 == 1
		dbSelectArea("SE1")
		SE1->(dbSetOrder(1))   // prefixo+numero
		SE1->(dbgotop())
		SE1->(dbSeek(xFilial("SE1")+_par01+_par02,.T.))
		_cCart	:= " "
		While !Eof() .And. SE1->E1_FILIAL == xFilial("SE1") .And.;
				SE1->E1_PREFIXO == _par01 .and. SE1->E1_NUM <= _par03

			If(SE1->E1_SALDO=0 .AND. (SE1->E1_NUMBOR=='' .or. Empty(SE1->E1_NUMBOR))) // Se o boleto foi pago por outra forma de pagamento

				If(SE1->E1_PARCELA=='' .OR. EMPTY(SE1->E1_PARCELA))
					Aviso("Impressão de boleto","O boleto já foi quitado por outra forma de pagamento, não é possivel gerá-lo novamente."+CHR(13)+CHR(10)+CHR(13)+CHR(10)+" TÍtulo: "+SE1->E1_NUM,{"Ok"})
				Else
					Aviso("Impressão de boleto","O boleto já foi quitado por outra forma de pagamento, não é possivel gerá-lo novamente."+CHR(13)+CHR(10)+CHR(13)+CHR(10)+" TÍtulo: "+SE1->E1_NUM+" Parcela: "+SE1->E1_PARCELA,{"Ok"})
				endIf
							
				dbSkip()
				LOOP

			EndIf

			cBcoAgCtb	:= "3410804 10200     " //080400102002
			_cCart		:= "109"
			cCodCedBol	:= "0804/10200-2"
			If cNFAtu<>SE1->E1_NUM
				lContinua	:=U_VDBolMin()   /// verifica boleto minimo
				cNFAtu		:=SE1->E1_NUM
			Endif

			If !lContinua

				CPara  := cEmailFin//"financeiro2@vedamotors.com.br"
				cMsg   := "Titulo : "+SE1->E1_NUM+"-"+SE1->E1_PARCELA+" com valor menor que R$ "+Transf(nValMin,"@E 99,999.99")+". Cliente: "+AllTrim(SE1->E1_CLIENTE)+" "+AllTrim(SE1->E1_LOJA)+" - "+AllTrim(SE1->E1_NOMCLI)+"."

				u_VDEnvMail(cMsg,'Titulo : '+SE1->E1_NUM,cPara,,)

				dbSelectArea("SE1")
				dbSkip()
				Loop

			Endif

			dbSelectArea("SA6")
			dbSetOrder(1)
			dbGoTop()
			dbSeek(XFILIAL("SA6")+cBcoAgCtb)

			nRetencao	:= SA6->A6_RETENCA


			SA1->(dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,.f.))

		/*If empty(SA1->A1_FORMPGT)
			Alert("Forma de pagamento não informado no cadastro do cliente..."+SE1->E1_CLIENTE+SE1->E1_LOJA+ "Titulo : "+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA)
			dbSelectArea("SE1")
			dbSkip()
			Loop
		EndIf */

		cNome := SA1->A1_NOME
        cCarteira := " " //SA1->A1_FORMPGT

		cSubCta := "010"

		dbSelectArea("SEE")
		dbSetOrder(1)
		dbGoTop()
		dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta)

		cCodced		:= subs(SEE->EE_CONTA,1,5)

		lImpdnovo := .f.
		If SE1->E1_IMPRESS == "S" .AND. !EMPTY(SE1->E1_NUMBCO)
			If Funname()=="VED315"
				bImpress:=.T.
			Else
				bImpress := MSGBOX("Imprimir novamente o titulo "+SE1->E1_NUM+" "+SE1->E1_PARCELA+" ?","Aviso de Impressao","YESNO")
			EndIf
			if bImpress == .f.
				dbSelectArea("SE1")
				dbSkip()
				Loop
			else
				lImpdnovo := .t.
				If lUsaNGF
					aAreaAux := GetArea()
					aAreaSEA := SEA->(GetArea())
					DbSelectArea("SEA") // TITULOS ENVIADO AO BANCO
					DbSetOrder(1)
					DbGoTop()
					If DbSeek(XFilial('SEA')+se1->e1_numbor+se1->e1_prefixo+se1->e1_num+se1->e1_parcela+se1->e1_tipo)
						While !Eof() .and. sea->ea_filial==XFilial('SEA') .and.;
								se1->e1_numbor 	== sea->ea_NUMBOR .and.;
								se1->e1_prefixo == sea->ea_prefixo .and.;
								se1->e1_num     == sea->ea_num     .and.;
								se1->e1_parcela == sea->ea_parcela .and.;
								se1->e1_tipo    == sea->ea_tipo
								If SEA->EA_BORAPI == 'S' //.And. SEA->EA_TRANSF == 'S'
									AAdd(aKeysSEA,  XFilial('SEA')+sea->ea_NUMBOR+sea->ea_prefixo+sea->ea_num+sea->ea_parcela+sea->ea_tipo)
								EndIf
							SEA->(DbSkip())
						EndDo
					EndIf
					RestArea(aAreaSEA)
					RestArea(aAreaAux)
					aAreaSEA := Nil
					aAreaAux := Nil
				Else
					nossonum := SUBSTR(Alltrim(SE1->E1_NUMBCO),1,08)
				EndIf
			endif
		ELSEIf !lUsaNGF //LMB
			dbSelectArea("SEE")
			dbSetOrder(1)
			if dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta,.f.)

				RecLock("SEE",.F.)

	            // Verifica nosso numero valido.
				_cNNumMax	:= U_VERIFNNUM(cBcoAgCtb,cSubCta,cCodCed)
				nossonum  	:= strZero((1 + Val(subs(SEE->EE_FAXATU,1,08))),08)

				if empty(nossonum)
						alert("Não foi gerado o NOSSONUMERO, não é possivel continuar! Verifique o cadastro do cliente.")
						MsUnLock("SEE")
						RETURN(.f.)
				endif

				// CASO NOSSONUMERO FOR MENOR QUE A FAIXA ATUAL APLICA O MAX
				If nossonum <= subs(_cNNumMax,1,8)
					nossonum	:= soma1(subs(_cNNumMax,1,8))
				EndIf

	//            alert(SEE->EE_FAXFIM)
				If Alltrim(nossonum) > Alltrim(SUBS(SEE->EE_FAXFIM,1,08))
					Alert ("O nosso numero esta acima da faixa permitida, SERA ABORTADO, favor rever a faixa: "+cBcoAgCtb+cSubCta+cCodCed+"faixa:"+Alltrim(nossonum) + Alltrim(SUBS(SEE->EE_FAXFIM,1,08))+" num max: "+_cNNumMax)
					MsUnLock("SEE")
					Exit
				Else
				//RecLock("SEE",.F.) //------ trocado para logo apos o dbseek MRB.
						SEE->EE_FAXATU := NOSSONUM
				Endif

				// antes de imprimir e liberar para outro boleto, para evitar a questao de varias
				// filiais estarem usando a mesma conta do banco
				IF EMPTY(SE1->E1_NUMBCO)
					RecLock("SE1",.F.)
						SE1->E1_NUMBCO := NOSSONUM
					MsUnlock("SE1")
				ENDIF
						MsUnLock("SEE")
			Endif
		endif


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
				// PROCESSA APENAS TÍTULOS DO BANCO DO BRASIL
				_banco := SUBS(cBcoAgCtb,1,3)
				BOL005BORD(@aKeysSEA)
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

		If SE1->E1_PORTADO <> "341"
			dbSelectArea("SE1")
			dbSkip()
			Loop
		Endif

			// Ajusta data vencimento real com o numero de dias da retencao.
		IF nRetencao > 0
				RecLock("SE1",.F.)
				dBase	:=	DataValida(SE1->E1_VENCTO,.T.) // ex. sendo 29/03/19
			For j:=1 To nRetencao
					dBase := DataValida(dBase+1,.T.) //30/03/19 vai retorna a proxima data valida 01/04/19
			Next j
				SE1->E1_VENCREA := dBase // 01/04/19
				MsUnlock("SE1")
		EndIF


		If !lUsaNGF //LMB
			// atualiza campos nas faturas
			xRECNO    := SE1->(RECNO())
			PREFANT   := SE1->E1_PREFIXO
			NUMANT    := SE1->E1_NUM
			TIPOANT   := SE1->E1_TIPO
			CLIANT    := SE1->E1_CLIENTE
			LOJANT    := SE1->E1_LOJA
	//		SE1->(dbSetOrder(10))
	//		SE1->(DBGOTOP())
	//		dbSetOrder(1)
	//		SE1->(DBGOTO(xRECNO))

			// ----------------------------------------------------------------------------------

			nMulta := " R$ " + ALLTRIM(transf(((SE1->E1_VALOR)/100 )*2,"@E 999,999.99"))

			MsgInstr01	:= se1->e1_instr1
			nAbatim 	:= SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",SE1->E1_MOEDA,dDataBase,SE1->E1_CLIENTE,SE1->E1_LOJA)
			nVlrDesc	:= ((SE1->E1_SALDO - nAbatim) * (SE1->E1_DESCFIN / 30))/100
			MsgInstr03	:= "Multa de "+nMulta+" após vencimento." //"CONCEDER DESCONTO P/ANTECIPAÇÃO DE R$"+ALLTRIM(transform(nVlrDesc, "@E 999,999.99"))+" AO DIA ATÉ O VENCIMENTO."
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
					nValab := (SE1->E1_VALOR - (SE1->E1_SALDO - nAbatim))
					MsgInstr05:="Abatimento de R$ "+Alltrim(transform(nValAb,cPicVal))+"  Ref NF Devolução "+cNccs
			Endif
				nValab := 0

			// ----------------------------------------------------------------------------------

			SA1->(dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,.f.))
			cNome := SA1->A1_NOME

			njuros := ALLTRIM(transf(SE1->E1_VALJUR,"@E 999,999.99"))
	//		njuros := (MsgInstr04/30)/100
	//		njuros := Round(SE1->E1_VALOR * njuros,2)
	//		njuros := ALLTRIM(transf(njuros,"@E 999,999.99"))

			nDiaMes		:= ""
			nDataBase	:= ""
			nFatorVen	:= ""
			nDiaMes		:=(Strzero(day(SE1->E1_VENCREA),2)+Strzero(month(SE1->E1_VENCREA),2)) // busca dia e mes para codigo de barra
			nDiaMesAno	:=(Strzero(day(SE1->E1_VENCREA),2)+Strzero(month(SE1->E1_VENCREA),2)+subs(Strzero(year(SE1->E1_VENCREA),4),3,2))

			nDataBase 	:= iif(SE1->E1_vencrea < cToD("22/02/2025"), cToD("07/10/1997"), cToD("29/05/2022"))

			//	nFatorVen	:= SE1->E1_vencrea - nDataBase // acha a diferenca em dias para o fator de vencimento
			nFatorVen	:= SE1->E1_vencrea - nDataBase // acha a diferenca em dias para o fator de vencimento

			nDia:=Str((SE1->E1_VENCTO - CTOD("01/01/"+Subs(STR(YEAR(SE1->E1_VENCREA),5),4,2)))+1,3)+Subs(STR(YEAR(SE1->E1_VENCREA),5),5,1)
			cLinha		:=""

			// APENAS CARTEIRA 18-019 (_par08==2)
			// 01-03  03  BANCO
			// 04-04  01  MOEDA
			// 05-05  01  RESTO MODULO 111
			// 06-09  04  FATORVEN
			// 10-17  08  SALDO
			// 18-19  02  SALDO (centavos)
			// 20-30  11  NOSSONUM (sem dígito verificador)
			// 31-34  04  AGENCIA
			// 35-42  08  CEDENTE
			// 43-44  02  CARTEIRA
			//        44

			dbSelectArea("SA6")
			dbSetOrder(1)
			dbGoTop()
			dbSeek(XFILIAL("SA6")+cBcoAgCtb)

			DVN	:= CDigitoNosso()

			/*cBarra:=SE1->E1_PORTADO+If(SE1->E1_MOEDA==1,'9','0')+strzero(val(substr(cValToChar(nFatorVen),1,4)),4);
			+SUBS(STRZERO(SE1->E1_SALDO,16,2),6,08)+SUBS(STRZERO(SE1->E1_SALDO,16,2),15,2);
			+_cCart+NOSSONUM+DVN+SUBS(see->ee_codemp,1,4)+SUBS(see->ee_codemp,7,6)+'000'*/

			
			cBarra:=SE1->E1_PORTADO+If(SE1->E1_MOEDA==1,'9','0')+strzero(nFatorVen,4);
			+SUBS(STRZERO(SE1->E1_SALDO,16,2),6,08)+SUBS(STRZERO(SE1->E1_SALDO,16,2),15,2);
			+_cCart+NOSSONUM+DVN+SUBS(see->ee_codemp,1,4)+SUBS(see->ee_codemp,7,6)+'000'
			

			//	Alert(len(cbarra))
			//	Alert(cBarra)

			//	    	cBarra:=SE1->E1_PORTADO+If(SE1->E1_MOEDA==1,'9','0')+strzero(nFatorVen,4);
			//			+SUBS(STRZERO(SE1->E1_SALDO,16,2),6,08)+SUBS(STRZERO(SE1->E1_SALDO,16,2),15,2);
			//			+NOSSONUM + SUBSTR(SEE->EE_AGENCIA,1,4)+ cCodCed + "18" //e1_numbco
			//			DVN := CDigitoNosso()  // calculo dos digitos verificadores do nosso numero.
							//agencia  cedente      carteira

			CDigitoChave()
			//	CDigitoControle()

			BOLLINDIG() //Calcula Linha de Digitacao

			dbSelectArea("SEE")
			dbSetOrder(1)
			dbgotop()
			dbSeek(XFILIAL("SEE")+cBcoAgCtb+cSubCta)

			if SA1->A1_PROTEST == "1"
					cMsgProte	:= "O TÍTULO SERÁ PROTESTADO NO 07º DIA ÚTIL APÓS O VENCIMENTO."
			Else
					cMsgProte	:= ""
			EndIf

			oBol:StartPage()

			//******************************************
			//  MONTA RECIBO DE ENTREGA    +560
			//******************************************

			// Monta linhas horizontais
			oBol:Line(2220-nAjustaA, 0050, 2220-nAjustaA, 2380) // 2180

			oBol:Line(2290-nAjustaA, 0050, 2291-nAjustaA, 2380)
			oBol:Line(2360-nAjustaA, 0050, 2361-nAjustaA, 2380)
			oBol:Line(2430-nAjustaA, 0050, 2431-nAjustaA, 2380)
			oBol:Line(2500-nAjustaA, 0050, 2501-nAjustaA, 2380)
			oBol:Line(2570-nAjustaA, 1720, 2571-nAjustaA, 2380)
			oBol:Line(2640-nAjustaA, 1720, 2641-nAjustaA, 2380)
			oBol:Line(2710-nAjustaA, 1720, 2711-nAjustaA, 2380)
			oBol:Line(2780-nAjustaA, 1720, 2781-nAjustaA, 2380)
			oBol:Line(2845-nAjustaA, 0050, 2846-nAjustaA, 2380)

			oBol:Line(3050-nAjustaA, 0050, 3050-nAjustaA, 2380)
			oBol:Line(3050-nAjustaA+160, 0000, 3050-nAjustaA+160, 2600)

			// Monta linha verticais
			oBol:Line(2135-nAjustaA, 0560, 2215-nAjustaA, 0561) // 2020,,2100
			oBol:Line(2135-nAjustaA, 0561, 2215-nAjustaA, 0562)
			oBol:Line(2135-nAjustaA, 0563, 2215-nAjustaA, 0564)
			oBol:Line(2135-nAjustaA, 0740, 2215-nAjustaA, 0741)
			oBol:Line(2135-nAjustaA, 0741, 2215-nAjustaA, 0742)
			oBol:Line(2135-nAjustaA, 0743, 2215-nAjustaA, 0744)

			oBol:Line(2220-nAjustaA, 1720, 2845-nAjustaA, 1721) // 2100

			oBol:Line(2360-nAjustaA, 0500, 2501-nAjustaA, 0501)
			oBol:Line(2360-nAjustaA, 0900, 2501-nAjustaA, 0901)
			oBol:Line(2360-nAjustaA, 1100, 2431-nAjustaA, 1101)
			oBol:Line(2360-nAjustaA, 1400, 2501-nAjustaA, 1401)
			oBol:Line(2430-nAjustaA, 0700, 2501-nAjustaA, 0701)

			oBol:Say( 2150-nAjustaA, 0050, "BANCO ITAU S.A.",oFont21,100) // 2035
			oBol:Say( 2150-nAjustaA, 0580, "341-7"                  ,oFont21,100) // 2035
			oBol:Say( 2155-nAjustaA, 0800, cLinha                   ,oFont21,100) // 2040   17

			oBol:Say( 2225-nAjustaA, 0070, "Local de Pagamento "    ,oFont13,100  ) // 2110 (+115)
			oBol:Say( 2225-nAjustaA, 1730, "Data de Vencimento "            ,oFont13,100  )
			oBol:Say( 2240-nAjustaA, 0090, "ATÉ VENCIMENTO EM QUALQUER BANCO OU CORRESPONDENTE NÃO BANCÁRIO. APÓS VENCIMENTO",oFont14,100  )   //Cedente
			oBol:Say( 2260-nAjustaA, 0090, "ACESSE ITAU.COM/BOLETOS E PAGUE EM QUALQUER BANCO OU CORRESPONDENTE NÃO BANCÁRIO",oFont14,100  )   //Cedente
			oBol:Say( 2250-nAjustaA, 2075, DTOC(SE1->E1_VENCTO)     ,oFont22,100  )   //Vencimento do Titulo

			oBol:Say( 2295-nAjustaA, 0070, "Nome do Benefifiário / CNPJ / CPF / Endereço: ",oFont13,100  )
			oBol:Say( 2295-nAjustaA, 1730, "Agência/Codigo Benefifiário "        ,oFont13,100  )
			oBol:Say( 2320-nAjustaA, 0090, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Cedente
			oBol:Say( 2320-nAjustaA, 1990, cCodCedBol,oFont12,100  )

			oBol:Say( 2365-nAjustaA, 0070, "Data Documento "        ,oFont13,100  )
			oBol:Say( 2365-nAjustaA, 0510, "Nº. Documento "         ,oFont13,100  )
			oBol:Say( 2365-nAjustaA, 0910, "Especie Doc. "          ,oFont13,100  )
			oBol:Say( 2365-nAjustaA, 1110, "Aceite "                ,oFont13,100  )
			oBol:Say( 2365-nAjustaA, 1410, "Data do Processamento " ,oFont13,100  )
			oBol:Say( 2365-nAjustaA, 1730, "Nosso Numero "          ,oFont13,100  )

			oBol:Say( 2390-nAjustaA, 0090, DTOC(SE1->E1_EMISSAO)       , oFont12,100  )
			oBol:Say( 2390-nAjustaA, 0540, SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA , oFont12,100  )
			oBol:Say( 2390-nAjustaA, 0970, "DM"                     , oFont12,100  )
			oBol:Say( 2390-nAjustaA, 1230, "Não"                    , oFont12,100  )
			oBol:Say( 2390-nAjustaA, 1440, DTOC(DDATABASE)          , oFont12,100  )
			oBol:Say( 2390-nAjustaA, 1945, _cCart+"/"+NOSSONUM+"-"+DVN , oFont12,100  )

			oBol:Say( 2435-nAjustaA, 0070, "Uso do Banco "          ,oFont13,100  )
			oBol:Say( 2435-nAjustaA, 0510, "Carteira "			   ,oFont13,100  )
			oBol:Say( 2435-nAjustaA, 0710, "Especie "               ,oFont13,100  )
			oBol:Say( 2435-nAjustaA, 0910, "Quantidade "            ,oFont13,100  )
			oBol:Say( 2435-nAjustaA, 1410, "Valor "                 ,oFont13,100  )
			oBol:Say( 2435-nAjustaA, 1730, "Valor do Documento "    ,oFont13,100  )

			oBol:Say( 2460-nAjustaA, 0550, _cCart					, oFont12,100  )   //Carteira
			oBol:Say( 2460-nAjustaA, 0770, "R$"                     , oFont12,100  )
			oBol:Say( 2460-nAjustaA, 2042, TRANSF(SE1->E1_VALOR,"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente

			oBol:Say( 2505-nAjustaA, 0070, "Instruções "            ,oFont13,100  )
			oBol:Say( 2505-nAjustaA, 1730, "(-) Desconto/Abatimento "          ,oFont13,100  )
			oBol:Say( 2530-nAjustaA, 0090, se1->e1_hist             ,oFont18,100  )
			If SE1->E1_SALDO # SE1->E1_VALOR
				oBol:Say( 2530-nAjustaA, 2042, TRANSF((SE1->E1_VALOR - SE1->E1_SALDO),"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente
			EndIf
	//		oBol:Say( 2610-nAjustaA, 0240, MsgInstr02               ,oFont18,100  )
	//		oBol:Say( 2645-nAjustaA, 0240, MsgInstr03               ,oFont18,100  )
	//		oBol:Say( 2695-nAjustaA, 0240, MsgInstr04               ,oFont18,100  )
			oBol:Say( 2570-nAjustaA, 0090, "" 						,oFont18,100  )
			oBol:Say( 2610-nAjustaA, 0090, cMsgProte ,oFont18,100  )
			oBol:Say( 2650-nAjustaA, 0090, "COBRAR JUROS DE MORA DE R$ "+njuros+" AO DIA." ,oFont18,100  )
			oBol:Say( 2700-nAjustaA, 0090, MsgInstr03               ,oFont18,100  )
			If (SE1->E1_VALOR - SE1->E1_SALDO - nAbatim) > 0
					oBol:Say( 2750-nAjustaA, 0090, MsgInstr05               ,oFont18,100  )
			EndIf
			//oBol:Say( 2800-nAjustaA, 0080, "TODAS AS INFORMAÇÕES DESTE BOLETO SÃO DE EXCLUSIVA RESPONSABILIDADE DO BENEFICIÁRIO",oFont18,100  )
			oBol:Say( 2800-nAjustaA, 0090, "SUJEITO A PROTESTO APÓS 7 DIAS CORRIDOS DO VENCIMENTO.",oFont18,100  )

			oBol:Say( 2575-nAjustaA, 1730, "(-) Outras deduções "   ,oFont13,100  )
			oBol:Say( 2645-nAjustaA, 1730, "(+) Mora/Multa/Juros "  ,oFont13,100  )
			oBol:Say( 2715-nAjustaA, 1730, "(+) Outros Acrecimos "  ,oFont13,100  )
			oBol:Say( 2785-nAjustaA, 1730, "(=) Valor Cobrado "     ,oFont13,100  )
			If SE1->E1_SALDO - nAbatim # SE1->E1_VALOR
					oBol:Say( 2795-nAjustaA, 1975, TRANSF(SE1->E1_SALDO - nAbatim,"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente
			EndIf

			oBol:Say( 2850-nAjustaA, 0070, "Pagador"                 ,oFont13,100  )
			oBol:Say( 2890-nAjustaA, 0090, ALLTRIM(SE1->E1_CLIENTE) + " - " + ALLTRIM(cNome)+"  CNPJ/CPF:"+transform(SA1->A1_CGC,"@R 99.999.999/9999-99") , oFont12,100  )

			IF  Empty(SA1->A1_ENDCOB)
				oBol:Say( 2930-nAjustaA, 0090, ALLTRIM(SA1->A1_END), oFont12,100)
				oBol:Say( 2970-nAjustaA, 0090, TRANSFORM(SA1->A1_CEP,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRRO)+" - "+ALLTRIM(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont12,100  )
			ELSE
				oBol:Say( 2930-nAjustaA, 0090, ALLTRIM(SA1->A1_ENDCOB), oFont12,100)
				oBol:Say( 2970-nAjustaA, 0090, TRANSFORM(SA1->A1_CEPC,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRROC)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont12,100  )
			ENDIF

			oBol:Say( 3010-nAjustaA, 0070, "Data/Assinatura"                 ,oFont13,100  )
			oBol:Say( 3010-nAjustaA, 1860, SE1->E1_VEND1,oFont18,100  )

			oBol:Say( 2850-nAjustaA, 1900, "Recibo de Entrega"    ,oFont3,100  )


			//******************************************
			//  MONTA RECIBO DO SACADO -970
			//******************************************

			// Monta linhas horizontais
			oBol:Line(2220-nAjustaB, 0050, 2220-nAjustaB, 2380)

			oBol:Line(2290-nAjustaB, 0050, 2291-nAjustaB, 2380)
			oBol:Line(2360-nAjustaB, 0050, 2361-nAjustaB, 2380)
			oBol:Line(2430-nAjustaB, 0050, 2431-nAjustaB, 2380)
			oBol:Line(2500-nAjustaB, 0050, 2501-nAjustaB, 2380)

			oBol:Line(2570-nAjustaB, 1720, 2571-nAjustaB, 2380)
			oBol:Line(2640-nAjustaB, 1720, 2641-nAjustaB, 2380)
			oBol:Line(2710-nAjustaB, 1720, 2711-nAjustaB, 2380)
			oBol:Line(2780-nAjustaB, 1720, 2781-nAjustaB, 2380)

			oBol:Line(2845-nAjustaB, 0050, 2846-nAjustaB, 2380)

			oBol:Line(3050-nAjustaB, 0050, 3050-nAjustaB, 2380)
			oBol:Line(3050-nAjustaB+160, 0000, 3050-nAjustaB+160, 2600)

			// Monta linha verticais
			oBol:Line(2135-nAjustaB, 0560, 2215-nAjustaB, 0561) 
			oBol:Line(2135-nAjustaB, 0561, 2215-nAjustaB, 0562)
			oBol:Line(2135-nAjustaB, 0563, 2215-nAjustaB, 0564)
			oBol:Line(2135-nAjustaB, 0740, 2215-nAjustaB, 0741)
			oBol:Line(2135-nAjustaB, 0741, 2215-nAjustaB, 0742)
			oBol:Line(2135-nAjustaB, 0743, 2215-nAjustaB, 0744)

			oBol:Line(2220-nAjustaB, 1720, 2845-nAjustaB, 1721) 

			oBol:Line(2360-nAjustaB, 0500, 2501-nAjustaB, 0501)
			oBol:Line(2360-nAjustaB, 0900, 2501-nAjustaB, 0901)
			oBol:Line(2360-nAjustaB, 1100, 2431-nAjustaB, 1101)
			oBol:Line(2360-nAjustaB, 1400, 2501-nAjustaB, 1401)

			oBol:Line(2430-nAjustaB, 0700, 2501-nAjustaB, 0701)

			oBol:Say( 2150-nAjustaB, 0050, "BANCO ITAU S.A.",oFont21,100) // 2035
			oBol:Say( 2150-nAjustaB, 0580, "341-7"                  ,oFont21,100) // 2035
			oBol:Say( 2155-nAjustaB, 0800, cLinha                   ,oFont21,100) // 2040   17

			oBol:Say( 2225-nAjustaB, 0070, "Local de Pagamento "    ,oFont13,100  ) // 2110 (+115)
			oBol:Say( 2225-nAjustaB, 1730, "Data de Vencimento "            ,oFont13,100  )
			oBol:Say( 2240-nAjustaB, 0090, "ATÉ VENCIMENTO EM QUALQUER BANCO OU CORRESPONDENTE NÃO BANCÁRIO. APÓS VENCIMENTO",oFont14,100  )   //Cedente
			oBol:Say( 2260-nAjustaB, 0090, "ACESSE ITAU.COM/BOLETOS E PAGUE EM QUALQUER BANCO OU CORRESPONDENTE NÃO BANCÁRIO",oFont14,100  )   //Cedente
			oBol:Say( 2250-nAjustaB, 2075, DTOC(SE1->E1_VENCTO)     ,oFont22,100  )   //Vencimento do Titulo

			oBol:Say( 2295-nAjustaB, 0070, "Nome do Benefifiário / CNPJ / CPF / Endereço: ",oFont13,100  )
			oBol:Say( 2295-nAjustaB, 1730, "Agência/Codigo Benefifiário "        ,oFont13,100  )
			oBol:Say( 2320-nAjustaB, 0090, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Cedente
			oBol:Say( 2320-nAjustaB, 1990, cCodCedBol,oFont12,100  )

			oBol:Say( 2365-nAjustaB, 0070, "Data Documento "        ,oFont13,100  )
			oBol:Say( 2365-nAjustaB, 0510, "Nº. Documento "         ,oFont13,100  )
			oBol:Say( 2365-nAjustaB, 0910, "Especie Doc. "          ,oFont13,100  )
			oBol:Say( 2365-nAjustaB, 1110, "Aceite "                ,oFont13,100  )
			oBol:Say( 2365-nAjustaB, 1410, "Data do Processamento " ,oFont13,100  )
			oBol:Say( 2365-nAjustaB, 1730, "Nosso Numero "          ,oFont13,100  )

			oBol:Say( 2390-nAjustaB, 0090, DTOC(SE1->E1_EMISSAO)       , oFont12,100  )
			oBol:Say( 2390-nAjustaB, 0540, SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA , oFont12,100  )
			oBol:Say( 2390-nAjustaB, 0970, "DM"                     , oFont12,100  )
			oBol:Say( 2390-nAjustaB, 1230, "Não"                    , oFont12,100  )
			oBol:Say( 2390-nAjustaB, 1440, DTOC(DDATABASE)          , oFont12,100  )
			oBol:Say( 2390-nAjustaB, 1945, _cCart+"/"+NOSSONUM+"-"+DVN , oFont12,100  )

			oBol:Say( 2435-nAjustaB, 0070, "Uso do Banco "          ,oFont13,100  )
			oBol:Say( 2435-nAjustaB, 0510, "Carteira "			   ,oFont13,100  )
			oBol:Say( 2435-nAjustaB, 0710, "Especie "               ,oFont13,100  )
			oBol:Say( 2435-nAjustaB, 0910, "Quantidade "            ,oFont13,100  )
			oBol:Say( 2435-nAjustaB, 1410, "Valor "                 ,oFont13,100  )
			oBol:Say( 2435-nAjustaB, 1730, "Valor do Documento "    ,oFont13,100  )

			oBol:Say( 2460-nAjustaB, 0550, _cCart					, oFont12,100  )   //Carteira
			oBol:Say( 2460-nAjustaB, 0770, "R$"                     , oFont12,100  )
			oBol:Say( 2460-nAjustaB, 2042, TRANSF(SE1->E1_VALOR,"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente

			oBol:Say( 2505-nAjustaB, 0070, "Instruções "            ,oFont13,100  )
			oBol:Say( 2505-nAjustaB, 1730, "(-) Desconto/Abatimento "          ,oFont13,100  )
			oBol:Say( 2530-nAjustaB, 0090, se1->e1_hist             ,oFont18,100  )
			If SE1->E1_SALDO # SE1->E1_VALOR
				oBol:Say( 2530-nAjustaB, 2042, TRANSF((SE1->E1_VALOR - SE1->E1_SALDO),"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente
			EndIf

	//		oBol:Say( 2610-nAjustaB, 0240, MsgInstr02               ,oFont18,100  )
	//		oBol:Say( 2645-nAjustaB, 0240, MsgInstr03               ,oFont18,100  )
	//		oBol:Say( 2695-nAjustaB, 0240, MsgInstr04               ,oFont18,100  )
			oBol:Say( 2570-nAjustaB, 0090, "" 						,oFont18,100  )
			oBol:Say( 2610-nAjustaB, 0090, cMsgProte ,oFont18,100  )
			oBol:Say( 2650-nAjustaB, 0090, "COBRAR JUROS DE MORA DE R$ "+njuros+" AO DIA." ,oFont18,100  )
			oBol:Say( 2700-nAjustaB, 0090, MsgInstr03               ,oFont18,100  )
			If (SE1->E1_VALOR - SE1->E1_SALDO - nAbatim) > 0
					oBol:Say( 2750-nAjustaB, 0090, MsgInstr05               ,oFont18,100  )
			EndIf
			oBol:Say( 2800-nAjustaB, 0090, "SUJEITO A PROTESTO APÓS 7 DIAS CORRIDOS DO VENCIMENTO.",oFont18,100  )

			oBol:Say( 2575-nAjustaB, 1730, "(-) Outras deduções "   ,oFont13,100  )
			oBol:Say( 2645-nAjustaB, 1730, "(+) Mora/Multa/Juros "  ,oFont13,100  )
			oBol:Say( 2715-nAjustaB, 1730, "(+) Outros Acrecimos "  ,oFont13,100  )
			oBol:Say( 2785-nAjustaB, 1730, "(=) Valor Cobrado "     ,oFont13,100  )
			If SE1->E1_SALDO - nAbatim # SE1->E1_VALOR
					oBol:Say( 2795-nAjustaB, 1975, TRANSF(SE1->E1_SALDO - nAbatim,"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente
			EndIf

			oBol:Say( 2850-nAjustaB, 0070, "Pagador"                 ,oFont13,100  )
			oBol:Say( 2890-nAjustaB, 0090, ALLTRIM(SE1->E1_CLIENTE) + " - " + ALLTRIM(cNome)+"  CNPJ/CPF:"+transform(SA1->A1_CGC,"@R 99.999.999/9999-99") , oFont12,100  )

			IF  Empty(SA1->A1_ENDCOB)
				oBol:Say( 2930-nAjustaB, 0090, ALLTRIM(SA1->A1_END), oFont12,100)
				oBol:Say( 2970-nAjustaB, 0090, TRANSFORM(SA1->A1_CEP,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRRO)+" - "+ALLTRIM(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont12,100  )
			ELSE
				oBol:Say( 2930-nAjustaB, 0090, ALLTRIM(SA1->A1_ENDCOB), oFont12,100)
				oBol:Say( 2970-nAjustaB, 0090, TRANSFORM(SA1->A1_CEPC,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRROC)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont12,100  )
			ENDIF

			oBol:Say( 3010-nAjustaB, 0070, "Sacador/Avalista"                 ,oFont13,100  )
			oBol:Say( 3010-nAjustaB, 0090, "",oFont12,100  )   

			oBol:Say( 3000-nAjustaB, 1750, "Autenticação Mecânica"   ,oFont13,100  ) 
			oBol:Say( 2850-nAjustaB, 1900, "Recibo do Pagador"    ,oFont3,100  )


			//******************************************
			//  MONTA FICHA COMPENSAÇÃO    +560
			//******************************************

			// Monta linhas horizontais
			oBol:Line(2220-nAjustaC, 0050, 2220-nAjustaC, 2380)

			oBol:Line(2290-nAjustaC, 0050, 2291-nAjustaC, 2380)
			oBol:Line(2360-nAjustaC, 0050, 2361-nAjustaC, 2380)
			oBol:Line(2430-nAjustaC, 0050, 2431-nAjustaC, 2380)
			oBol:Line(2500-nAjustaC, 0050, 2501-nAjustaC, 2380)

			oBol:Line(2570-nAjustaC, 1720, 2571-nAjustaC, 2380)
			oBol:Line(2640-nAjustaC, 1720, 2641-nAjustaC, 2380)
			oBol:Line(2710-nAjustaC, 1720, 2711-nAjustaC, 2380)
			oBol:Line(2780-nAjustaC, 1720, 2781-nAjustaC, 2380)

			oBol:Line(2845-nAjustaC, 0050, 2846-nAjustaC, 2380)

			oBol:Line(3050-nAjustaC, 0050, 3050-nAjustaC, 2380)
			//oBol:Line(3050-nAjustaC+160, 0000, 3050-nAjustaC+160, 2600)

			// Monta linha verticais
			oBol:Line(2135-nAjustaC, 0560, 2215-nAjustaC, 0561) 
			oBol:Line(2135-nAjustaC, 0561, 2215-nAjustaC, 0562)
			oBol:Line(2135-nAjustaC, 0563, 2215-nAjustaC, 0564)
			oBol:Line(2135-nAjustaC, 0740, 2215-nAjustaC, 0741)
			oBol:Line(2135-nAjustaC, 0741, 2215-nAjustaC, 0742)
			oBol:Line(2135-nAjustaC, 0743, 2215-nAjustaC, 0744)

			oBol:Line(2220-nAjustaC, 1720, 2845-nAjustaC, 1721) 

			oBol:Line(2360-nAjustaC, 0500, 2501-nAjustaC, 0501)
			oBol:Line(2360-nAjustaC, 0900, 2501-nAjustaC, 0901)
			oBol:Line(2360-nAjustaC, 1100, 2431-nAjustaC, 1101)
			oBol:Line(2360-nAjustaC, 1400, 2501-nAjustaC, 1401)

			oBol:Line(2430-nAjustaC, 0700, 2501-nAjustaC, 0701)

			oBol:Say( 2150-nAjustaC, 0050, "BANCO ITAU S.A.",oFont21,100)
			oBol:Say( 2150-nAjustaC, 0580, "341-7"                  ,oFont21,100) // 2035
			oBol:Say( 2155-nAjustaC, 0800, cLinha                   ,oFont21,100) // 2040   17

			oBol:Say( 2225-nAjustaC, 0070, "Local de Pagamento "    ,oFont13,100  ) // 2110 (+115)
			oBol:Say( 2225-nAjustaC, 1730, "Data de Vencimento "            ,oFont13,100  )
			oBol:Say( 2240-nAjustaC, 0090, "ATÉ VENCIMENTO EM QUALQUER BANCO OU CORRESPONDENTE NÃO BANCÁRIO. APÓS VENCIMENTO",oFont14,100  )   //Cedente
			oBol:Say( 2260-nAjustaC, 0090, "ACESSE ITAU.COM/BOLETOS E PAGUE EM QUALQUER BANCO OU CORRESPONDENTE NÃO BANCÁRIO",oFont14,100  )   //Cedente
			oBol:Say( 2250-nAjustaC, 2075, DTOC(SE1->E1_VENCTO)     ,oFont22,100  )   //Vencimento do Titulo

			oBol:Say( 2295-nAjustaC, 0070, "Nome do Benefifiário / CNPJ / CPF / Endereço: ",oFont13,100  )
			oBol:Say( 2295-nAjustaC, 1730, "Agência/Codigo Benefifiário "        ,oFont13,100  )
			oBol:Say( 2320-nAjustaC, 0090, ALLTRIM(SM0->M0_NOMECOM) +" CNPJ: "+transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),oFont12,100  )   //Cedente
			oBol:Say( 2320-nAjustaC, 1990, cCodCedBol,oFont12,100  )

			oBol:Say( 2365-nAjustaC, 0070, "Data Documento "        ,oFont13,100  )
			oBol:Say( 2365-nAjustaC, 0510, "Nº. Documento "         ,oFont13,100  )
			oBol:Say( 2365-nAjustaC, 0910, "Especie Doc. "          ,oFont13,100  )
			oBol:Say( 2365-nAjustaC, 1110, "Aceite "                ,oFont13,100  )
			oBol:Say( 2365-nAjustaC, 1410, "Data do Processamento " ,oFont13,100  )
			oBol:Say( 2365-nAjustaC, 1730, "Nosso Numero "          ,oFont13,100  )

			oBol:Say( 2390-nAjustaC, 0090, DTOC(SE1->E1_EMISSAO)       , oFont12,100  )
			oBol:Say( 2390-nAjustaC, 0540, SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA , oFont12,100  )
			oBol:Say( 2390-nAjustaC, 0970, "DM"                     , oFont12,100  )
			oBol:Say( 2390-nAjustaC, 1230, "Não"                    , oFont12,100  )
			oBol:Say( 2390-nAjustaC, 1440, DTOC(DDATABASE)          , oFont12,100  )
			oBol:Say( 2390-nAjustaC, 1945, _cCart+"/"+NOSSONUM+"-"+DVN , oFont12,100  )

			oBol:Say( 2435-nAjustaC, 0070, "Uso do Banco "          ,oFont13,100  )
			oBol:Say( 2435-nAjustaC, 0510, "Carteira "			   ,oFont13,100  )
			oBol:Say( 2435-nAjustaC, 0710, "Especie "               ,oFont13,100  )
			oBol:Say( 2435-nAjustaC, 0910, "Quantidade "            ,oFont13,100  )
			oBol:Say( 2435-nAjustaC, 1410, "Valor "                 ,oFont13,100  )
			oBol:Say( 2435-nAjustaC, 1730, "Valor do Documento "    ,oFont13,100  )

			oBol:Say( 2460-nAjustaC, 0550, _cCart					, oFont12,100  )   //Carteira
			oBol:Say( 2460-nAjustaC, 0770, "R$"                     , oFont12,100  )
			oBol:Say( 2460-nAjustaC, 2042, TRANSF(SE1->E1_VALOR,"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente

			oBol:Say( 2505-nAjustaC, 0070, "Instruções "            ,oFont13,100  )
			oBol:Say( 2505-nAjustaC, 1730, "(-) Desconto/Abatimento "          ,oFont13,100  )
			oBol:Say( 2530-nAjustaC, 0090, se1->e1_hist             ,oFont18,100  )
			If SE1->E1_SALDO # SE1->E1_VALOR
				oBol:Say( 2530-nAjustaB, 2042, TRANSF((SE1->E1_VALOR - SE1->E1_SALDO),"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente
			EndIf

	//		oBol:Say( 2610+nAjustaC, 0240, MsgInstr02               ,oFont18,100  )
	//		oBol:Say( 2645+nAjustaC, 0240, MsgInstr03               ,oFont18,100  )
	//		oBol:Say( 2695+nAjustaC, 0240, MsgInstr04               ,oFont18,100  )
			oBol:Say( 2570-nAjustaC, 0090, "" 						,oFont18,100  )
			oBol:Say( 2610-nAjustaC, 0090, cMsgProte ,oFont18,100  )
			oBol:Say( 2650-nAjustaC, 0090, "COBRAR JUROS DE MORA DE R$ "+njuros+" AO DIA." ,oFont18,100  )
			oBol:Say( 2700-nAjustaC, 0090, MsgInstr03               ,oFont18,100  )
			If (SE1->E1_VALOR - SE1->E1_SALDO - nAbatim) > 0
					oBol:Say( 2750-nAjustaC, 0090, MsgInstr05               ,oFont18,100  )
			EndIf
			oBol:Say( 2800-nAjustaC, 0090, "SUJEITO A PROTESTO APÓS 7 DIAS CORRIDOS DO VENCIMENTO.",oFont18,100  )

			oBol:Say( 2575-nAjustaC, 1730, "(-) Outras deduções "   ,oFont13,100  )
			oBol:Say( 2645-nAjustaC, 1730, "(+) Mora/Multa/Juros "  ,oFont13,100  )
			oBol:Say( 2715-nAjustaC, 1730, "(+) Outros Acrecimos "  ,oFont13,100  )
			oBol:Say( 2785-nAjustaC, 1730, "(=) Valor Cobrado "     ,oFont13,100  )
			If SE1->E1_SALDO - nAbatim # SE1->E1_VALOR
					oBol:Say( 2795-nAjustaC, 1975, TRANSF(SE1->E1_SALDO - nAbatim,"@E 999,999.99") , oFont12,100  )   //Codigo do Cedente
			EndIf

			oBol:Say( 2850-nAjustaC, 0070, "Pagador"                 ,oFont13,100  )
			oBol:Say( 2890-nAjustaC, 0090, ALLTRIM(SE1->E1_CLIENTE) + " - " + ALLTRIM(cNome)+"  CNPJ/CPF:"+transform(SA1->A1_CGC,"@R 99.999.999/9999-99") , oFont12,100  )

			IF  Empty(SA1->A1_ENDCOB)
				oBol:Say( 2930-nAjustaC, 0090, ALLTRIM(SA1->A1_END), oFont12,100)
				oBol:Say( 2970-nAjustaC, 0090, TRANSFORM(SA1->A1_CEP,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRRO)+" - "+ALLTRIM(SA1->A1_MUN)+" - "+SA1->A1_EST, oFont12,100  )
			ELSE
				oBol:Say( 2930-nAjustaC, 0090, ALLTRIM(SA1->A1_ENDCOB), oFont12,100)
				oBol:Say( 2970-nAjustaC, 0090, TRANSFORM(SA1->A1_CEPC,"@R 99999-999")+" - "+ALLTRIM(SA1->A1_BAIRROC)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+SA1->A1_ESTC, oFont12,100  )
			ENDIF

			oBol:Say( 3010-nAjustaC, 0070, "Sacador/Avalista"                 ,oFont13,100  )
			oBol:Say( 3010-nAjustaC, 0090, "",oFont12,100  )   

			oBol:Say( 3050-nAjustaC, 1900, "Ficha de Compensação"    ,oFont3,100  )
			oBol:Say( 3085-nAjustaC, 1750, "Autenticação Mecânica"   ,oFont13,100  ) 

	/*
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Fun‡…o    ³MSBAR       ³ Autor ³ ALEX SANDRO VALARIO ³ Data ³  06/99   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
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
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	*/
			MSBAR3("INT25",26.5 , 1.0 ,cBarraFim,oBol,.f.,NIL,.T.,0.0295,1.6,NIL,NIL,"C",.f.) //28.0

			oBol:EndPage()
		EndIf //LMB

		//  GRAVACAO DO NOSSO NUMERO NO SE1 E NO SEE
		If SE1->E1_IMPRESS <> "S"
			RecLock("SE1",.F.)
			SE1->E1_IMPRESS := "S"
			MsUnlock()
		ENDIF

		dbSelectArea("SE1")
		dbSkip()
		//SE1->(dbSkip())
		//Loop
	End

endif

//LMB
If lUsaNGF
	//Avaliar laço com sleep para verificar se EA_TRANS='S', se n tiver rodado job ai aciona a U_VDCOMBAN
	If !lImpdnovo
		U_VDCOMBAN() //Comunica banco
	EndIf
	
	If Len(aKeysSEA) > 0
		U_VDIMPBOL(aKeysSEA)
	EndIf
Else 
	oBol:Print()
	SetPgEject(.F.)
	MS_Flush()
EndIf
Set(_SET_DATEFORMAT,cSet)

RETURN(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±³Fun‡…o    ³ BOLLINDIG³ Autor ³ Marcelo B. Abe        ³ Data ³ 25.04.95 ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡…o ³ Faz o Calculo da Linha Digitavel.                          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ BOLLINDIG                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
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

// banco+moeda+(nosso numero,1,5)
//cCampo:=SE1->E1_PORTADO+if(SE1->E1_MOEDA==1,'9','0')+SUBS(cBarra,19,5)
	cCampo:=SE1->E1_PORTADO+if(SE1->E1_MOEDA==1,'9','0')+SUBS(cBarra,19,5)
	Digito()
//cLinha:=cLinha+SE1->E1_PORTADO+If(SE1->E1_MOEDA==1,'9','0')+Subs(cBarra,19,1)+"."+Subs(cBarra,20,4)+Str(nDigito,1)+Space(2)
	cLinha:=cLinha+SE1->E1_PORTADO+If(SE1->E1_MOEDA==1,'9','0')+Subs(cBarra,19,1)+"."+Subs(cBarra,20,4)+Str(nDigito,1)+Space(2)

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
//cLinha:=cLinha+"00005"+"."+"53218"+Str(nDigito,1)+Space(2)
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
	************************

	LOCAL I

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

	nResto := MOD(ncont,11)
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
	cDvn := ""

	nSoma1 := strzero(val(subs(SA6->A6_agencia,01,1))	*1,2)
	nSoma2 := strzero(val(subs(SA6->A6_agencia,02,1))	*2,2)
	nSoma3 := strzero(val(subs(SA6->A6_agencia,03,1))	*1,2)
	nSoma4 := strzero(val(subs(SA6->A6_agencia,04,1))	*2,2)
	nSoma5 := strzero(val(subs(SA6->A6_numcon,01,1)) 	*1,2)
	nSoma6 := strzero(val(subs(SA6->A6_numcon,02,1)) 	*2,2)
	nSoma7 := strzero(val(subs(SA6->A6_numcon,03,1)) 	*1,2)
	nSoma8 := strzero(val(subs(SA6->A6_numcon,04,1)) 	*2,2)
	nSoma9 := strzero(val(subs(SA6->A6_numcon,05,1)) 	*1,2)
	nSomaA := strzero(val(subs(_cCart,01,1))       		*2,2)
	nSomaB := strzero(val(subs(_cCart,02,1))       		*1,2)
	nSomaC := strzero(val(subs(_cCart,03,1))       		*2,2)
	nSomaD := strzero(val(subs(nossonum,01,1))       	*1,2)
	nSomaE := strzero(val(subs(nossonum,02,1))       	*2,2)
	nSomaF := strzero(val(subs(nossonum,03,1))       	*1,2)
	nSomaG := strzero(val(subs(nossonum,04,1))       	*2,2)
	nSomaH := strzero(val(subs(nossonum,05,1))       	*1,2)
	nSomaI := strzero(val(subs(nossonum,06,1))       	*2,2)
	nSomaJ := strzero(val(subs(nossonum,07,1))       	*1,2)
	nSomaK := strzero(val(subs(nossonum,08,1))       	*2,2)

	nSoma1 := val(subs(nSoma1,1,1)) + val(subs(nSoma1,2,1))
	nSoma2 := val(subs(nSoma2,1,1)) + val(subs(nSoma2,2,1))
	nSoma3 := val(subs(nSoma3,1,1)) + val(subs(nSoma3,2,1))
	nSoma4 := val(subs(nSoma4,1,1)) + val(subs(nSoma4,2,1))
	nSoma5 := val(subs(nSoma5,1,1)) + val(subs(nSoma5,2,1))
	nSoma6 := val(subs(nSoma6,1,1)) + val(subs(nSoma6,2,1))
	nSoma7 := val(subs(nSoma7,1,1)) + val(subs(nSoma7,2,1))
	nSoma8 := val(subs(nSoma8,1,1)) + val(subs(nSoma8,2,1))
	nSoma9 := val(subs(nSoma9,1,1)) + val(subs(nSoma9,2,1))
	nSomaA := val(subs(nSomaA,1,1)) + val(subs(nSomaA,2,1))
	nSomaB := val(subs(nSomaB,1,1)) + val(subs(nSomaB,2,1))
	nSomaC := val(subs(nSomaC,1,1)) + val(subs(nSomaC,2,1))
	nSomaD := val(subs(nSomaD,1,1)) + val(subs(nSomaD,2,1))
	nSomaE := val(subs(nSomaE,1,1)) + val(subs(nSomaE,2,1))
	nSomaF := val(subs(nSomaF,1,1)) + val(subs(nSomaF,2,1))
	nSomaG := val(subs(nSomaG,1,1)) + val(subs(nSomaG,2,1))
	nSomaH := val(subs(nSomaH,1,1)) + val(subs(nSomaH,2,1))
	nSomaI := val(subs(nSomaI,1,1)) + val(subs(nSomaI,2,1))
	nSomaJ := val(subs(nSomaJ,1,1)) + val(subs(nSomaJ,2,1))
	nSomaK := val(subs(nSomaK,1,1)) + val(subs(nSomaK,2,1))

	cDigito := mod(nSoma1+nSoma2+nSoma3+nSoma4+nSoma5+nSoma6+nSoma7+;
		nSoma8+nSoma9+nSomaA+nSomaB+nSomaC+nSomaD+nSomaE+;
		nSomaF+nSomaG+nSomaH+nSomaI+nSomaJ+nSomaK,10)

	cDvn   := iif(cDigito == 0, "0", strzero((10 - cDigito),1))

Return(cDvn)



/*
nCont:=0
cBarraImp3 	:= space(11)
cBarraImp3	:= Subs(cBarra,19,11)
CalNosso()
nCont1  := int(nCont  / 11)
nCont2	:= ncont1 * 11
nResto  := ncont - ncont2
	if nResto == 10
	nResto := "X"
	cBarraImp4 := cBarraImp3 + "X"
	Return("X")
	else
	cBarraImp4 := cBarraImp3 + strzero(nResto,1)
	Return(strzero(nResto,1))
	EndIf
*/

//========================================================================
// CALCNOSSO
//========================================================================
Static Function CalNosso
	*******************************
	nCont	:= 0
	nCont	:= nCont+(Val(Subs(cBarraImp3,11,1))*9)
	nCont	:= nCont+(Val(Subs(cBarraImp3,10,1))*8)
	nCont	:= nCont+(Val(Subs(cBarraImp3,09,1))*7)
	nCont	:= nCont+(Val(Subs(cBarraImp3,08,1))*6)
	nCont	:= nCont+(Val(Subs(cBarraImp3,07,1))*5)
	nCont	:= nCont+(Val(Subs(cBarraImp3,06,1))*4)
	nCont	:= nCont+(Val(Subs(cBarraImp3,05,1))*3)
	nCont	:= nCont+(Val(Subs(cBarraImp3,04,1))*2)
	nCont	:= nCont+(Val(Subs(cBarraImp3,03,1))*9)
	nCont	:= nCont+(Val(Subs(cBarraImp3,02,1))*8)
	nCont	:= nCont+(Val(Subs(cBarraImp3,01,1))*7)

Return

Static Function BOL005BORD(aBolsNGF)
	*****************************

	Local lUsaNGF := SuperGetMv("VD_NGF001", .F., .T.) //LMB

	cBordero	:= "I"+subs(dtos(ddatabase),4,1)+subs(dtos(ddatabase),5,2)+subs(dtos(ddatabase),7,2)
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

//-- LMB
If lUsaNGF
	SEA->EA_TRANSF   := ""
	SEA->EA_SALDO    := SE1->E1_SALDO
	SEA->EA_ORIGEM   := "FINA060"
	SEA->EA_SUBCTA   := SEE->EE_SUBCTA
	SEA->EA_ESPECIE  := "01"
	SEA->EA_BORAPI   := "S"
	SEA->EA_SITUACA  := "1"
	SEA->EA_FILORIG  := xFilial("SE1")

	cKeySEA := xfilial('SEA')+cBordero+se1->e1_prefixo+se1->e1_num+se1->e1_parcela+se1->e1_tipo
	AAdd(aBolsNGF, cKeySEA)

EndIf


	msunlock('SEA')
Return
