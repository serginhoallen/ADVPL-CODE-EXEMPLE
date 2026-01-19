#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA56        |Autor  | Adilson Silva      |Data | 10/04/2024 ##
##################################################################################
##Desc.       # Cadastro de Locais de Entrega                                   ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA56()

 Private cCadastro := "Locais de Entrega de Benefícios"
 Private cDelFunc  := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

 Private aRotina := { { "Pesquisar"    , "AxPesqui"      ,0 , 1 } ,;
                      { "Visualizar"   , "AxVisual"      ,0 , 2 } ,;
                      { "Incluir"      , "AxInclui"      ,0 , 3 } ,;
                      { "Alterar"      , "AxAltera"      ,0 , 4 } ,;
                      { "Excluir"      , "AxDeleta"      ,0 , 5 } }

 dbSelectArea( "ZVD" )
 dbSetOrder( 1 )

 mBrowse( 6,1,22,75,"ZVD" )

Return
