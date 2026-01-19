#include 'protheus.ch'
#include 'parmtype.ch'



User function DWRFAT07()

Do Case
Case FwCodEmp() == '01' //Diwibom
   U_KEST002()
Case FwCodEmp() == '03' //WB Congelados
   U_WBREST01() 
EndCase
	
return
