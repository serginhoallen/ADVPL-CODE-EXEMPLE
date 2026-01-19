#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F440COM º Autor ³ Paola  º Data 	³				  25/05/07º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Calculo do percentual de desconto nas comissoes e comissao º±±
±±º          ³  por metro cubico                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8- IPS                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function SF2460i

Local aAreaAnt   := GetArea()
Local aAreaSF2   := SF2->(GetArea())
Local aAreaSC6   := SC6->(GetArea())
Local aAreaSE3   := SE3->(GetArea())
Local aAreaSD2   := SD2->(GetArea())
Local lRet       := .t.
Local _PerDesc   := 0
Local _VlDec     := 0
Local _docnum    := SF2->F2_DOC +SF2->F2_SERIE
Private _Comis1   := {}

DbSelectArea("SD2")
DbSetOrder(3)
DbSeek(xFilial("SD2")+ _docnum)
Do While !Eof() .and. Sd2->d2_doc+ sd2->d2_serie = _docnum
	If !empty(Sd2->d2_desc)
		//if ascan(_Comis1,SD2->D2_CF,) = 0
		//  aAdd(aCfOp,SD2->D2_CF)
		// aAdd(aDesc,SF4->F4_TEXTO)
		//endif
		
		DbSelectArea("ZZ5")
		DbSetOrder(1)
		IF DbSeek(xFilial("ZZ5")+ SD2->D2_DESC)
			_PerDesc+= Sd2->d2_desc
		EndIF
	Endif
	DbSelectArea("SD2")
	DbSKIP()
Enddo

If _PerDesc > 0
DbSelectArea("SE3")
DbSetOrder(1)
DbSeek(xFilial("SE3")+ SF2->F2_Prefixo+Sf2->f2_doc)
Do While !Eof() .and. Se3->e3_prefixo+ se3->e3_num =SF2->F2_Prefixo+Sf2->f2_doc
	DbSelectArea("SE3")
	Reclock("SE3",.T.)
	Se3->e3_Filial:= Xfilial("SE3")
	Se3->e3_Vend   :=Se3->e3_vend
	Se3->e3_Num    :=Se3->e3_num
	Se3->e3_emissao:=Se3->e3_emissao
	Se3->e3_Serie  :=Se3->e3_serie
	Se3->e3_CodCli :=Se3->e3_CodCli
	Se3->e3_Loja   :=Se3->e3_Loja
	Se3->e3_base   :=Se3->e3_base
	Se3->e3_Porc   :=_PerDes
	Se3->e3_Comis  := (Se3->e3_comis * _PerDES)* -1
	Se3->e3_Prefixo:=Se3->e3_Prefixo
	Se3->e3_Parcela:=Se3->e3_Parcela
	Se3->e3_tipo   :=Se3->e3_tipo
	Se3->e3_Baiemi :=Se3->e3_Baiemi
	Se3->e3_Pedido :=Se3->e3_Pedido
	Se3->e3_origem :=Se3->e3_origem
	Se3->e3_vencto :=Se3->e3_vencto
	Se3->e3_Parcela:=Se3->e3_Parcela
	MsUnlock()
	DbSelectArea("SE3")
	DbSkip()
Enddo

Endif

RestArea(aAreaAnt)
RestArea(aAreaSF2)
RestArea(aAreaSC6)
RestArea(aAreaSE3)
RestArea(aAreaSD2)


Return
