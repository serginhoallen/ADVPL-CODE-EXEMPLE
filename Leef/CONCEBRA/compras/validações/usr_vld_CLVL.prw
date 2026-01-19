#include "protheus.ch"
/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  USR_VLD_CLVLºAutor  ³ Carlos Galimberti º Data ³  27/10/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação para bloquear a entrada manual das classes de va-º±±
±±º          ³ lor que permitem entrada de NF sem pedido de compra, excetoº±± 
±±º          ³ por NFs de integração da CTSA.                         	  º±±
±±º          ³			      			                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA103/MATA120                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
User Function usr_vld_CLVL(nCodUser)

Local cUserName   := ""  //UsrRetName( nCodUser )//Retorna o nome do usuario 
//Local nPosD1_CLVL   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CLVL"})
Local lRet := .t.       

Default nCodUser := ""
cUserName   := AllTrim( UsrRetName( nCodUser ) )

if alltrim(ReadVar()) $ "M->C1_CLVL/M->C7_CLVL/M->D1_CLVL" 
	if ! Empty(cUserName) .And. ! cUserName $ "CTSA" .and. alltrim(&(readvar())) $ "2001001/2001002/2001003/8001001/8001002/8001003/8002001" 
	   lRet := .f.
	endif 	
Endif

Return lRet