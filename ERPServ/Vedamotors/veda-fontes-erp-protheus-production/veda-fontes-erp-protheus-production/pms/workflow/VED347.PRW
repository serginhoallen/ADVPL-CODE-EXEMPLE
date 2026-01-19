/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED347    บAutor  Willian Wamser    บ Data ณ  10/08/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar workflow de aviso de projetos encerrados บฑฑ
ฑฑบDesc.     ณ no dia anterior ao atual.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED347()
	
	Local cEmails:=""
    Local cQuery:=""
    Local cDtOntem:=Dtoc(DaySub(date(),1))
        
	RPCSETENV("01","01") 
	
	cEmails:=AllTrim(SuperGetMV("VD347EMAIL",.F.,"/C/D/"))
    cProcess := "WFPROCOOAB"
	cStatus  := "WFPROCOOAB"

	cQuery+= " SELECT "
	cQuery+= " 		Z15.Z15_CODPRO, "
    cQuery+= " 		Z15.Z15_DESCRI, "
    cQuery+= " 		Z15.Z15_TIPO, "
    cQuery+= " 		Z15.Z15_COORDE, "
    cQuery+="       AE8.AE8_DESCRI, "
    cQuery+="       Z15.Z15_DTINI, "
    cQuery+="       Z15.Z15_DTFIM, "
    cQuery+="       Z15.Z15_DTALTE, "
    cQuery+="       Z15.Z15_HRALTE, "
    cQuery+="       (SELECT "
	cQuery+="       		X5_DESCRI "
	cQuery+="       	 FROM "
	cQuery+="       		"+RetSqlName("SX5")+" "
	cQuery+="       	 WHERE "
	cQuery+="       		D_E_L_E_T_<>'*' "
	cQuery+="       		AND "
	cQuery+="       		X5_TABELA='ZP' "
	cQuery+="       		AND "
	cQuery+="       		X5_CHAVE=Z15.Z15_GRPTIP) GRUPO_TIPO, "
	cQuery+="           Z21.Z21_DESCRI "
	
	cQuery+= " FROM "
	cQuery+= " 		"+RetSqlName("Z15")+" Z15 "

	cQuery+=" 	INNER JOIN "+RetSqlName("AE8")+" AE8 ON "
	cQuery+=" 		AE8.AE8_RECURS=Z15.Z15_COORDE AND AE8.AE8_FILIAL = '"+xFilial("AE8")+"' AND AE8.D_E_L_E_T_<>'*' "

    cQuery+="  INNER JOIN "+RetSqlName("Z21")+" Z21 ON
	cQuery+=" 		Z21.Z21_CODIGO = Z15.Z15_TIPO
	cQuery+=" 		AND Z21.D_E_L_E_T_<>'*' 
	cQuery+=" 		AND Z21.Z21_FILIAL='"+xFilial("SB1")+"'

	cQuery+= " 	WHERE "
 	cQuery+= " 		Z15.D_E_L_E_T_<>'*' "
 	cQuery+= " 		AND "
 	cQuery+= " 		Z15.Z15_FILIAL= '"+xFilial("Z15")+"'"
	cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_MODELO = 0 "
    cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_STATUS = 1 "
    cQuery+= " 		AND "
	cQuery+= " 		Z15.Z15_DTALTE = '"+Dtos(DaySub(date(),1))+"' "
			
	If Select("QYZ15VD337") <> 0
		QYZ15VD337->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QYZ15VD337"
    
	If(QYZ15VD337->(!Eof()))
		oProcess := TWFProcess():New("WFVD347",OemToAnsi("Projetos encerrados no dia de ontem"))
		oProcess:NewTask("WFVD347","\WORKFLOW\WFVD347.HTM")
		oProcess:cSubject := "Projetos encerrados no dia de ontem"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		
		oHtml:ValByName("emissao",DTOC(Date()))
		oHtml:ValByName("dtant",cDtOntem)
		
		oProcess:cTo := cEmails

		While (QYZ15VD337->(!Eof()))		

			AAdd(oHtml:ValByName("it.projeto"),AllTrim(QYZ15VD337->Z15_CODPRO+' - '+QYZ15VD337->Z15_DESCRI))
			AAdd(oHtml:ValByName("it.coordenador"),AllTrim(QYZ15VD337->Z15_COORDE+' - '+QYZ15VD337->AE8_DESCRI))
			AAdd(oHtml:ValByName("it.tipo"),AllTrim(QYZ15VD337->GRUPO_TIPO+' > '+QYZ15VD337->Z21_DESCRI))
			AAdd(oHtml:ValByName("it.dtini"),DTOC(STOD(QYZ15VD337->Z15_DTINI)))
			AAdd(oHtml:ValByName("it.dtFim"),DTOC(STOD(QYZ15VD337->Z15_DTFIM)))
			AAdd(oHtml:ValByName("it.dthralt"),AllTrim(DTOC(STOD(QYZ15VD337->Z15_DTALTE))+' - '+QYZ15VD337->Z15_HRALTE))
			
			QYZ15VD337->(Dbskip())
		
		EndDo	
	Else
		oProcess := TWFProcess():New("WFVD347",OemToAnsi("Projetos encerrados no dia de ontem"))
		oProcess:NewTask("WFVD347","\WORKFLOW\WFVD347SRG.HTM")
		oProcess:cSubject := "Projetos encerrados no dia de ontem"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		
		oHtml:ValByName("emissao",DTOC(Date()))
		oHtml:ValByName("dtant",cDtOntem)
		
		oProcess:cTo := cEmails
	EndIf	
    
    oProcess:Start()
	oProcess:Finish()
    
	RpcClearEnv()

Return