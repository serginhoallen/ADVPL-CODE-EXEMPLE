#include "Protheus.ch"

User Function FB906FAT( cTabela )     
   // Leef - Machado - Manutenção efetuada - 26/07/19
   // Chamado 42513         
   // Ajustada inclusão para utilizar dados da tela e não da tabela (que ainda nao foi gravada)
   // -----------------------------------------------
	Local cRet := ""
	local cnaclient:=""
	If cTabela == "CNB"
		
		If FWIsInCallStack( "CNTA300" )
		   cnaclient:=FWFldGet( "CNA_CLIENT")
		   if empty(cnaclient)
		      alert("INFORME O CLIENTE NA ABA PLANILHAS ANTES DE SELECIONAR A OPERAÇÃO !")  // leef
		   ENDIF   
			if INCLUI         
				cRet := MaTesInt(2,FWFldGet( "CNB_OPER"),FWFldGet("CNA_CLIENT"),FWFldGet("CNA_LOJACL"),"C",FWFldGet( "CNB_PRODUT"))    // leef
			else 
				cRet := MaTesInt(2,FWFldGet( "CNB_OPER"),FWFldGet("CNA_CLIENT"),FWFldGet("CNA_LOJACL"),"C",FWFldGet( "CNB_PRODUT"))
			endif
		Else
			
			cRet := MaTesInt(2,FWFldGet( "CNB_OPER"),M->CNA_CLIENTE,M->CNA_LOJACL,"C",FWFldGet( "CNB_PRODUT"),"CNB_TS")
		Endif
		
	ElseIf cTabela == "SC6"
		cRet := MaTesInt(2,aCols[N][11],M->C5_CLIENT,M->C5_LOJAENT,If(M->C5_TIPO$'DB',"F","C"),aCols[N][3],"C6_TES")
	Endif
	
Return cRet