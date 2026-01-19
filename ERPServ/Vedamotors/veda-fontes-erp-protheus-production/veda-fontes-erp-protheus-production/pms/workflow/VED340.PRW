#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED340    บAutor  ณWillian Wamser Rosa  บ Data ณ  16/06/19  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Agendamento email de processos de projetos em aberto para  บฑฑ
ฑฑบ          ณ usuแrios.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED340()
**********************
	Local cQuery:=""
	Local cQuery2:=""
	//Local lPasRec:=.F.
	cRecAnt := ""

	RPCSETENV("01","01") 
	
	cProcess := "WFAVPJABRT"
	cStatus  := "WFAVPJABRT"

	cQuery+=" SELECT "
	cQuery+="  Z17.Z17_CODPRO, "
	cQuery+="  Z15.Z15_DESCRI, "
	cQuery+="  Z17.Z17_ETAPA, "
	cQuery+="  Z16.Z16_DESCRI, "
	cQuery+="  Z17.Z17_RECURS, "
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
	cQuery+="      Z21.Z21_DESCRI, "

	cQuery+=" ( "
	cQuery+=" 	SELECT "
	cQuery+=" 		TOP 1  Z171.Z17_SEQUEN "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z17")+" Z171 "
	cQuery+=" 	WHERE "
	cQuery+=" 		Z171.Z17_STATUS NOT IN (3, 5) "
	cQuery+=" 		AND Z171.D_E_L_E_T_ <> '*' "
	cQuery+=" 		AND Z171.Z17_FILIAL = '"+xFilial("Z17")+"' "
	cQuery+=" 		AND Z171.Z17_CODPRO=Z17.Z17_CODPRO "
	cQuery+=" 	ORDER BY CAST(Z171.Z17_SEQUEN AS INT) "
	cQuery+=" ) SQ_ATUAL, "

	cQuery+=" ( "
	cQuery+=" 	SELECT "
	cQuery+=" 		TOP 1  Z161.Z16_DESCRI "
	cQuery+=" 	FROM "
	cQuery+=" 		"+RetSqlName("Z17")+" Z171 "
	
	cQuery+=" 		INNER JOIN "+RetSqlName("Z16")+" Z161 ON Z161.Z16_CODIGO = Z171.Z17_ETAPA "
	cQuery+=" 			AND Z161.Z16_FILIAL = '"+xFilial("Z16")+"' "
	cQuery+=" 			AND Z161.D_E_L_E_T_ <> '*' "
	
	cQuery+=" 	WHERE "
	cQuery+=" 		Z171.Z17_STATUS NOT IN (3, 5) "
	cQuery+=" 		AND Z171.D_E_L_E_T_ <> '*' "
	cQuery+=" 		AND Z171.Z17_FILIAL = '"+xFilial("Z17")+"' "
	cQuery+=" 		AND Z171.Z17_CODPRO=Z17.Z17_CODPRO "
	cQuery+=" 	ORDER BY CAST(Z171.Z17_SEQUEN AS INT) "
	cQuery+=" ) ETAPA_ATUAL "

	cQuery+=" FROM "
	cQuery+="  "+RetSqlName("Z17")+" Z17 "
	cQuery+="  INNER JOIN "+RetSqlName("Z15")+" Z15 ON "
	cQuery+=" 	Z15.Z15_CODPRO=Z17.Z17_CODPRO AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' AND Z15.D_E_L_E_T_<>'*' AND Z15.Z15_MODELO = 0 AND Z15.Z15_STATUS = '0' "
	cQuery+="  INNER JOIN "+RetSqlName("Z16")+" Z16 ON  "
	cQuery+=" 	Z16.Z16_CODIGO=Z17.Z17_ETAPA AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' AND Z16.D_E_L_E_T_<>'*' "
	cQuery+="  INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 	AE8.AE8_RECURS=Z17.Z17_RECURS AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "
	//cQuery+="  LEFT JOIN "+RetSqlName("SB1")+" SB1 ON "
	//cQuery+=" 		SB1.B1_COD=Z15.Z15_PRODUT AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*' "
	cQuery+="  LEFT JOIN "+RetSqlName("Z21")+" Z21 ON
	cQuery+=" 		Z21.Z21_CODIGO = Z15.Z15_TIPO
	cQuery+=" 		AND Z21.D_E_L_E_T_<>'*' 
	cQuery+=" 		AND Z21.Z21_FILIAL='"+xFilial("Z21")+"'

	cQuery+=" WHERE "
	cQuery+="  Z17_STATUS NOT IN (3,5) "
	cQuery+="  AND "
	cQuery+="  Z17.D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  Z17_FILIAL='"+xFilial("Z17")+"' "
	cQuery+=" ORDER BY Z17_RECURS,Z17_CODPRO, CAST(Z17_SEQUEN  AS INT)"

	Conout(" Geracao e-mail de projetos em atraso : "+cQuery)

	If Select("QRYPJAT") <> 0
		QRYPJAT->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYPJAT",.T.,.F.)


	While QRYPJAT->(!Eof()) 

		IF(QRYPJAT->Z17_RECURS <>'' .and. !Empty(QRYPJAT->Z17_RECURS))

			if cRecAnt <> QRYPJAT->Z17_RECURS .and. cRecAnt <> ""
				oProcess:Start()
				oProcess:Finish()
				//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")
			endif
			
			if cRecAnt <> QRYPJAT->Z17_RECURS

				cRecAnt := QRYPJAT->Z17_RECURS
				

				cQuery2+=" SELECT Z17.Z17_CODPRO, "
				cQuery2+=" 	Z15.Z15_DESCRI, "
				cQuery2+=" 	Z17.Z17_ETAPA, "
				cQuery2+=" 	Z16.Z16_DESCRI, "
				cQuery2+=" 	Z17.Z17_RECURS, "
				cQuery2+=" 	AE8.AE8_DESCRI, "
				cQuery2+=" 	Z17.Z17_SEQUEN, "
				cQuery2+=" 	AE8.AE8_EMAIL, "
				cQuery2+=" 	AE8.AE8_USER, "
				cQuery2+=" 	( "
				cQuery2+=" 		SELECT X5_DESCRI "
				cQuery2+=" 		FROM "+RetSqlName("SX5")+" "
				cQuery2+=" 		WHERE D_E_L_E_T_ <> '*' "
				cQuery2+="	 		AND X5_TABELA = 'ZP' "
				cQuery2+=" 			AND X5_CHAVE = Z15.Z15_GRPTIP "
				cQuery2+=" 	) GRUPO_TIPO, "
				cQuery2+=" 	Z21.Z21_DESCRI, "

				cQuery2+=" ( "
				cQuery2+=" 	SELECT "
				cQuery2+=" 		TOP 1  Z171.Z17_SEQUEN "
				cQuery2+=" 	FROM "
				cQuery2+=" 		"+RetSqlName("Z17")+" Z171 "
				cQuery2+=" 	WHERE "
				cQuery2+=" 		Z171.Z17_STATUS NOT IN (3, 5) "
				cQuery2+=" 		AND Z171.D_E_L_E_T_ <> '*' "
				cQuery2+=" 		AND Z171.Z17_FILIAL = '"+xFilial("Z17")+"' "
				cQuery2+=" 		AND Z171.Z17_CODPRO=Z17.Z17_CODPRO "
				cQuery2+=" 	ORDER BY CAST(Z171.Z17_SEQUEN AS INT) "
				cQuery2+=" ) SQ_ATUAL, "

				cQuery2+=" ( "
				cQuery2+=" 	SELECT "
				cQuery2+=" 		TOP 1  Z161.Z16_DESCRI "
				cQuery2+=" 	FROM "
				cQuery2+=" 		"+RetSqlName("Z17")+" Z171 "
				
				cQuery2+=" 		INNER JOIN "+RetSqlName("Z16")+" Z161 ON Z161.Z16_CODIGO = Z171.Z17_ETAPA "
				cQuery2+=" 			AND Z161.Z16_FILIAL = '"+xFilial("Z16")+"' "
				cQuery2+=" 			AND Z161.D_E_L_E_T_ <> '*' "
				
				cQuery2+=" 	WHERE "
				cQuery2+=" 		Z171.Z17_STATUS NOT IN (3, 5) "
				cQuery2+=" 		AND Z171.D_E_L_E_T_ <> '*' "
				cQuery2+=" 		AND Z171.Z17_FILIAL = '"+xFilial("Z17")+"' "
				cQuery2+=" 		AND Z171.Z17_CODPRO=Z17.Z17_CODPRO "
				cQuery2+=" 	ORDER BY CAST(Z171.Z17_SEQUEN AS INT) "
				cQuery2+=" ) ETAPA_ATUAL "

				cQuery2+=" FROM "+RetSqlName("Z17")+" Z17 "

				cQuery2+=" 	INNER JOIN "+RetSqlName("Z15")+" Z15 ON Z15.Z15_CODPRO = Z17.Z17_CODPRO "
				cQuery2+=" 	AND Z15.Z15_FILIAL = '"+xFilial("Z15")+"' "
				cQuery2+=" 	AND Z15.D_E_L_E_T_ <> '*' "
				cQuery2+=" 	AND Z15.Z15_MODELO = 0 "
				cQuery2+=" 	AND Z15.Z15_STATUS = '0' "

				cQuery2+=" 	INNER JOIN "+RetSqlName("Z16")+" Z16 ON Z16.Z16_CODIGO = Z17.Z17_ETAPA "
				cQuery2+=" 	AND Z16.Z16_FILIAL = '"+xFilial("Z16")+"' "
				cQuery2+=" 	AND Z16.D_E_L_E_T_ <> '*' "

				cQuery2+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON AE8.AE8_RECURS = Z17.Z17_RECURS "
				cQuery2+=" 	AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' "
				cQuery2+=" 	AND AE8.D_E_L_E_T_ <> '*' "

				cQuery2+=" 	LEFT JOIN "+RetSqlName("Z21")+" Z21 ON Z21.Z21_CODIGO = Z15.Z15_TIPO "
				cQuery2+=" 	AND Z21.D_E_L_E_T_ <> '*' " "
				cQuery2+=" 	AND Z21.Z21_FILIAL = '"+xFilial("Z21")+"' "

				cQuery2+=" WHERE Z17_STATUS NOT IN (3, 5) "
				cQuery2+=" 	AND Z17.D_E_L_E_T_ <> '*' "
				cQuery2+=" 	AND Z17.Z17_FILIAL = '"+xFilial("Z17")+"' "
				cQuery2+=" 	AND Z17.Z17_RECURS='"+QRYPJAT->Z17_RECURS+"' "
				cQuery2+=" 	AND "
				cQuery2+=" 	((	SELECT  "
				cQuery2+=" 			COUNT(Z172.Z17_IDENTI) "
				cQuery2+=" 		FROM "
				cQuery2+=" 			"+RetSqlName("Z17")+" Z172 "
				cQuery2+=" 		WHERE "
				cQuery2+=" 			Z172.Z17_STATUS NOT IN (3, 5) "
				cQuery2+=" 			AND "
				cQuery2+=" 			Z172.Z17_CODPRO=Z17.Z17_CODPRO "
				cQuery2+=" 			AND "
				cQuery2+=" 			Z172.Z17_SEQUEN<>'' "
				cQuery2+=" 			AND "
				cQuery2+=" 			CAST(Z172.Z17_SEQUEN AS INT) < CAST(Z17.Z17_SEQUEN AS INT) "
				cQuery2+=" 			AND "
				cQuery2+=" 			Z172.D_E_L_E_T_ <> '*' "
				cQuery2+=" 			AND "
				cQuery2+=" 			Z172.Z17_FILIAL = '"+xFilial("Z17")+"' "
				cQuery2+=" 	)=0 OR Z17.Z17_SEGSEQ=0) "

				cQuery2+=" ORDER BY Z17_RECURS, "
				cQuery2+=" 	Z17_CODPRO, "
				cQuery2+=" 	CAST(Z17_SEQUEN AS INT) "

				If Select("QRYPRINI") <> 0
					QRYPRINI->(dbCloseArea())
				End

				DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery2),"QRYPRINI",.T.,.F.)
				
				If(QRYPRINI->(!Eof()) )
					oProcess := TWFProcess():New("WFAVPJABRT",OemToAnsi("Processos de Projetos em Aberto"))
					oProcess:NewTask("WFAVPJABRT","\WORKFLOW\WFAVPJABRT.HTM")
				Else
					oProcess := TWFProcess():New("WFAVPJABRT2",OemToAnsi("Processos de Projetos em Aberto"))
					oProcess:NewTask("WFAVPJABRT2","\WORKFLOW\WFAVPJABRT2.HTM")
				EndIf
				//RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,"WFPJTPEND","Selecionando Itens","WorkFlow")
				oProcess:cSubject := "Processos de Projetos em Aberto"
				oProcess:bReturn  := ""
				oHTML := oProcess:oHTML
				
				oHtml:ValByName("emissao",DTOC(Date()))
				oHtml:ValByName("usuario",Lower(AllTrim(UsrRetName(QRYPJAT->AE8_USER))))

				oProcess:cTo := QRYPJAT->AE8_EMAIL
				
				While QRYPRINI->(!Eof()) 
					AAdd((oHtml:ValByName("tab1.projeto")), QRYPRINI->Z17_CODPRO+" - "+QRYPRINI->Z15_DESCRI)
					AAdd((oHtml:ValByName("tab1.sequencia")), QRYPRINI->Z17_SEQUEN)
					AAdd((oHtml:ValByName("tab1.etapa")), QRYPRINI->Z17_ETAPA+" - "+QRYPRINI->Z16_DESCRI)
					AAdd((oHtml:ValByName("tab1.tipo")), QRYPRINI->GRUPO_TIPO+">"+QRYPRINI->Z21_DESCRI)
					AAdd((oHtml:ValByName("tab1.etpatu")), QRYPRINI->SQ_ATUAL+" - "+QRYPRINI->ETAPA_ATUAL)
					QRYPRINI->(DbSkip())
				EndDo
				cQuery2:=""
			Endif
				
			
			AAdd((oHtml:ValByName("tab2.projeto")), QRYPJAT->Z17_CODPRO+" - "+QRYPJAT->Z15_DESCRI)
			AAdd((oHtml:ValByName("tab2.sequencia")), QRYPJAT->Z17_SEQUEN)
			AAdd((oHtml:ValByName("tab2.etapa")), QRYPJAT->Z17_ETAPA+" - "+QRYPJAT->Z16_DESCRI)
			AAdd((oHtml:ValByName("tab2.tipo")), QRYPJAT->GRUPO_TIPO+">"+QRYPJAT->Z21_DESCRI)
			AAdd((oHtml:ValByName("tab2.etpatu")), QRYPJAT->SQ_ATUAL+" - "+QRYPJAT->ETAPA_ATUAL)
			//AAdd((oHtml:ValByName("it.produto")), QRYPJAT->Z15_PRODUT+" - "+QRYPJAT->B1_DESC)
		Endif
		QRYPJAT->(DbSkip())
	EndDo

	if cRecAnt <> ''
		oProcess:Start()
		oProcess:Finish()
		//U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Projetos em atraso "+cUsuAnt,"","I")

	endif	

	RpcClearEnv()

Return               
