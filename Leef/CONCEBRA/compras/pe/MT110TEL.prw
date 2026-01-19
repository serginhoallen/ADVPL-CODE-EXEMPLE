#INCLUDE "PROTHEUS.CH"


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110TEL  ¦ Autor ¦ 			      ¦ Data ¦ 2018/08/03 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao¦ Function A110INCLUI, A110ALTERA, A110EXCLUI e A110DELETA  ¦¦¦
¦¦¦Funções da Solicitação de Compras responsáveis pela inclusão, alteração¦¦¦ 
¦¦¦exclusão e cópia das SCs.Este ponto tem a finalidade de manipular o 	  ¦¦¦
¦¦¦cabeçalho da Solicitação de Compras permitindo a inclusão e alteração  ¦¦¦	
¦¦¦de campos. 												 			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦MT110TEL  ¦ Manipulação do Cabeçalho da Solicitação de Compras 		  ¦¦¦
¦¦¦( < oDlgNewDialog> , < aPosGet> , < nOpcX> , < nReg> ) --> Nil		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function MT110TEL      
	Local oNewDialog := PARAMIXB[1] //Objeto da Dialog da Solicitação de Compras
	Local aPosGet    := PARAMIXB[2] //Array contendo a posicao dos Gets da Solicitacao de Compras
	Local nOpcx      := PARAMIXB[3]	//Opção selecionada na solicitacao de compras (Inclusao,4 Alteracao, Exclusao e Consulta)
	//Local nReg       := PARAMIXB[4]	//Numero do recno do registro da solicitacao de compras selecionada.
	Local nLinha := 65 // Terceira linha

	local lSCEme := getmv("MV_XSCEME",,.F.)
	Local Itens := ""
	Local aCombo := {"NORMAL","EMERGENCIAL"}
	local lCombo := .T.
	local cTpSoli := ""
	Public grvTpSoli := 1

	if lSCEme

		cTpSoli := aCombo[grvTpSoli]
		//Vizualizar
		if nOpcx == 2
			grvTpSoli := val(SC1->C1_XTPSOLI)
			cTpSoli := aCombo[grvTpSoli]
			lCombo := .F.
		endif
		if nOpcx == 4
			grvTpSoli := val(SC1->C1_XTPSOLI)
			cTpSoli :=  aCombo[grvTpSoli]
		endif

		@ nLinha,aPosGet[1,1]  SAY 'Tp Solicitação' PIXEL SIZE 50,09 Of oNewDialog
		@ nLinha-1,aPosGet[1,2]  MSCOMBOBOX Itens VAR cTpSoli ITEMS aCombo PIXEL SIZE 55,08 Of oNewDialog  WHEN lCombo On Change fComboBox(cTpSoli,aCombo)

	endif

return 

static function fCombobox(cTpSoli,aCombo)
	grvTpSoli := aScan(aCombo,cTpSoli)
return
