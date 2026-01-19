#include 'totvs.ch'

/*/{Protheus.doc} MT110END
Após o acionamento dos botões Solicitação Aprovada, Rejeita ou Bloqueada, deve ser utilizado para validações do usuario
após a execução das ações dos botões.
@author Bruno Silva
@since 07/12/2016
@version 1.0
@param PARAMIXB[1], Caractere, Numero da Solicitação de compras
@param PARAMIXB[1], Numerico, Opção selecionada. 1 = Aprovar; 2 = Rejeitar; 3 = Bloquear
@see http://tdn.totvs.com/pages/releaseview.action?pageId=6085440
/*/
User Function MT110END()
	Local _aArea   := GetArea()
	Local nNumSC := PARAMIXB[1]  // Numero da Solicitação de compras
	Local nOpca  := PARAMIXB[2]  // 1 = Aprovar; 2 = Rejeitar; 3 = Bloquear
	Local dDtApro := STOD("")
	Local nSC1RecNo := SC1->(RecNo())

	If nOpca == 1 // Aprovou SC
		dDtApro := dDatabase
	ElseIf nOpca == 2 // Rejeitou SC
		dDtApro := STOD("")
	ElseIf nOpca == 3 // Bloqueou SC
		dDtApro := STOD("")
	EndIf
	
	//Grava ou limpa data de aprovação da SC
	U_FB105COM(cNumSC,dDtApro,nSC1RecNo)	
Return 

