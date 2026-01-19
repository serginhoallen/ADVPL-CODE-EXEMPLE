#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MNTA1301 ºAutor  ³ Experfite          º Data ³  11/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para preencher código+loja do Posto       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MNTA1301()
Local _aAreas    	:= {SA2->(GetArea()), ;
						   TR6->(GetArea()), ;
						   GetArea()}                
Local _nI,_nJ
Local _cAliasQry 	:= GetNextAlias()
Local _cQuery		:= ""
Local _aFiliais	:= {xFilial("SA2")}

//-- Obtem as Filiais (empresas, na gestão corporativa) para localizar os postos cadastrados em qualquer uma das Filiais
_cQuery := "SELECT DISTINCT A2_FILIAL FROM " + RetSqlName("SA2")
dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery),_cAliasQry, .F., .T.)
(_cAliasQry)->(DbEval({|x| aAdd(_aFiliais, A2_FILIAL)} ) )
(_cAliasQry)->(DbCloseArea())

TR6->(DbSetOrder(1)) //-- TR6_NUMABA
SA2->(DbSetOrder(3)) //-- A2_FILIAL+A2_CGC
For _nI := 1 To Len(PARAMIXB[1])
	
	If TR6->(DbSeek(PARAMIXB[1][_nI][2]))
	   _nJ := 0
		Do While ++_nJ < Len(_aFiliais) .And. !SA2->(MsSeek(xFilial("SA2",_aFiliais[_nJ]) + PadR(TR6->TR6_CNPJ,Len(SA2->A2_CGC)) ))
		EndDo
		If SA2->(Found()) .And.  PadR(TR6->TR6_CNPJ,Len(SA2->A2_CGC)) == SA2->A2_CGC
			RecLock("TR6",.F.)
			TR6->TR6_POSTO := SA2->A2_COD
			TR6->TR6_LOJA  := SA2->A2_LOJA
			MsUnlock()
		EndIf
	EndIf
Next _nI

//-- Restaura Aliases
aEval(_aAreas, { |xArea| RestArea(xArea) } )
Return Nil