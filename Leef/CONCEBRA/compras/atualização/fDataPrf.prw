#Include "PROTHEUS.CH"   
user function fDataPrf
	local aArea := getArea()
	local nFilial := SC7->C7_FILIAL
	Local nPedido := SC7->C7_NUM
	Local oButton1
	Local oButton2
	Local oGet1 
	Local cGet1 := nFilial
	Local oGet2
	Local cGet2 := nPedido
	Local oGet3 
	Local dGet3 := SC7->C7_DATPRF
	Local oGet4

	Local oPanel1
	Local oSay1
	Local oSay2
	Local oSay3
	Local oSay4

	private dGet4 := Date()

	Static oDlg


	if(SC7->C7_QUJE >= SC7->C7_QUANT)
		MsgStop("Item: "+SC7->C7_ITEM+" Pedido: "+SC7->C7_NUM+" já encerrado.","fDataPrf")
		restarea(aArea)
		return
	endif
	if !Empty(SC7->C7_RESIDUO)
		MsgStop("Item: "+SC7->C7_ITEM+"Pedido: "+SC7->C7_NUM+" com eliminacao de residuo.","fDataPrf")
		restarea(aArea)
		return
	endif



	DEFINE MSDIALOG oDlg TITLE "Previsao de Entrega" FROM 000, 000  TO 200, 500 COLORS 0, 16777215 PIXEL

	@ 000, 000 MSPANEL oPanel1 PROMPT "oPanel1" SIZE 250, 100 OF oDlg COLORS 0, 16777215 RAISED
	@ 015, 012 SAY oSay1 PROMPT "Filial:" SIZE 012, 007 OF oPanel1 COLORS 0, 16777215 PIXEL
	@ 015, 027 MSGET oGet1 VAR cGet1 SIZE 060, 010 OF oPanel1 COLORS 0, 16777215 READONLY PIXEL 
	@ 015, 098 SAY oSay2 PROMPT "Pedido:" SIZE 020, 007 OF oPanel1 COLORS 0, 16777215 PIXEL
	@ 015, 127 MSGET oGet2 VAR cGet2 SIZE 060, 010 OF oPanel1 COLORS 0, 16777215 READONLY PIXEL 
	@ 037, 012 SAY oSay3 PROMPT "Data de Previsao:" SIZE 043, 007 OF oPanel1 COLORS 0, 16777215 PIXEL
	@ 037, 060 MSGET oGet3 VAR dGet3 SIZE 060, 010 OF oPanel1 COLORS 0, 16777215 READONLY PIXEL 
	@ 060, 012 SAY oSay4 PROMPT "Nova Data de Entrega:" SIZE 060, 008 OF oPanel1 COLORS 0, 16777215 PIXEL
	@ 060, 072 MSGET oGet4 VAR dGet4 SIZE 060, 010 OF oPanel1 COLORS 0, 16777215 PIXEL
	@ 080, 025 BUTTON oButton1 PROMPT "Okay" SIZE 037, 012 OF oPanel1 PIXEL  ACTION u_fAPreEnt(nFilial,nPedido,dGet4)
	@ 081, 187 BUTTON oButton2 PROMPT "Cancel" SIZE 037, 012 OF oPanel1 PIXEL  ACTION oDlg:end()

	ACTIVATE MSDIALOG oDlg CENTERED



	restarea(aArea)
return


user Function fAPreEnt(nFilial,nPedido,dNovPre)
	local lVal := .T.
	local dDataPrv := StoD("")
	
	
	default nFilial := ''
	default nPedido := ''

	DBSELECTAREA("SC7")
	SC7->(DBGOTOP())
	SC7->(DBSETORDER(1))
	
	if dGet4 < date()
		MsgStop("Nao e possivel inserir uma Data de Entrega inferior a Data de Hoje","Data de entrega inferior a data atual (fDataPrf)")
		return
	endif
	
	BEGIN TRANSACTION
		if SC7->(DbSeek(nFilial + nPedido)) 
			gwFornece := SC7->C7_FORNECE 
			gwLoja :=  SC7->C7_LOJA
			
			while !SC7->(EoF()) .AND. (SC7->(C7_FILIAL + C7_NUM) == nFilial + nPedido) .AND. (SC7->C7_QUANT > SC7->C7_QUJE) .AND. SC7->C7_RESIDUO == ' '
				dDataPrv := SC7->C7_DATPRF
				
				RecLock("SC7",.F.)
				SC7->C7_DATPRF := dNovPre
				if Empty(SC7->C7_XDATPRF )
					SC7->C7_XDATPRF := dDataPrv
				endif
				MsUnlock()
				
				SC7->(DbSkip())
			enddo
		endif
	END TRANSACTION

	if(lVal)
		MsgInfo("Datas alteradas com sucesso.","RCOMA006")
	endif
	
	DbSelectArea("ZZ5")
	ZZ5->(DbSetOrder(1)) //ZZ5_FILIAL, ZZ5_NUM, ZZ5_PARCELA, ZZ5_FORNECE, ZZ5_LOJA, R_E_C_N_O_, D_E_L_E_T_
	
	if ZZ5->(DbSeek(nFilial + nPedido))
		U_fGrvCond(nFilial, nPedido,gwFornece,gwLoja,2) //Altera
	else
		U_fGrvCond(nFilial, nPedido,gwFornece,gwLoja,1)//Inclui
	endif
	
	oDlg:end()
Return
