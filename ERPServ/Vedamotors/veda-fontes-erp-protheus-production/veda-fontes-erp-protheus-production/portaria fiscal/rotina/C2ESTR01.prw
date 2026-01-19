#Include "Protheus.ch"

//Relatorio de recebimento
User Function C2ESTR01()

	Private cPerg := "C2ESTR01"

	C2SX1()

	If Pergunte(cPerg)

		C2RELATO()

	EndIf

Return

Static Function C2RELATO()

	Local oReport
	Local oSection
	Local nX := 0
	Local cPicture := "@E 999,999,999.99"
 
	oReport := TReport():New(cPerg,"Recebimento de Materiais",cPerg, {|oReport| C2IMPREL(oReport)},"Relatório de Recebimento de Materiais")
	oReport:SetLandsCape()
	oSection:= TRSection():New(oReport)

	TRCELL():New(oSection, "D1_DOC"   	,,"NF Ent",,    TamSx3("D1_DOC")[1])
   	TRCELL():New(oSection, "F1_EMISSAO"	,,,	,	  		TamSx3("F1_EMISSAO")[1])
	TRCELL():New(oSection, "F1_DTDIGIT"	,,"Dt Class",,  TamSx3("F1_DTDIGIT")[1]) // DATA CLASSIFICAÇÃO
   	TRCELL():New(oSection, "A2_NOME"    ,,"Nome",,      15) //("A2_NOME", 25)) 
  	TRCELL():New(oSection, "B1_COD"  	,,,	,	   		TamSx3("B1_COD")[1])
  	TRCELL():New(oSection, "B1_DESC"	,,,	,	   		20) //TamSx3 ("B1_DESC")[1]
  	TRCELL():New(oSection, "B1_UM"		,,,	,	   			 	TamSx3("B1_UM")[1])
	TRCELL():New(oSection, "Saldo"   	,,"Qtd Ped", ,  06) //("SALDO")) // Quantidade de saldo a receber.
	TRCELL():New(oSection, "DB3_QUANT"	,,"Qtd Aviso",  cPicture,TamSx3("DB3_QUANT")[1])
	TRCELL():New(oSection, "DB1_ENTREG"	,,,,	   		TamSx3("DB1_ENTREG")[1])
	TRCELL():New(oSection, "DB3_QTDERE"	,,,cPicture,	TamSx3("DB3_QTDERE")[1])	
	TRCELL():New(oSection, "DB3_USRALM"	,,"U. Alm",,	06)//TamSx3("DB3_USRALM")[1]) //Usuario Almox.
	TRCELL():New(oSection, "DB1_USRLIB"	,,"U. Lib",,	06) //TamSx3("DB1_USRLIB")[1]) //Liberador
	TRCELL():New(oSection, "DB1_MOTLIB"	,,"Mot Lib",,   23) //TamSx3("DB1_MOTLIB")[1]) //Motivo da liberacao 
	TRCELL():New(oSection, "B1_TOLREC"	,,"Tol Rec",,	TamSx3("B1_TOLREC")[1]) // Tol. Recebimento

	//Tamanho minimo para o relatório
	//oReport:nFontBody := IIF(oReport:nFontBody < 10, 10,oReport:nFontBody)
	//oReport:nLineHeight := IIF(oReport:nLineHeight < 50, 50,oReport:nLineHeight)

	oReport:PrintDialog()

Return

Static Function C2IMPREL(oReport)

	Local cAliasQRY := GetNextAlias()               
	Local cWhere := ""

	If MV_PAR07 == 1 //Listar divergência? == Ambos

		cWhere := "1','2','3','9"

	ElseIf MV_PAR07 == 2 //Listar divergência? == Nao

		cWhere := "1','2','3"

	Else //Listar divergência? == Sim

		cWhere := "1','2','9"

	EndIf

	MakeSqlExpr(oReport:uParam)

	oReport:Section(1):BeginQuery()

	BeginSql Alias cAliasQRY
	
		Select D1_DOC, D1_COD, D1_FORNECE, F1_EMISSAO, F1_DTDIGIT, A2_COD, A2_NOME, B1_COD, B1_DESC, B1_TOLREC,  (C7_QUANT - C7_QUJE) Saldo, DB1_ENTREG, DB3_QUANT, DB3_QTDERE, DB3_USRALM, DB1_USRLIB, DB1_MOTLIB, B1_UM
			From %Table:SD1% As SD1

		Inner Join %Table:SA2% SA2
			On SA2.%NotDel% And A2_FILIAL = %xFilial:SA2% And A2_COD = D1_FORNECE And A2_LOJA = D1_LOJA

		Inner Join %Table:SC7% As SC7
			On SC7.%NotDel% And C7_FILIAL = %xFilial:SC7% And C7_NUM = D1_PEDIDO  And C7_PRODUTO = D1_COD

		Inner Join %Table:DB3% DB3
			On DB3.%NotDel% And DB3_FILIAL = %xFilial:DB3% And DB3_NUMPC = C7_NUM  And DB3_ITEMPC = C7_ITEM

		Inner Join %Table:DB1% DB1
			On DB1.%NotDel% And DB1_FILIAL = %xFilial:DB1% And DB3_NRAVRC = DB1_NRAVRC    
			
	   	Inner Join %Table:SB1% SB1
		  	On SB1.%NotDel% And B1_FILIAL = %xFilial:SB1% And B1_COD = D1_COD     
			
       	Inner Join %Table:SF1% SF1
   		  	On SF1.%NotDel% And F1_FILIAL = %xFilial:SF1% And F1_DOC = D1_DOC   

		Where
		    SD1.%NotDel% And D1_FILIAL = %xFilial:SD1%
		    And D1_DOC = DB1_NRDOC
		    //And DB1_HOMOLO = '3'
 			And D1_EMISSAO Between %Exp:MV_PAR01% And %Exp:MV_PAR02%
			And D1_FORNECE Between %Exp:MV_PAR03% And %Exp:MV_PAR04%
			And D1_DOC Between %Exp:MV_PAR05% And %Exp:MV_PAR06%  
			And DB1_HOMOLO In (%Exp:cWhere%)

		Order By D1_FORNECE, D1_DOC

EndSql

	oReport:Section(1):EndQuery()
	oReport:Section(1):Print()

	(cAliasQRY)->(DbCloseArea())
Return

Static Function C2SX1()

	PutSx1(cPerg,"01","Data De"		    	,"","","MV_CH1","D",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"02","Data Ate"			,"","","MV_CH2","D",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"03","Fornecedor De"		,"","","MV_CH3","C",06,0,0,"G","","SA2"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"04","Fornecedor Ate"		,"","","MV_CH4","C",06,0,0,"G","","SA2"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"05","Documento De"		,"","","MV_CH5","C",09,0,0,"G","","SD1"	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"06","Documento Ate"		,"","","MV_CH6","C",09,0,0,"G","","SD1"	,"","","MV_PAR06","","","","","","","","","","","","","","","","",{""},{""},{""})
	PutSx1(cPerg,"07","Listar Divergentes"	,"","","MV_CH7","N",01,0,0,"C","",""	,"","","MV_PAR07","Ambos","","","","Não","","","Sim","","","","","","","","",{""},{""},{""})

Return

//REVISAO 000 - FABRICIO EDUARDO RECHE - 23/12/2013 - 'Criacao'