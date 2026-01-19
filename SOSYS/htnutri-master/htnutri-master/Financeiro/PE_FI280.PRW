//{HT} ================================================================================
//{HT} 000006 = USER FUNCTION FA280()
//{HT} 000024 = User Function F080BENEF()
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
USER FUNCTION FA280()
   //=====================================================//
   //NOMEAR: PE_FI280.PRW
   //NOMEFU: FA280()
   //INICIO: 00/00/00
   //APL001: GRAVACAO DO JUROS PARA SAFRA ANTERIOR
   // GRAVACAO - FATURAS A RECEBER Executado durante a gravação dos dados
   // da fatura no SE1.  Utilizado para gravação de dados complementares.
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   u_ponto("FA280")
   RecLock("SE1")
   SE1->E1_PORCJUR := 0.0453
Return()
User Function F080BENEF()
   //=====================================================//
   //NOMEAR: PE_FI280.PRW
   //NOMEFU: F080BENEF
   //INICIO: 30/05/2016
   //APL001: Atribui razao social (A2_NOME) como beneficiario  (padrão é A2_NREDUZ) do cheque
   //CHM001: ao popular dados do favorecido na confecção do cheque.
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cBeneficiario := Padr(SA2->A2_NOME,TamSx3("EF_BENEF")[1])
   // pedido por jonathan 30/05/16
   u_ponto("F080BENEF")
Return cBeneficiario
