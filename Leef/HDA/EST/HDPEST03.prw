#Include 'Protheus.ch'
#include "shell.ch"
#include "rwmake.ch"
#INCLUDE "COLORS.CH"
///////////////////////////////////////////////////////////
// Desenvolvedor: 	Adaljan Marques
// Data:  			20170830
// Descrição:       Busca nas OPs os dados para desmonte.
///////////////////////////////////////////////////////////
User Function HDPEST03() 

	//TODO
	//1 - escolher armazem , e qual armazem fazer a desmontagem
	//2 - Criar SB2 / SB9 para todos os produtos listado, no armazem da desmontagem.
	//3 - Perguntar a quantidade do desmonte, para ajustar todas quantidades dos itens.
	
	Local aArea := GetArea()
	Local _qtdSC2
	_nOP := Space(11)
	_nArm := space(2)
	_nQtdDes := 0
	NX := 1 
	
	DEFINE MSDIALOG oDlg2 TITLE "Informe a OP"	From 9,0 To 22,38 OF oMainWnd
	@ 001,002 SAY "Ordem de Produção: " Size 050,12 Of oDlg2
	@ 001,010 MSGet _nOP				Size 060,12 Of oDlg2 F3 "SC2"
	@ 002,002 SAY "Armazem: "   		Size 050,12 Of oDlg2
	@ 002,010 MSGet _nArm				Size 030,12 Of oDlg2 F3 "NNR"
	@ 003,002 SAY "Q. Desmontagem : "   Size 050,12 Of oDlg2
	@ 003,010 MSGet _nQtdDes			Size 050,12 Of oDlg2 
	
	
	@ 060,020 BUTTON " Confirma "   	Size 40,12 ACTION ( lConf := .T. , Close(oDlg2) )
	@ 060,080 BUTTON " Sair 	  "   	Size 40,12 ACTION ( lConf := .F. , Close(oDlg2) )
	ACTIVATE MSDIALOG oDlg2 CENTERED
	
	if lConf
		if !Empty(_nOP)
			
			//BUSCA OS DADOS PARA O CABEÇALHO
			DbSelectArea("SC2")
			DbSetOrder(1)
			DbSeek(xFilial("SC2")+Substr(_nOP,1,6)+Substr(_nOP,7,2)+Substr(_nOP,9,3))
			if found()
				cProduto := SC2->C2_PRODUTO
				cLocOrig := _nArm  //SC2->C2_LOCAL
				nQtdOrig := _nQtdDes //1//
				nQtdOrigSe := 0 //SC2->C2_QTSEGUM
				cDocumento := SC2->C2_NUM
				//cNumLote, cLoteDigi, dDtValid, nPotencia, cLocaliza, cNumSerie
				_qtdSC2 := SC2->C2_QUANT 
			Endif
			
			// BUSCA OS DADOS PARA OS ITENS
			_nPosLot	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_LOTECTL"})
			_nPosCod	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_COD"})
			_nPosNLt	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_NUMLOTE"})
			_nPosDtV	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_DTVALID"})
			_nPosQtd	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_QUANT"})
			_nPosEnd	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_LOCALIZ"})
			_nPosNuS	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_NUMSERI"})
			_nPosCnt	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_CONTA"})
			_nPosLoc	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_LOCAL"})
			_nPosCC 	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_CC"})
			_nPosPtc 	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_POTENCI"})
			_nPosSUm 	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_QTSEGUM"})
			_nPosRat	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_RATEIO"})
			_nPosCTA	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_ITEMCTA"})
			_nPosCLV	:= aScan(aHeader, {|x| AllTrim(x[2])=="D3_CLVL"})
						
						
			_cquery := " SELECT D3_CUSTO1, D3_DTVALID, D3_LOTECTL, D3_COD, D3_NUMLOTE, D3_QUANT, "
			_cquery += " D3_LOCALIZ, D3_NUMSERI, D3_CONTA, D3_LOCAL, D3_CC, D3_POTENCI, D3_QTSEGUM, D3_ITEMCTA, D3_CLVL, D3_CF  "
			_cquery += " FROM "+ RetSqlTab("SD3") 
			_cquery += " WHERE D_E_L_E_T_='' 
			_cquery += " AND D3_ESTORNO ='' "
			_cquery += " AND D3_FILIAL='"+xFilial("SD3")+"' "
			_cquery += " AND D3_OP='"+ _nOP+"' "
			_cquery += " AND D3_CF in ('RE1','PR0') "
			_cquery += " AND SUBSTRING(D3_COD,1,3) <> 'MOD' "
			_cquery += " ORDER BY D3_CF, D3_COD " 
			
			DbUseArea(.T., "TOPCONN", TCGenQry(,,_cquery), "_TRB", .F., .T.)
			
			_lPossui := .F.
			_nTotal := 0
			_aColsZ := aClone(aCols)
			aItens  := aCols
			while _TRB->(!eof())
				
				if _TRB->D3_CF=='PR0'
					_nTotal := _TRB->D3_CUSTO1
					_nQuantDiv := _TRB->D3_QUANT 
					aCols := {}
				Else
					aAdd(aCols,aclone(aItens[1]))
										
					//20170901 - cria endereço no armazem 
					DbSelectArea("SB2")
					If !SB2->(DBSEEK(xFilial("SB2") +  _TRB->D3_COD + _nArm ))
						CriaSB2(  _TRB->D3_COD, _nArm)
					Endif
								
					nPos := Len(aCols)
					_dtvalid := SToD(_TRB->D3_DTVALID)
					
					// CALCULA EMPENHOS
					_nPerc := (_TRB->D3_CUSTO1 * 100 ) / _nTotal
					
					_nQuant :=   _TRB->D3_QUANT  / _nQuantDiv
					
					
					aCols[nPos][_nPosLot] := _TRB->D3_LOTECTL
					aCols[nPos][_nPosCod] := _TRB->D3_COD
					aCols[nPos][_nPosNLt] := _TRB->D3_NUMLOTE
					aCols[nPos][_nPosDtV] := _dtvalid
					aCols[nPos][_nPosQtd] := _nQuant * _nQtdDes
					aCols[nPos][_nPosEnd] := _TRB->D3_LOCALIZ
					aCols[nPos][_nPosNuS] := _TRB->D3_NUMSERI
					aCols[nPos][_nPosCnt] := _TRB->D3_CONTA
					aCols[nPos][_nPosLoc] := _nArm //_TRB->D3_LOCAL
					aCols[nPos][_nPosCC]  := _TRB->D3_CC
					aCols[nPos][_nPosPtc] := _TRB->D3_POTENCI
					aCols[nPos][_nPosSUm] := _TRB->D3_QTSEGUM
					aCols[nPos][_nPosRat] := _nPerc
					aCols[nPos][_nPosCTA] := _TRB->D3_ITEMCTA
					aCols[nPos][_nPosCLV] := _TRB->D3_CLVL
					_lPossui := .T.	
				Endif				 
				
				_TRB->(DbSkip())
			Enddo
			_TRB->(DbCloseArea())

			if !_lPossui
				Msgalert("OP não encontrada!")
				aCols  := _aColsZ
			Endif
		Endif
	Endif
	
	RestArea(aArea)
Return