/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  TK271ABR    บAutor  Willian Wamser    บ Data ณ  20/01/22  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Esse ponto de entrada ้ executado ao acionar (clicar) no   บฑฑ
ฑฑบDesc.     ณ botใo "Alterar". O ponto de entrada permite tratamentos    บฑฑ
ฑฑบDesc.     ณ especํficos e de valida็ใo ao tentar incluir, alterar ou   บฑฑ
ฑฑบDesc.     ณ consultar um novo atendimento televendas, cancelando, se   บฑฑ
ฑฑบDesc.     ณ necessแrio, a abertura da janela de atendimento.           บฑฑ
ฑฑบFonte: TMKA271.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TK271ABR()
    Local lRet := .T.
    Local aUsuQAA:=U_UsuarQAA(RetCodUsr())
    PUBLIC TK271ABRHR:=""
  
    If(INCLUI .or. ALTERA)
        If(Len(aUsuQAA)=0)
            Aviso("Call Center","Nใo existe um recurso vinculado ao seu usuแrio. Por favor, verifique.",{"Ok"})
            lRet:=.F.
        
        ElseIf(aUsuQAA[1][2]=='' .or. Empty(aUsuQAA[1][2]))
            Aviso("Call Center","Nใo existe um produto de custo vinculado ao seu usuแrio no cadastro de Responsแveis/Usuแrios (QNCA070) no m๓dulo 36 - Controle de nใo conformidade. Por favor, verifique.",{"Ok"})
            lRet:=.F.
        Else
            aProdQAA:=U_ConsuSB1(aUsuQAA[1][2])
            If(aProdQAA[1][5]=0 .or. Empty(aProdQAA[1][5]))
                Aviso("Call Center","O produto de custo "+AllTrim(aProdQAA[1][1])+" - "+AllTrim(aProdQAA[1][2])+" vinculado ao seu usuแrio/responsแvel estแ com o custo de nใo conformidade com valor zero ou vazio. Por favor, verifique.",{"Ok"})
                lRet:=.F.
            EndIf
        EndIf

        If Paramixb[1] == 4
            TK271ABRHR:=Time()
        EndIf 
    EndIf

Return(lRet)
