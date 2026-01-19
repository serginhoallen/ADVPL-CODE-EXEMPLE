#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA57        |Autor  | Adilson Silva      |Data | 02/05/2024 ##
##################################################################################
##Desc.       # Histórico dos Pedidos Efetuados                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA57()

 Private cCadastro := "Histórico dos Pedidos"
 Private cDelFunc  := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

 Private aRotina := { { "Pesquisar"    , "AxPesqui"      ,0 , 1 } ,;
                      { "Visualizar"   , "AxVisual"      ,0 , 2 } ,;
                      { "Incluir"      , "AxInclui"      ,0 , 3 } ,;
                      { "Alterar"      , "AxAltera"      ,0 , 4 } ,;
                      { "Excluir"      , "AxDeleta"      ,0 , 5 } }

 dbSelectArea( "ZVC" )
 dbSetOrder( 1 )

 mBrowse( 6,1,22,75,"ZVC" )

Return
