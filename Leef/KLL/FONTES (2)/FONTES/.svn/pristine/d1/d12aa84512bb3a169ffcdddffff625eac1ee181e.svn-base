#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT380ALT
Ponto de entrada após a gravação do empenho

@type function
@author Rafael Scheibler
@since 27/07/2020
@version 1.0

/*/
User Function MT380ALT()

Local cMsg := ""

if TYPE ("_aAlt380KLL") <> "U" //Existe a variável - passou por alteração.
    
    if _aAlt380KLL[1,7] <> _aAlt380KLL[2,7]
        //Alterou a quantidade

    endif

    if _aAlt380KLL[1,2] <> _aAlt380KLL[2,2]
        //Alterou o produto

    endif

    _aAlt380KLL := {} //reseto a variável
 endif

Return
