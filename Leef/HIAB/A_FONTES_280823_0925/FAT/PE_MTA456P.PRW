#INCLUDE 'PROTHEUS.CH'
#include "rwmake.ch"
/*
Data:       08/05/2023
Autor:      Leef Sérgio
Chamado:    65526
PE_MTA4569: Programa realizado para validar se o saldo em estoque ficara negativo ou não
*/
User Function MTA456P()

Local lRet		:= .T.   

If GetMv('MV_ESTNEG') == 'N' .and. If(Procname(2) == 'A456LIBMAN', SC9->C9_QTDLIB, nQtdNew) > SaldoSB2()
   MsgAlert('Quantidade a ser liberada maior que saldo. Operação não disponivel')
   lRet := .F.
EndIf

Return( lRet )
