//{HT} ================================================================================
//{HT} 000005 = USER FUNCTION HTCODFOR()
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
USER FUNCTION HTCODFOR()
   //=====================================================//
   //NOMEAR: SA2.PRW
   //NOMEFU: HTCODFOR
   //INICIO:
   //APL001: Gera o próximo número (A2_COD) de cadastro de acordo com o tipo de fornecedor.
   //CHM001: gatilho em A2_TPFORNE
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cRetorno := " "
   Local cArea    := GetArea()
   If Empty(M->A2_TPFORNE)
      MsgStop("Falta informar o tipo de Fornecedor !")
   ELSEIF Altera
      // não faz nda nas alterações.
      cRetorno:=Sa2->a2_cod
   Else
      cRetorno:=M->A2_TPFORNE+'00001'
      cQuery:=" SELECT MAX(A2_COD) AS MAXIMO "
      cQuery+=" FROM "+RetSqlName('SA2')
      cQuery+=" WHERE A2_FILIAL = '"+xFilial('SA2') +"'"
      cQuery+=" AND A2_COD LIKE '"+M->A2_TPFORNE+"%'"
      CqUERY+=" AND A2_TPFORNE<>' '"
      cQuery+=" AND D_E_L_E_T_ =' '"
      cQuery+=" AND A2_LOJA<>'00'"
      cQuery:=changequery(cquery)
      DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PROX",.F.,.T.)
      if !Prox->(eof()) // se nao estiver vazio, procura sequencial
         nMax :=  Val(SubStr( PROX->MAXIMO ,2,5) ) + 1
         cRetorno:= Substr(cRetorno,1,1)+StrZero(nMax,5)
      End If
      Prox->(DbCloseArea())
   EndIf
   RestArea(cArea)
Return(cRetorno)
//***************************************************
