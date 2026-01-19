#include "protheus.ch"

User Function A680WMSO()
************************
/*
Local _cProduto   := PARAMIXB[1]
Local _cOp        := PARAMIXB[2]
Local _cIdMov     := PARAMIXB[3]
*/
Local _aRet       := {}


AAdd( _aRet, PadR('003'   ,TamSX3('DB_SERVIC' )[1]) )   //
AAdd( _aRet, PadR('BOXENTRADAPA',TamSX3('DB_LOCALIZ')[1]) ) //
AAdd( _aRet, PadR('000003',TamSX3('DB_ESTFIS' )[1]) ) //


Return(_aRet)
