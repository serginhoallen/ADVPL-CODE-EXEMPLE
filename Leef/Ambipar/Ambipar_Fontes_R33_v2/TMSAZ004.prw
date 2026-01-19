#include 'protheus.ch'
#include 'parmtype.ch'

user function TMSAZ004()
	Local	cRet		:=	""
	Local 	cNfe		:=	""

	If SEE->EE_SUBCTA=='X  '
		DT6->(DbSetOrder(10)) //--DT6_FILIAL+DT6_CLIDEV+DT6_LOJDEV+DT6_PREFIX+DT6_NUM+DT6_TIPO
		If DT6->(dbSeek(xFilial("DT6") + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_TIPO ))
			cRet := AllTrim(DT6->DT6_DOC)
		EndIf 
	ElseIf !EMPTY(SE1->E1_NFELETR)
		//cRet := SE1->E1_NFELETR //,SE1->E1_NUM) - Editado em 13/04/21 por Cleverson 
		cNfe := RIGHT(AllTrim(SE1->E1_NFELETR),10)
		cRet := STRZERO(VAL(cNfe),10)
	else
		//cRet := RIGHT(SE1->E1_NUM,8)+SE1->E1_PARCELA - Editado em 13/04/21 por Cleverson
		cRet := STRZERO(VAL(SE1->E1_NUM),10)
	EndIf 
	
return(cRet)
