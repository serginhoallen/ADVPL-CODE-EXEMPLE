#Include "Totvs.ch"
#DEFINE ALTERACAO  .F.

/*
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | FA280     | Autor | Leandro Marquardt    | Data |28/09/2016 ||
||-------------------------------------------------------------------------||
|| Descricao | PE para gravar informacoes nos titulos gerados pela fatura, ||
||           | referente a titulos originais.                              ||
||-------------------------------------------------------------------------||
|| Sintaxe   | u_FA280()                                                   ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | Especifico Zenvia                                           ||
||-------------------------------------------------------------------------||
||                           ULTIMAS ALTERACOES                            ||
||-------------------------------------------------------------------------||
|| Programador |  Data  | Motivo da Alteracao                              ||
||-------------------------------------------------------------------------||
||             |        |                                                  ||
-----------------------------------------------------------------------------
-----------------------------------------------------------------------------*/
User Function FA280()

	Local aArea 	:= GetArea()
	Local aAreaSE1	:= SE1->(GetArea())
	Local cContrato	:= ""
	
	// Alert( "FA280 " + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM + " - " + SE1->E1_PARCELA + " - " + SE1->E1_ZENCTRO )             


	dbSelectArea("SE1")
	dbSetOrder(10) // E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_FATPREF + E1_FATURA
	If dbSeek( xFilial("SE1") + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM )
		cContrato := SE1->E1_ZENCTRO
	EndIf
	
	RestArea(aAreaSE1)
	
	RecLock("SE1",.F.)
		SE1->E1_ZENCTRO := cContrato
	MsUnlock()
	
	RestArea(aArea)

	//Alert( "FA280 " + SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM + " - " + SE1->E1_PARCELA + " - " + SE1->E1_ZENCTRO )             
	
	SE1->( RecLock( "SE1" ), ALTERACAO )                                                                          
	SE1->E1_ZENCTRO := cContrato
	SE1->E1_ZENFMRC := POSICIONE( "SZ1", 1, xFilial("SZ1") + cContrato + SE1->E1_CLIENTE, "Z1_FORMPAG" )           
	SE1->( MsUnLock() )	

Return