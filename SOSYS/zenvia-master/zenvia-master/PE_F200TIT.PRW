#INCLUDE "TOTVS.CH"     
#DEFINE  ALTERACAO  .F. 

User Function F200TIT()
	
	Local aArea := GetArea()
	Local aAreaSE1 := GetArea()
	Local lF200TIT := .F.
	Local nCRM := 0
	Local nValImp := 0
	Local lParcial := .F.
	Local oDetPagamento

	DbSelectArea("SE1")
	
	If !Eof()
		If (SE1->E1_SALDO == 0 .And. SE1->E1_TIPO == "BOL")
			RecLock("SE1",ALTERACAO)
				SE1->E1_ZENMTBX := SE5->E5_MOTBX
			MsUnlock()

			QOut( "[INFO][ZENVIA] [F200TIT] [" + DtoC( Date() ) + "] " + " [" + ZENMS() + "];" + SE1->( E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO + E1_CLIENTE + E1_LOJA ))
		EndIf
	EndIf

	cBusca:= ""
	IIF( Select('TMPSE5')  !=0, TMPSE5->(DbCLoseArea()  ), )	
	cBusca := "SELECT E5_FILIAL,E1_PREFIXO,E5_PREFIXO,E1_NUM,E5_NUMERO,E5_CNABOC,E5_VALOR " // validar E5_VALOR
	cBusca += "FROM SE1010 E1 INNER JOIN SE5010 E5 ON E1_PREFIXO=E5_PREFIXO AND E1_NUM=E5_NUMERO "
	cBusca += "WHERE E1.D_E_L_E_T_ <> '*' AND E5.D_E_L_E_T_ <> '*' AND E5_CNABOC='06' AND E1_NUM='"+SE1->E1_NUM+"' AND E1_PREFIXO = '"+SE1->E1_PREFIXO+"'"
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cBusca), "TMPSE5", .T., .T. ) 
		
	If AllTrim(TMPSE5->E5_CNABOC) == "06" .AND. AllTrim(TMPSE5->E5_FILIAL) <> '06' .AND. AllTrim(cOcorr) <> '93'
		ConOut("Chamando EnvFat")
		lF200TIT := .T.
		IIF(ExistBlock("ENVFAT"),U_ENVFAT(.F.,lF200TIT),lF200TIT := .F.) // Chama o fonte para enviar dados do invoice.
		lF200TIT := .F.

		If SE1->E1_PREFIXO == 'SVA' .OR. SE1->E1_PREFIXO == 'RSP' .OR. SE1->E1_PREFIXO == 'RPS' //.OR. SE1->E1_PREFIXO == 'FAT' .OR. SE1->E1_PREFIXO == 'SUB' // Sem serviço de renegociação
			/*If SE1->E1_PREFIXO == 'FAT'
				DbSelectArea("FI7")
				DbSetOrder(2)//Filial+PRFDES+NUMDES+PARDES+TIPORI
				If dbseek( xFilial("FI7") + 'FAT' + SE1->E1_NUM + SE1->E1_PARCELA + 'NF ' )
					dbSelectArea("SE1")
					dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO 
					If dbSeek( xFilial("SE1") + FI7->FI7_PRFORI + FI7->FI7_NUMORI + FI7->FI7_PARORI + FI7->FI7_TIPDES )
						cPedido := SE1->E1_PEDIDO
					EndIf 
					FI7->(dbCloseArea())
				EndIf 
			Else */
				cPedido := SE1->E1_PEDIDO
			//EndIf 
			dbSelectArea("SC5") // Verifica se é CRM ou Chargify
			dbSetOrder(1) // C5_FILIAL + C5_NUM
			If dbSeek( xFilial("SC5") + cPedido )
				If SC5->C5_ZENCHVU <> 0 
					nValImp := SE1->E1_CSLL+SE1->E1_COFINS+SE1->E1_PIS+SE1->E1_IRRF
					If (M->NVALREC-nValImp) == SE1->E1_VALOR // Caso o pagamento seja completo
						lParcial := .F.
					Else
						If M->NVALREC < (SE1->E1_VALOR - SE1->E1_VALLIQ)
							lParcial := .T.
						Else 
							lParcial := .F.
						EndIf 
					EndIf 
					nCRM := SC5->C5_ZENCHVU
					ConOut("Pagamento CRM: " + AllTrim(Str(nCRM)))
					oDetPagamento := detectarPagamentoCRM():new(SE1->E1_NUM ,;
															 SE1->E1_PREFIXO,;
															 SE1->E1_ZENCTRO,;
															 SE1->E1_VENCTO ,;
															 nCRM           ,;
															 lParcial	    ,;
															 M->NVALREC     ,;
															 SE1->E1_LINKBOL,;
															 SE1->E1_LINKFAT,;
															 SE1->E1_LINKNOT,;
															 SE1->E1_LINKXML )
					oDetPagamento:buscarFaturas()
					oDetPagamento:montarJson(oDetPagamento:aFaturas)
					freeobj(oDetPagamento)
				EndIf 
			EndIf
		EndIf  
		RestArea(aAreaSE1)	
		RestArea( aArea )
	endif 
Return NIL

Static Function ZENMS() 
	Local nHH, nMM , nSS, nMS := seconds() 

	nHH := int(nMS/3600) 
	nMS -= (nHH*3600) 
	nMM := int(nMS/60) 
	nMS -= (nMM*60) 
	nSS := int(nMS) 
	nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)+"."+strzero(nMS,3) 
