#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A260INI
Ponto de Entrada para definir o valor da variável cDocto o
valor de numeração automática para Transferencia Simples

@type function
@author Rafael Scheibler
@since 05/02/2019
@version P12.1.17

@return null
/*/

User Function A260INI()

	Local _cDocto := Criavar("D3_DOC")
	Local _lRet  := .T.

	_cDocto := IIF(Empty(_cDocto),GetSX8Num("SD3", "D3_DOC"),_cDocto)

	DBSelectArea("SD3")
	DBSetOrder(2) //D3_FILIAL+D3_DOC+D3_COD
	MsSeek(xFilial("SD3")+_cDocto)

	While Found()
		If ( __lSx8 )
			ConfirmSx8()
		EndIf
		// Se já existe essa numeração, deverá pegar um novo
		_cDocto := GetSX8Num("SD3", "D3_DOC")
		MsSeek(xFilial("SD3")+_cDocto)
	EndDo

	cDocto := _cDocto

	If IsInCallStack("MATA260") .And. !IsInCallStack("U_WMSA001")

		If Readvar() == "CCODDEST" .And. !Empty( cCodOrig ) .And. cCodOrig != cCodDest
			MsgAlert("Produto de destino deve ser igual ao produto de origem!")
			_lRet   := .F.
		ElseIf Readvar() == "CCODORIG" .And. !Empty( cCodDest ) .And. cCodOrig != cCodDest
			MsgAlert("Produto de origem deve ser igual ao produto de destino!")
			_lRet   := .F.
		EndIf

	EndIf

Return( _lRet )
