/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ GetHSRZ  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/06/21	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao utilizada nos LPS de contabilizacao da folha, para   ¦¦¦ 
¦¦¦levar as verbas no historico								  			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LPS		 ¦A01-A08,A10,A11,A13-A19,A21,A22-A40,A42-A46,B02-B30,B31-B40,¦¦¦
¦¦¦C01-C043,T52															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User function GetHSRZ
	local gwHist := ""
	if MV_PAR06 == 2 //Contabiliza por matricula 
		gwHist := alltrim(SRA->RA_MAT)+" \ "+ALLTRIM(SRA->RA_NOME)+" \ VLR \"+ alltrim(SRV->RV_COD)+ alltrim(SRV->RV_DESC) + " CFE FL"
	elseif MV_PAR06 == 1 //Contabiliza por centro de Custo
		gwHist := alltrim(SRZ->RZ_CC)+" \ VLR \ " +alltrim(SRV->RV_COD)+ alltrim(SRV->RV_DESC) + " CFE FL"
	endif
return gwHist