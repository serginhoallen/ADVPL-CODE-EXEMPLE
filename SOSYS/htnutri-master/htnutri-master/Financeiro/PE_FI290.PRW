//{HT} ================================================================================
//{HT} 000005 = User Function FA290
//{HT} 000025 = USER FUNCTION F376GRV
//{HT} ================================================================================
User Function FA290
   //=====================================================//
   //NOMEAR: PE_FA290.PRW
   //NOMEFU: FA290
   //INICIO: 00/00/00
   //APL001: GRAVACAO - FATURAS A PAGAR
   //CHM001: Executado durante a gravação dos dados da fatura no SE2 e antes da contabilização
   //DEP001: 
   //PAR001: 
   //ALT001: 28/02/18 apos atualização ponteiro passou a ficar no ultimo titulo utilizado na fatura. utilizei as variaveis pra reposicionar e fzaer a liberação.
   //=====================================================//
   u_ponto("FA290")     
   dbselectarea("SE2")
   dbsetorder(6) // FILIAL+FORNECE+LOJA+PREFIXO+NUM
   DBSEEK(xFilial("SE2")+cFornP+cLojaP+cPrefix+cFatura)
   if found()
	   RecLock("SE2",.F.)
	   SE2->E2_DATALIB := dDataBase
	   SE2->E2_USUALIB := "Fat.De Liberados"
	   SE2->E2_DATAINC := DATE()// utilizado para relatorio por data de digitação ( 25/09/12 )
   	// ver tambem Mt100agr, mt116agr, F050INC, FA290 - machado
	   MsUnlock()
	else 
		alert("Não foi possivel liberar a fatura automaticamente !")
	endif   
Return
USER FUNCTION F376GRV
   //=====================================================//
   //NOMEAR: PE_FA280.PRW
   //NOMEFU: F376GRV
   //INICIO: 20/12/13
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   u_ponto("F376GRV")
   ALERT("F376GRV")
   RecLock("SE2",.F.)
   SE2->E2_DATAINC := DATE()// utilizado para relatorio por data de digitação ( 25/09/12 )
   // ver tambem Mt100agr, mt116agr, F050INC, FA290 - machado
   msunlock()
Return()
