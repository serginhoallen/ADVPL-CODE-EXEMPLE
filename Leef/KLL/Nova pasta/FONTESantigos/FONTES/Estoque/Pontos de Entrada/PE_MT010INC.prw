#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT010INC
Função de Validação para inclusão ou alteração do Produto.

EM QUE PONTO: No início das validações após a confirmação da inclusão ou alteração, 
antes da gravação do Produto; deve ser utilizado para validações adicionais para a 
INCLUSÃO ou ALTERAÇÃO do Produto.

@type function
@author Rafael Scheibler
@since 10/12/2020
@version P12.1.25

@return null
/*/

User Function MT010INC()

Local aAreaSB1  := SB1->( GetArea() )
Local aAreaSB5  := SB1->( GetArea() )

//Ajusta informação do A010TOK
IF !EMPTY(M->B1_DTCAD) .AND. EMPTY(SB1->B1_DTCAD)
    SB1->B1_DTCAD := M->B1_DTCAD
ENDIF

//Ajuste para cliente não Mercedes-Benz - Limpa campo Tipo MBB - NAO IMPLEMENTADO
IF M->B1_XPCPCLI <> "7"
    SB1->B1_MBBTIPO := " "
ENDIF

//Cria Zona x Zona Abast x Seq. Automaticamente
IF Findfunction("U_xCriaZNA")
    MsAguarde( { || U_xCriaZNA(.f.) }, 'Criando Zonas Armazenagem e Seq. Abastecimento', 'Aguarde...' )
ENDIF

RestArea(aAreaSB1)
RestArea(aAreaSB5)
	
Return
