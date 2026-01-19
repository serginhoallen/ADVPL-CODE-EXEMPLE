#INCLUDE "TOTVS.CH"
#include "topconn.ch"

/*/{Protheus.doc} MLMDFEBX
//TODO Descrição auto-gerada.
@author Marcelo Alberto Lauschner
@since 06/06/2019
@version 1.0
@return Nil
@type User Function
/*/
User Function MLMDFEBX()

	Local	aVetor		:= {}
	Local	iX,iZ
	Local	cEmpLog		:= "01"
	Local	cFilLog		:= "0101" 
	Local	cUsrLog		:= "spark"
	Local	cPswLog		:= "spark#77"
	Local	cModLog		:= "COM"
	Local	cId_Log		:= "000000"
	RpcSetType(3)
	
	//RpcSetEnv - Abertura do ambiente em rotinas automáticas ( [ cRpcEmp ] [ cRpcFil ] [ cEnvUser ] [ cEnvPass ] [ cEnvMod ] [ cFunName ] [ aTables ] [ lShowFinal ] [ lAbend ] [ lOpenSX ] [ lConnect ] ) --> lRet
	
	RPCSetEnv(cEmpLog,cFilLog,cUsrLog,cPswLog ,cModLog/*cEnvMod*/,/*cFunName*/,{"SX2","SX6","SM0","C00","SX3","SX5","SX7","SF1"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,/*lOpenSX*/)
	Sleep(5 * 1000) // Tempo para abertura

	aRecSM0		:= FWLoadSM0()

	For iZ := 1 To Len(aRecSM0)
		If !Empty(aRecSM0[iZ,SM0_CGC]) .And. aRecSM0[iZ,SM0_USEROK] 
			Aadd(aVetor,{aRecSM0[iZ][SM0_GRPEMP],aRecSM0[iZ][SM0_CODFIL],aRecSM0[iZ,SM0_CGC]})
		Endif
	Next
	
	cId_Log	:= RetCodUsr()

	RpcClearEnv()
	// Efetua o Download de XMLs	
	For iX := 1 To Len(aVetor)
		sfExeBaixa(aVetor[iX,1],aVetor[iX,2],aVetor[iX,3],cId_Log,cUsrLog,cPswLog,cModLog)
	Next iX 
	
	
Return


/*/{Protheus.doc} sfExeBaixa
Função para executar a rotina de Download dos XMLs
@type function
@version 
@author Marcelo Alberto Lauschner
@since 30/08/2020
@param cInEmp, character, param_description
@param cInFil, character, param_description
@param cCgcDest, character, param_description
@param cIdLog, character, param_description
@param cUsrLog, character, param_description
@param cPswLog, character, param_description
@param cModLog, character, param_description
@return return_type, return_description
/*/
Static Function sfExeBaixa(cInEmp,cInFil,cCgcDest,cIdLog,cUsrLog,cPswLog,cModLog)

	Local	cQry
	Local	nCont		:= 0
	Local	cLogInicio	:= Time()
	
	//conout("Empresa/Filial: " + cInEmp + "/" + cInFil + " Cgc: "+cCgcDest)

	RpcSetType(3)
	RPCSetEnv(cInEmp,cInFil,cUsrLog,cPswLog ,cModLog/*cEnvMod*/,/*cFunName*/,{"SX2","SX6","SM0","C00","SX3","SX5","SX7","SF1"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,/*lOpenSX*/)
	Sleep(5 * 1000) // Tempo para abertura
	
	Private	nC00Cont		:= GetNewPar("XM_MDFEC00",0) // 0=Start 1=Existe C00 2=Não Existe C00
	Private lSuperUsr		:= .T. 
	
	If nC00Cont == 0 // 0=Start 1=Existe C00 2=Não Existe C00
		DbSelectArea("SX2")
		DbSetOrder(1)
		If DbSeek("C00")
			nC00Cont		:= 1 // 0=Start 1=Existe C00 2=Não Existe C00
			
			// Executa Job de Sincronização de Notas
			//StartJob("U_XMLMDFE2",GetEnvServer(),.T.,/*cAlias*/, /*nReg*/, /*nOpc*/,/*cMarca*/,/*cInChave*/,.T./*lInAuto*/,/*aInChaves*/,cEmpAnt,cFilAnt,.T./*lSetEnv*/)
			JobMani() 
			
			// Sleep de 1 minutos 
			Sleep(1 * 60 * 1000)
			FwLogMsg('INFO', , 'MLMDFEBX', ProcName(), '', cInEmp, "Manifestação de Destinatário - Baixando XMLs da Empresa/Filial: " + cInEmp + "/" + cInFil   , 0, 0, {})
			//conout("Manifestação de Destinatário  - Baixando XMLs da Empresa/Filial: " + cInEmp + "/" + cInFil )
			U_MLDWNXML()
		Else
			nC00Cont		:= 2 // 0=Start 1=Existe C00 2=Não Existe C00
			FwLogMsg('INFO', , 'MLMDFEBX', ProcName(), '', cInEmp, "Não foi possível executar a Manifestação de Destinatário! Empresa/Filial: " + cInEmp + "/" + cInFil   , 0, 0, {})
		Endif
	ElseIf nC00Cont == 1
		U_MLDWNXML()
		FwLogMsg('INFO', , 'MLMDFEBX', ProcName(), '', cInEmp, "Manifestação de Destinatário - Baixando XMLs da Empresa/Filial: " + cInEmp + "/" + cInFil   , 0, 0, {})
		//conout("Manifestação de Destinatário - Baixando XMLs da Empresa/Filial: " + cInEmp + "/" + cInFil )
	Endif
	
	RpcClearEnv()
	
Return 
