#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCETPEDWF    บAutor  ณJonatan Potrikus  บ Data ณ  08/21/18   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Agendamento email de pedidos atrasados para clientes       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function CETPEDWF()
**********************
	Local cQuery:=""
	Local cHTML:=""
	Local cEmailCopy:=""

	RPCSETENV("01","01")   

	cProcess := "WFPEDPEND"
	cStatus  := "WFPEDPEND"

	cEmailCopy:=AllTrim(SuperGetMV("VDCETPEDWF",.F.,""))

	cQuery:= " SELECT DISTINCT C5_NUM, C5_ENTREG, C5_NOTA, C5_CLIENT, A1_EMAIL, A1_NOME "
	cQuery+= " FROM " + RetSqlName("SC5") + " SC5 (nolock), "
	cQuery+= RetSqlName("SC6") + " SC6 (nolock), "
	cQuery+= RetSqlName("SA1") + " SA1 (nolock)" 
	cQuery+= " WHERE  " 
	cQuery+= " C5_FILIAL= '"+xFilial("SC5")+"' AND C5_ENTREG <= '"+DTOS(Date())+"' AND C5_ENTREG <> '' AND " 
	cQuery+= " C6_FILIAL = C5_FILIAL AND C6_NUM = C5_NUM AND  " 
	cQuery+= " C6_QTDENT < C6_QTDVEN AND " 
	cQuery+= " C6_BLQ <>'R' AND " 
	cQuery+= " C6_NOTA= ' ' AND " 
	cQuery+= " SC5.D_E_L_E_T_ <> '*' AND " 
	cQuery+= " SC6.D_E_L_E_T_ <> '*' AND  " 
	cQuery+= " SA1.A1_COD = C5_CLIENT AND C5_ENTREG<> ' ' AND " 
	cQuery+= " NOT EXISTS  " 
	cQuery+= " (SELECT C6_NUM FROM " + RetSqlName("SC6") + " C61 (nolock)" 
	cQuery+= " WHERE C61.C6_FILIAL = C5_FILIAL AND C61.C6_NUM=C5_NUM AND C61.C6_QTDENT>0 AND C61.D_E_L_E_T_<>'*') "
	cQuery+= " ORDER BY C5_CLIENT " 


	Conout(" Geracao e-mail de pedidos em atraso (CETPEDWF): "+cQuery)

	If Select("TAUD") <> 0
		TAUD->(dbCloseArea())
	End

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TAUD",.T.,.F.)
	cCliAnt := ""

	While TAUD->(!Eof())

		if cCliAnt <> TAUD->C5_CLIENT .and. cCliAnt <> ""
			cHTML:=oHTML:HtmlCode()

			fCriaArq(cHTML,cCliAnt)

			oProcess:Start()
			oProcess:Finish()
			U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Pedidos em atraso "+cCliAnt,"","I")
		endif
		
		if cCliAnt <> TAUD->C5_CLIENT
			
			cCliAnt := TAUD->C5_CLIENT
			oProcess := TWFProcess():New("WFPEDPEND",OemToAnsi("Pedidos em atraso "+TAUD->A1_NOME))
			oProcess:NewTask("WFPEDPEND","\WORKFLOW\WFPEDPEND.HTM")
			RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,"WFPEDPEND","Selecionando Itens","WorkFlow")
			oProcess:cSubject := "Pedidos em atraso "+TAUD->A1_NOME
			oProcess:bReturn  := ""
			oHTML := oProcess:oHTML
			
			oHtml:ValByName("emissao",DTOC(Date()))
			oHtml:ValByName("cliente",RTRIM(TAUD->A1_NOME))
			
			oProcess:cTo := TAUD->A1_EMAIL
			//oProcess:cTo := "willian.rosa@vedamotors.com.br"
			
			If(cEmailCopy<>'' .and. !Empty(cEmailCopy))
				oProcess:cTo += ";"+cEmailCopy
			EndIf

		Endif
		
		AAdd((oHtml:ValByName("it.pedido")), TAUD->C5_NUM)
		AAdd((oHtml:ValByName("it.entrega")), DTOC(SToD(TAUD->C5_ENTREG)))
		
		TAUD->(DbSkip())
	EndDo

	if cCliAnt <> ''
		cHTML:=oHTML:HtmlCode()
		fCriaArq(cHTML,cCliAnt)
		
		oProcess:Start()
		oProcess:Finish()
		U_VDGRAVLG("PENDENTREGA",oProcess:cTo, "Pedidos em atraso "+cCliAnt,"","I")

	endif	

	RpcClearEnv()

Return            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  CETEMAIL บAutor  ณWillian Wamser    บ Data ณ  23/02/2022     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriar aquivo HTML.							               ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fCriaArq(cHTML,cCliente)
	*************************
	
	Local cPastaDest:="auditoria/"
	Local cPastaFonte:=cPastaDest+"CETPEDWF/"
	Local cPastaCompleto:=cPastaFonte+strtran(dtoc(Date()),'/','-')+"/"
	Local cArquivo:=cPastaCompleto+AllTrim(cCliente)+"-"+strtran(dtoc(Date()),'/','-')+"-"+strtran(time(),':','-')+".html"
	
	Local nHandle := FCREATE(cArquivo)
		
	If(!ExistDir(cPastaDest,/*uParam2*/,.T.))
		MakeDir(cPastaDest,/*uParam2*/,.T.)
	EndIf
	If(!ExistDir(cPastaFonte,/*uParam2*/,.T.))
		MakeDir(cPastaFonte,/*uParam2*/,.T.)
	EndIf
	If(!ExistDir(cPastaCompleto,/*uParam2*/,.T.))
		MakeDir(cPastaCompleto,/*uParam2*/,.T.)
	EndIf

	if nHandle = -1
		conout("CETPEDWF - fCriaArq - Erro ao criar arquivo - ferror " + Str(Ferror()))
	else
		FWrite(nHandle, cHTML)
		FClose(nHandle)
		conout("CETPEDWF - fCriaArq - Arquivo "+AllTrim(cCliente)+"-"+strtran(dtoc(Date()),'/','-')+"-"+strtran(time(),':','-')+".html"+" criado no diret๓rio "+cPastaCompleto+".")
	endif

	fInsereZ52(cCliente,cArquivo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  CETEMAIL บAutor  ณWillian Wamser    บ Data ณ  23/02/2022     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere os registros de log na Z52.			               ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ52(cCliente,cDiretorio)

	DBSelectArea("Z52")

	Reclock("Z52" , .T.)

	Z52->Z52_CLIENT:=cCliente
	Z52->Z52_DIRETO:=cDiretorio
	Z52->Z52_DTCADA:=Date()
	Z52->Z52_HRCADA:=Time()
	Z52->Z52_NUSUCA:="CETPEDWF"
	Z52->Z52_FILIAL:= xFilial("Z52")
	
	Z52->(MSUnlock())

Return
