#include "Protheus.ch"
/*
Tabela de Preço de Compras - Atualização automática produto x fornecedor

Com relação a atualização produto x fornecedor, precisamos desenvolver um 
programa dentro do “outras ações da tabela de preços”para incluir ou alterar
os campos A5_CODTAB e A5_PE, para que junto com os gatilhos 
desenvolvidos alimentem a informação dentro do pedido de compra.
Como iremos desenvolver um importador de tabela de preços, gostaria que que esta rotina 
chame a rotina de “atualização produto x fornecedor” e perguntasse se gostaria de 
atualizar a tabela de preço e data de entrega.

	@type  Function
	@author Márcio
	@since 13/072021
	@version version 1.0

*/
USER FUNCTION CM010BUT()
  
    Local  aButtons  := {} // botÃµes a adicionar
    PUBLIC nLeadTime := 0

	//AAdd(aButtons,{ 'NOTE',{|| U_p_import()   }, 'ImpPre' ,'Importa Precos'  } ) --Marcio original
    aadd(aButtons,{'BUDGETY',{|| U_ltImpTabPrc()},'Importar planilha','Importar planilha'})
    AAdd(aButtons,{ 'NOTE',{|| U_atu_campos() }, 'nLeadTime' ,'Prod. X Fornec.' } )
    //    AAdd(aButtons,{ 'NOTE',{|| mata061() }, 'AtuPre','Prod x Fornec' } )

Return (aButtons)

USER FUNCTION atu_campos()
    
    local oDlg
    Local aSize    := {}
  //Local bOk      := {|| u_prepara(),oDlg:end() }
    Local bOk      := {|| oDlg:end() }
    Local bCancel  := {|| oDlg:end()  }
    LOCAL oMainWnd
    Private oVar
    Public nLeadTime := 0
    aSize := MsAdvSize(.F.)
    //cResp := FWAlertYesNo("", "Atualizar Produto x Fornecedor?")
    //if cResp 

        // tela com campos A5_PE - LeadTime em dias A5_TIPE = 2 (Dia(s))
        aObjects := {}
        aAdd( aObjects, { 100, 100, .t., .t. } )
        aSize[ 3 ] -= 90
        aSize[ 4 ] -= 90 	
        aSize[ 5 ] -= 400
        aSize[ 6 ] -= 400
        aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 2 }
        aPosObj := MsObjSize( aInfo, aObjects )

        DEFINE MSDIALOG oDlg TITLE "Prod X Fornec" From aSize[7],00 to aSize[6],aSize[5] Of oMainWnd PIXEL

            @ 40,40 SAY "Dias para entrega:"               SIZE 70,010 PIXEL OF oDlg //FONT oBold 
            @ 40,100 MSGET oVar VAR nLeadTime Picture "99" SIZE 10,010 PIXEL OF oDlg //VALID(!EMPTY())
          
        ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bOk , bCancel) CENTERED
       
    //endif

RETURN( nLeadTime )
//========================================================================================
USER FUNCTION p_import()
     FWAlertYesNo("Tabela Externa", "Importar tabela?")
RETURN
//========================================================================================
USER FUNCTION prepara()
     FWAlertSuccess("Mensagem!", "Tabela de Prod. x Fornec. serÃ¡ atualizada.")
RETURN
