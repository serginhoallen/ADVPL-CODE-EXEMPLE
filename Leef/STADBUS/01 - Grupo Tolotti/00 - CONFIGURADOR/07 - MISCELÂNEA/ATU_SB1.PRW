#INCLUDE "rwmake.ch"

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO2     º Autor ³ AP6 IDE            º Data ³  26/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

/*/{Protheus.doc} ATU_SB1
Codigo gerado pelo AP6 IDE. 
@author Stadtbus
@since 26/01/06 
@version 1.0
/*/User Function ATU_SB1()
   
   Local cCadastro := "Atencao!!!  Atualizacao das Informacoes dos Produtos" 
   Local aSays     := {}
   Local aButtons  := {}
   Local nOpca     := 0
   Local lPerg     := .T.
   AADD(aSays," ")
   AADD(aSays,"  Este programa tem como objetivo atualizar as informacoes do cadastro ")
   AADD(aSays,"  de produtos para o Sistema Microsiga."                                )
   AADD(aSays," ")

   AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg ), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }} )
   AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

   FormBatch( cCadastro, aSays, aButtons )

   If nOpca == 1
      Processa({||Atualiza()},"Atualizando dados ... " )
   endif

   msgalert ("Atualizacao concluida.")
Return


Static Function Atualiza()
   //³ Declaracao de Variaveis
   Private _sQuery := ""
   
   _aAreaQry := GetArea ()
   _sQuery :=""
   _sQuery +=" SELECT SB1.B1_FILIAL, "
   _sQuery +="        SB1.B1_COD, "
   _sQuery +="        SB1.B1_WKANBAM "
   _sQuery +="   FROM "+RETSQLName("SB1")+" SB1 "
   _sQuery +="  WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
   _sQuery +="    AND SB1.D_E_L_E_T_ = ' '"
   
   DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_sB1', .F., .T.)
   
   Do While ! _sB1->(Eof())
      
      //SELECIONA O CADASTRO DE PRODUTOS
      DbSelectArea("SB1")
      DbSetOrder(1)
      if DbSeek(xFilial("SB1")+_sB1->b1_cod)              
         RECLOCK("SB1", .F.)         
         SB1->B1_WKANBAM := "N"                  
         MSUNLOCK()
      endif    
      
      _sB1->(DbSkip())

   EndDo
   _sB1 -> (DbCloseArea ())
   restArea (_aAreaQry)
Return
