//##################################################################################################################################//
// AUTOR     | Vanessa Limana   / Machado                                                                                           //
// DESCRICAO | Ponto de entrada na inclusão da opção Alterar data na rotina de controle de reservas                                 //
// Chamado   | 43541                                                                                                                //
// Data      |10/10/2019                                                                                                            //
// #################################################################################################################################//
	
#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
//*********************************************************		
User Function MA430MNU()                                                                                                                  
   aadd(aRotina,{'Alterar Data Venc.','U_AltData()' ,0,2,0,NIL})
	aadd(aRotina,{'Refaz reservas.','U_fReservas()' ,0,2,0,NIL})
Return
//*********************************************************
User Function AltData()      
	Local dData     := SC0->C0_VALIDA
	Local aRet      := {}
	Local aParamBox := {}
	Local AREASC0   := SC0->(GetArea())   //funcao para armazenar area
	Local cNum      := SC0->C0_NUM
	Local cQuant    := SC0->C0_QUANT 
	if SC0->C0_QUANT<=0  
   	alert("Reserva já baixada.")
   	return
	Endif
	aAdd(aParamBox,{1,"Nova Validade da Reserva :" ,dData,"","","","",50,.T.})
	If !ParamBox(aParamBox,cNum,@aRet)
	   return
	endif
    If !MsgYesNo("Deseja atualizar a data para " + DTOC(aRet[1]) + "?" ,"Reserva : "+sc0->c0_num)
	   return
	endif   

	SC0->(DbSetOrder(1))  //C0_FILIAL + C0_NUM + C0_PRODUTO + C0_LOCAL
	SC0->(dbSeek(xFilial('SC0')+cNUM))

    DO WHILE SC0->(!EOF()) .And. SC0->C0_NUM == cNum

      RecLock("SC0", .F.)
	  SC0->C0_VALIDA := aRet[1]
	  MsUnlock()
	  SC0->(DbSkip())
                     
	Enddo                                           

	Restarea(AREASC0)
	MsgAlert("Data de validade " + DTOC(SC0->C0_VALIDA)+ Chr(13) + Chr(10) +" Reserva Alterada !"+ cNum, "Alerta")

Return                                                     
//*********************************************************

USER Function fReservas(cProduto,cLocal) //
	Local AREASC0   := SC0->(GetArea())   //funcao para armazenar area
	Local nPos := 0
	Local nTot := 0
	LOcal nTot2:=0
	Local nx := 0
	Local cNum      := SC0->C0_NUM
	Local aCampos := {}
	DEFAULT cProduto :=' '
	DEFAULT cLocal := ' '
	SC0->(DbSetOrder(1))  //C0_FILIAL + C0_NUM + C0_PRODUTO + C0_LOCAL
	SC0->(dbSeek(xFilial('SC0')+cNUM))

	DO WHILE SC0->(!EOF()) .And. SC0->C0_NUM == cNum
		aCampos:={}
		cProduto :=SC0->C0_PRODUTO
		cLocal := SC0->C0_LOCAL
		cProduto:=Padr(cProduto,TamSX3("B1_COD")[1])
		if SELECT("_SC0")>0
			dbselectarea("_SC0")
			_SC0->(DbCloseArea())
		endif
		cQuery := " SELECT * FROM SC0010 SC0"
		cQuery += " WHERE C0_PRODUTO = '"+ cProduto + "' "
		cQuery += " AND C0_FILIAL ='" + xFilial("SC0") + "' "
		cQuery += " AND C0_LOCAL = '" + cLocal + "' "
		cQuery += " AND C0_VALIDA>='" + dToS(date()) +"'"
		cQuery += " AND ((C0_QUANT=C0_QTDORIG) OR(C0_QUANT>0 AND C0_QUANT=C0_QTDORIG))"
		cQuery += " AND SC0.D_E_L_E_T_ = ' ' "

		if SELECT("_SC0")>0
			dbselectarea("_SC0")
			_SC0->(DbCloseArea())
		endif
		TCQUERY cQuery NEW ALIAS "_SC0"
		If _SC0->(!Eof())
			aadd(aCampos, {' ' ,0})
			while _SC0->(! eof())
				nPos := ASCAN(aCampos, AllTrim(_SC0->C0_LOTECTL))
				If nPos>0
					aCampos[nPos][2]=+ _SC0->C0_QUANT
				else
					aadd(aCampos, {Alltrim(_SC0->C0_LOTECTL) , _SC0->C0_QUANT})
				EndIf
				_SC0->(dbSkip())
			EndDo
		EndIf
		cQuery := "SELECT SUM(C9_QTDLIB) AS C9_QTDLIB ,C9_LOTECTL FROM SC9010 SC9 WHERE "
		cQuery += " C9_PRODUTO = '"+ cProduto + "' "
		cQuery += " AND C9_LOCAL = '" + cLocal + "' "
		cQuery += " AND C9_NFISCAL = ' ' ""
		cQuery += " AND C9_BLEST= ' ' "
		cQuery += " AND C9_RESERVA = ' ' "
		cQuery += " AND SC9.D_E_L_E_T_ = ' ' "
		cQuery += " AND C9_FILIAL= '" + xFilial("SC9") + "' "
		cQuery += " GROUP BY C9_LOTECTL"
		if SELECT("_SC9")>0
			dbselectarea("_SC9")
			_SC9->(DbCloseArea())
		endif
		TCQUERY cQuery NEW ALIAS "_SC9"
		If _SC9->(!Eof())
			aadd(aCampos, {' ' ,0})
			while _SC9->(! eof())
				nPos := ASCAN(aCampos, AllTrim(_SC9->C9_LOTECTL))
				If nPos>0
					aCampos[nPos][2]=+ _SC9->C9_QTDLIB
				else
					aadd(aCampos, {Alltrim(_SC9->C9_LOTECTL) , _SC9->C9_QTDLIB})
				EndIf
				_SC9->(dbSkip())
			EndDo
		EndIf
		nTot:=0
		nTot2:=0
		For nx := 1 to Len(aCampos)
			nTot:=nTot + aCampos[nx][2]
		Next Nx
		nTot2:= ConvUM(cProduto,nTot,0,2) // 2UM
		DbSelectArea("SB2")
		SB2->(DbSetOrder(1)) //B2_FILIAL+B2_COD+B2_LOCAL
		IF SB2->(DbSeek(xFilial("SB2") + cProduto+cLocal))
			If SB2->B2_RESERVA<nTot
				RecLock("SB2",.F.)
				SB2->B2_RESERV2:=nTot2
				SB2->B2_RESERVA:=nTot
				SB2->(MsUnLock())
			EndIf
		EndIf

		SC0->(DbSkip())

	Enddo
	Restarea(AREASC0)
Return nil
