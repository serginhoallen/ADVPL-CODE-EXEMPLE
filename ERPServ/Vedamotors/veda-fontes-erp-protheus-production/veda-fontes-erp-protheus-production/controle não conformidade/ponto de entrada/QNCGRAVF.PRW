#Include 'Protheus.ch'
#include "topconn.ch"
#include "rwmake.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  QNCGRAVF    บAutor  Willian Wamser    บ Data ณ  27/08/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava็ใo de campos especํficos e/ou de acordo com as       ฐฑฑ
ฑฑบDesc.     ณ normas ISO/QS.                                             ฐฑฑ
ฑฑบPonto de Chamada: Disparado no momento da grava็ใo da A็ใo Corretiva   ฐฑฑ
ฑฑบ ap๓s uma Inclusใo ou Altera็ใo.                                       ฐฑฑ
ฑฑบFonte: QNCA040.PRW													  ฐฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function QNCGRAVF()

    DbSelectArea("QI2")

    fQI3Status(QI2->QI2_ANO,QI2->QI2_REV,QI2->QI2_CODACA,QI2->QI2_STATUS)

    /*
        3 - Procede
        4 - Nใo procede
        5 - Cancelada
    */

    If(QI2->QI2_STATUS=="3" .or. QI2->QI2_STATUS=="4" .or. QI2->QI2_STATUS=="5")

        U_StsApQI2(QI2->QI2_FNC,"3")

        If((QI2->QI2_NCHAMA<>'') .AND. !Empty(QI2->QI2_NCHAMA))
            If(!U_ExFNCAbe(QI2->QI2_NCHAMA))
                U_TK271WF(QI2->QI2_NCHAMA,3,QI2->QI2_FNC)// nOpc = 3 ้ encerramento
            EndIf
        EndIf

    EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  QNCGRAVF    บAutor  Willian Wamser    บ Data ณ  20/11/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criada para alimentar o campo C7_EVEMAIL para saber บฑฑ
ฑฑบDesc.     ณ se foi enviado o email do PC ao fornecedor.				  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fQI3Status(cAno,cRevisao,cCodigo,cStatus)
	
	Local cQueryUpd:=""
    Local nStatusDel:=0
    
    cQueryUpd+=" UPDATE "
    cQueryUpd+="     "+RetSqlName("QI3")+" "
    cQueryUpd+=" SET "
    cQueryUpd+="     QI3_STATUS='"+cStatus+"' "
    cQueryUpd+=" WHERE "
    cQueryUpd+="     D_E_L_E_T_<>'*' "
    cQueryUpd+="     AND "
    cQueryUpd+="     QI3_FILIAL='"+xFilial("QI3")+"' "
    cQueryUpd+="     AND "
    cQueryUpd+="     QI3_CODIGO='"+cCodigo+"' "
    cQueryUpd+="     AND "
    cQueryUpd+="     QI3_REV='"+cRevisao+"' "
    cQueryUpd+="     AND "
    cQueryUpd+="     QI3_ANO='"+cAno+"' "
		
	nStatusDel := TCSqlExec(cQueryUpd)

	if (nStatusDel < 0)
		//conout("TCSQLError(): " + TCSQLError())
        FWLogMsg("INFO", /*cTransactionId*/, "QNCGRAVF", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	endif

Return
