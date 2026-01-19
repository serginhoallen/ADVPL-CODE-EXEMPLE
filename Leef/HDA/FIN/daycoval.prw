#include 'totvs.ch'
#include 'rwmake.ch'
#include 'protheus.ch'

user function DayCoval(tipo)     
Local emissao,valor := space(1)
Local xRet := ""

                                   

DO CASE
    CASE tipo == "1"
        xret := ""
        xRet := STRZERO(val(FBUSCACPO("SF2",1,xFilial("SE1")+SE1->E1_NUM+SE1->E1_PREFIXO,"F2_DOC")),15)
    CASE tipo == "2"
        xret := 0
        //ntam := len(FBUSCACPO("SF2",1,xFilial("SE1")+SE1->E1_NUM+SE1->E1_PREFIXO,"F2_VALMERC"))
        valor := FBUSCACPO("SF2",1,xFilial("SE1")+SE1->E1_NUM+SE1->E1_PREFIXO,"F2_VALFAT")
        xret := strzero((valor*100),13)
    CASE tipo == "3"
        xret := ""
        emissao :=  DTOS(FBUSCACPO("SF2",1,xFilial("SE1")+SE1->E1_NUM+SE1->E1_PREFIXO,"F2_EMISSAO"))
        xRet := right(emissao,2)+SUBSTR(emissao,5,2)+left(emissao,4)
    CASE tipo == "4"
        xret := ""
        xRet := FBUSCACPO("SF2",1,xFilial("SE1")+SE1->E1_NUM+SE1->E1_PREFIXO,"F2_CHVNFE")
    case tipo == "5"
         xret := ""
         xret :=RIGHT(SE1->E1_PREFIXO,1) + RIGHT(Alltrim(SE1->E1_NUM),6) + iif(!empty(SE1->E1_PARCELA),  SE1->E1_PARCELA,"")
Endcase            

Return(xRet)