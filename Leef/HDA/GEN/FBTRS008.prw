#include "totvs.ch"
#Include "protheus.ch"

/*/{Protheus.doc} FBTRS008
Funcao utilizada para preenchimento correto do campo virtual F1_NOME.
Funcao deve ser chamada no Inicializador padrão do Campo F1_NOME com o código abaixo:
IIF(ExistBlock("FBTRS008"),U_FBTRS008(),"APLICAR PATCH FBTRS008")               
@type function
@author Bruno Silva - TRS.
@since 04/05/2017
@version 1.0
@return _cNome, Nome do Cliente ou Fornecedor.
@example
IIF(ExistBlock('FBTRS008'),U_FBTRS008(),"APLICAR PATCH FBTRS008")               
/*/
User Function FBTRS008()
	Local _cNome := ""

	If SF1->F1_TIPO $ 'D,B'
		_cNome := Alltrim(Posicione("SA1",1,xFilial("SA1")+SF1->F1_FORNECE + SF1->F1_LOJA,"A1_NOME"))
	Else
		_cNome := Alltrim(Posicione("SA2",1,xFilial("SA2")+SF1->F1_FORNECE + SF1->F1_LOJA,"A2_NOME"))
	EndIf	
Return _cNome