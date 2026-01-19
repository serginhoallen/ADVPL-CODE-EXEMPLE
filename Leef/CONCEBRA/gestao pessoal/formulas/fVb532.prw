#include "TOTVS.CH"   
#include "Fileio.ch"   
#INCLUDE "topconn.ch"   

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVb532  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/17	  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte chamado na formula UFOR0012, para calculo da verba 	  ¦¦¦
¦¦¦532 – PGBL-P SANTANDER VOL									  		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fVb532
	local gwPeriodo
	local gwFilial
	local gwMat
	local gwSalAtu

	if lDissidio
		gwPeriodo := cPeriodo
		gwFilial := SRA->RA_FILIAL 
		gwMat :=  SRA->RA_MAT
		gwSalAtu := U_gwSalAtu(gwFilial,gwMat,gwPeriodo)

		FGERAVERBA("532",(gwSalAtu*SRA->RA_PPVFUNC)/100)
	else
		FGERAVERBA("532",(SRA->RA_SALARIO*SRA->RA_PPVFUNC)/100)
	endif
return

