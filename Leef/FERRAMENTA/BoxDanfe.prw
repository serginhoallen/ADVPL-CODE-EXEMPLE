nLfColIni:=000                                                        //vai receber o Inicio da coluna
nLfColFim:=nLfColIni+100                                              //vai receber o Final  da Coluna 

oDanLfColFime:Box(330,nLfColIni,353,nLfColFim)
oDanLfColFime:Say(339,nLfColIni+2,"VALOR DO FRETE",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+2,aTotais[06],oFont08:oFont)

nLfColIni:=nLfColFim
nLfColFim+=90

oDanLfColFime:Box(330,nLfColIni,353,nLfColFim)
oDanLfColFime:Say(339,nLfColIni+2,"VALOR DO SEGURO",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+2,aTotais[07],oFont08:oFont)

nLfColIni:=nLfColFim
nLfColFim+=100

oDanLfColFime:Box(330,nLfColIni,353,nLfColFim)
oDanLfColFime:Say(339,nLfColIni+4,"DESCONTO",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+4,aTotais[08],oFont08:oFont)

nLfColIni:=nLfColFim
nLfColFim+=190   //  225

oDanLfColFime:Box(330,nLfColIni,353,nLfColFim)
oDanLfColFime:Say(339,nLfColIni+5,"OUTRAS DESP. ACESSÓRIAS",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+5,aTotais[09],oFont08:oFont)

nLfColIni:=nLfColFim
nLfColFim+=86

oDanLfColFime:Box(330,nLfColIni,353,500)
oDanLfColFime:Say(339,nLfColIni+2,"VALOR DO IRRF",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+2,cJomIrrf,oFont08:oFont)

nLfColIni:=nLfColFim
nLfColFim+=86

oDanLfColFime:Box(330,nLfColIni,353,nLfColFim)
oDanLfColFime:Say(339,nLfColIni+2,"VALOR DO IPI",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+2,aTotais[10],oFont08:oFont)

nLfColIni:=nLfColFim
nLfColFim+=103

oDanLfColFime:Box(330,nLfColIni,353,nLfColFim)
oDanLfColFime:Say(339,nLfColIni+6,"VALOR TOTAL DA NOTA",oFont08N:oFont)
oDanLfColFime:Say(349,nLfColIni+6,aTotais[11],oFont08:oFont)
