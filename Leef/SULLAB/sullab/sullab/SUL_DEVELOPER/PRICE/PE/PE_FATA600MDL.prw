#Include 'Protheus.ch'
#include "FwMVCDef.ch"   

User Function FATA600MDL()
    Local _oModel as Object
    _oModel:= ParamIXB[1] 
     
 	If	!IsIncallStack("CRMA730") .AND. ValType(_oModel) == "O" .AND. _oModel:GetID() == "FATA600"   
	
	_oModel:AddCalc('CALC' /*cId*/,;
               		'ADYMASTER' /*cOwner*/,;
               		"ADZPRODUTO" /*cIdForm*/,;
               		"ADZ_TARGET" /*cIdField*/,;
               		"ADZ__TOTPRI" /*cIdCalc*/,;
                    "FORMULA" /*cOperation*/,;
               		{||.T.} /*bCondition*/,;
               		/*bInitValue*/,;
               		'Target' /*cTitle*/,;
               		{|_oModel| u_GetValTarget(_oModel) } /*bFormula*/,;
               		TAMSX3("ADZ_TARGET")[1] /*nTamanho*/,;
               		TAMSX3("ADZ_TARGET")[2] /*nDecimal*/)

	_oModel:AddCalc('CALC' /*cId*/,;
               		'ADYMASTER' /*cOwner*/,;
               		"ADZPRODUTO" /*cIdForm*/,;
               		"ADZ_TOTIMP" /*cIdField*/,;
               		"ADZ__TOTIMP" /*cIdCalc*/,;
                    "FORMULA" /*cOperation*/,;
               		{||.T.} /*bCondition*/,;
               		/*bInitValue*/,;
               		'Total c/ Impostos' /*cTitle*/,;
               		{|_oModel,nTotal,xValor,lSum| U_GetValImp(_oModel,nTotal,xValor,lSum,'ADZPRODUTO','ADZ__TOTIMP') },;
               		TAMSX3("ADZ_TARGET")[1] /*nTamanho*/,;
               		TAMSX3("ADZ_TARGET")[2] /*nDecimal*/)
	
	EndIf
Return