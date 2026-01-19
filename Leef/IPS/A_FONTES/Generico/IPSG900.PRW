

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSG900   ºAutor  ³ FERNANDO MAZZAROLO º Data ³  09/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca as informacoes de banco agencia e conta do fornecedor ±±
±±º          ³ NA PASTA LOGISTICA                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ fabrica  - controle de coleta - adinatamentos             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSG900()
	Local aXbco:={}    
	local nPosBco:=0
	aadd(aXbco,{"001","34150","3293"})
	aadd(aXbco,{"237","37087","0013761"})
	aadd(aXbco,{"041","0670","180299710"})
	aadd(aXbco,{"341","1444","00030"})
	//SE POSICIONA NO CADASTRO DE FORNECEDOR
	DbSelectArea("SA2")
	DbSetOrder(1)
	If DbSeek(xFilial("SA2")+M->ZF8_CODFOR+M->ZF8_LOJA,.F.)
		M->ZF8_BANCOD := SA2->A2_BANCOL
		M->ZF8_AGENCD := SA2->A2_AGENCOL
		M->ZF8_DVAGED := SA2->A2_DVAGDEP  
		M->ZF8_NUMCOD := SA2->A2_NUMCODE
		M->ZF8_DVCOND := SA2->A2_DVCONDE
	    nPosBco:=AScan(aXbco,{|x| AllTrim(x[1]) == alltrim(SA2->A2_BANCOL)})
		if nPosBco == 0
		   nPosBco:=4
		endif
		M->ZF8_BANCO  := PADR(aXbco[nPosBco,1], LEN(ZF8->ZF8_BANCO))
		M->ZF8_AGENCI := PADR(aXbco[nPosBco,2], LEN(ZF8->ZF8_AGENCI))
		M->ZF8_CONTA  := PADR(aXbco[nPosBco,3], LEN(ZF8->ZF8_CONTA))
	EndIf
	DbSelectArea("SX7")
Return(M->ZF8_CODFOR)
