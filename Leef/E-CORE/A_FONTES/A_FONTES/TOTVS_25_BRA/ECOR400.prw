#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ECOR400   ºAutor  ³ Ednei Silva        º Data ³ 01/03/2017  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Razao - Conferencia contabil							      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AcademiaERP                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ECOR400()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oReport  := Nil
Private oSecCab	 := Nil
Private oSecCab0 := Nil
Private oSecCab1 := Nil
Private cPerg 	 := PadR (" ECO400A", Len (SX1->X1_GRUPO))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao e apresentacao das perguntas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PutSx1(cPerg,"01","Date From                     ","","","mv_ch1","D",008,00,00,"G","",""   ,"","","MV_PAR01","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Date Until                    ","","","mv_ch2","D",008,00,00,"G","",""   ,"","","MV_PAR02","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"03","Account From            	     ","","","mv_ch3","C",020,00,00,"G","","CT1","","","MV_PAR03","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"04","Account Until           	     ","","","mv_ch4","C",020,00,00,"G","","CT1","","","MV_PAR04","","","","","","","","","","","","","","","","","")
//PutSx1(cPerg,"05","Account Credit From         ","","","mv_ch5","C",020,00,00,"G","","CT1","","","MV_PAR05","","","","","","","","","","","","","","","","","")
//PutSx1(cPerg,"06","Account Credit Until        ","","","mv_ch6","C",020,00,00,"G","","CT1","","","MV_PAR06","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"05","Cost Center From              ","","","mv_ch7","C",009,00,00,"G","","CTT","","","MV_PAR05","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"06","Cost Center Until             ","","","mv_ch8","C",009,00,00,"G","","CTT","","","MV_PAR06","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"07","Area From    (Classe Valor)   ","","","mv_ch9","C",009,00,00,"G","","CTH","","","MV_PAR07","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"08","Area Until   (Classe Valor)   ","","","mv_cha","C",009,00,00,"G","","CTH","","","MV_PAR08","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"09","Office From  (Item Contabil)  ","","","mv_chb","C",009,00,00,"G","","CTD","","","MV_PAR09","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"10","Office Until (Item Contabil)  ","","","mv_chc","C",009,00,00,"G","","CTD","","","MV_PAR10","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"11","Country From (Ent Ctb 05)     ","","","mv_chd","C",016,00,00,"G","","PL05","","","MV_PAR11","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"12","Country Until(Ent Ctb 05)     ","","","mv_che","C",016,00,00,"G","","PL05","","","MV_PAR12","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"13","Region From  (Ent Ctb 06)     ","","","mv_chf","C",016,00,00,"G","","PL06","","","MV_PAR13","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"14","Region Until (Ent Ctb 06)     ","","","mv_chg","C",016,00,00,"G","","PL06","","","MV_PAR14","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"15","Role From    (Ent Ctb 07)     ","","","mv_chh","C",016,00,00,"G","","PL07","","","MV_PAR15","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"16","Role Until   (Ent Ctb 07)     ","","","mv_chi","C",016,00,00,"G","","PL07","","","MV_PAR16","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"17","Employee     (Ent Ctb 08)     ","","","mv_chj","C",016,00,00,"G","","PL08","","","MV_PAR17","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"18","Category From (Ent Ctb 09)    ","","","mv_chl","C",016,00,00,"G","","PL09","","","MV_PAR18","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"19","Category Until(Ent Ctb 09)    ","","","mv_chm","C",016,00,00,"G","","PL09","","","MV_PAR19","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"20","Account ID From    "           ,"","","mv_chn","C",016,00,00,"G","","SZ3","","","MV_PAR20","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"21","Account ID Until   "           ,"","","mv_cho","C",016,00,00,"G","","SZ3","","","MV_PAR21","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"22","Account ID (Individual)       ","","","mv_chp","C",099,00,00,"G","","","","","MV_PAR22","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"23","Budget Class Debit            ","","","mv_chq","C",006,00,00,"G","","AK6","","","MV_PAR23","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"24","Budget Class Credit           ","","","mv_chr","C",006,00,00,"G","","AK6","","","MV_PAR24","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"25","Operation Credit              ","","","mv_chs","C",006,00,00,"G","","AK6","","","MV_PAR25","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"26","Operation Debit               ","","","mv_cht","C",010,00,00,"G","","AK6","","","MV_PAR26","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"27","Budget Unit (Client)          ","","","mv_chu","C",012,00,00,"G","","AMF","","","MV_PAR27","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"28","Currency ?                    ","","","mv_chv","C",002,00,00,"G","",""   ,"","","MV_PAR28","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"29","Group of Companies ?          ","","","mv_chx","C",020,00,00,"G","",""   ,"","","MV_PAR29","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"30","Commissioned                  ","","","mv_chz","C",020,00,00,"G","","SB1","","","MV_PAR30","","","","","","","","","","","","","","","","","")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicoes/preparacao para impressao      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ReportDef()
oReport	:PrintDialog()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³ Ednei Silva  º Data ³ 21/10/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição da estrutura do relatório.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

oReport := TReport():New("ECOR400","P & L - Analytical ",cPerg,{|oReport| PrintReport(oReport)}," P & L - Analytical ")
oReport:SetLandscape(.T.)

oSecCab0:= TRSection():New( oReport , "Contas", {"QRY"} )
TRCell():New( oSecCab0, "CONTA"     , "QRY","Cod Conta","@!",20)
TRCell():New( oSecCab0, "DESCCONTA"  , "QRY","Descrição","@!")


oSecCab1 := TRSection():New( oReport , "Listing", {"QRY"} )
//oSecCab1 := TRSection():New( oReport , "Listing", "CT1" )
TRCell():New( oSecCab1, "EMPRES"     , "QRY","Group")
TRCell():New( oSecCab1, "CONTA"      , "QRY","Account","@!",30)
TRCell():New( oSecCab1, "CT2_DATA"   , "QRY")
TRCell():New( oSecCab1, "CT2_LOTE"   , "QRY","Lote","@!",6)
TRCell():New( oSecCab1, "CT2_SBLOTE" , "QRY")
TRCell():New( oSecCab1, "CT2_DOC"    , "QRY")
//TRCell():New( oSecCab1, "CT2_LINHA"  , "QRY")
TRCell():New( oSecCab1, "CT2_HIST"   , "QRY")
TRCell():New( oSecCab1, "VLRDEB"     , "QRY","Debit Value","@E 999,999,999,999.99",18)
TRCell():New( oSecCab1, "VLRCRED"    , "QRY","Credit Value","@E 999,999,999,999.99",18)

TRCell():New( oSecCab1, "EC10"	   , "QRY","Account ID","@!",16)
TRCell():New( oSecCab1, "CLVALOR"  , "QRY","Area","@!",9)
TRCell():New( oSecCab1, "EC05"	   , "QRY","Country","@!",2)
TRCell():New( oSecCab1, "ITEMCTB"  , "QRY","Office","@!",9)
TRCell():New( oSecCab1, "EC06"	   , "QRY","Region","@!",16)
TRCell():New( oSecCab1, "EC08"	   , "QRY","Employee","@!",16)
TRCell():New( oSecCab1, "EC07"	   , "QRY","Role","@!",16)
TRCell():New( oSecCab1, "EC09"	   , "QRY","Category","@!",4)
TRCell():New( oSecCab1, "CCUSTO "  , "QRY","Cost Center","@!",9)
TRCell():New( oSecCab1, "UNORC"	   , "QRY","Client","@!",6)
TRCell():New( oSecCab1, "OPER"	   , "QRY","Operation","@!",11)
//TRCell():New( oSecCab1, "OPERD"	   , "QRY","Deb Oper","@!")
TRCell():New( oSecCab1, "CLORC"   , "QRY","Budg Class","@!",11)
//TRCell():New( oSecCab1, "CLORCD"   , "QRY","Deb Budg Class","@!")

//oBreak := TRBreak():New(oReport,{ || oReport:Cell('E1_CLIENTE'):uPrint },'Sub-Total',.F.) 
//TRFunction():New(/*Cell*/             ,/*cId*/,/*Function*/,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,/*Section*/)
//TRFunction():New(oSecCab1:Cell("CT2_VALOR"),/*cId*/,"SUM"     ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.           ,.T.           ,.F.        ,oSecCab1)
//TRFunction():New(oSecCab1:Cell("CT2_VALOR"),NIL,"SUM",,,,,.F.,.T.)

//oSecCab0:SetPageBreak(.T.)
//oSecCab0:SetTotalText("total")				

//oSecCab1:SetPageBreak(.T.)
//oSecCab1:SetTotalText(" ")				

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RCOMR01   ºAutor  ³ Vinícius Moreira   º Data ³ 21/10/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)

Local cQuery     :=""
cCt2Table  		 :=""
cSM2Table  		 :=""
cEmpres    		 :=""
cAuxCodEmp 		 :=""

Pergunte(cPerg,.F.)

DbSelectArea("SM0")
SM0RECNO:=SM0->(RECNO())
dbSetOrder(1)
DbGoTop()

While !Eof() //busca por todas as empresas
	If cAuxCodEmp==M0_CODIGO
		dbSkip()
		Loop
	End
	cAuxCodEmp:=M0_CODIGO
	If !Empty(MV_PAR29).AND.! M0_CODIGO $ MV_PAR29
		dbSkip()
		Loop
	End
	
	cCt2Table:="CT2"+SM0->M0_CODIGO+"0"
	
	If !Empty(cQuery)
		cQuery+=" UNION ALL"+ CRLF
	END
	
	cQuery += " SELECT CT2_DEBITO AS CONTA,'"+M0_CODIGO+"' EMPRES,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_HIST,CT2_VALOR VLRDEB, 0 VLRCRED, " + CRLF
	cQuery += " CT2_CCD CCUSTO, CT2_CLVLDB CLVALOR, CT2_ITEMD ITEMCTB, CT2_EC05DB EC05, CT2_EC06DB EC06, CT2_EC07DB EC07, CT2_EC08DB EC08, CT2_EC09DB EC09, CT2_EC10D EC10, CT2_CLORCD CLORC, CT2_OPERD OPER, CT2_UNORCD UNORC" + CRLF
	cQuery += " FROM "+cCt2Table+" CT2 " + CRLF
	cQuery += " WHERE CT2_DEBITO BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"+CRLF
	cQuery += " AND D_E_L_E_T_='' " + CRLF
	IF MV_PAR28=='01'
		IF SM0->M0_CODIGO=='01'
			cQuery += " AND CT2_MOEDLC= '01'"+CRLF
		ELSEIF SM0->M0_CODIGO=='02'
			cQuery += " AND CT2_MOEDLC= '02'"+CRLF
		ELSEIF SM0->M0_CODIGO=='05'
			cQuery += " AND CT2_MOEDLC= '01'"+CRLF
		END
	ELSEIF MV_PAR28=='02'
		IF SM0->M0_CODIGO=='01'
			cQuery += " AND CT2_MOEDLC= '02'"+CRLF
		ELSEIF SM0->M0_CODIGO=='02'
			cQuery += " AND CT2_MOEDLC= '01'"+CRLF
		ELSEIF SM0->M0_CODIGO=='05'
			cQuery += " AND CT2_MOEDLC= '02'"+CRLF
		END
	END	
	cQuery += " AND CT2_TPSALD='1'" + CRLF
	cQuery += " AND CT2_CCD    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"+CRLF
	cQuery += " AND CT2_CLVLDB BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"+CRLF
	cQuery += " AND CT2_ITEMD  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'"+CRLF
	cQuery += " AND CT2_EC05DB BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"'"+CRLF
	cQuery += " AND CT2_EC06DB BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"'"+CRLF
	cQuery += " AND CT2_EC07DB BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"'"+CRLF
	cQuery += " AND CT2_EC09DB BETWEEN '"+MV_PAR18+"' AND '"+MV_PAR19+"'"+CRLF
	cQuery += " AND CT2_EC10D  BETWEEN '"+MV_PAR20+"' AND '"+MV_PAR21+"'"+CRLF
	
	If !EMPTY(MV_PAR17)
		cQuery+=" AND CT2_EC08DB = '"+MV_PAR17+"'"+CRLF
	Endif
	
	If !EMPTY(MV_PAR23)
		cQuery+=" AND CT2_CLORCD = '"+MV_PAR23+"' "+CRLF
	Endif
	
	If !EMPTY(MV_PAR24)
		cQuery+=" AND CT2_CLORCD = '"+MV_PAR24+"' "+CRLF
	Endif
	
	If !EMPTY(MV_PAR25)
		cQuery+=" AND CT2_OPERD = '"+MV_PAR25+"' "+CRLF
	Endif
	
	If !EMPTY(MV_PAR26)
		cQuery+=" AND CT2_OPERD = '"+MV_PAR26+"' "+CRLF
	Endif
	
	If !EMPTY(MV_PAR27)
		cQuery+=" AND CT2_UNORCD = '"+MV_PAR27+"' "+CRLF
	Endif
	
	cQuery += " AND CT2_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"+CRLF
	cQuery += " AND CT2_DC IN ('1','3') "+CRLF
	 IF !Empty(MV_PAR30 )
	 	cQuery+=" AND EXISTS (SELECT Z5_EC10 FROM SZ5010 SZ5, SZ3010 SZ3 WHERE SZ3.D_E_L_E_T_='' AND SZ5.D_E_L_E_T_='' AND Z3_CODIGO=CT2_EC10D AND Z5_EC10=CASE SZ3.Z3_MASTER WHEN '' THEN SZ3.Z3_CODIGO ELSE SZ3.Z3_MASTER END AND CT2_DATA BETWEEN Z5_DTINI AND Z5_DTFIM AND Z5_VEND='"+MV_PAR30+"') "+CRLF
	 END      
	
	cQuery += " UNION ALL"+CRLF
	
	cQuery += " SELECT CT2_CREDIT AS CONTA,'"+M0_CODIGO+"' EMPRES, "+CRLF 
	cQuery += " CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_HIST,0 VLRDEB, CT2_VALOR VLRCRED,"+CRLF
	cQuery += " CT2_CCC CCUSTO, CT2_CLVLCR CLVALOR, CT2_ITEMC ITEMCTB, CT2_EC05CR EC05, CT2_EC06CR EC06, CT2_EC07CR EC07, CT2_EC08CR EC08, CT2_EC09CR EC09, CT2_EC10C EC10, CT2_CLORCC CLORC, CT2_OPERC OPER, CT2_UNORCC UNORC" + CRLF
	cQuery += " FROM "+cCt2Table+" CT2 "+CRLF
	cQuery += " WHERE CT2_CREDIT BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"+CRLF
	cQuery += " AND D_E_L_E_T_=''"+CRLF
//	cQuery += " AND CT2_MOEDLC= '"+MV_PAR28+"'"+CRLF	IF MV_PAR28=='01'
	IF MV_PAR28=='01'
		IF SM0->M0_CODIGO=='01'
			cQuery += " AND CT2_MOEDLC= '01'"+CRLF
		ELSEIF SM0->M0_CODIGO=='02'
			cQuery += " AND CT2_MOEDLC= '02'"+CRLF
		ELSEIF SM0->M0_CODIGO=='05'
			cQuery += " AND CT2_MOEDLC= '01'"+CRLF
		END
	ELSEIF MV_PAR28=='02'
		IF SM0->M0_CODIGO=='01'
			cQuery += " AND CT2_MOEDLC= '02'"+CRLF
		ELSEIF SM0->M0_CODIGO=='02'
			cQuery += " AND CT2_MOEDLC= '01'"+CRLF
		ELSEIF SM0->M0_CODIGO=='05'
			cQuery += " AND CT2_MOEDLC= '02'"+CRLF
		END
	END	


	cQuery += " AND CT2_TPSALD='1'"+CRLF
	cQuery += " AND CT2_CCC    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"+CRLF
	cQuery += " AND CT2_CLVLCR BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"+CRLF
	cQuery += " AND CT2_ITEMC  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'"+CRLF
	cQuery += " AND CT2_EC05CR BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"'"+CRLF
	cQuery += " AND CT2_EC06CR BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"'"+CRLF
	cQuery += " AND CT2_EC07CR BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"'"+CRLF
	cQuery += " AND CT2_EC09CR BETWEEN '"+MV_PAR18+"' AND '"+MV_PAR19+"'"+CRLF
	cQuery += " AND CT2_EC10C  BETWEEN '"+MV_PAR20+"' AND '"+MV_PAR21+"'"+CRLF
	
	If !EMPTY(MV_PAR17)
		cQuery+=" AND CT2_EC08CR = '"+MV_PAR17+"'"+CRLF
	Endif
	
	If !EMPTY(MV_PAR23)
		cQuery+=" AND CT2_CLORCC = '"+MV_PAR23+"' "+CRLF
	Endif
	If !EMPTY(MV_PAR24)
		cQuery+=" AND CT2_CLORCC = '"+MV_PAR24+"' "+CRLF
	Endif
	If !EMPTY(MV_PAR25)
		cQuery+=" AND CT2_OPERC = '"+MV_PAR25+"' "+CRLF
	Endif
	If !EMPTY(MV_PAR26)
		cQuery+=" AND CT2_OPERC = '"+MV_PAR26+"' "+CRLF
	Endif
	IF !EMPTY(MV_PAR27)
		cQuery+=" AND CT2_UNORCC = '"+MV_PAR27+"' "+CRLF
	Endif
	cQuery += " AND CT2_DATA BETWEEN  '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"+CRLF
	cQuery += " AND CT2_DC IN ('2','3') "+CRLF
	 IF !Empty(MV_PAR30 )
	 	cQuery+=" AND EXISTS (SELECT Z5_EC10 FROM SZ5010 SZ5, SZ3010 SZ3 WHERE SZ3.D_E_L_E_T_='' AND SZ5.D_E_L_E_T_='' AND Z3_CODIGO=CT2_EC10C AND Z5_EC10=CASE SZ3.Z3_MASTER WHEN '' THEN SZ3.Z3_CODIGO ELSE SZ3.Z3_MASTER END AND CT2_DATA BETWEEN Z5_DTINI AND Z5_DTFIM AND Z5_VEND='"+MV_PAR30+"') "+CRLF
	 END      

	dbskip()
	
Enddo
cQuery += " ORDER BY CONTA,EMPRES,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA "+CRLF
	
MemoWrite("\ECOR400ED.sql",cQuery)
cQuery := ChangeQuery(cQuery)

If Select("QRY") > 0
	Dbselectarea("QRY")
	QRY->(DbClosearea())
EndIf

TcQuery cQuery New Alias "QRY"

TcSetField("QRY","CT2_DATA","D",8,0)

	dbSelectArea("QRY")
	qry->(dbGoTop())
	
	oReport:SetMeter(QRY->(LastRec()))	
 
	//Irei percorrer todos os meus registros
	While !Eof()
		
		If oReport:Cancel()
			Exit
		EndIf
	
		//inicializo a primeira seção
		oSecCab0:Init()
 
		oReport:IncMeter()
					
		cCONTA:= QRY->CONTA
		IncProc("Imprimindo ")
		
		//imprimo a primeira seção				
		oSecCab0:Cell("CONTA"):SetValue(QRY->CONTA)
		oSecCab0:Cell("DESCCONTA"):SetValue(Posicione("CT1",1,xFilial("CT1")+QRY->CONTA,"CT1_DESC01"))
		
		oSecCab0:Printline()
		
		//inicializo a segunda seção
		oSecCab1:init()
		
		//verifico se o codigo da NCM é mesmo, se sim, imprimo o produto
		While cCONTA==QRY->CONTA.AND.!EOF()
			oReport:IncMeter()		
		
			IncProc("Imprimindo DADOS")
			
			//oSecCab1:Cell("EMPRES"):SetValue(QRY->EMPRES)
			//oSecCab1:Cell("CT2_DATA"):SetValue(QRY->CT2_DATA)
			//oSecCab1:Cell("CT2_LOTE"):SetValue(QRY->CT2_LOTE)			
			//oSecCab1:Cell("CT2_LOTE"):SetValue(QRY->CT2_LOTE)			
			//oSecCab1:Cell("CT2_DOC"):SetValue(QRY->CT2_DOC)			
			//oSecCab1:Cell("CT2_LINHA"):SetValue(QRY->CT2_LINHA)			
			//oSecCab1:Cell("CT2_HIST"):SetValue(QRY->CT2_HIST)			
			//oSecCab1:Cell("VLRDEB"):SetValue(QRY->VLRDEB)			
			//oSecCab1:Cell("VLRCRED"):SetValue(QRY->VLRCRED)			
			
			oSecCab1:Printline()
	
 			QRY->(dbSkip())
 		EndDo		
 		//finalizo a segunda seção para que seja reiniciada para o proximo registro
 		oSecCab1:Finish()
 		//imprimo uma linha para separar uma NCM de outra
 		oReport:ThinLine()
 		//finalizo a primeira seção
		oSecCab0:Finish()
	Enddo

Return Nil

