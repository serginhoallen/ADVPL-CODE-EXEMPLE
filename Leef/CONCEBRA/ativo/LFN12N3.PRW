#include "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

// usar no valid do campo no dicionário 
// iif(Findfunction("U_N12N3"),U_N12N3(),.T.)

user function N12N3
Local oModel := FWModelActive()
Local oAux   := oModel:GetModel( 'SN3DETAIL' )
M->N3_CHAPA:=M->N1_CHAPA
M->N3_NFISCAL:=M->N1_NFISCAL
//------------------------------------------------------------------------------------------------
// EXEMPLO UTILIZANDO CAMPOS CUSTOMIZADOS: 
// 'N3_VMXDEPR','FNG_YPMXDP', 'N3_PERDEPR' ,FNG_YPERDP.
//-----------------------------------------------------------------------------------------------
oAux:LoadValue('N3_NFISCAL' ,M->N1_NFISCAL)
oAux:LoadValue('N3_CHAPA' ,M->N1_CHAPA)
Return(.T.)
