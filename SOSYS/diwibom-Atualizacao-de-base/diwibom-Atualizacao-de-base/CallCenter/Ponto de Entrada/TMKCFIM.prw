#Include 'Protheus.ch'

User Function TMKCFIM(cCodigo)

Local cCliente := M->ACF_CLIENTE
LOcal cLoja    := M->ACF_LOJA
Local cOpcao   := M->ACF_OPERA

//Select no ACG para buscar os títulos

If cOpcao == "2"  .or.  cOpcap == "3"  // cobrança //Encerramento

	DbSelectArea("ACG")//ACG_FILIAL+ACG_CODIGO+ACG_PREFIX+ACG_TITULO+ACG_PARCEL+ACG_TIPO+ACG_FILORI
	If DbSeek(xFilial("ACG")+cCodigo)
		While !ACG->(Eof()) .and. ACG->ACG_CODIGO == cCodigo .and. ACG->ACG_FILIAL == xFilial("ACG")
			
			//Posiciona no título e altera campo
			DbSelectArea("SE1")
			DbSetOrder(2)//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			If Dbseek(xFilial("SE1")+cCliente+cLoja+ACG->ACG_PREFIX+ACG->ACG_TITULO+ACG->ACG_PARCEL+ACG->ACG_TIPO)
			
				reclock("SE1",.F.)
					If cOpcao == "2" 
						SE1->E1_EMCOBRA := "S"
					ElseIf  cOpcao == "3"
						SE1->E1_EMCOBRA := "E"
					Endif 
				MsUnlock()
			
			Endif		
			ACG->(DBSkip())
		Enddo
	Endif
	
	
Endif

Return
