#include "TOTVS.CH"   
#include "Fileio.ch"   
#INCLUDE "topconn.ch"   

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVb533  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/17	  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte chamado na formula UFOR0013, para calculo da verba 	  ¦¦¦
¦¦¦533 – PGBL-PPRIV SANTANDER									  		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fVb533
	local gwPeriodo
	local gwFilial
	local gwMat
	local gwSalAtu

	if lDissidio
		gwPeriodo := cPeriodo
		gwFilial := SRA->RA_FILIAL 
		gwMat :=  SRA->RA_MAT
		gwSalAtu := U_gwSalAtu(gwFilial,gwMat,gwPeriodo)

		FGERAVERBA("533",(gwSalAtu*SRA->RA_PPPFUNC)/100)
	else
		FGERAVERBA("533",(SRA->RA_SALARIO*SRA->RA_PPPFUNC)/100)
	endif
return

