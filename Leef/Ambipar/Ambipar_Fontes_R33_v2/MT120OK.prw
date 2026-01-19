#include "Protheus.ch"

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ\\
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±\\
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±\\
//±±ºPrograma  ³ MT120OK   ºAutor  ³Daniel Tornisielo    ³ Data ³  22/06/16 º±±\\
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±\\
//±±ºDesc.     ³Validação para o Campo C7_ZZTEL                             º±±\\
//±±º          ³Somente usr relacionados no MV poder incluir PC sem Aprovador±±\\
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±\\
//±±ºUso       ³ Ambipar                                                    º±±\\
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±\\
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±\\
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß\\
//Anderson Fernandes 2021.05.06. Alteração de chamado de validação de centro de custo #67226
//Anderson Fernandes 2021.06.02. Alteração para verificar os centros de custos do rateio 

User Function MT120OK( )
	Local 	aArea		:=	GetArea( )
	Local 	lRet		:=  .T.    
	Local 	nI			:=  0    
	Local 	nMaxDayPC	:=	SuperGetMV("ZZ_MAXDPC",,20) // Dia limite para emissão de PC com entrega no mesmo mes
	Local 	dDataReal	:=	Date()
	Local 	xRat

	If Empty(aCols[01,GdFieldPos("C7_ZZTEL")])
		lRet := .F.
		Alert("Preencha o campo Telefone no Primeiro item do Pedido de Compra.")	
	EndIf 
	
	If ALLTRIM(FUNNAME()) != 'MLXMLEAL'
		If lRet
			For nI := 1 To Len(aCols)
				If !GdDeleted(nI) //aCols[nI,Len(aHeader)+1]
			 		lRet := U_fValGru(GdFieldGet("C7_ZZGRUPO",nI),GdFieldGet("C7_PRODUTO",nI))
					If !lRet
						Alert("Produto " + AllTrim(GdFieldGet("C7_PRODUTO",nI)) + " não pertence ao Grupo " + AllTrim(GdFieldGet("C7_ZZGRUPO",nI)) + ".") 
						Return(lRet)
					EndIf
					
					//Valida data de entrega vs competencia
					If ! U_AMBVLDGP("000087") // Quem não for do Grupo que permite lançar fora dos prazos... 
						//Validar Emissão PC						
						If ( AnoMes(GdFieldGet("C7_DATPRF",nI)) == AnoMes(dDataReal) ) .and. Day(dDataReal) > nMaxDayPC
							lRet := .F.
							Alert("Não é permitido incluir Pedido de Compra com data de entrega neste mês ! [MT120OK]")	
						EndIf
						If GdFieldGet("C7_DATPRF",nI) < dDataReal
							lRet := .F.
							Alert("Não é permitido incluir Pedido de Compra com data de entrega anterior a data de hoje ! [MT140TOK]")
							Return(lRet)	
						EndIf						
					EndIf

					//Verifica se existe rateio por centro de custo 
					If GdFieldGet("C7_RATEIO",nI) == "2"
						// Valida Se c.custo pode ser utilizado
						lRet := U_AMA30Usr("1",GdFieldGet("C7_CC",nI),nI)
						If !lRet
							Return(lRet) 
						EndIf
						// Valida Se c.custo e item contábil podem ser utilizados
						lRet := U_AMA30Usr("2",GdFieldGet("C7_ITEMCTA",nI),nI)
						If !lRet
							Return(lRet) 
						EndIf
						// Valida Se c.custo, item contábil e classe de valor podem ser utilizados
						lRet := U_AMA30Usr("3",GdFieldGet("C7_CLVL",nI),nI)
						If !lRet
							Return(lRet) 
						EndIf	
					EndIf
				EndIf
			Next nI
		EndIf
	EndIf   

	RestArea( aArea )
Return(lRet) 

