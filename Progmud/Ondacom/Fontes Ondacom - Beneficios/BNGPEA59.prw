#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA59        |Autor  | Adilson Silva      |Data | 13/08/2025 ##
##################################################################################
##Desc.       # Controle dos Dias de Cálculo dos Benefícios                     ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA59()

Private cCadastro := "Dias de Cálculo dos Benefícios"
Private cDelFunc  := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private aRotina := { { "Pesquisar"    , "AxPesqui"      ,0 , 1 } ,;
                     { "Visualizar"   , "AxVisual"      ,0 , 2 } ,;
                     { "Incluir"      , "AxInclui"      ,0 , 3 } ,;
                     { "Alterar"      , "AxAltera"      ,0 , 4 } ,;
                     { "Excluir"      , "AxDeleta"      ,0 , 5 } }

dbSelectArea( "ZVE" )
dbSetOrder( 1 )

mBrowse( 6,1,22,75,"ZVE" )

Return
