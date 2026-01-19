//-------------------------------------------------------------------
/*/{Protheus.doc} 
  Ponto de entrada adidionar menu funções contas a receber
@author  Henrique Martins
@since   date
@version version
/*/
//-------------------------------------------------------------------

User Function FA740BRW()
Local aBotao := {}
aAdd(aBotao, {'Alteração Em Lote *',"U_CFFINA01('SE1')",   0 , 3    })

Return(aBotao)
