/*
Eventos de chamada do Ponto de Entrada
If ExistBlock("FA090POS")
    aDados := ExecBlock("FA090POS",.F.,.F.,{cBco090, cAge090, cCta090, cCheq090})
    cBco090 := aDados[1]
    cAge090 := aDados[2]
    cCta090 := aDados[3]
    cCheq090 := aDados[4]
    SE2->(dbGoTo(nSalvRec))
Endif
*/

#Include "Protheus.ch"
User function FA090POS()
	Local aZArea := Getarea()
	Local aDados := {}
	aadd(aDados,ParamIxb[1])
	aadd(aDados,ParamIxb[2])
	aadd(aDados,ParamIxb[3])
	aadd(aDados,ParamIxb[4])
	aDados[1]:= "000"
	aDados[2]:= "00000" 
	aDados[3]:= "0000000000"
	RestArea( aZArea )
Return(aDados)

