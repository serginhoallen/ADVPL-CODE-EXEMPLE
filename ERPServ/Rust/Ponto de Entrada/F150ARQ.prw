#Include 'TOTVS.CH'

/*/{Protheus.doc} F150ARQ
P.E. permite alterar o nome e extensão do arquivo de saída, 
gerado a partir da rotina Arquivos de Cobranças (FINA150).
@type Function
@author Marcos Cavalaro
@since 24/02/2021
@version 1.0
/*/
User Function F150ARQ()

Local cNomeArq:= PARAMIXB
Local cArq	  := "2BN"+ Day2Str(Date())+ Month2Str(Date())+"1"		// Nome Arq. conf. Manual

/*
Nomenclatura do Arquivo Remessa (Daycoval):
2BNDDMMS.TXT
2BN - Inicial do Arquivo (fixo)
DD - Dia em que o Arquivo foi gerado, ex.: 07
MM - Mes em que o Arquivo foi gerado, ex.: 02
S - Sequencial do Arquivo gerado, EX: 1 porque é o Primeiro do dia
.TXT - Extensão (Texto)
Ex.: 2BN07021.TXT
*/

If CBANCO == "707" // Daycoval

	// Se existe campo de controle de sequencia.
	If SEE->(FieldPos("EE_XDAYCOV")) > 0

		If LEFT(SEE->EE_XDAYCOV,7) == LEFT(cArq,7)

			cArq:= LEFT(SEE->EE_XDAYCOV,7)+SOMA1(RIGHT(SEE->EE_XDAYCOV,1))

		EndIf

		Reclock("SEE",.F.)
		SEE->EE_XDAYCOV := cArq
		Msunlock()

	Endif

	cNomeArq:= SUBSTR( cNomeArq ,1 ,RAT('\',cNomeArq) ) + cArq + ".TXT"

EndIf

Return cNomeArq
