#include 'totvs.ch'   

// Posicoes dos dados da Contra Nota
#Define POS_CN_SELECIONA		1
#Define POS_CN_GERANT			2
#Define POS_CN_SERIENF			3
#Define POS_CN_NUMNF			4
#Define POS_CN_EMISSAO			5
#Define POS_CN_DIGITACAO		6
#Define POS_CN_ITEM				7
#Define POS_CN_PRODUTO			8
#Define POS_CN_VUNIT			9
#Define POS_CN_SERIECN			10
#Define POS_CN_NUMCN			11
#Define POS_CN_DATACN			12
#Define POS_CN_QUANT			13
#Define POS_CN_FORNECE			14
#Define POS_CN_LOJA				15
#Define POS_CN_EST				16
#Define POS_CN_QUANT			17
#Define POS_CN_TOTAL			18
#Define POS_CN_TIPO				19
#Define POS_CN_TES				20
#Define POS_CN_NFORI            21
#Define POS_CN_SERIORI          22
#Define POS_CN_ITEMORI          23
#Define POS_CN_LOTECTL          24
#Define POS_CN_CONDPG           25

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | SULA802  | Autor | Gregory Araujo      | Data 07/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao | Customização para gravação da conta contábil (SPED500).     ||
||-------------------------------------------------------------------------||
|| Sintaxe   | u_SULA802()                                                 ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | Financeiro SULra                                            ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function SULA802(aDadosIt)
	
	Local aArea	:= getArea()
	Local cRotina := "" 
	Local aCampos := {}                                                                     
	Local cConta := "" 
	Local cMoeda := ""                   
	Local cLancPad := ""
	
	//======================================================
	//Verifica em qual rotina está sendo executado o gatilho
	//======================================================
	If IsInCallStack( "MATA120" ) .or. IsInCallStack( "MATA121")//Pedido de Compra
		
		cRotina := "MATA120"
	   	cLancPad := "650"   
	
	ElseIf IsInCallStack( "MATA122") //Autorização de entrega
		//Embora a execuçao da rotina de autorização de entrega ocorra da mesma forma que o pedido de compras,
		//existe um ponto de entrada que executa a gravação de TES e TP OPER após a inclusão
		//da autorização de entrega. Por iigersso, precisa utilizar os campos a partir dos dados gravados e não em memoria
		
		cRotina := "MATA122" 
	   	cLancPad := "650"   
	
	ElseIf IsInCallStack( "MATA160"	) //analisa cotação
	
		cRotina := "MATA160" 
	   	cLancPad := "650"   
	
	ElseIf IsInCallStack( "MATA103" )   //Doc Entrada
	
		cRotina := "MATA103"                
		
		If cTipo == 'N'
		   	cLancPad :=  "650"      
		ElseIf cTipo  == 'B' .OR. cTipo  == 'D'
			cLancPad :=  "640" 
	   	EndIf
	   	
	ElseIf IsInCallStack( "MATA410")  //Pedido de Venda
		
		cRotina := "MATA410" 
		cLancPad :=  "610"                
	   	
	ElseIf IsInCallStack( "MATA460")  //Doc Saída
	
		cRotina := "MATA460"     
		cLancPad :=  "610"
	
	EndIf		
	
	//============================================================
	//Busca pelos campos a serem alterados de acordo com a rotina posicionada
	//============================================================
	aCampos := A802FIND(cRotina, cLancPad)
	
	//Busca pela conta na tabela de lançamentos padrão
	If cRotina <> "MATA460" .and. cRotina <> "MATA103"
		
		If Len(aCampos) > 0  
		 	cConta := A802PROC(aCampos, cRotina, cLancPad)
		Else
			MsgAlert("Não há registros de comparação na tabela de-para para substituição na busca pela conta contábil.", "SPED500")
		EndIf
		
	Else
		//====================================================================================================
		//Processo padrão no gatilho da TES não envia parametros. Tratamento incluído para contemplar customização de contra nota
		//===============================3====================================================================
		If Empty(aDadosIt)
			cConta := A802PROC(aCampos, cRotina, cLancPad)
		Else
			cConta := A802PRCN(aDadosIt)
		EndIf
	EndIf   
	
	restArea(aArea)
	
	IF (IsInCallStack( "MATA103" ) .and. SF4->F4_ATUATF == "S") //if (Empty(cConta)  .and. IsInCallStack( "MATA103" ) .and. SF4->F4_ATUATF == "S") //ativo fixo
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1") + aCols[n][2])
		if Found()
			cConta := SB1->B1_CONTA1 //conta imobilizado
		endif
	endif
	If Empty(cConta) 
		MsgAlert("Nenhuma conta contábil encontrada para esta regra.", "SPED500")	
	EndIf
	
Return(cConta)

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A802FIND  | Autor | Gregory Araujo       | Data 07/02/2018  ||
||-------------------------------------------------------------------------||
|| Descricao | Encontra todos os campos da utilizados nas validações e     ||
||           | realiza o retorno destes em um array                        ||
||-------------------------------------------------------------------------||
---------------------------------------------------------------------------*/
Static Function A802FIND(cRotina, cLancPad)
	
	Local aRet := {}
	
	dbSelectArea("ZAE")
	dbSetOrder(1)
	     
	//Realizar a transposição dos campos de acordo com o cadastro da tabela ZAE para cada uma das rotinas
	If dbSeek( xFilial("ZAE")  + cRotina + Space(TamSX3("ZAE_ROTINA")[1]-Len(cRotina)) + cLancPad)
		
		While( cRotina == AllTrim(ZAE->ZAE_ROTINA) .AND. cLancPad == AllTrim(ZAE->ZAE_LP) .AND. ZAE->(!EoF()))
			
			If ZAE->ZAE_TIPO == "1"
				aAdd( aRet, {AllTrim(ZAE->ZAE_DE),  AllTrim(ZAE->ZAE_PARA), "", "1" }  )
			Else
				aAdd( aRet, {AllTrim(ZAE->ZAE_DE),  AllTrim(ZAE->ZAE_PARA), TamSX3(Substr(ZAE->ZAE_DE,6,10))[3], "2" }  )
			EndIf
			
			ZAE->( dbSkip() ) 
			
		EndDo
		
	EndIf
	 	
Return(aRet)                         
/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A802PROC  | Autor | Gregory Araujo       | Data 07/02/2018  ||
||-------------------------------------------------------------------------||
|| Descricao | Realiza busca pela conta conforme lanc. padrão              ||
||-------------------------------------------------------------------------||
---------------------------------------------------------------------------*/
Static Function A802PROC(aCampos, cRotina, cLancPad)

	Local cConta := ""
	Local cMoeda := ""
	Local nValMoeda := 0   
	Local cCtaDbt := ""
	Local nI := 0
	Local lKeyUsrMsg := __cUserId $ SuperGetMV( "MV_KMSGSPD" , .F. , "" ) 
	 
	dbSelectArea("CT5") 
	dbSetOrder(1)
	If dbSeek( xFilial("CT5") + cLancPad) //Busca pelos lançamentos padrões
		
		While CT5->(!EoF()) .and. CT5->CT5_LANPAD == cLancPad
	 		
	 		cMoeda := CT5->CT5_VLR01
			If cRotina == "MATA410" .OR. cRotina == "MATA460" //Saídas
				cCtaDbt:= CT5->CT5_CREDIT
		 	Else //Entradas
				cCtaDbt:= CT5->CT5_DEBITO   
			EndIf
			
		 	For nI := 1 to Len(aCampos)

		        If aCampos[nI][4] == "1" 
                
                	//Para cada campo presente no de-para, será buscado e substituido
					If aCampos[nI][1] $ cMoeda
					   cMoeda := StrTran( cMoeda, aCampos[nI][1], aCampos[nI][2]) 
					EndIf 
					
					If aCampos[nI][1] $ cCtaDbt
						cCtaDbt := StrTran( cCtaDbt, aCampos[nI][1], aCampos[nI][2]) 
					EndIf 
                    
          		Else
          		
					//Verifica validade do campo "para"
					If ValType( &(aCampos[nI][2]) ) <> "U"
					
						//Para cada campo presente no de-para, será buscado e substituido
						If aCampos[nI][1] $ cMoeda
						   cMoeda := StrTran( cMoeda, aCampos[nI][1], aCampos[nI][2]) 
						EndIf 
						
						If aCampos[nI][1] $ cCtaDbt
							cCtaDbt := StrTran( cCtaDbt, aCampos[nI][1], aCampos[nI][2]) 
						EndIf 
						
					Else
					    //Verifica o tipo de valor que será incluido quando o campo não for válido
						If aCampos[nI][3] == 'C'
							cMoeda := StrTran( cMoeda, aCampos[nI][1], "''")   
						ElseIf aCampos[nI][3] == 'N'                           
							cMoeda := StrTran( cMoeda, aCampos[nI][1], "0") 
						ElseIf aCampos[nI][3] == 'D'                           
							cMoeda := StrTran( cMoeda, aCampos[nI][1], DtoC(StoD("")) )   
					   	EndIf
						
					EndIf //Valtype
				    
				EndIf //Tipo de campo de/para
				
			Next nI

	        nValMoeda := &(cMoeda)
	 		
	        If nValMoeda > 0    
	        	
	        	If !Empty(cCtaDbt)
					cConta :=  cValToChar( &(cCtaDbt) )
	        		cLancPad := "0"
	        		
	        		If lKeyUsrMsg // Exibe os dados aos usuários chaves envolvidos no projeto
	        			MsgInfo("LP: "+ CT5->CT5_LANPAD +""+CRLF+;
	        					"Sequencia: "+ CT5->CT5_SEQUEN +""+CRLF+;
	        					"Conta: "+ cConta )
	        		EndIf
	        		
	        		Exit
	        		
	    		EndIf
	    		
	  		EndIf
	  		
	  		CT5->( dbSkip() ) 
	  		                                           
		EndDo
		
	EndIf  //dbSeek CT5     
	     
Return( cConta )

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | A802PRCN  | Autor | Gregory Araujo       | Data 07/02/2018  ||
||-------------------------------------------------------------------------||
|| Descricao | Realiza busca pela conta conforme lanc. padrão              ||
||-------------------------------------------------------------------------||
---------------------------------------------------------------------------*/
Static Function A802PRCN(aDadosIt)
	
	Local cConta := ""
	Local cMoeda := ""
	Local nValMoeda := 0   
	Local cCtaDbt := ""
	Local nI := 0
	Local cDeParaTES := GETMV("ES_TESCN12") //De para de TES para geração automática de CONTRA NOTAS.
	Local cDeParaOrd := GETMV("ES_ORDCN12") //De para de Ordem de Lançamento padrão para busca de lançamento padrão pela TES utilizada na contra nota.
	Local cTesCN := ""
	Local cOrdem := "" 
	Local xVarCtDbt
	
	//================================================================================================
	//Busca a TES correta para a contra nota a partir da TES da nota de produtor incluida no parametro
	//================================================================================================
	For nI:=1 to Len(&(cDeParaTES))
		If aDadosIt[ POS_CN_TES ] == &(cDeParaTES)[nI,1]
			cTesCN:= &(cDeParaTES)[nI,2]
		End
	Next 
	
	//===========================================================================
	//Busca a ORDEM do lançamento padrão utilizado pela TES da contra nota gerada 
	//===========================================================================
	nI := Ascan(&(cDeParaOrd), {|x| AllTrim(x[1]) == cTesCN } )
	cOrdem := &(cDeParaOrd)[nI][2]
	
	dbSelectArea("CT5") 
	dbSetOrder(1)
	If dbSeek( xFilial("CT5") + "650" + cOrdem ) //Busca pelos lançamentos padrões
	 	
		//========================================================================================
		//Posicionamento dos registros da contra nota em cada tabela utilizada para busca de conta 
		//========================================================================================
		dbSelectArea("SF4") 
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+cTesCN)
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+aDadosIt[ POS_CN_PRODUTO ])
		
		dbSelectArea("SBM") 
		dbSetOrder(1)
		dbSeek(xFilial("SBM")+SB1->B1_GRUPO)
		
		dbSelectArea("SA2") 
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+aDadosIt[ POS_CN_FORNECE]+aDadosIt[ POS_CN_LOJA ])
		
		cCtaDbt:= CT5->CT5_DEBITO
					
		If !Empty(cCtaDbt)
			
			xVarCtDbt := &(cCtaDbt)
			
			If ValType(xVarCtDbt) == "N"
				cConta :=  xVarCtDbt
			ElseIf ValType(xVarCtDbt) == "C"
				cConta :=  cValToChar(xVarCtDbt)
			Else
				cConta :=  "Conta Inválida - SPED500"
			EndIf
			
		EndIf
	    		               
	EndIf  //dbSeek CT5     
	     
Return( cConta )





