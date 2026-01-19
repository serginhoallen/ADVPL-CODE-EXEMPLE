//{HT} ================================================================================
//{HT} 000006 = User Function MA125BUT()
//{HT} 000022 = User Function MT125F(cFilNum)
//{HT} ================================================================================
#include "rwmake.ch"
User Function MA125BUT()
   //=====================================================//
   //NOMEAR: PE_MA125BUT.PRW
   //NOMEFU: MA125BUT
   //INICIO: 11/05/09
   //APL001: Inclui Botoes na Barra de Ferramentas do Contrato de Parceria
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local _aMyBtn := {}
   u_ponto("MA125BUT")
   Aadd(_aMyBtn,{"S4WB005N",{|| U_HELA140() },OemToAnsi("Índices Correções")})
Return( _aMyBtn )
User Function MT125F(cFilNum)
   //=====================================================//
   //NOMEAR: PE_MT125F.PRW
   //NOMEFU: MT125F
   //INICIO: 01/07/09
   //APL001: Apos a Inclusao do Contrato, faz o rateio da quantidade, nos produtos di fumo que estao na tabela de preco.
   //CHM001: Ponto de Entrada executado após a geração do arquivo de controle de alcadas SCR
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nQtdEst  := 0
   Local NumCtr := sc3->c3_filial+sc3->c3_num
   u_ponto("MT125F")
   If !Inclui
      Return
   EndIf
   DbSelectArea("SC3")
   dbsetorder(1)
   dbseek(NumCtr)
   do while !eof() .and. numctr==sc3->c3_filial+sc3->c3_num
      RecLock("SC3",.F.)
      sc3->c3_conapro :="L"   // libera
      MsUnlock()
      dbskip()
   enddo
   dbseek(NumCtr)
   dbselectarea("SCR")
   dbsetorder(1)  // filia+tipo+num
   alvo:=xfilial("SCR")+"CP"+sc3->c3_num
   dbseek(alvo)
   do while !eof() .and. alvo==scr->cr_filial+scr->cr_tipo+scr->cr_num
      reclock("SCR",.f.)
      delete
      msunlock()
      dbskip()
   enddo
   DbSelectArea("SC3")
Return
