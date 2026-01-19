#Include 'Protheus.ch'

//

User Function FB901EST()
    // USADA NOS ARQUIVOS *.PDV EM \SYSTEM
	Local aArea 	:= GetArea()
	Local nCustGer	:= GetMV("FB_MPCUSOP")
	Local nCustB1	:= 0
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
    //u_lfconout(padc("FB901EST",80,"*"))
    //u_lfconout("Cliente "+SA1->A1_COD+" "+SA1->A1_EST)
	//u_lfconout("Produto "+sb1->b1_cod+" MCDOF "+SB1->B1_MCODF+" classe "+SB1->B1_MCLASSE)
	//u_lfconout("Fornecedor "+sa2->a2_cod+"  A2_MPCUSOP "+ str(SA2->A2_MPCUSOP))
    //u_lfconout("Z4_MPCUSOP  "+str(SZ4->Z4_MPCUSOP))

    if SA1->A1_EST $ GetMV( "FB_901EST " )
	   nCustB1 := SB1->B1_MCUSOP2
	   //u_lfconout("nCustB1 := SB1->B1_MCUSOP2")
	else
	   nCustB1 := SB1->B1_MPCUSOP 
	   //u_lfconout("nCustB1 := SB1->B1_MPCUSOP ")
	endif   

	Do Case
	Case nCustB1 <> 0
		nRet := nCustB1
		//u_lfconout(" nRet := nCustB1 "+str(nret))
	Case nCustZ4 > 0
		nRet := nCustZ4
		//u_lfconout(" nRet := nCustZ4 "+str(nret))
	Case nCustA2 > 0
		nRet := nCustA2
		//u_lfconout(" nRet := nCustA2 := A2_MPCUSOP "+str(nret))
	Otherwise
		nRet := nCustGer
		//u_lfconout(" nRet := nCustGer := FB_MPCUSOP "+str(nret))
	endcase
	//u_lfconout(padc("FB901EST",80,"*"))
	RestArea(aArea)
Return nRet

