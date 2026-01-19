#INCLUDE "protheus.ch"

/*/
Jean Rehermann | SOLUTIO IT  - 22/05/2018 - Consolidacao de comissoes - RS / SC
---------------------------------------------------------------------------------------------
Este programa tem a funcao de calcular a comissao consolidada a partir dos resultados
calculados em cada empresa, alem de emitir relatorio personalizado demonstrando os valores
de comissoes a serem pagos e a memoria de calculo dos mesmos.
/*/

// Função principal (browse e menu)
User Function JMHA212

	Private cString   := "SZF"
	Private cCadastro := "Comissao Consolidada"
	Private aRotina := {{ "Pesquisar" ,"AxPesqui"  , 0, 1 } ,;
						{ "Visualizar","AxVisual"  , 0, 2 } ,;
						{ "Consolida" ,"U_JMHA212C", 0, 3 } ,;
						{ "Relatório" ,"U_JMHA212R", 0, 2 } }

	dbSelectArea("SZF")
	dbSetOrder(1)

	dbSelectArea( cString )
	mBrowse( 6, 1, 22, 75, cString )

Return

// Função que prepara os dados para o recalculo de comissões
User Function JMHA212C()

	Local cPerg  := "JMHA212C  "
	Local cQuery := ""
	Local aP     := {}
	Local cSave  := ""
	
	//          Grupo/Ordem/Pergunta/Variavel/Tipo/Tam/Dec/Pres/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/F3
	aAdd( aP, {cPerg,"01","Vendedor De.......:","mv_ch1","C",6,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","SA3"})
	aAdd( aP, {cPerg,"02","Vendedor Ate.. ...:","mv_ch2","C",6,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","SA3"})
	aAdd( aP, {cPerg,"03","Data Comiss. De...:","mv_ch3","D",8,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","",""})
	aAdd( aP, {cPerg,"04","Data Comiss. Ate..:","mv_ch4","D",8,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","",""})

	J212PERG( cPerg, aP )
	If !Pergunte( cPerg )
		Return
	EndIf

	If MsgYesNo("Esta rotina irá calcular a comissão consolidada. "+ CHR(13) + CHR(10) +"Existindo cálculo consolidado anterior para o período e vendedor, o mesmo será excluído. Continuar?")

		// Query para excluir o cálculo anterior
		
		cQuery := "DELETE FROM SZF010 " // A tabela sera unica para todas as empresas
		cQuery += " WHERE ZF_VEND  BETWEEN '"+ mv_par01 +"' AND '"+ mv_par02 +"' "
		cQuery += " AND ZF_DEMISE3 BETWEEN '"+ DtoS( mv_par03 ) +"' AND '"+ DtoS( mv_par04 ) +"' "
		
		TcSqlExec( cQuery )
		cSave := "\CPROVA\JMHA212_DELETE_"+ Dtos( Date() ) +"_"+ StrTran( Time(), ":", "" ) +".sql"
		MemoWrite( cSave, cQuery )
		
		// Query para seleção dos dados de cálculo

		cQuery := "SELECT '06' EMPRESA, ZE_BASEITE,ZE_BASENF,ZE_CLIENTE,ZE_CODFAIX,ZE_COMIITE,ZE_COMISNF,ZE_D2CUST1,ZE_D2ICMS,ZE_D2IPI,ZE_DEMISE1,"
		cQuery += " ZE_DEMISE3,ZE_DESCCOM,ZE_DESCF,ZE_E1NUM,ZE_E1PARC,ZE_E1PREFI,ZE_E1TIPO,ZE_E1VALOR,ZE_E1VENCR,"
		cQuery += " ZE_E3NUM,ZE_E3PARC,ZE_E3PREFI,ZE_E3SEQ,ZE_E3TIPO,ZE_FILIAL,ZE_GRUPO,ZE_LOJA,ZE_PERCITE,ZE_PERCNF,"
		cQuery += " ZE_PRODD2,ZE_PVD2,ZE_QTDPARC,ZE_TOTALD2,ZE_TPFAIXA,ZE_VEND"

		cQuery += " FROM SZE060"

		cQuery += " WHERE ZE_VEND BETWEEN '"+ mv_par01 +"' AND '"+ mv_par02 +"'"
		cQuery += " AND ZE_DEMISE3 BETWEEN '"+ DtoS( mv_par03 ) +"' AND '"+ DtoS( mv_par04 ) +"'"
		cQuery += " AND ZE_CODFAIX <> ' '"
		cQuery += " AND D_E_L_E_T_ = ' '"

		cQuery += " UNION ALL"

		cQuery += " SELECT '01' EMPRESA, ZE_BASEITE,ZE_BASENF,ZE_CLIENTE,ZE_CODFAIX,ZE_COMIITE,ZE_COMISNF,ZE_D2CUST1,ZE_D2ICMS,ZE_D2IPI,ZE_DEMISE1,"
		cQuery += " ZE_DEMISE3,ZE_DESCCOM,ZE_DESCF,ZE_E1NUM,ZE_E1PARC,ZE_E1PREFI,ZE_E1TIPO,ZE_E1VALOR,ZE_E1VENCR,"
		cQuery += " ZE_E3NUM,ZE_E3PARC,ZE_E3PREFI,ZE_E3SEQ,ZE_E3TIPO,ZE_FILIAL,ZE_GRUPO,ZE_LOJA,ZE_PERCITE,ZE_PERCNF,"
		cQuery += " ZE_PRODD2,ZE_PVD2,ZE_QTDPARC,ZE_TOTALD2,ZE_TPFAIXA,ZE_VEND"

		cQuery += " FROM SZE010"

		cQuery += " WHERE ZE_VEND BETWEEN '"+ mv_par01 +"' AND '"+ mv_par02 +"'"
		cQuery += " AND ZE_DEMISE3 BETWEEN '"+ DtoS( mv_par03 ) +"' AND '"+ DtoS( mv_par04 ) +"'"
		cQuery += " AND ZE_CODFAIX <> ' '"
		cQuery += " AND D_E_L_E_T_ = ' '"
		cQuery  += "ORDER BY ZE_VEND, ZE_GRUPO, ZE_E3PREFI, ZE_E3NUM, ZE_E3PARC, ZE_E3TIPO, ZE_E1PREFI, ZE_E1NUM, ZE_E1PARC, ZE_E1TIPO, ZE_E3SEQ "

		cQuery  := ChangeQuery(cQuery)
		cSave := "\cprova\JMHA212_CONSOLIDA_"+ Dtos( Date() ) +"_"+ StrTran( Time(), ":", "" ) +".sql"
		MemoWrite( cSave, cQuery )
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "COMISSAO", .F., .T.)

		// converte campos DATA/NUMERICO
		TCSetField("COMISSAO", "ZE_DEMISE1", "D", 8, 0)
		TCSetField("COMISSAO", "ZE_DEMISE3", "D", 8, 0)
		TCSetField("COMISSAO", "ZE_E1VENCR", "D", 8, 0)
		TCSetField("COMISSAO", "ZE_TOTALD2", "N", 14,2)
		TCSetField("COMISSAO", "ZE_E1VALOR",   "N", 14,2)
			
		Processa( {|| JMH212P() }," Processando registros de comissões", "Aguarde finalização do cálculo", .T. )

	EndIf

Return

// Função que efetua o recalculo das comissões de forma consolidada
Static Function JMH212P()

	Local nRegistros := 0
	Local nComissa   := 0
	Local nValBase   := 0
	Local cVendedor  := ""
	Local cGrupo     := ""
	Local cTipoCalc  := ""
	Local cTitulo    := ""
	Local cTitSE3    := ""
	Local aVend      := {}
	Local aNf        := {}
	Local aBaseFaixa := {}

	dbSelectArea("COMISSAO")
	Count To nRegistros
	ProcRegua( nRegistros )
	COMISSAO->( dbGoTop() )

	While !COMISSAO->( Eof() )
	
		cVendedor	:= COMISSAO->ZE_VEND
		cGrupo		:= COMISSAO->ZE_GRUPO
	
		aAdd(aVend, {	cVendedor	,;
					   	cGrupo		,;
					   	0		  	,;// 3 ( descontinuado 'o calculo e feito por NF' ) --> Valor Total do grupo de produto
					   	0			,;// 4 ( descontinuado 'o calculo e feito por ITEM DA NF' ) --> % Total de desconto do grupo de produto  
					   	0			,;// 5 ( descontinuado 'o calculo e feito por NF' ) --> % FAIXA aplicada ao grupo de produto ( com base no Valor total)
						{}			})// 6 Array com as NFs do VENDEDOR + GRUPO
						
		cTipoCalc	:= ""
		aNf  		:= {}
		
		While COMISSAO->( !Eof() )  .And. cVendedor	== COMISSAO->ZE_VEND .And. cGrupo == COMISSAO->ZE_GRUPO

			aAdd(aNF, { COMISSAO->ZE_E1PREFI    ,; // 01
						COMISSAO->ZE_E1NUM      ,; // 02
						COMISSAO->ZE_E1PARC     ,; // 03
						COMISSAO->ZE_E1TIPO     ,; // 04
						0                       ,; // 05 Valor BASE
						0                       ,; // 06 Valor da COMISSAO
						0                       ,; // 07 Percentual de COMISSAO
						COMISSAO->ZE_CLIENTE    ,; // 08
						COMISSAO->ZE_LOJA       ,; // 09
						COMISSAO->ZE_E3SEQ      ,; // 10
						COMISSAO->ZE_DEMISE3    ,; // 11
						COMISSAO->ZE_PVD2       ,; // 12
						COMISSAO->ZE_DEMISE1    ,; // 13
						COMISSAO->ZE_DESCF      ,; // 14 Percentual de desconto
						COMISSAO->ZE_E3PREFI    ,; // 15
						COMISSAO->ZE_E3NUM      ,; // 16
						COMISSAO->ZE_E3PARC     ,; // 17
						COMISSAO->ZE_E3TIPO     ,; // 18
						""                      ,; // 19 Codigo da faixa
						""                      ,; // 20 Tipo de faixa
						0						,; // 21 Total acumulado nesta faixa
						{}                      ,; // 22 Itens da NF
						COMISSAO->ZE_E1VENCR    ,; // 23 Vencimento do título
						COMISSAO->ZE_E1VALOR    ,; // 24 Valor do título
						COMISSAO->EMPRESA       ,; // 25 Empresa
						COMISSAO->ZE_FILIAL     }) // 26 Filial

			cTitulo   := COMISSAO->( ZE_E1PREFI + ZE_E1NUM + ZE_E1PARC + ZE_E1TIPO + ZE_E3SEQ )
			cTitSE3   := COMISSAO->( ZE_E3PREFI + ZE_E3NUM + ZE_E3PARC + ZE_E3TIPO + ZE_E3SEQ )
	 		nComissa  := 0 // Valor de comissão
			nValBase  := 0 // Base de cálculo
			cTipoCalc := COMISSAO->ZE_TPFAIXA
			cCodFaixa := COMISSAO->ZE_CODFAIX
			
			// Enquanto for o mesmo vendedor e grupo de produto, para um mesmo título e comissão
			While COMISSAO->( !Eof() ) 	.And. cVendedor == COMISSAO->ZE_VEND .And. cGrupo == COMISSAO->ZE_GRUPO;
										.And. cTitSE3   == COMISSAO->( ZE_E3PREFI + ZE_E3NUM + ZE_E3PARC + ZE_E3TIPO + ZE_E3SEQ );
	    								.And. cTitulo 	== COMISSAO->( ZE_E1PREFI + ZE_E1NUM + ZE_E1PARC + ZE_E1TIPO + ZE_E3SEQ )

				IncProc( "Processando comissões - Vendedor: "+ COMISSAO->ZE_VEND )
				
				// Total acumulado do valor base da Nota Fiscal - duas empresas
				nValBase += COMISSAO->ZE_BASEITE
				
				aItem := { COMISSAO->ZE_PRODD2  ,; // 01-Produto
				           COMISSAO->ZE_TOTALD2 ,; // 02-Valor total do item
				           COMISSAO->ZE_PVD2    ,; // 03-Pedido do item
				           cTipoCalc            ,; // 04-Tipo de cálculo (1=% de desconto/2=Valor Acumulado grupo)
				           COMISSAO->ZE_DESCCOM ,; // 05-% de desconto comercial concedido
				           COMISSAO->ZE_BASEITE ,; // 06-Valor de base de cálculo de comissão para este item
				           COMISSAO->ZE_PERCITE ,; // 07-% Comissão de acordo com a faixa
				           COMISSAO->ZE_COMIITE ,; // 08-Valor de comissão do item
				           COMISSAO->ZE_GRUPO   ,; // 09-Grupo de Produto
				           cCodFaixa            ,; // 10-Código da faixa
				           COMISSAO->ZE_QTDPARC ,; // 11-Quantidade de Parcelas
				           COMISSAO->ZE_D2CUST1 ,; // 12-Custo unitário do item
				           COMISSAO->ZE_D2ICMS  ,; // 13-Valor de ICMS do item
				           COMISSAO->ZE_D2IPI    } // 14-Valor de IPI do item

				aAdd( aNf[ Len( aNF ), 22 ], aItem )
				
				dbSelectArea("COMISSAO")
				dbSkip()
			
			EndDo

			// Atualiza o Valor Base da Nota Fiscal
			aNf[ Len( aNF ), 5 ] := nValBase
			
			// ** Somatorio das baixas por faixa **
			
			// Pesquiso se a faixa já está no array e retorno a posição da mesma
			nPos := aScan( aBaseFaixa, { |x| x[ 1 ] == cCodFaixa } )	
			
			If nPos <= 0                                  
				aAdd( aBaseFaixa, {  cCodFaixa ,  0 } ) // Caso não esteja, adiciono a mesma ao final do array
				nPos := Len( aBaseFaixa ) // A posição atual é a última posição do array
            EndIf
            // Acumulo o valor na posição da faixa                                      
            aBaseFaixa[nPos][2] += nValBase
			
			// Se o tipo de cálculo for por Percentual de Desconto, o calculo é feito a cada item da NF
			// Neste caso já defino o valor da comissão e o percentual correspondente
			// Quando o tipo de cálculo for 2, estas posições permanecem com ZERO até o final do acumulado, quando será calculado pela faixa
			If cTipoCalc == "1" //1=Percentual de Desconto

				aNf[ Len( aNF ), 6 ] := COMISSAO->ZE_COMISNF // Valor da Comissao
				aNf[ Len( aNF ), 7 ] := COMISSAO->ZE_PERCNF  // % de comissao

			EndIf 

			// Atribuo o código e o tipo de cálculo da faixa utilizada neste grupo
			aNf[ Len( aNF ), 19 ] := cCodFaixa
			aNf[ Len( aNF ), 20 ] := cTipoCalc

		EndDo

		//Adiciono as NF ao vendedor
		aVend[ Len( aVend ), 6 ] := aNF

	EndDo

	dbSelectArea("COMISSAO")
	dbCloseArea()

	// Neste ponto todos os dados foram processados, dentro dos parâmetros definidos pelo usuário, e os valores baixados já estão acumulados por faixa
	// As comissoes de tipo de faixa igual a 2 (VALOR) serão definidas de acordo com o total acumulado em cada faixa
	For nI := 1 To Len( aVend ) // Percorro todo o array de vendedores

		For nX := 1 To Len( aVend[ nI ][ 6 ] ) // A posição 6 do array de vendedores contém um array com todas as notas, vamos percorrer uma a uma

			If aVend[ nI ][ 6 ][ nX ][ 20 ] == '2' // Tipo de cálculo definido é por faixa de valor

				cCodFaixa := aVend[ nI ][ 6 ][ nX ][ 19 ] // Verifico o código da faixa deste título / nf

				nBaseTit := aBaseFaixa[ aScan( aBaseFaixa,{ |y| y[ 1 ] == cCodFaixa } ) ][ 2 ] // Busco do array de acumulados por faixas

				aRet      := Faixa( nBaseTit, 0, aVend[nI][1], aVend[nI][2], aVend[nI][6][nX][13], aVend[nI][6][nX][25] ) // Busco o percentual de acordo com a faixa
				nPComis   := aRet[1] // Percentual de comissão definido pela faixa do valor 

				nValComis := aVend[nI][6][nX][5]  * ( nPComis / 100 ) // Calculo a comissão (posição 5 do array de notas é a base)

				aVend[nI][6][nX][06] := nValComis // Valor da Comissão
				aVend[nI][6][nX][07] := nPComis   // Percentual da Comissão
				aVend[nI][6][nX][21] := nBaseTit  // Total acumulado nesta faixa

				_aIteNf := aVend[nI][6][nX][22]

				For _jX := 1 To Len( _aIteNf )
					aVend[nI][6][nX][22][_jX][07] := nPComis
					aVend[nI][6][nX][22][_jX][08] := aVend[nI][6][nX][22][_jX][06] * ( nPComis / 100 )
				Next

			EndIf

        Next
    Next

	If Len(aVend) > 0
		GravaSZF( aVend )   // Gravar as informações detalhadas na tabela de consolidação de comissões
		GravaComis( aVend ) // Gravação das comissões calculadas no SE3 (atualização dos valores)
		Aviso( "Finalizado!" ,"Processo de consolidação de comissões concluido!", { "OK" } )	
	Else
		Aviso( "Atencao!"    ,"Para o período informado, não foram encontradas comissões. Verifique os parametros!", { "OK" } )	
	EndIf

Return

// Função que determina o percentual de comissão a ser aplicado de acordo com a faixa
Static Function Faixa( nVenda, nDesc, cVend, cGrupo, dDtEmis, cCodEmpr )
	
	Local cQuery  := ""
	Local nPComis := 0
	Local cFaixa  := ""                                        
	
	DbSelectArea("SBM")
	DbSetOrder(1)
	DbSeek( xFilial("SBM") + cGrupo )
	
   	If !Empty( SBM->BM_GRPCOMI ) //Grupo de comissao
		cGrupo := SBM->BM_GRPCOMI	
	EndIf	
	   
	If nVenda > 0  .And. nDesc == 0  	// faixa por valor (ZB_TIPO = 2)
	
		// Tabela especifica ( Regras de COMISSAO )
		// Procuro a faixa do VENDEDOR + GRUPO + VENDA
		cQuery := " SELECT ZB_COMIS, ZB_FAIXA "
		cQuery += " FROM " + RetSqlName("SZB")
		cQuery += " WHERE ZB_FILIAL  = '" + xFilial("SZB") + "'"
		cQuery += "	AND ZB_VEND    = '"+ cVend	+"'"
		cQuery += "	AND ZB_GRUPO   = '"+ cGrupo +"'"
		cQuery += "	AND ZB_FAXDE   <= "+ cValToChar(nVenda) 
		cQuery += "	AND ZB_FAXATE  >= "+ cValToChar(nVenda)
		cQuery += "	AND ZB_VIGENC  <= '"+ DToS(dDtEmis) + "'"
		cQuery += "	AND ZB_VIGEFIM >= '"+ DToS(dDtEmis) + "'"
		cQuery += "	AND D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery(cQuery)                           
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "FAIXA", .F., .T.)
	    
		TcSetField("FAIXA","ZB_COMIS","N",6,2)
		
		FAIXA->( dbGoTop() )
		If FAIXA->( !Eof() )
					  
			nPComis := FAIXA->ZB_COMIS
			cFaixa  := FAIXA->ZB_FAIXA 
			
		Else // Se nao existir, procuro a faixa do GRUPO + VENDA 
		
			FAIXA->( dbCloseArea() )
		
			cQuery := " SELECT ZB_COMIS, ZB_FAIXA "
			cQuery += " FROM " + RetSqlName("SZB")
			cQuery += " WHERE ZB_FILIAL  = '" + xFilial("SZB") + "'"
			cQuery += "	AND ZB_VEND    = ''"
			cQuery += "	AND ZB_GRUPO   = '"+ cGrupo +"'"
			cQuery += "	AND ZB_FAXDE   <= "+ cValToChar(nVenda) 
			cQuery += "	AND ZB_FAXATE  >= "+ cValToChar(nVenda)
			cQuery += "	AND ZB_VIGENC  <= '"+ DToS(dDtEmis) + "'"
			cQuery += "	AND ZB_VIGEFIM >= '"+ DToS(dDtEmis) + "'"
			cQuery += "	AND D_E_L_E_T_ <> '*' "
			
			cQuery := ChangeQuery(cQuery)                           
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "FAIXA", .F., .T.)
		
			TcSetField("FAIXA","ZB_COMIS","N",6,2)
	
			FAIXA->( dbGoTop() )
			If FAIXA->( !Eof() )
					  
				nPComis := FAIXA->ZB_COMIS
				cFaixa  := FAIXA->ZB_FAIXA 
			
			EndIf
			
		EndIf
		
		FAIXA->( dbCloseArea() )
	
	EndIf	
	// Se não encontrar a faixa pelo valor, 
	// busco pelo VENDEDOR + GRUPO + DESCONTO
	If nVenda == 0 .And. nDesc >= 0
		
		cQuery := " SELECT ZB_COMIS, ZB_FAIXA "
		cQuery += " FROM " + RetSqlName("SZB")
		cQuery += " WHERE ZB_FILIAL  = '" + xFilial("SZB") + "'"
		cQuery += "	AND ZB_VEND    = '"+ cVend	+"'"
		cQuery += "	AND ZB_GRUPO   = '"+ cGrupo	+"'"
		cQuery += "	AND ZB_FAXDE   <= "+ cValToChar(nDesc) 
		cQuery += "	AND ZB_FAXATE  >= "+ cValToChar(nDesc)
		cQuery += "	AND ZB_VIGENC  <= '"+ DToS(dDtEmis) + "'"
		cQuery += "	AND ZB_VIGEFIM >= '"+ DToS(dDtEmis) + "'"
		cQuery += "	AND D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery(cQuery)                           
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "FAIXA", .F., .T.)
	
		TcSetField("FAIXA","ZB_COMIS","N",6,2)

		FAIXA->(dbGoTop())
		If FAIXA->(!Eof())
			
			nPComis := FAIXA->ZB_COMIS
			cFaixa  := FAIXA->ZB_FAIXA 
		
		Else // Se nao existir, procuro a faixa do GRUPO + DESCONTO
			
			FAIXA->(dbCloseArea())
			
			cQuery := " SELECT ZB_COMIS, ZB_FAIXA "
			cQuery += " FROM " + RetSqlName("SZB")
			cQuery += " WHERE ZB_FILIAL  = '" + xFilial("SZB") + "'"
			cQuery += "	AND ZB_VEND    = ''"
			cQuery += "	AND ZB_GRUPO   = '"+ cGrupo + "'"
			cQuery += "	AND ZB_FAXDE   <= "+ cValToChar(nDesc) 
			cQuery += "	AND ZB_FAXATE  >= "+ cValToChar(nDesc)
			cQuery += "	AND ZB_VIGENC  <= '"+ DToS(dDtEmis) + "'"
			cQuery += "	AND ZB_VIGEFIM >= '"+ DToS(dDtEmis) + "'"
			cQuery += "	AND D_E_L_E_T_ <> '*' "
			
			cQuery := ChangeQuery(cQuery)                           
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "FAIXA", .F., .T.)
		
			TcSetField("FAIXA","ZB_COMIS","N",6,2)

			FAIXA->(dbGoTop())
			If FAIXA->(!Eof())
					  
				nPComis := FAIXA->ZB_COMIS
				cFaixa  := FAIXA->ZB_FAIXA 
		
			EndIf
		EndIf
		
		FAIXA->(dbCloseArea())
		
	EndIf	
	
Return( { nPComis , cFaixa } )

// Função que grava as perguntas de cada rotina
Static Function J212PERG( cPergs, aRegs )

	Local cPerg   := PadR( cPergs, 10 )
	Local i, j

	For i := 1 to Len( aRegs )
		If !SX1->( dbSeek( cPerg + aRegs[ i, 2 ] ) )
			SX1->( RecLock("SX1",.T.) )
				SX1->X1_GRUPO    := aRegs[ i, 01 ]
				SX1->X1_ORDEM    := aRegs[ i, 02 ]
				SX1->X1_PERGUNT  := aRegs[ i, 03 ]
				SX1->X1_PERSPA   := aRegs[ i, 03 ]
				SX1->X1_PERENG   := aRegs[ i, 03 ]
				SX1->X1_VARIAVL  := aRegs[ i, 04 ]
				SX1->X1_TIPO     := aRegs[ i, 05 ]
				SX1->X1_TAMANHO  := aRegs[ i, 06 ]
				SX1->X1_DECIMAL  := aRegs[ i, 07 ]
				SX1->X1_PRESEL   := aRegs[ i, 08 ]
				SX1->X1_GSC      := aRegs[ i, 09 ]
				SX1->X1_VALID    := aRegs[ i, 10 ]
				SX1->X1_VAR01    := aRegs[ i, 11 ]
				SX1->X1_DEF01    := aRegs[ i, 12 ]
				SX1->X1_CNT01    := aRegs[ i, 13 ]
				SX1->X1_VAR02    := aRegs[ i, 14 ]
				SX1->X1_DEF02    := aRegs[ i, 15 ]
				SX1->X1_CNT02    := aRegs[ i, 16 ]
				SX1->X1_VAR03    := aRegs[ i, 17 ]
				SX1->X1_DEF03    := aRegs[ i, 18 ]
				SX1->X1_CNT03    := aRegs[ i, 19 ]
				SX1->X1_VAR04    := aRegs[ i, 20 ]
				SX1->X1_DEF04    := aRegs[ i, 21 ]
				SX1->X1_CNT04    := aRegs[ i, 22 ]
				SX1->X1_VAR05    := aRegs[ i, 23 ]
				SX1->X1_DEF05    := aRegs[ i, 24 ]
				SX1->X1_CNT05    := aRegs[ i, 25 ]
				SX1->X1_F3       := aRegs[ i, 26 ]
			SX1->( MsUnlock() )
		Endif
	Next

Return()

// Função que atualiza os valores de comissão em ambas as empresas
Static Function GravaComis( aVend )

	Local nZ     := 0
	Local nY     := 0
	Local cQuery := ""
	Local cVcto  := ""

	SA3->( dbSetOrder(1) )
	
	ProcRegua( Len( aVend ) )
		
	For nZ := 1 To Len( aVend ) // Percorre o array de vendedores
		
		// Posiciona no cadastro do Vendedor
		SA3->( dbSeek( xFilial("SA3") + aVend[ nZ, 1 ] ) )
		
		_nTotNf := Len( aVend[ nZ, 6 ] )
		
		If _nTotNf > 0  // Se tiverem notas fiscais associadas a este vendedor
		
			For nY := 1 To _nTotNf // Para cada uma das notas
			
				IncProc("NF " + aVend[ nZ, 6 ][ nY, 1 ] + aVend[ nZ, 6 ][ nY, 2 ] + aVend[ nZ, 6 ][ nY, 3 ] )
				
				If aVend[ nZ, 6 ][ nY, 6 ] > 0 // Posição 6 da nota é o valor da comissão
				
					cQuery := " SELECT *"
					cQuery += " FROM SE3"+ aVend[ nZ, 6 ][ nY, 25 ] +"0" // Posição 25 da nota é a empresa
					cQuery += " WHERE E3_FILIAL  = '"+ aVend[ nZ, 6 ][ nY, 26 ] +"'" // Posição 26 da nota é a filial
					cQuery += "	  AND E3_VEND    = '"+ aVend[ nZ, 1 ] +"'"
					cQuery += "	  AND E3_CODCLI  = '"+ aVend[ nZ, 6 ][ nY, 08 ] +"'"
					cQuery += "	  AND E3_LOJA    = '"+ aVend[ nZ, 6 ][ nY, 09 ] +"'" 
					cQuery += "	  AND E3_PREFIXO = '"+ aVend[ nZ, 6 ][ nY, 01 ] +"'"
					cQuery += "	  AND E3_NUM     = '"+ aVend[ nZ, 6 ][ nY, 02 ] +"'"
					cQuery += "	  AND E3_PARCELA = '"+ aVend[ nZ, 6 ][ nY, 03 ] +"'"
					cQuery += "	  AND E3_TIPO    = '"+ aVend[ nZ, 6 ][ nY, 04 ] +"'"
					cQuery += "	  AND E3_SEQ     = '"+ aVend[ nZ, 6 ][ nY, 10 ] +"'"
					cQuery += "	  AND E3_EMISSAO = '"+ DTOS( aVend[ nZ, 6 ][ nY, 11 ] ) +"'"
					cQuery += "	  AND E3_DATA   = ''"
					cQuery += "	  AND E3_GRUPO  = '"+ aVend[ nZ, 2 ] +"'"
					cQuery += "	  AND E3_ORIPROG= 'JMHA210'"
					
					cQuery += "	  AND D_E_L_E_T_ <> '*' "
			
					cQuery := ChangeQuery(cQuery)                           
					dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMPVE", .F., .T.)
					
					TMPVE->( dbGoTop() )
					
					If TMPVE->( !Eof() ) // Verifica se já existe título de comissão gerado para esta nota
						
						// Atualiza os valores
						cQuery := "UPDATE SE3"+ aVend[ nZ, 6 ][ nY, 25 ] +"0 "
						cQuery += "SET E3_BASE    = "+ Str( aVend[ nZ, 6 ][ nY, 05 ] ) +", "
						cQuery += "    E3_COMIS   = "+ Str( aVend[ nZ, 6 ][ nY, 06 ] ) +", "
						cQuery += "    E3_PORC    = "+ Str( aVend[ nZ, 6 ][ nY, 07 ] ) +", "
						cQuery += "    E3_DESCFIN = "+ Str( aVend[ nZ, 6 ][ nY, 14 ] ) +", "
						cQuery += "    E3_GRUPO   = '"+ aVend[ nZ, 2 ] +"', "
						cQuery += "    E3_ORIPROG = 'JMHA210' "
						cQuery += "WHERE R_E_C_N_O_ = "+ AllTrim( Str( TMPVE->R_E_C_N_O_ ) )
						
					Else
					
						cVcto := StoD( Strzero( Year( dDataBase ), 4 ) + Strzero( Month( dDataBase ), 2 ) + Strzero( SA3->A3_DIA, 2 ) )
						cVcto := Iif( cVcto < dDataBase, DtoS( dDataBase ), DtoS( cVcto ) )

						// Se não existir, cria o título de comissão
						cQuery := "INSERT INTO SE3"+ aVend[ nZ, 6 ][ nY, 25 ] +"0 ( "

						cQuery += "E3_FILIAL,"
						cQuery += "E3_VEND,"
						cQuery += "E3_GRUPO,"
						cQuery += "E3_NUM,"
						cQuery += "E3_EMISSAO,"
						cQuery += "E3_SERIE,"
						cQuery += "E3_CODCLI,"
						cQuery += "E3_LOJA,"
						cQuery += "E3_BASE,"
						cQuery += "E3_PORC,"
						cQuery += "E3_COMIS,"
						cQuery += "E3_PREFIXO,"
						cQuery += "E3_PARCELA,"
						cQuery += "E3_TIPO,"
						cQuery += "E3_PEDIDO,"
						cQuery += "E3_SEQ,"
						cQuery += "E3_DESCFIN,"
						cQuery += "E3_BAIEMI,"
						cQuery += "E3_ORIGEM,"
						cQuery += "E3_MOEDA,"
						cQuery += "E3_ORIPROG,"
						cQuery += "E3_VENCTO,"
						cQuery += "R_E_C_N_O_"

						cQuery += ") VALUES ("

						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 26 ] +"', "
						cQuery += "'"+ aVend[ nZ, 1 ] +"', "
						cQuery += "'"+ aVend[ nZ, 2 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 02 ] +"', "
						cQuery += "'"+ DtoS( aVend[ nZ, 6 ][ nY, 11 ] ) +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 01 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 08 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 09 ] +"', "
						cQuery += Str( aVend[ nZ, 6 ][ nY, 05 ], TamSX3("E3_BASE")[1], TamSX3("E3_BASE")[2] ) +", "
						cQuery += Str( aVend[ nZ, 6 ][ nY, 07 ], TamSX3("E3_PORC")[1], TamSX3("E3_PORC")[2] ) +", "
						cQuery += Str( aVend[ nZ, 6 ][ nY, 06 ], TamSX3("E3_COMIS")[1], TamSX3("E3_COMIS")[2] ) +", "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 01 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 03 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 04 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 12 ] +"', "
						cQuery += "'"+ aVend[ nZ, 6 ][ nY, 10 ] +"', "
						cQuery += Str( aVend[ nZ, 6 ][ nY, 14 ], TamSX3("E3_DESCFIN")[1], TamSX3("E3_DESCFIN")[2] ) +", "
						cQuery += "'B', "
						cQuery += "'F', "
						cQuery += "'01', "
						cQuery += "'JMHA210', "
						cQuery += "'"+ cVcto +"', "
						cQuery += "(SELECT ISNULL( MAX(R_E_C_N_O_), 0 ) + 1 R_E_C_N_O_ FROM SE3"+ aVend[ nZ, 6 ][ nY, 25 ] +"0)"
						cQuery += ")"
						
					EndIf

					TcSqlExec( cQuery )
					TMPVE->( dbcloseArea() )
				
				EndIf
									
			Next nY	
			
		EndIf
	
	Next nZ
	
	ProcRegua( Len( aVend ) )
		
Return

// Função criada para gravar as informações detalhadas do cálculo consolidado
Static Function GravaSZF( _aVend )
	
	Local _nV  := 0
	Local _nC  := 0
	Local _nI  := 0
	Local aVen := _aVend
	Local aNfs := {}
	Local aIte := {}
	
	For _nV := 1 To Len( aVen )
	
		aNfs := aVen[ _nV, 6 ]
		
		For _nC := 1 To Len( aNfs )
		
			aIte := aNfs[ _nC, 22 ]
			
			For _nI := 1 To Len( aIte )

				nDescF := Iif( aNfs[ _nC, 14 ] > -99, aNfs[ _nC, 14 ], 0 ) // Desconto Financeiro
				
				cQuery := "INSERT INTO SZF010 ( " // Tabela única para as duas empresas

				cQuery += "ZF_EMPRESA,"
				cQuery += "ZF_FILIAL, "
				cQuery += "ZF_VEND,   "
				cQuery += "ZF_GRUPO,  "
				cQuery += "ZF_CODFAIX,"
				cQuery += "ZF_TPFAIXA,"
				cQuery += "ZF_DESCF,  "
				cQuery += "ZF_QTDPARC,"
				cQuery += "ZF_CLIENTE,"
				cQuery += "ZF_LOJA,   "
				cQuery += "ZF_E3PREFI,"
				cQuery += "ZF_E3NUM,  "
				cQuery += "ZF_E3PARC, "
				cQuery += "ZF_E3TIPO, "
				cQuery += "ZF_E3SEQ,  "
				cQuery += "ZF_E1PREFI,"
				cQuery += "ZF_E1NUM,  "
				cQuery += "ZF_E1PARC, "
				cQuery += "ZF_E1TIPO, "
				cQuery += "ZF_BASENF, "
				cQuery += "ZF_COMISNF,"
				cQuery += "ZF_PERCNF, "
				cQuery += "ZF_BASEITE,"
				cQuery += "ZF_PERCITE,"
				cQuery += "ZF_COMIITE,"
				cQuery += "ZF_DEMISE1,"
				cQuery += "ZF_DEMISE3,"
				cQuery += "ZF_TOTALD2,"
				cQuery += "ZF_PRODD2, "
				cQuery += "ZF_PVD2,   "
				cQuery += "ZF_DESCCOM,"
				cQuery += "ZF_E1VENCR,"
				cQuery += "ZF_E1VALOR,"
				cQuery += "ZF_D2CUST1,"
				cQuery += "ZF_D2ICMS, "
				cQuery += "ZF_D2IPI,  "
				cQuery += "R_E_C_N_O_ "

				cQuery += ") VALUES ("

				cQuery += "'"+ aNfs[ _nC, 25 ] +"', " // Empresa
				cQuery += "'"+ aNfs[ _nC, 26 ] +"', " // Filial
				cQuery += "'"+ aVen[ _nV, 01 ] +"', " // Vendedor
				cQuery += "'"+ aIte[ _nI, 09 ] +"', " // Grupo de Produto
				cQuery += "'"+ aIte[ _nI, 10 ] +"', " // Código da Faixa
				cQuery += "'"+ aIte[ _nI, 04 ] +"', " // Tipo de Cálculo (Faixa de Desconto ou Faixa de Faturamento)
				cQuery += Str( nDescF, TamSx3("ZF_DESCF")[1], TamSx3("ZF_DESCF")[2] ) +", " // Desconto Financeiro
				cQuery += Str( aIte[ _nI, 11 ], TamSx3("ZF_QTDPARC")[1], 0 ) +", " // Quantidade de parcelas da condição
				cQuery += "'"+ aNfs[ _nC, 08 ] +"', " // Cliente
				cQuery += "'"+ aNfs[ _nC, 09 ] +"', " // Loja
				cQuery += "'"+ aNfs[ _nC, 15 ] +"', " // Prefixo do SE3
				cQuery += "'"+ aNfs[ _nC, 16 ] +"', " // Número do SE3
				cQuery += "'"+ aNfs[ _nC, 17 ] +"', " // Parcela do SE3
				cQuery += "'"+ aNfs[ _nC, 18 ] +"', " // Tipo do SE3
				cQuery += "'"+ aNfs[ _nC, 10 ] +"', " // Sequencia do SE3
				cQuery += "'"+ aNfs[ _nC, 01 ] +"', " // Prefixo do SE1
				cQuery += "'"+ aNfs[ _nC, 02 ] +"', " // Número do SE1
				cQuery += "'"+ aNfs[ _nC, 03 ] +"', " // Parcela do SE1
				cQuery += "'"+ aNfs[ _nC, 04 ] +"', " // Tipo do SE1
				cQuery += Str( aNfs[ _nC, 05 ], TamSx3("ZF_BASENF")[1] , TamSx3("ZF_BASENF")[2] )  +", "  // Base da faixa nesta nota
				cQuery += Str( aNfs[ _nC, 06 ], TamSx3("ZF_COMISNF")[1], TamSx3("ZF_COMISNF")[2] ) +", "  // Comissão da faixa nesta nota
				cQuery += Str( aNfs[ _nC, 07 ], TamSx3("ZF_PERCNF")[1] , TamSx3("ZF_PERCNF")[2] )  +", "  // Percentual de comissão da faixa nesta nota
				cQuery += Str( aIte[ _nI, 06 ], TamSx3("ZF_BASEITE")[1], TamSx3("ZF_BASEITE")[2] ) +", "  // Base do item
				cQuery += Str( aIte[ _nI, 07 ], TamSx3("ZF_PERCITE")[1], TamSx3("ZF_PERCITE")[2] ) +", "  // Percentual de comissão do item
				cQuery += Str( aIte[ _nI, 08 ], TamSx3("ZF_COMIITE")[1], TamSx3("ZF_COMIITE")[2] ) +", "  // Comissão do item
				cQuery += "'"+ DtoS( aNfs[ _nC, 13 ] ) +"', " // Data de Emissão do SE1 (mesma da nota fiscal)
				cQuery += "'"+ DtoS( aNfs[ _nC, 11 ] ) +"', " // Data de emissão do SE3 (mesma da baixa do título no SE1)
				cQuery += Str( aIte[ _nI, 02 ], TamSx3("ZF_TOTALD2")[1], TamSx3("ZF_TOTALD2")[2] )  +", " // Total do item na venda
				cQuery += "'"+ aIte[ _nI, 01 ] +"', " // Produto do item da nota
				cQuery += "'"+ aIte[ _nI, 03 ] +"', " // Pedido de venda
				cQuery += Str( aIte[ _nI, 05 ], TamSx3("ZF_DESCCOM")[1], TamSx3("ZF_DESCCOM")[2] ) +", " // Percentual de desconto comercial do item (quando cálculo for por faixa de desconto)
				cQuery += "'"+ DtoS( aNfs[ _nC, 23 ] ) +"', " // Vencimento Real do título
				cQuery += Str( aNfs[ _nC, 24 ], TamSx3("ZF_E1VALOR")[1], TamSx3("ZF_E1VALOR")[2] ) +", " // Valor original do título
				cQuery += Str( aIte[ _nI, 12 ], TamSx3("ZF_D2CUST1")[1], TamSx3("ZF_D2CUST1")[2] ) +", " // Custo unitário do item
				cQuery += Str( aIte[ _nI, 13 ], TamSx3("ZF_D2ICMS")[1] , TamSx3("ZF_D2ICMS")[2] )  +", " // Icms do item
				cQuery += Str( aIte[ _nI, 14 ], TamSx3("ZF_D2IPI")[1]  , TamSx3("ZF_D2IPI")[2] )   +", " // Ipi do item
				cQuery += "(SELECT ISNULL( MAX(R_E_C_N_O_), 0 ) + 1 R_E_C_N_O_ FROM SZF010)"
				cQuery += ")"

				TcSqlExec( cQuery )

			Next
		Next
	Next
	
Return

// Relatório de Comissões Consolidadas
User Function JMHA212R

	Local oReport1
	Local oReport2
	Local cPerg := "JMHR800"
	
	aAreaSM0 := SM0->( GetArea() )
	
	SM0->( dbSeek("01") )

	oReport1 := ReportDef("01")
	oReport1:PrintDialog()
	oReport1 := Nil

	SM0->( dbSeek("06") )

	oReport2 := ReportDef("06")
	oReport2:PrintDialog()
	oReport2 := Nil
	
	RestArea( aAreaSM0 )

Return

// Função que define o layout do relatório
Static Function ReportDef( cEmpresa )

	Local oReport 
	Local oSecVend
	Local oSecClie
	Local oSecMovi
	Local oSecLinh
	Local oBreak1
	Local nN      := 0
	Local cReport := "JMHA212R"+ cEmpresa
	Local cPerg   := "JMHR800"
	Local cTitulo := "Comissoes Consolidadas por Linha de Produto"
	Local cDescri := "Este relatorio ira emitir o relatorio de comissao, conforme os parametros, com os valores consolidados."
	Local aOrdem  := {"Vendedor + Cliente + Loja + NF"}
	Local lAglut
	
	Pergunte( cPerg, .F. )
	lAglut  := ( mv_par12 == 1 )
	oReport := TReport():New( cReport, cTitulo, "JMHR800", { |oReport| Imprimir( oReport, cPerg, lAglut, cEmpresa ) }, cDescri )
	
	// Define a seção Vendedor
	oSecVend := TRSection():New( oReport, "Vendedor", {"SA3"} , aOrdem )
	TRCell():New( oSecVend, "A3_COD"	, "SA3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/)
	TRCell():New( oSecVend, "A3_NOME"	, "SA3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/, /*lPixel*/, /*{|| code-block de impressao }*/)
	
	// Define a secao Cliente
	oSecClie := TRSection():New( oSecVend, "Cliente", {"SA1"} , aOrdem )
	oSecClie:SetLeftMargin(3)
	TRCell():New( oSecClie, "A1_COD"  	, "SA1" ,"Codigo"         	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecClie, "A1_LOJA"  	, "SA1" ,"Loja"  		    ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecClie, "A1_NOME"  	, "SA1" ,"Nome do cliente"	,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	// Define a secao Movimentos
	oSecMovi := TRSection():New( oSecVend, "Movimentos", {"SE3", "SE1", "SD2"} , aOrdem )
	oSecMovi:SetLeftMargin(5)
	
	TRCell():New( oSecMovi, "EMPRESA" 	    , "XXX" ,"Emp"   		 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E1_PREFIXO" 	, "SE1" ,"Prf"   		 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E1_NUM"	 	, "SE1" ,"Numero"		 ,/*Picture*/,9,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E1_PARCELA"	, "SE1" ,"P  "			 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E1_EMISSAO"	, "SE1" ,"Emissao"		 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E1_VENCREA"	, "SE1" ,"Venc.Real"	 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E3_EMISSAO"	, "SE3" ,"Dt. Baixa"	 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E1_VALOR" 		, "SE1" ,"Valor Titulo"  ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E3_BASE" 		, "SE3" ,"Base Comissao" ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "B1_GRUPO" 		, "SB1" ,"Grupo"     	 ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "D2_DESC"		, "SD2" ,"% Desconto"	 ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	// Jean Rehermann - Solutio IT - 03/05/2017 - Se aglutina pelo item nesta coluna mostrará a base aglutinada e não o valor de cada item
	If lAglut
		TRCell():New( oSecMovi, "D2_TOTAL" 		, "SD2" ,"Valor Base"  	 ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	Else
		TRCell():New( oSecMovi, "D2_TOTAL" 		, "SD2" ,"Valor Item"  	 ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	EndIf
	TRCell():New( oSecMovi, "E3_PORC" 		, "SE3" ,"% Comissao"  	 ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "E3_COMIS" 		, "SE3" ,"Vlr Comis."  	 ,/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "D2_CUSTO1"		, "SD2" ,"Custo p/Parcel",/*Picture*/,1,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecMovi, "MARG_1" 		, "XXX" ,"Margem" 	 	 ,"@E 999.99",6.2,/*lPixel*/,/*{|| code-block de impressao }*/)
	
	// Define a secao Participacao Vendedor por Linha
	oSecLinh := TRSection():New( oSecVend, "Participacao", {"SE3","SD2"} , aOrdem )
	oSecLinh:SetLeftMargin(3)
	TRCell():New( oSecLinh, "LINHAP" 		, "XXX" ,"Grupo de Produto"	,"@!"					,25,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecLinh, "FAIXA" 		, "XXX" ,"Faixa "	        ,"@!"					,10,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecLinh, "DTINI" 		, "XXX" ,"Vigencia Ini"	    ,"@!"					,10,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecLinh, "DTFIM" 		, "XXX" ,"Vigencia Final"	,"@!"					,10,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecLinh, "BASE"	 		, "XXX" ,"Base de Calculo"	,"@E 99,999,999.99"		,11.2,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New( oSecLinh, "COMIS"			, "XXX" ,"Comissao" 		,"@E 99,999,999.99"		,11.2,/*lPixel*/,/*{|| code-block de impressao }*/)

		
	// Total por Vendedor
	oBreak1 := TRBreak():New(oSecVend, oSecLinh:Cell("LINHAP"), "Total Vendedor :",.f.)
	TRFunction():New(oSecLinh:Cell("BASE" ), "TOT1", "SUM", oBreak1,,,, .F., .F.)
	TRFunction():New(oSecLinh:Cell("COMIS"), "TOT9", "SUM", oBreak1,,,, .F., .F.)
	
Return(oReport)

// Função com a lógica do relatório
Static Function Imprimir(oReport, cPerg, lAglut, cEmpresa)

	Local lSaltPag	:= .F.
	Local lMargem	:= .F.
	Local lAnalitico:= .F.
	Local cQuery	:= ""
	Local cVendedor	:= ""
	Local cClie 	:= ""
	Local cNf		:= ""
	Local cPref 	:= ""
	Local cNum  	:= ""
	Local cPar  	:= ""
	Local cTip  	:= ""	 
	Local cGrupo	:= ""
	Local cTipoFaixa:= ""
	Local nZ		:= 0
	Local nY		:= 0
	Local nPos		:= 0
	Local nQtdParc	:= 0
	Local nValComis	:= 0
	Local nPerComis	:= 0
	Local nPercent 	:= 0
	Local nTotPer 	:= 0
	Local nPerDesc	:= 0	
	Local nRegistro	:= 0
	Local aVend		:= {}
	Local aNF      	:= {}
	Local aLinha	:= {}
	Local cEmpAtu   := Iif( cEmpresa == Nil, cEmpAnt, cEmpresa )
	Local oSecVend	:= oReport:Section(1)
	Local oSecClie	:= oReport:Section(1):Section(1)
	Local oSecMovi	:= oReport:Section(1):Section(2)
	Local oSecLinh	:= oReport:Section(1):Section(3)
	Local nImpFed 	:= GetMV('JO_IMPFED') // CSLL=1,02%   PIS=3%  COFINS=0,65%  Imp.Renda=1,08%
	
	SA3->( dbSetOrder(1) )
	SE1->( dbSetOrder(1) )
	SBM->( dbSetOrder(1) )
	
	Pergunte(cPerg, .F.)
  
	cTitulo := oReport:cTitle
	oReport:cTitle := cTitulo + " - Periodo de Apuracao: " + DtoC( Mv_Par01 ) + " a " +   DtoC( Mv_Par02 )
	
	lAnalitico	:= ( MV_PAR09 == 1 ) 
	lSaltPag	:= ( MV_PAR10 == 1 )
	lMargem		:= ( MV_PAR11 == 1 )
		                         
	cQuery  := "SELECT * "
	cQuery  += "FROM SZF010 "
	cQuery  += "WHERE ZF_FILIAL       = '"+ xFilial('SZF') +"' "
	cQuery  += "AND   ZF_DEMISE3     >= '"+ Dtos(MV_PAR01) +"' "
	cQuery  += "AND   ZF_DEMISE3     <= '"+ Dtos(MV_PAR02) +"' "
	cQuery  += "AND   ZF_VEND        >= '"+ MV_PAR07       +"' "
	cQuery  += "AND   ZF_VEND        <= '"+ MV_PAR08       +"' "
	cQuery  += "AND   ZF_CLIENTE     >= '"+ MV_PAR03       +"' "
	cQuery  += "AND   ZF_LOJA        >= '"+ MV_PAR04       +"' "
	cQuery  += "AND   ZF_CLIENTE     <= '"+ MV_PAR05       +"' "
	cQuery  += "AND   ZF_LOJA        <= '"+ MV_PAR06       +"' "
	cQuery  += "AND   ZF_EMPRESA      = '"+ cEmpAtu        +"' "
	cQuery  += "AND   D_E_L_E_T_  <> '*' "
	cQuery  += "ORDER BY ZF_VEND, ZF_E3PREFI, ZF_E3NUM, ZF_E3PARC, ZF_E3TIPO, ZF_E1PREFI, ZF_E1NUM, ZF_E1PARC, ZF_E1TIPO, ZF_E3SEQ "
	
	cQuery  := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "COMISSAO", .F., .T.)
	
	// converte campos DATA/NUMERICO
	TCSetField('COMISSAO', "ZF_DEMISE1", "D", 8, 0)
	TCSetField('COMISSAO', "ZF_DEMISE3", "D", 8, 0)
	TCSetField('COMISSAO', "ZF_BASENF" , "N", 14,2)
	TCSetField('COMISSAO', "ZF_TOTALD2", "N", 14,2)
	TCSetField('COMISSAO', "ZF_E1VENCR", "D", 8,0)
	TCSetField('COMISSAO', "ZF_E1VALOR", "N", 14,2)
	TCSetField('COMISSAO', "ZF_D2CUST1", "N", 14,2)
		
	Count To nRegistros
	oReport:SetMeter(nRegistros)
	
	COMISSAO->( dbGoTop() )
	While COMISSAO->( !Eof() )
	
		oReport:IncMeter()
		cVendedor:= COMISSAO->ZF_VEND
		
		aAdd(aVend, {	cVendedor	,; 
						{}			,;//2  Array com a NF do VENDEDOR + GRUPO
						{}			})//3  Array com os totais por GRUPO

		aNF 	:= {}
		aLinha 	:= {}

		While COMISSAO->( !Eof() )  .And. cVendedor == COMISSAO->ZF_VEND

			aItem   := {}
			nTotPer := 0
			cNF	    := COMISSAO->( ZF_E3PREFI + ZF_E3NUM + ZF_E3PARC + ZF_E3TIPO + ZF_E3SEQ + DTOS( ZF_DEMISE3 ) )

			While COMISSAO->( !Eof() )  .And. cVendedor == COMISSAO->ZF_VEND;
										.And. cNF == COMISSAO->( ZF_E3PREFI + ZF_E3NUM + ZF_E3PARC + ZF_E3TIPO + ZF_E3SEQ + DTOS( ZF_DEMISE3 ) )

				nPerDesc   := COMISSAO->ZF_DESCCOM // Desconto Comercial
                cTipoFaixa := COMISSAO->ZF_TPFAIXA // Tipo de Cálculo (1 = % Desconto/2 = Volume Faturamento )
				cFaixa     := COMISSAO->ZF_CODFAIX // Código Faixa de Comissao
				nQtdParc   := COMISSAO->ZF_QTDPARC // Quantidade de parcelas
				nPDescFin  := COMISSAO->ZF_DESCF   // Desconto Financeiro -> Baixa parcial ou Decrescimo ou Pagto parcela fatura/liq
				nValBase   := COMISSAO->ZF_BASEITE // Base de Comissão do item
				nPerComis  := COMISSAO->ZF_PERCITE // Percentual de comissão do item
				nValComis  := COMISSAO->ZF_COMIITE // Valor de comissão do item
				cEmpresa   := COMISSAO->ZF_EMPRESA // Empresa de origem do documento e comissão
                
				aAdd( aItem, {	COMISSAO->ZF_E1PREFI	,;// 1
								COMISSAO->ZF_E1NUM		,;// 2
								COMISSAO->ZF_E1PARC	    ,;// 3
								COMISSAO->ZF_E1TIPO		,;// 4
								COMISSAO->ZF_BASENF		,;// 5 Valor BASE
								nValComis				,;// 6 Valor da COMISSAO
								nPerComis				,;// 7 Percentual de COMISSAO
								COMISSAO->ZF_CLIENTE	,;// 8
								COMISSAO->ZF_LOJA		,;// 9
								Posicione("SA1", 1, xFilial("SA1")+COMISSAO->ZF_CLIENTE+COMISSAO->ZF_LOJA, "A1_NOME"),;// 10
								COMISSAO->ZF_E3SEQ		,;// 11
								COMISSAO->ZF_DEMISE1	,;// 12
								COMISSAO->ZF_PVD2		,;// 13
						        COMISSAO->ZF_D2CUST1 / nQtdParc ,;// 14     
				               	nValBase                ,;// 15
				               	COMISSAO->ZF_D2ICMS / nQtdParc ,;// 16
				               	COMISSAO->ZF_D2IPI  / nQtdParc ,;// 17
				               	COMISSAO->ZF_E1VENCR	,;// 18
				               	nPerDesc				,;// 19
				               	COMISSAO->ZF_E1VALOR	,;// 20
	       					   	COMISSAO->ZF_GRUPO		,;// 21
	       					   	COMISSAO->ZF_DEMISE3	,;// 22
	       					   	cFaixa 					,;// 23
	       					   	COMISSAO->ZF_PRODD2		,;// 24
	       					   	cEmpresa				})// 25

				COMISSAO->( dbSkip() )
			EndDo
			    
			// Ordeno por empresa, grupo de produto e faixa de comissao
			aItem := aSort( aItem,,, { |x,y| x[25] + x[21] + x[23] <= y[25] + y[21] + y[23] } )

			// Avalia se na divisão pelos itens o valor final arredondado fecha com o valor total
			If Len( aItem ) > 1 // Apenas quando houver mais de um item (divisão)
				
				nSumItem := 0
				nTotSum  := 0
				
				aEval( aItem, { |o| nSumItem += o[ 6 ] } ) // Soma o valor de comissão calculado para cada item
				nSumItem := Round( nSumItem, 2 )
				aEval( aItem, { |o| nTotSum += ( o[ 15 ] * ( o[ 7 ] / 100 ) ) } )
				nTotSum := Round( nTotSum, 2 )
				//Round( aItem[ 1, 20 ] * ( aItem[ 1, 7 ] / 100 ), 2 ) // Calculo o total da comissão
				
				If nSumItem != nTotSum // Verifico se existe diferenças provocadas por arredondamentos
					_nDif := nTotSum - nSumItem // Calcula a diferença que pode ser positiva ou negativa
					aItem[ Len( aItem ), 6 ] += _nDif // Somo no último item a diferença, o que pode aumentar ou diminuir o valor
				EndIf
			
			EndIf

			cGrupo := ""
			
			For nZ := 1 To Len( aItem )
			
				// Total por linha de produto
				nPos := aScan( aLinha, {|x| x[1] == aItem[nZ,21]  .And. x[10] == aItem[nZ,23]    } )
				
				If nPos > 0

					aLinha[nPos,2] += aItem[nZ,15]
					aLinha[nPos,3] += aItem[nZ,06]
					aLinha[nPos,5] += aItem[nZ,14]	     
					aLinha[nPos,6] += aItem[nZ,15]	
					aLinha[nPos,8] += aItem[nZ,17]	
					aLinha[nPos,9] += aItem[nZ,19]	
		
				Else
			
					cGrupo := aItem[nZ,21]
							
					aAdd( aLinha, { aItem[nZ,21]	,; //1 grupo de produto
									aItem[nZ,15]	,; //2 valor base
									aItem[nZ,6]		,; //3 valor de comissao
									0				,; //4 Percentual de comissao
							        aItem[nZ,14]	,; //5 custo    
					               	aItem[nZ,15]	,; //6 valor base
					               	aItem[nZ,16]	,; //7 valor icm
					               	aItem[nZ,17]	,; //8 valor ipi
					               	aItem[nZ,19]	,; //9 perc desconto
					               	aItem[nZ,23]	}) //10 faixa
				EndIf
				
				// Quando houver aglutinação dos itens (mv_par12 = 1)
				If lAglut

					// Aglutina a nota pelo grupo de produto e % comissao
					nPos := aScan( aNF, {|x| x[1]+x[2]+x[3]+x[4] == aItem[nZ,1]+aItem[nZ,2]+aItem[nZ,3]+aItem[nZ,4] .And. x[21] == aItem[nZ,21] .And. x[7] == aItem[nZ,7] .And. x[25] == aItem[nZ,25] } )
					
					If nPos > 0
	
						aNF[ nPos, 15 ] += aItem[ nZ, 15 ]	 // Valor Base
						aNF[ nPos, 06 ] += aItem[ nZ, 06 ]	 // Valor de Comissão
			
					Else
						aAdd( aNF, aItem[nZ] )
					EndIf
				Else
					aAdd( aNF, aItem[nZ] )
				EndIf
			
			Next nZ
			
		EndDo
		
		// adiciono as NF do VENDEDOR
		aVend[ Len( aVend ), 2 ] := aNF
		
		// adiciono o total por GRUPO / LINHA
		aVend[ Len( aVend ), 3 ] := aLinha
		
	EndDo
	COMISSAO->( dbCloseArea() )
	
	oReport:SetMeter( Len( aVend ) )

	For nZ := 1 To Len( aVend )
	
		oReport:IncMeter()
		
		If Len(aVend[nZ,2]) == 0
			Loop
		EndIf                
		
		// Posiciona no cadastro do Vendedor
		SA3->( dbSeek(xFilial("SA3") + aVend[nZ,1] ))
			
		oSecVend:Init()
		oSecVend:Cell("A3_COD"):SetBlock({ || SA3->A3_COD } )
		oSecVend:Cell("A3_NOME"):SetBlock({ || SA3->A3_NOME } )
	 	oSecVend:PrintLine()				
		
		If lAnalitico
		
			// ordeno por cliente + loja + prefixo + nf
			aVend[nZ,2] := aSort(aVend[nZ,2],,, {|x,y| x[25]+x[8]+x[9]+x[1]+x[2]+x[3]+x[4]+DTOS(x[22])+x[21] <= y[25]+y[8]+y[9]+y[1]+y[2]+y[3]+y[4]+DTOS(Y[22])+y[21]})
			
			cClie := ""
			cNum  := ""
			cNf	  := ""	
	        cGrupo:= ""
	        
			For nY := 1 To Len( aVend[nZ,2] )		   
			
				If oReport:Cancel()
					Exit
				EndIf  
				                                    
				DbSelectArea("SZB")
				DbSetOrder(1)
				DbSeek( xFilial("SZB") + aVend[nZ,2][nY,23] )
				
				cTipoFaixa := SZB->ZB_TIPO
				
				If 	cClie != aVend[nZ,2][nY,8] + aVend[nZ,2][nY,9] .And.;
					cNum  != aVend[nZ,2][nY,1] + aVend[nZ,2][nY,2] + aVend[nZ,2][nY,3] + aVend[nZ,2][nY,4] + DTOS( aVend[nZ,2][nY,22] )
					
					cClie := aVend[nZ,2][nY,8] + aVend[nZ,2][nY,9]
					cNum  := aVend[nZ,2][nY,1] + aVend[nZ,2][nY,2] + aVend[nZ,2][nY,3] + aVend[nZ,2][nY,4] + DTOS( aVend[nZ,2][nY,22] )
	
					If nY > 1
						oSecMovi:Finish()
						oSecClie:Finish() 
					EndIf
								
					oSecClie:Init()
					oSecClie:Cell("A1_COD"):SetBlock({ || aVend[nZ,2][nY,8] } )
					oSecClie:Cell("A1_LOJA"):SetBlock({ || aVend[nZ,2][nY,9] } )
					oSecClie:Cell("A1_NOME"):SetBlock({ || aVend[nZ,2][nY,10] } )
			 		oSecClie:PrintLine()							
			 		
			 		oSecMovi:Init()					

			    EndIf
			    
   				If cNf == aVend[nZ,2][nY,25] + aVend[nZ,2][nY,1] + aVend[nZ,2][nY,2] + aVend[nZ,2][nY,3] + aVend[nZ,2][nY,4] + DTOS( aVend[nZ,2][nY,22] )
   				
	   				oSecMovi:Cell("EMPRESA"):Hide()
	   				oSecMovi:Cell("E1_PREFIXO"):Hide()
					oSecMovi:Cell("E1_NUM"):Hide()
					oSecMovi:Cell("E1_PARCELA"):Hide()
					oSecMovi:Cell("E1_EMISSAO"):Hide()
					oSecMovi:Cell("E1_VENCREA"):Hide()
					oSecMovi:Cell("E3_EMISSAO"):Hide()
					oSecMovi:Cell("E1_VALOR"):Hide()
					
					If cTipoFaixa == "2" //valor
						If cGrupo == aVend[nZ,2][nY,21] 
							oSecMovi:Cell("E3_BASE"):Hide()	
						Else
							oSecMovi:Cell("E3_BASE"):Show()
							cGrupo := aVend[nZ,2][nY,21]
						EndIf
					
					Else //por % desc
					 	oSecMovi:Cell("E3_BASE"):Show()
						cGrupo := aVend[nZ,2][nY,21]
					EndIf	
				Else                              
				
	   				cNf := aVend[nZ,2][nY,25] + aVend[nZ,2][nY,1] + aVend[nZ,2][nY,2] + aVend[nZ,2][nY,3] + aVend[nZ,2][nY,4]+ DTOS( aVend[nZ,2][nY,22] )
	   				
	   				cGrupo := aVend[nZ,2][nY,21]
	   				
					oSecMovi:Cell("EMPRESA"):Show()
					oSecMovi:Cell("E1_PREFIXO"):Show()
					oSecMovi:Cell("E1_NUM"):Show()
					oSecMovi:Cell("E1_PARCELA"):Show()
					oSecMovi:Cell("E1_EMISSAO"):Show()
					oSecMovi:Cell("E1_VENCREA"):Show()
					oSecMovi:Cell("E1_VALOR"):Show()
					oSecMovi:Cell("E3_EMISSAO"):Show()
					oSecMovi:Cell("E3_BASE"):Show()
					
	   			EndIf
			
				oSecMovi:Cell("EMPRESA"):SetBlock({ || aVend[nZ,2][nY,25] } )
				oSecMovi:Cell("E1_PREFIXO"):SetBlock({ || aVend[nZ,2][nY,1] } )
				oSecMovi:Cell("E1_NUM"):SetBlock({ || aVend[nZ,2][nY,2] } )
				oSecMovi:Cell("E1_PARCELA"):SetBlock({ || aVend[nZ,2][nY,3] } )
				oSecMovi:Cell("E1_EMISSAO"):SetBlock({ || aVend[nZ,2][nY,12] } )
				oSecMovi:Cell("E1_VENCREA"):SetBlock({ || aVend[nZ,2][nY,18] } )
				oSecMovi:Cell("E3_EMISSAO"):SetBlock({ || aVend[nZ,2][nY,22] } )
				oSecMovi:Cell("E1_VALOR"):SetBlock({ || aVend[nZ,2][nY,20] } )
				
				nVlrBs := Iif( cTipoFaixa == "1" , aVend[nZ,2][nY,15] , aVend[nZ,2][nY,5] )

				oSecMovi:Cell("E3_BASE"):SetBlock({ || nVlrBs } )			
				oSecMovi:Cell("B1_GRUPO"):SetBlock({ || aVend[nZ,2][nY,21] } )			
				
				If cTipoFaixa == "1" //1=Percentual
					oSecMovi:Cell("D2_DESC"):Show() 
					oSecMovi:Cell("D2_DESC"):SetBlock({ || aVend[nZ,2][nY,19] } )			
				Else
					oSecMovi:Cell("D2_DESC"):Hide()								
				EndIf
				
				oSecMovi:Cell("D2_TOTAL"):SetBlock({ || aVend[nZ,2][nY,15] } ) 
				oSecMovi:Cell("E3_PORC"):SetBlock({ || aVend[nZ,2][nY,7] } )
				oSecMovi:Cell("E3_COMIS"):SetBlock({ || aVend[nZ,2][nY,6] } )
				
				If !lMargem			
					oSecMovi:Cell("D2_CUSTO1"):Disable()
					oSecMovi:Cell("MARG_1"):Disable()
				EndIf
				oSecMovi:Cell("D2_CUSTO1"):SetBlock({ || aVend[nZ,2][nY,14] } )			
				oSecMovi:Cell("MARG_1"):SetBlock({ || ( (aVend[nZ,2][nY,15] - aVend[nZ,2][nY,14]) / aVend[nZ,2][nY,14])*100 } )
						
				oSecMovi:PrintLine()	
				
			Next nY				
		
			oSecMovi:Finish()
			oSecClie:Finish() 
			
		EndIf
		
		// Ordeno por Linha
		aVend[nZ,3] := aSort( aVend[nZ,3],,, { |x,y| x[1] <= y[1] } )
		
		oReport:SkipLine()
		oReport:Box(oReport:Row(),oReport:Col()+40,oReport:Row()+40,oReport:Col()+515)
		oReport:Say(oReport:Row(),oReport:Col()+45,"Participação por linha de produto")
		oReport:SkipLine()

		oSecLinh:Init()
		nVal_Comis := 0
		nVal_Base  := 0
		nBase_Bonus := 0 

		For nY := 1 To Len( aVend[ nZ, 3 ] )

			SBM->( dbSeek( xFilial('SBM') + aVend[nZ,3][nY,1] ) )

			If oReport:Cancel()
				Exit
			EndIf

			DbSelectArea("SZB")
			DbSetorder(1)
			DbSeek( xFilial("SZB") + aVend[nZ,3][nY,10] )

			If SZB->ZB_PAGABON == "S"				
				nBase_Bonus += aVend[nZ,3][nY,2]
			EndIf 	

			oSecLinh:Cell("LINHAP"):SetBlock({ || aVend[nZ,3][nY,1] +"-"+Left(SBM->BM_DESC,20)} ) 
			oSecLinh:Cell("FAIXA"):SetBlock({ ||  aVend[nZ,3][nY,10]  } )

			oSecLinh:Cell("DTINI"):SetBlock({ ||  SZB->ZB_VIGENC  } )
			oSecLinh:Cell("DTFIM"):SetBlock({ ||  SZB->ZB_VIGEFIM } )

			oSecLinh:Cell("BASE"):SetBlock({ ||  aVend[nZ,3][nY,2]  } )
			oSecLinh:Cell("COMIS"):SetBlock({ ||  aVend[nZ,3][nY,3]  } )

			oSecLinh:PrintLine()                

			nVal_Comis += aVend[nZ,3][nY,3]
			nVal_Base  += aVend[nZ,3][nY,2]

		Next nY

		oSecLinh:Finish()						
		oSecVend:Finish() 
		        
		// Total geral por vendedor
		oReport:SkipLine()
		oReport:SkipLine()
		                       
		oReport:Say(oReport:Row(),oReport:Col()+100," Valor Bruto      : " + Transform( nVal_Comis , "@E 999,999,999.99")      )
		oReport:SkipLine()		
		
		// Funcao que calcula o valor do bonus
		nVal_Bonus:= FaixaBonus( aVend[nZ,1] , nBase_Bonus )
		oReport:Say(oReport:Row(),oReport:Col()+100," Valor Bonus   (+): " + Transform( nVal_Bonus , "@E 999,999,999.99")      )
		oReport:SkipLine()		
		
		// Condicao para calculo do IR do vendedor
		If SA3->A3_COMIR == '2'
			nPerImp := 0
		Else
			If SA3->A3_IMPCOM > 0
				nPerImp := SA3->A3_IMPCOM
			Else
			
				If (nVal_Comis +  nVal_Bonus ) > 5000
					nPerImp := GetNewPar("ES_IMPVEND", 6.15 )
				Else
					nPerImp := GetNewPar("ES_IMPIR"  , 1.50 )
				EndIf	
			
			EndIf
		EndIf		
					
		nVal_Imp := Round( ( ( nVal_Comis + nVal_Bonus ) * nPerImp ) / 100 , 2 )
		If nPerImp > 0
			oReport:Say(oReport:Row(),oReport:Col()+100," Valor Impostos(-): " + Transform( nVal_Imp , "@E 999,999,999.99")+ " (" + cValtoChar(nPerImp) + " % )" )
			oReport:SkipLine()
		EndIf
		
		oReport:SkipLine()                                                 
		
		nVal_Liq := ( nVal_Comis + nVal_Bonus ) - nVal_Imp
		oReport:Say(oReport:Row(),oReport:Col()+100," Valor Liquido    : " + Transform( nVal_Liq , "@E 999,999,999.99")      )
		
		oReport:SkipLine()
		
		If lSaltPag
			oReport:EndPage()		
		EndIf
			
	Next nZ
	
Return

// Retorna o valor do bonus
Static Function FaixaBonus( _cVend , _nBase_Bonus )

	Local nRet := 0

	cQuery := " SELECT ZB_VALOR , ZB_FAIXA "
	cQuery += " FROM " + RetSqlName("SZB")
	cQuery += " WHERE ZB_FILIAL  = '" + xFilial("SZB") + "'"
	cQuery += "	AND ZB_VEND    = '" + _cVend + "'"
	cQuery += "	AND ZB_GRUPO   = ''"
	cQuery += "	AND ZB_FAXDE   <= "+ cValToChar(_nBase_Bonus) 
	cQuery += "	AND ZB_FAXATE  >= "+ cValToChar(_nBase_Bonus)
	cQuery += "	AND D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery(cQuery)                           
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "FAIXA", .F., .T.)

	TcSetField("FAIXA","ZB_VALOR","N",6,2)

	FAIXA->( dbGoTop() )
	If FAIXA->( !Eof() )
		nRet := FAIXA->ZB_VALOR
	EndIf

	FAIXA->( dbCloseArea() )

Return( nRet )
