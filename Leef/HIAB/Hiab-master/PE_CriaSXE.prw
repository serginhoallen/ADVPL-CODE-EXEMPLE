#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: CriaSXE      || Autor: Luciano Corrêa        || Data: 02/01/13  ||
||-------------------------------------------------------------------------||
|| Descrição: PE na geração do controle de numeração sequencial            ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function CriaSXEeSXF()

Local aArea		:= GetArea()
Local cAlias	:= ParamIxb[ 1 ]
Local cCampo	:= ParamIxb[ 2 ]
Local cQuery
Local cRet

If cAlias == 'SD3' .and. ( cCampo == 'D3_DOC' .or. cCampo == Nil )
	
	cQuery	:= "select max( D3_DOC ) D3_DOC"
	cQuery	+= " from " + RetSqlName( 'SD3' ) + " SD3"
	cQuery	+= " where D3_FILIAL = '" + xFilial( 'SD3' ) + "'"
	cQuery	+= " and D3_CF not in ( 'RE5', 'DE5' )"		// desconsidera movimentos gerados por NF apropriada em OP...
	cQuery	+= " and D3_DOC < '999999999'"		// desconsidera movimentos gerados por inventário (INVENT)...
	cQuery	+= " and SD3.D_E_L_E_T_ = ' '"
	
	dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'SD3TMP', .f., .t. )
	
	cRet	:= If( Empty( SD3TMP->D3_DOC ), '000000001', Soma1( SD3TMP->D3_DOC, TamSX3( 'D3_DOC' )[ 1 ] ) )
	
	SD3TMP->( dbCloseArea() )
EndIf

RestArea( aArea )

Return( cRet )
