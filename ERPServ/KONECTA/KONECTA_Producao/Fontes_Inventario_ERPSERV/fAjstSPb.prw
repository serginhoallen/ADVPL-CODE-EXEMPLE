#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"  

User Function fAjstSPb()    
                 
Local cUpd__	:= ""
Local cVrb__	:= ""

If MsgYesNo("Confirma a execucao do Ajuste da quantidade de HE ?")	

	Aviso( "Atencao", "Realizar backup integral da tabela SPB - Resultados !", { "OK" } )  


	If cEmpAnt == "01"
		cVrb__	:= "379"
	Else
		cVrb__	:= "379"
	EndIf                     
	
	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_HORAS = (PB_HORAS * 2), PB_PD = '" + cVrb__ + "' WHERE PB_PD IN '152' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)
	
	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_HORAS = (PB_HORAS * 2) WHERE PB_PD = '214' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)                                                                                                        
		
	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_HORAS = (PB_HORAS * 2) WHERE PB_PD = '137' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)                                                                                                     
	
	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '244' WHERE PB_PD = '214' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)
	
	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '574' WHERE PB_PD = '137' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)

	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '650', PB_HORAS = (PB_HORAS * 2) WHERE PB_PD = '243' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)

	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '649', PB_HORAS = (PB_HORAS * 2) WHERE PB_PD = '299' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)

	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '379', PB_HORAS = (PB_HORAS * 2) WHERE PB_PD = '384' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)

EndIf

Return
