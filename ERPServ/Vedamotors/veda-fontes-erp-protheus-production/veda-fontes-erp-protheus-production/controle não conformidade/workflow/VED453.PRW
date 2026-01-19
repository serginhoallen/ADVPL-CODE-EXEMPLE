#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED453    บAutor  Willian Wamser    บ Data ณ  26/11/21    	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de FNC nใo finalizadas para usuแrios       บฑฑ
ฑฑบDesc.     ณ responsaveis por elas.                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED453()

	Local cQuery:=""
	Local cEmails:=""
  Local cRecAnt:=""

	RPCSETENV("01","01")
  
  If(AllTrim(SuperGetMV(" VD453EMAIL",.F.,"/C/D/"))<>"")
	  cEmails:=AllTrim(SuperGetMV("VD453EMAIL",.F.,"/C/D/"))
  EndIf

	cQuery+= " SELECT "
  cQuery+= "   DISTINCT(I2.QI2_FNC) QI2_FNC, "
  cQuery+= "   QI2_GARINC, "
  cQuery+= "   QI2_NCHAMA ATENDIMENTO, "
  cQuery+= "   CASE "
  cQuery+= "     WHEN Z43_RESOLV = 'S' THEN (DATEDIFF(DAY, Z43_DTCADA, Z43_DTALTE)) "
  cQuery+= "     WHEN Z43_RESOLV = 'N' THEN (DATEDIFF(DAY, Z43_DTCADA, GETDATE())) "
  cQuery+= "     ELSE 0 "
  cQuery+= "   END AS DIAS_ENTRADA, "
  cQuery+= "   X5.X5_DESCRI AS SUPER_RESP, "
  cQuery+= "   I2.QI2_CODCLI, "
  cQuery+= "   I2.QI2_LOJCLI, "
  cQuery+= "   A1.A1_NOME, "
  cQuery+= "   QI2_VENDA NOTA_FISCAL, "
  cQuery+= "   I2.QI2_CODPRO COD_PRODUTO, "
  cQuery+= "   B1.B1_DESC DESCRICAO, "
  cQuery+= "   CASE "
  cQuery+= "     WHEN QI2_OCORRE = '' THEN DATEDIFF(DAY, QI2_OCORRE, GETDATE()) "
  cQuery+= "     WHEN QI2_CONREA = '' THEN DATEDIFF(DAY, QI2_OCORRE, GETDATE()) "
  cQuery+= "     ELSE DATEDIFF(DAY, QI2_OCORRE, QI2_CONREA) "
  cQuery+= "   END AS DATA_DIF, "
  cQuery+= "   CASE "
  cQuery+= "     WHEN I2.QI2_STATUS = '1' THEN 'REGISTRADA' "
  cQuery+= "     WHEN I2.QI2_STATUS = '2' THEN 'EM ANALISE' "
  cQuery+= "     WHEN I2.QI2_STATUS = '3' THEN 'PROCEDE' "
  cQuery+= "     WHEN I2.QI2_STATUS = '4' THEN 'NAO PROCEDE' "
  cQuery+= "     WHEN I2.QI2_STATUS = '5' THEN 'CANCELADA' "
  cQuery+= "     ELSE I2.QI2_STATUS "
  cQuery+= "   END QI2_STATUS, "
  cQuery+= "   CONVERT(DATE, I2.QI2_OCORRE, 103) AS DT_OCORRENCIA, "
  cQuery+= "   CASE "
  cQuery+= "     WHEN I2.QI2_CONPRE = '' THEN NULL "
  cQuery+= "     ELSE CONVERT(DATE, I2.QI2_CONPRE, 103) "
  cQuery+= "   END AS DT_PREV_ENCERRA, "
  cQuery+= "   QI2_MATRES, "
  cQuery+= "   QA.QAA_NOME, " 
  cQuery+= "   QA.QAA_EMAIL, "
  cQuery+= "   CASE "
  cQuery+= "     WHEN I2.QI2_ORIGEM = 'QIE' THEN 'INSP ENTRADA' "
  cQuery+= "     WHEN I2.QI2_ORIGEM = 'TMK' THEN 'CALLCENTER' "
  cQuery+= "     WHEN I2.QI2_ORIGEM = 'QNC' THEN 'QUALIDADE' "
  cQuery+= "     ELSE I2.QI2_ORIGEM "
  cQuery+= "   END QI2_ORIGEM "
  cQuery+= " FROM "+RetSqlName("QI2")+" I2 "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("SB1")+" AS B1 ON B1.B1_COD = QI2_CODPRO "
  cQuery+= "   AND B1.B1_FILIAL = '"+xFilial("SB1")+"' "
  cQuery+= "   AND B1.D_E_L_E_T_ <> '*' "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("SZV")+" AS ZV ON ZV.ZV_GRUPO = B1.B1_GRVENDA "
  cQuery+= "   AND ZV.ZV_FILIAL = '"+xFilial("SZV")+"' "
  cQuery+= "   AND ZV.D_E_L_E_T_ <> '*' "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("SX5")+" AS X52 ON X52.X5_FILIAL = '"+xFilial("SX5")+"' "
  cQuery+= "   AND X52.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND X52.X5_TABELA = 'ZV' "
  cQuery+= "   AND X52.X5_CHAVE = ZV.ZV_FAMILIA "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("QI0")+" Q1 ON ( "
  cQuery+= "     I2.QI2_CODCAU = Q1.QI0_CODIGO "
  cQuery+= "     AND Q1.QI0_TIPO = '1' "
  cQuery+= "   ) "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("QI0")+" Q2 ON ( "
  cQuery+= "     I2.QI2_CODEFE = Q2.QI0_CODIGO "
  cQuery+= "     AND Q2.QI0_TIPO = '2' "
  cQuery+= "   ) "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("QI0")+" Q3 ON ( "
  cQuery+= "     I2.QI2_CODORI = Q3.QI0_CODIGO "
  cQuery+= "     AND Q3.QI0_TIPO = '3' "
  cQuery+= "   ) "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("QI0")+" Q4 ON ( "
  cQuery+= "     I2.QI2_CODCAT = Q4.QI0_CODIGO "
  cQuery+= "     AND Q4.QI0_TIPO = '4' "
  cQuery+= "   ) "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("SA1")+" A1 ON A1.A1_COD = I2.QI2_CODCLI "
  cQuery+= "   AND A1.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND A1.A1_LOJA = I2.QI2_LOJCLI "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("QAA")+" QA ON QAA_MAT = QI2_MATRES "
  cQuery+= "   AND QA.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND QAA_FILIAL = '"+xFilial("QAA")+"' "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("QAA")+" QA2 ON QA2.QAA_MAT = QI2_MAT "
  cQuery+= "   AND QA2.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND QA2.QAA_FILIAL = '"+xFilial("QAA")+"' "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("SX5")+" X5 ON X5.X5_TABELA = 'ZX' "
  cQuery+= "   AND X5.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND X5.X5_FILIAL = '"+xFilial("SX5")+"' "
  cQuery+= "   AND X5.X5_CHAVE = QI2_SUPERV "
  
  cQuery+= "   LEFT OUTER JOIN "+RetSqlName("Z43")+" Z43 ON Z43_CODIGO = QI2_GARINC "
  cQuery+= "   AND Z43.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND Z43_FILIAL = '"+xFilial("Z43")+"' "
  
  cQuery+= " WHERE I2.D_E_L_E_T_ <> '*' "
  cQuery+= "   AND QI2_STATUS IN ('1','2') "
  /*cQuery+= "   AND QI2_OCORRE BETWEEN '20211001' AND '20211031' "
  cQuery+= "   AND QI2_FNC BETWEEN '      ' AND 'ZZZZZZ' "
  cQuery+= "   AND QI2_CODPRO BETWEEN '               ' AND 'ZZZZZZZZZZZZZZZ' "*/

  cQuery+= " ORDER BY QAA_NOME,DT_OCORRENCIA " 

	If Select("QRYVED453") <> 0
		QRYVED453->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED453"

	If (QRYVED453->(!Eof()))
	
		While (QRYVED453->(!Eof()))

      If(QRYVED453->QI2_MATRES <>'' .and. !Empty(QRYVED453->QI2_MATRES))

        if cRecAnt <> QRYVED453->QI2_MATRES .and. cRecAnt <> ""
          oProcess:Start()
          oProcess:Finish()
        endif

        if cRecAnt <> QRYVED453->QI2_MATRES

				  cRecAnt := QRYVED453->QI2_MATRES

          oProcess := TWFProcess():New("WFVD453",OemToAnsi("FNC em aberto - "+DTOC(Date())))
          oProcess:NewTask("WFVD453","\WORKFLOW\WFVD453.HTM")
          oProcess:cSubject := "FNC em aberto - "+DTOC(Date())
          oProcess:bReturn  := ""
          oHTML := oProcess:oHTML

          oHtml:ValByName("emissao",DTOC(Date()))

          oHtml:ValByName("usuario",AllTrim(QRYVED453->QAA_NOME))

          oProcess:cTo := AllTrim(QRYVED453->QAA_EMAIL)+';'+cEmails
                  
        Endif

        AAdd((oHtml:ValByName("it.fnc")), AllTrim(QRYVED453->QI2_FNC))
          AAdd((oHtml:ValByName("it.garinc")), AllTrim(QRYVED453->QI2_GARINC))
          AAdd((oHtml:ValByName("it.atendim")), AllTrim(QRYVED453->ATENDIMENTO))
          AAdd((oHtml:ValByName("it.superre")), AllTrim((QRYVED453->SUPER_RESP)))
          AAdd((oHtml:ValByName("it.cliente")), AllTrim(QRYVED453->QI2_CODCLI)+" "+AllTrim(QRYVED453->QI2_LOJCLI)+" - "+AllTRim(QRYVED453->A1_NOME))
          AAdd((oHtml:ValByName("it.nota")), AllTrim(QRYVED453->NOTA_FISCAL))
          AAdd((oHtml:ValByName("it.produto")), AllTrim(QRYVED453->COD_PRODUTO)+" - "+AllTrim(QRYVED453->DESCRICAO))
          AAdd((oHtml:ValByName("it.diasabe")), cValToChar(QRYVED453->DATA_DIF))
          AAdd((oHtml:ValByName("it.status")), AllTrim(QRYVED453->QI2_STATUS))
          AAdd((oHtml:ValByName("it.dtocorr")), DTOC(QRYVED453->DT_OCORRENCIA))
          AAdd((oHtml:ValByName("it.dtprven")), DTOC(QRYVED453->DT_PREV_ENCERRA))
          AAdd((oHtml:ValByName("it.matres")), AllTrim(QRYVED453->QI2_MATRES))
          AAdd((oHtml:ValByName("it.nomeres")), AllTrim(QRYVED453->QAA_NOME))
          AAdd((oHtml:ValByName("it.origem")), AllTrim(QRYVED453->QI2_ORIGEM))

      EndIf

			QRYVED453->(DBSkip())
		EndDo

	  if cRecAnt <> ''
		  oProcess:Start()
		  oProcess:Finish()
		endif	

	EndIf
	RpcClearEnv()
Return
