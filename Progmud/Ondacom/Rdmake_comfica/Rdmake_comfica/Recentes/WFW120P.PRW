#include "rwmake.ch"
#Include "Topconn.ch"

#DEFINE DIRDOC AllTrim(GetMV("MV_DIRDOC"))+"\CO"

/*
ÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WFW120P   ºAutor  ³Elizabete O. Brito  º Data ³  19/12/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para montagem da estrutura de pedidos de compras      º±±
±±º          ³Pendentes de aprovação/reprovação                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                             º±±
ßßß Alteracao:                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER function WFW120P()
Local cNumPed := SC7->C7_NUM
Local cFilSCR := xFilial("SCR")  
Local cServWF := SuperGetMv("LMB_SRVWF", .F., "")
Local xEmail := SuperGetMv("MV_WFEMAIL", .F., "")  
Local cMailApr := "", cBody := "" 
Local aArea := GetArea()
Local lValGrupo := FwIsInCallStack('U_LMBRetPC') .OR. FwIsInCallStack('MATA094')
Local aGrupos := {}
Local nX := 0
Local aAnexos := {} 

SCR->(dbSetOrder(1))
cNumPed := SC7->C7_NUM 	

IF lValGrupo
	cGrupo := SCR->CR_GRUPO
EndIf

SCR->(dbSeek(cFilSCR+"IP"+cNumPed))

If !SCR->(eof())
	nEnvWF := 0
	While !SCR->(Eof()) .And. SCR->CR_FILIAL + SCR->CR_TIPO + LEFT(SCR->CR_NUM,LEN(cNumPed)) ==cFilSCR+"IP"+cNumPed
		If SCR->CR_STATUS <> '02' //Aguardando Liberacao
			SCR->(dbskip())
			Loop
		EndIf
		If lValGrupo .AND. SCR->CR_GRUPO <> cGrupo
			SCR->(dbskip())
			Loop
		EndIf
		If Empty(cServWF) .AND. !FwIsInCallStack('U_LMBRetPC')
			Alert("Parâmetro com a configuracao do servidor do WF nao definido. Favor verificar. (LMB_SRVWF)")
			Exit
		Endif

		if !empty(xEmail)   ////  Desvio de e-mail para efetuar testes
			cMailApr := xEmail
		    cNomeAprv :='Teste '  
	    else	 
		    cMailApr :=  UsrRetMail(SCR->CR_USER)
		    cNomeAprv := UsrRetName(SCR->CR_USER)
	    Endif		
 
		If Empty(cMailApr) .AND.  !FwIsInCallStack('U_LMBRetPC')
			Alert("E-mail do aprovador nao informado. Favor verificar. (" + Alltrim(UsrFullName(SCR->CR_USER)) + ")" )
			Exit
		Endif
/*			
		cBody := '<html>'
		cBody += '<body>'
		cBody += '<style type="text/css">'
		cBody += '.table  {border-bottom:1px solid #999; border-right:1px solid #999; border-left:1px solid #999; border-top:1px solid #999; margin:1em auto}'
		cBody += '.top_bg {background-color:#F0FFF0"; center repeat-x; margin:0; padding:0; font-family: Verdana,Arial; font-size: 17px}'
		cBody += '</style>'
		cBody += '<table width="100%" class="table"'
		cBody += '<tr><td align="left" height="30px"><b>  Prezado(a) </b></td></tr>'
//		cBody += '<tr><td align="left" height="30px"><b>  Dear </b></td></tr>'
		cBody += '<tr><td align="left" height="30px">Informo que ' + cTipOp + ' ' + SC7->C7_NUM + ' est&aacute; dispon&iacute;vel para aprova&ccedil;&atilde;o. </td></tr>'
//		cBody += '<tr><td align="left" height="30px">Please note that ' + cTipPed + SC7->C7_NUM + ' is available for approval. </td></tr>'
		cBody += '<tr><td align="left" height="30px">Por favor clique no link abaixo para visualiza&ccedil;&atilde;o :</td></tr>'
//		cBody += '<tr><td align="left" height="30px">Please click the link below for preview :</td></tr>'
//		cBody += '<tr><td align="left" height="30px"><a href="' + cServWF + 'u_lmbwfped.apw?cNumPed=' + SC7->C7_NUM + '&cEmp=' + cEmpAnt + '&cFil=' + cFilAnt + '&cRegSCR=' + ALLTRIM(STR(SCR->(recno()))) + '">Link para acesso ao WF - ' + IIF(SC7->C7_TIPO == 1, 'PC ', 'AE ') + SC7->C7_NUM  + '</a></td></tr>'
		cBody += '<tr><td align="left" height="30px">' + cServWF + 'u_lmbwfLog.apw?cTipOp=' + 'Pedido%20deCompras' + '&cNumero=' + SC7->C7_NUM + '&cEmp=' + cEmpAnt + '&cFil=' + cFilAnt + '&cRegSCR=' + ALLTRIM(STR(SCR->(recno()))) + '</td></tr>'
		cBody += '<tr><td height="100px"></td></tr>'
		cBody += '<tr><td align="left" height="30px">( Mensagem automatica - Favor nao responder )</td></tr>'
//		cBody += '<tr><td align="left" height="30px">( Automatic message - Please do not reply )</td></tr>'
		cBody += '<tr><td align="right" ><em>*** WorkFlow sent by Totvs Protheus ***</em></td></tr>'
		cBody += '</table>'
		cBody += '</body>'
		cBody += '</html>'
*/


		cBody := "Prezado(a) " + cNomeAprv + ","+ CHR(13)+CHR(10)
		cBody += "Informo que o pedido de compra " + SC7->C7_NUM + " esta disponivel para aprovacao." + CHR(13)+CHR(10) + CHR(13)+CHR(10)
		cBody += "Por favor, clique no link abaixo para visualiza-lo: " + CHR(13)+CHR(10) + CHR(13)+CHR(10)
		cBody += cServWF + 'u_lmbwflog.apw?cTipOp=' + 'Pedido%20deCompras' + '&cNumero=' + SC7->C7_NUM + '&cEmp=' + cEmpAnt + '&cFil=' + cFilAnt + '&cRegSCR=' + ALLTRIM(STR(SCR->(recno())))
		
		If nEnvWF == 0 
			aAnexos := getAttachmentsFromSC7(SC7->C7_NUM)
		EndIf

		If ExistSCR(SCR->CR_FILIAL,SCR->CR_TIPO, SCR->CR_NUM)
			cAssunto := 'Aprovacao de Alteracao em Pedido de Compra '
		Else
			cAssunto := 'Aprovacao de Pedido de Compra '
		EndIf

		If U_LMBEnvMail( cMailApr , cAssunto + ' - ' + SC7->C7_NUM + ' - ' + AllTrim(GetAdvFVal( "SA2", "A2_NOME", XFILIAL("SA2")+SC7->C7_FORNECE, 1, .T., "")), cBody, aAnexos)
			nEnvWF++
			If Len(aGrupos) == 0 .Or. aScan(aGrupos, {|x| x[1] == SCR->CR_GRUPO}) == 0
				Aadd(aGrupos, {SCR->CR_GRUPO, AllTrim(GetAdvFVal( "SAL", "AL_DESC", XFILIAL("SAL") + SCR->CR_GRUPO, 1, .T., "")), SCR->CR_NIVEL})
			EndIf
		EndIf
			
		SCR->(dbSkip())
	EndDo  
	If nEnvWF > 0
		If !FwIsInCallStack('U_LMBRetPC') .And. !FwIsInCallStack("U_LMBRNVWF") .And. !FwIsInCallStack("U_LMBWFSUB")
			cMsg := "Pedido enviado para aprovacao do(s) grupo(s):" + CHR(13)+CHR(10)
			For nX := 1 To Len(aGrupos)
				cMsg += aGrupos[nX, 1] + ' - ' + aGrupos[nX, 2] + CHR(13)+CHR(10)
			Next nX
			MsgInfo(cMsg, 'Workflow')
		ElseIf FwIsInCallStack("U_LMBRNVWF")
			cMsg := "Workflow reenviado para aprovacao do(s) grupo(s):" + CHR(13)+CHR(10)
			For nX := 1 To Len(aGrupos)
				cMsg += aGrupos[nX, 1] + ' - ' + aGrupos[nX, 2] + " - Nivel: " + aGrupos[nX, 3] + CHR(13)+CHR(10)
			Next nX
			MsgInfo(cMsg, 'Workflow')
		EndIf
	EndIf
EndIf	
RestArea(aArea)
RETURN

Static Function getAttachments(cNumPC)

    Local cAliasQry	:= ""
	Local cFile		:= ""
    Local aArqAnexo := {}
    Local cExt      := ""
		
    cAliasQry := GetNextAlias()

    BeginSQL Alias cAliasQry		
        SELECT      
        DISTINCT    ACB_OBJETO
        FROM        %Table:SC7% SC7
        JOIN        %Table:AC9% AC9
        ON          AC9_FILIAL = %xFilial:AC9%
                    AND AC9_FILENT = C7_FILIAL
                    AND AC9_ENTIDA = %Exp:"SC7"%
                    AND AC9_CODENT = C7_FILIAL+C7_NUM+C7_ITEM
                    AND AC9.%NotDel%
        JOIN        %Table:ACB% ACB
        ON          ACB_FILIAL = %xFilial:ACB%
                    AND ACB_CODOBJ = AC9_CODOBJ 
                    AND ACB.%NotDel%
        WHERE       SC7.C7_FILIAL = %xFilial:SC7%
					AND SC7.C7_NUM = %Exp:cNumPC%
					AND SC7.%NotDel%
    EndSQL

    While !(cAliasQry)->(Eof())
        
        cFile := DIRDOC + cEmpAnt +"\SHARED\"+ AllTrim((cAliasQry)->ACB_OBJETO) 
        
        If File(cFile)
            SplitPath(cFile, /*@cDrive*/, /*@cDir*/, /*@cNome*/, @cExt)
            If AllTrim(Upper(cExt)) == ".PDF"
                aAdd(aArqAnexo, cFile)
            EndIf
            cExt := ""
        EndIf
        
        (cAliasQry)->(DbSkip())
        
    EndDo

    (cAliasQry)->(DbCloseArea())

Return aArqAnexo

/*VERIFICA SE EXISTE APROVA??O ANTERIOR NA SCR*/
STATIC FUNCTION ExistSCR(XFIL,CTipo,cDocped)
LOCAL nProx       := 0
LOCAL cAliasXSCR   := GetNextAlias()
Local _lRet:= .F.

IF Select( cAliasXSCR ) > 0
	dbSelectArea(cAliasXSCR)
	dbCloseArea()
EndIf

BEGINSQL ALIAS cAliasXSCR
	
	SELECT MAX(R_E_C_N_O_) ULTNUM
	FROM  %Table:SCR% SCR
	WHERE SCR.CR_FILIAL  = %exp:XFIL% AND
	SCR.CR_NUM = (%exp:cDocped%) AND
	SCR.D_E_L_E_T_='*' AND
    SCR.CR_TIPO = (%exp:CTipo%)
		
ENDSQL

DbSelectArea(cAliasXSCR)
DBGOTOP()
DO WHILE (cAliasXSCR)->(!Eof())	
 	iF (cAliasXSCR)->ULTNUM <> 0
    	nProx := nProx + 1
    EndIf	
	DbSelectArea(cAliasXSCR)
	(cAliasXSCR)->(DBSKIP())
ENDDO

If nProx > 0 
	_lRet:= .T.
EndIf


RETURN _lRet
