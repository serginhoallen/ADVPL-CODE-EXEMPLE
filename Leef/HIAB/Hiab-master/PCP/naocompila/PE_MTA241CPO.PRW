User Function MTA241CPO()
Local nOpc := ParamIxb[1]
//Local _para2 := ParamIxb[2]
// Manipulação pelo usuário do aHeader e aCols para inclusão de campos na getdados.
Aviso("VARINFO(aCols)","Tamnaho acols =" +str(len(aCols[1])),{"Ok"})
Aviso("VARINFO(aHeader)","Tamanho "+str(len(aHeader)),{"Ok"})
/*aAdd(aHeader,{"Op.PickList",       "D3_OPPICKL",      "@9",  014,        0,  ".F.",  ".F.",  "C",    "", ""  ,})
acols:=array(1,len(Aheader)+1)
for LL:=1 to (len(aCols)-1)
    for II:=1 to len(aHeader) 
    	aCols[LL,II]:=Aheader[LL,II]
    Next 
Next LL 

aCols[1,len(Aheader)+1]:=.F.
*/
Return Nil


