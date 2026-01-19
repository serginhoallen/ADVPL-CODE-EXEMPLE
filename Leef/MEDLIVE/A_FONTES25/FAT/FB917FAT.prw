#Include 'Protheus.ch'
#Include "FileIo.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB917FAT
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Gera arquivo de cancelamento do pedido Fidelize
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA: 27/01/2016                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//  Programador  | Data   | Motivo da Alteracao                         
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------
//
//+--------------+--------+------------------------------------------------------------------------------------------------------------------------------------------------------

User Function FB917FAT()
	Local aPerg := {} 
	
	Private _aRet  := {}
	
	aAdd(aPerg,{11, "Motivo do cancelamento", "" , ".T.", ".T.", .T. } )
	
	// Se for pedido Fidelize
	If SC5->C5_MFIDELI == "S"
		If MSGYesNo("Você deseja gerar arquivo de cancelamento do pedido Fidelize: " + AllTrim(SC5->C5_MPEDFID) + " ?", "Arquivo de Cancelamento")
			If Empty(SC5->C5_NOTA)
				
				If ParamBox(aPerg ,"Cancelamento ", _aRet)					
					
					// Altera Pedido para cancelado
					RecLock("SC5", .F.)
					SC5->C5_MFIDELI := "C"
					MsUnLock()
					
					// Altera os intens para Resíduo
					dbSelectArea("SC6")
					SC6->(dbSetOrder(1))
					SC6->(MsSeek(xFilial("SC6") + SC5->C5_NUM ))
					
					While SC5->C5_NUM == SC6->C6_NUM
						
						RecLock("SC6", .F.)
						SC6->C6_BLQ := "R"
						MsUnLock()
						
						SC6->(dbSkip())
					EndDo 
					// Gera Arquivo de retorno
					fArqRet()
				EndIf
			Else
				MsgInfo("Não é possível cancelar um pedido já faturado!", "Aviso")
							
			EndIf
		EndIf
	ElseIf SC5->C5_MFIDELI == "C"
		MsgInfo("Pedido já cancelado!", "Aviso")
	Else
		MsgInfo("Pedido posicionado não foi gerado pela Fidelize! ", "Aviso")
	EndIf
	
Return 

// Gera Arquivo de retorno
Static Function fArqRet()
	Local cCGC  := fBuscaCli(SC5->C5_CLIENTE + SC5->C5_LOJACLI)
	Local cArq 	:= "\Integracao\Upload\CANCELAMENTO_" + AllTrim(SC5->C5_MPEDFID) + "_" + AllTrim(SM0->M0_CGC) + "_" + AllTrim(SC5->C5_MSIGLAF) + ".PED"
	
	Local oArqRet := FCreate(cArq, 0, , .F. )
	
	FWrite(oArqRet, _aRet[1] )
	
	FClose(oArqRet)
Return

// Busca Cliente
Static Function fBuscaCli(cIndice)
	Local lRet := ""
	
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	
	If SA1->(MsSeek(xFilial("SA1") + cIndice))
		lRet := AllTrim(SA1->A1_CGC)
	EndIf
	
Return lRet