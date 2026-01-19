#INCLUDE "protheus.ch"

// #########################################################################################
// Sosys Business Insight                                                                 ##
// -------------------------------------------------------------------------------------- ##
// Fonte.....: PE_FINA580.PRW                                                             ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada  	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios                                                          ##
// Data......: 14/09/2021                                                                 ##
// Objetivo..: Ponto de entrada para gravar liberação de Pedido de Compras                ##
// #########################################################################################

User Function FINA580()

    PRIVATE oButton1
    PRIVATE oGet1
    PRIVATE cGet1 := ""
    PRIVATE oSay1
    PRIVATE oSay2
    PRIVATE oSay3
    PRIVATE oSay4
    PRIVATE cDoc  := SE2->E2_NUM
    PRIVATE cFor  := SE2->E2_FORNECE
    PRIVATE oDlg

    alert("Chamou") 

    DEFINE MSDIALOG oDlg TITLE "New Dialog" FROM 000, 000  TO 300, 200         COLORS 0, 16777215 PIXEL
        @ 040, 006 GET    oGet1 VAR cGet1 MEMO           SIZE 085, 080 OF oDlg COLORS 0, 16777215 PIXEL
        @ 010, 005 SAY    oSay1    PROMPT "N. Documento" SIZE 040, 010 OF oDlg COLORS 0, 16777215 PIXEL
        @ 010, 055 SAY    oSay2    PROMPT cDoc           SIZE 040, 010 OF oDlg COLORS 0, 16777215 PIXEL
        @ 022, 005 SAY    oSay3    PROMPT "Fornecedor"   SIZE 040, 010 OF oDlg COLORS 0, 16777215 PIXEL
        @ 022, 055 SAY    oSay4    PROMPT cFor           SIZE 040, 010 OF oDlg COLORS 0, 16777215 PIXEL
        @ 126, 025 BUTTON oButton1 PROMPT "OK"           SIZE 050, 017 OF oDlg PIXEL ACTION( Ok(cGet1) )
    ACTIVATE MSDIALOG oDlg CENTERED

Return  

Static Function Ok(cGet1)
    
    dbselectarea("SF2" )
 	dbsetorder(1)
    If dbSeek( xFilial("SE2") + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO )
        Reclock("SF2", .F.)
            SE2->E2_OBSERV := cGet1
        MsUnlock()
    EndIf 

Return (.T.)


/*

User Function FINA580A()
MsgAlert("PE 1")
Return

User Function F580LbA()
MsgAlert("PE 3")
Return
User Function F580AUTVL()
MsgAlert("PE 4")
Return
User Function F580CHAV()
MsgAlert("PE 5")
Return
User Function F580FAUT()
MsgAlert("PE 6")
Return

User Function F580CAN()
MsgAlert("PE 8")
Return
User Function F580VLDPA()
MsgAlert("PE 9")
Return
