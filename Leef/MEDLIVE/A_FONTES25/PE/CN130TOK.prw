#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// PROGRAMA:   CN120TOK 
//  FUNÇÕES: U_CN130TOK()
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//DESCRIÇÃO: PE para validações
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    AUTOR: Nícolas Vartha Chinellato  			DATA:  19/06/2015                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|Programador| Data   | Motivo da Alteracao                         
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
//|           |        |                                            
//+-----------+--------+---------------------------------------------------------------------------------------------------------------------------------------------------------
User Function CN130TOK()
	Local _aArea	:=		 GetArea()
	Local _aAreaSB1 := SB1->(GetArea())
 	Local lSimFrete	:= GetMv("MV_LSIMFRE")
	//Local lSimFrete	:= .F. 	// Integração com o SimFrete cancelada neste ponto
	// à pedido do cliente - Rhyan Macedo da Silva [ 10/10/2016 ]
	Local cCodProd := ""
	Local cProd    := ""
	Local lReturn  := .T.
	Local nQtdProd := 0
	//------------------- Add : Tiago Spadetto 
	Local lExSA1	:= .F.
	Local cContra	:= M->CND_CONTRA
	Local cRevisa	:= M->CND_REVISA
	Local cClient	:= M->CND_CLIENT
	Local cLoja		:= If(Empty(M->CND_LOJACL),"",M->CND_LOJACL)
	
	
	//------------------- Add : Tiago Spadetto 	
	lExSA1 := ExistCpo("SA1",cClient+cLoja)
	
	CNC->(dbSetOrder(1))	
	
	
	If lExSA1 .And. !CNC->(dbSeek(xFilial("CNC") + cContra + cRevisa + cClient + cLoja ))
		 
		DbSelectArea("CNC")
 
		RECLOCK("CNC", .T.)
	
		CNC->CNC_FILIAL     := xFilial("CNC")   
		CNC->CNC_NUMERO     := cContra
		CNC->CNC_CODIGO     := cClient
		CNC->CNC_LOJA     	:= cLoja
		CNC->CNC_REVISA		:= cRevisa
 
		MSUNLOCK() 

	EndIF
	
	For i:= 1 to Len(aCols)
		cCodProd:= aCols[i,2]
		
		nPosProd := aScan( aHeader, { |x| x[02] == PADR( "CNE_QUANT", 10, "" ) } )
		nQtdProd := aCols[i,nPosProd]

		dbselectArea("SB1") 
		SB1->(dbsetorder(1))
		
		SB1->(msSeek(xFilial("SB1")+ cCodProd ))
		if nQtdProd <> 0
			//Se o campo não estiver vazio
			If ! Empty(SB1->B1_MVALIDA)
				//Se o campo não estiver vazio
				If ! Empty(SB1->B1_REGMS)
					//Se a data da validação for menor que a do servidor
					If msDate() > SB1->B1_MVALIDA
						lReturn:= .F.
						cProd  += cCodProd + '-' + aCols[i,3] + CHR(13) + CHR(10)  // Acrescenta o Código do protudo com erro e uma quebra de linha
					EndIf
				Else
					lReturn:= .F.
					cProd  += cCodProd + '-' + aCols[i,3] + CHR(13) + CHR(10)  // Acrescenta o Código do protudo com erro e uma quebra de linha
				EndIf
			Else
				lReturn:= .F.
				cProd  += cCodProd + '-' + aCols[i,3] + CHR(13) + CHR(10)  // Acrescenta o Código do protudo com erro e uma quebra de linha
			EndIf
		endif
	Next i 
	
	If lReturn
		If lSimFrete //MsgYesNo("Deseja consultar transportadoras pelo SimFrete?")
			U_FB912FAT("CND", "S")
		Endif
	Endif
	
	If ! lReturn
		Alert('Produto(s) com problema(s) no Registro(s):' + CHR(13) + CHR(10) + cProd)
	EndIf
	
	RestArea(_aAreaSB1)
	RestArea(_aArea)
	
Return lReturn