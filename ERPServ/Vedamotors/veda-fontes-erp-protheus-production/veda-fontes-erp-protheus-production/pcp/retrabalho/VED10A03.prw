#Include "Protheus.ch"

//Rotina de fechamento do retrabalho
User Function VED10A03()

	Local aArea 	:= GetArea()
	Local cProd 	:= SC2->C2_PRODUTO
	Local cLocal 	:= ""
	Local nQuant	:= 0
	Local cLocal1	:= SC2->C2_LOCAL
	Local cQuery	:= ""
	
	Alert("N„o usar!")
	Return

	If !MsgYesNo("Tem certeza que deseja efetuar o fechamento do retrabalho desta OP?")
		Return
	EndIf
	
	If SC2->C2_TIPOOP != "T"
		MsgStop("Essa OP n„o È de retrabalho!")
		Return
	EndIf

	If Empty(SC2->C2_DATRF)//VEDABERTA(SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))
		ShowHelpDlg ( "OP Aberta", {"Ordem de ProduÁ„o de retrabalho est· em aberto"}, 5, {"Finalize os apontamentos da Ordem de ProduÁ„o de Retrabalho para utilizar a rotina de fechamento"}, 5 )
		Return
	EndIf

	cQuery += "Select C2_QUANT, C2_LOCAL From " + RetSqlName("SC2") + " SC2 "
	cQuery += "Where (C2_NUM + C2_ITEM + C2_SEQUEN) = '" + SC2->C2_OPORIG + "' "
	cQuery += "And SC2.D_E_L_E_T_ = '' And C2_FILIAL = '" + xFilial("SC2") + "' "

	cQuery := ChangeQuery(cQuery)
	
	//Verifica se j√° existe
	If Select("TRB") > 0
		DbSelectArea("TRB")
		DbCloseArea()
	EndIf 

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TRB",.T.,.F.)

	If TRB->(!EoF())
		nQuant := TRB->C2_QUANT
		cLocal := TRB->C2_LOCAL
	Else
		MsgStop("N„o existe retrabalho para esta OP!")
		Return
	EndIf

	Processa( {|| VEDTRANSF(cLocal1, cLocal, cProd, nQuant) }, "Efetuando transferÍncia de Armazens entre " + cLocal1 + " e " + cLocal)

	RestArea(aArea)

Return

Static Function VEDABERTA(cOP)

	Local cQuery := ""
	Local lRetorno := .T.

	cQuery += "Select * From " + RetSqlName("SD3") + " SD3 "
	cQuery += "Where SD3.D_E_L_E_T_ = '' And D3_FILIAL = '" + xFilial("SD3") + "' "
	cQuery += "And D3_OP = '" + cOP + "' And D3_PARCTOT = 'T' "

	cQuery := ChangeQuery(cQuery)
	
	//Verifica se j√° existe
	If Select("TRB") > 0
		DbSelectArea("TRB")
		DbCloseArea()
	EndIf 

	DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TRB",.T.,.F.)

	lRetorno := TRB->(EoF()) //Tem que estar em final de arquivo

Return lRetorno

Static Function VEDTRANSF(cLocal1, cLocal, cProd, nQuant)

	Local cUM		:= ""
	Local cDoc		:= ""
	Local cLote	:= ""
	Local cLote1	:= ""
	Local dDataVl := ""
	Local dDataVl1:= ""
	Local cDescri	:= ""
	Local aItem	:= {}
	Local nOpcAuto:= 3 // Indica qual tipo de a√ß√£o ser√° tomada (Inclus√£o/Exclus√£o)

	Private lMsErroAuto := .F.
	
	cDescri	:= Posicione("SB1",1,xFilial("SB1")+cProd, "B1_DESC")        
	cUM 		:= Posicione("SB1",1,xFilial("SB1")+cProd, "B1_UM")

	cDoc	:= GetSxENum("SD3","D3_DOC")

	ConOut(Replicate("-",80))	
	ConOut(PadC("Transf. Mod2",80))	
	ConOut("Inicio: "+Time())		
		
	Begin Transaction   		
		//Cabecalho a Incluir			
		aAuto := {}		
		aadd(aAuto,{cDoc,dDataBase})  //Cabecalho		

		//Itens a Incluir				
		aadd(aItem,cProd		) //Prod.Orig.		
		aadd(aItem,cDescri	) //Desc.Orig.
		aadd(aItem,cUM		) //UM Orig.
		aadd(aItem,cLocal1	) //Armazem Orig.
		aadd(aItem,""			) //Endereco Orig.
		aadd(aItem,cProd		) //Prod.Destino
		aadd(aItem,cDescri	) //Desc.Destino
		aadd(aItem,cUM		) //UM Destino
		aadd(aItem,cLocal		) //Armazem Destino
		aadd(aItem,""			) //Endere√ßo Destino
		aadd(aItem,""			) //Numero Serie
		aadd(aItem,cLote1		) //Lote
		aadd(aItem,""			) //Sub-Lote
		aadd(aItem,dDataVl1	) //Validade
		aadd(aItem,""			) //Potencia
		aadd(aItem,nQuant		) //Quantidade
		aadd(aItem,""			) //Qt 2aUM
		aadd(aItem,""			) //Estornado
		aadd(aItem,""			) //Sequencia
		aadd(aItem,cLote		) //Lote Destino
		aadd(aItem,dDataVl	) //Validade Destino
		aadd(aItem,""			) //Item Grade
		aadd(aItem,""			) //Alias WT
		aadd(aItem,""			) //Recno WT
		
		aadd(aAuto,aItem)								

		MSExecAuto({|x,y| mata261(x,y)},aAuto,nOpcAuto)				

		If !lMsErroAuto			
			ConOut("Incluido com sucesso! " + cDoc)			
		Else
			ConOut("Erro na inclusao!")
			MostraErro()
		EndIf		

		ConOut("Fim  : "+Time()) 
		ConOut(Replicate("-",80)) 	

	End Transaction

Return