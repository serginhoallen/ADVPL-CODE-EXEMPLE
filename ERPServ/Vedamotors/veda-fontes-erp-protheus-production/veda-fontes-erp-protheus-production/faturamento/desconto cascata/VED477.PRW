/*/{Protheus.doc} User Function VED477
    (Função utilizada para calcular a cascata de desconto.)
    @type  Function
    @author Willian Wamser
    @since 28/07/2022
    @version 1.cfg
    @param nDesc1, Numérico, Perc. Desconto 1
    @param nDesc2, Numérico, Perc. Desconto 2
    @param nDesc3, Numérico, Perc. Desconto 3
    @param nDesc4, Numérico, Perc. Desconto 4
    @param nDesc5, Numérico, Perc. Desconto 5
    @param nDesc6, Numérico, Perc. Desconto 6
    @return nRetorno, Numérico, Valor total da cascata de desconto
    
    /*/
User Function VED477(nDesc1,nDesc2,nDesc3,nDesc4,nDesc5,nDesc6)
    
    Local nRetorno:=0

    nRetorno:=(1-(1-(nDesc1/100))*(1-(nDesc2)/100)*(1-(nDesc3/100))*(1-(nDesc4/100))*(1-(nDesc5/100))*(1-(nDesc6/100)))*100

Return nRetorno
