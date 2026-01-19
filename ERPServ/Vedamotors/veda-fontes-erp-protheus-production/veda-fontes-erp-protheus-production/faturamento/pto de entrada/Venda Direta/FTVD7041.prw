/*/{Protheus.doc} FTVD7041
    (O ponto de entrada FTVD7041 ocorre antes de chamar a função Lj7VerEst (que valida o saldo em estoque do almoxarifado) 
    e permite ao cliente personalizar dinamicamente o almoxarifado padrão do item de venda, alterando o conteúdo da 
    variável cLocal na inclusão.)
    @type  User Function
    @author Willian Wamser
    @since 28/08/2024
    @version 1.0.0
    @return cLocal, String, novo local
    @see (https://tdn.totvs.com.br/pages/releaseview.action?pageId=6791097)
/*/
User Function FTVD7041()
    Local cLocal   := ParamIxb[1] // Recebe parâmetro contendo almoxarifado
    //Local _aColsDet := ParamIxb[2] // Recebe parâmetro contendo o array aColsDet
    Local lTrocaLoc:=.F.

    lTrocaLoc:=SuperGetMV("LJ7041ATIV",.F.,.F.)

    If(lTrocaLoc)
        cLocal := AllTrim(SuperGetMV("LJ7041LOCA",.F.,cLocal)) //Código do Armazém 
    EndIf

Return cLocal
