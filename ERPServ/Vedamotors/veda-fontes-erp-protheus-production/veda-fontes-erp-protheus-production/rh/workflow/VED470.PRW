/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED470    บAutor  Willian Wamser    บ Data ณ  26/04/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Workflow de aviso de Aniversariantes de tempo de empresa.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

User Function VED470()
	
	Local cQuery:=""
    Local cEmails:=""
        
	RPCSETENV("01","01") 
	
	cEmails:=AllTrim(SuperGetMV("VD470EMAIL",.F.,"/C/D/"))
    cProcess := "WFVD470"
	cStatus  := "WFVD470"

    cQuery+= " 	SELECT SRA.RA_MAT MATRICULA, "
    cQuery+= " 	  SRA.RA_NOMECMP NOMECOMP, "
    cQuery+= " 	  CTT.CTT_DESC01 CCDESC, "
    cQuery+= " 	  SR6.R6_DESC TURNO, "
    cQuery+= " 	  RA_ADMISSA ADMISSAO, "
    cQuery+= " 	  DATEDIFF(year,CAST(RA_ADMISSA AS DATE),GETDATE()) ANOS "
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
    cQuery+= " 	  AND SRA.RA_CODFUNC <> '181' "
    cQuery+= " 	  AND SRA.RA_DEMISSA = '' "
    cQuery+= " 	  AND RA_SITFOLH <> 'D' "
    cQuery+= " 	  AND ( MONTH(RA_ADMISSA)='"+CVALTOCHAR(MONTH(DDATABASE))+"' AND DAY(RA_ADMISSA)='"+CVALTOCHAR(DAY(DDATABASE))+"') "
    cQuery+= " 	  AND DATEDIFF(year, CAST(RA_ADMISSA AS DATE), GETDATE())>0 "
    cQuery+= " 	  AND RA_MODCONT IN ('0', '1', '3') "
    cQuery+= " 	ORDER BY CCDESC, "
    cQuery+= " 	  NOMECOMP "

    If Select("QYSF2VD470") <> 0'
		QYSF2VD470->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QYSF2VD470"
    
		If(QYSF2VD470->(!Eof()))
		oProcess := TWFProcess():New("WFVD470",OemToAnsi("Aniversariantes de tempo de empresa "+DTOC(Date())))
		oProcess:NewTask("WFVD470","\WORKFLOW\WFVD470.HTM")
		oProcess:cSubject := "Aniversariantes de tempo de empresa "+DTOC(Date())
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))
		
        oProcess:cTo := cEmails

		While (QYSF2VD470->(!Eof()))
			
			AAdd(oHtml:ValByName("it.matricula"),AllTrim(QYSF2VD470->MATRICULA))
			AAdd(oHtml:ValByName("it.nomecomp"),AllTrim(QYSF2VD470->NOMECOMP))
			AAdd(oHtml:ValByName("it.ccdesc"),AllTrim(QYSF2VD470->CCDESC))
			AAdd(oHtml:ValByName("it.turno"),AllTrim(QYSF2VD470->TURNO))
			AAdd(oHtml:ValByName("it.anos"),AllTrim(cValToChar(QYSF2VD470->ANOS)))
			            
			QYSF2VD470->(Dbskip())

		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
    
	RpcClearEnv()

Return
