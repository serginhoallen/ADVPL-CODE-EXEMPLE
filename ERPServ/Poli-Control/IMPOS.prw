#Include "Protheus.ch"
#Include "TBIConn.ch"
#Include "Colors.ch"
#Include "RPTDef.ch"
#Include "FWPrintSetup.ch"
#Include "TOTVS.ch"
#INCLUDE "RPTDEF.CH"

#DEFINE 	cEOL			Chr(13) + Chr(10)


/*/{Protheus.doc} User Function IMPOS
    Impressão de O.S
    @type  Function
    @author Edie Carlos
    @since 22/06/2021
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/
User Function IMPOS()
	Local oPrint
	Local cArquivo      := "TETSTE.OS"
	Local cMemo			:=''
	Local nLoop			:=0
	Private cCaminho    := AllTrim(SuperGetMV("ES_CAMSER",.F.,"\DANFECD"))
	Private cCamSrv     := IIF(IsBlind(),"\SPOOL",GetTempPath(.T.))
	Private aFonts      := {}
	Private nLin        := 20
	Private nLin2		:= 0
	Private cAlias1	    := GetNextAlias()
	Private cAliasa1	:= GetNextAlias()
	Private cAlias2	    := GetNextAlias()
	Private cAlias5	    := GetNextAlias()
	Private cAlias6	    := GetNextAlias()
	Private cNome       := ""
	Private cEnd        := ""
	Private cCompl      := ""
	Private cCep        := ""
	Private cEst        := ""
	Private cBairro     := ""
	Private cMun        := ""
	Private cDD         := ""
	Private cTel        := ""
	Private cEmail      := ""
	Private cEndClie    := ""
	Private cPerg       := "RETEC001"
	Private aRegs       := {}
	Private nMemCount	:=0
	Private aSM0Data 	:= {}
	Private cLogo:=''
	Private cFil 		:= FWxFilial("AB7")
	Private cEmp 		:= '01'
	Private nBox1		:= 10
	Private nBox2		:= 50
	Private cOrc 		:=''
	Private cEndEmp		:=''

	If Select(cAlias1) > 0
		(cAlias1)->(DBCloseArea())
	EndIf

	If Select(cAlias2) > 0
		(cAlias2)->(DBCloseArea())
	EndIf

	If Select(cAliasa1) > 0
		(cAliasa1)->(DBCloseArea())
	EndIf

	If Select(cAlias5) > 0
		(cAlias5)->(DBCloseArea())
	EndIf

	If Select(cAlias6) > 0
		(cAlias6)->(DBCloseArea())
	EndIf

	aSM0Data := FWSM0Util():GetSM0Data(cEmp, cFil)
	cLogo := 'logo'+alltrim(cvaltochar(cFIl))+'m.bmp'

	cOrc := AB6->AB6_NUMOS

	QUERYSA1()
	QUERYAB6()
	QUERYAB8()
	QUERAB82()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara as Fontes adicionando a um array para melhor manipulacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oFont00 := TFont():New("Arial",,09,.T.)
	oFont01 := TFont():New("Arial",,10,.T.)
	oFont02 := TFont():New("Arial",,11,.T.)
	oFont03 := TFont():New("Arial",,11,,.F.)
	oFont04 := TFont():New("Arial",,12,,.T.)
	oFont05 := TFont():New("Courier New",,11,,.T.)
	oFont06 := TFont():New("Arial",,14,,.T.)
	oFont07 := TFont():New("Arial",,13,,.F.)
	oFont08 := TFont():New("Arial",,18,,.T.)
	oFont09 := TFont():New("Arial",,10,,.T.)
	oFont10 := TFont():New("Arial",,12,,.F.)
	oFont11 := TFont():New("Arial",,16,,.T.)
	oFont12 := TFont():New("Arial",,13,,.T.)
	oFont13 := TFont():New("Arial",,15,,.T.)
	oFont14 := TFont():New("Arial",,13,,.T.)

	oPrint := FWMSPrinter():New(cArquivo, IMP_PDF, .F., , .T.)

	oPrint:Setup()

	oPrint:StartPage()

	cNome    := Alltrim((cAliasa1)->A1_NOME)
	cEnd     := Alltrim((cAliasa1)->A1_END)
	cCompl   := Alltrim((cAliasa1)->A1_COMPENT)
	cCep     := Alltrim((cAliasa1)->A1_CEP)
	cEst     := Alltrim((cAliasa1)->A1_EST)
	cBairro  := Alltrim((cAliasa1)->A1_BAIRRO)
	cMun     := Alltrim((cAliasa1)->A1_MUN)
	cDD      := Alltrim((cAliasa1)->A1_DDD)
	cTel     := Alltrim((cAliasa1)->A1_TEL)
	cEmail   := Alltrim((cAliasa1)->A1_EMAIL)
	cEndClie := cEnd+", "+cCompl+" - "+cBairro+" - "+cMun+"/ "+cEst + " - "+ cCep
	cEndEmp	:="End: " +ALLTRIM(aSM0Data[21][2]) + " - " + ALLTRIM(aSM0Data[23][2]) + " - " + ALLTRIM(aSM0Data[24][2])+ " / " + ALLTRIM(aSM0Data[25][2])+ " - " + ALLTRIM(aSM0Data[26][2])

	oPrint:SayBitmap(005,035,cLogo,100,100)           // Chama o logotipo para impress�o. O logo tem que estar abaixo do RootPath dentro da pasta /Protheus_Data/System/, caso o contrario o mesmo não será impresso
	oPrint:Say  (nLin,200 	, cValTochar(aSM0Data[5][2])	    				                                ,oFont13)
	nLin+=20
	oPrint:Say  (nLin,200 	,cEndEmp,oFont13)
	nLin+=20
	oPrint:Say  (nLin,200 	,"Telefone: "+ cValTochar(aSM0Data[6][2])  ,oFont13)
	nLin+=20
	oPrint:Say  (nLin,200 	,"CNPJ: " + cValTochar(aSM0Data[10][2]) 	,oFont13)
	nLin+=20
	oPrint:Say  (nLin,200 	,"IE: " + cValTochar(aSM0Data[12][2]) 		,oFont13)
	nLin+=10
	oPrint:Box(nLin,005,nLin+65,610)
	nLin+=15
	oPrint:Say  (nLin,015 	,"Nome/Razao: "	    ,oFont14)
	oPrint:Say  (nLin,100 	,cNome	    ,oFont10)
	nLin+=15
	oPrint:Say  (nLin,015 	,"Endere�o: "  	 ,oFont14)
	oPrint:Say  (nLin,100 	,cEndClie  	 ,oFont10)
	nLin+=15
	oPrint:Say  (nLin,015 	,"Telefone: "   	,oFont14)
	oPrint:Say  (nLin,100 	,cDD+" "+cTel   	,oFont10)
	nLin+=15
	oPrint:Say  (nLin,015 	,"E-mail: "    	,oFont14)
	oPrint:Say  (nLin,100 	,cEmail	    	,oFont10)
	nLin+=30

	oPrint:Box(nLin,005,nLin+65,610)
	nLin+=15
	oPrint:Say  (nLin,015 	,"Num.OS.: "  ,oFont14)
	oPrint:Say  (nLin,100 	,+ Alltrim((cAlias1)->AB7_NUMOS)  ,oFont10)
	oPrint:Say  (nLin,200 	, "Emissao:" ,oFont14)
	oPrint:Say  (nLin,250 	,+  SUBSTRING(Alltrim((cAlias1)->AB6_EMISSA),7,2)+'/'+SUBSTRING(Alltrim((cAlias1)->AB6_EMISSA),5,2)+'/'+SUBSTRING(Alltrim((cAlias1)->AB6_EMISSA),1,4)  ,oFont10)
	oPrint:Say  (nLin,450 	,+ "Tecnico:  " ,oFont14)
	oPrint:Say  (nLin,500 	,+ Alltrim((cAlias1)->AB6_ATEND)  ,oFont10)
	nLin+=15
	oPrint:Say  (nLin,015 	,"Cond.Pagto:  " ,oFont14)
	oPrint:Say  (nLin,100 	,Alltrim((cAlias1)->AB6_CONPAG + ' - '  +Alltrim((cAlias1)->E4_DESCRI))  	 ,oFont10)
	nLin+=15
	oPrint:Say  (nLin,015 	,"Transportadora: " 	,oFont14)
	oPrint:Say  (nLin,100 	,Alltrim((cAlias1)->TRANSP) + ' - '+ Alltrim((cAlias1)->NTRANSP) + ' - '+ AllTrim((cAlias1)->AB6_XTPFRE) 	,oFont10)
	nLin+=30

	oPrint:Box(nLin,005,nLin+65,610)
	nLin+=15
	oPrint:Say  (nLin,250 	,"Equipamento"	    				,oFont14)
	nLin+=25
	if Alltrim((cAlias1)->AAG_CODPRB) == "00003"
		oPrint:Say  (nLin,010 	,"Item"	    				        ,oFont01)
		oPrint:Say  (nLin,035 	,"Produto/Eqto"	    				,oFont01)
		oPrint:Say  (nLin,095 	,"Ocorr�ncia"	    				,oFont01) //AQUI
		oPrint:Say  (nLin,150 	,"Descri��o"	    				,oFont01)
		oPrint:Say  (nLin,225 	,"Id.Unico"	    				    ,oFont01)
		oPrint:Say  (nLin,275 	,"Patrim�nio"	    				,oFont01)
		oPrint:Say  (nLin,335 	,"Etiqueta Void"	    			,oFont01)
		oPrint:Say  (nLin,405 	,"Nota Fiscal"	    		        ,oFont01)
		oPrint:Say  (nLin,460 	,"Num.Contrato"	    				,oFont01)
		oPrint:Say  (nLin,530 	,"Dt. Garantia"	    				,oFont01)

		nLin+=15
		oPrint:Say  (nLin,010 	,Alltrim((cAlias1)->AB7_ITEM) 		,oFont01)
		oPrint:Say  (nLin,035 	,Alltrim((cAlias1)->AB7_CODPRO)	 	,oFont01)
		oPrint:Say  (nLin,095 	,Alltrim((cAlias1)->AAG_CODPRB)	 	,oFont01)
		oPrint:Say  (nLin,150 	,Alltrim((cAlias1)->AAG_DESCRI)	 	,oFont01)
		oPrint:Say  (nLin,225 	,Alltrim((cAlias1)->AB7_NUMSER) 	,oFont01)
		oPrint:Say  (nLin,275 	,Alltrim((cAlias1)->AB7_XPATRI)	  	,oFont01)
		oPrint:Say  (nLin,335 	,Alltrim((cAlias1)->AB7_XETIQT)		,oFont01)
		oPrint:Say  (nLin,405 	,Alltrim((cAlias1)->DOC)		    ,oFont01)
		oPrint:Say  (nLin,460 	,Alltrim((cAlias1)->CONTRT)		    ,oFont01)
		oPrint:Say  (nLin,530 	,SUBSTRING(Alltrim((cAlias1)->DTGAR),7,2)+'/'+SUBSTRING(Alltrim((cAlias1)->DTGAR),5,2)+'/'+SUBSTRING(Alltrim((cAlias1)->DTGAR),1,4)	,oFont01)
	endif

	if Alltrim((cAlias1)->AAG_CODPRB) <> "00003" .AND. Alltrim((cAlias1)->AAG_CODPRB)  <> "000007" .AND. Alltrim((cAlias1)->AAG_CODPRB)  <> "000008"
		oPrint:Say  (nLin,010 	,"Item"	    				        ,oFont01)
		oPrint:Say  (nLin,035 	,"Produto/Eqto"	    				,oFont01)
		oPrint:Say  (nLin,095 	,"Ocorr�ncia"	    				,oFont01) //AQUI
		oPrint:Say  (nLin,140 	,"Descri��o"	    				,oFont01)
		oPrint:Say  (nLin,255 	,"Id.Unico"	    				    ,oFont01)
		oPrint:Say  (nLin,305 	,"Patrim�nio"	    				,oFont01)
		oPrint:Say  (nLin,365 	,"Etiqueta Void"	    			,oFont01)
		oPrint:Say  (nLin,425 	,"Nota Fiscal"	    		        ,oFont01)
		oPrint:Say  (nLin,480 	,"Num.Contrato"	    				,oFont01)
		oPrint:Say  (nLin,545 	,"Dt. Garantia"	    				,oFont01)

		nLin+=15
		oPrint:Say  (nLin,010 	,Alltrim((cAlias1)->AB7_ITEM) 		,oFont01)
		oPrint:Say  (nLin,035 	,Alltrim((cAlias1)->AB7_CODPRO)	 	,oFont01)
		oPrint:Say  (nLin,095 	,Alltrim((cAlias1)->AAG_CODPRB)	 	,oFont01)
		oPrint:Say  (nLin,140 	,Alltrim((cAlias1)->AAG_DESCRI)	 	,oFont00)
		oPrint:Say  (nLin,255 	,Alltrim((cAlias1)->AB7_NUMSER) 	,oFont01)
		oPrint:Say  (nLin,305 	,Alltrim((cAlias1)->AB7_XPATRI)	  	,oFont01)
		oPrint:Say  (nLin,365 	,Alltrim((cAlias1)->AB7_XETIQT)		,oFont01)
		oPrint:Say  (nLin,425 	,Alltrim((cAlias1)->DOC)		    ,oFont01)
		oPrint:Say  (nLin,480 	,Alltrim((cAlias1)->CONTRT)		    ,oFont01)
		oPrint:Say  (nLin,545 	,SUBSTRING(Alltrim((cAlias1)->DTGAR),7,2)+'/'+SUBSTRING(Alltrim((cAlias1)->DTGAR),5,2)+'/'+SUBSTRING(Alltrim((cAlias1)->DTGAR),1,4)	,oFont01)
	endif

	if Alltrim((cAlias1)->AAG_CODPRB)  == "000007" .OR. Alltrim((cAlias1)->AAG_CODPRB)  == "000008"
		oPrint:Say  (nLin,010 	,"Item"	    				        ,oFont01)
		oPrint:Say  (nLin,035 	,"Produto/Eqto"	    				,oFont01)
		oPrint:Say  (nLin,090 	,"Ocorr�ncia"	    				,oFont01) //AQUI
		oPrint:Say  (nLin,140 	,"Descri��o"	    				,oFont01)
		oPrint:Say  (nLin,280 	,"Id.Unico"	    				    ,oFont01)
		oPrint:Say  (nLin,325 	,"Patrim�nio"	    				,oFont01)
		oPrint:Say  (nLin,378 	,"Etiqueta Void"	    			,oFont01)
		oPrint:Say  (nLin,435 	,"Nota Fiscal"	    		        ,oFont01)
		oPrint:Say  (nLin,485 	,"Num.Contrato"	    				,oFont01)
		oPrint:Say  (nLin,545 	,"Dt. Garantia"	    				,oFont01)

		nLin+=15
		oPrint:Say  (nLin,010 	,Alltrim((cAlias1)->AB7_ITEM) 		,oFont01)
		oPrint:Say  (nLin,035 	,Alltrim((cAlias1)->AB7_CODPRO)	 	,oFont01)
		oPrint:Say  (nLin,090 	,Alltrim((cAlias1)->AAG_CODPRB)	 	,oFont01)
		oPrint:Say  (nLin,140 	,Alltrim((cAlias1)->AAG_DESCRI)	 	,oFont00)
		oPrint:Say  (nLin,280 	,Alltrim((cAlias1)->AB7_NUMSER) 	,oFont01)
		oPrint:Say  (nLin,325 	,Alltrim((cAlias1)->AB7_XPATRI)	  	,oFont01)
		oPrint:Say  (nLin,378 	,Alltrim((cAlias1)->AB7_XETIQT)		,oFont01)
		oPrint:Say  (nLin,435 	,Alltrim((cAlias1)->DOC)		    ,oFont01)
		oPrint:Say  (nLin,485 	,Alltrim((cAlias1)->CONTRT)		    ,oFont01)
		oPrint:Say  (nLin,545 	,SUBSTRING(Alltrim((cAlias1)->DTGAR),7,2)+'/'+SUBSTRING(Alltrim((cAlias1)->DTGAR),5,2)+'/'+SUBSTRING(Alltrim((cAlias1)->DTGAR),1,4)	,oFont01)
	endif
	nLin+=30

	cMemo := MSMM((cAlias1)->AB7_MEMO1)
	nMemCount := MlCount(cMemo)

	If !Empty( nMemCount )
		For nLoop := 1 To nMemCount
			cMem2 := MemoLine( cMemo, 80, nLoop )
			nBox1+=15
		Next nLoop
		nBox1+=15
	EndIf

	oPrint:Box(nLin,005,nLin+nBox1,610)
	nLin+=15
	oPrint:Say  (nLin,250 	,"Avaliacao"	    		,oFont06)
	nLin+=25

	If !Empty( nMemCount )
		For nLoop := 1 To nMemCount
			IF nLin >= 700
				oPrint:EndPage()
				oPrint:StartPage()
				nLin := 15
				oPrint:Box(nLin,005,nLin+nBox1,610)
			ENDIF
			cMem2 := MemoLine( cMemo, 80, nLoop )
			nLin+=15
			oPrint:Say  (nLin,010 	,cMem2 ,oFont01)
			nBox1-=15
		Next nLoop
	EndIf

	If Select(cAlias5) > 0
		(cAlias5)->(DBCloseArea())
	EndIf
	QRYCONT()
	While !(cAlias5)->(EoF())
		IF nLin >= 700
			oPrint:EndPage()
			oPrint:StartPage()
			nLin := 15
			nBox2:= 0
		ENDIF
		nBox2 +=  15
		(cAlias5)->(DbSkip())
	EndDo

	nLin+=40
	//Definir tamanho do box atrav�s do numero de registros da query

	oPrint:Box(nLin,005,nLin+nBox2+80,610)
	nLin+=15
	oPrint:Say  (nLin,250 	,"Produtos e Servi�os"	    		,oFont06)
	nLin+=25
	oPrint:Say  (nLin,010 	,"Item"	    				        ,oFont01)
	oPrint:Say  (nLin,050 	,"Produto"	    				    ,oFont01)
	oPrint:Say  (nLin,120 	,"Descricao"	    				,oFont01)
	oPrint:Say  (nLin,350 	,"Qtd"	    				        ,oFont01)
	oPrint:Say  (nLin,410 	,"%IPI"	    				    ,oFont01)
	oPrint:Say  (nLin,470 	,"Vl.Unit"	    			,oFont01)
	oPrint:Say  (nLin,530 	,"Vl Cliente"	    			,oFont01)
	nLin+=15

	If Select(cAlias2) > 0
		(cAlias2)->(DBCloseArea())
	EndIf

	QUERYAB8()

	While ! (cAlias2)->(EoF())
		IF nLin >= 700
			oPrint:EndPage()
			oPrint:StartPage()
			nLin := 15
		ENDIF
		oPrint:Say  (nLin,010 	,Alltrim((cAlias2)->AB8_SUBITE)	    		,oFont01)
		oPrint:Say  (nLin,050 	,Alltrim((cAlias2)->AB8_CODPRO)	    		,oFont01)
		oPrint:Say  (nLin,120 	,Alltrim((cAlias2)->AB8_DESPRO)	    		,oFont01)
		oPrint:Say  (nLin,350 	,Alltrim(alltochar((cAlias2)->QUANT))    ,oFont01)
		oPrint:Say  (nLin,410 	,Alltrim(alltochar((cAlias2)->IPI))	,oFont01)
		oPrint:Say  (nLin,470 	,Alltrim(alltochar((cAlias2)->VUNIT))    ,oFont01)
		oPrint:Say  (nLin,530 	,Alltrim(alltochar((cAlias2)->TOTAL)) ,oFont01)

		oPrint:Say  (nLin+3,005 	,' _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ '	    ,oFont01)
		(cAlias2)->(DbSkip())
		nlin +=15
		nlin +=25

	EndDo
	oPrint:Say  (nLin,470 	,'TOTAL: ' + Alltrim(alltochar((cAlias6)->TOTAL)) ,oFont11)
	oPrint:EndPage()     						// Finaliza a página

	oPrint:Preview()

Return

/*/{Protheus.doc} QUERYSA1(
    GERA OS DADOS TABELA SA1
    @type  Static Function
    @author Gabriel Calicchio
    @since 22/06/2021
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/
Static Function QUERYSA1()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAliasa1
		SELECT 	A1_NOME,  A1_END, A1_COMPENT,A1_EST,A1_BAIRRO, A1_CEP, A1_MUN, 
		A1_DDD, A1_TEL, A1_EMAIL
		FROM %table:AB6% AB6
	
		INNER JOIN %table:SA1%  SA1			ON 
		A1_COD = AB6_CODCLI				AND
		A1_LOJA = AB6_LOJA
		

		WHERE	AB6_FILIAL = %exp:cFil%	AND
				AB6_NUMOS = %exp:cOrc%	AND
				AB6.D_E_L_E_T_ <>'*'				

				
	EndSql


Return

/*/{Protheus.doc} QUERYAB6(
    GERA OS DADOS TABELA AB6
    @type  Static Function
    @author user
    @since 22/06/2021
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/
Static Function QUERYAB6()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias1
		SELECT	
			AB6_FILIAL, AB6_NUMOS,	AB6_CODCLI,	AB6_LOJA,	AB6_EMISSA,
			AB6_MOEDA,	AB6_ATEND,	AB6_CONPAG,	E4_DESCRI, CONVERT(VARCHAR,AB6_CONTRT) AS CONTRT,
			AB6_DESC1,	AB6_DESC2,	AB6_DESC3,	AB6_DESC4, AB7_XPATRI, 
			AB7_NUMOS,	AB7_ITEM,	AB7_TIPO,	AB7_CODPRO,	AB7_XETIQT,
			AB7_NUMSER,	AB7_CODPRB, AB7_EMISSA, AAG_CODPRB,AAG_DESCRI,AA3_CONTRT, 
			CONVERT(VARCHAR,AA3_DTGAR,103) AS DTGAR, AB7_XNOTA AS DOC,
			AB6_ATEND, AB7_MEMO1,convert(varchar,AB6_XTRANP) as TRANSP,
			A4_NOME AS NTRANSP,CASE WHEN AB6_XTPFRE ='F' THEN 'FOB'
			WHEN AB6_XTPFRE ='C' THEN 'CIF' END AS AB6_XTPFRE
			
		FROM %table:AB6% AB6

			INNER JOIN %table:AB7% AB7 		ON 
			AB7_NUMOS = AB6_NUMOS			AND 
			AB7_FILIAL = AB6_FILIAL			AND 
			AB6_CODCLI = AB7_CODCLI

			INNER JOIN  %table:SA1%  SA1			ON 
			A1_COD = AB6_CODCLI				AND
			A1_LOJA = AB6_LOJA

			FULL OUTER JOIN  %table:AAG% AAG		ON 
			AAG_CODPRB = AB7_CODPRB

			FULL OUTER JOIN %table:AA3% AA3		ON
			AA3_CODCLI = AB7_CODCLI			AND
			AA3_CODPRO = AB7_CODPRO			AND
			AA3_NUMSER = AB7_NUMSER		

			FULL OUTER JOIN %table:SE4% SE4		ON 
			E4_CODIGO = AB6_CONPAG

			FULL OUTER JOIN %table:SA4% SA4		ON
			A4_COD = AB6_XTRANP

		WHERE	AB6_FILIAL = %exp:cFIl%	AND
				AA3_CODCLI = AB7_CODCLI			AND
				AA3_CODPRO = AB7_CODPRO			AND
				AA3_NUMSER = AB7_NUMSER			AND
		 		AAG_CODPRB = AB7_CODPRB			AND
				AB6_NUMOS = %exp:cOrc%			AND
				AB6.D_E_L_E_T_ <>'*'			AND
				AB7_FILIAL = %exp:cFIl%				AND
				AB7_NUMOS = AB6_NUMOS			AND
				AB7.D_E_L_E_T_ <>'*'			AND
				AB6_CODCLI = A1_COD				AND
				AB6_LOJA = A1_LOJA							
		
		GROUP BY 
		AB6_FILIAL, 
		AB6_NUMOS,	
		AB6_CODCLI,	
		AB6_LOJA,	
		AB6_EMISSA,
		AB6_MOEDA,	
		AB6_ATEND,	
		AB6_CONPAG,	
		E4_DESCRI, 
		AB6_CONTRT,
		AB6_DESC1,
		AB6_DESC2,	
		AB6_DESC3,	
		AB6_DESC4, 
		AB7_XPATRI, 
		AB7_NUMOS,	
		AB7_ITEM,	AB7_TIPO,	AB7_CODPRO,	AB7_XETIQT,
		AB7_NUMSER,	AB7_CODPRB, AB7_EMISSA, AAG_CODPRB,AAG_DESCRI,AA3_CONTRT, 
		AA3_DTGAR, AB7_XNOTA,
		AB6_ATEND, AB7_MEMO1,AB6_XTRANP,
		A4_NOME,AB6_XTPFRE
				
	EndSql


Return

/*/{Protheus.doc} QUERYAB8
    GERA DADOS DA TABELA AB8
    @type  Static Function
    @author user
    @since 22/06/2021
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/
Static Function QUERYAB8()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias2

				SELECT
				AB8_FILIAL, AB8_SUBITE,	AB8_CODPRO,	AB8_DESPRO, AB8_ITEM,
				AB8_CODSER,	FORMAT(SUM(AB8_QUANT),'N', 'pt-br') AS QUANT,
				FORMAT(SUM(AB8_VUNIT),'N', 'pt-br') AS VUNIT,
				FORMAT(SUM(AB8_TOTAL)+ (SUM(AB8_TOTAL) * SUM(B1_IPI) /100),'N', 'pt-br') AS TOTAL, 
				AB8_DTGAR,  
				 
			CASE WHEN SUM(B1_IPI) =0 THEN FORMAT(0,'N', 'pt-br')
			WHEN SUM(B1_IPI) > 0 THEN FORMAT(SUM(B1_IPI),'N', 'pt-br') END AS IPI
				
			FROM %table:AB7% AB7


				INNER JOIN %table:AB8% AB8
				ON AB7_NUMOS = AB8_NUMOS
				AND AB7_ITEM = AB8_ITEM
				AND AB7_FILIAL = AB8_FILIAL

				INNER JOIN %table:SB1% SB1
				ON B1_COD = AB8_CODPRO
				AND B1_FILIAL = AB8_FILIAL
				
			WHERE	
			AB8_NUMOS	=	%exp:cOrc%
			AND AB8_FILIAL = %exp:cFIl%
			AND AB8.D_E_L_E_T_<>'*'
			AND AB7.D_E_L_E_T_<>'*'

				GROUP BY AB8_FILIAL, AB8_SUBITE,	AB8_CODPRO,	
			AB8_DESPRO, AB8_ITEM, AB8_CODSER, AB8_TOTAL, 
			AB8_DTGAR

	EndSql


Static Function QUERAB82()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias6
 
			SELECT FORMAT(SUM(TOTAL),'N', 'pt-br') AS TOTAL FROM 

			(SELECT
			AB8_CODPRO,	
			SUM(AB8_TOTAL)+ (SUM(AB8_TOTAL) * SUM(B1_IPI) /100) AS TOTAL
			FROM %table:AB8% AB8
				INNER JOIN %table:SB1%  SB1
				ON B1_COD = AB8_CODPRO
				AND B1_FILIAL = AB8_FILIAL
				
			WHERE	
			AB8_NUMOS	=	%exp:cOrc%
			AND AB8_FILIAL = %exp:cFIl%
			AND AB8.D_E_L_E_T_<>'*'

			GROUP BY AB8_CODPRO)  AS TOTAL

			
	EndSql

Return


Static Function QRYCONT()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query da secao 2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BeginSql alias cAlias5

					SELECT
				COUNT(AB8.R_E_C_N_O_) AS 'CONT'
				
			FROM %table:AB7% AB7


				INNER JOIN %table:AB8% AB8
				ON AB7_NUMOS = AB8_NUMOS
				AND AB7_ITEM = AB8_ITEM
				AND AB7_FILIAL = AB8_FILIAL

				INNER JOIN %table:SB1% SB1
				ON B1_COD = AB8_CODPRO
				AND B1_FILIAL = AB8_FILIAL
				
			WHERE	
			AB8_NUMOS	=	%exp:cOrc%
			AND AB8_FILIAL = %exp:cFIl%
			AND AB8.D_E_L_E_T_<>'*'
			AND AB7.D_E_L_E_T_<>'*'

				GROUP BY AB8_FILIAL, AB8_SUBITE,	AB8_CODPRO,	
			AB8_DESPRO, AB8_ITEM, AB8_CODSER, AB8_TOTAL, 
			AB8_DTGAR

	EndSql

RETURN
