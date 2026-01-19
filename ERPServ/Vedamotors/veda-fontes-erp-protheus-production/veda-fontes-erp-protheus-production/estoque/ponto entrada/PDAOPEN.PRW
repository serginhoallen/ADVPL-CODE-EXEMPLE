#Include "protheus.ch"
#Include "ap5mail.ch"
#Include "topconn.ch"

#define VM_INSERT   64   // Inclusao de Registro
#define VM_UPDATE   128  // Alteracao de Registro
#define VM_DELETE   256  // Exclusao de Registro


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PDAOPEN   ºAutor  ³Fabricio Cargnin    º Data ³  02/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa para uso temporário para localização de rotinas queº±±
±±º          ³estão permitindo saldo negativo no estoque.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PDAOpen
*********************
Local aArea    := GetArea()
Local cAlias   := ParamIXB[1]   
Local cComando := ""

If cAlias == "SB2"
	cComando := "FldSetTrigger(" + cAlias + "->B2_QATU, " + AllTrim(Str(VM_INSERT + VM_UPDATE + VM_DELETE)) + " ,{|cCpo, nOper| U_IBRVerNeg(cCpo, nOper)})"
	&(cComando)
	
ElseIf cAlias == "ZH6"
	cComando := "FldSetTrigger(" + cAlias + "->ZH6_RECURS, " + AllTrim(Str(VM_INSERT + VM_UPDATE )) + " ,{|cCpo, nOper| U_IBRVerZH6(cCpo, nOper)})"
	&(cComando)
ElseIf cAlias == "SH6"
	cComando := "FldSetTrigger(" + cAlias + "->H6_OP, " + AllTrim(Str(VM_DELETE )) + " ,{|cCpo, nOper| U_IBRVerSH6(cCpo, nOper)})"
	&(cComando)
	
EndIf

RestArea(aArea)

Return .T.
                  

Static Function fEnviaMail(cMensagem,cTitulo,cDestinat,cArquivo,cAccount)
**********************************************************************

Local cServer    := AllTrim(GetMV("MV_RELSERV"))
Local cPassword  := AllTrim(GetMV("MV_RELPSW"))

Default cAccount := AllTrim(GetMV("MV_RELACNT"))

cMensagem := If(cMensagem == Nil,"Envio automático.",cMensagem)
cTitulo   := If(cTitulo   == Nil,"Enviado automaticamente",cTitulo)
cArquivo  := If(cArquivo  == Nil,"",cArquivo)

Connect SMTP Server cServer Account cAccount Password cPassword Result lConectou

MailAuth(cAccount, cPassword)

Send Mail From cAccount To cDestinat Subject cTitulo Body cMensagem Attachment cArquivo Result lEnviado

cMensagem := "Sem comunicação com o servidor SMTP, cheque os parametros do sistema referente a SMTP!"

Get Mail Error cMensagem
ConOut(cMensagem)

Disconnect SMTP Server Result lDisConectou

Return lEnviado

User Function IBRVerNeg(cCampo, nOperacao)  
*****************************************

If SubStr(SB2->B2_COD,1,3)!="MOD" .And. (SB2->B2_QATU<0 .and. OLDSB2->B2_QATU>=0) /// Envia o e-mail uma unica vez
	fGeraLog2(SB2->B2_COD, SB2->B2_LOCAL)
End

Return .T.


Static Function fGeraLog2(cCod,cLocal)
**************************************
Local nPilha   := 0
Local cString  := ""
Local cEOL     := CHR(13)+CHR(10)
Local cEmail   := ""
Local i

If(AllTrim(SuperGetMV("PDAOPENEMA",.F.,"/C/D/"))<>'')
	cEmail:=AllTrim(SuperGetMV("PDAOPENEMA",.F.,"/C/D/"))
Else
	cEmail:="cpd@vedamotors.com.br"
EndIf

cString := "Usuário.....: "+cUserName+cEOL
cString += "Data........: "+DtoC(DATE())+cEOL
cString += "Data Base...: "+DtoC(dDATABASE)+cEOL
cString += "Hora........: "+Time()+cEOL
cString += cEOL
cString += "B2_COD......: "+cCod
cString += cEOL
cString += "B2_LOCAL....: "+cLocal

cString += cEOL
cString += "B2_QATU....: "+Transf(SB2->B2_QATU,"@E 9,999,999.99")

cString += cEOL
cString += "B2_RESERVA....: "+Transf(SB2->B2_RESERVA,"@E 9,999,999.99")

cString += cEOL
cString += "OLDB2_QATU....: "+Transf(OLDSB2->B2_QATU,"@E 9,999,999.99")

cString += cEOL
cString += "OLDB2_RESERVA....: "+Transf(OLDSB2->B2_RESERVA,"@E 9,999,999.99")

cString += cEOL
cString += "Programa....: "+FunName()
cString += cEOL
cString += "Pilha de Chamada"
cString += cEOL
cString += Replicate("-",30)
cString += cEOL

For i := 1 to 50
	If !Empty(ProcName(i))
		cString += ProcName(i)+cEOL
	EndIf
Next i

fEnviaMail(@cString,"***** VEDAMOTORS - Estoque Negativo *****",cEmail)

Return


User Function IBRVerZH6(cCampo, nOperacao)  
*****************************************
Local cQuery
Local cString:=""
Local i

cQuery:=" SELECT ZH6_MAT FROM ZH6010 (NOLOCK) WHERE ZH6_FILIAL='"+ZH6->ZH6_FILIAL+"' AND ZH6_OP='"+ZH6->ZH6_OP+"' AND ZH6_MAT='"+ZH6->ZH6_MAT+"'  AND ZH6_OPERAC='"+ZH6->ZH6_OPERAC+"' " 
cQuery+=" 	AND ZH6_IDENT='"+ZH6->ZH6_IDENT+"' AND D_E_L_E_T_<>'*' AND ZH6_TIPO='A' " //// AND R_E_C_N_O_<>"+STR(ZH6->(Recno()))

If Select("ZH6REC") <> 0
	ZH6REC->(dbCloseArea())
Endif

TCQuery cQuery Alias "ZH6REC" New  

For i := 2 to 50
	If !Empty(ProcName(i))
		cString += ProcName(i)+","
	EndIf
Next i

If Empty(ZH6->ZH6_ZLOGIN)
	ZH6->ZH6_ZLOGIN:="H6RG= "+Alltrim(str(SH6->(recno())))+" -"+cString
Endif

If ZH6REC->(!Eof())
	fGeraLog3(ZH6->ZH6_OP, ZH6->ZH6_MAT)
Endif

Return .T.

Static Function fGeraLog3(cOP,cMAT)
****************************
Local nPilha   := 0
Local cString  := ""
Local cEOL     := CHR(13)+CHR(10)
Local cEmail   :=""
Local i

If(AllTrim(SuperGetMV("PDAOPENEMA",.F.,"/C/D/"))<>'')
	cEmail:=AllTrim(SuperGetMV("PDAOPENEMA",.F.,"/C/D/"))
Else
	cEmail:="cpd@vedamotors.com.br"
EndIf

cString := "Usuário.....: "+cUserName+cEOL
cString += "Data........: "+DtoC(DATE())+cEOL
cString += "Data Base...: "+DtoC(dDATABASE)+cEOL
cString += "Hora........: "+Time()+cEOL
cString += cEOL
cString += "ZH6_OP......: "+cOP
cString += cEOL
cString += "ZH6_MAT....: "+cMat

cString += cEOL
cString += "Programa....: "+FunName()
cString += cEOL
cString += "Pilha de Chamada"
cString += cEOL
cString += Replicate("-",30)
cString += cEOL

For i := 1 to 50
	If !Empty(ProcName(i))
		cString += ProcName(i)+cEOL
	EndIf
Next i

fEnviaMail(@cString,"***** VEDAMOTORS - ZH6 DUPLICADA *****",cEmail)

Return

User Function IBRVerSH6(cCampo, nOperacao)  
*****************************************
Local cQuery
Local cString:=""
Local i

If Empty(SH6->H6_DTAPONT)

	cQuery:=" SELECT COUNT(*) REGS FROM ZH6010 WHERE ZH6_FILIAL='"+SH6->H6_FILIAL+"' AND ZH6_OP='"+SH6->H6_OP+"'  AND ZH6_OPERAC='"+SH6->H6_OPERAC+"' " 
	cQuery+=" 	AND ZH6_IDENT=' ' AND D_E_L_E_T_<>'*' AND ZH6_TIPO='A' AND ZH6_RECURS='"+SH6->H6_RECURSO+"'" 
	
	If Select("ZH6REC") <> 0
		ZH6REC->(dbCloseArea())
	Endif
	
	TCQuery cQuery Alias "ZH6REC" New  

	For i := 2 to 50 /// Chamada inicial PDAOPEN não necessaria
		If !Empty(ProcName(i))
			cString += Alltrim(ProcName(i))+","
		EndIf
	Next i

	SH6->H6_ZLOGDEL:="ZH6COUNT="+Alltrim(str(ZH6REC->REGS))+"-"+cString

	ZH6REC->(dbCloseArea())

Endif

Return .T.
