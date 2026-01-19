#include "protheus.ch"


/*
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A290CAPP  ºAutor  ³Fabricio Cargnin    º Data ³  09/17/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function A290CAPP()
************************
Local nCalcPP	:=0
Local nPrazo
Local cProduto	:=PARAMIXB[1]
Local nCalcPP	:=PARAMIXB[1]
Local aSaveSB1	:=SB1->(GetArea())
Local cQuery	:=""
Local cPesos:=Alltrim(GETMV("MV_PESOS"))
Local aPesos:={}
Local nMeses:=0
Local i
Local lIntFil	:= SuperGetMV("VD_INTPCPF",.F.,.F.)  /// Define se a integração entre filiais está ou não ligada
Local nB3Media:=0

If lIntFil
	SB1->(DBSetOrder(1))
	If SB1->(DBSeek(xFilial("SB1")+cProduto))
		nPrazo := CalcPrazo(SB1->B1_COD,RetFldProd(SB1->B1_COD,"B1_LE","SB1"))
		
		For i:=1 to 12
			nMeses+=val(Substring(cPesos,i,1))
			aadd(aPesos,val(Substring(cPesos,i,1)))
		Next i

		cQuery += "SELECT  SUM(B3_Q01) B3_Q01, SUM(B3_Q02) B3_Q02, SUM(B3_Q03) B3_Q03, SUM(B3_Q04) B3_Q04, SUM(B3_Q05) B3_Q05, SUM(B3_Q06) B3_Q06,SUM(B3_Q07) B3_Q07, SUM(B3_Q08) B3_Q08, SUM(B3_Q09) B3_Q09, SUM(B3_Q10) B3_Q10, SUM(B3_Q11) B3_Q11, SUM(B3_Q12) B3_Q12 "
		cQuery += "FROM " + RetSqlName("SB3") + " SB3 "
		cQuery += "WHERE B3_FILIAL IN ('01','03') AND D_E_L_E_T_='' And B3_COD = '" + cProduto + "' "
	
		If Select("TMPTRB2") <> 0
			TMPTRB2->(dbCloseArea())
		End
		
		DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMPTRB2",.T.,.F.)
	
		For i := 1 To len(aPesos)
			nB3Media += &("TMPTRB2->B3_Q"+StrZero(i, 2))*aPesos[i]
		Next nX
		
		nB3Media:=nB3Media/nMeses
		
		nCalcPP:=( nB3Media * (nPrazo / 30 )) + CalcEstSeg( SB1->B1_ESTFOR )
		
		
	Endif
	
	RestArea(aSaveSB1)
Endif

Return nCalcPP


