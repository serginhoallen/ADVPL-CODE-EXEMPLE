#Include 'Protheus.ch'

/*/{Protheus.doc} FB925FAT
Rotina executada pelo gatilho do campo do codigo do produto para preencher de forma automática o tipo de operação nas telas do MATA410 e TMKA271
@author Everson da Costa Almeida
@since 19/10/2016
@version 1.0
@param cRotina, character, Nome da rotina com gatilho executado
@param lGatilho, logico, Lógico que identifica se deverá ser executado gatilho do campo operação
@param lTESInt, logico, Lógico que identifica se deverá ser executado gatilho do campo operação
@return cCodigo, Codigo do tipo de operação
/*/
User Function FB925FAT( cRotina, lGatilho, lTESInt )
	
	Default lTESInt := .F.
	Default lGatilho := .F.
	Default cRotina := ""
	
	
	If IsBlind() //caso a chamada é de um execauto
	
		Return ""	
	
	Endif	
	
	If Empty( cRotina ) 
	
		Return ""
	
	Endif 

	If cRotina == "MATA410"
		
		If lTESInt
		    macret:=MaTesInt( 2, M->C5_MTPOPER, M->C5_CLIENT, M->C5_LOJAENT, If( M->C5_TIPO $ "DB", "F", "C" ), M->C6_PRODUTO, "C6_TES" )
			Return macret
		
		Endif
		
		
		If lGatilho		
			            
			RunTrigger( 2, N, nil, , "C6_OPER" )
			
			SYSREFRESH()
			
			//EvalTrigger()
			
			Return 0
		
		Else
		               
			Return M->C5_MTPOPER
			
		Endif	
	
	ElseIf cRotina == "TMKA271"
		If lTESInt
			
			xyz:=MaTesInt( 2, M->UA_MTPOPER, M->UA_CLIENTE, M->UA_LOJA, "C", M->UB_PRODUTO, "UB_TES" )
		         
		    Return xyz
		
		Endif

		If lGatilho
		    
			RunTrigger( 2, N, nil, , "UB_OPER" )
			
			Return M->UB_PRODUTO
		
		Else                                            
			
			Return M->UA_MTPOPER
		
		Endif
		
	Else                      

		Return ""
	
	Endif

Return ""

