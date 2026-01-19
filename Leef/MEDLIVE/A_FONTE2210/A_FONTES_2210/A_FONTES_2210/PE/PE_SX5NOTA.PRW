#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TopConn.ch"
//********************************************
User Function SX5NOTA()  // valida quais series serão apresentadas como opcao
   // LEEF - MACHADO - CH 69011 - 09/11/23
   // --------------------------------
   //Local cFilial  := Paramixb[1]  //Filial
   //Local cTabela  := Paramixb[2]  //Tabela da SX5
   Local cSerie   := Paramixb[3]  //Chave da Tabela na SX5
   Local lRet     := .t.
   //Local cDescri  := Paramixb[4]  //Conteúdo da Chave indicada
   if xFilial("SF2")=='0101' .and. alltrim(cSerie)=='1'
      lRet:=.f.
   endif   
Return lRet
//********************************************
