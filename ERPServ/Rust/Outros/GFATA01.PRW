#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GFATA01   ºAutor  ³TI1469 PAULO FELIX  º Data ³16/ABRIL/2002º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ APRESENTA A TABELA DE PRECOS DE ACORDO COM A OPERACAO NO   º±±
±±º          ³ SISTEMA                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±   
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlterado  ³ George S Rodrigues                    º Data º 14/02/2012  º±± 
±±º          ³ Rust / Resinar                        º      º             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION GFATA01()
LOCAL _nPreco, _nRetorno
LOCAL _aArea

// Grava a area de dados atual
//
_aArea    := GetArea(_aArea)
_nRetorno := 0

IF M->C5_TABPRC == "1"
	dbSelectArea("SB1")
	dbSetOrder(1)
	IF !dbSeek(xFilial("SB1") + M->C6_PRODUTO)
		MSGBOX("Preco de venda 1 ainda nao cadastrado no sistema.")
		_nRetorno := 0
	ELSE
		_nRetorno := &("SB1->B1_PRV1")
	ENDIF
ELSEIF M->C5_TABPRC = " "                           // george 15/02/12
	MSGBOX("Tabela de preço não informada!!") 
	_nRetorno := 0
ELSE
	dbSelectArea("SB5")
	dbSetOrder(1)
	IF !dbSeek(xFilial("SB5") + M->C6_PRODUTO)
		MSGBOX("Preco de venda " + M->C5_TABPRC + ;
				" ainda nao cadastrado no sistema.")
		_nRetorno := 0
	ELSE
		_nRetorno := &("SB5->B5_PRV" + M->C5_TABPRC)
	ENDIF
ENDIF

RestArea(_aArea)

RETURN(_nRetorno)