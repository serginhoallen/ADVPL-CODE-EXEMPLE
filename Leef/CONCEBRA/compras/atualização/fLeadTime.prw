
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào ¦ fLeadTime ¦ Autor ¦Joao Elso dos Reis Vieira ¦Data ¦2019/07/04¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào¦Fonte para gravar as informacoes adicionais para leadtime	  ¦¦¦ 
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros ¦															  ¦¦¦
¦¦¦Arquivo: tabela para escrever (SC1,SC7,SCR,SF1)						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fLeadTime(gwArquivo)
	local aArea := GetArea()
	local gwFilial
	local gwFornece
	local gwLoja
	local gwNum
	local gwCodUser := RetCodUsr()
	local gwUser := UsrRetName(gwCodUser)
	
	local lLeadTime := getmv("MV_XLTIME",,.F.) //Habilitar gravar informacoes de LeadTime compras
	
	if !lLeadTime
		restArea(aArea)
		return
	endif
		
	if gwArquivo == "SC1"
		SC1->( recLock("SC1",.F.) )
		SC1->C1_XHREMI := time()
		SC1->( msUnlock() )
	endif
	
	if gwArquivo == "SF1"
		SF1->( recLock("SF1",.F.) )
		SF1->F1_XDTCLA := date()
		SF1->F1_XHRCLA := time()
		SF1->F1_XUSCLA := gwUser
		SF1->F1_XIDCLA := gwCodUser
		SF1->( msUnlock() )
	endif
	
	if gwArquivo == "SC7"
		gwFilial := SC7->C7_FILIAL
		gwFornece := SC7->C7_FORNECE
		gwLoja :=  SC7->C7_LOJA
		gwNum :=  SC7->C7_NUM
		
		DbSelectArea("SC7")
		SC7->(DbSetOrder(3))//C7_FILIAL, C7_FORNECE, C7_LOJA, C7_NUM, R_E_C_N_O_, D_E_L_E_T_

		SC7->(DbGoTop())

		if(SC7->(DbSeek(gwFilial + gwFornece + gwLoja+ gwNum )))
			while SC7->(!EoF()) .AND. SC7->(C7_FILIAL+C7_FORNECE+C7_LOJA+C7_NUM) == (gwFilial + gwFornece + gwLoja+ gwNum)
				SC7->( recLock("SC7",.F.) )
				SC7->C7_XHREMI := time()
				SC7->C7_XUID  := gwCodUser			 //Codigo do usuario logado
				SC7->C7_XUSER := gwUser		
				SC7->( msUnlock() )
				SC7->(DbSkip())
			enddo
		endif
	endif
		
	if gwArquivo == "SCR"
		SCR->( recLock("SCR",.F.) )
		SCR->CR_XHRAPV := time()
		SCR->( msUnlock() )
	endif
	
	restArea(aArea)
return