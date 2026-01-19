#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED340    บAutor  ณWillian Wamser Rosa  บ Data ณ  21/07/20  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Agendamento email de processos de projetos em aberto para  บฑฑ
ฑฑบ          ณ usuแrios.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED345()
**********************
	Local cQuery:=""
	cRecAnt := ""

	RPCSETENV("01","01") 

	cProcess := "WFPROCOOAB"
	cStatus  := "WFPROCOOAB"

	cQuery+=" SELECT "
	cQuery+="  Z17.Z17_CODPRO, "
	cQuery+="  Z15.Z15_DESCRI, "
	cQuery+="  Z17.Z17_ETAPA, "
	cQuery+="  Z16.Z16_DESCRI, "
	cQuery+="  Z15.Z15_COORDE, "
	cQuery+="  AE8.AE8_DESCRI, "
	cQuery+="  Z17.Z17_SEQUEN, "
	cQuery+="  AE8.AE8_EMAIL, "
	//cQuery+="  Z15.Z15_PRODUT, "
	//cQuery+="  SB1.B1_DESC, "
	cQuery+="  AE8.AE8_USER, "
	cQuery+="  (SELECT "
	cQuery+="  		X5_DESCRI "
	cQuery+="  	 FROM "
	cQuery+="  		"+RetSqlName("SX5")+" "
	cQuery+="  	 WHERE "
	cQuery+="  		D_E_L_E_T_<>'*' "
	cQuery+="  		AND "
	cQuery+="  		X5_TABELA='ZP' "
	cQuery+="  		AND "
	cQuery+="  		X5_CHAVE=Z15.Z15_GRPTIP) GRUPO_TIPO, "
	cQuery+="      Z21.Z21_DESCRI "

	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z17")+" Z17 "
	cQuery+="  INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 	Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0  AND Z15.Z15_STATUS = '0'"
	cQuery+="  INNER JOIN "+RetSqlName("Z16")+" Z16 ON  "
	cQuery+=" 	Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "
	cQuery+="  INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 	AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
	//cQuery+="  LEFT JOIN "+RetSqlName("SB1")+" SB1 ON "
	//cQuery+=" 		SB1.B1_COD=Z15.Z15_PRODUT AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*' "
	cQuery+="  INNER JOIN "+RetSqlName("Z21")+" Z21 ON
	cQuery+=" 		Z21.Z21_CODIGO = Z15.Z15_TIPO
	cQuery+=" 		AND Z21.D_E_L_E_T_<>'*' 
	cQuery+=" 		AND Z21.Z21_FILIAL='"+xFilial("SB1")+"'

	cQuery+=" WHERE "
	cQuery+="  Z17_STATUS NOT IN (3,5) "
	cQuery+="  AND "
	cQuery+="  Z17.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" ORDER BY Z15_COORDE,Z17_CODPRO, CAST(Z17_SEQUEN  AS INT)"

	Conout(" Geracao e-mail de projetos em atraso : "+cQuery)

	If Select("QRYPJCOO") <> 0
		QRYPJCOO->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYPJCOO",.T.,.F.)


	While QRYPJCOO->(!Eof()) 

		IF(QRYPJCOO->Z15_COORDE <>'' .and. !Empty(QRYPJCOO->Z15_COORDE))

			if cRecAnt <> QRYPJCOO->Z15_COORDE .and. cRecAnt <> ""
				oProcess:Start()
				oProcess:Finish()
				//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")
			endif
			
			if cRecAnt <> QRYPJCOO->Z15_COORDE

				cRecAnt := QRYPJCOO->Z15_COORDE
				oProcess := TWFProcess():New("WFPROCOOAB",OemToAnsi("Processos de Projetos de Coordenadores em Aberto"))
				oProcess:NewTask("WFPROCOOAB","\WORKFLOW\WFPROCOOAB.HTM")
				//RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,"WFPJTPEND","Selecionando Itens","WorkFlow")
				oProcess:cSubject := "Processos de Projetos de Coordenadores em Aberto"
				oProcess:bReturn  := ""
				oHTML := oProcess:oHTML
				
				oHtml:ValByName("emissao",DTOC(Date()))
				oHtml:ValByName("usuario",Lower(AllTrim(UsrRetName(QRYPJCOO->AE8_USER))))

				oProcess:cTo := QRYPJCOO->AE8_EMAIL

			Endif
			
			AAdd((oHtml:ValByName("it.projeto")), QRYPJCOO->Z17_CODPRO+" - "+QRYPJCOO->Z15_DESCRI)
			AAdd((oHtml:ValByName("it.sequencia")), QRYPJCOO->Z17_SEQUEN)
			AAdd((oHtml:ValByName("it.etapa")), QRYPJCOO->Z17_ETAPA+" - "+QRYPJCOO->Z16_DESCRI)
			AAdd((oHtml:ValByName("it.tipo")), QRYPJCOO->GRUPO_TIPO+">"+QRYPJCOO->Z21_DESCRI)
			//AAdd((oHtml:ValByName("it.produto")), QRYPJCOO->Z15_PRODUT+" - "+QRYPJCOO->B1_DESC)
		Endif
		QRYPJCOO->(DbSkip())
	End

	if cRecAnt <> ''
		oProcess:Start()
		oProcess:Finish()
		//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")

	endif	

	RpcClearEnv()

Return               
