/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gCN1CTRFIX  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/12	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Gatilho do campo CN1_CTRFIX para escolher se o contrato    ¦¦¦
¦¦¦controla alçada.												  		  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Dominio: CN1_CTRFIX														  ¦¦¦
¦¦¦Contra Dominio: CN1_CTRAPR 												  		  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User Function gCN1CTRFIX()
	local nCtrApr := 1
	local oModel
	local oView
	local nOperation
	local oCN1Master
	
	oModel		:= FWModelActive()      
	oView		:= FWViewActive()	
	nOperation 	:= oModel:GetOperation()
	oCN1Master  := oModel:GetModel('CN1MASTER')
	
	if(M->CN1_CTRFIX == '1')
		nCtrApr := '1'	
		oCN1Master:LOADVALUE("CN1_CTRAPR",nCtrApr )
		oCN1Master:LOADVALUE("CN1_GRPSIT",'000001' )    
	else
		nCtrApr := '2'
		oCN1Master:LOADVALUE("CN1_CTRAPR",nCtrApr )
		oCN1Master:LOADVALUE("CN1_GRPSIT",'' )   
	endif
	
return .T.                                                                                                               