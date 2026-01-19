#include "TOTVS.CH"   
#include "Fileio.ch"   
#INCLUDE "topconn.ch" 

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gwSalAtu  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para retornar o salario do funcionario para o periodo ¦¦¦
¦¦¦informado										  					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function gwSalAtu(gwFilial,gwMat,gwPeriodo)
	local gwSalAtu := 0
	local aArea := getArea()
	local cQuery := ""
	Local cEol := chr(13)+chr(10)

	cQuery := "SELECT TOP 1 *"+ cEol
	cQuery += "FROM " +RetSqlName("SR3")+ " SR3" + cEol
	cQuery += "WHERE SR3.D_E_L_E_T_ <> '*'" + cEol
	cQuery += "AND SR3.R3_FILIAL = '"+gwFilial+"' AND SR3.R3_MAT = '"+gwMat+"'" + cEol
	cQuery += "AND SUBSTRING(SR3.R3_DATA,1,6) <= '"+gwPeriodo+"'" + cEol
	cQuery += "ORDER BY SR3.R3_DATA DESC" + cEol

	MemoWrite("C:\temp\gwSalAtu.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSR3") > 0
		XSR3->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSR3" 
	//TcSetField("XSR3","R3_VALOR","N",8,0)

	if !XSR3->(eof())
		gwSalAtu := XSR3->R3_VALOR 
	endif

	if gwSalAtu == 0
		DbSelectArea("SRA")
		SRA->(DbSetOrder(1))//RA_FILIAL, RA_MAT, R_E_C_N_O_, D_E_L_E_T_
		SRA->(DbGoTop())

		if SRA->(DbSeek(gwFilial+gwMat))
			gwSalAtu := SRA->RA_SALARIO
		endif
	endif

	restArea(aArea)
return gwSalAtu