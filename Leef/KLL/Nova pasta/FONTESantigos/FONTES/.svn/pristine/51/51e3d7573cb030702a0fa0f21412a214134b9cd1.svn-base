#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT010ALT
Função de Validação para alteração do Produto.

@type function
@author Rafael Scheibler
@since 20/05/2020
@version P12.1.25

@return null
/*/

User Function MT010ALT()

Local aAreaSB1  := SB1->( GetArea() )
Local aAreaSB5  := SB1->( GetArea() )

///Ajuste para cliente não Mercedes-Benz - Limpa campo Tipo MBB
IF M->B1_XPCPCLI <> "7"
    Reclock("SB1",.f.)
        SB1->B1_MBBTIPO := " "
    MsUnlock()
ENDIF

RestArea(aAreaSB1)
RestArea(aAreaSB5)
	
Return
