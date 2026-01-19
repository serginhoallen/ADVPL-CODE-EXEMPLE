#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
user function inventMEA()
lOCAL CFIL := '21'
LOCAL CLOCAL := '02'
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
// Abertura do ambiente
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸


cQuery := " SELECT B1_MSBLQL , * FROM SB8010 inner join SB1010 on B8_FILIAL = B1_FILIAL AND B8_PRODUTO = B1_COD AND SB8010.D_E_L_E_T_=' ' AND SB1010.D_E_L_E_T_ =' ' WHERE  B8_FILIAL ='"+CFIL+"' AND B8_LOCAL='"+CLOCAL+"'  AND B1_MSBLQL ='2'"

cQuery := ChangeQuery(cQuery)

TcQuery cQuery New Alias "TMPZ1F"

if  ! select ('TMPZ1F') > 0
	msgaler('NENHUM PRODUTO ENCONTRADO ' ,'Aten豫o')
	return
endif

WHILE ! TMPZ1F->(EOF())
	
	SB7->(reclock("SB7",.t.))
	SB7->B7_FILIAL   := CFIL
	SB7->B7_COD      := TMPZ1F->B8_PRODUTO
	SB7->B7_LOCAL    := CLOCAL		//sb1->(dbseek(xFilial("SB1")+sb2->b2_cod))
	SB7->B7_TIPO     := TMPZ1F->B1_TIPO
	SB7->B7_DOC      := 'INV290508'
	SB7->B7_QUANT    := 0
	SB7->B7_QTSEGUM  := 0
	SB7->B7_DATA     := ddatabase
	SB7->B7_STATUS   := "1"
	SB7->B7_LOTECTL := TMPZ1F->B8_LOTECTL
	SB7->(msunlock())
	
	
	
	TMPZ1F->(dBSKIP())
ENDDO
ALERT('FIM')

return ()
