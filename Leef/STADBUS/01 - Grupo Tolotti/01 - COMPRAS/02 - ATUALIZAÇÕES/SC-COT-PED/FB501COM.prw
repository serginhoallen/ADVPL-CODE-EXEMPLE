#Include 'Protheus.ch'
#Include 'TopConn.ch'
// Consulta Inicializador Browse - Descrição de familia

/*/{Protheus.doc} FB501COM
Gera informação de inicializador browse e gatilho para decrição da família de produtos.
Utilizadas na rotina de Solicitação e Cotação de Compras.
@author TOTVS RS - Nícolas Chinalatto.
@since 28/06/2016
@version 1.0
@param cTabela, character, Noma da tabela.
@param nOpc, numérico, Número da opção: 1 = Código Família, 2 = Descrição Família. 
@param lGatilho, logic, Define se a rotina está tratanto um gatilho.
@return cRet, Retorna o codigo ou descriçãpo 
@table SB1,ZB0,SC1
/*/
User Function FB501COM(cTabela, nOpc, lGatilho) 
	Local cRet		:= ""
	Local cMemoria	:= ""
	Local aArea		:= GetArea()
	Default nOpc	:= 1
	Default lGatilho:= .F.
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	dbSelectArea("ZB0")
	ZB0->(dbSetOrder(1))
	If lGatilho
		cMemoria := "M"
	Else
		cMemoria := cTabela
	EndIf
	If cTabela == "SC1"
		SB1->(MsSeek(xFilial("SB1") + &(cMemoria + "->C1_PRODUTO")))
	Else
		SB1->(MsSeek(xFilial("SB1") + &(cMemoria + "->C8_PRODUTO")))
	EndIf
	ZB0->(MsSeek(xFilial("ZB0") + SB1->B1_ZCODFAM))
	If nOpc == 1 // Codigo
		cRet := ZB0->ZB0_CODIGO
	ElseIf nOpc == 2 // Desc
		cRet := ZB0->ZB0_DESCRI		     
	EndIf
	RestArea(aArea)
Return cRet        
//*************************************************************                
