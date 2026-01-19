#include 'protheus.ch'
#include 'parmtype.ch'

// PE para alterar data d e vencimento para 5 dias após o lançmento da NF
// Chamado 67993
// Leef - Douglas Bittencourt - 03/11/2023

User Function MT100GE2()

	Local nOpc := PARAMIXB[2]

	If nOpc == 1 //.. inclusao
		If empty(SE2->E2_PARCELA) .or.  SE2->E2_PARCELA = "1"
			SE2->E2_VENCTO  := DAYSUM(date(),5)
			SE2->E2_VENCREA := DAYSUM(date(),5)
		Endif
	Endif

Return(Nil)
