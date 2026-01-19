#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: FornApv      || Autor: Luciano Corrêa       || Data: 02/10/2013 ||
||-------------------------------------------------------------------------||
|| Descrição: Retornar o Fornecedor na Aprovação de Documentos             ||
||-------------------------------------------------------------------------||
|| Uso: Inicializador do Browse de Campo Virtual CR_NOMFOR = u_FornApv()   ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function FornApv()

Local cRet	:= Space(40)
Local aArea	:= GetArea()

If SCR->CR_TIPO == 'CP'
	
	SC3->( dbSetOrder( 1 ) )
	SC3->( dbSeek( SCR->CR_FILIAL + AllTrim( SCR->CR_NUM ), .f. ) )
	
	cRet	:= Posicione( 'SA2', 1, xFilial( 'SA2' ) + SC3->( C3_FORNECE + C3_LOJA ), 'A2_NOME' )
	
ElseIf SCR->CR_TIPO == 'PC'
	
	SC7->( dbSetOrder( 1 ) )
	SC7->( dbSeek( SCR->CR_FILIAL + AllTrim( SCR->CR_NUM ), .f. ) )
	
	cRet	:= Posicione( 'SA2', 1, xFilial( 'SA2' ) + SC7->( C7_FORNECE + C7_LOJA ), 'A2_NOME' )
	
ElseIf SCR->CR_TIPO == 'NF'
	
	cRet	:= Posicione( 'SA2', 1, xFilial( 'SA2' ) + Right( AllTrim( SCR->CR_NUM ), 13 ), 'A2_NOME')
EndIf

RestArea( aArea )

Return( cRet )
