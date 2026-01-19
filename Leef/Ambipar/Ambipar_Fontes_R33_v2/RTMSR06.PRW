#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RTMSR06  ³ Autor ³ Experfite             ³ Data ³11.12.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Contrato de Transporte                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RTMSR06                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBIPAR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RTMSR06()
Local _lEnd := .f.

Private cTitulo := "Contrato de Transporte - Repom"
Private cNomFun := "RTMSR06" 

Private oPrn    := NIL
Private oFont1  := NIL
Private oFont2  := NIL
Private oFont3  := NIL
Private oFont4  := NIL
Private oFont5  := NIL
Private oFont6  := NIL
Private oFont7  := NIL
Private oFont8  := NIL

Private nPagAtu	:=	0
Private nPagTot	:=	0

Private cPerg    := Padr(cNomFun,Len(SX1->X1_GRUPO))
Private cObsViag :=""

DEFINE FONT oFont1  NAME "ARIAL" SIZE 0,09 OF oPrn
DEFINE FONT oFont2  NAME "ARIAL" SIZE 0,09 OF oPrn BOLD
DEFINE FONT oFont3  NAME "ARIAL" SIZE 0,10 OF oPrn
DEFINE FONT oFont4  NAME "ARIAL" SIZE 0,10 OF oPrn  BOLD
DEFINE FONT oFont5  NAME "ARIAL" SIZE 0,12 OF oPrn
DEFINE FONT oFont6  NAME "ARIAL" SIZE 0,12 OF oPrn  BOLD
DEFINE FONT oFont7  NAME "ARIAL" SIZE 0,16 OF oPrn
DEFINE FONT oFont8  NAME "ARIAL" SIZE 0,16 OF oPrn  BOLD

ValidPerg()

If !(Pergunte(cPerg,.T.) )
	Return
EndIf

oPrn := TMSPrinter():New(cTitulo)

oPrn:SetPortrait()

MsAguarde({|_lEnd| ImpCont()},"Contrato de Transporte - REPOM","Aguarde... preparando dados para impressão...",.T.)

oPrn:Setup()

oPrn:Preview()

Ms_Flush()

oPrn:EndPage()

oPrn:End()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpCont  ³ Autor ³ Experfite             ³ Data ³11.12.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBIPAR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCont() 
Local cQuery      := ""
Local _cNomEmp    := ""
Local _cEndEmp    := ""
Local _cBaiEmp    := ""
Local _cCidEmp    := ""
Local _cEstEmp    := ""
Local _cCepEmp    := ""
Local _cTelEmp    := ""
Local _cCgcEmp    := ""
Local _cInsEmp    := ""
Local _cFilAtu		:= ""
Local _cVigAtu		:= ""
Local _cSerTms		:= ""
Local _cTipTra		:= ""
Local _nValMer		:= 0
Local _nQtdDoc		:= 0
Local _aDoc			:= {}
Local _nCol			:= 1
Local i           := 1
Local _aDesp		:= {}
Local _nValAdi    := 0

Private nLinha 	:= 0120

_cAliasTRB := GetNextAlias()
cQuery := " SELECT DTY.DTY_FILORI	FILORI,"
cQuery += "        DTY.DTY_VIAGEM	VIAGEM,"
cQuery += "        DTY.DTY_NUMCTC	NUMCTC,"
cQuery += "        DTY.DTY_VALFRE	VALFRE,"
cQuery += "        DTY.DTY_ADIFRE	ADIFRE,"
cQuery += "        DTY.DTY_VALPDG	VALPDG,"
cQuery += "        DTY.DTY_PESO 	   PESO  ,"
cQuery += "        DTY.DTY_TIPCTC 	TIPO  ,"


cQuery += "	       DTQ.DTQ_FILORI	DTQFIL,"
cQuery += "	       DTQ.DTQ_VIAGEM	DTQVGA,"
cQuery += "	       DTQ.DTQ_ROTA		DTQROT,"
cQuery += "	       DTQ.DTQ_SERTMS	SERTMS,"
cQuery += "	       DTQ.DTQ_TIPTRA	TIPTRA,"

cQuery += "	       DTR.DTR_FILORI	DTRFIL,"
cQuery += "	       DTR.DTR_VIAGEM	DTRVGA,"
cQuery += "	       DTR.DTR_CODVEI	CODVEI,"
cQuery += "	       DTR.DTR_CODRB1	CODRB1,"
cQuery += "	       DTR.DTR_CIOT		CIOT  ,"
cQuery += "	       DTR.DTR_PRCTRA	CTCREP,"
cQuery += "	       DTR.DTR_PERADI	PERADI,"
cQuery += "	       DTR.DTR_VALFTA	VALFTA,"

cQuery += "	       DUP.DUP_FILORI	DUPFIL,"
cQuery += "	       DUP.DUP_VIAGEM	DUPVGA,"
cQuery += "	       DUP.DUP_CODMOT	CODMOT,"
cQuery += "	       DUP.DUP_IDOPE 	IDOPE ,"

cQuery += "	       DA8.DA8_DESC		DESROT,"

cQuery += "	       SA2.A2_COD		   CODFOR,"
cQuery += "	       SA2.A2_LOJA		LOJFOR,"
cQuery += "	       SA2.A2_NOME		NOMFOR,"
cQuery += "	       SA2.A2_CGC		   CGCFOR,"
cQuery += "	       SA2.A2_END		   ENDFOR,"
cQuery += "	       SA2.A2_MUN		   MUNFOR,"
cQuery += "	       SA2.A2_EST		   ESTFOR,"
cQuery += "	       SA2.A2_BAIRRO	   BAIFOR,"
cQuery += "	       SA2.A2_CEP		   CEPFOR,"

cQuery += "	       DA3.DA3_COD		DA3COD,"
cQuery += "	       DA3.DA3_PLACA	   DA3PLA,"
cQuery += "	       DA3.DA3_FROVEI	DA3FRO,"

cQuery += "	       DUT.DUT_TIPVEI	DUTTIP,"
cQuery += "	       DUT.DUT_DESCRI	DUTDES,"

cQuery += "	       DA4.DA4_COD		DA4COD,"
cQuery += "	       DA4.DA4_NOME		DA4NOM,"
cQuery += "        DA4.DA4_NUMCNH 	DA4NUM"

cQuery += "  FROM "  + RetSqlName("DTY") +" DTY"

cQuery += " JOIN "  + RetSqlName("DTQ") +" DTQ ON DTQ.DTQ_FILORI = DTY.DTY_FILORI"
cQuery += "  AND DTQ.DTQ_VIAGEM = DTY.DTY_VIAGEM "
cQuery += "  AND DTQ.DTQ_FILIAL = '"+xFilial("DTQ")+"'"
cQuery += "  AND DTQ.D_E_L_E_T_ = ' '"

cQuery += " JOIN "  + RetSqlName("DTR") +" DTR ON DTR.DTR_FILORI = DTQ.DTQ_FILORI"
cQuery += "  AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "  AND DTR.DTR_FILIAL = '"+xFilial("DTR")+"'"
cQuery += "  AND DTR.D_E_L_E_T_ = ' '"

cQuery += " JOIN "  + RetSqlName("DUP") +" DUP ON DUP.DUP_FILORI = DTR.DTR_FILORI"
cQuery += "  AND DUP.DUP_VIAGEM = DTR.DTR_VIAGEM "
cQuery += "  AND DUP.DUP_FILIAL = '"+xFilial("DUP")+"'"
cQuery += "  AND DUP.D_E_L_E_T_ = ' '"

cQuery += " JOIN "  + RetSqlName("DA3") +" DA3 ON DA3.DA3_COD = DTY.DTY_CODVEI"
cQuery += "  AND DA3.DA3_FILIAL = '"+xFilial("DA3")+"'"
cQuery += "  AND DA3.D_E_L_E_T_ = ' '"

cQuery += " JOIN "  + RetSqlName("DUT") +" DUT ON DUT.DUT_TIPVEI = DA3.DA3_TIPVEI"
cQuery += "  AND DUT.DUT_FILIAL = '"+xFilial("DUT")+"'"
cQuery += "  AND DUT.D_E_L_E_T_ = ' ' "

cQuery += " JOIN "  + RetSqlName("DA4") +" DA4 ON DA4.DA4_COD = DTY.DTY_CODMOT"
cQuery += "  AND DA4.DA4_FILIAL = '"+xFilial("DA4")+"'"
cQuery += "  AND DA4.D_E_L_E_T_ = ' ' "

cQuery += " JOIN "  + RetSqlName("SA2") +" SA2 ON SA2.A2_COD = DTY.DTY_CODFOR"
cQuery += "  AND SA2.A2_LOJA = DTY.DTY_LOJFOR"
cQuery += "  AND SA2.A2_FILIAL  = '"+xFilial("SA2")+"'"
cQuery += "  AND SA2.D_E_L_E_T_ = ' ' "

cQuery += " JOIN "  + RetSqlName("DA8") +" DA8 ON DA8.DA8_COD = DTQ.DTQ_ROTA"
cQuery += "  AND DA8.DA8_FILIAL = '"+xFilial("DA8")+"'"
cQuery += "  AND DA8.D_E_L_E_T_ = ' '"

cQuery += " WHERE DTY.DTY_FILORI BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "  AND DTY.DTY_VIAGEM BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQuery += "  AND DTY.DTY_NUMCTC BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQuery += "  AND DTY.DTY_FILIAL = '"+xFilial("DTY")+"'"
cQuery += "  AND DTY.D_E_L_E_T_ = '' "
cQuery += " ORDER BY DTY.DTY_NUMCTC"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), _cAliasTRB, .T., .T. )

dbSelectArea(_cAliasTRB)
dbGoTop()

If !Eof()
	
	dbSelectArea(_cAliasTRB)
	While (_cAliasTRB)->(!Eof())
		
		nLinha := 0070
		
		oPrn:StartPage()//INICIA A PRIMEIRA PAGINA
		
		oPrn:Say(nLinha,0050,"Contrato de Transporte (Não Negociável)",oFont6)
		oPrn:Say(nLinha,2000,"Nro: "+AllTrim((_cAliasTRB)->FILORI)+"-"+AllTrim((_cAliasTRB)->NUMCTC),oFont6)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)
		
		_aAreaSM0 := SM0->(GetArea("SM0"))
		SM0->(MsSeek(cEmpAnt+(_cAliasTRB)->FILORI, .T.))
		_cNomEmp      := SM0->M0_NOMECOM
		_cEndEmp      := SM0->M0_ENDCOB
		_cBaiEmp      := SM0->M0_BAIRCOB
		_cCidEmp      := SM0->M0_CIDENT
		_cEstEmp      := SM0->M0_ESTENT
		_cCepEmp      := SM0->M0_CEPENT
		_cTelEmp      := SM0->M0_TEL
		_cCgcEmp      := SM0->M0_CGC
		_cInsEmp      := SM0->M0_INSC
		_cFilEmp      := SM0->M0_FILIAL
		SM0->(RestArea(_aAreaSM0))
		
		If (_cAliasTRB)->SERTMS == '1'
			_cSerTms := 'Coleta'
		ElseIf (_cAliasTRB)->SERTMS == '2'
			_cSerTms := 'Transferência'
		ElseIf (_cAliasTRB)->SERTMS == '3'
			_cSerTms := 'Entrega'
		EndIf               
		
		If (_cAliasTRB)->TIPTRA == '1'
			_cTipTra := 'Rodoviário'
		ElseIf (_cAliasTRB)->TIPTRA == '2'
			_cTipTra := 'Aéreo'
		ElseIf (_cAliasTRB)->TIPTRA == '3'
			_cTipTra := 'Fluvial'
		ElseIf (_cAliasTRB)->TIPTRA == '4'
			_cTipTra := 'Rodoviário Internacional'
		EndIf               
		
		oPrn:Say(nLinha+=45,0050,_cNomEmp,oFont4)
		oPrn:Say(nLinha+=55,0050,AllTrim(_cEndEmp)+" - "+AllTrim(_cBaiEmp)+" - "+AllTrim(_cCidEmp)+" - "+_cEstEmp,oFont4)
		oPrn:Say(nLinha+=55,0050,"CEP: "+Transform(AllTrim(_cCepEmp),PesqPict("SA2", "A2_CEP")),oFont4)
		oPrn:Say(nLinha,1000,"Tel: "+Transform(AllTrim(_cTelEmp),PesqPict("SA2", "A2_TEL")),oFont4)
		oPrn:Say(nLinha+=55,0050,"CNPJ: "+Transform(AllTrim(_cCgcEmp),PesqPict("SA2", "A2_CGC")),oFont4)
		oPrn:Say(nLinha,1000,"IE: "+Transform(AllTrim(_cInsEmp),PesqPict("SA2", "A2_INSCR")),oFont4)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)
		
		oPrn:Say(nLinha+=45,0050,"Rota: "+AllTrim((_cAliasTRB)->DTQROT)+" - "+AllTrim((_cAliasTRB)->DESROT),oFont3)
		oPrn:Say(nLinha+=55,0050,"Operação: " + _cSerTms +" - "+ _cTipTra,oFont3)
		oPrn:Say(nLinha,1500,"Viagem: "+(_cAliasTRB)->FILORI+"-"+(_cAliasTRB)->VIAGEM,oFont3)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)
		
		oPrn:Say(nLinha+=45,0050,"Contratado: "+AllTrim((_cAliasTRB)->CODFOR)+"-"+AllTrim((_cAliasTRB)->LOJFOR)+"  "+AllTrim((_cAliasTRB)->NOMFOR),oFont3)
		oPrn:Say(nLinha+=55,0050,"Endereço: "+AllTrim((_cAliasTRB)->ENDFOR)+"  "+AllTrim((_cAliasTRB)->BAIFOR),oFont3)
		oPrn:Say(nLinha,1200,"UF: "+AllTrim((_cAliasTRB)->ESTFOR),oFont3)
		oPrn:Say(nLinha,1600,"CEP: "+Transform(AllTrim((_cAliasTRB)->CEPFOR),PesqPict("SA2", "A2_CEP")),oFont3)
		oPrn:Say(nLinha,2000,"CPF: "+Transform(AllTrim((_cAliasTRB)->CGCFOR),PesqPict("SA2", "A2_CGC")),oFont3)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)
		
		oPrn:Say(nLinha+=45,0050,"Motorista: "+AllTrim((_cAliasTRB)->DA4COD)+" - "+AllTrim((_cAliasTRB)->DA4NOM),oFont3)
		oPrn:Say(nLinha,1800,"Contrato Repom: "+AllTrim((_cAliasTRB)->CTCREP),oFont3)
		oPrn:Say(nLinha+=55,0050,"Cart. Habilitação: "+Transform(AllTrim((_cAliasTRB)->DA4NUM),PesqPict("DA4", "DA4_NUMCNH")),oFont3)
		oPrn:Say(nLinha,1000,"Nro. Cartão: "+AllTrim((_cAliasTRB)->IDOPE),oFont3)
		
		If !Empty((_cAliasTRB)->CIOT)
			oPrn:Say(nLinha,1800,"Nro. CIOT: "+AllTrim((_cAliasTRB)->CIOT),oFont3)
		EndIf
		
		oPrn:Say(nLinha+=55,0050,"Modelo / Veículo: "+AllTrim((_cAliasTRB)->DUTTIP)+" - "+AllTrim((_cAliasTRB)->DUTDES),oFont3)
		oPrn:Say(nLinha,1000,"Placa / Veículo: "+AllTrim((_cAliasTRB)->CODVEI),oFont3)
		oPrn:Say(nLinha,1800,"Placa / Carreta: "+AllTrim((_cAliasTRB)->CODRB1),oFont3)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)
		
		_cFilAtu := (_cAliasTRB)->FILORI
		_cVigAtu := (_cAliasTRB)->VIAGEM
		
		_cAliasDT6 := GetNextAlias()
		cQuery2 := " SELECT DUD.DUD_FILIAL	FILIAL,"
		cQuery2 += "       DUD.DUD_FILORI	FILORI,"
		cQuery2 += "       DUD.DUD_VIAGEM	VIAGEM,
		cQuery2 += "       DUD.DUD_FILDOC	FILDOC,
		cQuery2 += "       DUD.DUD_DOC		DOC,
		cQuery2 += "       DUD.DUD_SERIE	SERIE,
		cQuery2 += "       DT6.DT6_VALMER	VALMER
		cQuery2 += "  FROM "  + RetSqlName("DUD") +" DUD"
		cQuery2 += " JOIN "  + RetSqlName("DT6") +" DT6 ON DT6.DT6_FILDOC = DUD.DUD_FILDOC"
		cQuery2 += "  AND DT6.DT6_DOC = DUD.DUD_DOC "
		cQuery2 += "  AND DT6.DT6_SERIE = DUD.DUD_SERIE "
		cQuery2 += "  AND DT6.D_E_L_E_T_ = ' '"
		cQuery2 += " WHERE DUD.DUD_FILORI = '"+_cFilAtu+"' "
		cQuery2 += "  AND DUD.DUD_VIAGEM = '"+_cVigAtu+"' "
		cQuery2 += "  AND DUD.DUD_FILIAL = '"+xFilial("DUD")+"'"
		cQuery2 += "  AND DUD.D_E_L_E_T_ = '' "
		cQuery2 += " ORDER BY DUD.DUD_DOC"
		
		cQuery2 := ChangeQuery(cQuery2)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery2), _cAliasDT6, .T., .T. )
		
		dbSelectArea(_cAliasDT6)
		dbGoTop()
		If !Eof()
			dbSelectArea(_cAliasDT6)
			_nValMer := 0
			While (_cAliasDT6)->(!Eof())
				_nValMer := _nValMer + (_cAliasDT6)->VALMER 
				_nQtdDoc := _nQtdDoc + 1
				Aadd(_aDoc,{(_cAliasDT6)->FILDOC+"-"+(_cAliasDT6)->DOC+"-"+(_cAliasDT6)->SERIE})
				(_cAliasDT6)->(dbSkip())
			EndDo
		EndIf
		(_cAliasDT6)->(DBCLOSEAREA())
		dbSelectArea(_cAliasTRB)
		oPrn:Say(nLinha+=45,0050,"Peso: "+Transform((_cAliasTRB)->PESO,PesqPict("DTY", "DTY_PESO")),oFont3)
		oPrn:Say(nLinha,1000,"Quant. Doc.: "+Transform(_nQtdDoc,PesqPict("DT6", "DT6_QTDVOL")),oFont3)
		//oPrn:Say(nLinha,1800,"Vl. Mercadoria: "+Transform(_nValMer,PesqPict("DT6", "DT6_VALMER")),oFont3)		
		oPrn:Say(nLinha+=55,0050,"Documentos:",oFont4)
		
		If Len(_aDoc) > 0
			nLinha+=45
			For i:=1 to Len(_aDoc)

				If _nCol = 1
					oPrn:Say(nLinha,0050,_aDoc[i][1],oFont3)
					_nCol := 2
				ElseIf _nCol = 2
					oPrn:Say(nLinha,0450,_aDoc[i][1],oFont3)
					_nCol := 3
				ElseIf _nCol = 3
					oPrn:Say(nLinha,0850,_aDoc[i][1],oFont3)
					_nCol := 4
				ElseIf _nCol = 4
					oPrn:Say(nLinha,1250,_aDoc[i][1],oFont3)
					_nCol :=  5
				ElseIf _nCol = 5
					oPrn:Say(nLinha,1650,_aDoc[i][1],oFont3)
					_nCol :=  6
				ElseIf _nCol = 6
					oPrn:Say(nLinha,2050,_aDoc[i][1],oFont3)
					_nCol :=  1
					nLinha+=45
				EndIf
			Next i
		EndIf
		_aDoc	   := {}
		_nCol 	:= 1
		_nValMer := 0 
		_nQtdDoc := 0
		_nValAdi := 0
		If !Empty((_cAliasTRB)->PERADI)
			_nValAdi := (_cAliasTRB)->VALFRE * ((_cAliasTRB)->PERADI / 100)
		EndIf			 
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)
		dbSelectArea(_cAliasTRB)
		oPrn:Say(nLinha+=45,0050,"Frete do contrato: R$ "+AllTrim(Transform(iif((_cAliasTRB)->VALFTA>0,(_cAliasTRB)->VALFTA,(_cAliasTRB)->VALFRE),PesqPict("DTY", "DTY_VALFRE"))),oFont4)
		
		//-- Seleciona o desconto para o contrato apenas quando for contrato principal.
		If (_cAliasTRB)->TIPO<>'5'
			cAliasQry := GetNextAlias()
			cQuery := " SELECT "
			cQuery += " 	DG.DG_CODDES CODIGO, DT7.DT7_DESCRI DESCRICAO, DG.DG_VALCOB "
			cQuery += " FROM "
			cQuery +=  RetSqlName("SDG") + " DG, " + RetSqlName("DTR") + " DTR, " + RetSqlName("DT7") + " DT7"
			cQuery += " WHERE "
			cQuery += " 	DG.DG_FILORI = '" + (_cAliasTRB)->FILORI + "' "
			cQuery += " AND DG.DG_VIAGEM = '" + (_cAliasTRB)->VIAGEM + "' "
			cQuery += " AND DG.DG_FILORI = DTR.DTR_FILORI "
			cQuery += " AND DG.DG_VIAGEM = DTR.DTR_VIAGEM "
			cQuery += " AND DG.DG_CODVEI = DTR.DTR_CODVEI "
			cQuery += " AND DG.DG_CODDES = DT7.DT7_CODDES "
			cQuery += " AND DG.DG_ORIGEM <> 'DTY'"
			cQuery += " AND DG.D_E_L_E_T_<>'*' "
			cQuery += " AND DTR.D_E_L_E_T_<>'*' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
			TCSetField(cAliasQry,"DG_VALCOB","N",TamSx3("DG_VALCOB")[1],TamSx3("DG_VALCOB")[2])
			While (cAliasQry)->(!Eof())
				Aadd(_aDesp,{AllTrim((cAliasQry)->DESCRICAO) + " -  R$ " + AllTrim(Transform((cAliasQry)->DG_VALCOB,PesqPict("DTY", "DTY_VALFRE"))) })
				(cAliasQry)->(dbSkip())
			EndDo

			_nCol := 1
			If Len(_aDesp) > 0
				oPrn:Say(nLinha+=55,0050,"Descontos Realizados:",oFont4)
				nLinha+=45
				For i:=1 to Len(_aDesp)
					If _nCol = 1
						oPrn:Say(nLinha,0050,_aDesp[i][1],oFont3)
						_nCol := 2
					ElseIf _nCol = 2
						oPrn:Say(nLinha,0850,_aDesp[i][1],oFont3)
						_nCol := 3
					ElseIf _nCol = 3
						oPrn:Say(nLinha,1650,_aDesp[i][1],oFont3)
						_nCol := 1
						nLinha+=45
					EndIf
				Next i
			EndIf
			(cAliasQry)->(dbCloseArea())
			_aDesp		:= {}
		EndIf
      
		oPrn:Say(nLinha+=55,0050,"Valores Líquidos",oFont4)
		oPrn:Say(nLinha+=55,0050,"Valor do Frete: R$ "+AllTrim(Transform((_cAliasTRB)->VALFRE,PesqPict("DTY", "DTY_VALFRE"))),oFont3)
		oPrn:Say(nLinha,1000,"Adiantamento: R$ "+AllTrim(Transform(_nValAdi,PesqPict("DTY", "DTY_ADIFRE"))),oFont3)
		oPrn:Say(nLinha,1800,"Pedágio: R$ "+AllTrim(Transform((_cAliasTRB)->VALPDG,PesqPict("DTY", "DTY_ADIFRE"))),oFont3)
		oPrn:Say(nLinha+=55,0050,"Relação de Abastecimento:",oFont4)
		oPrn:Say(nLinha,0550," 1 Real de Abastecimento para 2 Reais de Saque",oFont3)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)

		oPrn:Say(nLinha+=45,0050,"Observações",oFont4)
		oPrn:Say(nLinha+=55,0050,"Os preços dos combustíveis estão em vigor na data/hora da impressão do documento, porém estão sujeitos a alteração.",oFont3)
		
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)

		oPrn:Say(nLinha+=40,0050,"Acordado",oFont4)
		oPrn:Say(nLinha+=55,0050,"Local: "+AllTrim(_cCidEmp),oFont3)
		oPrn:Say(nLinha+=55,0050,"Data: "+Substr(DTOS(Date()),7,2)+"/"+Substr(DTOS(Date()),5,2)+"/"+Substr(DTOS(Date()),1,4),oFont3)
		oPrn:Say(nLinha+=55,0050,"Hora: "+Time(),oFont3)
		oPrn:Line(nLinha,0500, nLinha, 1000)
		oPrn:Line(nLinha,1500, nLinha, 2250)
		oPrn:Say(nLinha,0650,"Contratante",oFont4)
		oPrn:Say(nLinha,1800,"Contratado",oFont4)
		oPrn:Line(nLinha+=60,0050, nLinha, 2400)

		oPrn:EndPage()  //FINALIZA A PAGINA
		/*
		oPrn:StartPage()//INICIA A PRIMEIRA PAGINA
		nLinha:=0150
		oPrn:Say(nLinha,0050,"CONDIÇÕES GERAIS DE CONTRATAÇÃO DE TRANSPORTE DE BENS",oFont8)

		oPrn:Say(nLinha+=100,0050,"1. O presente contrato é firmado pelas partes acima identificadas e qualificadas nos termos das condições aqui consignadas.  ",oFont1)

		oPrn:Say(nLinha+=50,0050, "2. Este documento terá validade somente após assinado pela contratante.  ",oFont1)

		oPrn:Say(nLinha+=50,0050, "3. O contratado deverá, antes de firmar o primeiro contrato de transporte, cadastrar-se no SISTEMA REPOM, submetendo-se às seguintes condições específicas,",oFont1)
		oPrn:Say(nLinha+=50,0050, "a saber:",oFont1)

		oPrn:Say(nLinha+=50,0050, "3.1 Após regularizado o cadastramento, o contratado receberá o Cartão Frota VIP - Frete Monitorado da Transportadora no primeiro frete, sendo  que para os",oFont1)
		oPrn:Say(nLinha+=50,0050, "demais fretes o contratado utilizará o mesmo cartão. Com este cartão é possível retirar adiantamentos, registrar  sua  passagem  pelos  postos  da  rota e",oFont1)
		oPrn:Say(nLinha+=50,0050, "receber  o  pagamento do frete em um local de quitação pré-determinado.",oFont1)

		oPrn:Say(nLinha+=50,0050,"3.2 Os adiantamentos somente serão concedidos quando houverem abastecimentos em postos conveniados. O  contratado  deverá  retirar  adiantamentos sempre em",oFont1)
		oPrn:Say(nLinha+=50,0050,"valor igual ao total de cada abastecimento. Ainda assim a somatória do adiantamento e o abastecimento não poderá ser superior ao valor total do adiantamento",oFont1)
		oPrn:Say(nLinha+=50,0050,"estabelecido pelo contrato.",oFont1)

		oPrn:Say(nLinha+=50,0050,"3.3 O combustível utilizado para a execução desse contrato será pago diretamente pela contratante, Uma vez que não faz parte do  valor do frete contratado,",oFont1)
		oPrn:Say(nLinha+=50,0050,"ficando claro que o fornecimento do serviço contratado é SEM COMBUSTÍVEL. ",oFont1)

		oPrn:Say(nLinha+=50,0050,"3.4 Para a quitação do pagamento do frete, o  contratado  deverá  efetuar  a  quitação  do  pagamento  do  frete,  no  local  pré-determinado,  logo  após",oFont1)
		oPrn:Say(nLinha+=50,0050,"o descarregamento da carga, para que o frete seja cobrado do cliente e o monitoramento da carga seja encerrado. Para  quitação o contratado  deve entregar",oFont1)
		oPrn:Say(nLinha+=50,0050,"no local pré-determinado a 'Carta de  Liquidação de Contrato de Transporte', emitida pela Filial destino.",oFont1)

		oPrn:Say(nLinha+=50,0050,"3.5 Para  o  recebimento  do  pagamento  do  saldo  do  frete  o  contratado  deverá  se  dirigir  ao  local  de  quitação  pré-determinado.  Neste local",oFont1)
		oPrn:Say(nLinha+=50,0050,"(posto de abastecimento) o contratado deverá efetuar um abastecimento de combustível, recebendo igual valor em espécie (dinheiro).  Caso  permaneça ainda",oFont1)
		oPrn:Say(nLinha+=50,0050,"algum saldo remanescente, o mesmo será pago através de DOC creditado na conta corrente do contratado registrada no cadastro do SISTEMA REPOM. Esse crédito",oFont1)
		oPrn:Say(nLinha+=50,0050,"ocorrerá no prazo máximo de 07 (sete) dias da data da quitação.",oFont1)
		oPrn:Say(nLinha+=50,0050,"OBS: Havendo qualquer dúvida no ato da quitação, o contratado deverá entrar em contato com a REPOM (fone: 11-4166-7500).",oFont1)
		
		oPrn:Say(nLinha+=50,0050,"3.6 Declara  o  contratado  haver  recebido  e  possuir  pleno  conhecimento  do  Manual de Procedimentos, bem como das Regras de Gerenciamento de Riscos,",oFont1)
		oPrn:Say(nLinha+=50,0050,"comprometendo-se,  ainda,  a  realizar  os  devidos contatos telefônicos a cada parada conforme estabelecido no Plano de Viagem. Compromete-se, também, o",oFont1)
		oPrn:Say(nLinha+=50,0050,"contratado a manter a formação de comboio  quando assim for orientado e quando assumir a posição de líder de comboio, garantir sua manutenção dentro das",oFont1)
		oPrn:Say(nLinha+=50,0050,"regras  da  Empresa  e, em  caso de qualquer  problema  em  sua formação, acionar a  REPOM,  IMEDIATAMENTE,  através do seguinte telefone (11-4166-7500),",oFont1)
		oPrn:Say(nLinha+=50,0050,"estando  ciente  que  o  não cumprimento das regras apresentadas e aceitas desde já pelo contratado acarretará a sanções de multa de 5% (cinco porcento)",oFont1)
		oPrn:Say(nLinha+=50,0050,"sobre o valor contratado de frete na 1ª ocorrência e descredenciamento junto ao  serviço de cadastro  para carregamento futuro pelo motivo de indisciplina",oFont1)
		oPrn:Say(nLinha+=50,0050,"na 2ª ocorrência, estando inclusive sujeito às sanções legais que a Lei permita caso venha a  ocorrer  algum  tipo  de  sinistro,  estando  o  contratado",oFont1)
		oPrn:Say(nLinha+=50,0050,"trafegando fora das regras da empresa.  ",oFont1)
		
		oPrn:Say(nLinha+=50,0050,"3.7 O prazo máximo para descarga é o constante neste contrato acrescido de possível atraso devidamente justificável, desde que a justificativa seja aceita",oFont1)
		oPrn:Say(nLinha+=50,0050,"como tal pela contratante e/ou destinatário da carga.",oFont1)
		oPrn:Say(nLinha+=50,0050,"3.8 Sobre a avaliação do contratado, fica estipulado que a cada 03(três) reclamações, 01(um) acidente grave com culpa do contratado ou  avaria  na  carga,",oFont1)
		oPrn:Say(nLinha+=50,0050,"será feito o respectivo registro no SISTEMA REPOM que poderá resultar em exclusão do cadastro para efeito de transporte de cargas da REPOM.",oFont1)
		oPrn:Say(nLinha+=50,0050,"3.9 Havendo avaria na carga, que seja resultado do transporte, o valor será descontado do saldo do frete a receber pelo contratado.",oFont1)
		oPrn:Say(nLinha+=50,0050,"3.10 Havendo ocorrência de atrasos, o contratado será descontado em 10% (dez porcento) do  valor  total do frete. Todas  as  penalidades  serão aplicadas",oFont1)
		oPrn:Say(nLinha+=50,0050,"somente após processo sumário de apuração das infrações e prova insofismável da autoria do contratado. Para casos controversos, a critério do  contratado,",oFont1)
		oPrn:Say(nLinha+=50,0050,"poderá haver recurso à transportadora que , no prazo máximo de 05(cinco) dias deverá pronunciar-se a respeito.",oFont1)
		
		oPrn:Say(nLinha+=50,0050,"4. Na hipótese de acidente, o contratado deverá informar à REPOM, de imediato através dos telefones acima epigrafados, sob pena de infração contratual.  ",oFont1)
		
		oPrn:Say(nLinha+=50,0050,"5. Todos os desembolsos decorrentes dos serviços ora contratados, tais como encargos sociais e trabalhistas, impostos, manutenção e reparos do veículos e",oFont1)
		oPrn:Say(nLinha+=50,0050,"outros, correm por conta do contratado. Caso a contratante solicite o contratado deverá imediatamente fornecer cópia dos comprovantes respectivos.",oFont1)
			
		oPrn:Say(nLinha+=50,0050,"6. As partes comprometem-se por si e sucessores a qualquer título ao cumprimento desta  avença e elegem o foro da Comarca de Barueri - SP para dirimir as",oFont1)
		oPrn:Say(nLinha+=50,0050,"questões eventualmente dela oriundas.",oFont1)
		
		oPrn:Say(nLinha+=80,0050,"Li, compreendi e aceito as condições de trabalho consignadas neste contrato de prestação de serviços.  ",oFont1)
		
		oPrn:Say(nLinha+=80,0050,AllTrim(_cCidEmp)+" - "+_cEstEmp+"      ____ / ____ / ________  ",oFont1)
		
		oPrn:Say(nLinha+=60,0050,"Contratado:  ",oFont1)
		
		oPrn:Say(nLinha+=80,0050,"Por se acharem de acordo, firmam o presente contrato na presença das testemunhas adiante nomeadas.  ",oFont1)
		
		oPrn:Say(nLinha+=80,0050,AllTrim(_cCidEmp)+" - "+_cEstEmp+"      ____ / ____ / ________  ",oFont1)
		
		oPrn:Say(nLinha+=60,0050,"Testemunhas:  ",oFont1)
		
		
		oPrn:EndPage()  //FINALIZA A PAGINA
		*/
		(_cAliasTRB)->(dbSkip())
	EndDo
Else
	MsgAlert("Nao existem dados para gerar o relatório")
EndIf
(_cAliasTRB)->(dbCloseArea())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VALIDPERG ³Autor  ³ Francisco Rosemberg   º Data ³25/09/11  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()

PutSx1(cPerg,"01","Fil Origem de?      ","","","mv_ch1","C",Len(DTQ->DTQ_FILORI),0,,"G","","DLB","","","mv_par01")
PutSx1(cPerg,"02","Fil Origem Ate?     ","","","mv_ch2","C",Len(DTQ->DTQ_FILORI),0,,"G","","DLB","","","mv_par02")
PutSx1(cPerg,"03","Viagem de?          ","","","mv_ch3","C",6,0,,"G","","DTQ","","","mv_par03")
PutSx1(cPerg,"04","Viagem Ate?         ","","","mv_ch4","C",6,0,,"G","","DTQ","","","mv_par04")
PutSx1(cPerg,"05","Contrato de?        ","","","mv_ch5","C",9,0,,"G","","","","","mv_par05")
PutSx1(cPerg,"06","Contrato Ate?       ","","","mv_ch6","C",9,0,,"G","","","","","mv_par06")
PutSx1(cPerg,"07","Modo de Impressao?  ","","","mv_ch7","N",1,0,,"C","","","","","mv_par07","Impressao","","","","Reimpressao","","","","","","","","","")

Return
