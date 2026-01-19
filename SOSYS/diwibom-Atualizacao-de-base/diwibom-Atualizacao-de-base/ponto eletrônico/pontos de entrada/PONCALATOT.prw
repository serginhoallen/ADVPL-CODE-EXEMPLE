#Include 'Protheus.ch'
#Include 'Rwmake.ch'
#Include 'Totvs.ch'

User Function PonCalHe()								
	Local __aCodTipos	:= aClone( ParamIxb[1] )				  	
	Local __aTabCalend	:= aClone( ParamIxb[2] )				  	
	Local __aExtAllTipos:= aClone( ParamIxb[3] )				  	
	Local cMemVarTpHe                             					
	Local nLoop                                  					  	
	Local nLoops                                  					
	Local nTipo                                  				
	Local nTipos                                  					  
	//Verificando se as Variaveis Privates estao disponiveis					
	nTipos := Len( __aExtAllTipos )							        
	For nTipo := 1 To nTipos									
		nLoops := Len( __aExtAllTipos )								 
		For nLoop := 1 To nLoops							   	        
			cMemVarTpHe := ( "nHETp" + __aExtAllTipos[ nTipo , nLoop , 1 ] )	    	        
			SetMemVar( cMemVarTpHe , 0 )          
		Next nLoop									     
	Next nTipo		
Return( aClone( __aCodTipos ) )				  			