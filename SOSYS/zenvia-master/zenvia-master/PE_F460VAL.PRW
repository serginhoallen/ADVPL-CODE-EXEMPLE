#Include "Totvs.ch"
#Include "rwmake.ch"

/*
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | F460VAL   | Autor | Leandro Marquardt    | Data |28/09/2016 ||
||-------------------------------------------------------------------------||
|| Descricao |                                                             ||
||           |                                                             ||
||-------------------------------------------------------------------------||
|| Sintaxe   | u_F460VAL()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | Especifico Zenvia                                           ||
||-------------------------------------------------------------------------||
||                           ULTIMAS ALTERACOES                            ||
||-------------------------------------------------------------------------||
|| Programador       |    Data    | Motivo da Alteracao                    ||
||-------------------------------------------------------------------------||
|| Guilherme Barrios | 21/01/2021 | Grava FAT na SZX para envio ao CRM     ||
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------*/
User Function F460VAL()

	Local aAlias	:= GetArea()
	Local aRetorno	:= ParamIxb
	Local cCampo	:= ""
	Local cConteudo	:= ""
	Local nX		:= 0

	ConOut("F460VAL")

	dbselectarea("SZX")
	RecLock("SZX", .T. )
		SZX->ZX_FILIAL 	:= xFilial("SE1")
		SZX->ZX_NUM		:= SE1->E1_NUM
		SZX->ZX_PARCELA	:= '00'
		SZX->ZX_PREFIXO	:= SE1->E1_PREFIXO
		SZX->ZX_ZENCTRO	:= aRetorno[1][2]
		SZX->ZX_FORMPAG	:= aRetorno[2][2]
		SZX->ZX_TIME    := SubStr(SE1->E1_ZENDTHR,12,8)
		SZX->ZX_DATE    := SE1->E1_EMISSAO
		SZX->ZX_ENVIADO := "0"
	MsUnlock()
	SZX->(dbCloseArea())

	For nX := 1 to Len( aRetorno )
	
		RecLock("SE1",.F.)
			cCampo		:= aRetorno[nX,1]
			cConteudo	:= aRetorno[nX,2]
			&(cCampo)	:= cConteudo
	    MsUnLock()
	
	Next nX
	
	RestArea( aAlias )
	
Return
