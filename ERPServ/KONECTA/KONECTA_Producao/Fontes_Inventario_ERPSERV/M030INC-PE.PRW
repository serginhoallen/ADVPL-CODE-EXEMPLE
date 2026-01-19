#Include "Protheus.ch"
/*/ Ponto de entrada na INCLUSAO de Clientes - M030INC()   
    Inclui o cadastro de Classe de Valor o Codigo do Cliente

Author 	Charbel
Data	15/06/2021
Versao	1.0
Projeto CAE
/*/
//-----------------------------------------------------------------------   
User Function M030INC()

IF Type("PARAMIXB")=="N" .AND. PARAMIXB == 0  // para nao executar 2 vezes
    U_CTBA01("SA1")
    U_UNENVMAIL("SA1")
Else
    Return .T.
ENDIF

Return
