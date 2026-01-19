/*/{Protheus.doc} User Function MTC050MNU
    (O ponto de entrada MTC050MNU insere novas opções no array aRotina em Consulta de Produtos.
    LOCALIZAÇÃO: Função MenuDefEM QUE PONTO: Após a definição do array aRotina com os itens de menu. 
    Programa Fonte MATC050.PRW)
    @type  Function
    @author Willian Wamser
    @since 18/05/2023
    @version 1.0.0
    @return aRotina, Array, Array com a nova rotina do menu.
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=6085811)
/*/

User Function MTC050MNU()

    Aadd(aRotina,{'Loc. Físicos *','U_tlLocFis(SB1->B1_COD)',0,2,0,NIL})

Return aRotina
