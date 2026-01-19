#Include 'Protheus.ch'

/*/{Protheus.doc} M410LIOK
Ponto de Entrada para Validação da linha na grade de produtos do Pedido de Venda
@author Everson da Costa Almeida
@since 30/06/2016
@version 1.0
@return lRet, lógico para validar a linha
/*/
// MACHADO 05/05/21
User Function M410LIOK()
	Local lRet := .T.
	Local nProduto    := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_PRODUTO"}) 
	
	Local nPrcVen     := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_PRCVEN"})
	Local nQtdLib     := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_QTDLIB"})
	Local nC6Local    := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_LOCAL"})
	Local nC6NumSac   := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_NUMSAC"}) // e11.katiele - posição campo num sac
	local cIDUsAc 	  := RetCodUsr() // e11.katieli - usuario logado
   	local cGrUsAc     := GetMV("ML_LNUMSAC") // e11.katieli - parametro com usuarios que devem informar o numero SAC noitem do pedido
	Local nItem    	  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="C6_ITEM"}) 
	local c6produto   := aCols[n,nProduto]
	local c6prcven    := aCols[n,nPrcVen]
	local nC6qtdlib   := aCols[n,nQtdLib]
	local c6Local     := aCols[n,nC6Local]
	local filsa1      := xfilial("SA1")
	local c5ufcli  
	local cBloqPublic := Posicione("SB1", 1, xFilial("SB1")+c6produto,"B1_MTISS")
	Local aArea       := getarea()
    Local lPrivado    := .T.
	
	lPrivado:= (posicione("SA1",1,xFilial("SA1")+m->c5_cliente+m->c5_lojacli,"A1_SATIV1")=='000002')  // CH 53897
	//Incluida validação B1_MTISS (fhelfer - 27/05/2021)
	if "P"$c6produto .and. lPrivado .And. cBloqPublic == "N".AND.c5_cliente<>'029078' //chamado 1648
	   alert("Produtos P nao podem ser comercializados com clientes Privados")
	   return .f.
	endif   

	If ExistBlock( "FB904FAT" )
	   U_FB904FAT()	
	Endif
	if m->c5_tipo=="N"
	   // leef - machado - 29/12/20
	   c5ufcli:=posicione("SA1",1,filsa1+m->c5_CLIENTE+M->C5_LOJACLI, "A1_EST")
	   lret:=U_PRANV(c6produto, m->c5_CLIENTE, M->C5_LOJACLI, "C", c5ufcli, c6prcven)
	endif
	
	//-----Leef - Douglas - CH61884-----------------------
	If nC6qtdlib > 0
	    //--------Recalcular B2_RESERVA U_ VRESERVA(cProd,cLocal,nQuant,nQlib)---
        //U_VRESERVA(C6PRODUTO,c6Local,,nC6qtdlib) // AINDA NAO HOMOLOGADO EM 19/09/23 - MACHADO
	Endif
	//-----------------------------------------------------------------------
	
	/*inicio bloco alteração e11.katieli DEMANDA KEEP: 32913
	incluida validação do campo C6_NUMSAC, o mesmo deve ser preenchido 
	dependendo do usuario que está incluindo o pedido
	*/	
	if alltrim(aCols[n][nC6NumSac])=='' .and. cIDUsAc$cGrUsAc
		MsgInfo("Você deve informar o número do SAC no item: "+aCols[n][nItem],"Atenção")
	endif
	/*fim bloco alteração e11.katieli*/
	restarea(aArea)
Return lRet

