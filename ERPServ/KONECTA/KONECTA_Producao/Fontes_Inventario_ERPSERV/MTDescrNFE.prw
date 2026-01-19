#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTDescrNFEºAutor  ³Felipe de Castro    º Data ³  17/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Descricao da NF eletronica                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Uranet                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function MTDescrNFE()

Local cDocto:= PARAMIXB[1]

Local cSerie:= PARAMIXB[2]

Local cCliente:= PARAMIXB[3]

Local cloja:= PARAMIXB[3]

Local _nValPis := 0
Local _nValCof := 0
Local _nValCsl := 0

SF2->(DBSETORDER(1))
SF2->(DBSEEK(XFILIAL("SF2")+cDocto+cSerie))

SD2->(DBSETORDER(3))
SD2->(DBSEEK(XFILIAL("SD2")+cDocto+cSerie))
_CDESC:=alltrim(Posicione("SC5",1,xFilial("SC5")+SD2->D2_PEDIDO,"C5_XDESNFE"))

if SF2->F2_VALIRRF>0
	SFT->(DBSEEK(XFILIAL("SFT")+"S"+cSerie+cDocto))
	_Cdescomp:="|Imposto de Renda Retido na Fonte - "+alltrim(str(SFT->FT_ALIQIRR))+"% = R$ "+alltrim(Transform(SF2->F2_VALIRRF,"@E 999,999,999.99")) //Alterei str(SF2->F2_VALIRRF) para Transform(SF2->F2_VALIRRF,"@E 999,999,999.99")
	_CDESC+=_Cdescomp
endif
/*
if SF2->F2_VALIMP5>0 .AND. SF2->F2_VALIMP6>0
_cimpcof:="|Retenção de 4,65% conf. Lei 10.833/03 = R$ "+alltrim(str(SF2->F2_VALIMP5+SF2->F2_VALIMP6))
_CDESC+=_cimpcof
endif
*/
// Alteracao feito por Robson Mazzarotto para buscar os valores dos impostos no titulo

SE1->(DBSETORDER(1))
IF SE1->(DBSEEK(XFILIAL("SE1")+cSerie+cDocto+"   "+"PI-"))
	_nValPis := SE1->E1_VALOR
	IF SE1->(DBSEEK(XFILIAL("SE1")+cSerie+cDocto+"   "+"CF-"))
		_nValCof := SE1->E1_VALOR
		IF SE1->(DBSEEK(XFILIAL("SE1")+cSerie+cDocto+"   "+"CS-"))
			_nValCsl := SE1->E1_VALOR
			_cimpcof:="|Retenção de 4,65% conf. Lei 10.833/03 = R$ "+alltrim(Transform(_nValPis+_nValCof+_nValCsl,"@E 999,999,999.99")) //Alterei de str(_nValPis+_nValCof+_nValCsl) para Transform(_nValPis+_nValCof+_nValCsl,"@E 999,999,999.99") 
			_CDESC+=_cimpcof
		endif
	endif
ENDIF

Return(_CDESC)
