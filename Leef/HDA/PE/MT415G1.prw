#include 'totvs.ch'

/*/{Protheus.doc} MT415G1
Após a Gravação do Orçamento de Venda.
@type function
@author Bruno Silva
@since 17/11/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT415G1()
	
	Local aArea := GetArea()
	Local nPrecoDA1 := 0

	If ! IsInCallStack("A415Copia")
		Return	
	EndIf

	dbSelectArea("SCK")
	SCK->(dbSetOrder(1))
	If SCK->(MsSeek(xFilial("SCK") + SCJ->CJ_NUM))
		RecLock("SCJ",.F.)
		SCJ->CJ_XSTATU := "1"
		MsUnlock()
		While ! SCK->(EOF()) .And. xFilial("SCK") + SCJ->CJ_NUM == SCK->(CK_FILIAL + CK_NUM)
		
			nPrecoDA1 := Posicione("DA1",1,xFilial("DA1") + SCJ->CJ_TABELA + SCK->CK_PRODUTO, "DA1_PRCVEN")
			
			RecLock("SCK",.F.)
							
			SCK->CK_DESCONT := 0
			SCK->CK_VALDESC := 0						
			SCK->CK_XCOMIS1 := U_FB902FAT(SCJ->CJ_XVEND1, SCK->CK_PRODUTO, 0, , ,"1")	
			SCK->CK_XCOMIS2 := U_FB902FAT(SCJ->CJ_XVEND1, SCK->CK_PRODUTO, 0, , ,"2")	
			SCK->CK_XSTATUS := "1" // Liberado		
			SCK->CK_HDIRETS := ""
			SCK->CK_HDTLIB  := dDatabase
			SCK->CK_HHISTOR := ""
			SCK->CK_HMOTANA := ""
			SCK->CK_HDTAPR  := STOD("")
			SCK->CK_HENVDIR := "N"
			SCK->CK_HDAPROV := ""
			SCK->CK_HDRECUS := ""						
			SCK->CK_PRCVEN  := nPrecoDA1				
			SCK->CK_PRUNIT  := nPrecoDA1		
			SCK->CK_VALOR := Round(SCK->CK_PRCVEN * SCK->CK_QTDVEN,2)
			
			MsUnlock()
			
			SCK->(dbSkip())
		EndDo 
	EndIf		
	
	RestArea(aArea)
	
Return