#include "PROTHEUS.CH"

// Gera boletos PDF para os títulos originais das FAT's canceladas

User Function CancFats()

    Local cQuery     := ''
	//Local cContrato	 := ''	  
	//Local nValRSP    := 0
	//Local nValSVA	 := 0		  		      
	//Local nValReneg  := 0      
	//Local cEmissao   := ''		  
	//Local cVencto    := ''   	    
	//Local cNfse		 := ''	  
	//Local aBol_NFSe  := {}      
	//Local aLinkFat   := {}        
	//Local cFormPag	 := ''	  
	//Local cSvaNumber := ''      
	//Local nCRM		 := 0
	Local	lRetFina460 := .t.	// Retorno do Fina460
	Private	lMsHelpAuto := .t.  // se .t. direciona as mensagens de help
	Private	lMsErroAuto := .f.	//necessario a criacao, pois sera  

	RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), ) 
    cQuery := "SELECT  DISTINCT E1_NUMLIQ, E1_NUMBOR,E1_NUM, E1_CLIENTE FROM SE1010 WHERE E1_NUM IN ('FAT000KI9','FAT000KIA','FAT000KMT','FAT000KMS','FAT000L7X')"
    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_FAT", .F., .T.) // Pesquisa pelas FAT os títulos originais

    While T_FAT->(!eof())
		cLiq := ''
		cLiq := T_FAT->E1_NUMLIQ
		If !Empty(cLiq)
			FINA460(, , , 5, , cLiq) // Exclusão 

			FI2->( DbSelectArea("FI2") )
			FI2->( DbGotop() )
			If FI2->( RecLock("FI2", .T. ) )
				FI2->FI2_FILIAL := '01'
				FI2->FI2_OCORR  := '02'
				FI2->FI2_DESCOC := 'PEDIDO DE BAIXA'
				FI2->FI2_PREFIX := 'FAT'
				FI2->FI2_TITULO := T_FAT->E1_NUM
				FI2->FI2_TIPO   := 'NF'
				FI2->FI2_CODCLI := T_FAT->E1_CLIENTE 
				FI2->FI2_LOJCLI := '01'
				FI2->FI2_GERADO := '2'
				FI2->FI2_NUMBOR := T_FAT->E1_NUMBOR
				FI2->FI2_CARTEI := '1'
				FI2->FI2_DTOCOR := StoD('20221214')
				FI2->FI2_MSFIL  := '0101'
				FI2->FI2_MSEMP  := '01'
				FI2->( MsUnlock() )
			  
			ELSE
				cONoUT('FAT NAO DELETADA')
			eNDiF 
		else
			ConOut('Num liq nao encontrado')
		EndIf  
		T_FAT->(dbskip())
    EndDo 
	RpcClearEnv()
Return
