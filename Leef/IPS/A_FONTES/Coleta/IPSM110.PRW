#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPSM110  ³ Autor ³ Joao Mattos           ³ Data ³ 12-04-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizar saldo dos adiantamentos dos motoristas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Coleta IPS                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSM110 () 

//Private cPerg       := PADR("IPSM110",10) 

//ValidPerg()

//Pergunte(cPerg, .F.)

Private aDados    := {}
Private aSays     := {}
Private aButtons  := {} 
Private cCadastro := OemToAnsi("Atualiza Saldo dos Adiantamentos dos Motoristas" ) 
Private nOpca     := 0

aAdd(aSays,OemToAnsi(' Este programa tem como objetivo atualizar o saldo dos adiantamentos dos motoristas. ' )) 
	
//aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.)  }} )
aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1

	Processa( {|| Atualiza() },'Atualizando Saldo dos Adtos...', "Aguarde....." )
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Atualiza ³ Autor ³ Joao Mattos           ³ Data ³ 12-04-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualizar saldo dos adiantamentos dos motoristas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSM110                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Atualiza()

Local aArea          := GetArea()
Local cQuery         := ""
Local nValACompensar := 0  // Valor a Compensar
Local nRegistros     := 0

cQuery := " SELECT * "
cQuery += " FROM " + RetSqlName("ZF8") + " ZF8 "
cQuery += " WHERE ZF8.ZF8_FILIAL = '" + xFilial("ZF8") + "' "  
//cQuery += "   AND ZF8.ZF8_CODFOR = '000286'"
//cQuery += "   AND ZF8.ZF8_LOJA = '01'" 
cQuery += "   AND ZF8.ZF8_SALDO > 0 "
cQuery += "   AND ZF8.ZF8_LIB    = 'S' " // somente os liberados
cQuery += "   AND ZF8.D_E_L_E_T_ = ' ' "
cQuery += "   ORDER BY ZF8_DTEMIS, ZF8_NUM "
cQuery := ChangeQuery( cQuery )
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)
TcSetField("TRABA","ZF8_DTEMIS","D",  8, 0)
TcSetField("TRABA","ZF8_VENCTO","D",  8, 0)
Count to nRegistros
ProcRegua(nRegistros)
DbGoTop()
While !Eof()

	IncProc()

	nValACompensar := TRABA->ZF8_SALDO

	cQuery := " SELECT * "
	cQuery += " FROM " + RetSqlName("ZF5") + " ZF5 "
	cQuery += " WHERE ZF5.ZF5_FILIAL = '" + xFilial("ZF5") + "' "  
	cQuery += "   AND ZF5.ZF5_CODMOT = '" + TRABA->ZF8_CODFOR + "' "
	cQuery += "   AND ZF5.ZF5_LOJMOT = '" + TRABA->ZF8_LOJA + "' "
	cQuery += "   AND ZF5.ZF5_SALDO > 0 "
	cQuery += "   AND ZF5.ZF5_STATUS = 'S' " // registro de coleta encerrado
	cQuery += "   AND ZF5.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA2",.F.,.T.)
	TcSetField("TRABA2","ZF5_DTSAID","D",  8, 0)
	DbGoTop()
	While !Eof()

		If nValACompensar == 0
			Exit
		EndIf			
		
		If nValACompensar <= TRABA2->ZF5_SALDO

			Begin Transaction

				// Atualiza Saldo da Coleta
				DbSelectArea("ZF5")
				DbGoTo(TRABA2->R_E_C_N_O_)
				RecLock("ZF5",.f.)
				ZF5->ZF5_SALDO -= nValACompensar
				MsUnLock()
				
				
				// Atualiza Saldo do Adiantamento
				DbSelectArea("ZF8")
				DbGoTo(TRABA->R_E_C_N_O_)
				RecLock("ZF8",.f.)
				ZF8->ZF8_SALDO -= nValACompensar  
				MsUnLock()
				
				// Gera Movimento da Compensacao do Adiantamento x Coleta
				DbSelectArea("ZFM")
				RecLock("ZFM",.t.)
				ZFM->ZFM_FILIAL := xFilial("ZFM")
				ZFM->ZFM_NUM    := TRABA->ZF8_NUM     // Numero do Adiantamento
				ZFM->ZFM_COLETA := TRABA2->ZF5_COLETA // Numero da Coleta
				ZFM->ZFM_CODFOR := TRABA->ZF8_CODFOR  // Codigo do Motorista
				ZFM->ZFM_LOJA   := TRABA->ZF8_LOJA    // Loja do Motorista
				ZFM->ZFM_DATA   := TRABA2->ZF5_DTSAID // Data da Coleta
				ZFM->ZFM_VALOR  := nValACompensar     // Valor da Compensação
				MsUnLock()
	
				nValACompensar := 0				
		
			End Transaction


		Else
		

			Begin Transaction
		
				// Atualiza Saldo da Coleta
				DbSelectArea("ZF5")
				DbGoTo(TRABA2->R_E_C_N_O_)
				RecLock("ZF5",.f.)
				ZF5->ZF5_SALDO -= TRABA2->ZF5_SALDO
				MsUnLock()
				
				
				// Atualiza Saldo do Adiantamento
				DbSelectArea("ZF8")
				DbGoTo(TRABA->R_E_C_N_O_)
				RecLock("ZF8",.f.)
				ZF8->ZF8_SALDO -= TRABA2->ZF5_SALDO
				MsUnLock()
				
				// Gera Movimento da Compensacao do Adiantamento x Coleta
				DbSelectArea("ZFM")
				RecLock("ZFM",.t.)
				ZFM->ZFM_FILIAL := xFilial("ZFM")
				ZFM->ZFM_NUM    := TRABA->ZF8_NUM     // Numero do Adiantamento
				ZFM->ZFM_COLETA := TRABA2->ZF5_COLETA // Numero da Coleta
				ZFM->ZFM_CODFOR := TRABA->ZF8_CODFOR  // Codigo do Motorista
				ZFM->ZFM_LOJA   := TRABA->ZF8_LOJA    // Loja do Motorista
				ZFM->ZFM_DATA   := TRABA2->ZF5_DTSAID // Data da Coleta
				ZFM->ZFM_VALOR  := TRABA2->ZF5_SALDO  // Valor da Compensação
				MsUnLock()
	
				nValACompensar -= TRABA2->ZF5_SALDO				
		
			End Transaction

		EndIf
		
		DbSelectArea("TRABA2")
		DbSkip()
	EndDo
	DbSelectArea("TRABA2")
	DbCloseArea()
	
	DbSelectArea("TRABA")
	DbSkip()
EndDo
DbSelectArea("TRABA")
DbCloseArea()

RestArea( aArea )

Return Nil

