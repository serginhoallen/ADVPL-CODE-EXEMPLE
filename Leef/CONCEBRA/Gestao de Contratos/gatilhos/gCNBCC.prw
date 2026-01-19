/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gCNBCC  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/08	      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Exectuado¦ Na validacao do campo CNB_CC 								  ¦¦¦  
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Gatilho do campo CNB_CC para preencher o grupo de aprovacao¦¦¦
¦¦¦conforme centro de custo da planilha									  ¦¦¦  		  		  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Dominio: CNB_CC														  ¦¦¦
¦¦¦Contra Dominio: CN9_APROV 												  		  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function gCNBCC()
	local lAlcada := .F.
	local gwContra := M->CN9_NUMERO
	local gwRev := M->CN9_REVISA
	local gwGrpAp := ""

	local oModel
	local oView
	local nOperation
	local oCN9Master  
	local oModelCNA 	
	local oModelCNB 	
	local oModelCNZ 		

	oModel		:= FWModelActive()      
	oView		:= FWViewActive()	
	nOperation 	:= oModel:GetOperation()
	oCN9Master  := oModel:GetModel('CN9MASTER')
	oModelCNA 	:= oModel:GetModel("CNADETAIL")	
	oModelCNB 	:= oModel:GetModel("CNBDETAIL")
	oModelCNZ 	:= oModel:GetModel("CNZDETAIL")		

	DbSelectArea("CN1")
	CN1->(DbSetOrder(1))//CN1_FILIAL, CN1_CODIGO, CN1_ESPCTR, R_E_C_N_O_, D_E_L_E_T_

	if CN1->(DbSeek(xFilial("CN1") + M->CN9_TPCTO))
		if (CN1->CN1_CTRAPR == '1')
			lAlcada := .T.
		endif
	endif

	if !EMPTY(M->CNB_CC) .AND. lAlcada
		gwGrpApr := Posicione("CTT",1,xFilial("CTT")+M->CNB_CC,"CTT_GRPAPR")
		oModel:LOADVALUE("CN9MASTER","CN9_APROV",gwGrpApr )                                            
	endif

return .T.