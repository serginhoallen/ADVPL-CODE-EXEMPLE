#INCLUDE "TOPCONN.CH"
#include "rwmake.ch"

User Function DWLIMWAY()
                  
Local _cPedIni := ""
Local _cPedFin := "ZZZZZZ"
Local _cRotei := space(10)
Local _cCarga := space(10)
Local cQuery := ""
Local _lOk   := .F.
Local nx := 0


@ 100,001 to 280,320 DIALOG oDlg TITLE 'Limpa dados de integração WAY'
@ 010,030 SAY "Pedido De: " 
@ 010,080 Get _cPedIni size 50,50  F3 "SC5"
@ 025,030 SAY "Pedido Até: "
@ 025,080 Get _cPedFin size 50,50  F3 "SC5"
@ 040,030 SAY "Roteirização: "
@ 040,080 Get _cRotei size 50,50 
@ 055,030 SAY "Carga: " 
@ 055,080 Get _cCarga size 50,50 

@ 070,050 BUTTON "Ok"        SIZE 040,010 ACTION (_lOK:=.T., oDlg:End())
@ 070,100 BUTTON "Cancela"	SIZE 040,010 ACTION oDlg:End()
ACTIVATE DIALOG oDlg CENTERED
                   
If _lOk .and. Empty(_cPedFin) .AND. ( Empty(_cRotei) .OR.  Empty(_cCarga) )

	MsgAlert("Informar todos os campos para realizar a alteração.","Campos em branco")
	
Elseif  _lOk .and. MsgYesNo("Confirma rotina?","Alteração de Pedidos")

	cQuery := "SELECT C5_NUM PEDIDO "
	cQuery += " FROM " + RetSqlName("SC5") 
	cQuery += "	WHERE C5_FILIAL = '"+xFilial("SC5")+"' " 
	cQuery += " AND D_E_L_E_T_ = '' "
	cQuery += " AND C5_NOTA = '' "
	cQuery += " AND C5_NUM BETWEEN '" + _cPedIni + "' AND '" + _cPedFin + "'"
	If !Empty(_cRotei) 
		cQuery += " AND C5_NOMEROT = '" + _cRotei + "'"
	EndIf
	iF !Empty(_cCarga)
		cQuery += " AND C5_WAYCARG = '" + _cCarga + "'"
	EndIf
		
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), "TRB",.F.,.F.)
		
	While !TRB->(eof ())
			
		dbselectarea("SC5")
		dbsetorder(1)
		dbseek(xFilial("SC5")+TRB->PEDIDO) //_ultped)

		Reclock("SC5",.F.)
		SC5->C5_NOMEROT := ""
		SC5->C5_WAYSITU := ""
		SC5->C5_WAYCARG := ""
		SC5->C5_WAYORDE := ""
		MsUnlock()  
			
		TRB->(DbSkip())
	Enddo
			
	TRB->(DbCloseArea())
	
	MsgAlert("Alteração realizada!.","Concluido")
	
Endif  

Return

