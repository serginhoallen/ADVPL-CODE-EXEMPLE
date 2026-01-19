/*/{Protheus.doc} VED494
(Fonte desenvolvido para alimentar o campo C2_LOCAL da tabela SC2 com o armazém definido no parâmetro VDMT681ALM.
Fonte usado no gatilho do campo C2_PRODUTO.)
@type user function
@author Willian Wamser
@since 04/09/2024
@version 1.0.0
@return cArmazem, string, código do armazém
/*/
User Function VED494(cProduto)

    Local aProduto:={}
    Local lAtivo:=SUPERGETMV("VDMT681ATI",.F.,.F.) 
    Local cArmazem:=""
    Local cArmParame:=""
    
    aProduto:=U_ConsuSB1(cProduto)
    cArmParame:=AllTrim(SuperGetMV("VDMT681ALM",.F.,AllTrim(aProduto[1][8])))
        
    cArmazem:=AllTrim(aProduto[1][8]) //Armazem padrao
    If(lAtivo)
        If(Len(aProduto)>0)
            If(aProduto[1][4]=="PA" .and. aProduto[1][7]=="2") //Produto PA e Ativo
                If(cArmParame<>'' .and. !Empty(cArmParame))
                    cArmazem:=cArmParame
                EndIf
            EndIf
        EndIf
    EndIf

Return cArmazem
