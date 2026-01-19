USER FUNCTION VED390()

    Local cPerg	:= 'VED390'
        
    fAjusSX1(cPerg)
    If(Pergunte(cPerg,.T.))
        If(MV_PAR01 = 1)
            fModelo()
        ElseIf(MV_PAR01 = 2)
            fProduto()
        EndIf
    EndIf
RETURN NIL 

Static Function fModelo()
    PRIVATE cAlias   := 'Z03'
    PRIVATE cCadastro := "Produtos por modelo"

    PRIVATE aRotina     := {{"Pesquisar" , "AxPesqui"   , 0, 1 },;
                            {"Visualizar", "U_VED391"   , 0, 2 },;
                            {"Incluir"   , "U_VED391"   , 0, 3 },;
                            {"Alterar"   , "U_VED391"   , 0, 4 },;
                            {"Excluir"   , "U_VED391"   , 0, 5 }}
    
    dbSelectArea("Z03")
    dbSetOrder(1)
    
    mBrowse( ,,,,"Z03",,,,,,/*aCores*/,,,,,,,,)
Return

Static Function fProduto()

    Local cExprFilTop:=""

    PRIVATE cAlias   := 'SB1'
    PRIVATE cCadastro := "Modelos por produto"
    PRIVATE aRotina     := {{"Pesquisar" , "AxPesqui"   , 0, 1 },;
                            {"Visualizar", "U_VED392"   , 0, 2 },;
                            {"Incluir"   , "U_VED392"   , 0, 3 },;
                            {"Alterar"   , "U_VED392"   , 0, 4 }}
                            //{"Excluir"   , "U_VED392"   , 0, 5 }}
    
    dbSelectArea("SB1")
    dbSetOrder(1)
    
    cExprFilTop+=" B1_TIPO IN ('PA','ME') AND B1_MSBLQL<>'1' "

    mBrowse(,,,,"SB1",,,,,,/*aCores*/,,,,,,,,cExprFilTop)
Return

Static function fAjusSX1(cPerg)
    *******************************
    Local aArea := GetArea()

    U_xPutSx1(cPerg,"01","Por: ","","","mv_ch1","N",1,0,1,"C","","","","","mv_par01","Modelo","","","","Produto","","","","","","","","","","","",{"Sim"},{"Nao"})

    RestArea(aArea)

Return
