#Include "rwmake.ch"
#Include "protheus.ch"

/*/{Protheus.doc}
Retorna o nome dos Módulos Especiais KLL

@author Rafael Scheibler
@since 02/08/2021
@version 1.0
@type function
/*/

User Function EspNome() 
Return( OemToAnsi( "Gestão de TI - KLL" ) ) //Neste caso Retornei uma Descrição para o Módulo.
