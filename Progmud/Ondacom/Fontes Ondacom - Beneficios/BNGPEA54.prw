#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA54        |Autor  | Adilson Silva      |Data | 14/08/2022 ##
##################################################################################
##Desc.       # Cadastro de Fornecedores dos Benefícios                         ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA54()

Private cCadastro := "Cadastro de Fornecedores"
Private cDelFunc  := ".T."

Private aRotina := { { "Pesquisar"    , "AxPesqui"      ,0 , 1 } ,;
                     { "Visualizar"   , "AxVisual"      ,0 , 2 } ,;
                     { "Incluir"      , "AxInclui"      ,0 , 3 } ,;
                     { "Alterar"      , "AxAltera"      ,0 , 4 } ,;
                     { "Excluir"      , "AxDeleta"      ,0 , 5 } }

dbSelectArea( "ZV9" )
dbSetOrder( 1 )

mBrowse( 6,1,22,75,"ZV9" )

Return

/*
##################################################################################
##Programa    # fForBenef       |Autor  | Adilson Silva      |Data | 14/08/2022 ##
##################################################################################
##Desc.       # Lista dos Fornecedores dos Benefícios Configurados Para a       ##
##            # Rotina                                                          ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fForBenef()

Local cNgForn := GETMV("NG_TFORAVU",,"")
Local aTabela := {}
Local cRet    := ""
Local nX

cRet += "001=Sodexo Pass"        + ";"
cRet += "002=Alelo"              + ";"
cRet += "003=VB Servicos"        + ";"
cRet += "004=Ticket Accor"       + ";"
cRet += "005=CBA Cestas Basicas" + ";"
cRet += "006=VR Beneficios"      + ";"
cRet += "007=Flash App"

// Carrega Tabela de Fornecedores Avulsos
If !Empty(cNgForn)
   fCarrTab( @aTabela, cNgForn, dDataBase, .T. )
   For nX := 1 To Len(aTabela)
       cRet += ";" + aTabela[nX,4+1] + "=" + U_fLower(Alltrim(aTabela[nX,5+1]))
   Next nX
EndIf

Return( cRet )    
