#Include 'Protheus.ch' 
#Include 'Rwmake.ch' 


User Function TITICMST()
 Local cOrigem := PARAMIXB[1]
 Local cTipoImp := PARAMIXB[2] 
 Local oDlg
 Local oVEnc
 Local dVEnc := ctoD("  /  /    ")
 Local oButton1
 Local oGroup1
 Local oSay1
 If  AllTrim(cOrigem)=='MATA953' //Apuracao de ICMS
  cTipoImp := SF6->F6_TIPOIMP  
  If AllTrim(cTipoImp)=='1'
    //msgalert('ICM')          
    DEFINE MSDIALOG oDlg TITLE "Informações complementares" FROM 000, 000  TO 100, 400 COLORS 0, 16777215 PIXEL
   @ 002, 006 GROUP oGroup1 TO 045, 191 PROMPT "DIGITE O VENCIMENTO PARA TITULO DE ICM" OF oDlg COLOR 0, 16777215 PIXEL
   @ 020, 011 SAY oSay1 PROMPT "Vencimento: " SIZE 035, 008 OF oDlg COLORS 0, 16777215 PIXEL
   @ 018, 042 MSGET oVEnc VAR dVEnc SIZE 054, 010 OF oDlg COLORS 0, 16777215 PIXEL
   @ 014, 117 BUTTON oButton1 PROMPT "Ok" SIZE 052, 016 Action (oDlg:End())  OF oDlg PIXEL
     ACTIVATE MSDIALOG oDlg CENTERED   
     SE2->E2_NUM := SE2->(Soma1(E2_NUM,Len(E2_NUM)))
     SE2->E2_VENCTO  := dVENC
     SE2->E2_VENCREA  := DataValida(dVENC,.f.)
  EndIf
 endif 
Return {SE2->E2_NUM,SE2->E2_VENCTO}