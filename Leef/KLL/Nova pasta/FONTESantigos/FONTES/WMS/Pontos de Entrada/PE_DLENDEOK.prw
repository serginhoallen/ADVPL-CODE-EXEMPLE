#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} DLENDEOK
Valida o endereço de entrada conforme a configuração da tabela SB5
Endereçamento traz lista via query dos possíveis endereços.
Dá o Ok apenas pro que está no complemento do Produto

@type function
@author Rafael Scheibler
@since 29/05/2019
@version P12.1.17

@return lRet (lógico)
/*/

user function DLENDEOK()

Local lRet := .f.

//Movimento pós producao >> docacentral
    IF SB5->B5_SERVENT == "901" .AND. SBE->BE_LOCALIZ == SB5->B5_ENDENT
	lRet := .t.
    ENDIF

//Movimento pós solda >> docagranalha
    IF SB5->B5_SERVENT == "903" .AND. SBE->BE_LOCALIZ == SB5->B5_ENDENT
	lRet := .t.
    ENDIF

    IF SB5->B5_SERVENT <> "901" .AND. SB5->B5_SERVENT <> "903"
	lRet := .t.
    ENDIF
	
return lRet
