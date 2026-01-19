#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA040ISS  ºAutor  ³ Experfite          º Data ³  19/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o ISS de acordo com a região de destino no TMS     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FA040ISS()
Local _aAreas    := {DUY->(GetArea()),;
							SA1->(GetArea()),;
							GetArea() }
Local _nRetIss   := M->E1_ISS
Local _nBaseIss  := PARAMIXB
Local _nAliquota := GetMV("MV_ALIQISS")
Local _nAliqISS  := 0

If IntTms() .And. nModulo == 43 //TMS
	//-- Verifica se foi informada a aliquota do ISS para regiao
	If DUY->(FieldPos('DUY_ALQISS')) > 0
		SA1->(DbSetOrder(1))
		If SA1->(DbSeek(xFilial("SA1")+M->E1_CLIENTE+M->E1_LOJA))
			_nAliqISS := Posicione("DUY",1,xFilial("DUY")+SA1->A1_CDRDES,"DUY_ALQISS")
			If _nAliqISS > 0
				_nAliquota:= _nAliqISS
			EndIf
			_nRetIss  := _nBaseIss * _nAliquota / 100
		EndIf	
	EndIf
EndIf

aEval( _aAreas, {|xArea| RestArea(xArea) } )	
Return _nRetIss