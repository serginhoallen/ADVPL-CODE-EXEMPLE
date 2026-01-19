#INCLUDE 'rwmake.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED063    º Autor ³ PAULO SERGIO       º Data ³  28/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualizar Datas de Previsao de Embarque nas SI             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ VedaMotors                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED063()

Private cCadastro := 'Manut. Dt. Emb SI'
Private aRotina := 	{{	'Pesquisar','AxPesqui',0,1} ,;
             		{	'Alterar','U_DataEmb()',0,4} }

Private cDelFunc := '.F.'

Private cString := 'SW0'

dbSelectArea(cString)
dbSetOrder(1)


dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return
                                              
User Function DATAEMB()
                
	Private nOpc   	:= 0
	Private bOk    	:= {||nOpc := 1, oDlgAju:End()}
	Private bCancel	:= {||nOpc := 0, oDlgAju:End()}
	Private dDtEmb	:= dDataBase

	DEFINE MSDIALOG oDlgAju TITLE OemToAnsi('Manutencao Dt Embarque') FROM 000,000 TO 080,300 PIXEL
		@ 018,015 SAY OemToAnsi('Dt.Embarque Prev.') 
		@ 018,070 GET dDtEmb size 060,006 valid NaoVazio()
	ACTIVATE MSDIALOG oDlgAju CENTERED ON INIT EnchoiceBar(oDlgAju,{|| Eval(bOk)},{|| Eval(bCancel)})

	If nOpc == 1
		dbSelectArea('SW1');dbSetOrder(1)                     
		If dbSeek(xFilial('SW1')+SW0->W0__CC+SW0->W0__NUM,.T.)    
			While !Eof() .and. SW1->W1_CC 		== SW0->W0__CC;
						 .and. SW1->W1_SI_NUM 	== SW0->W0__NUM
					      
					RecLock('SW1',.F.) 
						SW1->W1_DT_EMB := dDtEmb						
					MsUnlock('SW1') 
																	 
				dbSelectArea('SW1')
				dbSkip()
				Loop
			End					 
		EndIf 
		MsgStop('Manutencao concluida com sucesso...!!!')   
	EndIf
	
Return
