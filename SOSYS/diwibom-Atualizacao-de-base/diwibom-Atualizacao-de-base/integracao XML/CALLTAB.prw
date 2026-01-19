#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
                      
User Function CALLTAB()
            

_tabela := "ZS1"
_titulo := "TABELA ZS1"

AxCadastro( _tabela, _titulo, 'U_A100VldExcl()') //U_EXCZS5(), U_ALTZS5()     //VLDEXCL()

                                   

/*Static Function VLDEXCL()

Local lRet := MsgBox("Tem certeza que deseja excluir o registro selecionado?", "Confirmação", "YESNO")

Return lRet


Static Function VLDEXCL()

Local lRet := MsgBox("Tem certeza que deseja excluir o registro selecionado?", "Confirmação", "YESNO")

Return lRet

*/

		
Return

User Function CALLTAB2()
            

_tabela := "ZS2"
_titulo := "TABELA ZS2"

AxCadastro( _tabela, _titulo, 'U_A100VldExcl()') //U_EXCZS5(), U_ALTZS5()     //VLDEXCL()

		
Return

User Function CALLTAB3()
            

_tabela := "ZS3"
_titulo := "TABELA ZS3"

AxCadastro( _tabela, _titulo, 'U_A100VldExcl()') //U_EXCZS5(), U_ALTZS5()     //VLDEXCL()

		
Return

User Function CALLTAB4()
            

_tabela := "ZS4"
_titulo := "TABELA ZS4"

AxCadastro( _tabela, _titulo, 'U_A100VldExcl()') //U_EXCZS5(), U_ALTZS5()     //VLDEXCL()
                                 

		
Return