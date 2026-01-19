#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GFATA02   ºAutor  ³TI1469 PAULO FELIX  º Data ³16/ABRIL/2002º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ APRESENTA A TABELA DE PRECOS DE ACORDO COM A OPERACAO NO   º±±
±±º          ³ SISTEMA (ORCAMENTOS DE VENDA)                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION GFATA02()
LOCAL _nPreco, _nRetorno
LOCAL _aArea

// Grava a area de dados atual
//
_aArea    := GetArea(_aArea)
_nRetorno := 0

dbSelectArea("SB5")
dbSetOrder(1)
IF !dbSeek(xFilial("SB5") + M->CK_PRODUTO)
	MSGBOX("Preco de venda " + M->CJ_TABPRC + " ainda nao cadastrado no sistema.")
	_nRetorno := 0
ELSE                                              
	Do case
	Case M->CJ_TABPRC == "1"	// 18
		_nRetorno := &("SB5->B5_PRV1")
	Case M->CJ_TABPRC == "2"	// 12
		_nRetorno := &("SB5->B5_PRV2")
	Case M->CJ_TABPRC == "3"	// 7
		_nRetorno := &("SB5->B5_PRV3")
	Case M->CJ_TABPRC == "4"	// Export
		_nRetorno := &("SB5->B5_PRV5")
	Endcase
ENDIF

/*
IF M->CJ_TABPRC == "1"
	dbSelectArea("SB1")
	dbSetOrder(1)
	IF !dbSeek(xFilial("SB1") + M->CK_PRODUTO)
		MSGBOX("Preco de venda 1 ainda nao cadastrado no sistema.")
		_nRetorno := 0
	ELSE
		_nRetorno := &("SB1->B1_PRV1")
	ENDIF
ELSE
	dbSelectArea("SB5")
	dbSetOrder(1)
	IF !dbSeek(xFilial("SB5") + M->CK_PRODUTO)
		MSGBOX("Preco de venda " + M->CK_TABPRC + " ainda nao cadastrado no sistema.")
		_nRetorno := 0
	ELSE
		_nRetorno := &("SB5->B5_PRV1" + M->CJ_TABPRC)
	ENDIF
ENDIF
*/

RestArea(_aArea)

RETURN(_nRetorno)