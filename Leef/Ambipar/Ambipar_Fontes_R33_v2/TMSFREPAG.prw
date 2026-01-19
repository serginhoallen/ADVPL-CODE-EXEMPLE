#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSFREPAG ºAutor  ³ Experfite          º Data ³  10/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ P.E. executado no final do calculo do frete pagar, o qual  º±±
±±º          ³ foi utilizado para subtrair o valor do adiantamento do     º±±
±±º          ³ frete, para enviar o valor correto do frete para a REPOM,  º±±
±±º          ³ pois nao existe metodo para descontar valores.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TMSFREPAG()
	Local aRet    := ParamIXB[1]
	Local cFilOri := ParamIXB[2]
	Local cViagem := ParamIXB[3]
	Local nValFre := aRet[1,3]
	Local aAreaAtu:= GetArea() 
	Local aAreaDTR:= DTR->(GetArea())      

	If FunName() $ "TMSA250" .And. DTR->(FieldPos('DTR_VALFTA')) > 0 
		DTR->(dbSetOrder(1))
		If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem)) .And. DTR->DTR_ADIFRE > 0 .And. Empty(DTR->DTR_VALFTA)
			aRet[1,3] := nValFre - DTR->DTR_ADIFRE
			RecLock('DTR',.F.)
				DTR->DTR_VALFTA := nValFre
				DTR->DTR_VALFRE := aRet[1,3]
			MsUnLock()
		EndIf
	EndIf	 
			
	RestArea(aAreaDTR) 
	RestArea(aAreaAtu)
Return aRet
 