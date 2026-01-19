#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA51        |Autor  | Adilson Silva      |Data | 12/08/2022 ##
##################################################################################
##Desc.       # Cadastro de Escalas dos Benefícios                              ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA51()

 Private cCadastro := "Cadastro de Escalas"
 Private cDelFunc  := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

 Private aRotina := { { "Pesquisar"    , "AxPesqui"      ,0 , 1 } ,;
                      { "Visualizar"   , "AxVisual"      ,0 , 2 } ,;
                      { "Incluir"      , "AxInclui"      ,0 , 3 } ,;
                      { "Alterar"      , "AxAltera"      ,0 , 4 } ,;
                      { "Excluir"      , "AxDeleta"      ,0 , 5 } }

 dbSelectArea( "ZV3" )
 dbSetOrder( 1 )

 mBrowse( 6,1,22,75,"ZV3" )

Return
