#Include 'Protheus.ch'

/*/{Protheus.doc} MT415AUT
Este ponto de entrada pertence à rotina de atualização de orçamentos de venda, MATA415(). 
Está localizado na rotina de baixa, A415BAIXA(). É usado para autorizar a baixa do orçamento.
@type function
@author Everson da Costa Almeida
@since 13/09/2016
@version 1.0
@return lRet, Lógico que define se baixa ou não o orçamento
@see MTA416BX.PRW
/*/
User Function MT415AUT()	
	If SCJ->CJ_XSTATU == "2" .OR. SCJ->CJ_XSTATU == "3"	
		MsgAlert( "Item com bloqueio de politica de comissionamento!", "Atenção!!" )		
		Return .F.	
	Endif		
Return .T.

