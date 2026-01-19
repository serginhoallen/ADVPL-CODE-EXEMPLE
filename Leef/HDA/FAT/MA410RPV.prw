#include 'totvs.ch'
#include 'protheus.ch'
#Include 'RwMake.ch'

user function MA410RPV()
Local _aRent := paramixb
Local _nInd := GetMv("MV_HINDVEN")


_custTot := 0
_luctot := 0
_valliq := 0
for _x := 1 to len(_aRent)-1



//msgalert(str(MaFisRet(_n, "IT_ALIQICM")))
_indIcm := u__Buscimp(_x) / 100 //20190624
//20190624
_nInd := GetMv("MV_HINDVEN") - _indIcm 


//cQuery := "select C6_QTDVEN * C6_HCUSTO / C6_HPCUSAR   CUSTO, C6_QTDVEN, C6_VALOR   from " + RetSqlName("SC6") + " SC6"
//cQuery := "select C6_QTDVEN * C6_HCUSTO / 0.96 / 0.56476   CUSTO, C6_QTDVEN, C6_VALOR   from " + RetSqlName("SC6") + " SC6"
//20190528
//cQuery := "select C6_QTDVEN * C6_HCUSTO  / 0.4268   CUSTO, C6_QTDVEN, C6_VALOR   from " + RetSqlName("SC6") + " SC6"  //20190307
cQuery := "select C6_QTDVEN * C6_HCUSTO  / " + str(_nInd) + " CUSTO, C6_QTDVEN, C6_VALOR   from " + RetSqlName("SC6") + " SC6"  //20190307

cQuery += " where C6_FILIAL = '"+xFilial("SC6")+"' "
cQuery += " AND C6_NUM = '"+SC5->C5_NUM+"' "
cQuery += " and C6_PRODUTO = '"+_aRent[_x][1]+"' and SC6.D_E_L_E_T_ = ' ' "

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), "TRB",.F.,.F.)
_nQuant := 1
DbSelectArea("TRB")
DbGotop()
_nQuant := TRB->C6_QTDVEN

//msgalert(str(_nQuant))
	//msgalert(_aRent[_x][1])
	//_aRent[_x][2]  valor liquido
	//_aRent[_x][3] cmv
	//_aRent[_x][4] cmv valor presente
	//_aRent[_x][5] :=  _aRent[_x][2] - (Posicione("SB2",1,xFilial("SB2")+ _aRent[_x][1] + "01","B2_CM1") / 0.65)    //n4-n3 lucro valor
	_ncus := TRB->CUSTO   //(Posicione("SB2",1,xFilial("SB2")+ _aRent[_x][1] + "01","B2_CM1") / 0.65) * _nQuant
	_aRent[_x][3] := _ncus / TRB->C6_QTDVEN //20190624
	_aRent[_x][4] := _ncus // * TRB->C6_QTDVEN //20190312
	_aRent[_x][5] :=  TRB->C6_VALOR - _ncus     //
	_aRent[_x][6] :=  (_aRent[_x][5] / TRB->C6_VALOR ) * 100  //n4-n5 lucro percentual
	
	_custTot += _aRent[_x][5]
	_luctot += _aRent[_x][5]
	_valliq += TRB->C6_VALOR
	DBCLOSEAREA()
next 

_aRent[len(_aRent)][5] := _custTot
_aRent[len(_aRent)][6] := _luctot / _valliq * 100

return _aRent

user function calcPer(_n)
local _Ret := 0
Local nPosCod 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRODUTO"})
Local nPosQtd 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_QTDVEN"})
Local nPosVal 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_VALOR"})

Local _nIndice := GetMv("MV_HINDVEN")

//msgalert(str(MaFisRet(_n, "IT_ALIQICM")))
_indIcm := u__CalcImp(_n) / 100 //20190624
//20190624
_nIndice -= _indIcm //(para colocar na conta por dentro de icms  - ex. 58,10 - 11,00 = 48,10, que eh o indice para dividir pelo custo do produto

//_Ret:= 1- (((Posicione("SB2",1,xFilial("SB2")+aCols[_n, nPosCod] + "01","B2_CM1") / MV_HINDVEN) * aCols[_n, nPosQtd]) /  aCols[_n, nPosVal])
_Ret:= 1- (((Posicione("SB1",1,xFilial("SB1")+aCols[_n, nPosCod] + "01","B1_CUSTD") / _nIndice) * aCols[_n, nPosQtd]) /  aCols[_n, nPosVal])

_Ret = _ret * 100

If _Ret <= -100.00
  _Ret := -99.99
Endif

If _Ret >= 100.00
  _Ret := 99.99
Endif 

return _ret





user Function _CalcImp(_n)
	Local aRelImp   := MaFisRelImp("MATA410",{"SF2","SD2"})
	//Variaveis para obtencao das posicoes dos campos na GetDados
	Local nPosPrd    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRODUTO"})
	Local nPosTes   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_TES"})
	Local nPosQtVen := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_QTDVEN"})
	Local nPosPrUnt := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRUNIT"})
	Local nPosVDes  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALDESC"})
	Local nPosVlr   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALOR"})
	Local nPosAlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALICMS"})
	Local nPosBsICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICMS"})
	Local nPosVlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICM"})
	Local nPosAlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALIPI"})
	Local nPosBsIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSIPI"})
	Local nPosVlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLIPI"})
	Local nPosBsIss := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSISS"})
	Local nPosVlISS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLISS"})
	Local nPosBsST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICST"})
	Local nPosVlST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICST"})
	Local nPosBsPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSPIS"})
	Local nPosVlPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLPIS"})
	Local nPosBsCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSCOF"})
	Local nPosVlCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLCOF"})
	
	Local nPosPCm1 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS1"})
	Local nPosPCm2 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS2"})
	Local nPosPCm3 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS3"})
	Local nPosPCm4 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS4"})
	Local nPosPCm5 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS5"})
	
	local _nAlqICM := 0
	
	MaFisIni(M->C5_CLIENTE,;                   // 01 - Codigo Cliente/Fornecedor
	M->C5_LOJACLI,;                        // 02 - Loja do Cliente/Fornecedor
	Iif(M->C5_TIPO $ "D;B", "F", "C"),;    // 03 - C:Cliente , F:Fornecedor
	M->C5_TIPO,;                           // 04 - Tipo da NF
	M->C5_TIPOCLI,;                        // 05 - Tipo do Cliente/Fornecedor
	MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
	,;                                       // 07 - Tipo de complemento
	,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
	"SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	FunName()/*"MATA461"*/)                               // 10 - Nome da rotina que esta utilizando a funcao

	//For n:=1 to Len(aCols)
		If !GDDeleted(_n)
			//Adiciona o item nos tratamentos de impostos
			MaFisAdd(aCols[_n][nPosPrd],;    // 01 - Codigo do Produto                    ( Obrigatorio )
			aCols[_n][nPosTes],;             // 02 - Codigo do TES                        ( Opcional )
			aCols[_n][nPosQtVen],;          // 03 - Quantidade                           ( Obrigatorio )
			aCols[_n][nPosPrUnt],;          // 04 - Preco Unitario                       ( Obrigatorio )
			aCols[_n][nPosVDes],;         // 05 - Desconto
			nil,;           // 06 - Numero da NF Original                ( Devolucao/Benef )
			nil,;         // 07 - Serie da NF Original                 ( Devolucao/Benef )
			0,;                       // 08 - RecNo da NF Original no arq SD1/SD2
			0,;                       // 09 - Valor do Frete do Item               ( Opcional )
			0,;                       // 10 - Valor da Despesa do item             ( Opcional )
			0,;                       // 11 - Valor do Seguro do item              ( Opcional )
			0,;                       // 12 - Valor do Frete Autonomo              ( Opcional )
			aCols[_n][nPosVlr],;           // 13 - Valor da Mercadoria                  ( Obrigatorio )
			0,;                       // 14 - Valor da Embalagem                   ( Opcional )
			SB1->(RecNo()),;          // 15 - RecNo do SB1
			0)                        // 16 - RecNo do SF4

			//MaFisLoad("IT_VALMERC", aCols[n][nPosVlr], n)                
			// MaFisAlt("IT_PESO", nQtdPeso, nx)
			_nAlqICM    := MaFisRet(1, "IT_ALIQICM") + aCols[_n][nPosPCm1] + aCols[_n][nPosPCm2] + aCols[_n][nPosPCm3] + aCols[_n][nPosPCm4] + aCols[_n][nPosPCm5] //Colocado dentro do If pra tratar só quando não estiver deletado 20190715 - marcos	
			
		EndIf  

		//Colocado dentro do If pra tratar só quando não estiver deletado 20190715 - marcos	//_nAlqICM    := MaFisRet(1, "IT_ALIQICM") + aCols[_n][nPosPCm1] + aCols[_n][nPosPCm2] + aCols[_n][nPosPCm3] + aCols[_n][nPosPCm4] + aCols[_n][nPosPCm5]

	MaFisEnd()

Return _nAlqICM




user Function _BuscImp(_n)
	Local aRelImp   := MaFisRelImp("MATA410",{"SF2","SD2"})
	//Variaveis para obtencao das posicoes dos campos na GetDados
	Local nPosPrd    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRODUTO"})
	Local nPosTes   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_TES"})
	Local nPosQtVen := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_QTDVEN"})
	Local nPosPrUnt := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRUNIT"})
	Local nPosVDes  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALDESC"})
	Local nPosVlr   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALOR"})
	Local nPosAlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALICMS"})
	Local nPosBsICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICMS"})
	Local nPosVlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICM"})
	Local nPosAlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALIPI"})
	Local nPosBsIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSIPI"})
	Local nPosVlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLIPI"})
	Local nPosBsIss := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSISS"})
	Local nPosVlISS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLISS"})
	Local nPosBsST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICST"})
	Local nPosVlST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICST"})
	Local nPosBsPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSPIS"})
	Local nPosVlPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLPIS"})
	Local nPosBsCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSCOF"})
	Local nPosVlCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLCOF"})
	
	Local nPosPCm1 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS1"})
	Local nPosPCm2 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS2"})
	Local nPosPCm3 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS3"})
	Local nPosPCm4 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS4"})
	Local nPosPCm5 := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_COMIS5"})
	
	local _nAlqICM := 0
	/*
	MaFisIni(M->C5_CLIENTE,;                   // 01 - Codigo Cliente/Fornecedor
	M->C5_LOJACLI,;                        // 02 - Loja do Cliente/Fornecedor
	Iif(M->C5_TIPO $ "D;B", "F", "C"),;    // 03 - C:Cliente , F:Fornecedor
	M->C5_TIPO,;                           // 04 - Tipo da NF
	M->C5_TIPOCLI,;                        // 05 - Tipo do Cliente/Fornecedor
	MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
	,;                                       // 07 - Tipo de complemento
	,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
	"SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	FunName()/*"MATA461"*///)                               
*/
	//For n:=1 to Len(aCols)
		If !GDDeleted(_n)

			_nAlqICM    := MaFisRet(1, "IT_ALIQICM") + aCols[_n][nPosPCm1] + aCols[_n][nPosPCm2] + aCols[_n][nPosPCm3] + aCols[_n][nPosPCm4] + aCols[_n][nPosPCm5]

		EndIf  


	//MaFisEnd()

Return _nAlqICM

								