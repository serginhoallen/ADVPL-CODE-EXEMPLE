#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMA311GRV ºAutor  ³Fabricio Cargnin    º Data ³  06/21/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE após a confirmação da tarefa                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function PMA311GRV()
*************************
Local cProjeto:=AF8->AF8_PROJET
Local cQuery:=""

cQuery+=" SELECT AFD_PROJET, AF92.AF9_TAREFA TRF_FIM, AF92.AF9_DESCRI TRF_DFIM, AF9.AF9_TAREFA TRF_LIB, AF9.AF9_DESCRI TRF_DLIB, AE8_EMAIL ,  AE8_DESCRI  "
cQuery+=" FROM "+RetSqlName("AFD")+" AFD, "+RetSqlName("AF9")+" AF9, "+RetSqlName("AFA")+" AFA, "+RetSqlName("AE8")+" AE8, "+RetSqlName("AF9")+" AF92 "
cQuery+=" WHERE "
cQuery+=" 	AFD_FILIAL='"+xFilial("AFD")+"' AND AFD_PROJET='"+AFF->AFF_PROJET+"' AND AFD_REVISA='"+AFF->AFF_REVISA+"' AND AFD_PREDEC='"+AFF->AFF_TAREFA+"' AND "
cQuery+=" 	AF9.AF9_FILIAL='"+xFilial("AF9")+"' AND AF9.AF9_PROJET=AFD_PROJET AND AF9.AF9_REVISA=AFD_REVISA AND AF9.AF9_TAREFA=AFD_TAREFA AND AF9.AF9_QUANT<="+Str(AFF->AFF_QUANT)+" AND "
cQuery+=" 	AF92.AF9_FILIAL='"+xFilial("AF9")+"' AND AF92.AF9_PROJET=AFD_PROJET AND AF92.AF9_REVISA=AFD_REVISA AND AF92.AF9_TAREFA=AFD_PREDEC  AND "
cQuery+=" 	AFA_FILIAL='"+xFilial("AFA")+"' AND AFA_PROJET=AFD_PROJET AND AFA_REVISA=AFD_REVISA AND AFA_TAREFA=AFD_TAREFA AND "
cQuery+=" 	AE8_FILIAL='"+xFilial("AE8")+"' AND AE8_RECURS=AFA_RECURS AND "
cQuery+=" 	AFD.D_E_L_E_T_<>'*'  AND "
cQuery+=" 	AF9.D_E_L_E_T_<>'*'  AND "
cQuery+=" 	AF92.D_E_L_E_T_<>'*' AND "
cQuery+=" 	AFA.D_E_L_E_T_<>'*'  AND "
cQuery+=" 	AE8.D_E_L_E_T_<>'*' "

If Select("QAFD") <> 0
	QAFD->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QAFD",.T.,.F.)

If QAFD->(!Eof())

	While QAFD->(!Eof())
	
		cProcess := "VD_PMSA311"
		cStatus  := "VD_PMSA311"
		oProcess := TWFProcess():New(cProcess,OemToAnsi("Acompanhamento de tarefas PMS"))
		oProcess:NewTask(cStatus,"\WORKFLOW\AvisoTarefaPMS.htm")
		oProcess:cSubject := "Tarefa liberada do projeto "+AFF->AFF_PROJET
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML
		oHtml:ValByName("PROJETO",AFF->AFF_PROJET)
		oHtml:ValByName("TAREFA",QAFD->TRF_FIM)
		oHtml:ValByName("USUARIO",SUBSTR(cUSUARIO,7,15))

		oHtml:ValByName("TRFFIM" ,Alltrim(QAFD->TRF_FIM)+"-"+QAFD->TRF_DFIM)
  		oHtml:ValByName("TRFLIB" ,Alltrim(QAFD->TRF_LIB)+"-"+QAFD->TRF_DLIB)
  		oHtml:ValByName("TRFLIBUSR",QAFD->AE8_DESCRI)
	
		oProcess:cTo := Alltrim(QAFD->AE8_EMAIL)

		If !empty(oProcess:cTo)
			oProcess:Start()
		    U_VDGRAVLG("PMSTASK",Alltrim(QAFD->AE8_EMAIL),"Tarefa liberada do projeto "+AFF->AFF_PROJET,"Acompanhamento de tarefas PMS","I")
		Endif
		QAFD->(DBSkip())		
	End	

Endif

Return 
