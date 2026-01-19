#INCLUDE 'rwmake.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED064    º Autor ³ PAULO SERGIO       º Data ³  28/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualizar Codigo da Cond. de Pgto Apos Gravar PO           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ VedaMotors                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED064()

Private cCadastro := 'Manut. Dt. Emb SI'
Private aRotina := 	{{	'Pesquisar','AxPesqui',0,1} ,;
             		{	'Atualiza','U_AtuCond()',0,4} }

Private cDelFunc := '.F.'

Private cString := 'SW2'

dbSelectArea(cString)
dbSetOrder(1)


dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return
                                              
User Function AtuCond()
                
	Private nOpc   	:= 0
	Private bOk    	:= {||nOpc := 1, oDlgAju:End()}
	Private bCancel	:= {||nOpc := 0, oDlgAju:End()}
	Private cCond	:= Space(TamSx3('E4_CODIGO')[1])

	DEFINE MSDIALOG oDlgAju TITLE OemToAnsi('Manutencao Cond Pgto') FROM 000,000 TO 080,300 PIXEL
		@ 018,015 SAY OemToAnsi('Condicao de Pgto')  
		@ 018,070 GET cCond size 060,006 F3 'SE4' valid NaoVazio() .and. ExistCpo('SE4') 
	ACTIVATE MSDIALOG oDlgAju CENTERED ON INIT EnchoiceBar(oDlgAju,{|| Eval(bOk)},{|| Eval(bCancel)})

	If nOpc == 1  
		dbSelectArea('SC7');dbSetOrder(1)                     
		If dbSeek(xFilial('SC7')+SW2->W2_PO_SIGA,.T.)    
			While !Eof() .and. SC7->C7_NUM	== SW2->W2_PO_SIGA
				If SC7->C7_QUJE >= SC7->C7_QUANT	
					dbSelectArea('SC7') 
					dbSkip()
					Loop
	   			EndIf			
				RecLock('SC7',.F.) 
					SC7->C7_COND := cCond						
				MsUnlock('SW1') 
				dbSelectArea('SC7') 
				dbSkip()
				Loop
			End					 
			MsgStop('Manutencao concluida com sucesso...!!!')   
		Else
			MsgStop('Nenhum PC encontrado para a PO '+SW2->W0_PO_NUM)	
		EndIf
	EndIf
	   
Return  

