/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED469    บAutor  Willian Wamser    บ Data ณ  26/04/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Workflow de aviso de aniversariantes do dia.               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED469()
	
	Local cQuery:=""
    Local cEmails:=""
        
	RPCSETENV("01","01") 
	
	cEmails:=AllTrim(SuperGetMV("VD469EMAIL",.F.,"/C/D/"))
    cProcess := "WFVD469"
	cStatus  := "WFVD469"
	    
    cQuery+= " 	SELECT SRA.RA_MAT MATRICULA, "
    cQuery+= " 	  SRA.RA_NOMECMP NOMECOMP, "
    cQuery+= " 	  CTT.CTT_DESC01 CCDESC, "
    cQuery+= " 	  SR6.R6_DESC TURNO, "
    cQuery+= " 	  RA_NASC NASCIMENTO, "
    cQuery+= " 	  DATEDIFF(year,CAST(RA_NASC AS DATE),GETDATE()) ANOS "
    cQuery+= " 	FROM "+RetSqlName("SRA")+" SRA "
    cQuery+= " 	  LEFT JOIN "+RetSqlName("SR6")+" SR6 ON SR6.R6_TURNO = SRA.RA_TNOTRAB "
    cQuery+= " 	  AND SR6.R6_FILIAL = '"+xFilial("SR6")+"' "
    cQuery+= " 	  AND SR6.D_E_L_E_T_ <> '*' "
    cQuery+= " 	  INNER JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_CUSTO = SRA.RA_CC "
    cQuery+= " 	  AND CTT_FILIAL = '"+xFilial("CTT")+"' "
    cQuery+= " 	  AND CTT.D_E_L_E_T_ <> '*' "
    cQuery+= " 	WHERE SRA.D_E_L_E_T_ <> '*' "
    cQuery+= " 	  AND SRA.RA_FILIAL = '"+xFilial("SRA")+"' "
    cQuery+= " 	  AND SRA.RA_MAT NOT LIKE '%9900%' "
    cQuery+= " 	  AND SRA.RA_DEMISSA = '' "
    cQuery+= " 	  AND RA_SITFOLH <> 'D' "
    cQuery+= " 	  AND ( MONTH(RA_NASC)='"+CVALTOCHAR(MONTH(DDATABASE))+"' AND DAY(RA_NASC)='"+CVALTOCHAR(DAY(DDATABASE))+"') "
    cQuery+= " 	  AND RA_MODCONT IN ('0','1','3') "
    cQuery+= " 	ORDER BY CCDESC, "
    cQuery+= " 	  NOMECOMP "

    If Select("QYSF2VD469") <> 0'
		QYSF2VD469->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QYSF2VD469"
    
		If(QYSF2VD469->(!Eof()))
		oProcess := TWFProcess():New("WFVD469",OemToAnsi("Aniversariantes do dia "+DTOC(Date())))
		oProcess:NewTask("WFVD469","\WORKFLOW\WFVD469.HTM")
		oProcess:cSubject := "Aniversariantes do dia "+DTOC(Date())
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
		
        oProcess:cTo := cEmails

		While (QYSF2VD469->(!Eof()))
			
			AAdd(oHtml:ValByName("it.matricula"),AllTrim(QYSF2VD469->MATRICULA))
			AAdd(oHtml:ValByName("it.nomecomp"),AllTrim(QYSF2VD469->NOMECOMP))
			AAdd(oHtml:ValByName("it.ccdesc"),AllTrim(QYSF2VD469->CCDESC))
			AAdd(oHtml:ValByName("it.turno"),AllTrim(QYSF2VD469->TURNO))
			AAdd(oHtml:ValByName("it.anos"),AllTrim(cValToChar(QYSF2VD469->ANOS)))
			            
			QYSF2VD469->(Dbskip())

		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
    
	RpcClearEnv()

Return
