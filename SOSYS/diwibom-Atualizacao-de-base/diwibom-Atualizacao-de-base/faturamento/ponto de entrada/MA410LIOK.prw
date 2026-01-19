#include 'protheus.ch'

User Function M410LIOK()
	
	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Programa  ³ M410LIOK ³ Autor ³ Germano Possamai Neto³ Data ³ Ago/2009 ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descricao ³ Validacao Linhas do Pedido de Venda                        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Utilizacao³ Especifico para Simetall                                   ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/
	
	Local _aArea    := GetArea()
	Local _lRet     := .T.
	
	//20150917 - teste para comparar preço da tabela de preço do cliente. O programa bloqueia se o valor for diferente da tabela.
	If !GDDeleted(n)
		_nPrcComDes := 0
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbseek(xFilial("SA1") + M->C5_CLIENT + M->C5_LOJAENT)
		if found() .and. M->C5_TIPO == 'N' 
			dbSelectArea("DA1")
			dbSetOrder(1) //DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM
			dbseek(xFilial("DA1") + SA1->A1_TABELA + GdFieldGet("C6_PRODUTO",n))
			If found() .and. !Empty(M->C5_TABELA)
				_nPrcComDes := DA1->DA1_PRCVEN
				
				If M->C5_DESC1 > 0
					_nPrcComDes := _nPrcComDes * (1-(M->C5_DESC1/100))
				Endif
				
				If M->C5_DESC2 > 0
					_nPrcComDes := _nPrcComDes * (1-(M->C5_DESC2/100))
				Endif
				
				If M->C5_DESC3 > 0
					_nPrcComDes := _nPrcComDes * (1-(M->C5_DESC3/100))
				Endif
				
				If M->C5_DESC4 > 0
					_nPrcComDes := _nPrcComDes * (1-(M->C5_DESC4/100))
				Endif
				
				_nDescLIn := GdFieldGet("C6_DESCONT",n)
				
				If _nDescLIn > 0
					_nPrcComDes := _nPrcComDes * (1-(_nDescLIn/100))
				Endif
				GetEnvServer()
				zzPercM := SuperGetMv("DW_DESCMAX")
				
				if M->C5_DESC1 > zzPercM .OR. M->C5_DESC2 > zzPercM .OR. M->C5_DESC3 > zzPercM .OR. M->C5_DESC4 > zzPercM 
					MSGALERT("Percentual de desconto maximo do produto " + alltrim(GdFieldGet("C6_PRODUTO",n)) + " excedido." )
					_lRet := .F.		  
				EndIf     
			
				if FwCodEmp() == '01' //20201119 - Marchi - DEve ser executado apenas para a empresa 01 - Diwibom 
					if Empty(M->C5_B2BPDID) // 20200918 - Marchi Adicionada condição para não executar quando for pedido originado na integração do B2B		 
						if Round(_nPrcComDes,2) <> Round(GdFieldGet("C6_PRCVEN",n),2)
							MSGALERT("Valor unitario do produto " + alltrim(GdFieldGet("C6_PRODUTO",n)) + " difere do preço de tabela." )
							_lRet := .F.
						endIf
					endIf
				endIf
			endif
		endif
	endif
	
	
	RestArea(_aArea)
Return(_lRet)

