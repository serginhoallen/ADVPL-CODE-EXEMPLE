#include "totvs.ch"
#include "tbiConn.ch"
#include "topConn.ch"

/*/{Protheus.doc} EATUISOC
Atualização do campo XISOCO nas tabelas SC7 e SD1
@type function
@version  1.0
@author william.campana
@since 13/11/2024
/*/
user function EATUISOC()
   local cAlias as character

   prepare environment empresa "02" filial "01"

   cAlias := getNextAlias()

   beginSQL alias cAlias
    SELECT SD1.R_E_C_N_O_ AS D1_RECNO, SC7.R_E_C_N_O_ AS C7_RECNO, SC1.C1_XISOCO
    FROM       %table:SD1% SD1 (NOLOCK)
    INNER JOIN %table:SC7% SC7 (NOLOCK) ON  SC7.C7_FILIAL   = SD1.D1_FILIAL
                                        AND SC7.C7_NUM      = SD1.D1_PEDIDO 
                                        AND SC7.C7_ITEM     = SD1.D1_ITEM 
                                        AND SC7.C7_PRODUTO  = SD1.D1_COD
                                        AND SC7.C7_FORNECE  = SD1.D1_FORNECE 
                                        AND SC7.C7_LOJA     = SD1.D1_LOJA 
                                        AND SC7.%notDel%
    INNER JOIN %table:SC1% SC1 (NOLOCK) ON  SC1.C1_FILIAL   = SC7.C7_FILIAL
                                        AND SC1.C1_NUM      = SC7.C7_NUMSC
                                        AND SC1.C1_ITEM     = SC7.C7_ITEMSC
                                        AND SC1.C1_PRODUTO  = SC7.C7_PRODUTO
                                        AND SC1.C1_FORNECE  = SC7.C7_FORNECE
                                        AND SC1.C1_LOJA     = SC7.C7_LOJA
                                        AND SC1.%notDel%
    WHERE  1              = 1
    AND    SD1.D1_PEDIDO <> ' '
    AND    SC1.C1_XISOCO <> 0
    AND    SD1.%notDel%
   endSQL

   dbSelectArea(cAlias)
   (cAlias)->(dbGoTop())
   
   while (!(cAlias)->(eof()))
      dbSelectArea("SD1")
      SD1->(dbGoTo((cAlias)->(D1_RECNO)))

      if (empty(SD1->D1_XISOCO) .or. SD1->D1_XISOCO == 0)
         SD1->(recLock("SD1"))
            SD1->D1_XISOCO := (cAlias)->(C1_XISOCO)
         SD1->(msUnlock())
      endIf

      dbSelectArea("SC7")
      SC7->(dbGoTo((cAlias)->(C7_RECNO)))

      if (empty(SC7->C7_XISOCO) .or. SC7->C7_XISOCO == 0)
         SC7->(recLock("SC7"))
            SC7->C7_XISOCO := (cAlias)->(C1_XISOCO)
         SC7->(msUnlock())
      endIf

      (cAlias)->(dbSkip())
   endDo

   (cAlias)->(dbCloseArea())

   fwAlertWarning("Fim do Processo.", "AVISO")

return






