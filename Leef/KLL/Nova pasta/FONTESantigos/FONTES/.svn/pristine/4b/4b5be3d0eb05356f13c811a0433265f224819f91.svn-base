#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} ACD080VLE
Programa para ajustar erro em programa padrão.
Caso não exista a variável CESTFIS, cria como pública.

@type function
@author Rafael Scheibler
@since 26/10/2020
@version P12.1.25

@return .t.
/*/

User Function ACD080VLE()

//Contorno para erro na rotina padrao
IF Type( "CESTFIS" ) == "U"
    Public CESTFIS := SPACE(TamSx3("BE_ESTFIS")[1])
ENDIF

Return .t.
