#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT103IPC ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jul/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza informacoes da NF de Entrada com dados do P. Compra±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT103IPC()

LOCAL _aArea     := GetArea()
LOCAL _aAreaSX3  := SX3->(GetArea())
LOCAL _nItem     := Paramixb[1]    // numero do item do acols
LOCAL _nPosDesc  := aScan(aHeader, {|x| AllTrim(x[2])=="D1_DESCRI"})

aCols[_nItem][_nPosDesc] := SC7->C7_DESCRI

//Atualiza Campos de Usuario dos Itens
DbSelectArea("SX3")
DbSeek("SC7")
Do While !Eof() .And. (X3_ARQUIVO=="SC7")
   If SX3->X3_CONTEXT == "V" .Or. ( SX3->X3_PROPRI<>"U" .And. Alltrim(SX3->X3_CAMPO)<>"C7_TES")
		DbSelectArea("SX3")
		DbSkip()
		Loop
	EndIf
	DbSelectArea("SC7")
	_wVALPED := "SC7->"+SX3->X3_CAMPO
	_wVALNFE := "D1_"+Alltrim(SubStr(SX3->X3_CAMPO,4,7))
	
	// Se Exitir o Campo no SD1 com o mesmo nome Atualiza os dados
	If SD1->(FieldPos(_wVALNFE)) > 0
		_nUsado := Len(aHeader)
		For _n  := 1 To _nUsado
			If ( AllTrim(aHeader[_n,2]) == _wVALNFE )
				aCols[_nItem,_n] := &(_wVALPED)
				Exit
			Endif
		Next _n
	Endif
	
	DbSelectArea("SX3")
	DbSkip()
Enddo

RestArea(_aAreaSX3)
RestArea(_aArea)

Return(.T.)