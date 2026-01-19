#include 'protheus.ch'
#include 'parmtype.ch'


//Chama em sequencia os relatórios necessários

user function DWRFAT03()

Do Case
Case FwCodEmp() == '01' //Diwibom
   U_KFAT102()

   U_ML_650()

   U_ML_550()
Case FwCodEmp() == '03' //WB Congelados
   U_KFAT102W()

   U_ML_650()

   U_ML_550()   
EndCase
	
return
