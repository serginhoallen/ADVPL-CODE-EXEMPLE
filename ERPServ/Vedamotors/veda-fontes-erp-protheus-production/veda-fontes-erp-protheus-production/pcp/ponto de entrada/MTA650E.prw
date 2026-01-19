#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MTA650I    º Autor ³ Adriano           º Data ³  30/05/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Envia Workflow qdo H4_VIDAACU > H4_VIDAUTI                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA650                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MTA650E                           
Local lRet :=.T.

	/// Verifica se OP não gerou necessidade em outra filial e se na filial a OP não foi gerada


    Z08->(DBSetorder(2))
    If Z08->(DBSeek(xFilial("Z08")+xFilial("SC2")+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))) /// Filial + Filial Origem + OP
       If !Empty(Z08->Z08_STATUS)
          Aviso("Integração de Filiais","A OP selecionada gerou a OP "+Z08->Z08_OPDEST+" na filial "+Z08->Z08_FILDES+". Exclua a OP na filial destino antes de continuar!",{"Voltar"}) 
          lRet:=.F.
       Endif
    Endif
	
	
	/// Fim tratativa filiais

    
	//Verificando a existencia de ferramentas para o produto
	cProduto := SC2->C2_PRODUTO
	cNum     := SC2->C2_NUM
	cQry := ""
	cqry += "SELECT G2_FERRAM FROM SG2010 "
	cQry += "WHERE D_E_L_E_T_ <> '*' AND G2_PRODUTO = '" + cProduto + "' AND G2_FERRAM <> '' "

	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	
	TCQUERY cQry NEW ALIAS "QRY"
	
	DbGotop()
	
	While !EOF()
	    acuatu   := 0
	    vidauti    := 0
	    qtdprod  := 0
		DbSelectArea("SH4")
		DbSetOrder(1)
		
		if DbSeek(xFilial("SH4")+QRY->G2_FERRAM)  
			acuatu := SH4->H4_VIDAACU
			vidauti := SH4->H4_VIDAUTI
			RECLOCK("SH4",.F.)
			//Guardando Quantidade da OP
			qtdprod := SC2->C2_QUANT	
			//Verificando se o Produto é UN OU ML
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+SC2->C2_PRODUTO)
			if SB1->B1_UM == "ML"
				qtdprod := qtdprod * 1000		
			endif	
			
			SH4->H4_VIDAACU := SH4->H4_VIDAACU - 	qtdprod
			MSUnlock()
		endif	
		DbSelectArea("QRY")
	    DbSkip()
	End

Return(lRet)  