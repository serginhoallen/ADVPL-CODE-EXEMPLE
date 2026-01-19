#Include 'rwmake.ch'


User Function ArgM030()

Local aArea    := GetArea()
Local aAreaSG2 := SG2->(GetArea())
Local aAreaSH1 := SH1->(GetArea())
Local aRet     := {}
Local cVal     := ''
Local nPos     := 0 

dbSelectArea('SG2')
dbSetOrder(1)
dbSeek(xFilial('SG2')+M->H6_PRODUTO+'01'+M->H6_OPERAC,.f.)

dbSelectArea('SH1')
dbSetOrder(1)
dbSeek(xFilial('SH1')+SG2->G2_RECURSO,.f.)

cVal  := Alltrim(Str((M->(H6_QTDPROD+H6_QTDPERD)*SG2->G2_TEMPAD)/SG2->G2_LOTEPAD))
//nPos  := At('.',cVal)
//cHora := StrZero(Val(SubStr(cVal,1,nPos-1)),3)
//cMin  := StrZero(      At('.',     StrZero(     Val("0."+(SubStr(cVal,nPos+1)))*6            ,4)                 )         ,2)  //multiplica por 6 para os minutos

nDuracao := Val(cVal) //cHora+':'+cMin

//Sugerir o tempo proporcional a quantidade produzida mais a perda.
//Sugerir a data e hora final utilizando ddatabase e time()
//Sugerir a data e hora inicial utilizando a função abaixo:


//PMSDTaskI(dFinish,cHoraFim,cCalend,nDuracao,cProjeto,cRecurso)
aRet := PMSDTaskI(M->H6_DATAFIN, M->H6_HORAFIN, SH1->H1_CALEND, nDuracao ) //,cProjeto,cRecurso)
 
RestArea(aAreaSH1)
RestArea(aAreaSG2)
RestArea(aArea)

M->H6_DATAINI := aRet[1]
M->H6_HORAINI := aRet[2]
M->H6_TEMPO   := A680Calc()

Return(.t.)