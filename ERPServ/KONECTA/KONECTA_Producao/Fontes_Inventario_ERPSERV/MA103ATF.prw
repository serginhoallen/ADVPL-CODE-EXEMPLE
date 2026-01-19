#Include 'Totvs.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} MA103ATF
Ponto de Entrada para manipulação do aCols e altens enviados para 
Integração com Ativo Fixo
@author  Totvs
@since   21/05/2024
@obs 	 Konecta
@version P12
/*/
//-------------------------------------------------------------------

User Function MA103ATF()

Local aCab      := ParamIXB[1]
Local aItens    := ParamIXB[2]
Local nItem
Local cPoder3   := '1'
Local cGrpAtf   := POSICIONE("SB1",1,xFilial("SB1")+SD1->D1_COD,"B1_XGRPATF")
Local cHist     := POSICIONE("SNG",1,xFilial("SNG")+cGrpAtf,"NG_DESCRIC")
Local cCont     := POSICIONE("SNG",1,xFilial("SNG")+cGrpAtf,"NG_CCONTAB")
Local cTesPd3   := POSICIONE("SF4",1,xFilial("SF4")+SD1->D1_TES,"F4_PODER3")

If cTesPd3 == 'N'
   cPoder3 := '1'
ElseIf cTesPd3 == 'R'
   cPoder3 := '2'
Else
   cPoder3 := '3'
EndIf

//Adição de campos - SN1
aAdd(aCab,{"N1_GRUPO"   , cGrpAtf })
aAdd(aCab,{"N1_TPCTRAT" , cPoder3 })

//Adição de campos - SN3
For nItem:=1 to Len(aItens)
    aAdd(aItens[nItem],{"N3_HISTOR", SubsTring(cHist,1,40) })
    aAdd(aItens[nItem],{"N3_CCONTAB", cCont })
Next nItem

Return({aCab,aItens})
