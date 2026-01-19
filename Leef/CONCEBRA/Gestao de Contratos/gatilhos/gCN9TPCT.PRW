/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gCN9TPCT  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/12	  	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Gatilho do campo CN9_TPCTO para gatilhar o grupo de        ¦¦¦
¦¦¦aprovação e se necessario limpar o campo conforme o tipo de contrato.  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Dominio: CN9_TPCTO													  ¦¦¦
¦¦¦Contra Dominio: CN9_APROV 											  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function gCN9TPCT()
	local oModel
	local oView
	local nOperation
	local oCN9Master  
	local oModelCNA 	
	local oModelCNB 	
	local oModelCNZ 
	local gwAprov := ""
	local aArea := getArea()
	
	oModel		:= FWModelActive()      
	oView		:= FWViewActive()	
	nOperation 	:= oModel:GetOperation()
	oCN9Master  := oModel:GetModel('CN9MASTER')
	oModelCNA 	:= oModel:GetModel("CNADETAIL")	
	oModelCNB 	:= oModel:GetModel("CNBDETAIL")
	oModelCNZ 	:= oModel:GetModel("CNZDETAIL")		

	DbSelectArea("CN1")
	CN1->(DbSetOrder())//CN1_FILIAL, CN1_CODIGO, CN1_ESPCTR, R_E_C_N_O_, D_E_L_E_T_
	
	if CN1->(DbSeek(xFilial("CN1")+ oCN9Master:GetValue("CN9_TPCTO")))
		if (CN1->CN1_CTRAPR == '1')
			gwAprov := CN1->CN1_GRPSIT
		endif
	endif
	restArea(aArea)
return gwAprov