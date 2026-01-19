#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED429    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo workflow de garantias com problema nใo resolvidas   บฑฑ
ฑฑบDesc.     ณ para gerencia do setor de qualidade.                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED429()

	Local cQuery:=""
	Local cEmails:=""

	RPCSETENV("01","01")

	cEmails:=AllTrim(SuperGetMV("VD429EMAIL",.F.,"/C/D/"))

	cQuery+= " SELECT "
	cQuery+= "     Z43.Z43_CODIGO, "
	cQuery+= "     Z43.Z43_CLIENT, "
	cQuery+= "     Z43.Z43_LOJA, "
	cQuery+= "     Z43.Z43_NCLIEN, "
	cQuery+= "     Z43.Z43_DTCHEG, "
	cQuery+= "     Z43.Z43_DTCADA, "
	cQuery+= "     Z43.Z43_HRCADA, "
	cQuery+= "     Z43.Z43_ERRIMP, "
	cQuery+= "     Z43.Z43_SEMNOT, "
	cQuery+= "     Z43.Z43_SEMFIC, "
	cQuery+= "     Z43.Z43_SMDSGR, "
	cQuery+= "     Z43.Z43_SEMPEC, "
	cQuery+= "     Z43.Z43_DOC,  "
	cQuery+= "     SA1.A1_TEL  "
    
	cQuery+= " FROM "
	cQuery+= "     "+RetSqlName("Z43")+" Z43 "

	cQuery+= "          INNER JOIN "+RetSqlName("SA1")+" SA1 ON "
	cQuery+= "              Z43.Z43_CLIENT=SA1.A1_COD AND SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.D_E_L_E_T_<>'*' "

	cQuery+= " WHERE "
	cQuery+= "     Z43.D_E_L_E_T_<>'*' "
	cQuery+= "     AND "
	cQuery+= "     Z43.Z43_FILIAL='"+xFilial("Z43")+"' "
	cQuery+= "     AND "
	cQuery+= "     Z43.Z43_RESOLV='N' "

	If Select("QRYVED429") <> 0
		QRYVED429->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYVED429"

	If (QRYVED429->(!Eof()))

		oProcess := TWFProcess():New("WFVD429",OemToAnsi("Garantias com incosistencia nao resolvida ("+DTOC(Date())+")"))
		oProcess:NewTask("WFVD429","\WORKFLOW\WFVD429.HTM")
		oProcess:cSubject := "Garantias com incosistencia nao resolvida ("+DTOC(Date())+")"
		oProcess:bReturn  := ""
		oHTML := oProcess:oHTML

		oHtml:ValByName("emissao",DTOC(Date()))


		oProcess:cTo := cEmails

		While (QRYVED429->(!Eof()))

			AAdd((oHtml:ValByName("it.codigo")), QRYVED429->Z43_CODIGO)
			AAdd((oHtml:ValByName("it.cliente")), (QRYVED429->Z43_CLIENT))
			AAdd((oHtml:ValByName("it.loja")), (QRYVED429->Z43_LOJA))
			AAdd((oHtml:ValByName("it.ncliente")), (QRYVED429->Z43_NCLIEN))
			AAdd((oHtml:ValByName("it.telefone")), (QRYVED429->A1_TEL))
			AAdd((oHtml:ValByName("it.dtcheg")), DTOC(STOD(QRYVED429->Z43_DTCHEG)))
			AAdd((oHtml:ValByName("it.dtcada")),  DTOC(STOD(QRYVED429->Z43_DTCADA))+" | "+QRYVED429->Z43_HRCADA)
			AAdd((oHtml:ValByName("it.erroimp")), (Iif(QRYVED429->Z43_ERRIMP=='S',"Sim","Nใo") ))
			AAdd((oHtml:ValByName("it.semnota")), (Iif(QRYVED429->Z43_SEMNOT=='S',"Sim","Nใo")))
			AAdd((oHtml:ValByName("it.semfic")), (Iif(QRYVED429->Z43_SEMFIC=='S',"Sim","Nใo")))
			AAdd((oHtml:ValByName("it.smdsgr")), (Iif(QRYVED429->Z43_SMDSGR=='S',"Sim","Nใo")))
			AAdd((oHtml:ValByName("it.sempec")), (Iif(QRYVED429->Z43_SEMPEC=='S',"Sim","Nใo")))
			AAdd((oHtml:ValByName("it.numdoc")), (QRYVED429->Z43_DOC))
			AAdd((oHtml:ValByName("it.qtdedias")), cValToChar(U_fDiaUtil(STOD(QRYVED429->Z43_DTCHEG), Date())))


			QRYVED429->(DBSkip())
		EndDo

		oProcess:Start()
		oProcess:Finish()

	EndIf
	RpcClearEnv()
Return
