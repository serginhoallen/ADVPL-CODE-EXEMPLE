#Include 'Protheus.ch'
#include "topconn.ch"

/*
* Funcao		: F240OK2
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 05/05/2015
* Descrição		: Criado ponto de entrada F240OK2 que valida os dados do borderô de pagamentos e será ativado pelo clique em OK na rotina Borderô de pagamento - FINA240.
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/
USER FUNCTION F240OK2()
    Local aAreaSEA	:= SEA->(GetArea())
    
	While fVerNumB(cNumBor)
		cNumBor := Soma1(Pad(GetMV("MV_NUMBORP"),Len(SE2->E2_NUMBOR)),Len(SE2->E2_NUMBOR)) //"MV_NUMBORP"
		While !MayIUseCode("E2_NUMBOR"+xFilial("SE2")+cNumBor)  //verifica se esta na memoria, sendo usado
	 		cNumBor := Soma1(cNumBor)          // busca o proximo numero disponivel 
		EndDo
	EndDo 
	
	RestArea(aAreaSEA)
RETURN(.T.)

***************************************************************
//+-------------------------------------------
//|Função: fVerNumB 
//+------------------------------------------- 
STATIC FUNCTION fVerNumB(cNumero)
	Local cAliasSEA := GetNextAlias()
	Local lRet		:= .F.
    
	BeginSQL Alias cAliasSEA
		SELECT 
			EA_NUMBOR
		FROM
			%TABLE:SEA% SEA
		WHERE 
			SEA.%NOTDEL% AND
			SEA.EA_CART = "P" AND
			SEA.EA_NUMBOR >= %EXP:cNumero%
	EndSQL
	
	(cAliasSEA)->(DbGoTop())
	If (cAliasSEA)->(!Eof()) .And. (cAliasSEA)->(!Bof())
		lRet := .T.	
	EndIf
	(cAliasSEA)->(dbCloseArea())

RETURN(lRet)  