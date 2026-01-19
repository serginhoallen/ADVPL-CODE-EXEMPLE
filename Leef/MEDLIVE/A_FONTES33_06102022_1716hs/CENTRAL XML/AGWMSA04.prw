#include 'totvs.ch'
#include 'topconn.ch'

/*/{Protheus.doc} AGWMSA04
//Interface de Gerenciamento de Notas fiscais de entrada para integração com o WMS Spark
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil
@type User Function
/*/
User function AGWMSA04()

	Local 	aAreaOld	:= GetArea()
	Local 	cTitulo		:= OemToAnsi("Seleção de Doc.Entrada para integração manual Protheus X WMS Spark")
	Local	cPerg		:= "AGWMSA04"
	Private oDlgSF1
	Private oSF1
	Private aSF1 		:= {}
	Private oENABLE		:= LoaDbitmap( GetResources(), "ENABLE" )
	Private oDISABLE	:= LoaDbitmap( GetResources(), "DISABLE" )
	Private oBR_LARANJA	:= LoaDbitmap( GetResources(), "BR_LARANJA" )
	Private oBR_VIOLETA	:= LoaDbitmap( GetResources(), "BR_VIOLETA" )
	Private oBR_CINZA	:= LoaDbitmap( GetResources(), "BR_CINZA" )
	Private oBR_AMARELO := LoaDbitmap( GetResources(), "BR_AMARELO" )
	Private oBR_PRETO 	:= LoadBitmap( GetResources(), "BR_PRETO" )
	Private oNoMarked	:= LoadBitmap( GetResources(), "LBNO" )
	Private oMarked 	:= LoadBitmap( GetResources(), "LBOK" )
	Private aSize 		:= MsAdvSize()
	Private aObjects 	:= {}
	Private aPosObj		:= {}
	Private aPosGet     := {}
	Private cVarPesq	:= Space(TamSX3("F1_DOC")[1])
	Private cAlsProd	:= SuperGetMV("MV_ARQPROD",.F.,"SB1")
	Private lIsSBZ		:= cAlsProd == "SBZ"
	
	sfValidPerg(cPerg)

	If !Pergunte(cPerg,.T.)
		Return
	Endif
	
	// Força a execução da verificação da existencia da tabela de integração 
	//StaticCall(AGWMSA03,sfCreateTbl)
	u_CrtTbl03()
	
	sfCriaArq()

	If Len(aSF1) < 1  // Evita que abra a tela se não houver pedidos a serem faturados.
		MsgInfo("Não foi encontrado nenhum Doc.Entrada. Favor revisar os filtros.","Aviso: "+ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		AAdd( aSF1, { 1,;		// 1
		.F.,;					// 2
		"",;					// 3
		"",;					// 4
		"",;					// 5
		"",; 					// 6
		CTOD("  /  /  "),; 		// 7
		CTOD("  /  /  "),;		// 8
		0,;						// 9
		0,;						// 10
		0,;						// 11
		" "})
	Endif

	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 015, .t., .f. } )

	aInfo := {aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )

	DEFINE MSDIALOG oDlgSF1 TITLE cTitulo From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	oDlgSF1:lMaximized := .T.

	oPanel1 := TPanel():New(0,0,'',oDlgSF1, oDlgSF1:oFont, .T., .T.,, ,200,35,.T.,.T. )
	oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel2 := TPanel():New(0,0,'',oDlgSF1, oDlgSF1:oFont, .T., .T.,, ,200,40,.T.,.T. )
	oPanel2:Align := CONTROL_ALIGN_BOTTOM

	@ aPosObj[1,1], aPosObj[1,2] LISTBOX oSF1 VAR cSF1 Fields HEADER ;
	" ",; 					//1
	" ",;					//2
	"Numero Nota",;			//3
	"Série",;				//4
	"Fornecedor/Cliente",;	//5
	"Razão Social",;		//6
	"Emissão Nota",;		//7
	"Data Lançamento",;		//8
	"Valor Mercadoria",;	//9
	"Valor Total Nota",;	//10
	"RecnoSF1",;			// 11
	"Vinculo WMS Spark";
	SIZE aPosObj[2,4], aPosObj[2,3]-30 ON DBLCLICK (sfDblClick()) OF oPanel1 PIXEL
	oSF1:nFreeze := 3
	oSF1:SetArray(aSF1)

	oSF1:bLine:={ ||{sfLegenda(aSF1[oSF1:nAT,01]),;
	Iif(aSF1[oSF1:nAT,02],oMarked,oNoMarked),;
	aSF1[oSF1:nAT,03],;
	aSF1[oSF1:nAT,04],;
	aSF1[oSF1:nAT,05],;
	aSF1[oSF1:nAT,06],;
	aSF1[oSF1:nAT,07],;
	aSF1[oSF1:nAT,08],;
	Transform(aSF1[oSF1:nAT,09],"@E 999,999,999.99"),;
	Transform(aSF1[oSF1:nAT,10],"@E 999,999,999.99"),;
	aSF1[oSF1:nAT,11],;
	aSF1[oSF1:nAt,12]}}
	oSF1:Align := CONTROL_ALIGN_ALLCLIENT
	oSF1:Refresh()

	@ 010,010 SAY "Pesquisar Nota" of oPanel2 pixel
	@ 010,060 MSGET cVarPesq Valid stVldPeSF1() of oPanel2 pixel
	@ 010,120 BUTTON "Legenda" 			of oPanel2 Pixel Size 60,12 Action (cCadastro := "Legenda Documentos de Entrada",A103Legenda())
	@ 010,190 BUTTON "Visualiza Nota" 	of oPanel2 Pixel Size 60,12 Action sfViewSF1(aSF1[oSF1:nAT,11],2)
	@ 010,260 BUTTON "Imprime Nota"		of oPanel2 Pixel Size 60,12 Action sfViewSF1(aSF1[oSF1:nAT,11],6)
	@ 010,330 BUTTON "&Enviar p/WMS" 	of oPanel2 pixel SIZE 60,12 ACTION (IIf(sfSendSF1(),oDlgSF1:End(),Nil))
	
	//@ 010,400 BUTTON "&Gerar Reserva" 	of oPanel2 pixel SIZE 60,12 ACTION (U_XXRESERV(aSF1[oSF1:nAT,11]))
	
		
	@ 010,470 BUTTON "&Sair" 			of oPanel2 pixel SIZE 60,12 ACTION (oDlgSF1:End() )

	ACTIVATE MSDIALOG oDlgSF1 CENTERED	

Return



/*/{Protheus.doc} sfViewSF1
//Função para visualizar o documento de Entrada
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil
@param nPosRec	, numeric, Numero do Recno SF1
@param nOpc		, numeric, Opção de Execução da rotina Mata103
@type function
/*/
Static Function sfViewSF1(nPosRec,nOpc)

	Local	aRest		:= {nModulo,cModulo}
	Local	aAreaOld	:= GetArea()
	Default	nOpc		:= 2

	nModulo		:= 2
	cModulo		:= "COM"

	DbSelectArea("SF1")
	DbSetOrder(1)
	Goto(nPosRec)

	If nOpc == 6
		A103Impri( "SF1", nPosRec, nOpc )
	Else
		Mata103( , , nOpc ,)
	Endif

	nModulo	:= aRest[1]
	cModulo	:= aRest[2]

	RestArea(aAreaOld)

Return


/*/{Protheus.doc} stVldPeSF1
//Função para pesquisar pelo número de nota na tela 
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil

@type function
/*/
Static Function stVldPeSF1()

	Local nAscan := Ascan(aSF1,{|x|x[3]==cVarPesq})

	If nAscan <=0
		nAscan	:= 1
	Endif
	oSF1:nAT 	:= nAscan
	cVarPesq	:= Space(TamSX3("F1_DOC")[1])
	oSF1:Refresh()
	oSF1:SetFocus()

Return


/*/{Protheus.doc} sfCriaArq
// Efetua a montagem do vetor que irá compor as notas conforme respostas das perguntas
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil

@type function
/*/
Static Function sfCriaArq()

	Local 	cCliente,cLoja,cCEP,cRota,nDiaAtu,nDiaEnt,dData,aRota,aDias
	Local 	nReg 		:= 0
	Local 	nStatus 	:= 0
	Local 	nValBrut 	:= 0
	Local 	nValMerc 	:= 0
	Local	cQry 
	Local	cIdTbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local	cD1Tbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 
	Local 	cRDD 		:= "TOPCONN"
	Local	lIntegWMS	:= .F. 
	Local	cKeyWMS		:= ""
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados 
	Local	cEspNfInt	:= GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE#")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados 
	

	lIntegWMS	:= MsFile(cIdTbl,, cRDD) 
	If lIntegWMS	
		DBUseArea( .T., cRDD, cIdTbl, (cD1Tbl), .T./*lShared */, .F./*lReadOnly */ )
		(cD1Tbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
		dbSetIndex(cIdTbl+"1")	 //acrescenta a ordem de indice para a área aberta
	Endif

	cQry := ""
	cQry += "SELECT F1_DOC,F1_SERIE,F1_FORNECE,F1_LOJA,F1_EMISSAO,F1_DTDIGIT,F1_VALMERC,F1_VALBRUT,F1_TIPO,F1_ESPECI3,F1_STATUS,R_E_C_N_O_ RECSF1 "
	cQry += "  FROM " + RetSqlName("SF1") + " F1 "
	cQry += " WHERE F1.D_E_L_E_T_ = ' ' "
	// Valida a primeira pergunta - Tipo de Documento
	If MV_PAR01 == 1 //Devolução
		cQry += "  AND F1_TIPO = 'D' "
	ElseIf MV_PAR01 == 2  // Normal
		cQry += "  AND F1_TIPO = 'N' "
	ElseIf MV_PAR01 == 3  // Beneficiamento
		cQry += "  AND F1_TIPO = 'B' "
	Else
		cQry += "  AND F1_TIPO IN('B','D','N') "  // Tipos Frete/Complemento Preço/Complemento IPI/ICMS não serão suportados
	Endif

	// Valida a segunda até quinta perguntas
	cQry += "   AND F1_FORNECE BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR04+"' "
	cQry += "   AND F1_LOJA BETWEEN '"+MV_PAR03+"' AND '" +MV_PAR05+"' "

	// Valida a sexta e sétima perguntas
	cQry += "   AND F1_EMISSAO BETWEEN '"+Alltrim(DTOS(MV_PAR06))+"' AND '"+Alltrim(DTOS(MV_PAR07))+"' "

	// Valida a pergunta 11 e 12 
	cQry += "   AND F1_DTDIGIT BETWEEN '"+Alltrim(DTOS(MV_PAR11))+"' AND '"+Alltrim(DTOS(MV_PAR12))+"' "

	// Valida a oitava pergunta
	If MV_PAR08 == 1
		cQry += "   AND F1_STATUS != ' ' "
	ElseIf MV_PAR08 == 2
		cQry += "   AND F1_STATUS = ' ' "
	Endif
	
	cQry += "   AND F1_ESPECIE IN " + FormatIn(cEspNfInt,"#")
	
	// Valida a nona e décima perguntas
	cQry += "   AND ((F1_TIPO IN('D','B') AND EXISTS "
	cQry += "                (SELECT A1_NOME "
	cQry += "                   FROM "+RetSqlName("SA1") + " A1 "
	cQry += "                  WHERE A1.D_E_L_E_T_ = ' ' "
	cQry += "                    AND A1_CGC BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
	cQry += "                    AND A1_LOJA = F1_LOJA "
	cQry += "                    AND A1_COD = F1_FORNECE "
	cQry += "                    AND A1_FILIAL = '"+xFilial("SA1")+"')) "
	cQry += "                OR (F1_TIPO IN('N') AND EXISTS "
	cQry += "                (SELECT A2_NOME "
	cQry += "                   FROM "+RetSqlName("SA2") + " A2 "
	cQry += "                  WHERE A2.D_E_L_E_T_ = ' ' "
	cQry += "                    AND A2_CGC BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
	cQry += "                    AND A2_LOJA = F1_LOJA "
	cQry += "                    AND A2_COD = F1_FORNECE "
	cQry += "                    AND A2_FILIAL = '"+xFilial("SA2")+"'))) "
	cQry += "   AND F1_FILIAL = '" + xFilial("SF1") +"' "
	
	cQry += "   AND EXISTS ("
	cQry += "               SELECT B1_COD "
	cQry += "                 FROM " + RetSqlName("SD1") + " D1," + RetSqlName("SB1") + " B1 "
	cQry += "                WHERE B1.D_E_L_E_T_ = ' ' "
	cQry += "                  AND B1_COD = D1_COD "
	cQry += "                  AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
	cQry += "                  AND B1_FILIAL = '" + xFilial("SB1") + "' "
	cQry += "                  AND D1.D_E_L_E_T_ =' ' "
	cQry += "                  AND D1_LOJA = F1_LOJA"
	cQry += "                  AND D1_FORNECE = F1_FORNECE "
	cQry += "                  AND D1_SERIE = F1_SERIE "
	cQry += "                  AND D1_DOC = F1_DOC "
	cQry += "                  AND D1_FILIAL = '" + xFilial("SD1")+"' "
	cQry += "                )"
	cQry += " ORDER BY F1_FORNECE,F1_LOJA,F1_DTDIGIT,F1_DOC "
	//Aviso("cQry "  , cQry , {"Ok"},3)
	
	TCQUERY cQry NEW ALIAS "QRP"

	Count to nReg

	dbselectarea("QRP")
	dbGotop()
	//ProcRegua(nReg)
	While !Eof()

		//IncProc("Processando Nota Fiscal Nº-> "+QRP->F1_DOC)

		If QRP->F1_TIPO $ "D#B" // Devolução ou Beneficiamento
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+QRP->F1_FORNECE+QRP->F1_LOJA)
		Else
			dbSelectArea("SA2")
			dbSetOrder(1)
			dbSeek(xFilial("SA2")+QRP->F1_FORNECE+QRP->F1_LOJA)
		Endif

		nStatus	:= 1

		// Verifica se há o controle de conferencia Fisica
		If SuperGetMV("MV_CONFFIS") == "S" .And. SF1->(FieldPos("F1_STATCON")) > 0
			If (QRP->F1_STATCON=="1" .Or. EMPTY(QRP->F1_STATCON)) .And. Empty(QRP->F1_STATUS)
				nStatus	:=	1	//'ENABLE' 		},;	// NF Nao Classificada
			ElseIf (QRP->F1_STATCON=="1" .Or. EMPTY(QRP->F1_STATCON)) .And. QRP->F1_TIPO=="N"
				nStatus	:= 	2	//'DISABLE'		},;	// NF Normal
			ElseIf QRP->F1_STATUS=="B"
				nStatus	:= 	3	//'BR_LARANJA'	},;	// NF Bloqueada
			ElseIf QRP->F1_STATUS=="C"
				nStatus :=  4 	// 'BR_VIOLETA'	},;	// NF Bloqueada s/classf.
			ElseIf (QRP->F1_STATCON=="1" .Or. EMPTY(QRP->F1_STATCON)) .And. QRP->F1_TIPO=="B"
				nStatus :=  5	// 'BR_CINZA'	},;	// NF de Beneficiamento
			ElseIf (QRP->F1_STATCON=="1" .Or. EMPTY(QRP->F1_STATCON)) .AND. QRP->F1_TIPO=="D"
				nStatus :=  6	// 'BR_AMARELO'	},;	// NF de Devolucao
			ElseIf QRP->F1_STATCON<>"1" .And. !EMPTY(QRP->F1_STATCON) .And. Empty(QRP->F1_STATUS)
				nStatus :=  7   // 'BR_PRETO'	}} 	// NF Bloq. para Conferencia
			Endif
		Else
			If Empty(QRP->F1_STATUS)
				nStatus	:= 	1	// 'ENABLE'		},;	// NF Nao Classificada
			ElseIf QRP->F1_STATUS=="B"
				nStatus := 	3	// 'BR_LARANJA'	},;	// NF Bloqueada
			ElseIf QRP->F1_STATUS=="C"
				nStatus :=  4 	// 'BR_VIOLETA'   },;	// NF Bloqueada s/classf.
			ElseIf QRP->F1_TIPO=="N"
				nStatus := 	2	// 'DISABLE'   	},;	// NF Normal
			ElseIf QRP->F1_TIPO=="B"
				nStatus := 	5	// 'BR_CINZA'  	},;	// NF de Beneficiamento
			ElseIf QRP->F1_TIPO=="D"
				nStatus := 	6	// 'BR_AMARELO'	} }	// NF de Devolucao
			Endif
		Endif

		If Empty(QRP->F1_VALBRUT)
			cQry := "SELECT SUM(D1_TOTAL-D1_VALDESC) VALMERC,"
			cQry += "       SUM(D1_TOTAL-D1_VALDESC+D1_VALIPI+D1_ICMSRET+D1_DESPESA+D1_VALFRE) VALBRUT "
			cQry += "  FROM "+RetSqlName("SD1")
			cQry += " WHERE D_E_L_E_T_ = ' ' "
			cQry += "   AND D1_LOJA = '"+QRP->F1_LOJA+"' "
			cQry += "   AND D1_FORNECE = '"+QRP->F1_FORNECE+"' "
			cQry += "   AND D1_SERIE = '"+QRP->F1_SERIE+"' "
			cQry += "   AND D1_DOC = '"+QRP->F1_DOC+"' "
			cQry += "   AND D1_FILIAL = '"+xFilial("SD1")+"' "

			TCQUERY cQry NEW ALIAS "QSD1"

			nValMerc := QSD1->VALMERC
			nValBrut := QSD1->VALBRUT
			QSD1->(DbCloseArea())
		Else
			nValMerc	:= QRP->F1_VALMERC
			nValBrut	:= QRP->F1_VALBRUT
		Endif
		// Verifica se tem integração WMS para pegar o status da Nota
		If lIntegWMS
			DbSelectArea(cD1Tbl)
			If DbSeek(xFilial("SF1")+QRP->F1_DOC+QRP->F1_SERIE+QRP->F1_FORNECE+QRP->F1_LOJA)
				cKeyWMS		:= (cD1Tbl)->D1_FILIAL+ (cD1Tbl)->D1_DOC+(cD1Tbl)->D1_SERIE+(cD1Tbl)->D1_FORNECE+(cD1Tbl)->D1_LOJA				
			Else
				cKeyWMS		:= ""
			Endif 
		Else
			cKeyWMS		:= ""
		Endif
		AAdd( aSF1, { 	nStatus,;								// 1
		.F.,;													// 2
		QRP->F1_DOC,;								        	// 3
		QRP->F1_SERIE,;											// 4
		QRP->F1_FORNECE +"/"+QRP->F1_LOJA,;						// 5
		IIf(QRP->F1_TIPO $ "D#B",SA1->A1_NOME,SA2->A2_NOME),;	// 6
		STOD(QRP->F1_EMISSAO),; 								// 7
		STOD(QRP->F1_DTDIGIT),;									// 8
		nValMerc,;							  					// 9
		nValBrut,;								 				// 10
		QRP->RECSF1,;											// 11
		cKeyWMS})												// 12 - 

		dbSelectArea("QRP")
		dbSkip()
	Enddo

	QRP->(DbCloseArea())

	If lIntegWMS
		(cD1Tbl)->(DbCloseArea())
	Endif
Return



/*/{Protheus.doc} sfDblClick
//Dublo Clique para marcar as notas 
@author Marcelo Alberto Lauschner 
@since 01/07/2018
@version 1.0
@return Nil 

@type function
/*/
Static Function sfDblClick()

	// Verifica se já tem pedido de remessa e se o item ainda não está marcado
	If !Empty(aSF1[oSF1:nAt,12]) .And. !aSF1[oSF1:nAt,2]
		If !MsgYesNo("Esta Nota Fiscal já está integrada ao WMS. Deseja continuar assim mesmo?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			Return
		Endif
	Endif	
	aSF1[oSF1:nAt,2] := Iif(!aSF1[oSF1:nAt,2] .and. aSF1[oSF1:nAt,1]>=1 ,.T., .F.)

Return


/*/{Protheus.doc} sfLegenda
//Monta a legenda das notas
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return oRet	, Retorna o objeto da cor conforme a legenda
@param nStatus	, numeric, Status da Nota
@type function
/*/
Static Function sfLegenda(nStatus)

	Local		nRet := 1

	If nStatus	==	1
		nRet := oENABLE		// NF Nao Classificada
	ElseIf nStatus	== 	2
		nRet := oDISABLE	// NF Normal
	ElseIf nStatus	== 	3
		nRet := oBR_LARANJA	// NF Bloqueada
	ElseIf nStatus 	==  4
		nRet := oBR_VIOLETA	// NF Bloqueada s/classf.
	ElseIf nStatus  ==  5
		nRet := oBR_CINZA	// NF de Beneficiamento
	ElseIf nStatus  ==  6
		nRet := oBR_AMARELO // NF de Devolucao
	ElseIf nStatus  ==  7
		nRet := oBR_PRETO	// NF Bloq. para Conferencia
	Endif

Return nRet



/*/{Protheus.doc} sfValidPerg
// Cria as perguntas da Rotina 
@author Marcelo Alberto Lauschner
@since 01/07/2018
@version 1.0
@return Nil 
@param cInPerg, characters, descricao
@type function
/*/
Static Function sfValidPerg(cInPerg)

	Local aAreaOld		:= GetArea()
	Local aRegs 	:= {}
	Local i,j

	dbSelectArea("SX1")
	dbSetOrder(1)
	cInPerg :=  PADR(cInPerg,Len(SX1->X1_GRUPO))
	//"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03"	,"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04"	,"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP"
	Aadd(aRegs,{cInPerg ,"01"		,"Tipo Documento"       ,"Tipo Documento"   ,"Tipo Documento"   ,"mv_ch1"	,"N"	,1				,0				,1				,"C"		,""			,"mv_par01"	,"Devolução","Devolução"	,"Devolução"	,""			,""			,"Normal"       ,"Normal"			,"Normal"			,""			,""			,"Beneficiamento","Benefi"	,"Beneficiamento",""		,""			,"Todas"	,"Todas"		,"Todas"		,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"02"		,"Fornecedor de"		,"Fornecedor de "	 ,"Fornecedor de"	,"mv_ch2"	,"C"	,6				,0				,0				,"G"		,""			,"mv_par02"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"SA2" 		,"S"		,"001"			,""})
	Aadd(aRegs,{cInPerg ,"03"		,"Loja "				,"Loja "			,"Loja "			,"mv_ch3"	,"C"	,2				,0				,0				,"G"		,""			,"mv_par03"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"04"		,"Fornecedor Até"		,"Fornecedor Até"	 ,"Fornecedor Até"	,"mv_ch4"	,"C"	,6				,0				,0				,"G"		,""			,"mv_par04"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"SA2" 		,"S"		,"001"			,""})
	Aadd(aRegs,{cInPerg ,"05"		,"Loja "				,"Loja "			,"Loja Até"			,"mv_ch5"	,"C"	,2				,0				,0				,"G"		,""			,"mv_par05"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"06"		,"Emissão de"			,"Emissão de "	 	,"Emissão de"		,"mv_ch6"	,"D"	,8				,0				,0				,"G"		,""			,"mv_par06"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"07"		,"Emissão até"			,"Emissão até"		,"Emissão"			,"mv_ch7"	,"D"	,8				,0				,0				,"G"		,""			,"mv_par07"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"08"		,"Status da Nota"       ,"Status"           ,"Status"	        ,"mv_ch8"	,"N"	,1				,0				,1				,"C"		,""			,"mv_par08"	,"Nota Fiscal","Nota Fiscal","Nota Fiscal"	,""	        ,""			,"Pré-nota"		,"Pré-nota"			,"Pré-nota" 		,""			,""         ,"Ambas"	,"Ambas"		,"Ambas"		,""			,""			,""			,""				,""				,""			,""			,""			,"" 		,""				,""			,""			,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"09"		,"CNPJ Forn.de"			,"Fornecedor de "	 ,"Fornecedor de"	,"mv_ch9"	,"C"	,14				,0				,0				,"G"		,""			,"mv_par09"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"10"		,"CNPJ Forn.Até"		,"Fornecedor Até"	 ,"Fornecedor Até"	,"mv_cha"	,"C"	,14				,0				,0				,"G"		,""			,"mv_par10"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"11"		,"Digitação de"			,"Digitação de "	,"Digitação de"		,"mv_chb"	,"D"	,8				,0				,0				,"G"		,""			,"mv_par11"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})
	Aadd(aRegs,{cInPerg ,"12"		,"Digitação até"		,"Digitação até"	,"Digitação Até"	,"mv_chc"	,"D"	,8				,0				,0				,"G"		,""			,"mv_par12"	,""			,""				,""				,""			,""			,""				,""					,""					,""			,""			,""			,""				,""				,""			,""			,""			,""				,""				,""			,""			,""			,""			,""				,""			,"" 		,"S"		,""				,""})

	For i:=1 to Len(aRegs)
		If !dbSeek(cInPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j <= Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock("SX1")
		Endif
	Next

	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfSendSF1
//Função de envio das notas para o WMS 
@author Marcelo Alberto Lauschner 
@since 01/07/2018
@version 1.0
@return Lógico - .T. ou .F. se foi feito o envio das notas

@type function
/*/
Static Function sfSendSF1()

	Local	aAreaOld	:= GetArea()
	Local	nRecSF1		:= aSF1[oSF1:nAT,11]
	Local	nInOpcX		:= 4		// 2=Visual 3=Inclui 4=Altera 5=Exclui
	Local	cKeySD1		:= ""
	Local	cQry	
	Local	lMarcou		:= .F. 
	Local	nCont
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 
	Local	cB1Tbl		:= GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"
	
	// Efetua abertura da tabela 
	//StaticCall(AGWMSA02,sfCreateTbl)
	u_CrtTbl02()
	
	DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cB1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta	
	
		
	cQry := ""
	cQry += " SELECT D1.R_E_C_N_O_ D1RECNO,F1.R_E_C_N_O_ F1RECNO, "
	cQry += "        D1_FILIAL,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_COD,D1_ITEM "
	cQry += "   FROM "+ RetSqlName("SD1") + " D1, " + RetSqlName("SF1") + " F1 "
	cQry += "  WHERE D1.D_E_L_E_T_ = ' ' "
	cQry += "    AND D1_FILIAL = '"+ xFilial("SD1") +"' "
	cQry += "    AND F1_FILIAL = '"+ xFilial("SF1") +"' "
	cQry += "    AND F1_LOJA = D1_LOJA "
	cQry += "    AND F1_FORNECE = D1_FORNECE "
	cQry += "    AND F1_SERIE = D1_SERIE "
	cQry += "    AND F1_DOC = D1_DOC "
	cQry += "    AND ("
	
	For nCont := 1 To Len(aSF1)
		If (aSF1[nCont][2])
			If (lMarcou)
				cQry += " OR "
			EndIf
			cQry += " F1.R_E_C_N_O_ = "+cValToChar(aSF1[nCont][11]) 
			lMarcou := .T.
		EndIf
	Next
	cQry += " )"
	
	If !lMarcou
		(cIdTbl)->(DbCloseArea())
		RestArea(aAreaOld)
		Return .F. 
	Endif
	
	TCQUERY cQry NEW ALIAS "QSD1"
	
	// Percorre os itens 
	While !Eof() 
		cKeySD1		:= QSD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
		DbSelectArea("SF1")
		// Posiciono nos registros pois a função AGWMSA03 espera que os registros SD1 e SF1 estejam posicionados
		DbGoto(QSD1->F1RECNO)
		DbSelectArea("SD1")
		DbGoto(QSD1->D1RECNO)
		
		// Verifica se o produto da Nota fiscal já está integrado ao WMS 
		DbSelectArea(cIdTbl)
		If DbSeek(xFilial("SD1")+SD1->D1_COD)			
			
		Else
			
			// Posiciono na SB1 para garantir o funcionamento correto da função AGWMSA02 
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial("SB1")+SD1->D1_COD)
			// Efetua chamada para cadastrar o produto no WMS 
			U_AGWMSA02()
			
		Endif
		// Efetua chamada do Webservice de integração por item 
		U_AGWMSA03(nInOpcX,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
		
		
		DbSelectArea("QSD1")
		QSD1->(DbSkip())
	Enddo
	QSD1->(DbCloseArea())
	(cIdTbl)->(DbCloseArea())
	
	MsgInfo("Processo finalizado!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
	
	RestArea(aAreaOld)
	
Return .T. 
