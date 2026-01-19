#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBRCOM2  ºAutor  ³ Eduardo Souza      º Data ³ 29/09/2016  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatório de itens da nota fiscal de entrada.              º±±
±±º          ³ solicitação chamado 20160927109090                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 11                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBRCOM2()
	Private oReport  	:= Nil
	Private oSecCab 	:= Nil
	Private cPerg 	 	:= PadR ("AMBRCOM2", Len (SX1->X1_GRUPO))
	
	ValidPerg(cPerg)
	
	ReportDef()
	oReport	:PrintDialog()	
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³ Vinícius Moreira   º Data ³ 21/10/2013  º±±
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

oReport := TReport():New("AMBRCOM2","Relação de Itens de NFs de Entrada",cPerg,{|oReport| PrintReport(oReport)},"Impressão de itens da nota fiscal de entrada.")
oReport:SetLandscape(.T.)

oSecCab := TRSection():New( oReport , "Notas", {"QRY"} )
TRCell():New( oSecCab, "D1_FILIAL"     , "QRY")
TRCell():New( oSecCab, "D1_COD"        , "QRY")
TRCell():New( oSecCab, "B1_DESC"       , "QRY")
TRCell():New( oSecCab, "D1_SERIE"      , "QRY")
TRCell():New( oSecCab, "D1_DOC"        , "QRY")
TRCell():New( oSecCab, "D1_ITEM"       , "QRY")
TRCell():New( oSecCab, "D1_EMISSAO"    , "QRY")
TRCell():New( oSecCab, "D1_TIPO"       , "QRY")
TRCell():New( oSecCab, "D1_FORNECE"    , "QRY")
TRCell():New( oSecCab, "D1_LOJA"    	, "QRY")
TRCell():New( oSecCab, "A2_NOME" 	   , "QRY")
TRCell():New( oSecCab, "D1_CC"         , "QRY")
TRCell():New( oSecCab, "D1_ITEMCTA"    , "QRY")
TRCell():New( oSecCab, "D1_QUANT"      , "QRY")
TRCell():New( oSecCab, "D1_VUNIT"      , "QRY")
TRCell():New( oSecCab, "D1_TOTAL"      , "QRY")

//TRFunction():New(/*Cell*/     ,/*cId*/,/*Function*/,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,/*Section*/)
TRFunction():New(oSecCab:Cell("D1_DOC"),/*cId*/,"COUNT"     ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.           ,.T.           ,.F.        ,oSecCab)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AMBCON02  ºAutor  ³ Vinícius Moreira   º Data ³ 21/10/2013  º±±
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
	Local cQuery     := ""

	Pergunte(cPerg,.F.)
		
		cQuery += " SELECT D1_FILIAL,D1_COD,B1_DESC,D1_SERIE,D1_DOC,D1_ITEM,D1_EMISSAO,D1_TIPO," + CRLF
		cQuery += " D1_FORNECE,D1_LOJA," + CRLF
		cQuery += " CASE WHEN D1_TIPO = 'B' OR D1_TIPO = 'D' THEN " + CRLF  
		cQuery += " (SELECT A1_NOME FROM "+RetSqlName("SA1")+" SA1 WHERE SA1.D_E_L_E_T_='' AND A1_COD = D1_FORNECE AND A1_LOJA = D1_LOJA AND SUBSTRING(D1_FILIAL,1,2)=A1_FILIAL) " + CRLF
		cQuery += " ELSE " + CRLF
		cQuery += " (SELECT A2_NOME FROM "+RetSqlName("SA2")+" SA2 WHERE SA2.D_E_L_E_T_='' AND A2_COD = D1_FORNECE AND A2_LOJA = D1_LOJA AND SUBSTRING(D1_FILIAL,1,2)=A2_FILIAL) " + CRLF
		cQuery += " END AS A2_NOME, " + CRLF
		cQuery += " D1_CC,D1_ITEMCTA,sum(D1_QUANT) AS D1_QUANT,SUM(D1_VUNIT) AS D1_VUNIT,SUM(D1_TOTAL) AS D1_TOTAL" + CRLF
		cQuery += " FROM "+RetSqlName("SD1")+" D1, "+RetSqlName("SB1")+" B1 " + CRLF
		cQuery += " WHERE D1.D_E_L_E_T_='' AND B1.D_E_L_E_T_=''" + CRLF
		cQuery += " AND D1_FILIAL BETWEEN '"+Alltrim(MV_PAR01)+"' AND '"+Alltrim(MV_PAR02)+"' " + CRLF
		cQuery += " AND B1_COD BETWEEN '"+Alltrim(MV_PAR03)+"' AND '"+Alltrim(MV_PAR04)+"'" + CRLF
		cQuery += " AND D1_EMISSAO BETWEEN '"+DtoS(MV_PAR05)+"' AND '"+DtoS(MV_PAR06)+"'" + CRLF
		cQuery += " AND D1_COD = B1_COD AND  SUBSTRING(D1_FILIAL,1,2)=B1_FILIAL" + CRLF
		cQuery += " GROUP BY D1_FILIAL, D1_COD,B1_DESC,D1_SERIE,D1_DOC,D1_ITEM,D1_EMISSAO,D1_TIPO,D1_FORNECE,D1_LOJA,D1_CC,D1_ITEMCTA" + CRLF
		cQuery += " ORDER BY D1_FILIAL, D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA" + CRLF
		    
		cQuery := ChangeQuery(cQuery)
		
		If Select("QRY") > 0
			Dbselectarea("QRY")
			QRY->(DbClosearea())
		EndIf
		
		TcQuery cQuery New Alias "QRY"
		
		oSecCab:BeginQuery()
		oSecCab:EndQuery({{"QRY"},cQuery})    
		oSecCab:Print()
	
Return Nil   

***************************************************************
//+-------------------------------------------
//|Função: ValidPerg - Valida Perguntas
//+-------------------------------------------
Static Function ValidPerg(cPerg)
	Local nTamSX1  := Len(SX1->X1_GRUPO)
	Local cPerg	   := PADR(cPerg,nTamSX1)
	Local aRegs		:= {}
	Local nI			:= 0
	Local nJ			:= 0
	
	//           Grupo  /Ordem/Pergunta                                             /Variavel/Tipo/Tamanho                  /Decimal/Presel/GSC/Valid/Var01/Def01 	/Cnt01/Var02/Def02      	/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	aAdd(aRegs, {cPerg, "01", "Filial de	?", "Filial de   ?", "Filial de   ?", "mv_ch1", "C", TamSX3("D1_FILIAL")[1]	, 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "02", "Filial até	?", "Filial até  ?", "Filial até  ?", "mv_ch2", "C", TamSX3("D1_FILIAL")[1]	, 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SM0"	})
	aAdd(aRegs, {cPerg, "03", "Produto de	?", "Produto de  ?", "Produto de  ?", "mv_ch3", "C", TamSX3("B1_COD")[1]		, 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SB1"	})
 	aAdd(aRegs, {cPerg, "04", "Produto até	?", "Produto até ?", "Produto até ?", "mv_ch4", "C", TamSX3("B1_COD")[1]		, 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SB1"	})
   aAdd(aRegs, {cPerg, "05", "Emissão de	?", "Emissão de  ?", "Emissão de  ?", "mv_ch5", "D", 08								, 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	aAdd(aRegs, {cPerg, "06", "Emissão até	?", "Emissão até ?", "Emissão até ?", "mv_ch6", "D", 08								, 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""		})
	
 	SX1->(DbSetOrder(1))
	For nI := 1 to Len(aRegs)
		If !SX1->(DbSeek(cPerg + aRegs[nI, 2]))
			RecLock("SX1", .T.)
			For nJ := 1 to Len(aRegs[nI])
				FieldPut(nJ, aRegs[nI, nJ])                                                      
			Next nJ
			SX1->(MsUnlock())
		EndIf
	Next nI
RETURN(.T.)