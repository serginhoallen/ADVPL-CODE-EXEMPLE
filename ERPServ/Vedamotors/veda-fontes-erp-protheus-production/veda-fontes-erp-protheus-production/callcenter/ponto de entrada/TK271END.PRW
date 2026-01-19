#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PE executado no final da gravacao, ao dar o OK na tela de  บฑฑ
ฑฑบDesc.     ณ atendimento e ap๓s a gravacao da campanha (caso exista uma)ฐฑฑ
ฑฑบFonte: TMKA271A.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
OBSERVAวรO: para ativar/ desativar o envio do workflow padrใo do atendimento, 
deverแ abrir a tela de Grupo Atendimento (TMKA040) e nos registros existentes,
editar e ir na aba de "Telemarketing" e no campo email alterar a op็ใo para a desejada.
Link: https://centraldeatendimento.totvs.com/hc/pt-br/articles/360018692391-MP-TMK-Envio-de-E-mail-pelo-Call-Center-SIGATMK?source=search
*/

User Function TK271END()

	Local cAtendimento:=SUC->UC_CODIGO
	Local nOpc:= Iif(INCLUI,1,2)

	If(INCLUI)
		fAnexo(cAtendimento)
		MsgRun("Aguarde, enviando e-mail..","Processando",{|| U_TK271WF(cAtendimento,nOpc,"")})
		MsgRun("Aguarde, coletando dados..","Processando",{|| U_ApontZ50(cAtendimento,SUC->UC_INICIO,SUC->UC_FIM,nOpc,.F.,"TK271END")})
	ElseIf(ALTERA)
		//fAnexo(cAtendimento)
		MsgRun("Aguarde, enviando e-mail..","Processando",{|| U_TK271WF(cAtendimento,nOpc,"")})
		MsgRun("Aguarde, coletando dados..","Processando",{|| U_ApontZ50(cAtendimento,TK271ABRHR,Time(),nOpc,.F.,"TK271END")})
		TK271ABRHR:=""
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo avisa das FNC Criadas e abre a tela de anexo.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fAnexo(cAtendimento)
	
	Local aFNC:={}
	Local cMensagem:=""
	Local cQuery:=""

	cQuery+= " SELECT "
	cQuery+= " 	SUD.UD_CODIGO, "
	cQuery+= " 	SUD.UD_ITEM, "
	cQuery+= " 	SUD.UD_PRODUTO, "
	cQuery+= " 	SB1.B1_DESC, "
	cQuery+= " 	SUD.UD_CODFNC "
	cQuery+= " FROM "
	cQuery+= "  "+RetSqlName("SUD")+" SUD "
	cQuery+= " 	INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
	cQuery+= " 		SB1.B1_COD = SUD.UD_PRODUTO AND SB1.D_E_L_E_T_<>'*' AND SB1.B1_FILIAL='"+xFilial("SB1")+"' "
	cQuery+= " WHERE "
	cQuery+= "  SUD.D_E_L_E_T_<>'*' "
	cQuery+= "  AND "
	cQuery+= "  SUD.UD_CODIGO='"+cAtendimento+"' "
	cQuery+= "  AND "
	cQuery+= "  SUD.UD_FILIAL='"+xFilial("SUD")+"' "
	cQuery+= " ORDER BY SUD.R_E_C_N_O_ "

	If Select("QRYSUD") <> 0
		QRYSUD->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYSUD"

	While (QRYSUD->(!Eof()))

		cMensagem+="Item: "+AllTrim(QRYSUD->UD_ITEM)+" | Produto: "+AllTrim(QRYSUD->UD_PRODUTO)+" - "+AllTrim(QRYSUD->B1_DESC)+" | FNC: "+AllTrim(QRYSUD->UD_CODFNC)+Chr(13)+Chr(10)+Chr(13)+Chr(10)
		aadd(aFNC,QRYSUD->UD_CODFNC)
		QRYSUD->(DBSkip())
	
	EndDo

	Aviso("Cadastro da FNC","O atendimento "+cAtendimento+" gerou as seguintes FNC: "+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem,{"Ok"})

	If(Aviso("Cadastro da FNC - Anexo","Deseja adicionar algum anexo referente as FNC do atendimento "+cAtendimento+"?",{"Sim","Nao"})=1)
        U_VED450(aFNC,cAtendimento)
    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que dispara o workflow de envio de email do 		  บฑฑ
ฑฑบDesc.     ณ atendimento.												  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TK271WF(cAtendimento,nOpc,cFnc)

	Local cQuery:=""
	Local cQuery2:=""
	Local cEmails:=""
	Local cEmailUsu:=""
	Local cAnexo:=""

	Local aSX5T1:={}
	Local aSX5ZX:={}
	Local cComando:="UsrFullName(QRYSUDWF->UD_OPERADO)"

	cEmailUsu:=UsrRetMail(RetCodUsr())

	If(nOpc<>3)
		If(AllTrim(SuperGetMV("TK271EMAIL",.F.,"/C/D/"))<>"")
			cEmails:=AllTrim(SuperGetMV("TK271EMAIL",.F.,"/C/D/"))
		EndIf
	Else
		
		If(AllTrim(SuperGetMV("QNCGRAVFEM",.F.,"/C/D/"))<>"") // Email normal de encerramento para todos os status
			cEmails:=AllTrim(SuperGetMV("QNCGRAVFEM",.F.,"/C/D/"))
		EndIf

	EndIf

	cQuery+= " SELECT "
	cQuery+= "  UC.UC_CODIGO, "
	cQuery+= "  A1.A1_COD, "
	cQuery+= "  A1.A1_NOME, "
	cQuery+= "  A1.A1_LOJA, "
	cQuery+= "  A1.A1_CONTATO, "
	cQuery+= "  RTRIM(LTRIM(A1.A1_TEL))+' / '+RTRIM(LTRIM(A1.A1_CELULAR))+' / '+RTRIM(LTRIM(A1.A1_FAX)) TELEFONES,  "
	cQuery+= "  A1.A1_MUN, "
	cQuery+= "  A1.A1_END, "
	cQuery+= "  A1.A1_BAIRRO, "
	cQuery+= "  UC.UC_DATA, "
	cQuery+= "  UC.UC_INICIO, "
	cQuery+= "  UC.UC_OPERADO+'-'+U7.U7_NOME OPERADOR, "
	cQuery+= "  CASE WHEN UC.UC_STATUS=1 THEN 'Planejada' "
	cQuery+= " 	  WHEN UC.UC_STATUS=2 THEN 'Pendente' "
	cQuery+= "       WHEN UC.UC_STATUS=3 THEN 'Encerrada' "
	cQuery+= "  END AS UC_STATUS, "
	cQuery+= "  UC.UC_MIDIA, "
	cQuery+= "  ISNULL( "
	cQuery+= "         CONVERT(VARCHAR(400), ( "
	cQuery+= "             SELECT "
	cQuery+= "                 RTRIM(SYP.YP_TEXTO) "
	cQuery+= "             FROM "
	cQuery+= "                 SYP010 SYP "
	cQuery+= "             WHERE "
	cQuery+= "                 SYP.YP_CHAVE = UC.UC_CODOBS "
	cQuery+= "                 AND SYP.YP_CAMPO = 'UC_CODOBS' "
	cQuery+= "                 AND SYP.D_E_L_E_T_<>'*' "
	cQuery+= "             ORDER BY "
	cQuery+= "                 YP_SEQ "
	cQuery+= "             FOR XML PATH ('') "
	cQuery+= "         )),  "
	cQuery+= "     '') AS OBS "	
        
	cQuery+= " FROM "
	cQuery+= "  "+RetSqlName("SUC")+" UC "
	
    cQuery+= " 	LEFT JOIN "+RetSqlName("SA1")+" A1 ON "
	cQuery+= " 		A1.A1_COD+A1_LOJA=UC.UC_CHAVE AND A1.A1_FILIAL='"+xFilial("SA1")+"' AND A1.D_E_L_E_T_<>'*' "
	
    cQuery+= " 	LEFT JOIN "+RetSqlName("SU7")+" U7 ON "
	cQuery+= " 		U7.U7_COD=UC.UC_OPERADO AND U7.U7_FILIAL='"+xFilial("SU7")+"' AND U7.D_E_L_E_T_<>'*' "
	
    cQuery+= " 	LEFT JOIN "+RetSqlName("SU5")+" U5 ON "
	cQuery+= " 		U5.U5_CODCONT=UC.UC_CODCONT AND U5.U5_FILIAL='"+xFilial("SU5")+"' AND U5.D_E_L_E_T_<>'*' "

    cQuery+= " WHERE "
	cQuery+= " 	UC.D_E_L_E_T_<>'*' "
	cQuery+= " 	AND "
	cQuery+= " 	UC_FILIAL='"+xFilial("SUC")+"' "
	cQuery+= " 	AND "
	cQuery+= " 	UC_CODIGO='"+cAtendimento+"' "

	If Select("QRYSUCWF") <> 0
		QRYSUCWF->(dbCloseArea())
	EndIf

	TCQUERY cQuery NEW ALIAS "QRYSUCWF"

	If (QRYSUCWF->(!Eof()))

		oProcess := TWFProcess():New("WFTK271END",OemToAnsi("Atendimento: "+cAtendimento+" "))
		oProcess:NewTask("WFTK271END","\WORKFLOW\WFTK271END.HTM")
		
		If(nOpc<>3)
			oProcess:cSubject := "Atendimento - "+Iif(nOpc=1,"Inclusao","Alteracao")+" - "+cAtendimento+" "
		Else
			oProcess:cSubject := "Atendimento - Encerramento - "+cAtendimento+" "
		EndIf
		
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))

		If(nOpc<>3)
			oHtml:ValByName("titulo","Atendimento - "+Iif(nOpc=1,"Inclusao","Alteracao")+" - "+cAtendimento+" ")
		Else
			oHtml:ValByName("titulo","Atendimento - Encerramento - "+cAtendimento+" ")
		EndIf

		oHtml:ValByName("atendimento",QRYSUCWF->UC_CODIGO)
		oHtml:ValByName("cliente",QRYSUCWF->A1_COD+" "+QRYSUCWF->A1_LOJA+" - "+QRYSUCWF->A1_NOME)
		oHtml:ValByName("contato",QRYSUCWF->A1_CONTATO)
		oHtml:ValByName("telefone",QRYSUCWF->TELEFONES)
		oHtml:ValByName("cidade",QRYSUCWF->A1_MUN)
		oHtml:ValByName("endereco",QRYSUCWF->A1_END)
		oHtml:ValByName("bairro",QRYSUCWF->A1_BAIRRO)
		oHtml:ValByName("data",DTOC(STOD(QRYSUCWF->UC_DATA)))
		oHtml:ValByName("hora",QRYSUCWF->UC_INICIO)
		oHtml:ValByName("operador",QRYSUCWF->OPERADOR)
		oHtml:ValByName("status",QRYSUCWF->UC_STATUS)
		oHtml:ValByName("midia",QRYSUCWF->UC_MIDIA)
		oHtml:ValByName("obs",QRYSUCWF->OBS)
		
		If(nOpc<>3)
			If(AllTrim(cEmailUsu)<>''.and.AllTrim(cEmails)<>'')
				
				oProcess:cTo := cEmails+";"+cEmailUsu

			ElseIf(AllTrim(cEmailUsu)==''.and.AllTrim(cEmails)<>'')
				
				oProcess:cTo :=cEmails
			
			ElseIf(AllTrim(cEmailUsu)<>''.and.AllTrim(cEmails)=='')
				
				oProcess:cTo :=cEmailUsu
					
			EndIf
		ElseIf(cEmails<>'' .and. nOpc=3)

			oProcess:cTo :=cEmails

		EndIf

		cQuery2+= " SELECT "
		cQuery2+= " 	UD_ITEM, "
		cQuery2+= " 	UD_ASSUNTO, "
        cQuery2+= " 	X5.X5_DESCRI, "
		cQuery2+= " 	UD_PRODUTO, "
		cQuery2+= " 	B1.B1_DESC, "
		cQuery2+= " 	UD.UD_OCORREN, "
        cQuery2+= " 	U9.U9_DESC, "
		cQuery2+= " 	UD.UD_SOLUCAO, "
        cQuery2+= " 	UR.UR_DESC, "
		cQuery2+= " 	UD.UD_OPERADO, "
        cQuery2+= " 	UD.UD_DATA, "
		cQuery2+= " 	UD.UD_DTPRENT, "
		cQuery2+= " 	UD.UD_OBS, "
		cQuery2+= " 	UD.UD_QUANTID, "
		
		If(nOpc<>3)
			cQuery2+= " 	CASE "
			cQuery2+= " 	  WHEN UD.UD_STATUS=1 THEN 'Pendente' "
			cQuery2+= " 	  WHEN UD.UD_STATUS=2 THEN 'Encerrado' "
			cQuery2+= " 	END AS STATUS, "
			cQuery2+= " 	UD.UD_STATUS, "			
		Else
			cQuery2+= " 	CASE "
			cQuery2+= " 	  WHEN QI2.QI2_STATUS=3 THEN 'Procede' "
			cQuery2+= " 	  WHEN QI2.QI2_STATUS=4 THEN 'Nใo procede' "
			cQuery2+= " 	  WHEN QI2.QI2_STATUS=5 THEN 'Cancelada' "
			cQuery2+= " 	END AS STATUS, "
			cQuery2+= " 	QI2.QI2_STATUS, "
			cQuery2+= "		QAA.QAA_EMASUP, "
		EndIf

		cQuery2+= " 	UD.UD_DTEXEC, "
        cQuery2+= " 	X52.X5_DESCRI SUPERVISOR, "
        cQuery2+= " 	UD.UD_QUANTID, "
        cQuery2+= " 	UD.UD_VENDA, "
        cQuery2+= " 	UD.UD_ITEMVDA, "
        cQuery2+= " 	UD.UD_GARINCO, "
		cQuery2+= " 	UD.UD_OPERADO, "
		cQuery2+= "		UD.UD_DTPRODU, "
		cQuery2+= "		UD.UD_CODFNC, "
		cQuery2+= "		UD.UD_SUPERVI "
			
		cQuery2+= " FROM "
		cQuery2+= " 	"+RetSqlName("SUD")+" UD "
		cQuery2+= " 	INNER JOIN "+RetSqlName("SB1")+" B1 ON  "
		cQuery2+= " 		B1.B1_COD=UD.UD_PRODUTO AND B1.D_E_L_E_T_<>'*' AND B1.B1_FILIAL='"+xFilial("SB1")+"' "

        cQuery2+= " 	LEFT JOIN "+RetSqlName("SX5")+" X5 ON "
	    cQuery2+= " 		X5.X5_CHAVE=UD.UD_ASSUNTO AND X5.X5_TABELA='T1' AND X5.X5_FILIAL='"+xFilial("SX5")+"' AND X5.D_E_L_E_T_<>'*' "

        cQuery2+= " 	LEFT JOIN "+RetSqlName("SU9")+" U9 ON "
	    cQuery2+= " 		U9.U9_CODIGO=UD.UD_OCORREN AND U9.U9_FILIAL='"+xFilial("SU9")+"' AND U9.D_E_L_E_T_<>'*' "

        cQuery2+= " 	LEFT JOIN "+RetSqlName("SUR")+" UR ON "
	    cQuery2+= " 		UR.UR_CARGO=UD.UD_SOLUCAO AND UR.UR_CODREC=UD.UD_OCORREN AND UR.UR_FILIAL='"+xFilial("SUR")+"' AND UR.D_E_L_E_T_<>'*' "

        cQuery2+= " 	LEFT JOIN "+RetSqlName("SX5")+" X52 ON "
	    cQuery2+= " 		X52.X5_CHAVE=UD.UD_SUPERVI AND X52.X5_TABELA='ZX' AND X52.X5_FILIAL='"+xFilial("SX5")+"' AND X52.D_E_L_E_T_<>'*' "

		If(nOpc=3)

			cQuery2+= " 	LEFT JOIN "+RetSqlName("QI2")+" QI2 ON "
	    	cQuery2+= " 		QI2.QI2_FNC = UD.UD_CODFNC  AND QI2.QI2_FILIAL='"+xFilial("QI2")+"' AND QI2.D_E_L_E_T_<>'*' "
			
			cQuery2+= " 	LEFT JOIN "+RetSqlName("SU7")+" SU7 ON "
	    	cQuery2+= " 		SU7.U7_CODUSU = UD.UD_OPERADO AND SU7.U7_FILIAL='"+xFilial("SU7")+"' AND SU7.D_E_L_E_T_<>'*' "

			cQuery2+= " 	LEFT JOIN "+RetSqlName("QAA")+" QAA ON "
	    	cQuery2+= " 		QAA.QAA_OPERAD = SU7.U7_COD AND QAA.QAA_FILIAL='"+xFilial("QAA")+"' AND QAA.D_E_L_E_T_<>'*' "

		EndIf

		cQuery2+= " WHERE "
		cQuery2+= " 	UD.D_E_L_E_T_<>'*' "
		cQuery2+= " 	AND "
		cQuery2+= " 	UD.UD_FILIAL='"+xFilial("SUC")+"' "
		cQuery2+= " 	AND "
		cQuery2+= " 	UD.UD_CODIGO ='"+cAtendimento+"' "
		
		/*If(nOpc=3)
			cQuery2+= " 	AND "
			cQuery2+= " 	UD.UD_CODFNC ='"+cFnc+"' "		
		EndIf*/

		If Select("QRYSUDWF") <> 0
			QRYSUDWF->(dbCloseArea())
		EndIf

		TCQUERY cQuery2 NEW ALIAS "QRYSUDWF"

		While (QRYSUDWF->(!Eof()))

			cAnexo:=Iif(fZ44Anexo(QRYSUDWF->UD_CODFNC),"Sim","Nใo")


			aSX5T1:=U_SX5RETRG("T1",QRYSUDWF->UD_ASSUNTO,'pt-br',xFilial("SUD"))
			aSX5ZX:=U_SX5RETRG("ZX",QRYSUDWF->UD_SUPERVI,'pt-br',xFilial("SUD"))

			AAdd(oHtml:ValByName("it.item"), QRYSUDWF->UD_ITEM)
			AAdd(oHtml:ValByName("it.produto"), (AllTrim(QRYSUDWF->UD_PRODUTO)+"-"+AllTrim(QRYSUDWF->B1_DESC)))
			AAdd(oHtml:ValByName("it.ocorrencia"), (QRYSUDWF->U9_DESC))
			AAdd(oHtml:ValByName("it.assunto"), aSX5T1[4])
			AAdd(oHtml:ValByName("it.solucao"), QRYSUDWF->UR_DESC)
			AAdd(oHtml:ValByName("it.operador"),  AllTrim(&(cComando)))
			AAdd(oHtml:ValByName("it.data"), DTOC(STOD(QRYSUDWF->UD_DATA)))
			AAdd(oHtml:ValByName("it.obs"), QRYSUDWF->UD_OBS)
			AAdd(oHtml:ValByName("it.status"), QRYSUDWF->STATUS)
			AAdd(oHtml:ValByName("it.dtexec"), DTOC(STOD(QRYSUDWF->UD_DTEXEC)))
            AAdd(oHtml:ValByName("it.compl"),(cValToChar(QRYSUDWF->UD_QUANTID)+" p็s | "+(AllTrim(QRYSUDWF->UD_PRODUTO)+"-"+AllTrim(QRYSUDWF->B1_DESC))))
            
            AAdd(oHtml:ValByName("it.dtproducao"), DTOC(STOD(QRYSUDWF->UD_DTPRODU)))
			AAdd(oHtml:ValByName("it.supervisor"), aSX5ZX[4])
            AAdd(oHtml:ValByName("it.qtde"), QRYSUDWF->UD_QUANTID)
            AAdd(oHtml:ValByName("it.venda"), QRYSUDWF->UD_VENDA)
            AAdd(oHtml:ValByName("it.itemvda"), QRYSUDWF->UD_ITEMVDA)
            AAdd(oHtml:ValByName("it.garinco"), QRYSUDWF->UD_GARINCO)
			AAdd(oHtml:ValByName("it.dtprev"), DTOC(STOD(QRYSUDWF->UD_DTPRENT)))
			AAdd(oHtml:ValByName("it.fnc"), QRYSUDWF->UD_CODFNC)
			AAdd(oHtml:ValByName("it.anexo"), cAnexo)
            
			If(nOpc<>3)
				If(AllTrim(UsrRetMail(AllTrim(QRYSUDWF->UD_OPERADO)))<>'')
					oProcess:cTo:=oProcess:cTo+";"+AllTrim(UsrRetMail(AllTrim(QRYSUDWF->UD_OPERADO)))
				EndIf
			ElseIf(nOpc=3 .and. QRYSUDWF->QI2_STATUS=='3')
				/*If(AllTrim(SuperGetMV("QNCGRAVFEP",.F.,"/C/D/"))<>"") //Email para status "Procede"
					oProcess:cTo:=oProcess:cTo+";"+AllTrim(SuperGetMV("QNCGRAVFEP",.F.,"/C/D/"))
				EndIf*/

				If(AllTrim(QRYSUDWF->QAA_EMASUP)<>'')
					oProcess:cTo:=oProcess:cTo+";"+AllTrim(QRYSUDWF->QAA_EMASUP)
				EndIf

			EndIf

			QRYSUDWF->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  05/10/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada para verificar se a FNC tem anexo na tabelaฑฑ
ฑฑบDesc.     ณ Z44.													 	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fZ44Anexo(cFNC)

	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+="	SELECT "
	cQuery+="	  	R_E_C_N_O_ "
	cQuery+="	FROM "
	cQuery+="		Z44010 "
	cQuery+="	WHERE "
	cQuery+="		D_E_L_E_T_<>'*' "
	cQuery+="		AND "
	cQuery+="		Z44_FILIAL='"+xFilial("Z44")+"' "
	cQuery+="		AND "
	cQuery+="		Z44_CODFNC='"+cFNC+"' "
	

	If Select("QRYZ44") <> 0
		QRYZ44->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ44"

	lRetorno:=(QRYZ44->(!Eof()))

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho usado no campo UD_OCORREN.						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TMKA271V()

	Local cRetorno:=""

	DbSelectArea("SU9")
	DbSetOrder(2)
	DbSeek(xFilial("SU9")+&(READVAR()))

	cRetorno:=SU9->U9_PRAZDIA
	M->UD_PRAZDIA:=cRetorno

	RunTrigger(1,nil,nil,,'UD_PRAZDIA')

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada na tabela QI2010 no campo QI2_SUPERV e	  บฑฑ
ฑฑบDesc.     ณ na tabela SUD010 no campo UD_SUPERVI, para alimentar os 	  บฑฑ
ฑฑบDesc.     ณ combobox com os supervisores da SX5 chave ZX.		 	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TMKA271W()

	Local cQuery:=""
	Local cRetorno:=""

	cQuery+="	SELECT "
	cQuery+="	  	RTRIM(LTRIM(X5_CHAVE))+'='+RTRIM(LTRIM(X5_DESCRI)) CAMPO "
	cQuery+="	FROM "
	cQuery+="		SX5010 "
	cQuery+="	WHERE "
	cQuery+="		D_E_L_E_T_<>'*' "
	cQuery+="		AND "
	cQuery+="		X5_FILIAL='01' "
	cQuery+="		AND "
	cQuery+="		X5_TABELA='ZX' "

	If Select("QRYSX5") <> 0
		QRYSX5->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSX5"

	While(QRYSX5->(!Eof()))

		cRetorno+=QRYSX5->CAMPO+';'

		QRYSX5->(DBSkip())

	EndDo

	cRetorno:=Substr(cRetorno,1,Len(cRetorno)-1)

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho usado no campo UD_PRAZDIA.						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TMKA271Y()
	Local dRetorno:=Date()

	dRetorno:=U_ClDtUtil(Date(),VAL(M->UD_PRAZDIA))

Return dRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho usado no campo UD_SOLUCAO.						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TMKA271S()
	Local dRetorno:=Date()
	Local nPosPRADIA:= aScan(aHeader,{|x| AllTrim(x[2]) == "UD_PRAZDIA"})
		
	dRetorno:=U_ClDtUtil(Date(),VAL(aCols[Len(aCols)][nPosPRADIA]))

Return dRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271END    บAutor  Willian Wamser    บ Data ณ  25/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho usado no campo UD_DTPRENT.						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TMKA271Z()
	Local cRetorno:=""
	cRetorno:=cValToChar(U_fDiaUtil(DaySum(Date(),1),M->UD_DTPRENT))

Return cRetorno
