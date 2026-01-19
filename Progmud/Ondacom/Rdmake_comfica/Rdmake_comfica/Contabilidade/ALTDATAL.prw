#include "protheus.ch"

/*------------------------------------------------------------------------------------------------------*
 | P.E.:  AltDataL - Henrique Martins - HDThink 14/11/2024                                             |
 | Desc:  Alteração de data na contabilização                        |
 | Links: http://tdn.totvs.com/display/public/mp/AltDataL                                              |
 *------------------------------------------------------------------------------------------------------*/

User Function AltDataL()                   

Local aVar1 	:= PARAMIXB
Local dRet  	:= Iif(aVar1[1]==Nil,dDataBase,aVar1[1])

If aVar1[2] == "CTBANFS"

dRet:=SF2->F2_EMINFE // Trocar a data da contabilizao pela emissao //

EndIf

Return dRet
