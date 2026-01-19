#Include "Rwmake.ch"
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

 /*--------------------------------------------------------------------------------------------------------------*
 | P.E.:  CCOMA01                                                                                                |
 | Desenv: Henrique Martins - 17/08/22                                                                           |
 | Desc:  Rotina de liberação do fiscal no financeiro                                                            |
 | Link:  Hdthink                                                                                                |
 *--------------------------------------------------------------------------------------------------------------*/

User Function CCOMA01()

    Local _cNumNf  := SF1->F1_DOC
    Local _cEstFor := SF1->F1_EST
    Local _cFornec := SF1->F1_FORNECE
    Local _cLojFor := SF1->F1_LOJA
    Local _cSerie  := SF1->F1_SERIE
    Local _cStatFin := POSICIONE("SE2",6,xFilial("SE2")+_cFornec+_cLojFor+_cSerie+_cNumNf,"E2_XBLQFIS")
    Local _cQuery   := ""
    Local _nOpc
    Local cObs := Space(250)

    If Empty(_cStatFin)

        MsgAlert("Títulos sem bloqueio fiscal!!!")
    
    else

        DEFINE MSDIALOG oDlgTMP TITLE "Tela de Liberação Títulos" FROM 000,000 TO 150,350 PIXEL
        
        @ 015,045 SAY "Informar o Histórico da Liberação " SIZE 95, 07 OF oDlgTMP PIXEL
        @ 035,010 SAY "Histórico:." SIZE 40, 07 OF oDlgTMP PIXEL
        
        @ 030,045 MSGET cObs SIZE 120, 11 OF oDlgTMP PIXEL VALID !VAZIO(cObs) 
        
        //@ 012,120 BUTTON "Selecionado" SIZE 035, 010 PIXEL OF oDlgTMP ACTION (_nOpc := 1, oDlgTMP:End())
        @ 055,060 BUTTON "Confirmar" SIZE 035, 010 PIXEL OF oDlgTMP ACTION (_nOpc := 1, oDlgTMP:End())
        //@ 055,110 BUTTON "Cancelar" SIZE 035, 010 PIXEL OF oDlgTMP ACTION (oDlgTMP:End())
        
        Activate Dialog oDlgTMP CENTERED

        If _nOpc == 1

            _cQuery := "SELECT E2_FILIAL, E2_XBLQFIS, E2_NUM, E2_PREFIXO, E2_FORNECE, E2_LOJA, E2_PARCELA, E2_TIPO FROM " + RetSqlName("SE2") + " SE2  " 
            _cQuery += "WHERE E2_NUM = '"+_cNumNf+"' AND E2_PREFIXO = '"+_cSerie+"' AND E2_FORNECE = '"+_cFornec+"' AND E2_LOJA = '"+_cLojFor+"' AND E2_TIPO = 'NF' AND SE2.D_E_L_E_T_ <> '*' "
            
            TCQUERY _cQuery NEW ALIAS "SE2A"
        
            While SE2A->(!Eof())

            _cChave := SE2A->E2_FILIAL+SE2A->E2_PREFIXO+SE2A->E2_NUM+SE2A->E2_PARCELA+SE2A->E2_TIPO+SE2A->E2_FORNECE+SE2A->E2_LOJA

            DbSelectArea("SE2")
            DbSetOrder(1)
            If(DbSeek(_cChave))

                    While !RecLock("SE2",.f.)
                    Enddo
                            SE2->E2_XBLQFIS := " "
                            SE2->E2_HIST    := Alltrim(SE2->E2_HIST) + ' - ' + cObs
                    MsUnLock()
            EndIf

            SE2A->(DbSkip())

            EndDo

                    While !RecLock("SF1",.f.)
                    Enddo
                            SF1->F1_XBLQFIN := " "
                    MsUnLock()

            MsgAlert("Títulos Liberados com sucesso!!!")

            SE2A->(DbCloseArea("SE2A"))

        EndIf

    EndIf

Return
