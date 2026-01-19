#INCLUDE "PROTHEUS.CH"
#INCLUDE "AVPRINT.CH"
#INCLUDE "FONT.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บQIER902   บAutor  บRogerio Aparecido   บ Data บ  13/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บRelatorio - Certificado de Analises    - OFICIAL 12/12/12   บฑฑ
ฑฑบ          บ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บ Especifico Resinar Materiais Compostos                     บฑฑ
ฑฑฬออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAltera็ใo บ George Silva Rodrigues                                     บฑฑ
ฑฑศออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER FUNCTION QIER902()

	Private oPrn		:= NIL
	Private oFont1		:= NIL
	Private oFont2		:= NIL
	Private oFont3		:= NIL
	Private oFont4		:= NIL
	Private nMrg		:= 0080
	Private nAltEns		:= 0570
	Private aArea		:= GetArea()
	Private cTitulo 	:= "Certificado de Anแlises"
	Private nEnsaios	:= 0
	Private cPerg		:= "QER901"

	//Define tipo de fonte
	DEFINE FONT oFont1 NAME "Arial" BOLD SIZE 0,20 OF oPrn
	DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 0,10 OF oPrn    // 12-> 10    - George 12/12/12
	DEFINE FONT oFont3 NAME "Arial" SIZE 0,7 OF oPrn
	DEFINE FONT oFont4 NAME "Tahoma" SIZE 0,8 OF oPrn
	//
	If SM0->M0_CODIGO = "01" .OR. SM0->M0_CODIGO = "03"
		MsgBox("Esta empresa nใo possui Certificado de Analise !","A T E N C A O","ALERT")
	ElseIf SM0->M0_CODIGO == "02"
		AjustaSX1()
		// VERIFICA SE O RELATORIO ESTA SENDO CHAMADO ATRAVES
		If Upper(AllTrim(FunName())) == "TESTEP" 	     // CERTIFICADO NEW
			oPrn := TMSPrinter():New(cTitulo)			// SERAO PASSADOS ATRAVES DO PONTO DE ENTRADA.
			oPrn:SetPortrait()
			U_TESTEP2()
			//	oPrn:Preview()
		Else
			oPrn := TMSPrinter():New(cTitulo)
			oPrn:SetPortrait()
			U_TESTEP2()
			//	oPrn:Preview()
		EndIf
	ElseIf SM0->M0_CODIGO = "04" .OR. SM0->M0_CODIGO = "05"         // GEORGE 28/11/16
		AjustaSX1()
		// VERIFICA SE O RELATORIO ESTA SENDO CHAMADO ATRAVES
		If Upper(AllTrim(FunName())) == "QIER902"
			oPrn := TMSPrinter():New(cTitulo)			// SERAO PASSADOS ATRAVES DO PONTO DE ENTRADA.
			oPrn:SetPortrait()
			U_TESTEP2()
			//	oPrn:Preview()
		Else
			oPrn := TMSPrinter():New(cTitulo)
			oPrn:SetPortrait()
			U_TESTEP2()
			//	oPrn:Preview()
		EndIf
	ENDIF

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTESTEP2	บAutor  ณMarcio Dias         บ Data ณ  02/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPosiciona as tabelas e grava nas variaveis conforme parame- บฑฑ
ฑฑบ          ณtros passados pelo usuario via Pergunte()                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Arinos                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TESTEP2()
	Local cTempZ2 		:= ""
	Private aEnsaios	:= {}
	Private cLie		:= ""
	Private cLse		:= ""
	Private aArea		:= GetArea()
	Private cLab        := ""
	Private cFabr 		:= ""
	Private _cObs 		:= ""
	PRIVATE aEstru      :={}
	PRIVATE cNumProd    := ""
	PRIVATE cTmpqtd     := 0
	Pergunte("QER901")

	// apontar o lote em Z2, apontar Z1 e alimentar o array de ensaios
	dbselectarea("SZ2")
	dbsetorder(2)
	if !(dbseek(xfilial("SZ2")+mv_par01))
		msgalert("Lote Nao Encontrado "+mv_par01)
		return
	endif
	cTempOp := Z2_NUM     	   	//tenho o numero da ordem de producao
	cTemProd:= Z2_PRODUTO      	//produto
	cTmpqtd := Z2_QUANT         //QTD
	//
	// George -- Se o produto for Bi-Componente pego seus produtos filhos
	//
	IF SUBSTR(cTemprod, 1,2) = "91"
		dbselectarea("SC2")
		dbsetorder(9)
		dbseek(xfilial("SC2")+cTempOp)
		WHILE !EOF() .and. alltrim(cTempOp) == alltrim(C2_Num)
			AADD(aEstru,{C2_SEQUEN+"|"+C2_PRODUTO+"|"+POSICIONE("SB1",1,XFILIAL("SB1")+C2_PRODUTO,"B1_ESPECIF")+"|"+U_MISTURA1(C2_NUM,C2_ITEM,C2_SEQUEN,cTemProd)+"|"+C2_UM})     //STR(C2_QUANT,12,2)
			dbskip()
		ENDDO
	ELSE
		AADD(aEstru,{"NC"})
	ENDIF

	dbselectarea("SZ2")
	dbsetorder(2)

	// informacoes da tabela SZ1 = valores validos por produto
	// informacoes da tabela SZ2 = valores obtidos por lote de produto

	resultadoparc := 0
	resultado := 3
	cDescr := ""
	cUn    := ""

	dbselectarea("SZ1")
	if dbseek(xfilial("SZ1")+cTemProd)
		SB1->(dbseek(xfilial("SB1")+cTemProd))
		//	cDescr := SB1->B1_DESC                // GEORGE 12/12/12
		cDescr := SB1->B1_ESPECIF
		cUn    := SB1->B1_UM
		while sz1->z1_codpro == cTemProd
			IF ALLTRIM(SZ1->Z1_IMPCERT)<>"N" // RAFAEL
				CpoAtual := "Z2_"+ALLTRIM(Z1_CODMET)
				dbselectarea("SZ2")
				sx5->(dbseek(xfilial("SX5")+"ZM"+ALLTRIM(sz1->Z1_CODMET)))
				IF SM0->M0_CODIGO <> "04" .AND. SM0->M0_CODIGO <> "05"     // GSR 29/05/12 // 17/11/16
					if alltrim(sz1->Z1_CODMET) $ "MR007"
						aAdd(aEnsaios,{sx5->x5_DESCri,"M",(&(CpoAtual)),,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
					else
						aAdd(aEnsaios,{sx5->x5_DESCri,"M",str(&(CpoAtual)),,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
					endif
				ELSE
					if alltrim(sz1->Z1_CODMET) $ "MR007,MR010"
						aAdd(aEnsaios,{sx5->x5_DESCri,"M",(&(CpoAtual)),,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
					else
						aAdd(aEnsaios,{sx5->x5_DESCri,"M",Iif(ValType(&(CpoAtual))=="C", Alltrim(&(CpoAtual)),str(&(CpoAtual))) ,,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
					endif
				ENDIF
			ENDIF	//RAFAEL
			dbselectarea("SZ1")
			dbskip()
		end
	endif

	RestArea(aArea)
	Imprime2()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บImprime2  บAutor  บMarcio Dias         บ Data บ  02/09/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บDesenha o relatorio e imprime o valor contido nas variaveis บฑฑ
ฑฑบ          บe no array de ensaios / medicoes                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บEspecifico Arinos                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Imprime2()

	oPrn:StartPage()

	// DESENHA A MOLDURA DA PAGINA
	oPrn:Line(nMrg,nMrg,nMrg,2300) // LINHA HORIZONTAL DE CIMA
	oPrn:Line(nMrg,nMrg,3090,nMrg) // LINHA VERTICAL DA ESQUERDA
	oPrn:Line(nMrg,2300,3090,2300) // LINHA VERTICAL DA DIREITA

	// DESENHA A MOLDURA DO CABECALHO
	//
	IF SM0->M0_CODIGO = "02"                                       // GSR 29/05/12	// 17/11/16
		oPrn:SayBitmap(0100,0200,"resinar.bmp",0300,0200)
	ELSEIF SM0->M0_CODIGO = "04"
		oPrn:SayBitmap(0100,0200,"logo_ananse.bmp",0300,0200)
	ELSEIF SM0->M0_CODIGO = "05"
		oPrn:SayBitmap(0100,0200,"logo_yan.bmp",0300,0200)
	ENDIF
	//
	oPrn:Say(0100,0850,"Certificado de Anแlises"	,oFont1)
	oPrn:Say(0100,1900,"Nบ "+substr(sz2->z2_lote,3,6) ,oFont1)
	oPrn:line(0320,80,0320,2300)

	// DESENHA A MOLDURA DO PRODUTO
	oPrn:Say(0330,0100,"Produto: "+sz2->z2_produto+ "-"+ cDescr ,oFont2)
	oPrn:Say(0330,1410,"Qtd.: "+ str(cTmpqtd,10,2) +" "+cUn,oFont2)       //george de 1400 -> 1410
	//
	//VERIFICO SE O PRODUTO E BI-COMPONENTE
	//
	IF SUBSTR(SZ2->Z2_PRODUTO, 1,2) = "91"
		oPrn:Say(0330,1800,"Lote A+B: "+ sz2->z2_lote,oFont2)
	ELSE
		oPrn:Say(0330,1800,"Lote: "+ sz2->z2_lote,oFont2)
	ENDIF
	oPrn:Line(0390,nMrg,0390,2300)

	IF SUBSTR(SZ2->Z2_PRODUTO, 1,2) = "91"
		FOR A=1 TO len(aestru)
			if substr(aEstru[A][1],1,3) = "002"
				oPrn:Say(0400,0100,"C๓digo: " + ALLTRIM(SUBSTR(aEstru[1][1],5,9)) + "  " + ALLTRIM(SUBSTR(aEstru[1][1],21,80)) ,oFont2)
				oPrn:Say(0400,1810,"Lote: " + ALLTRIM(SUBSTR(aEstru[1][1],102,13)),oFont2)									//george de 1800 -> 1810
			ELSEIF substr(aEstru[A][1],1,3) = "003"
				oPrn:Say(0450,0245,ALLTRIM(SUBSTR(aEstru[2][1],5,9)) + "  " + ALLTRIM(SUBSTR(aEstru[2][1],21,80))  ,oFont2)  //george de  355 ->245
				oPrn:Say(0450,1810,"Lote: " + ALLTRIM(SUBSTR(aEstru[2][1],102,13)) ,oFont2)
			ENDIF
		NEXT A
	ELSE
		oPrn:Say(0400,0100,"C๓digo: NC ",oFont2)
	ENDIF

	oPrn:Line(0500,nMrg,0500,2300)

	montdata := substr(sz2->z2_lote,13,1)
	montdata += substr(sz2->z2_lote,12,1)
	montdata += "/"
	montdata += substr(sz2->z2_lote,11,1)
	montdata += substr(sz2->z2_lote,10,1)
	montdata += "/"
	montdata += substr(sz2->z2_lote,02,1)
	montdata += substr(sz2->z2_lote,01,1)

	oPrn:Say(0510,0100,"Data de Fabrica็ใo: "+montdata	,oFont2) // montar a data a partir do numero do lote
	oPrn:Say(0510,1500,"Prazo de Validade: " +Dtoc(Ctod(montdata)+SB1->B1_PRVALID) ,oFont2) // pegar do campo do z2 ou do cadastro do produto

	//   ALT  DIST ALT  DIST  LINHA DUPLA DO INICIO DO CABEC. DAS ANALISES
	oPrn:Line(0560,nMrg,0560,2300)
	oPrn:Line(0570,nMrg,0570,2300)

	// Caracteristicas do produto
	oPrn:Say(0580,900,"CARACTERอSTICAS DO PRODUTO",oFont2)
	oPrn:Line(0630,nMrg,0630,2300)

	// IMPRESSAO DAS DESCRICOES DAS CAIXAS NO CABECALHO
	oPrn:Say(0640,0420,"Anแlises / Unidade"								,oFont2)
	oPrn:Say(0640,1165,"Resultados"										,oFont2)
	oPrn:Say(0640,1570,"Especifica็ใo"									,oFont2)
	oPrn:Say(0690,1530,"Mํn."											,oFont2)
	oPrn:Say(0690,1750,"Mแx."											,oFont2)
	oPrn:Say(0640,2040,"Norma"											,oFont2)

	//  ALT  DIST ALT  DIST  LINHAS VERTICAIS DO CABEC. DAS ANALISES
	oPrn:Line(0630,1050,0740,1050)
	oPrn:Line(0630,1450,0740,1450)
	oPrn:Line(0685,1675,0740,1675)
	oPrn:Line(0630,1900,0740,1900)

	// ALT  DIST ALT  DIST  LINHAS HORIZ. DO CABEC. "MIN. MAX. NOMINAL"
	oPrn:Line(0685,1450,0685,1900)
	oPrn:Line(0740,nMrg,0740,2300)

	// IMPRESSAO DOS RESULTADOS DOS ENSAIOS
	nAltEns		:= 0740
	For nEnsaios = 1 to Len(aEnsaios)
		oPrn:Line(nAltEns,1050,nAltEns+60,1050)						 		 // LINHAS VERTIC. ENSAIOS
		oPrn:Line(nAltEns,1450,nAltEns+60,1450)
		oPrn:Line(nAltEns,1675,nAltEns+60,1675)

		If aEnsaios[nEnsaios][2] == "M"
			oPrn:Line(nAltEns,1900,nAltEns+60,1900)						 // LINHAS VERTIC. MIN MAX ESPEC.
		EndIf

		oPrn:Say(nAltEns+15,0120,rtrim(aEnsaios[nEnsaios][1])+" / "+Posicione("SAH",1,xfilial("SAH")+aEnsaios[nEnsaios][6],"AH_DESCPO"),oFont4) // DESCR. ENSAIO + UN.MEDIDA

		oPrn:Say(nAltEns+15,1270,alltrim(aEnsaios[nEnsaios][3]) 	,oFont4) // RESULTADO
		oPrn:Say(nAltEns+15,1535,aEnsaios[nEnsaios][8]				,oFont4) // LIM. INFERIOR
		oPrn:Say(nAltEns+15,1765,aEnsaios[nEnsaios][9]				,oFont4) // LIM. SUPERIOR
		oPrn:Say(nAltEns+15,2070,aEnsaios[nEnsaios][5]				,oFont4) // METODO
		nAltEns	:=	nAltEns + 60
		oPrn:Line(nAltEns,nMrg,nAltEns,2300)						 // LINHAS HORIZ. ENSAIOS
	Next

	// Impressao da Rela็ใo da Mistura Peso/Volume
	oPrn:Line(2270,nMrg,2270,2300)
	IF SUBSTR(SZ2->Z2_PRODUTO, 1,2) = "91"
		FOR A=1 TO len(aestru)
			if substr(aEstru[A][1],1,3) = "002"
				oPrn:Say(2315,0520,SUBSTR(aEstru[A][1],21,80),oFont2)
				oPrn:Say(2315,1800,SUBSTR(aEstru[A][1],117,7)+" Kg "+SUBSTR(aEstru[A][1],125,7)+" L",oFont2)
			ELSEIF substr(aEstru[A][1],1,3) = "003"
				oPrn:Say(2425,0520,SUBSTR(aEstru[A][1],21,80),oFont2)
				oPrn:Say(2425,1800,SUBSTR(aEstru[A][1],117,7)+" Kg "+SUBSTR(aEstru[A][1],125,7)+" L",oFont2)
			ENDIF
		NEXT A
	ELSE
		oPrn:Say(2315,0520,"NC",oFont2)
		oPrn:Say(2425,0520,"NC",oFont2)
	ENDIF

	oPrn:Say(2350,0100,"Rela็ใo de Mistura",oFont2)
	oPrn:Line(2390,0500,2390,2300)
	oPrn:Say(2390,0100,"Peso / Volume",oFont2)
	oPrn:Line(2270,0500,2510,0500)
	oPrn:Line(2510,nMrg,2510,2300)
	oPrn:Line(2520,nMrg,2520,2300)
	// Inicio do Rodap้
	oPrn:Say(2530,0100,"Certificado emitido eletronicamente sob responsabilidade do controle de qualidade, dispensa assinatura." ,oFont2)
	oPrn:Line(2590,nMrg,2590,2300)
	IF SM0->M0_CODIGO = "02"       // GSR 29/05/12	// 17/11/16
		oPrn:Say(2600,0100,"Resinar Materiais Compostos Ltda." ,oFont2)
		oPrn:Say(2650,0100,"Tel.:+ 55 11 3140-1515 / Fax: + 55 11 3140-1525" ,oFont2)
		oPrn:Say(2700,0100,"e-mail: resinar@resinar.com.br",oFont2)
		oPrn:Say(2750,0100,"http://www.resinar.com.br",oFont2)
		oPrn:Say(2800,0100,"Rua Bahia, 92 Vila Oriental",oFont2)
		oPrn:Say(2850,0100,"CEP 09941-740 - Diadema - SP - Brasil",oFont2)

		// IMPRESSAO DAS DESCRICOES DAS CAIXAS DO RODAPE
		oPrn:Say(2910,0100,"Data de Emissใo: " + DTOC(dDataBase),oFont2)
		oPrn:Say(2910,1130,"Quํmico Responsแvel:",oFont2) // Assinatura
		oPrn:Say(2910,1700,"Edno Bocardo  " ,oFont2)
		oPrn:Say(2960,1700,"CRQ 01.103.757",oFont2)
		oPrn:Say(3010,1700,"I Regiใo",oFont2)
	ELSEIF SM0->M0_CODIGO = "04"
		// msgalert("A Empresa ้ " + SM0->M0_CODIGO + SM0->M0_FILIAL)
		IF SM0->M0_CODFIL = '01'
			// George 30/04/2015
			/*
			oPrn:Say(2600,0100,"Ananse Quํmica LDTA" ,oFont2)
			oPrn:Say(2650,0100,"Tel.:+ 55 15 3266-3036 " ,oFont2)
			oPrn:Say(2700,0100,"e-mail: ananse@ananse.com.br",oFont2)
			oPrn:Say(2750,0100,"http://www.ananse.com.br",oFont2)
			oPrn:Say(2800,0100,"Av. Paulo Antunes Moreira, 2.225 Distrito Industrial",oFont2)
			oPrn:Say(2850,0100,"CEP 018560-000 - Iper๓ - SP - Brasil",oFont2)
			// IMPRESSAO DAS DESCRICOES DAS CAIXAS DO RODAPE
			oPrn:Say(2910,0100,"Data de Emissใo: " + DTOC(dDataBase),oFont2)
			oPrn:Say(2910,1130,"Quํmico Responsแvel:",oFont2) // Assinatura
			oPrn:Say(2910,1700,"Izabel Cristina Lopes Galvใo" ,oFont2)
			oPrn:Say(2960,1700,"CRQ 004243935",oFont2)
			oPrn:Say(3010,1700,"4บ Regiใo",oFont2)
			*/
			oPrn:Say(2600,0100,"Ananse Quํmica LDTA" ,oFont2)
			oPrn:Say(2650,0100,"Tel.:+ 55 15 3266-3258 " ,oFont2)
			oPrn:Say(2700,0100,"e-mail: ananse@ananse.com.br",oFont2)
			oPrn:Say(2750,0100,"http://www.ananse.com.br",oFont2)
			oPrn:Say(2800,0100,"Av. Jos้ Pedro da Silva, 100 Distrito Industrial",oFont2)
			oPrn:Say(2850,0100,"CEP 018560-000 - Iper๓ - SP - Brasil",oFont2)
			// IMPRESSAO DAS DESCRICOES DAS CAIXAS DO RODAPE
			oPrn:Say(2910,0100,"Data de Emissใo: " + DTOC(dDataBase),oFont2)
			oPrn:Say(2910,1130,"Quํmico Responsแvel:",oFont2) // Assinatura
			oPrn:Say(2910,1700,"Valery Lopes" ,oFont2)
			oPrn:Say(2960,1700,"CRQ 04365077",oFont2)
			oPrn:Say(3010,1700,"4บ Regiใo",oFont2)
		ELSE
			oPrn:Say(2600,0100,"Ananse Quํmica LDTA" ,oFont2)
			oPrn:Say(2650,0100,"Tel.:+ 55 15 3266-3258 " ,oFont2)
			oPrn:Say(2700,0100,"e-mail: ananse@ananse.com.br",oFont2)
			oPrn:Say(2750,0100,"http://www.ananse.com.br",oFont2)
			oPrn:Say(2800,0100,"Av. Jos้ Pedro da Silva, 100 Distrito Industrial",oFont2)
			oPrn:Say(2850,0100,"CEP 018560-000 - Iper๓ - SP - Brasil",oFont2)
			// IMPRESSAO DAS DESCRICOES DAS CAIXAS DO RODAPE
			oPrn:Say(2910,0100,"Data de Emissใo: " + DTOC(dDataBase),oFont2)
			oPrn:Say(2910,1130,"Quํmico Responsแvel:",oFont2) // Assinatura
			oPrn:Say(2910,1700,"Valery Lopes" ,oFont2)
			oPrn:Say(2960,1700,"CRQ 04365077",oFont2)
			oPrn:Say(3010,1700,"4บ Regiใo",oFont2)
		ENDIF
	ELSEIF SM0->M0_CODIGO = "05"
		oPrn:Say(2600,0100,"Yan Quํmica LDTA" ,oFont2)
		oPrn:Say(2650,0100,"Tel.:+ 55 15 3266-3036 " ,oFont2)
		oPrn:Say(2700,0100,"e-mail: yan@yanquimica.com.br",oFont2)
		oPrn:Say(2750,0100,"http://www.yanquimica.com.br",oFont2)
		oPrn:Say(2800,0100,"Av. Paulo Antunes Moreira, 2225 Distrito Industrial",oFont2)
		oPrn:Say(2850,0100,"CEP 18560-970 - Iper๓ - SP - Brasil",oFont2)
		// IMPRESSAO DAS DESCRICOES DAS CAIXAS DO RODAPE
		oPrn:Say(2910,0100,"Data de Emissใo: " + DTOC(dDataBase),oFont2)
		oPrn:Say(2910,1130,"Quํmico Responsแvel:",oFont2) // Assinatura
		oPrn:Say(2910,1700,"Izabel Cristina Lopes Galvใo" ,oFont2)
		oPrn:Say(2960,1700,"CRQ 004243935",oFont2)
		oPrn:Say(3010,1700,"4บ Regiใo",oFont2)
	ENDIF

	// DESENHA O RODAPE DO RELATORIO
	//         ALT  DIST ALT  DIST  PRIMEIRA LINHA HORIZ. DO RODAPE
	oPrn:Line(2900,nMrg,2900,2300)
	//         ALT  DIST ALT  DIST  LINHA VERTICAL DIVISORIA DO RODAPE
	oPrn:Line(2900,1110,3090,1110)
	//         ALT  DIST ALT  DIST  ULTIM. LINHA HORIZ. DO RODAPE
	oPrn:Line(3090,nMrg,3090,2300)

	// Aviso
	oPrn:Say(3100,0100,"Este documento nao pode ser usado, copiado"+;
	" ou cedido sem pr้via autoriza็ใo da matriz"			,oFont3)

	// FALTA INCLUIR O CAMPO REVISAO!!! TRATAMENTO DE IMPRESSAO DO RELATORIO !!!!!!!
	oPrn:Say(3100,1600,"Rev: "+MesExtenso(Month(dDatabase))+" / "+AllTrim(Str(Year(dDatabase))),oFont3)

	SetPrc(0,0)          // (Zera o Formulario)
	oPrn:EndPage()
	oPrn:Preview()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บMISTURA1   บAutor  บGeorge S Rodrigues  บ Data บ  26/01/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บUsado para calcular o peso em kilo e o volume em litros     บฑฑ
ฑฑบ          บde um determinado produto.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บEspecifico Resinar/Rust/Ananse                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER FUNCTION MISTURA1(MIS01,MIS02,MIS03,MIS04)//(C2_NUM,C2_ITEM,C2_SEQUEN,cprod1)
	Local _aArea    := GetArea()
	LOCAL cOp   := MIS01
	LOCAL cItem := MIS02
	LOCAL cSeq  := MIS03
	LOCAL cProd := MIS04
	LOCAL cKilo := ""
	Local cLitro:= ""
	local percentual := 100
	local clote := ""

	cQuery := " SELECT Z2_LOTE FROM SZ2020 WHERE Z2_NUM = '" + cOp + "' AND Z2_SEQUEN = '" + cSeq + "' AND D_E_L_E_T_ <> '*'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'SQ1',.T.,.T.)

	dbselectarea("SQ1")
	SQ1->(dbgotop())
	cLOTE := SQ1->Z2_LOTE
	DbCloseArea()

	cQuery1 := " SELECT Z9_TPEMB, SUM(Z9_CAPEMB) AS PESO, COUNT(*) AS TOTAL, Z9_NUMOP "
	cQuery1 += " FROM SZ9020 SZ9"
	cQuery1 += " WHERE Z9_NUMOP = '"+ cOp+cItem+cSeq +"'"
	cQuery1 += " AND SZ9.D_E_L_E_T_ <> '*' "
	CQUERY1 += " GROUP BY Z9_TPEMB, Z9_NUMOP "
	cQuery1 := ChangeQuery(cQuery1)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),'SQ2',.T.,.T.)

	dbselectarea("SQ2")
	SQ2->(dbgotop())

	SB1->(dbseek(xfilial("SB1")+cProd))

	do while !eof()
		cKilo  := STR(SQ2->PESO /SQ2->TOTAL,8,3)
		cLitro := STR(SQ2->PESO /SQ2->TOTAL * percentual/100/SB1->B1_XDENS,8,3)
		dbskip()
	enddo

	//DbSelectArea(cAliasTOP1)
	DbCloseArea()
	RestArea(_aArea)

RETURN(cLote+"|"+cKilo+"|"+cLitro)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AjustaSX1บ Autor ณ George             บ Data ณ 04/01/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a exist๊ncia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessแrio                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProjeto   ณ RESINAR/RUST                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1()

	Local aArea := GetArea()

	PutSx1(cPerg,"01","Lote Producao :"    ," "," ","mv_ch1","C",13,0,0,"G","","","","","mv_par01","","","","","","","","","","","","",""," ",	" "," ",{"Informe o Lote"},{""},{""})

	RestArea(aArea)
Return