#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: MT100GRV 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: PE executado após a confirmação de um pedido de compra
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  17/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

User Function MT100GRV()
	Local cQuery := ""
	Local aArea	 := GetArea()
	Local aDados := {}
	Local cEnter := CHR(13) + CHR(10)
	Local lRet	 := .T. 
	Local lDeleta := PARAMIXB[1]	
	
	If lDeleta
		Return lRet
	EndIf

	If FWIsInCallStack("MATA103")
		If l103Class
		
			cQuery := " SELECT SD1.D1_COD, SB1.B1_DESC, SF1.F1_EMISSAO, SD1.D1_QUANT " + cEnter
			cQuery += "   FROM " + RetSqlName("SF1") + " SF1 " + cEnter
			
			cQuery += " INNER JOIN " + RetSqlName("SD1") + " SD1 " + cEnter
			cQuery += "    ON SD1.D1_FILIAL + SD1.D1_DOC + SD1.D1_SERIE = SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE " + cEnter
			cQuery += "   AND SD1.D1_FILIAL = '" + xFilial("SD1") + "' " + cEnter
			
			cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 " + cEnter
			cQuery += "    ON SB1.B1_COD    = SD1.D1_COD " + cEnter
			cQuery += "   AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' " + cEnter
			
			cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 " 
			cQuery += "    ON SF4.F4_CODIGO = SD1.D1_TES " + cEnter
			cQuery += "   AND SF4.F4_FILIAL = '" + xFilial("SF4") + "' " + cEnter
			
			cQuery += " WHERE SF1.D_E_L_E_T_ <> '*' " + cEnter
			cQuery += "   AND SD1.D_E_L_E_T_ <> '*' " + cEnter
			cQuery += "   AND SB1.D_E_L_E_T_ <> '*' " + cEnter
			cQuery += "   AND SF4.D_E_L_E_T_ <> '*' " + cEnter
			cQuery += "   AND SF1.F1_FILIAL = '" + xFilial("SF1") + "' " + cEnter 
			cQuery += "   AND SF1.F1_DOC    = '" + cnFiscal + "' " + cEnter
			cQuery += "   AND SF1.F1_SERIE  = '" +  cSerie  + "' " + cEnter  
			cQuery += "   AND SF4.F4_ESTOQUE = 'S' " + cEnter
			
			MemoWrite("C:\Temp\QueryPEetiquetas.txt", cQuery)
			
			aDados := U_Qry2Array(cQuery)
				
			If !Empty(aDados)
				If MsgYesNo("Deseja imprimir etiquetas customizadas?")
					
					For i := 1 to Len(aDados)
						aDados[i][3] := DToC(aDados[i][3])
					Next i
					
					U_FB601COM(aDados)
				EndIf
				
			Else
				MemoWrite("C:\Temp\ERROETIQUETAS.log", cQuery)
			EndIf
		EndIf
	EndIf
		/*
		//	Incluído em 24/02/2020 por Dario Jr. Objetivo:	
		//	Se tratar-se de uma Nota Fiscal de Serviços, o preenchimento do campo código de verificação (F1_CODNFE) deve ser obrigatório
		Alert("01 - Especie: " + cEspecie)
		Alert("cEspecie	=	'RPS': " + TransForm(cEspecie	=	'RPS',"@!"))
		Alert("M->F1_CODNFE: " + M->F1_CODNFE)
		If	cEspecie	=	'NFSE'	.Or.	cEspecie	=	'RPS'
			Alert("02 - Especie: " + cEspecie)
			Alert("VALTYPE(M->F1_CODNFE): " + VALTYPE(M->F1_CODNFE))
			Alert("VALTYPE(cCODNFE): " + VALTYPE(cCODNFE))
			If	M->F1_CODNFE	=	''
				MsgAlert( "Para Notas Fiscais de Serviço, o preenchimento do campo 'Cód. Verificação' (Aba 'Nota Fiscal Eletrônica') é obrigatório!","ATENÇÃO" )
				lValid	:=	.F.
			EndIf
		EndIf
		*/
	CTAB := CTAB
	RestArea(aArea)

Return lRet