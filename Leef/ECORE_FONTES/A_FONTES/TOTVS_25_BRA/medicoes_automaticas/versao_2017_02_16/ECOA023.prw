#Include 'Totvs.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ECOA023  ³ Autor ³ Joao Mattos           ³ Data ³29/06/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pedido de Venda                                            ³±±
±±³          ³ Execucao da Rotina Automatica MATA410                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_ECOA023( aCabPV, aItPV )                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA01 - Array com o cabecalho do pedido de venda          ³±±
±±³          ³ ExpA02 - Array com os itens do pedido de venda             ³±±
±±³          ³ ExpN03 - Opcao 3=Incluir 4=Alteracao 5=Exclusao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA01 - Array com dados de retorno                        ³±±
±±³          ³        - Elemento 1 = Verdadeiro ou Falso                  ³±±
±±³          ³        - Elemento 2 = Log da operacao                      ³±±
±±³          ³        - Elemento 3 = Numero do Pedido Gerado              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico cliente E-CORE                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ECOA023( aCabPV, aItensPv, nOpcao )
    Local XX,nLL
	Local aArea      := GetArea()
	Local nModuloAnt := nModulo 
	Local aReturn    := { .f., "", "" }
	Local cLog       := ""
	Local aLog       := {}
	                         
	Default nOpcao := 3 // Default operação incluir
	//faco arredondamento das casas decimais da quantidade
	For nLL:=1 to Len(aItensPv)
		fOR XX:=1 TO LEN(aItensPv[nLL])
			If aItensPv[nLL,XX,1]$'C6_QTDVEN/C6_QTDLIB'
				aItensPv[nLL,XX,2]:=ROUND(aItensPv[nLL,XX,2],2)
			END   
		next
	NEXT

	If Len(aItensPv) > 0
		
		Begin Transaction
		
			nModulo := 69 // Gestao de Contratos

			lAutoErrNoFile := .T.
			lMsErroAuto := .F.           
			lMsHelpAuto	:= .F.      
			

			MSExecAuto({|x,y,z| MATA410(x,y,z)}, aCabPV, aItensPv, nOpcao)
	
			If !lMsErroAuto			
				
				If nOpcao == 3 // inclusao
				
					cLog := "Geracao Pedido de Venda concluido sob numero: " + SC5->C5_NUM + CRLF
				ElseIf nOpcao == 4 // alteracao
	
					cLog := "Alteracao do Pedido de Venda " + SC5->C5_NUM + " concluido com sucesso."
				ElseIf nOpcao == 5 // exclusao
	
					cLog := "Exclusao do Pedido de Venda " + SC5->C5_NUM + " concluido com sucesso."
				EndIf

				aReturn[1] := .t.
				aReturn[2] := cLog
				aReturn[3] := SC5->C5_NUM
				
				ConfirmSX8()
			Else			
	
				aLog := GetAutoGRLog()
				aEval(aLog,{|x| cLog += x + CRLF})
				aReturn[1] := .f.
				aReturn[2] := cLog 
				aReturn[3] := ''

				RollBackSX8()
	
				DisarmTransaction()
				
			EndIf		
		End Transaction
	EndIf
 	nModulo := nModuloAnt
	RestArea(aArea)
Return ( aReturn )

