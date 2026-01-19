#INCLUDE "MATR850.CH"
#INCLUDE "PROTHEUS.CH"

User Function VED10R02()

	Local oReport
	
	oReport:= ReportDef()
	oReport:PrintDialog()

Return

Static Function ReportDef()

	Local nTamOp  := TamSX3('D3_OP')[1]+2
	Local nTamProd:= TamSX3('C2_PRODUTO')[1]
	Local nTamSld := TamSX3('C2_QUANT')[1]
	Local cPictQtd:= PesqPictQt("C2_QUANT")
	Local aOrdem  := {STR0003,STR0004,STR0005}
	Local oReport
	Local oOp  
	Local cAliasSC2 := ""

	If !TcSrvType() == "AS/400"
		cAliasSC2 := GetNextAlias() 
	Else
		cAliasSC2 := "SC2"  
	EndIf

	oReport:= TReport():New("MATR850",STR0001,"MTR850", {|oReport| ReportPrint(oReport,@cAliasSC2)},STR0002) //"Este programa ira imprimir a Rela┤└o das Ordens de Produ┤└o."

	If nTamProd > 15
		oReport:SetLandscape() 
	EndIf


	Pergunte(oReport:uParam,.F.)

	oOp := TRSection():New(oReport,STR0030,{"SC2","SB1"},aOrdem) //"Ordens de ProduГЦo"
	oOp:SetTotalInLine(.F.)

	TRCell():New(oOp,'OP'			,'SC2',STR0019,/*Picture*/	,nTamOp		              ,/*lPixel*/, {|| (cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD) } )
	TRCell():New(oOp,'C2_PRODUTO'	,'SC2',STR0020,/*Picture*/	,TamSX3('C2_PRODUTO')[1]+4,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'B1_DESC'		,'SB1',STR0021,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'C2_CC'		,'SC2',STR0022,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'C2_EMISSAO'	,'SC2',STR0023,/*Picture*/	,TamSX3('C2_EMISSAO')[1]+4,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'C2_DATPRF'	,'SC2',STR0024,/*Picture*/	,TamSX3('C2_DATPRF')[1]+4 ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'C2_DATRF'		,'SC2',STR0025,/*Picture*/	,TamSX3('C2_DATRF')[1]+4  ,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'C2_QUANT'		,'SC2',STR0026,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oOp,'SALDO'		,'SC2',STR0027,cPictQtd		,nTamSld	,/*lPixel*/,{|| IIf(Empty((cAliasSC2)->C2_DATRF),aSC2Sld(cAliasSC2),0) } )

	If ! __lPyme
		TRCell():New(oOp,'C2_STATUS','SC2',STR0028,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
		TRCell():New(oOp,'C2_TPOP'	,'SC2',STR0029,/*Picture*/	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	EndIf

	oOp:SetHeaderPage()

Return(oReport)

Static Function ReportPrint(oReport,cAliasSC2)

	Local oOp 	    := oReport:Section(1)
	Local nOrdem    := oOp:GetOrder()
	Local cFilterUsr:= ""
	Local oBreak
	Local cWhere01	:= ""
	Local cWhere02	:= ""
	Local cWhere03	:= ""
	Local cSpace    := Space(TamSx3("C2_DATRF")[1])
	Local aStrucSC2 := SC2->(dbStruct())
	Local cSelectUsr:= ""
	Local cSelect   := ""
	Local aFieldUsr := {}
	Local nCnt      := 0
	Local nPos      := 0 
	Local lAS400	:= TcSrvType() == "AS/400"

	oReport:SetTitle(oReport:Title()+IIf(nOrdem==1,STR0008,IIf(nOrdem==2,STR0009,STR0010))) //" - Por O.P."###" - Por Produto"###" - Por Centro de Custo"

	If nOrdem == 2
		oBreak := TRBreak():New(oOp,oOp:Cell("C2_PRODUTO"),STR0014,.F.)
	EndIf	

	If nOrdem == 2
		TRFunction():New(oOp:Cell('C2_QUANT'	),NIL,"SUM",oBreak,/*Titulo*/,/*cPicture*/,/*uFormula*/,.T.,.F.)
		TRFunction():New(oOp:Cell('SALDO'		),NIL,"SUM",oBreak,/*Titulo*/,/*cPicture*/,/*uFormula*/,.T.,.F.)
	EndIf


		If !lAS400 ///SE NAO FOR AS/400

			dbSelectArea("SC2")
			dbSetOrder(nOrdem)
		
			cSelectUsr := "%"
			cSelect := "C2_FILIAL,C2_PRODUTO,C2_NUM,C2_ITEM,C2_SEQUEN,C2_ITEMGRD,C2_DATRF,C2_CC,C2_EMISSAO,C2_DATPRF,C2_QUANT,"
			cSelect += "C2_QUJE,C2_PERDA,C2_STATUS,C2_TPOP,SC2.R_E_C_N_O_ SC2RECNO" 
		   	aFieldUsr:= R850UsrSC2(oOP)
		    For nCnt:=1 To Len(aFieldUsr)
				If ( nPos:=Ascan(aStrucSC2,{|x| AllTrim(x[1])==aFieldUsr[nCnt]}) ) > 0
					If aStrucSC2[nPos,2] <> "M"  
			   			If !aStrucSC2[nPos,1] $ cSelectUsr .And. !aStrucSC2[nPos,1] $ cSelect
			        		cSelectUsr += ","+aStrucSC2[nPos,1] 
			          	Endif 	
			       	EndIf
				EndIf 			       	
			Next
		    cSelectUsr += "%"
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Condicao Where para C2_STATUS                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cWhere01 := "%"
			If mv_par10 == 1
				cWhere01 += "'S'"
			ElseIf mv_par10 == 2
				cWhere01 += "'U'"
			ElseIf mv_par10 == 3
				cWhere01 += "'S','U','D','N',' '"
			EndIf
			cWhere01 += "%"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Condicao Where para C2_TPOP                                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cWhere02 := "%"
			If mv_par11 == 1
				cWhere02 += "'F'"
			ElseIf mv_par11 == 2
				cWhere02 += "'P'"
			ElseIf mv_par11 == 3
				cWhere02 += "'F','P'"
			EndIf	
			cWhere02 += "%"
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Condicao Where para filtrar a condicao da OP(Em Aberto / Encerrada / Todas)Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cWhere03 := "%"
			If mv_par09 == 1
				cWhere03 += " SC2.C2_DATRF =  '"+cSpace+"' AND "
			ElseIf mv_par09 == 2
				cWhere03 += " SC2.C2_DATRF <> '"+cSpace+"' AND "
			EndIf	
			
			cFilterUsr := oOP:GetSqlExp("SC2")
			If !Empty(cFilterUsr)
				cWhere03 := cWhere03 + " (" + cFilterUsr + ")" + " AND "
			Endif
			cFilterUsr := oOP:GetSqlExp("SB1")
			If !Empty(cFilterUsr)
				cWhere03 := cWhere03 + " (" + cFilterUsr + ")" + " AND "
			Endif

			cWhere03 += " C2_TIPOOP = 'R' AND " //CUSTOMIZADO

			cWhere03 += "%"
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁTransforma parametros Range em expressao SQL                            Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			MakeSqlExpr(oReport:uParam)
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁInicio do Embedded SQL                                                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BeginSql Alias cAliasSC2
		
				Column C2_DATPRF  as Date
				Column C2_DATRF   as Date
				Column C2_EMISSAO as Date		
				
				SELECT C2_FILIAL,C2_PRODUTO,C2_NUM,C2_ITEM,C2_SEQUEN,C2_ITEMGRD,C2_DATRF,C2_CC,
				       C2_EMISSAO,C2_DATPRF,C2_QUANT,C2_QUJE,C2_PERDA,C2_STATUS,C2_TPOP,
				       SC2.R_E_C_N_O_ SC2RECNO
				       %Exp:cSelectUsr%
				
				FROM %table:SC2% SC2, %table:SB1% SB1
		
				WHERE  SC2.C2_FILIAL    = %xFilial:SC2%  AND
					   SB1.B1_FILIAL    = %xFilial:SB1%  AND
					   SC2.C2_PRODUTO   = SB1.B1_COD  AND
				       SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD >= %Exp:mv_par01% AND
				       SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD <= %Exp:mv_par02% AND
				       SC2.C2_PRODUTO  >= %Exp:mv_par03% AND SC2.C2_PRODUTO <= %Exp:mv_par04% AND
				       SC2.C2_CC       >= %Exp:mv_par05% AND SC2.C2_CC      <= %Exp:mv_par06% AND
		 		       SC2.C2_EMISSAO  >= %Exp:mv_par07% AND SC2.C2_EMISSAO <= %Exp:mv_par08% AND
					   SC2.C2_STATUS IN (%Exp:cWhere01%) AND SC2.C2_TPOP IN (%Exp:cWhere02%)  AND
		 		       %Exp:cWhere03%
		 		       SC2.%NotDel% AND
	   	 		       SB1.%NotDel%
			
			   ORDER BY %Order:SC2%
			    
			EndSql
			
			oReport:Section(1):EndQuery()
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Abertura do arquivo de trabalho                              |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea(cAliasSC2)
		Else

			dbSelectArea("SC2")
			dbSetOrder(nOrdem)

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁTransforma parametros Range em expressao SQL                            Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			MakeAdvplExpr(oReport:uParam)

			If mv_par10 == 1
				cStatus := "S"
			ElseIf mv_par10 == 2
				cStatus := "U"
			ElseIf mv_par10 == 3
				cStatus := "SUDN "
			EndIf	
			cFiltro	:= "SC2->C2_FILIAL == '"+xFilial("SC2")+"' "

			cFiltro += ".And. C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD >= '"+mv_par01+"' "
			cFiltro += ".And. C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD <= '"+mv_par02+"' "	
			cFiltro += ".And. C2_PRODUTO >= '"+mv_par03+"' "
			cFiltro += ".And. C2_PRODUTO <= '"+mv_par04+"' "
			cFiltro += ".And. C2_CC >= '"+mv_par05+"' "
			cFiltro += ".And. C2_CC <= '"+mv_par06+"' "
			cFiltro += ".And. DTOS(C2_EMISSAO) >= '"+DTOS(mv_par07)+"' "
			cFiltro += ".And. DTOS(C2_EMISSAO) <= '"+DTOS(mv_par08)+"' "
			cFiltro += ".And. C2_STATUS $ '"+cStatus+"' "

			cFiltro += ".And. C2_TIPOOP = 'R' " //CUSTOMIZADO

			If mv_par09 == 1  // O.P.s EM ABERTO
				cFiltro += ".And. Empty(C2_DATRF)"
			ElseIf mv_par09 == 2 //O.P.S ENCERRADAS
				cFiltro += ".And. !Empty(C2_DATRF)"
			EndIf
			
			cFilterUsr := oOP:GetAdvplExp("SC2")
			If !Empty(cFilterUsr)
				cFiltro := cFiltro + " .And. " + cFilterUsr
			Endif	

			oReport:Section(1):SetFilter(cFiltro,IndexKey())

		EndIf


	TRPosition():New(oOp,"SB1",1,{|| xFilial("SB1") + (cAliasSC2)->C2_PRODUTO})
	oOp:SetLineCondition({|| MtrAValOP(mv_par11,'SC2',cAliasSC2) })

	//зддддддддддддддддддддддд©
	//ЁImpressao do Relatorio Ё
	//юддддддддддддддддддддддды
	oOp:Print()

Return Nil


/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma  ЁR850UsrSC2Ё Autor ЁFelipe Nunes de Toledo Ё Data Ё08/10/07  Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁRetorna celulas informadas pelo usuАrio que deveram         Ё╠╠
╠╠Ё          Ёcompor a select na tabela SC2                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё MATR850			                                          Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R850UsrSC2(oObj)

	Local aFieldUsr := {}
	Local nCntFor   := 0

	For nCntFor:=1 To Len(oObj:ACell)
		If oObj:Acell[nCntFor]:lUserField
			If "C2_" == Left(oObj:Acell[nCntFor]:cName,3)
				Aadd(aFieldUsr, Alltrim(oObj:Acell[nCntFor]:cName))
			EndIf
		EndIf
	Next nCntFor

Return aFieldUsr