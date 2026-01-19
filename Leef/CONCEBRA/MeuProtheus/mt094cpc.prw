#Include 'Protheus.ch'

 

/*______________________________________________________________________

   ו?Autor     ו? R.Campanini                         ו? Data ו? 08/05/21 ו?

   +----------+--------------------------------------------------------ו?

   ו?Descriּ₪ּ£o ו? Exibe informaּ₪ּµes de outros campos do pedido de compra ו?

                no momento da liberaּ₪ּ£o do documento.                  ו?

  ורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורורור

*/

 

User Function MT094CPC()

 

    Local cCampos := "C7_OBS|C7_CC|C7_CONTA|C7_OBSM" //  A separaּ₪ּ£o dos campos devem ser feitos com uma barra vertical ( | ), igual ּ© demonstrado no exemplo.

 

Return (cCampos)

 