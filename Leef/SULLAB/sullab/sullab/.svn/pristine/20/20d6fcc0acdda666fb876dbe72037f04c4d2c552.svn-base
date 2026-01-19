#INCLUDE "Protheus.ch" 



/*/{Protheus.doc} CN120PED
//TODO Para projeto Contratos. Ponto de Entrada na Geração do Pedido de Compra/Venda via contrato.  http://tdn.totvs.com/pages/releaseview.action?pageId=6089570
Fonte original era o CN120PED, do qual a rotina que fazia parte (CNTA120) foi descontinuada e substituída pela CNTA121. #28521. Mauro - Solutio. 11/11/2020.

@author marcio.borges
@since 08/11/2018
@version 1.0
@return ${return}, ${array de contendo o cabeçalho e itens para geração do pedido de venda}

@type function
/*/
User Function CN121PED()
	Local _aCab 	:= PARAMIXB[1] // formato {nome do campo,valor do campo, nil}.
	Local _aItens 	:= PARAMIXB[2]
	//Local _AliasCNE := PARAMIXB[3]
	Local aReturn 	:= {}
	Local nLin 		:= 0
	Local aArea		:= GetArea()
	Local cCtrComodato:= SuperGetMV("MV_YCOMODT",,"005") // Contratos de comodato

	// ###############################
	// ## Tratamento para CabeÃ§alho ##
	// ###############################
	//Alert("Chamou PE CN120PED")
	// Buscar dados da CN9 e gravar no cabeÃ§alho do pedido
	//For nX:=1 to Len(_aCab) 
	// Posicionar na tabela desejada

	// --------- Contrato
	_cAlias := "CN9"
	
	// ---> Tipo de frete (CN9_TPFRETE)
	cCampo	:= "CN9_TPFRET" 
	If ValType(_cAlias + "->" + cCampo) <> "U"
		If (nLin :=aScan(_aCab,{|x| x[1]=="C5_TPFRETE"}))>0 
			_aCab[nLin][2] := &(_cAlias + "->" + cCampo)
		Else 
			aAdd(_aCab,{"C5_TPFRETE",&(_cAlias + "->" + cCampo) ,nil}) 
		EndIf 
	Else
		Alert("PE_CN120PED: Campo " + cCampo + " nÃ£o Localizado na tabela")
	Endif





	// ---> Mensagem nota ref NÃºmero de edital (que devem sair no documento fiscal) (CN9_CODED, CN9_NUMPR)
	cCampo	:= "CND_MENNTA" 
	If ValType(_cAlias + "->" + cCampo) <> "U" .and. ValType("CN9->CN9_CODEDI") <> "U"
		cMsgNF := ""
		If !Empty(CN9->CN9_CODEDI)
			cMsgNF += " EDITAL NUMERO "+ AllTrim(CN9->CN9_CODEDI) + "."
		Endif
		If !Empty(CND->CND_MENNTA)
			cMsgNF += " " + AllTrim(CND->CND_MENNTA) + "."
		Endif
		If CN9->CN9_TPCTO $ cCtrComodato //Contratos de aluguel/comodato
			cMsgNF += " Numero Contrato:" + AllTrim(CN9->CN9_NUMERO) + ". Ref. ao Mês vigente."
		Endif

		If (nLin :=aScan(_aCab,{|x| x[1]=="C5_MENNOTA"}))>0 
			_aCab[nLin][2] := PADR( AllTrim(_aCab[nLin][2]) + AllTrim(cMsgNF),TAMSX3("C5_MENNOTA")[1])
		Else 
			aAdd(_aCab,{"C5_MENNOTA",PADR(AllTrim(cMsgNF),TAMSX3("C5_MENNOTA")[1]),nil}) 
		EndIf

	Else
		Alert("PE_CN120PED: Campos CND_MENNOTA ou CN9_CODEDI não Localizados nas tabela")
	Endif
	

	//---------- CabeÃ§alho da MediÃ§Ã£o
	_cAlias := "CND"
	cCampo	:= "CND_PRIORI" // -> Prioridade  que estÃ¡ cabeÃ§alho da mediÃ§Ã£o(CND_PRIORI)
	If ValType(_cAlias + "->" + cCampo) <> "U"
		If (nLin :=aScan(_aCab,{|x| x[1]=="C5_PRIORI"}))>0 
			_aCab[nLin][2] := &(_cAlias + "->" + cCampo)
		Else 
			aAdd(_aCab,{"C5_PRIORI",&(_cAlias + "->" + cCampo) ,nil}) 
		EndIf 
	Else
		Alert("PE_CN120PED: Campo " + cCampo + " nÃ£o Localizado na tabela")
	Endif
	 

	// ###############################
	// ## Tratamento para Itens     ##
	// ###############################

	/*
	//----------
	// Verificar os campos que deverÃ£o ser Cadastrados
	DBSelectArea("CNB")
	CNB->(dbSetOrder(1)) 
	// Localiza nos itens os campos, retorna a posiÃ§Ã£o e adiciona
	For nX:=1 to Len(_aItens) 
	// Posicionar na tabela desejada
	If CNB->(dbSeek(xFilial("CNB")+(_AliasCNE)->CNE_CONTRA+(_AliasCNE)->CNE_REVISA+(_AliasCNE)->CNE_NUMERO+(_AliasCNE)->CNE_ITEM))

	// Exemplo para C6_CC 
	If (nLin :=aScan(_aItens[nX],{|x|x[1]=="C6_CC"}))>0 
	_aItens[nX][nLin][2] := CNB->CNB_CC 
	Else 
	aAdd(_aItens[nX],{"C6_CC",CNB->CNB_CC,nil}) 
	EndIf 
	Endif
	Next
	*/

	RestArea(aArea) 
	aReturn := {_aCab,_aItens}
Return aReturn
