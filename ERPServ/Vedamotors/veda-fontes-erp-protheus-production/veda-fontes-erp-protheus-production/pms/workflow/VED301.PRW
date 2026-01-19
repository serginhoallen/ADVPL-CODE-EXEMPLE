#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED301    บAutor  ณWillian Wamser Rosa  บ Data ณ  12/09/19  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Agendamento email de projetos atrasados para usuarios	  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED301()
**********************
Local cQuery:=""

//RPCSETENV("01","01")   

cProcess := "WFPJTPEND"
cStatus  := "WFPJTPEND"
// REMOVER TOP 1, APENAS PARA TESTE POIS TEM MUITOS REGISTROS.
cQuery:= "SELECT  		                                                                                                        "                                           
cQuery+= "  AF8010.AF8_COORDE,                                                                                     				"
cQuery+= "  AF8010.AF8_PROJET,                                                                                     				"
cQuery+= "  AF8010.AF8_DESCRI,                                                                                     				"
cQuery+= "  1 AS CONTADOR,                                                                                                      "
cQuery+= "  AF8010.AF8_DTATUF,                                                                                     				"
cQuery+= "  CONVERT(DATETIME, AF8010.AF8_DATA, 103) AS AF8_DATA,                                                   				"
cQuery+= "  AF8010.AF8_TPPRJ,                                                                                      				"
cQuery+= "  AF8010.AF8_PRODUT,                                                                                     				"
cQuery+= "  SX5010.X5_DESCRI,                                                                                      				"
cQuery+= "  ( SELECT                                                                                                            "
cQuery+= "      TOP (1) RTRIM(AF9_TAREFA) + ':' + AF9_DESCRI AS Expr1                                                           "
cQuery+= "    FROM                                                                                                              "
cQuery+= "      "+RetSqlName("AF9")+"                                                                                           "
cQuery+= "    WHERE                                                                                                             "
cQuery+= "      (AF9_FILIAL = AF8010.AF8_FILIAL)                                                                   				"
cQuery+= "      AND (AF9_PROJET = AF8010.AF8_PROJET)                                                               				"
cQuery+= "      AND (AF9_REVISA = AF8010.AF8_REVISA)                                                               				"
cQuery+= "      AND (AF9_DTATUF = ' ')                                                                                          "
cQuery+= "      AND (D_E_L_E_T_ <> '*')                                                                                         "
cQuery+= "    ORDER BY                                                                                                          "
cQuery+= "      AF9_START,                                                                                                      "
cQuery+= "      AF9_HORAI                                                                                                       "
cQuery+= "  ) AS TAREFA,                                                                                                        "
cQuery+= "  ( SELECT                                                                                                            "
cQuery+= "      TOP (1) AE8010.AE8_DESCRI                                                                          				"
cQuery+= "    FROM                                                                                                              "
cQuery+= "      "+RetSqlName("AF9")+" AS AF9010_2                                                                               "
cQuery+= "      INNER JOIN "+RetSqlName("AFA")+" ON AF9010_2.AF9_PROJET = AFA010.AFA_PROJET                          			"
cQuery+= "      AND AF9010_2.AF9_REVISA = AFA010.AFA_REVISA                                                        				"
cQuery+= "      AND AF9010_2.AF9_TAREFA = AFA010.AFA_TAREFA                                                        				"
cQuery+= "      INNER JOIN "+RetSqlName("AE8")+" ON AFA010.AFA_RECURS = AE8010.AE8_RECURS               						"
cQuery+= "    WHERE                                                                                                             "
cQuery+= "      (AF9010_2.AF9_FILIAL = AF8010.AF8_FILIAL)                                                          				"
cQuery+= "      AND (AF9010_2.AF9_PROJET = AF8010.AF8_PROJET)                                                      				"
cQuery+= "      AND (AF9010_2.AF9_REVISA = AF8010.AF8_REVISA)                                                      				"
cQuery+= "      AND (AF9010_2.AF9_DTATUF = ' ')                                                                                 "
cQuery+= "      AND (AF9010_2.D_E_L_E_T_ <> '*')                                                                                "
cQuery+= "      AND (AFA010.AFA_FILIAL = AF8010.AF8_FILIAL)                                           							"
cQuery+= "      AND (AFA010.D_E_L_E_T_ <> '*')                                                                     				"
cQuery+= "      AND (AE8010.AE8_FILIAL = AF8010.AF8_FILIAL)                                           							"
cQuery+= "      AND (AE8010.D_E_L_E_T_ <> '*')                                                                     				"
cQuery+= "    ORDER BY                                                                                                          "
cQuery+= "      AF9010_2.AF9_START,                                                                                             "
cQuery+= "      AF9010_2.AF9_HORAI                                                                                              "
cQuery+= "  ) AS USUARIO,                                                                                                       "
cQuery+= "  (                                                                                                                   "
cQuery+= "    SELECT                                                                                                            "
cQuery+= "      TOP (1) AE8010.AE8_EMAIL                                                                           				"
cQuery+= "    FROM                                                                                                              "
cQuery+= "      "+RetSqlName("AF9")+" AS AF9010_2                                                                               "
cQuery+= "      INNER JOIN "+RetSqlName("AFA")+" ON AF9010_2.AF9_PROJET = AFA010.AFA_PROJET                          			"
cQuery+= "      AND AF9010_2.AF9_REVISA = AFA010.AFA_REVISA                                                        				"
cQuery+= "      AND AF9010_2.AF9_TAREFA = AFA010.AFA_TAREFA                                                        				"
cQuery+= "      INNER JOIN "+RetSqlName("AE8")+" ON AFA010.AFA_RECURS = AE8010.AE8_RECURS               						"
cQuery+= "    WHERE                                                                                                             "
cQuery+= "      (AF9010_2.AF9_FILIAL = AF8010.AF8_FILIAL)                                                          				"
cQuery+= "      AND (AF9010_2.AF9_PROJET = AF8010.AF8_PROJET)                                                      				"
cQuery+= "      AND (AF9010_2.AF9_REVISA = AF8010.AF8_REVISA)                                                      				"
cQuery+= "      AND (AF9010_2.AF9_DTATUF = ' ')                                                                                 "
cQuery+= "      AND (AF9010_2.D_E_L_E_T_ <> '*')                                                                                "
cQuery+= "      AND (AFA010.AFA_FILIAL = AF8010.AF8_FILIAL)                                           							"
cQuery+= "      AND (AFA010.D_E_L_E_T_ <> '*')                                                                     				"
cQuery+= "      AND (AE8010.AE8_FILIAL = AF8010.AF8_FILIAL)                                           							"
cQuery+= "      AND (AE8010.D_E_L_E_T_ <> '*')                                                                     				"
cQuery+= "    ORDER BY                                                                                                          "
cQuery+= "      AF9010_2.AF9_START,                                                                                             "
cQuery+= "      AF9010_2.AF9_HORAI                                                                                              "
cQuery+= "  ) AS EMAIL_USUARIO,                                                                                                 "
cQuery+= "  (SELECT                                                                                                             "
cQuery+= "      AE8_DESCRI                                                                                                      "
cQuery+= "    FROM                                                                                                              "
cQuery+= "      "+RetSqlName("AE8")+" AS AE8                                                                                    "
cQuery+= "    WHERE                                                                                                             "
cQuery+= "      (AE8_FILIAL = '"+xFilial("AE8")+"')                                                                             "
cQuery+= "      AND (AE8_RECURS = AF8010.AF8_COORDE)                                                               				"
cQuery+= "      AND (D_E_L_E_T_ <> '*')                                                                                         "
cQuery+= "  ) AS NOME_COORDENADOR,                                                                                              "
cQuery+= "  (SELECT                                                                                                             "
cQuery+= "      AE8_EMAIL                                                                                                       "
cQuery+= "    FROM                                                                                                              "
cQuery+= "      "+RetSqlName("AE8")+" AS AE8                                                                                    "
cQuery+= "    WHERE                                                                                                             "
cQuery+= "      (AE8_FILIAL = '"+xFilial("AE8")+"')                                                                             "
cQuery+= "      AND (AE8_RECURS = AF8010.AF8_COORDE)                                                               				"
cQuery+= "      AND (D_E_L_E_T_ <> '*')                                                                                         "
cQuery+= "  ) AS COORDERNADOR_EMAIL                                                                                             "
cQuery+= "FROM                                                                                                                  "
cQuery+= "  "+RetSqlName("AF8")+"                                                                                               "
cQuery+= "  INNER JOIN "+RetSqlName("SX5")+" ON AF8010.AF8_TPPRJ = SX5010.X5_CHAVE                      						"
cQuery+= "WHERE                                                                                                                 "
cQuery+= "  (AF8010.AF8_FILIAL = '"+xFilial("AF8")+"')                                                             				"
cQuery+= "  AND (AF8010.AF8_DATA >='20190101')																					"
cQuery+= "  AND (AF8010.AF8_DTATUF = ' ')                                                                          				"
cQuery+= "  AND (AF8010.D_E_L_E_T_ <> '*')                                                                         				"
cQuery+= "  AND (SX5010.X5_FILIAL = ' ')                                                                           				"
cQuery+= "  AND (SX5010.X5_TABELA = 'FE')                                                                          				"
cQuery+= "  AND (SX5010.D_E_L_E_T_ <> '*')                                                                         				"
cQuery+= "  AND EXISTS (                                                                                                        "
cQuery+= "    SELECT                                                                                                            "
cQuery+= "      TOP (1) AF9_TAREFA                                                                                              "
cQuery+= "    FROM                                                                                                              "
cQuery+= "      "+RetSqlName("AF9")+" AS AF9010_1                                                                               "
cQuery+= "    WHERE                                                                                                             "
cQuery+= "      (AF9_FILIAL = AF8010.AF8_FILIAL)                                                                   				"
cQuery+= "      AND (AF9_PROJET = AF8010.AF8_PROJET)                                                               				"
cQuery+= "      AND (AF9_REVISA = AF8010.AF8_REVISA)                                                               				"
cQuery+= "      AND (D_E_L_E_T_ <> '*')                                                                                         "
cQuery+= "      AND (AF9_DTATUF = ' ')                                                                                          "
cQuery+= "  )                                                                                                                   "
cQuery+= "Order by 11                                                                                                           "


Conout(" Geracao e-mail de projetos em atraso : "+cQuery)

If Select("PJAT") <> 0
	PJAT->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"PJAT",.T.,.F.)
cUsuAnt := ""

While PJAT->(!Eof()) 

	IF(PJAT->USUARIO <>'' .and. !Empty(PJAT->USUARIO))

		if cUsuAnt <> PJAT->USUARIO .and. cUsuAnt <> ""
			oProcess:Start()
			oProcess:Finish()
			//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")
		endif
		
		if cUsuAnt <> PJAT->USUARIO
			cUsuAnt := PJAT->USUARIO
			oProcess := TWFProcess():New("WFPJTPEND",OemToAnsi("Pedidos em atraso"))
			oProcess:NewTask("WFPJTPEND","\WORKFLOW\WFPJTPEND.HTM")
			//RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,"WFPJTPEND","Selecionando Itens","WorkFlow")
			oProcess:cSubject := "Projetos em atraso"
			oProcess:bReturn  := ""
			oHTML := oProcess:oHTML
			
			oHtml:ValByName("emissao",DTOC(Date()))
			oHtml:ValByName("usuario",RTRIM(PJAT->USUARIO))

			oProcess:cTo := PJAT->EMAIL_USUARIO

		Endif
		
		AAdd((oHtml:ValByName("it.projeto")), PJAT->AF8_PROJET)
		AAdd((oHtml:ValByName("it.descriprj")), PJAT->AF8_DESCRI)
		AAdd((oHtml:ValByName("it.data")), DTOC(PJAT->AF8_DATA))
		AAdd((oHtml:ValByName("it.tpprj")), PJAT->AF8_TPPRJ)
		AAdd((oHtml:ValByName("it.descritab")), PJAT->X5_DESCRI)
		AAdd((oHtml:ValByName("it.produto")), PJAT->AF8_PRODUT)
		AAdd((oHtml:ValByName("it.tarefa")), PJAT->tarefa)
	Endif
	PJAT->(DbSkip())
End

if cUsuAnt <> ''
	oProcess:Start()
	oProcess:Finish()
	//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")

endif	

//RpcClearEnv()

Return               
