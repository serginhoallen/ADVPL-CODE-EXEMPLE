
#include "Protheus.ch"

User Function Mta410()

	Local lOk := .T.
	Local aArea := GetArea()
	Local _sumCus:= 0
	Local _SumVal := 0
	Local nPosVal := AScan(aHeader,{|x| AllTrim(x[2]) == "C6_VALOR" })
	Local nPosCUS := AScan(aHeader,{|x| AllTrim(x[2]) == "C6_HCUSTO" })
	Local nPosQTD := AScan(aHeader,{|x| AllTrim(x[2]) == "C6_QTDVEN" })
	Local _nCusEmp := GetMv("MV_HINDVEN")
    Local _hPerc := 0
	
	for nLinha := 1 to Len(aCols)
		
		_sumCus += (aCols[nLinha][nPosCus]) * (aCols[nLinha][nPosQtd]) / _nCusEmp
		_SumVal += (aCols[nLinha][nPosVal])
		
	next nLinha

	
	//reclock("SC5",.f.	
	


//20190624



_custTot := 0
_luctot := 0
_valliq := 0
_nLucro := 0
for _x := 1 to Len(aCols)

_indIcm := u__Calcimp(_x) / 100 //20190624
//20190624
_nInd := GetMv("MV_HINDVEN") - _indIcm 


/*cQuery := "select C6_QTDVEN * C6_HCUSTO  / " + str(_nInd) + " CUSTO, C6_QTDVEN, C6_VALOR   from " + RetSqlName("SC6") + " SC6"  //20190307

cQuery += " where C6_FILIAL = '"+xFilial("SC6")+"' "
cQuery += " AND C6_NUM = '"+SC5->C5_NUM+"' "
cQuery += " and C6_PRODUTO = '"+_aRent[_x][1]+"' and SC6.D_E_L_E_T_ = ' ' "

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), "TRB",.F.,.F.)
_nQuant := 1
DbSelectArea("TRB")
DbGotop()
*/
//_nQuant := TRB->C6_QTDVEN

//msgalert(str(_nQuant))
	//msgalert(_aRent[_x][1])
	//_aRent[_x][2]  valor liquido
	//_aRent[_x][3] cmv
	//_aRent[_x][4] cmv valor presente
	//_aRent[_x][5] :=  _aRent[_x][2] - (Posicione("SB2",1,xFilial("SB2")+ _aRent[_x][1] + "01","B2_CM1") / 0.65)    //n4-n3 lucro valor
	_ncus := (aCols[_x][nPosCus]) * (aCols[_x][nPosQtd]) / _nInd    //(Posicione("SB2",1,xFilial("SB2")+ _aRent[_x][1] + "01","B2_CM1") / 0.65) * _nQuant
	//_aRent[_x][3] := _ncus / TRB->C6_QTDVEN //20190624
	//_aRent[_x][4] := _ncus // * TRB->C6_QTDVEN //20190312
	_nLucro :=  (aCols[_x][nPosVal]) - _ncus     //
	//_aRent[_x][6] :=  (_aRent[_x][5] / TRB->C6_VALOR ) * 100  //n4-n5 lucro percentual
	
	_custTot += _nLucro
	_luctot += _nLucro
	_valliq += (aCols[_x][nPosVal])
	//DBCLOSEAREA()
next _x

//_aRent[len(_aRent)][5] := _custTot
//M->C5_HPERC := := _luctot / _valliq * 100



_hPerc = _luctot / _valliq * 100  //20190624  ROUND((1-(_sumCus / _SumVal)) * 100,2)
	
	If _hPerc <= -100.00
	  _hPerc := -99.99
	Endif 
	
	If _hPerc >= 100.00 
	  _hPerc := 99.99
	Endif 
	
	M->C5_HPERC := _hPerc

Return .T.