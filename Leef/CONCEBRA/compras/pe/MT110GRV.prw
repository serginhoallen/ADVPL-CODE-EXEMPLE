#INCLUDE "PROTHEUS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110GRV  ¦ Autor ¦ 			      ¦ Data ¦ 2018/08/03 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao¦Function A110GRAVA - Função da Solicitação de Compras	  ¦¦¦
¦¦¦responsavel pela gravação das SCs.									  ¦¦¦										 			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ No laco de gravação dos itens da SC na funcao A110GRAVA, executado 	  ¦¦¦
¦¦¦após gravar o item da SC, a cada item gravado da SC o ponto é executado¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function MT110GRV
	local lSCEme := getmv("MV_XSCEME",,.F.)
	local aArea := GetArea()
	local lLeadTime := getmv("MV_XLTIME",,.F.)
	//Trocar o tipo para caractere
	if Type("grvTpSoli") <> "C"
		grvTpSoli := ALLTRIM(str(grvTpSoli))
	endif

	if lSCEme
		reclock("SC1",.F.)
		SC1->C1_XTPSOLI := grvTpSoli
		MsUnlock()
	endif

	//Escrever informacoes de LeadTime
	if lLeadTime
		u_fLeadTime("SC1")
	endif

	restArea(aArea)
return

