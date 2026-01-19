#INCLUDE 'PROTHEUS.CH'

User Function M310ITENS()

	Local cProg  := PARAMIXB[1]
	Local aItens := PARAMIXB[2]
	Local nx

	If Alltrim(cProg) == 'MATA140'
		For nx:=1 to Len(aItens)
			//ALERT("Passei")
			aadd(aItens[nx],{'D1_ZZGRUPO',Posicione("SB1",1,xFilial("SB1")+alltrim(aItens[1][2][2]),"B1_ZZGRUCT"),Nil})
		Next nx
	EndIf
Return(aItens)
