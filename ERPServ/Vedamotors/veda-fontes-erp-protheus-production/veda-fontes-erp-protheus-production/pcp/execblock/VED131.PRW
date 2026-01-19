//** GATILHO PARA ALTERAÇÃO DO CAMPO ZF_URGEN, COM  
//** BASE NA OPÇÃO SELECIONADA NO CAMPO ZF_URGENTP

User Function VED131()

dDataUrgen := M->ZF_DATA      


If M->ZF_URGENTP = '2'
	dDataUrgen += 3
ElseIf M->ZF_URGENTP = '3'
	dDataUrgen += 5
ELSEIF M->ZF_URGENTP = '4'
	dDataUrgen += 10
ELSEIF M->ZF_URGENTP = '5'
	dDataUrgen += 20
EndIf

Return dDataUrgen