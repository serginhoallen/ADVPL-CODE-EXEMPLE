#include 'rwmake.ch'

#Define CRLF (chr(13)+chr(10))

User function valSG2()                                   

	Local nPosOP := aScan(aHeadd1,{|x| AllTrim(x[2]) == 'D1_OP'})
	Local cQuery := ''
	Local cOper  := ''
    
	//tenho de saber a ultima operação para fazer o apontamento
	cQuery := " SELECT G2_OPERAC "
	cQuery += " FROM " + RetSqlName("SG2") + CRLF
	cQuery += " WHERE G2_FILIAL   = '" + xFilial("SG2")   + "' " + CRLF
	cQuery += " AND   G2_CODIGO  = '" + POSICIONE('SC2',1,XFILIAL('SC2')+aColSD1[n][nPosOP],'C2_ROTEIRO')  + "' " + CRLF
	cQuery += " AND   G2_PRODUTO  = '" + POSICIONE('SC2',1,XFILIAL('SC2')+aColSD1[n][nPosOP],'C2_PRODUTO')  + "' " + CRLF
	cQuery += " AND	  G2_OPERAC   = '" + M->D1_OP_OPER + "' "+ CRLF
	cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
	
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
	
	dbselectarea("TW1")
	cOper := TW1->G2_OPERAC
	dbCloseArea("TW1")
	
	// inserido por Luciano Correa em 15/01/14...
	If alltrim(cOper) == ''
		msgAlert('A operação informada não consta no roteiro desta ordem. ' + CRLF + CRLF + 'Por favor informe a operação correta!', 'Atenção')
		return .f.
	Else
		return .t.
	EndIf
		
return .t.