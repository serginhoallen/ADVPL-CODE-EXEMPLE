#include 'totvs.ch'

/*/{Protheus.doc} FB103COM
Pré Classificação da NF entrada 
@author Stadtbus
@since 22/03/2017
@version 1.0
@table SD1,SF4,SF1,SC7
/*/
User Function FB103COM()
	
	Local 	lContinua 	:= .T.
	Private _cRotina 	:= "Pré-Clasificação - NF Entrada"
	
	If !Empty(SF1->F1_SAGUARD) .And. SF1->F1_SAGUARD != "0"		
		lContinua := MsgYesNo("A nota "+ Alltrim(SF1->F1_DOC) + " - "+ Alltrim(SF1->F1_SERIE) +" já está pré-classificada. Deseja refazer o processo?", _cRotina)				
	EndIf
	
	If lContinua                      
	
		Processa( {|| _103COM() }, "Aguarde", "Processando...",.F.)
	EndIf
		
Return

Static Function _103COM()

	Local _aArea   	:= GetArea()		
	Local nI 		:= 1
	Local nD1Item   := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ITEM" 		})
	Local nD1Cod    := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_COD" 		})
	
	Local nD1Quant  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_QUANT" 		})
	Local nD1Vunit  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_VUNIT" 		})
	Local nD1Total  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_TOTAL" 		})
				
	Local nD1Tes    := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_TES" 		})
	Local nD1CF     := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_CF" 		})
	
	Local nD1Conta  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_CONTA"		})
	Local nD1CC     := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_CC" 		})
	Local nD1NumPC  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_PEDIDO" 	})	
	Local nD1ItePC  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ITEMPC" 	})
	Local nD1Ordem  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ORDEM" 		})
	Local nD1NFOri  := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_NFORI" 		})
	Local nD1SerOri := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SERIORI" 	})
	Local nD1IteOri := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ITEMORI" 	})
	Local nD1VlrICM := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_VALICM" 	})
	Local nD1BasICM := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_BASEICM" 	})
	Local nD1VlrIPI := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_VALIPI" 	})
	Local nD1BasIPI := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_BASEIPI" 	})			
	Local nD1ICMSRt := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_ICMSRET" 	})
	Local nD1BriCMS := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_BRICMS" 	})
	
	Local nD1AlqIPI := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_IPI" 		})
	Local nD1AlqICM := aScan(aHeader,{|x| Alltrim(x[02]) == "D1_PICM" 		})
	Local nD1STes	:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_STES" 		})
	Local nD1SCF	:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SCF" 		})
	Local nD1SQnt	:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SQUANT" 	})
	Local nD1SPed	:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SPEDIDO" 	})
	Local nD1SIte	:= aScan(aHeader,{|x| Alltrim(x[02]) == "D1_SITEMPC" 	})
	Local nQtdOri 	:= 0
	Local lDuplic 	:= .F. 
		
	// Grava informações dos itens		
	dbSelectArea('SD1')
	SD1->(dbSetOrder(1)) // D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_COD + D1_ITEM
	
	dbSelectArea('SF4')
	SF4->(dbSetOrder(1))
	
	For nI := 1	To Len(aCols)
		If SD1->(dbSeek(xFilial("SD1") + SF1->(F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA) + aCols[nI,nD1Cod] + aCols[nI,nD1Item]))
			If SF4->(dbSeek(xFilial("SF4") + aCols[nI,nD1Tes]))
				If SF4->F4_DUPLIC == 'S'
					lDuplic := .T.
				EndIf
			EndIf
		
			RecLock("SD1", .F.)				
			nQtdOri 			:= SD1->D1_QUANT
				
			SD1->D1_SQUANT		:= aCols[nI,nD1Quant]
				
			SD1->D1_VUNIT		:= aCols[nI,nD1Vunit]
			SD1->D1_TOTAL		:= aCols[nI,nD1Total]			
				
			SD1->D1_STES		:= aCols[nI,nD1Tes]			
			SD1->D1_SCF	    	:= aCols[nI,nD1CF]					
				
			SD1->D1_SCONTA		:= aCols[nI,nD1Conta] 
			SD1->D1_CONTA		:= aCols[nI,nD1Conta]
				
			SD1->D1_SCC     	:= aCols[nI,nD1CC]
			SD1->D1_CC      	:= aCols[nI,nD1CC]
				
			SD1->D1_SPEDIDO 	:= aCols[nI,nD1NumPC]
			SD1->D1_PEDIDO  	:= aCols[nI,nD1NumPC]
				
			SD1->D1_SITEMPC 	:= aCols[nI,nD1ItePC]
			SD1->D1_ITEMPC  	:= aCols[nI,nD1ItePC]
				
			SD1->D1_SORDEM  	:= aCols[nI,nD1Ordem]
			SD1->D1_ORDEM   	:= aCols[nI,nD1Ordem]
				
			SD1->D1_SNFORI  	:= aCols[nI,nD1NFOri]
			SD1->D1_NFORI   	:= aCols[nI,nD1NFOri]
				
			SD1->D1_SSERIOR 	:= aCols[nI,nD1SerOri]
			SD1->D1_SERIORI 	:= aCols[nI,nD1SerOri]
				
			SD1->D1_SITEMOR 	:= aCols[nI,nD1IteOri]
			SD1->D1_ITEMORI 	:= aCols[nI,nD1IteOri]						
		
			SD1->D1_SPICM   	:= aCols[nI,nD1AlqICM]
			SD1->D1_PICM    	:= aCols[nI,nD1AlqICM]
				
			SD1->D1_SIPI    	:= aCols[nI,nD1AlqIPI]
			SD1->D1_IPI     	:= aCols[nI,nD1AlqIPI]						
				
			SD1->D1_SVALICM 	:= aCols[nI,nD1VlrICM]
			SD1->D1_VALICM  	:= aCols[nI,nD1VlrICM]
				
			SD1->D1_SBASEIC 	:= aCols[nI,nD1BasICM]
			SD1->D1_BASEICM 	:= aCols[nI,nD1BasICM]
				
			SD1->D1_SVALIPI 	:= aCols[nI,nD1VlrIPI]
			SD1->D1_VALIPI  	:= aCols[nI,nD1VlrIPI]
				
			SD1->D1_SBASEIP		:= aCols[nI,nD1BasIPI]
			SD1->D1_BASEIPI		:= aCols[nI,nD1BasIPI]
				
			SD1->D1_SICMSRT 	:= aCols[nI,nD1ICMSRt]
			SD1->D1_ICMSRET 	:= aCols[nI,nD1ICMSRt]
	
			SD1->D1_SBRICMS		:= aCols[nI,nD1BrICMS]
			SD1->D1_BRICMS		:= aCols[nI,nD1BrICMS]
			//SD1->D1_NATUREZ		:= aCols[nI,nD1BrICMS]

			aCols[nI, nD1STes] 	:= aCols[nI,nD1Tes]	
			aCols[nI, nD1SCF] 	:= aCols[nI,nD1CF]
			aCols[nI, nD1SQnt] 	:= aCols[nI,nD1Quant]

			aCols[nI, nD1SPed] 	:= aCols[nI,nD1NumPC]
			aCols[nI, nD1SIte]	:= aCols[nI,nD1ItePC]
			
			

			
			// 32568 - koliveira - 18/06/2018 : Ajustada a chamada da função RunTrigger pois 
			//         os parametros informados não estavam de acordo com o padrão requerido
			//RunTrigger(aCols[nI], nil, nil, , 'D1_TES') 
			//===============================================================================   
			RunTrigger(2,nI, nil, , 'D1_TES') 

			MsUnlock()	
		EndIf
	Next
	
	// 32568 - KOLIVEIRA - 25062018 : retirada a validação de preenchimento da natureza, 
	//		   pois a mesma é realizada pela rotina padrão.
	//  Valida preenchimento da natureza
	//If lDuplic .And. Empty(SF1->F1_SNATURE) // Se alguma TES gera duplicata
	//	MsgAlert("O campo Natureza deve ser preenchido.", _cRotina)
	//	Return
	//EndIf
	
	// Grava informações do cabeçalho
	RecLock("SF1",.F.)	
	SF1->F1_SCOND 	:= cCondicao
	SF1->F1_COND  	:= cCondicao		
	SF1->F1_SCHVNFE := aNfeDanfe[13] // Variável private da rotina MATA103
	
	//	Inserido por Dario Jr em 17/08/2018
	SF1->F1_SNATURE	:= MaFisRet(,'NF_NATUREZA'	)
	
	// -----------------
	// Rhyan
	// -----------------
	SF1->F1_DESPESA := MaFisRet(,'NF_DESPESA'	)
	SF1->F1_DESCONT := MaFisRet(,'NF_DESCONTO'	)
	SF1->F1_FRETE   := MaFisRet(,'NF_FRETE'		)

	// ICMS Retido (Gravar na SF1 já é o suficiente para o execauto)
	SF1->F1_BRICMS	:= MaFisRet(,'NF_BASESOL'	)
	SF1->F1_ICMSRET	:= MaFisRet(,'NF_VALSOL'	)

	// ICMS Normal (Gravar na SF1 já é o suficiente para o execauto)
	SF1->F1_BASEICM	:= MaFisRet(,'NF_BASEICM'	)
	SF1->F1_VALICM	:= MaFisRet(,'NF_VALICM'	)

	// IPI (Gravar na SF1 já é o suficiente para o execauto)
	SF1->F1_BASEIPI	:= MaFisRet(,'NF_BASEIPI'	)
	SF1->F1_VALIPI	:= MaFisRet(,'NF_VALIPI'	)

	// Cofins Retido
	// SF1->F1_BASCOFI	:= MaFisRet(,'NF_BASECOF'	)
	// SF1->F1_VALCOFI	:= MaFisRet(,'NF_VALCOF'	)

	// PIS Retido
	// SF1->F1_BASPIS  := MaFisRet(,'NF_BASEPIS'	)
	// SF1->F1_VALPIS	:= MaFisRet(,'NF_VALPIS'	)

	// CSLL Retido ()
	// SF1->F1_BASCSLL	:= MaFisRet(,'NF_BASECSL'	)
	// SF1->F1_VALCSLL	:= MaFisRet(,'NF_VALCSL'	)
	// -----------------
	
	SF1->F1_SUSUPRE := Alltrim(UsrRetName(__CUSERID))	
	SF1->F1_SAGUARD := "1"	// Aguardando Recebimento
	MsUnlock()
	
	MsgInfo("A nota " + Alltrim(SF1->F1_DOC) + " - " + Alltrim(SF1->F1_SERIE) + " foi pré-classificada com sucesso!", _cRotina)
			
	RestArea(_aArea)
Return