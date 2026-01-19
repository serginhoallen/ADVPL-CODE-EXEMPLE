#INCLUDE "PROTHEUS.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ FA070TIT  ¦ Autor ¦            ¦ Data ¦ 2019/10/07   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO¦O ponto de entrada FA070TIT sera executado apos a          ¦¦¦
¦¦¦confirmacao da baixa do contas a receber.					          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Confirma baixa a receber											  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function FA070TIT

Local lRet := .T.
/*
Trocar o parametro de baixa automatica 
quando originado da customização Open Road X Protheus

Informe "Sim" se deseja gerar cheque para devolução do adiantamento na opção
"Contas Pagar/Geração Cheque/Juntar",ou "Não" quando a devolução for efetuada em dinheiro.

Utilizado PARA os Adiantamentos de Recebimento
*/
if  ISINCALLSTACK("U_FBAIXA")
	MV_PAR08 := 2
endif

Return lRet