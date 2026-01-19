#include "TOTVS.CH"   
#include "Fileio.ch"   
#INCLUDE "topconn.ch"   

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVb531  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/17	  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte chamado na formula UFOR0011, para calculo da verba 	  ¦¦¦
¦¦¦531 – VGBL-PPRIV.SANTANDER									  		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fVb531
	local gwPeriodo
	local gwFilial
	local gwMat
	local gwSalAtu

	if lDissidio
		gwPeriodo := cPeriodo
		gwFilial := SRA->RA_FILIAL 
		gwMat :=  SRA->RA_MAT
		gwSalAtu := U_gwSalAtu(gwFilial,gwMat,gwPeriodo)

		FGERAVERBA("531",(gwSalAtu*SRA->RA_PPPFUNC)/100)
	else
		FGERAVERBA("531",(SRA->RA_SALARIO*SRA->RA_PPPFUNC)/100)
	endif
return

