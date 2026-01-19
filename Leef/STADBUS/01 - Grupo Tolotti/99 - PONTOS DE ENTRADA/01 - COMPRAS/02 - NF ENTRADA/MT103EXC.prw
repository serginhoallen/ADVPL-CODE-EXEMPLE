#Include "PROTHEUS.Ch"
#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT103EXC  ºAutor  ³Jennifer L Silva    º Data ³  19/04/16    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³ PE chamado após a exclusão do documento de entrada que exclui º±±
±±º        ³ o registro do Painel XML e move o arquivo pra pasta origem    º±±	
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³ Específico para o cliente 					                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*/{Protheus.doc} MT103EXC
PE chamado após a exclusão do documento de entrada que exclui
o registro do Painel XML e move o arquivo pra pasta origem.
@type function
@author TOTVS RS - Jennifer L Silva
@since 19/04/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT103EXC()

Local lRet      := .T.
Local aArGamb   := {}
Local _cArq		:= ""
Local _cArqRen  := "" 
Local _aArea    := GetArea()
Local _nI  := 0

	ZA1->(dbSetOrder(2))
	
	If ZA1->(MsSeek(SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		_cArq 	 := AllTrim(ZA1->ZA1_FILE)
		
		aArGamb := STRTOKARR(ZA1->ZA1_FILE,'\')
		//U_ShowArray(aArGamb)	
		
		For _nI := 1 to Len(aArGamb)
			If _nI == Len(aArGamb)
				_cArqRen := "\xmlnfe\" + AllTrim(aArGamb[_nI])
			EndIf	
		Next _nI 
			
		If _CopyFile(_cArq, _cArqRen)
	       FErase(_cArq)
	    EndIf
				
		Reclock("ZA1",.F.)
			ZA1->(dbDelete())
		MsUnlock()
	EndIf

	RestArea(_aArea)

Return lRet

