#include 'protheus.ch'
#include 'parmtype.ch'

user function TM200PRD()
	Local _cProd    	:=	AllTrim(PARAMIXB[1]) // produto original
	Local _cDocTMS  	:=	(PARAMIXB[2]) // retorna "2" para cte
	Local _cCdrOri  	:=	(PARAMIXB[3]) // Região origem
	Local _cCdrDes  	:=	(PARAMIXB[4]) // Região Destino
	Local _cCdrCal  	:=	(PARAMIXB[5]) // Região de Calculo
	Local cNewPrd   	:=	_cProd        // Para retornar produto a utilizar
	Local _aDTC 		:=	PARAMIXB[6]   // Recno da DTC
	Local cProdSolid	:=	SuperGetMV('ZZ_PRDSOL',,'')
	Local cTESSolid		:=	SuperGetMV('ZZ_TESSOL',,'')
	Local _aRegraWT		:=	{}
	Local cAliasQry		:=	GetNextAlias() 
	
		BeginSQL Alias cAliasQry
			SELECT 
				DTC.DTC_TIPFRE,
				DTC.DTC_CLIDEV,
				DTC.DTC_LOJDEV,
				DTC.DTC_TIPNFC, 
				DTC.DTC_FILORI
			FROM  
				%TABLE:DTC% DTC
			WHERE
				DTC.%NOTDEL% AND
				DTC.R_E_C_N_O_ = %EXP:_aDTC%
		EndSQL		 	
		
		if AllTrim((cAliasQry)->DTC_FILORI) == '14143'
			// Resgato o TES pela rotina padrão _aRegraWT[1]
			_aRegraWT := tmsregtrib(_cDocTMS,;
									(cAliasQry)->DTC_TIPFRE,;
									"",;
									(cAliasQry)->DTC_CLIDEV,;
									(cAliasQry)->DTC_LOJDEV,;
									_cCdrDes,;
									,;
									_cProd,;
									.f.,;
									_cCdrOri,;
									.f.,;
									(cAliasQry)->DTC_TIPNFC,;
									,)
			if type("_aRegraWT") == 'A' .And. (AllTrim(_aRegraWT[1]) $ cTESSolid) .and. (alltrim(cProdSolid) != '')
				cNewPrd := cProdSolid
			endif
		EndIf  
		(cAliasQry)->(dbCloseArea())
Return cNewPrd	
