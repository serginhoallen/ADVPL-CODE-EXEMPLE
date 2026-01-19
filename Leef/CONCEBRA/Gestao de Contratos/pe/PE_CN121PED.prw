#include "TOTVS.CH"
#include "Fileio.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CN121PED   ºAutor  ³ 		         º Data ³  2022/02/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para gerar C7_APROV conforme CNE_XAPROV   º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CN121PED

	Local _aArea 	 := getArea()
	Local _aAreaSC5  := SC5->(getArea())
	Local _aAreaSC6  := SC6->(getArea())
	Local _aAreaCND  := CND->(getArea())
	Local _aAreaCNE  := CNE->(getArea())
	Local aCab		 := Paramixb[1]
	Local aIte		 := Paramixb[2]
//Local _cAliasCne := Paramixb[3] 
	Local _xn		 := 1
	Local cEspCtr    := If(Empty(CN9->CN9_CLIENT),"1","2")
	Local nPosAprov  := 0
	Local nPosObs    := 0
	Local oModel := FwModelActive() //Pegar o modelo atual CNTA121
	Local lCompra := Cn121RetSt( "COMPRA" , 0, /*cPlan*/, /*cContra*/, .T., oModel )  //Verificar se e pedido de compras

	//Se e pedido de compras atualizar aprovador e observacao
	if lCompra

		If Len(aIte) > 0
			nPosAprov := Ascan(aIte[1],{|x| Upper(AllTrim(x[1])) == "C7_APROV"})
			nPosObs   := Ascan(aIte[1],{|x| Upper(AllTrim(x[1])) == "C7_OBS"})
		EndIf

		If cEspCtr == "1" .And. Len(aIte) > 0

			//Complementa itens
			DbSelectArea("CNE")
			CNE->(DbSetOrder(1))  //CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED+CNE_ITEM
			CNE->(DbGoTop( ))
			if CNE->(DbSeek(FWFldGet("CNE_FILIAL")+FWFldGet("CNE_CONTRA")+FWFldGet("CNE_REVISA")+FWFldGet("CNE_NUMERO")+FWFldGet("CNE_NUMMED")))

				while !CNE->(Eof()) .AND. FWFldGet("CNE_FILIAL")+FWFldGet("CNE_CONTRA")+FWFldGet("CNE_REVISA")+FWFldGet("CNE_NUMERO")+FWFldGet("CNE_NUMMED") == CNE->(CNE->CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED)

					if Len(aIte) >= _xn	// tratamento para nao tentar com valores zerados da medicao

						if nPosAprov > 0
							aIte[_xn][nPosAprov][2] := CNE->CNE_XAPROV
						else
							aAdd(aIte[_xn],{"C7_APROV"  ,CNE->CNE_XAPROV 	,Nil})
						endif

						if nPosObs > 0
							aIte[_xn][nPosObs][2] := CND->CND_OBS
						else
							aAdd(aIte[_xn],{"C7_OBS"    ,CND->CND_OBS     	,Nil})
						endif


					EndIf

					_xn++
					CNE->(dbskip())

				EndDo
			endif
		ENDIF
	endif
	restArea(_aAreaSC5)
	restArea(_aAreaSC6)
	restArea(_aAreaCND)
	restArea(_aAreaCNE)
	restArea(_aArea)

Return {aCab,aIte}
