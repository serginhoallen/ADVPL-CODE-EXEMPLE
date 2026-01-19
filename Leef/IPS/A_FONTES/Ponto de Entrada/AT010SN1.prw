#INCLUDE "PROTHEUS.CH"
User Function AT010SN1() 
Local aCposSN1 := paramixb [1] 
AAdd(aCposSN1,"N1_VLAQUIS")
AAdd(aCposSN1,"N1_CALCPIS")
AAdd(aCposSN1,"N1_MESCPIS")
AAdd(aCposSN1,"N1_DETPATR")
AAdd(aCposSN1,"N1_UTIPATR") 
AAdd(aCposSN1,"N1_ORIGCRD")
AAdd(aCposSN1,"N1_CSTPIS") 
AAdd(aCposSN1,"N1_ALIQPIS") 
AAdd(aCposSN1,"N1_CSTCOFI") 
AAdd(aCposSN1,"N1_ALIQCOF") 
AAdd(aCposSN1,"N1_CODBCC") 
//Alert ("Segue os campos habilitado para atualização: N1_VLAQUIS, N1_CALCPIS, N1_MESCPIS, N1_DETPATR, N1_UTIPATR") 
Return aCposSN1
