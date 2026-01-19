#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  Qn040Aut    บAutor  Willian Wamser    บ Data ณ  26/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Permite que usuแrios que nใo sใo responsแveis pela FNC     ฐฑฑ
ฑฑบDesc.     ณ possam efetuar manuten็ใo e incluir Plano de A็ใo na FNC.  ฐฑฑ
ฑฑบFonte: QNCA040.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Qn040Aut()

    Local lRetorno := .T.
    Local aUsuQAA:=U_UsuarQAA(RetCodUsr())

    If(Len(aUsuQAA)=0)
		Aviso("FNC","Nใo existe um recurso vinculado ao seu usuแrio. Por favor, verifique.",{"Ok"})
		lRetorno:=.F.
	
	ElseIf(aUsuQAA[1][2]=='' .or. Empty(aUsuQAA[1][2]))
		Aviso("FNC","Nใo existe um produto de custo vinculado ao seu usuแrio no cadastro de Responsแveis/Usuแrios (QNCA070) no m๓dulo 36 - Controle de nใo conformidade. Por favor, verifique.",{"Ok"})
		lRetorno:=.F.
	Else
		aProdQAA:=U_ConsuSB1(aUsuQAA[1][2])
		If(aProdQAA[1][5]=0 .or. Empty(aProdQAA[1][5]))
			Aviso("FNC","O produto de custo "+AllTrim(aProdQAA[1][1])+" - "+AllTrim(aProdQAA[1][2])+" vinculado ao seu usuแrio/responsแvel estแ com o custo de nใo conformidade com valor zero ou vazio. Por favor, verifique.",{"Ok"})
			lRetorno:=.F.
		EndIf
	EndIf


Return lRetorno
