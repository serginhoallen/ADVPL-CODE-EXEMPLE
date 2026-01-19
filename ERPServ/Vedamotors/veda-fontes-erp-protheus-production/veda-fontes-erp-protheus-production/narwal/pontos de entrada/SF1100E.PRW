#Include "rwmake.ch"
#Include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF1100E   ºAutor  ³Comin               º Data ³  25/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ ponto de entrada na exclusao da nf de entrada              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function SF1100E
*********************
Local i
//Implementado Narwal para excluir as invoices
SE2->(DbOrderNickName("KEYF1"))
If SE2->(DbSeek(xFilial("SE2") + SM0->M0_CODIGO +  FWCodFil()  + SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO)))
 	While SE2->(!EOF()) .And. SE2->(DbSeek(xFilial("SE2") + SM0->M0_CODIGO +  FWCodFil()  + SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO)))
		aDadosTit := {}	
		aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
		aAdd(aDadosTit,{"E2_PREFIXO" ,SE2->E2_PREFIXO	, Nil})
		aAdd(aDadosTit,{"E2_NUM"     ,SE2->E2_NUM		, Nil})
		aAdd(aDadosTit,{"E2_PARCELA" ,SE2->E2_PARCELA	, Nil})
		aAdd(aDadosTit,{"E2_TIPO"    ,SE2->E2_TIPO		, Nil})
		aAdd(aDadosTit,{"E2_FORNECE" ,SE2->E2_FORNECE 	, Nil})
		aAdd(aDadosTit,{"E2_LOJA"    ,SE2->E2_LOJA		, Nil})
			
		Private lAutoErrNoFile := .T.
		Private lMsHelpAuto := .T.
		Private lMsErroAuto := .F.

		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,5)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
		If lMsErroAuto
			aErroLog := GetAutoGRLog()
			cErroLog := ""
			For i := 1 To Len(aErroLog)
				cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
			Next i
			cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na exclusão das Parcelas.',cErroLog))
			ExpL1 := .F.
		Else
			ExpL1 := .T.
		Endif		
   EndDo 
EndIf

Return
