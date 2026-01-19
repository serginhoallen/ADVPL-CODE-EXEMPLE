#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED396    ºAutor  ³Willian Wamser Rosa    º Data ³  01/03/21º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Baseado em cima do fonte MATR845 para executar em planilha. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED396()
	**********************
	Local oReport
	Local cPerg	:= 'VED396'


	//fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1
	Local oSection2

	oReport := TReport():New('VED396',"Relacao de Carga Acumulativa Analitica",,{|oReport| PrintReport(oReport)},"Relacao de Carga Acumulativa Analitica")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

//monta opção sintetico
	TRCell():New(oSection1,"HB_COD"		,"QRY","Centro de Trabalho"	   		,,30,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HB_NOME"	,"QRY","Desc. Cen. Trabalho"	   			,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HB_USO"		,"QRY","Hr. Utiliz."	   		    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"HB_UTEIS"	,"QRY","Hr. Uteis"	   		    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"UTILIZACAO"	,"QRY","Utilização"	   		    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)

	oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

	oSection2 := TRSection():New(oReport,/*Descricao da Sessao*/,{"QRY2"},/*Ordem*/)
	TRCell():New(oSection2,"HH_OP"			,"QRY2","OP"	   		    		,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"ALOCACAO"		,"QRY2","Alocado"	   		,/*"@E 999,999.99"*/,20,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"C2_PRODUTO"		,"QRY2","Produto"	   		    ,/*"@E 99,999,999.99"*/,25,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"B1_DESC"		,"QRY2","Desc. Produto"	   		    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"C2_QUANT"		,"QRY2","Qtde."	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"HH_OPER"		,"QRY2","Operação"	   		    ,/*"@E 999,999.99"*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"HH_USO"		    ,"QRY2","Utilização"	   		    ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)

	oSection2:SetTotalInLine(.F.)
	oSection2:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESSÃO PARA A VARIAVEL oSection1
	Local oSection2 := oReport:Section(2)
	Local cQuery:=""
	Local cQuery2:=""

	cQuery += " SELECT "
	cQuery += "  	HB.HB_COD, "
	cQuery += "  	HB.HB_NOME, "
	cQuery += "  	HB.HB_USO, "
	cQuery += "  	HB.HB_UTEIS, "
	cQuery += "  	ROUND(((HB_USO/HB_UTEIS)*100),2) UTILIZACAO "
	cQuery += " FROM "
	cQuery += "  	"+RetSqlName("SHB")+" HB "
	cQuery += " WHERE "
	cQuery += "  	HB.D_E_L_E_T_<>'*' "
	cQuery += "  	AND "
	cQuery += "  	HB.HB_FILIAL='"+xFilial("SHB")+"' "
	cQuery += "  	AND "
	cQuery += "  	HB.HB_COD BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQuery += "  ORDER BY HB_FILIAL, HB_COD "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	//seta os campos sinteticos

	TCSetField("QRY","HB_COD","C")
	TCSetField("QRY","HB_NOME","C")
	TCSetField("QRY","HB_USO","C")
	TCSetField("QRY","HB_UTEIS","C")
	TCSetField("QRY","UTILIZACAO","C")


	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

	While QRY->(!Eof())
		//coloca os registros na tela
		If(QRY->HB_USO>0 .and. QRY->UTILIZACAO>0)
			If oReport:Cancel()
				Exit
			ENDIF
			oSection1:PrintLine()

			cQuebra := ''

			oReport:SetMeter(RecCount())

			cQuebra := ""

			cQuery2:=""
			cQuery2 += " SELECT "
			cQuery2 += "	HH_OP, "
			cQuery2 += "	CASE WHEN H8_RECURSO<>'' THEN 'SIM' "
			cQuery2 += "		 WHEN (H8_RECURSO IS NULL OR H8_RECURSO='')  THEN 'NAO' "
			cQuery2 += "	END ALOCACAO, "
			cQuery2 += "	C2.C2_PRODUTO, "
			cQuery2 += "	B1.B1_DESC, "
			cQuery2 += "	C2_QUANT, "
			cQuery2 += "	HH_OPER, "
			cQuery2 += "	HH_USO "
			cQuery2 += " FROM "
			cQuery2 += "  "+RetSqlName("SHH")+" HH "
			cQuery2 += " 	 LEFT JOIN "+RetSqlName("SC2")+" C2 ON "
			cQuery2 += " 		C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN=HH.HH_OP AND C2.C2_FILIAL='"+xFilial("SC2")+"' AND C2.D_E_L_E_T_<>'*' "
			cQuery2 += " 	 LEFT JOIN "+RetSqlName("SB1")+" B1 ON "
			cQuery2 += " 		B1.B1_COD = C2.C2_PRODUTO AND B1.B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "
			cQuery2 += " 	 LEFT JOIN "+RetSqlName("SH8")+" H8 ON  "
			cQuery2 += " 		H8.H8_FILIAL='"+xFilial("SH8")+"' AND H8.D_E_L_E_T_<>'*' AND H8_OP =C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN AND H8.H8_DESDOBR=C2_ITEMGRD AND H8.H8_OPER = HH.HH_OPER "
			cQuery2 += " WHERE "
			cQuery2 += " 	HH.D_E_L_E_T_<>'*' "
			cQuery2 += " 	AND HH_FILIAL = '"+xFilial("SHH")+"' "
			cQuery2 += " 	AND HH_OP BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
			cQuery2 += " 	AND HH_CTRAB BETWEEN '"+QRY->HB_COD+"' AND '"+QRY->HB_COD+"' "
			//VERIFICA PARAMETRO MV_PAR06 = 2
			IF(MV_PAR06 == 2)
				//cQuery2 += " 	AND C2.C2_DATRF='' "
				cQuery2 += " AND (C2.C2_DATRF IS NULL OR C2.C2_DATRF='') "
			EndIf
			cQuery2 += " ORDER BY "
			cQuery2 += " 	HH_OP "
			
			If Select("QRY2") > 0
				dbSelectARea("QRY2")
				dbCloseArea()
			Endif

			cQuery2 := ChangeQuery(cQuery2)
			TCQUERY cQuery2 NEW ALIAS "QRY2"

			//DbSelectArea("QRY2")

			oSection2:Init()

			TCSetField("QRY2","HH_OP","C")
			TCSetField("QRY2","ALOCACAO","C")
			TCSetField("QRY2","C2_PRODUTO","C")
			TCSetField("QRY2","B1_DESC","C")
			TCSetField("QRY2","C2_QUANT","C")
			TCSetField("QRY2","HH_OPER","C")
			TCSetField("QRY2","HH_USO","C")

			While QRY2->(!Eof())
				//coloca os registros na tela

				If !fVerOP(mv_par05,QRY2->HH_OP)
					QRY2->(dbSkip())
					Loop
				EndIf

				If oReport:Cancel()
					Exit
				ENDIF

				oSection2:PrintLine()

				QRY2->(dbSkip())

			EndDo
			oSection2:Finish()
		EndIf

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

//Static Function fAjusteSx1(cPerg)
	**********************************

	/*U_XPutSx1(cPerg,"01","Data Inicial"	 	 	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data Inicial"},{""},{""})
	U_XPutSx1(cPerg,"02","Data Final"  		    ,"","","mv_ch2","D",8,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Data Final"},{""},{""})
	U_xPutSx1(cPerg,"03","Tipo Relatório"		,"","","mv_ch3","N",1,0,1,"C","","","","","mv_par03","Analítico","","","","Sintético","","","","","","","","","","","",{"Analítico"},{"Sintético"},{"Sem opção"})*/
//Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MtrAvalOP ³ Autor ³ Willian Wamser	    ³ Data ³ 01/03/21 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Valida se Op deve ser considerada em relatorio ou nao      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ MtrAvalOp(ExpN1,ExpC1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Variavel com valor do parametro                    ³±±
±±³          ³ ExpC1 = Alias a ser pesquisado                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function fVerOP(nSelecao,cOp)
	Local lRet:=.T.
	Local cQuery:=""

	cQuery+=" SELECT "
	cQuery+="  C2_TPOP "
	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("SC2")+" C2 "
	cQuery+=" WHERE "
	cQuery+="  C2.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  C2.C2_FILIAL='"+xFilial("SC2")+"' "
	cQuery+="  AND "
	cQuery+="  C2.C2_NUM+C2.C2_ITEM+C2.C2_SEQUEN='"+cOp+"' "

	If Select("QRYSC2") > 0
		dbSelectARea("QRYSC2")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSC2"

	nSelecao:=If(nSelecao == NIL,1,nSelecao)
	If QRYSC2->C2_TPOP == "P" .And. nSelecao == 1
		lRet:=.F.
	ElseIf QRYSC2->C2_TPOP $ " F" .And. nSelecao == 2
		lRet:=.F.
	EndIf

Return lRet
