 #include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 09/03/01
 #include "TOPCONN.CH"

// >>>>>>>> DESCOMPILAR FONTE PE_MV_ENT_ASSIS.PRW <<<<<<<<<<<<<<
/*
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄ¿±±
 ±±³Fun+.o    ³MT103FIM ³ Autor ³ Dilson Roberto Dias de Castro     ³ Data ³29.01.2013 ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ´±±
 ±±³Descri+.o ³Ponto de entrada do MT103FIM - Documento de Entrada                     ³±±
 ±±³           Preenchimento do histórico para o contas a pagar                        ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³Uso       ³Especifico USIBRAS                                                      ³±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
 */


 User Function MT103FIM()

 nOpcao    := PARAMIXB[1]   // Opção Escolhida pelo usuario no aRotina
 nConfirma := PARAMIXB[2]   // Se o usuario confirmou a operação de gravação da NFE
 lRetorno := .F.
 _n_F1_hora := SF1->F1_HORA
 If nOpcao==3 .And. nConfirma==1 .and. (SF1->F1_TIPO=="B" .or. SF1->F1_TIPO=="D")
      @ 096,042 TO 260,450 DIALOG oDlg TITLE "Confirmando a Hora na Entrada"
      @ 005,010 TO 080,200
      @ 015,020 Say "Hora F1 :"
      @ 015,060 Get _n_F1_hora SIZE 120,015 picture "@E 99:99:99" VALID !Empty(_n_F1_hora)
 //     @ 060,080 BUTTON "GRAVAR" SIZE 55,13 ACTION 
      @ 060,080 BMPBUTTON TYPE 1 ACTION (MsgRun("Gravando hora na NF de Entrada.","Grava",U_GRAVAHORA()), lRetorno:=!Empty(_n_F1_hora))
      @ 060,141 BMPBUTTON TYPE 2 ACTION (Close(oDlg), lRetorno:=!Empty(_n_F1_hora))
      ACTIVATE DIALOG oDlg CENTERED
 EndIf
 If ! lRetorno
      Return .F.
 Endif
 Return .T.


 //--------------------------------------------------------------------------|
 // FUNÇÃO: GRAVAHIS | DATA: 29/01/13 | DESENV.: DILSON CASTRO               |
 // DESCRIÇÃO: HISTORICO PARA PREENCHER NO TITULO A PAGAR                    |
 //--------------------------------------------------------------------------|
 User Function GRAVAHORA()
_CFLAG:= .F.
 If Empty(_n_F1_hora)
      ALERT("Campo não preenchido! Favor preencher.")
 Else
      _CFLAG:= .T.
 EndIf       
 If _CFLAG 
    If RecLock("SF1",.F.)
        SF1->F1_HORA := _n_F1_hora
        MSUnlock()
    EndIf
 EndIf
 Close(oDlg)

 Return() 