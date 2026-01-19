#Include 'rwmake.ch'


User Function ArgF160()

Local cVal := Alltrim(Str((M->(H6_QTDPROD+H6_QTDPERD)*SG2->G2_TEMPAD)/SG2->G2_LOTEPAD))
Local nPos := At('.',cVal)

cHora := StrZero(Val(SubStr(cVal,1,nPos-1)),3)
cMin := StrZero(      At('.',     StrZero(     Val("0."+(SubStr(cVal,nPos+1)))*6            ,4)                 )         ,2) //multiplica por 6 para os minutos


Return(cHora+':'+cMin)