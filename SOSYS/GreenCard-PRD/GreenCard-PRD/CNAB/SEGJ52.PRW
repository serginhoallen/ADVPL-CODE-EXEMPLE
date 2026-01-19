#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SEGJ52S º Autor ³			         ºData  ³  01/07/2021 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para gravar dados registro J52 Cnab                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 		                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

USER FUNCTION SEGJ52()

Local cRetJ52  := ""


Local aAreaSE2   := SE2->(GetArea())
Local aAreaFK7   := FK7->(GetArea())
Local aAreaFKF   := FKF->(GetArea())
Local aAreaSA2   := SA2->(GetArea())

_cIDDOC := ""
_cBenefCod := ""
_cBenefLj  := ""
_cIDDOC := POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
_cBenefCod := POSICIONE("FKF",1,SE2->E2_FILIAL+_cIDDOC,"FKF_CEDENT")
_cBeneflJ  := POSICIONE("FKF",1,SE2->E2_FILIAL+_cIDDOC,"FKF_LOJACE")

IF (!EMPTY(_cBenefCod))
    cRetJ52 := IIf(Posicione("SA2",1, xFilial("SA2") + _cBenefCod+ _cBenefLj, "A2_TIPO")="F","1","2")
    cRetJ52 += STRZERO(VAL(Posicione("SA2",1, xFilial("SA2") + _cBenefCod+ _cBenefLj,"A2_CGC")),15)
    cRetJ52 += SUBSTR(Posicione("SA2",1, xFilial("SA2") + _cBenefCod+ _cBenefLj,"A2_NOME"),1,40)
Endif

RestArea(aAreaSA2)

IF (!EMPTY(_cBenefCod))    
    cRetJ52 += IIf(SA2->A2_TIPO="F","1","2")
    cRetJ52 += STRZERO(VAL(SA2->A2_CGC),15)
    cRetJ52 += SUBSTR(SA2->A2_NOME,1,40)
else
    cRetJ52 := IIf(SA2->A2_TIPO="F","1","2")
    cRetJ52 += STRZERO(VAL(SA2->A2_CGC),15)
    cRetJ52 += SUBSTR(SA2->A2_NOME,1,40)
    cRetJ52 += space(1)
    cRetJ52 += space(15)
    cRetJ52 += space(40)    
Endif

//cRetGPS := STRZERO(VAL(SE2->E2_RETINS),6)			                        // CODIGO DA RECEITA DO TRIBUTO (6)
//cRetGPS += IIF(EMPTY(SE2->E2_XTPIDE),"01",STRZERO(VAL(SE2->E2_XTPIDE),2))	// TIPO IDENTIF. CONTRIBUINTE (2)
//********cRetGPS += SUBSTR(Alltrim(SE2->E2_XGPS03),1,6 )			 // COMPETENCIA (6)
//cRetGPS += IIF(EMPTY(SE2->E2_XIDCONT),STRZERO(VAL(SM0->M0_CGC),14),STRZERO(VAL(SE2->E2_XIDCONT),14))	//IDENTIFICAÇÃO DO CONTRIBUINTE (14)
//cRetGPS += "17" //IDENTIFICAÇÃO DO TRIBUTO
//cRetGPS += SUBSTR(DTOS(SE2->E2_XPRAPUR),5,2)+SUBSTR(DTOS(SE2->E2_XPRAPUR),1,4) //COMPETENCIA (6)
//cRetGPS += STRZERO((SE2->E2_SALDO)*100,15)			//VALOR DO TRIBUTO (15)


//cRetGPS += STRZERO((SE2->E2_ACRESC)*100,15)			//ATUALIZAÇÃO MONETARIA (15)
//cRetGPS += SPACE(45)

RestArea(aAreaSA2)
RestArea(aAreaSE2)
RestArea(aAreaFKF)
RestArea(aAreaFK7)

Return(cRetJ52)
