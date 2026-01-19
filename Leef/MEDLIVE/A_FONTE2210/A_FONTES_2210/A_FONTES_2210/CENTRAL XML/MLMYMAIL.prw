#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MLMYMAIL
//TODO Descrição auto-gerada.
@author Marcelo Alberto Lauschner
@since 06/06/2019
@version 1.0
@return Nil
@type User Function
/*/
User function MLMYMAIL()
	
	Local	cEmpLog		:= "01"
	Local	cFilLog		:= "0101"
	Local	cUsrLog		:= "spark"
	Local	cPswLog		:= "spark#77"
	Local	cModLog		:= "COM"
	Private lAutoExec	:= .T. 
	Private lSuperUsr	:= .T.
	Private lComprUsr 	:= .T.
	Private lFranqUsr	:= .F.  
	
	
	RpcSetType(3)
	
	//RpcSetEnv - Abertura do ambiente em rotinas automáticas ( [ cRpcEmp ] [ cRpcFil ] [ cEnvUser ] [ cEnvPass ] [ cEnvMod ] [ cFunName ] [ aTables ] [ lShowFinal ] [ lAbend ] [ lOpenSX ] [ lConnect ] ) --> lRet
	
	RPCSetEnv(cEmpLog,cFilLog,cUsrLog,cPswLog ,cModLog/*cEnvMod*/,/*cFunName*/,{"SX2","SX5","SM0","SES","SF8","SF1","SA2","SA1","SB1","SB2"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,.T./*lOpenSX*/)
	
	Sleep(5 * 1000) // Tempo para abertura
	
	// Efetua o recebimento de XMLs	
	U_MYEMAIL({.F./*lConSefMan*/,.T./*lExecAuto*/ })
			
	
Return
