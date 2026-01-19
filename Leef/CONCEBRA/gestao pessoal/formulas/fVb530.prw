#include "TOTVS.CH"   
#include "Fileio.ch"   
#INCLUDE "topconn.ch"   

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVb530  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/17	  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte chamado na formula UFOR0010, para calculo da verba 	  ¦¦¦
¦¦¦530 – VGBL-P SANTANDER VOL								  		  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fVb530
	local gwPeriodo
	local gwFilial
	local gwMat
	local gwSalAtu

	if lDissidio
		gwPeriodo := cPeriodo
		gwFilial := SRA->RA_FILIAL 
		gwMat :=  SRA->RA_MAT
		gwSalAtu := U_gwSalAtu(gwFilial,gwMat,gwPeriodo)

		FGERAVERBA("530",(gwSalAtu*SRA->RA_PPVFUNC)/100)
	else
		FGERAVERBA("530",(SRA->RA_SALARIO*SRA->RA_PPVFUNC)/100)
	endif
return

