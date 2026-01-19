#Include 'Protheus.ch'
//  Inlcuido para suprir a necessidade do Chamado 46871 - Assis em 02032020:1744
User Function MA103ATF()
Local aCab := ParamIXB[1]
Local aItens := ParamIXB[2]

//Adição de campos customizados - SN1
aAdd(aCab,{"N1_NSERIAL" , SD1->D1_NSERIAL })
aAdd(aCab,{"N1_DESCRIC" , LEFT(SD1->D1_DESCRI,50)})

/* Adição de campos customizados - SN3
For nItem:=1 to Len(aItens)
aAdd(aItens[nItem],{"N3_CLVLCON", SD1->D1_CLVL })
Next nItem
*/

Return({aCab,aItens})