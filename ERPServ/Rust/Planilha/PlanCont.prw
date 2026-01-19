#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlanCont  ºAutor  ³Andre Pestana       º Data ³  11/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o valor de movimento contabil por conta nos meses   º±±
±±º          ³de fechamento (mar/jun/set/dez)                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Rust - planilha excel Orc x realizado           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PlanCont(_cLote,_cConta,_cCusto)
_nvalor := 0

/*
_cLote 		:= "0005"
_cConta     := "51101001"
_dData      := "01/03/2003"
_cCusto     := "100"
*/

dbSelectArea("SI2")
dbSetOrder(5)
dbGotop()
dbSeek(xFilial("SI2")+_cConta)
While !eof().and. _cConta == alltrim(SI2->I2_CREDITO)
	If SI2->I2_LOTE == _cLote .and. SI2->I2_CCC = _cCusto
		_nValor = _nValor + SI2->I2_VALOR
	EndIf
dbSkip()
EndDo


dbSelectArea("SI2")
dbSetOrder(4)
dbGotop()
dbSeek(xFilial("SI2")+_cConta)
While !eof().and. _cConta == alltrim(SI2->I2_DEBITO)
	If SI2->I2_LOTE == _cLote .and. SI2->I2_CCD = _cCusto
		_nValor = _nValor - SI2->I2_VALOR
	EndIf
	dbSkip()
EndDo

Return(_nvalor)
