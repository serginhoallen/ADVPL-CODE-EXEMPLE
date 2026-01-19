#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA55        |Autor  | Adilson Silva      |Data | 16/08/2022 ##
##################################################################################
##Desc.       # Cadastro dos Benefícios                                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA55()

Private cCadastro := "Cadastro dos Benefícios"
Private cDelFunc  := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private aRotina := { { "Pesquisar"             , "AxPesqui"      ,0 , 1 } ,;
                     { "Visualizar"            , "AxVisual"      ,0 , 2 } ,;
                     { "Incluir"               , "AxInclui"      ,0 , 3 } ,;
                     { "Alterar"               , "AxAltera"      ,0 , 4 } ,;
                     { "Excluir"               , "AxDeleta"      ,0 , 5 } ,;
                     { "Vale Transporte <F5>"  , "U_fFiltTp1()"  ,0 , 3 } ,;
                     { "Vale Combustivel <F6>" , "U_fFiltTp2()"  ,0 , 3 } ,;
                     { "Vale Refeicao <F7>"    , "U_fFiltTp3()"  ,0 , 3 } ,;
                     { "Vale Alimentacao <F8>" , "U_fFiltTp4()"  ,0 , 3 } ,;
                     { "Limpar Filtros <F9>"   , "U_fRetFilt()"  ,0 , 3 }  }

SetKey(VK_F5,{ || U_fFiltTp1() })
SetKey(VK_F6,{ || U_fFiltTp2() })
SetKey(VK_F7,{ || U_fFiltTp3() })
SetKey(VK_F8,{ || U_fFiltTp4() })
SetKey(VK_F9,{ || U_fRetFilt() })

dbSelectArea( "ZV7" )
dbSetOrder( 1 )

mBrowse( 6,1,22,75,"ZV7" )

SetKey(VK_F5, { || Nil })
SetKey(VK_F6, { || Nil })
SetKey(VK_F7, { || Nil })
SetKey(VK_F8, { || Nil })
SetKey(VK_F9, { || Nil })

Return

User Function fFiltTp1()
Return( SetMBTopFilter("ZV7","ZV7_TIPO = '1'",,.T.) )

User Function fFiltTp2()
Return( SetMBTopFilter("ZV7","ZV7_TIPO = '2'",,.T.) )

User Function fFiltTp3()
Return( SetMBTopFilter("ZV7","ZV7_TIPO = '3'",,.T.) )

User Function fFiltTp4()
Return( SetMBTopFilter("ZV7","ZV7_TIPO = '4'",,.T.) )

User Function fRetFilt()
Return( SetMBTopFilter("ZV7","",,.T.) )
