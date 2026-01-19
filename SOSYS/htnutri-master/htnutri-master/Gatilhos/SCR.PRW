//{HT} ================================================================================
//{HT} 000015 = USER FUNCTION PosiSa2()
//{HT} ================================================================================
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ POSICIONESA2 º Autor ³ Valdir Pereira º Data ³  18/09/09   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³ Posicione para trazer o nome do fornecedor na tela de      º±±
//±±                 Liberação de Pedidos de Compra                         ¹±±
//±±º                                                                       º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
USER FUNCTION PosiSa2()
   //=====================================================//
   //NOMEAR: SCR.PRW
   //NOMEFU: POSISA2()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // CAMPO VIRTUAL CR_NOMEFOR
   IF SCR->CR_TIPO=="CP"
      DBSELECTAREA("SC3")
      DBSETORDER(1)
      DBSEEK(XFILIAL("SC3")+LEFT(SCR->CR_NUM,6))
      DBSELECTAREA("SA2")
      DBSETORDER(1)
      DBSEEK(XFILIAL("SA2")+SC3->C3_FORNECE)
   ELSE
      DBSELECTAREA("SC7")
      DBSETORDER(10)  // FILIAL+STR(TIPO)+NUM
      DBSEEK(XFILIAL("SC7")+IF(SCR->CR_TIPO=="AE","2","1")+LEFT(SCR->CR_NUM,6))
      DBSELECTAREA("SA2")
      DBSETORDER(1)
      DBSEEK(XFILIAL("SA2")+SC7->C7_FORNECE)
   ENDIF
   DBSELECTAREA("SCR")
RETURN SA2->A2_NOME
