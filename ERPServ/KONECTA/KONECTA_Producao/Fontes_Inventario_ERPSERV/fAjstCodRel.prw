#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"  

User Function fAjstCodRel()    
                 
Local cUpd__	:= ""
Local cCodRel_	:= "010" 

If MsgYesNo("Confirma a execucao do ajuste do codigo do relogio ?")	

	cUpd__	:= ""
	cUpd__	+= "UPDATE " + RETSQLNAME("SP8") 
	cUpd__	+= " SET P8_TIPOREG = 'I', "
	cUpd__	+= " P8_MOTIVRG = 'INCLUSAO MANUAL'
	cUpd__	+= " WHERE 1 = 1 "
	cUpd__	+= " AND P8_TIPOREG <> 'I' "
	cUpd__	+= " AND P8_TPMCREP = ' ' "
	cUpd__	+= " AND P8_RELOGIO = '" + cCodRel_ + "' "
	cUpd__	+= " AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)
	
EndIf

Return
