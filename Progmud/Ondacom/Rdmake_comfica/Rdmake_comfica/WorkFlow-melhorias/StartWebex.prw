#INCLUDE 'APWEBEX.CH' 
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TBICONN.CH'

// Ponto de entrada executado na inicialização de cada thread
User Function StartWebex( cEmp , cFil , lForce )
Default cEmp 	:= '01'
Default cFil 	:= '01'
Default lForce 	:= .F. 

If Select( 'SX3' ) ==  0 .Or. lForce     
	ConOut( 'Abrindo empresa funcao startwebex' )          
	RpcClearEnv()
	RpcSetType(3)	             
	PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFil TABLES 'SB1','SC7','SCR','DBM'
EndIf          

Return .T.
