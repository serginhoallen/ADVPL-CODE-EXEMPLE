#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA58        |Autor  | Adilson Silva      |Data | 13/08/2025 ##
##################################################################################
##Desc.       # Regras de Cálculo dos Benefícios Por Sindicato                  ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA58()

Private cCadastro := "Regras de Benefícios por Sindicato"
Private cDelFunc  := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private aRotina := { { "Pesquisar"    , "AxPesqui"      ,0 , 1 } ,;
                     { "Visualizar"   , "AxVisual"      ,0 , 2 } ,;
                     { "Incluir"      , "AxInclui"      ,0 , 3 } ,;
                     { "Alterar"      , "AxAltera"      ,0 , 4 } ,;
                     { "Excluir"      , "AxDeleta"      ,0 , 5 } }

dbSelectArea( "ZV8" )
dbSetOrder( 1 )

mBrowse( 6,1,22,75,"ZV8" )

Return
