#INCLUDE "rwmake.ch"

User Function VED059E

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºDescricao ³ VALIDACAO MOEDA NA DIGITACAO DO PEDIDO                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cNome := FunName()
nDesc := 0
if cNome = "MATA415"
	nDesc := M->CJ_DESCAV
	if M->CJ_MOEDA = 2
		if M->CJ_DESC1 > 0 .OR. M->CJ_DESC2 > 0 .OR. M->CJ_DESC3 > 0 .OR. M->CJ_DESC4 > 0 .OR. CJ_DESCAV > 0
			MsgBox("O campo MOEDA = 2 e existem descontos. VERIFIQUE","ATENCAO","INFO")			
		endif
	endif    
elseif cNome = "MATA410" .OR. cNome = "VED911" 
	nDesc := M->C5_DESCAV
	if M->C5_MOEDA = 2
		if M->C5_DESC1 > 0 .OR. M->C5_DESC2 > 0 .OR. M->C5_DESC3 > 0 .OR. M->C5_DESC4 > 0 .OR. M->C5_DESC5 > 0 .OR. M->C5_DESC6 > 0 .OR. M->C5_DESCAV > 0
			MsgBox("O campo MOEDA = 2 e existem descontos. VERIFIQUE","ATENCAO","INFO")			
		endif
	endif  	
elseif cNome != "PRC"
 	nDesc := M->UA_DESCAV
	if M->UA_MOEDA = 2
		if M->UA_DESC1 > 0 .OR. M->UA_DESC2 > 0 .OR. M->UA_DESC3 > 0 .OR. M->UA_DESC4 > 0 .OR. M->UA_DESCAV > 0
			MsgBox("O campo MOEDA = 2 e existem descontos. VERIFIQUE","ATENCAO","INFO")			
		endif
	endif	
endif

Return(nDesc)
