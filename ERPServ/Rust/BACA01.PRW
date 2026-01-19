#INCLUDE "protheus.ch"



User Function XXX()

RpcClearEnv()
RPCSetType(3)
RpcSetEnv("05","01")
      
DbSelectArea("SC5")
DbSelectArea("SC6")
DbSelectArea("SF6")
DbSelectArea("SB1")

Return  


User Function Bc01()

Local cTabela := "NUH"

ExcEmp01(cTabela)
ExcEmp02(cTabela)
ExcEmp04(cTabela)
ExcEmp05(cTabela)

Return               

Static Function ExcEmp01(cTabela)

RpcClearEnv()
RPCSetType(3)
RpcSetEnv("01","01")

ExcSX2(cTabela)              
ExcSX3(cTabela)                 
ExcSIX(cTabela)

Return

Static Function ExcEmp02(cTabela)

RpcClearEnv()
RPCSetType(3)
RpcSetEnv("02","01")

ExcSX2(cTabela)              
ExcSX3(cTabela)                 
ExcSIX(cTabela)

Return
             

Static Function ExcEmp04(cTabela)

RpcClearEnv()
RPCSetType(3)
RpcSetEnv("04","01")

ExcSX2(cTabela)              
ExcSX3(cTabela)                 
ExcSIX(cTabela)

Return    
  
  
Static Function ExcEmp05(cTabela)

RpcClearEnv()
RPCSetType(3)
RpcSetEnv("05","01")

ExcSX2(cTabela)              
ExcSX3(cTabela)                 
ExcSIX(cTabela)

Return





      
//SX2
Static Function ExcSX2(cTabela)

DbSelectArea("SX2")
DbSetOrder(1)
If SX2->(DbSeek(cTabela))
	While SX2->(!Eof()) .And. SX2->X2_CHAVE == cTabela
		
		Reclock("SX2",.F.)
		SX2->(DbDelete())
		SX2->(MsUnLock())
				
		SX2->(DbSkip())	
	EndDo
EndIf

Return      
      
//SX3
Static Function ExcSX3(cTabela)

DbSelectArea("SX3")
DbSetOrder(1)
If SX3->(DbSeek(cTabela))
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cTabela
		
		Reclock("SX3",.F.)
		SX3->(DbDelete())
		SX3->(MsUnLock())
				
		SX3->(DbSkip())	
	EndDo
EndIf


Return      



//SIX
Static Function ExcSIX(cTabela)

DbSelectArea("SIX")
DbSetOrder(1)
If SIX->(DbSeek(cTabela))
	While SIX->(!Eof()) .And. SIX->INDICE == cTabela
		
		Reclock("SIX",.F.)
		SIX->(DbDelete())
		SIX->(MsUnLock())
				
		SIX->(DbSkip())	
	EndDo
EndIf


Return       