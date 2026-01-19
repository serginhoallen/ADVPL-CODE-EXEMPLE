#Include 'Protheus.ch'

//

User Function FB901EST()
    // USADA NOS ARQUIVOS *.PDV EM \SYSTEM
	Local aArea 	:= GetArea()
	Local nCustGer	:= GetMV("FB_MPCUSOP")
	Local nCustB1	:= Iif( SA1->A1_EST $ GetMV( "FB_901EST " ), SB1->B1_MCUSOP2, SB1->B1_MPCUSOP )
	Local nCustA2	:= 0
	Local nCustZ4	:= 0
	Local nRet		:= 0

	DbSelectArea("SA2")
	DbSetOrder(1)
	IF MsSeek(xFilial("SA2") + SB1->B1_MCODF )
		nCustA2 := SA2->A2_MPCUSOP
	Endif

	DbSelectArea("SZ4")
	DbSetOrder(1)
	IF MsSeek(xFilial("SZ4") + SB1->B1_MCLASSE )
		nCustZ4 := SZ4->Z4_MPCUSOP
	Endif

	Do Case
	Case nCustB1 <> 0
		nRet := nCustB1
	Case nCustZ4 > 0
		nRet := nCustZ4
	Case nCustA2 > 0
		nRet := nCustA2
	Otherwise
		nRet := nCustGer
	endcase

	RestArea(aArea)
Return nRet

