#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 06/09/01
#include "topconn.ch"
#INCLUDE "colors.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑpฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ           Autor  ณ Marcio Soares      บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de Tabela Bases Virtuais                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8 - PEtro                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

// Alterado em 14/12/07 - Calculo da tabela(valCalc) - PAOLA

*----------------------
User Function RELTBV()
*----------------------
Private aCondPag   := {}
Private nLin       := 80
Private cPerg      := "RELTV4"

Private oFontx := TFont():New("Arial",-10,-10,,.F.,,,,.T.,.F.)   //mhs  -14
Private oFont1 := TFont():New("Courier New",-10,-10,,.F.,,,,.T.,.F.)   //mhs  -14
Private oFont2 := TFont():New("Arial",-10,-14,,.T.,,,,.T.,.T.)   //mhs 
Private oFont3 := TFont():New("Arial",-10,-14,,.T.,,,,.T.,.F.)   //mhs 
Private oFont4 := TFont():New("Arial",-10,-21,,.T.,,,,.T.,.F.)   //mhs 
Private oFont5 := TFont():New("Arial",-10,-15,,.F.,,,,.T.,.F.)   //mhs
Private oPrn := TMSPrinter():New("Relatorio de Tabela Bases") 

Private oBrush := TBrush():New( , CLR_BLACK )
Private aCoords := { 700, 70, 800, 400 }
Private cBitMap :=  "LOGOPETRO.BMP" //'Z:\Protheus_Data\system\logopetro.jpg'

Private cont := 0
Private _Primeiro :=0
Private col      :=050
Private _CodProd :=""
Private _nPag:= 0
AjustaSX1()

If !Pergunte(cPerg,.T.)
	Return
EndIf

oPrn:SetLandscape() //SetPortrait()

Processa({|| RunReport()},"Relatorio de Tabela Bases")

Return


Static Function RunReport()

ProcRegua(0) 
 
cQuery := "Select E4_CODIGO Codigo ,E4_DESCRI,E4_ACPER,E4_DESPER "
cQuery += "from "  + RetSQLName("SE4")+" SE4 "
cQuery += "WHERE SE4.E4_FILIAL   = '" + xFilial("SE4" )+ "' "
cQuery += "AND   SE4.E4_INDICA   = '1' "
cQuery += "AND   SE4.D_E_L_E_T_ <> '*'
cQuery += "ORDER BY E4_CODIGO"

TcQuery cQuery New Alias "TT" // dados dos grupos
dbSelectArea("TT")
dbGoTop()

Cabec2 := "Produto                  "

WHILE TT->(!EOF()) .and. cont <= 5
	AAdd(aCondPag,substr(TT->E4_DESCRI,1,15))
	cont++
	TT->(DBSKIP())
ENDDO
 
cQuery := "Select DA1.DA1_CODPRO Produto ,DA1.DA1_CODTAB ,DA0.DA0_DESCRI Tabela ,SB1.B1_DESC DescProd ,DA1.DA1_PRCVEN Precobase ,"
cQuery += "DA0.DA0_DESCRI,DA0.DA0_DATDE DE ,DA0.DA0_DATATE ATE "
cQuery += "from "
cQuery += RetSQLName("SB1")+" AS SB1, "
cQuery += RetSQLName("DA1")+" AS DA1, "
cQuery += RetSQLName("DA0")+" AS DA0 "
cQuery += "WHERE "
cQuery += "DA1.D_E_L_E_T_ <> '*' and DA0.D_E_L_E_T_ <> '*' and SB1.D_E_L_E_T_ <> '*' and "
cQuery += "DA1.DA1_FILIAL = '"+xFilial("DA1")+"' AND "
cQuery += "DA0.DA0_FILIAL = '"+xFilial("DA0")+"' AND "
cQuery += "SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND "
cQuery += "SB1.B1_COD = DA1.DA1_CODPRO  AND DA0.DA0_CODTAB = DA1.DA1_CODTAB  AND  DA0.DA0_TBBASE = '1'"  //
cQuery +="AND '" + DTOS(MV_PAR02) + "' BETWEEN DA0.DA0_DATDE AND DA0.DA0_DATATE "
cQuery += "ORDER BY DA1.DA1_CODPRO"

TcQuery cQuery New Alias "RelTBV" // dados dos grupos
dbSelectArea("RelTBV")
dbGoTop()

nLin :=  3000

If !RelTBV->(EOF())
	While !RelTBV->(EOF())
		
		IncProc()
	
		IF nLin >=  2330 //2600
			oPrn:EndPage()
			fCabec()
		endif
		
		if _CodProd = Substr(RELTBV->Produto,1,3)
			nLin+=50
		else
			nLin+=100
		endif

		oPrn:Say(nLin,100,substr(RELTBV->Produto,1,6) +"-"+ substr(RELTBV->DESCPROD,1,35),oFontx)
		
		Cont:=0
		_CodProd := Substr(RELTBV->Produto,1,3)
		col:=0900
		TT->(dbGoTop())
		WHILE TT->(!EOF()) .and. cont <= 5
			oPrn:Say(nLin,col,Transform(CalcVl(TT->CODIGO,RELTBV->PRODUTO,RELTBV->DA1_CODTAB),"@E 9,999,999,999.99"),oFont1)
			col+=500
			cont++
			TT->(DBSKIP())
		ENDDO
		col:=100
		
		RelTBV->(dbSkip())
	EndDo
	
Endif

TT->(dbCloseArea())
RelTBV->(dbCloseArea())
oPrn:EndPage()
oPrn:Preview()

Return


Static Function CalcVl(condicao,produto,TBbase) 

Local ValCalc    := 0
Local ValC01     := 0 // Variavel de Apoio
Local ValC02     := 0 // Variavel de Apoio
Local Aliquota   := GETMV('MV_ICMPAD')/100
Local Norte      := GETMV('MV_NORTE')
Local Condicao   := condicao
Local Produto    := produto
Local _Aux       := 0
Local _aAnt      := getarea()
Local Estado     := mv_par01 //'RS'
Local _VarFora   := 0

Dbselectarea('SB1')
Dbsetorder(1)
Dbseek(xFilial('SB1')+ Produto)


if SB1->B1_PICMRET  <= 0
	Private Elegivel  := .F.
else
	Private Elegivel  := .T.
	Private LucroArb  := SB1->B1_PICMRET/100  //correto
endif


Dbselectarea('SE4')
Dbsetorder(1)
Dbseek(xFilial('SE4')+ Condicao)

Private Desconto  := SE4->E4_DESPER/100
Private Acrescimo := SE4->E4_ACPER/100

Dbselectarea('DA1')
Dbsetorder(1)
if  !Empty(TBbase)
	if Dbseek(xFilial('DA1') + alltrim(TBbase) + alltrim(Produto))
		Private PrecoBase := DA1->DA1_PRCVEN
	else
		Private PrecoBase := 0
		//Return(Precobase)
	endif
else
	Private PrecoBase := 0
endif

ValCalc:=PrecoBase
//ValCalc:= (ValCalc * Desconto)
if Acrescimo > 0
	ValCalc:=ValCalc  + (ValCalc * Acrescimo)
endif

_VarFora := ValCalc
//Calculo das aliquotas
//ValCalc := ValCalc / ( 1 - Aliquota) era aqui 30/10/07
//fim calculo das aliquotas

IF 		Estado = 'RS'
		ValCalc := ValCalc / ( 1 - Aliquota)
        ValCalc := ((ValCalc * LucroArb) * Aliquota) + ValCalc
        
elseif 	Estado $ Norte
		if Elegivel
			DBselectarea('SF7')
			//Dbsetorder(2)
			DbOrderNickName("ESTADO") 
			Dbseek(XFilial('SF7')+Estado)
			LucroArb := SF7->F7_MARGEM/100
			Aliquota := SF7->F7_ALIQINT/100
			ValC01:= (ValCalc / ( 1 - Aliquota)) //valor1
		    ValC02:= ValC01 * LucroArb    // valor2
		    ValC02:= ValC02 + ValC01     //valor3
		    ValC02:= ValC02 * Aliquota   // valor4
		    ValCalc:= ValCalc + ValC02
		else
			Aliquota := 7/100
			ValCalc := ValCalc * Aliquota
			ValCalc := _VarFora + ValCalc
		endif
else
		if Elegivel
			DBselectarea('SF7')
			Dbsetorder(2)
			Dbseek(XFilial('SF7')+Estado)
			LucroArb := SF7->F7_MARGEM/100
			Aliquota := SF7->F7_ALIQINT/100
		    ValC01:= (ValCalc / ( 1 - Aliquota)) //valor1
		    ValC02:= ValC01 * LucroArb    // valor2
		    ValC02:= ValC02 + ValC01     //valor3
		    ValC02:= ValC02 * Aliquota   // valor4
		    ValCalc:= ValCalc + ValC02
  		else
			Aliquota := 12/100
			ValCalc := _VarFora + ValCalc
		endif
endif

Restarea(_aAnt)

Return (ValCalc)

Static Function ajustaSX1()
*--------------------------
aAlias := Alias()

cPerg := cPerg + SPACE(LEN(Posicione('SX1',1,XFILIAL('SX1')+"00","X1_GRUPO"))-LEN(cPerg))

dbSelectArea("SX1")
dbSetOrder(1)
aRegs :={}

aAdd(aRegs,{cPerg,"01","Estado                   ?","","","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","12","",""})
aAdd(aRegs,{cPerg,"02","Data Tabela Base         ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})


For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(aAlias)

Return .t.

Static Function fCabec()
_nPag:=_nPag+ 1
nLin:=030
col :=100
oPrn:StartPage()
oPrn:SayBitmap( 0030, 0050, cBitMap, 1500,250 , , .T. )
oPrn:Say(nLin,1650,"Data do Relatorio:  " + DTOC(Ddatabase) + " Hora : " + Time()  +   "                            Pag:     " +strzero(_nPag,2) ,oFont5)  
nLin+=50
oPrn:Say(nLin,1650,"Tabela Base : " + RELTBV->Tabela   + ALLTRIM(MV_PAR01),oFont5 ) 
nLin+=50
oPrn:Say(nLin,1650,"Codigo : " + RELTBV->DA1_CODTAB  + "/" + alltrim(STR(YEAR(STOD(RELTBV->DE)))) ,oFont5)
nLin+=50
oPrn:Say(nLin,1650,"Vigencia : " + DTOC(STOD(RELTBV->DE)) + " ATษ " + DTOC(STOD(RELTBV->ATE)),oFont5)
nLin+=100
oPrn:Line(nLin,100,nLin,6000)
nLin+=50
oPrn:Say(nLin,100,Cabec2,oFont1)
col:=0900
For _x := 1 To Len(aCondPag)
	oPrn:Say(nLin,col,PadL(AllTrim(aCondPag[_x]),16),oFont1)
	col+=500
Next
nLin+=50
oPrn:Line(nLin,100,nLin,6000)
nLin+=50

Return
