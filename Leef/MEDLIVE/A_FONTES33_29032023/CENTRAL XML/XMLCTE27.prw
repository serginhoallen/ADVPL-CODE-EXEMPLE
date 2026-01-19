
/*/{Protheus.doc} U_XMLCTE27
Ponto de Entrada para Alterar Condição de Pagamento e Natureza para lançametno de notas
@type function
@version
@author Marcelo Alberto Lauschner
@since 02/10/2020
@return return_type, return_description
/*/
Function U_XMLCTE27(cInTipoBox,cInCond,cInNatFin)
    //cTipoBox,@cCondicao,@cNatFin}
    
    If cInTipoBox $ "D"
    
    ElseIf cInTipoBox $ "N"
    
    ElseIf cInTipoBox $ "T"
        cInNatFin   := "24108" 
        cInCond     := "600"
    Endif

Return
