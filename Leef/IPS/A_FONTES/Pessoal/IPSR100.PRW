#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSR100  º Autor ³ Fabio Briddi       º Data ³  13/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Indicadores Recrutamento e Selecao                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Industria Petroquimica do Sul                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function IPSR100()

/*
-------------------------------------------------------------------------------------------
Declaracao de Variaveis
-------------------------------------------------------------------------------------------
*/

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Indicadores Recrutamento e Selecao"
Local cPict         := ""
Local titulo        := "Indicadores Recrutamento e Selecao"
Local nLin          := 80
Local Cabec1        := "                            -------------------- Recrutados -------------------     ---------------------------------------------- Reprovados ---------------------------------------------     ------- Aprovados -------"
Local Cabec2        := ""
Local imprime       := .T.
Local aOrd          := {}
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "IPSR100"
Private nTipo       := 15
Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "IPSR100"
Private cPerg       := PADR("IPR100",10)
Private cString     := ""

// - Verifica se Existem as Perguntas da Rotina, Se não existirem serao criadas
//     cGpo ,cOrd,cPergunt               ,  ,  ,cVa     ,cTp,nT,nD,nP,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01        ,cDefSpa1,cDefEng1,cCnt01,cDef02        ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
PutSx1(cPerg,"01","Da Data Abertura ?"   ,"","","mv_ch1","D",08,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR01",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"02","Até Data Abertura ?"  ,"","","mv_ch2","D",08,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR02",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"03","Da Vaga ?"            ,"","","mv_ch3","C",06,00,00,"G" ,""  ,"SQS",""     ,""   ,"MV_PAR03",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"04","Ate a Vaga ?"         ,"","","mv_ch4","C",06,00,00,"G" ,""  ,"SQS",""     ,""   ,"MV_PAR04",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")

Pergunte(cPerg,.F.)

/*
-------------------------------------------------------------------------------------------
Monta a interface padrao com o usuario
-------------------------------------------------------------------------------------------
*/

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

Processa({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  13/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Pergunte(cPerg,.F.)

aDados := {}

cQry := "SELECT QS_VAGA, QS_DESCRIC, QS_NRVAGA "
cQry += "FROM " + RetSqlName("SQS") + " SQS "
cQry += "WHERE	QS_FILIAL	 	 = '" + xFilial("SQS") + "' "
cQry += "AND		QS_VAGA			>= '" + MV_PAR03 + "' "
cQry += "AND		QS_VAGA			<= '" + MV_PAR04 + "' "
cQry += "AND		QS_DTABERT		>= '" + DTOS(MV_PAR01) + "' "
cQry += "AND		QS_DTABERT		<= '" + DTOS(MV_PAR02) + "' "
cQry += "AND		SQS.D_E_L_E_T_	 = ''
cQry += "ORDER BY QS_VAGA, QS_DTABERT "
MemoWrite("IPSR100A.SQL",cQry)
cQuery := ChangeQuery(cQry)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB01",.T.,.T.)
DbSelectArea("TRB01")
Count to nReg
DbGoTop()
ProcRegua(nReg)
If !EOF()
	Do While !EOF()
		IncProc()
/*
		nBancoDados := 0
		cQry += " SELECT DISTINCT QD_CURRIC "        + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD, "                + CHR(13) + CHR(10)
		cQry += "      " + RetSqlName("SQG") + " SQG "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_	 = '' "                        + CHR(13) + CHR(10)
		cQry += " AND	QG_CURRIC		 = QD_CURRIC "                 + CHR(13) + CHR(10)
		cQry += " AND	SQG.D_E_L_E_T_	 = ''  "                       + CHR(13) + CHR(10)
		MemoWrite("IPSR100B.SQL",cQry)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB02",.T.,.T.)
		DbSelectArea("TRB02")
		DbGoTop()
		If !EOF()
			Do While !Eof()
				DbSelectArea("SQD")
				DbSetOrder(2)
				DbSeek(xFilial()+TRB01->QS_VAGA+TRB02->QD_CURRIC)
				lSoma := .T.
				Do While !Eof() .And. SQD->QD_VAGA+SQD->QD_CURRIC = TRB01->QS_VAGA+TRB02->QD_CURRIC
					If 	!(SQD->QD_RESULTA $ '01/02/  ')
						lSoma := .F.
					EndIf
					DbSkip()
				EndDo
				If lSoma
					
				EndIf
			
			EndIf
		
		EndIf
*/
		cQry += "(SELECT	COUNT(QD_CURRIC) AS TB_RES4 "              + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD, "                + CHR(13) + CHR(10)
		cQry += "      " + RetSqlName("SQG") + " SQG "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_	 = '' "                        + CHR(13) + CHR(10)
		cQry += " AND	QG_CURRIC		 = QD_CURRIC "                 + CHR(13) + CHR(10)
		cQry += " AND	QG_SITUAC		 = '003' "                     + CHR(13) + CHR(10)
		cQry += " AND	SQG.D_E_L_E_T_	 = '' ) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_ADMIT "                                        + CHR(13) + CHR(10)

		cQry := " SELECT "                                             + CHR(13) + CHR(10)
		cQry += "(SELECT	COUNT(QD_CURRIC) AS TB_RES1 "              + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD, "                + CHR(13) + CHR(10)
		cQry += "      " + RetSqlName("SQG") + " SQG "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA   		 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_TPPROCE		 = '10' "                      + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_	 = '' "                        + CHR(13) + CHR(10)
		cQry += " AND	QG_CURRIC	 	 = QD_CURRIC "                 + CHR(13) + CHR(10)
		cQry += " AND	QG_FONTE	 	 = '05' "                      + CHR(13) + CHR(10)
		cQry += " AND	SQG.D_E_L_E_T_	 = '' ) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_CONSULT, "                                     + CHR(13) + CHR(10)

		cQry += "(SELECT	COUNT(QD_CURRIC) AS TB_RES2 "              + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD, "                + CHR(13) + CHR(10)
		cQry += "      " + RetSqlName("SQG") + " SQG "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA   		 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_TPPROCE		 = '10' "                      + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_	 = '' "                        + CHR(13) + CHR(10)
		cQry += " AND	QG_CURRIC		 = QD_CURRIC "                 + CHR(13) + CHR(10)
		cQry += " AND	QG_FONTE		<> '05' "                      + CHR(13) + CHR(10)
		cQry += " AND	SQG.D_E_L_E_T_	 = '' ) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_BANCO, "                                       + CHR(13) + CHR(10)

		cQry += "(SELECT DISTINCT COUNT(QD_CURRIC) AS TB_RES3 "        + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD, "                + CHR(13) + CHR(10)
		cQry += "      " + RetSqlName("SQS") + " SQS "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA   		 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_	 = '' "                        + CHR(13) + CHR(10)
		cQry += " AND	QS_VAGA			 = QD_VAGA "                   + CHR(13) + CHR(10)
		cQry += " AND	QS_SITUACA		 = 4 "                         + CHR(13) + CHR(10)
		cQry += " AND	SQS.D_E_L_E_T_	 = ''  "                       + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_CURRIC ) "                               + CHR(13) + CHR(10)
		cQry += " AS TB_SUSP, "                                        + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES4 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_RESULTA 		 = '04' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA   		 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_AUSENTE, "                                     + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES4 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_TPPROCE 		 = '20' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA   		 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_DINAMIC, "                                     + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES5 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE QD_TPPROCE 		 = '30' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_PSICOT, "                                      + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES6 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_TPPROCE 		 = '40' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_REFER, "                                       + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES6 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_TPPROCE 		 = '50' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_INDIV, "                                       + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES7 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_TPPROCE 		 = '60' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_CHEFIA, "                                      + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES8 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_TPPROCE 		 = '70' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_PRATICO, "                                     + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES9 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE QD_TPPROCE 		 = '70' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '03' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_EXAMEAD, "                                     + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES8 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND   QD_TPPROCE 		 = '60' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		 = '08' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_BCDADOS, "                                     + CHR(13) + CHR(10)

		cQry += "(SELECT  COUNT(QD_TPPROCE) AS TB_RES8 "               + CHR(13) + CHR(10)
		cQry += " FROM " + RetSqlName("SQD") + " SQD "                 + CHR(13) + CHR(10)
		cQry += " WHERE	QD_FILIAL		 = '" + xFilial("SQD") + "' "  + CHR(13) + CHR(10)
		cQry += " AND   QD_TPPROCE 		 = '80' "                      + CHR(13) + CHR(10)
		cQry += " AND	QD_RESULTA 		IN ('01','02') "               + CHR(13) + CHR(10)
		cQry += " AND	QD_VAGA			 = '" + TRB01->QS_VAGA + "' "  + CHR(13) + CHR(10)
		cQry += " AND	SQD.D_E_L_E_T_ 	 = '' "                        + CHR(13) + CHR(10)
		cQry += " GROUP BY QD_VAGA, QD_TPPROCE) "                      + CHR(13) + CHR(10)
		cQry += " AS TB_ADMIT "                                        + CHR(13) + CHR(10)
*/
//		- Nessa Select nao pode usar a linha abaixo
//		cQuery := ChangeQuery(cQry)
		MemoWrite("IPSR100B.SQL",cQry)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB02",.T.,.T.)
		DbSelectArea("TRB02")
		DbGoTop()
		If !EOF()
			AAdd( aDados, {	TRB01->QS_VAGA,		;	// 01
							TRB01->QS_DESCRIC,	;	// 02
							TRB01->QS_NRVAGA,	;	// 03
							TRB02->TB_CONSULT,	;	// 04
							TRB02->TB_BANCO,	;	// 05
							TRB02->TB_SUSP,		;	// 06
							TRB02->TB_AUSENTE,	;	// 07
							TRB02->TB_DINAMIC,	;	// 08
							TRB02->TB_PSICOT,	;	// 09
							TRB02->TB_REFER,	;	// 10
							TRB02->TB_INDIV,	;	// 11
							TRB02->TB_CHEFIA,	;	// 12
							TRB02->TB_PRATICO,	;	// 13
							TRB02->TB_EXAMEAD,	;	// 14
							TRB02->TB_BCDADOS,	;	// 15
							TRB02->TB_ADMIT		;	// 16
							})
/*
		Else
			AAdd( aDados, {	TRB01->QS_VAGA,		;	// 01
							TRB01->QS_DESCRIC,	;	// 02
							TRB01->QS_NRVAGA,	;	// 03
							"",					;	// 04
							"",					;	// 05
							"",					;	// 06
							"",					;	// 07
							"",					;	// 08
							"",					;	// 09
							"",					;	// 10
							"",					;	// 11
							"",					;	// 12
							"",					;	// 13
							"",					;	// 14
							"",					;	// 15
							""					;	// 16
							})
*/
		EndIf
		DbSelectArea("TRB02")
		DbCloseArea()
		DbSelectArea("TRB01")
		DbSkip()
	EndDo
EndIf
DbSelectArea("TRB01")
DbCloseArea()

If Len(aDados) > 0
//               1  2 3 4 5 6 7 8 9 0 1 2 3 4 5 6
	aTotais := {}
	AAdd(aTotais,{"","",0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	If nLin > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	EndIf
//                                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22    
//                       01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//	@ nLin++ , 000 PSay "12345678901234567890123456           999          999          999          999              999          999          999          999          999          999          999          999              999          999"
//                      "                            -------------------- Recrutados -------------------     ---------------------------------------------- Reprovados ---------------------------------------------     ------- Aprovados -------"
	@ nLin++ , 000 PSay "                                   Vagas                                  Vagas              Nao     Coletiva                             Entrevista   Entrevista        Teste        Exame                              "
	@ nLin++ , 000 PSay "Cargo                            Abertas  Consultoria  Banco Dados    Suspensas     Compareceram     Dinamica Psicotecnico  Referencias   Individual       Chefia      Pratico  Admissional      Banco Dados    Admitidos"
	@ nLin++ , 000 PSay "--------------------------  ------------ ------------ ------------ ------------     ------------ ------------ ------------ ------------ ------------ ------------ ------------ ------------     ------------ ------------"
	  nLin++
	For x := 1 To Len(aDados)
		If nLin > 55
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		EndIf
		@ nLin , 000 PSay      Left(aDados[x,02],25)
		@ nLin , 037 PSay TransForm(aDados[x,03],"999")
		@ nLin , 050 PSay TransForm(aDados[x,04],"999")
		@ nLin , 063 PSay TransForm(aDados[x,05],"999")
		@ nLin , 076 PSay TransForm(aDados[x,06],"999")
		@ nLin , 093 PSay TransForm(aDados[x,07],"999")
		@ nLin , 106 PSay TransForm(aDados[x,08],"999")
		@ nLin , 119 PSay TransForm(aDados[x,09],"999")
		@ nLin , 132 PSay TransForm(aDados[x,10],"999")
		@ nLin , 145 PSay TransForm(aDados[x,11],"999")
		@ nLin , 158 PSay TransForm(aDados[x,12],"999")
		@ nLin , 171 PSay TransForm(aDados[x,13],"999")
		@ nLin , 184 PSay TransForm(aDados[x,14],"999")
		@ nLin , 201 PSay TransForm(aDados[x,15],"999")
		@ nLin , 214 PSay TransForm(aDados[x,16],"999")
		nLin++
		aTotais[1,03] += aDados[x,03] 
		aTotais[1,04] += aDados[x,04] 
		aTotais[1,05] += aDados[x,05] 
		aTotais[1,06] += aDados[x,06] 
		aTotais[1,07] += aDados[x,07] 
		aTotais[1,08] += aDados[x,08] 
		aTotais[1,09] += aDados[x,09] 
		aTotais[1,10] += aDados[x,10] 
		aTotais[1,11] += aDados[x,11] 
		aTotais[1,12] += aDados[x,12] 
		aTotais[1,13] += aDados[x,13] 
		aTotais[1,14] += aDados[x,14] 
		aTotais[1,15] += aDados[x,15] 
		aTotais[1,16] += aDados[x,16] 
	Next
	@ nLin++ , 000 PSay "--------------------------  ------------ ------------ ------------ ------------     ------------ ------------ ------------ ------------ ------------ ------------ ------------ ------------     ------------ ------------"
	  nLin++
	@ nLin , 000 PSay "T o t a i s ->"
	@ nLin , 037 PSay TransForm(aTotais[1,03],"999")
	@ nLin , 050 PSay TransForm(aTotais[1,04],"999")
	@ nLin , 063 PSay TransForm(aTotais[1,05],"999")
	@ nLin , 076 PSay TransForm(aTotais[1,06],"999")
	@ nLin , 093 PSay TransForm(aTotais[1,07],"999")
	@ nLin , 106 PSay TransForm(aTotais[1,08],"999")
	@ nLin , 119 PSay TransForm(aTotais[1,09],"999")
	@ nLin , 132 PSay TransForm(aTotais[1,10],"999")
	@ nLin , 145 PSay TransForm(aTotais[1,11],"999")
	@ nLin , 158 PSay TransForm(aTotais[1,12],"999")
	@ nLin , 171 PSay TransForm(aTotais[1,13],"999")
	@ nLin , 184 PSay TransForm(aTotais[1,14],"999")
	@ nLin , 201 PSay TransForm(aTotais[1,15],"999")
	@ nLin , 214 PSay TransForm(aTotais[1,16],"999")
EndIf

SET DEVICE TO SCREEN

If aReturn[5]==1
	DbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
-------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------
*/
