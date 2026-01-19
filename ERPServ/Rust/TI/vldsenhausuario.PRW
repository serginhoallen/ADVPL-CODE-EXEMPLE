//Exemplo exemplo onde monta uma tela e conferi senha 


Function TmsSenha() 

Local oFont 
Local oDlg 
Local oPanel 
Local oBmp 

Local oUsuario 
Local cTmsUsu := Space(40) 

Local oSenha 
Local cSenha     := Space(10) 

Local oOk 
Local oCancel 

Local lEndDlg     := .T. 
Local lRet          := .F. 

DEFINE FONT oFont NAME 'Arial' SIZE 0, -12 BOLD 

DEFINE MSDIALOG oDlg FROM 040,030 TO 190,310 TITLE STR0036 PIXEL OF oMainWnd //'Advanced Protheus - Login' 

     @ 000,000 MSPANEL oPanel OF oDlg FONT oFont SIZE 200,200 LOWERED 

     @ 000,000 BITMAP oBmp RESNAME 'LOGIN' oF oPanel SIZE 045,076 NOBORDER WHEN .F. PIXEL ADJUST 

     @ 005,070 SAY STR0037 SIZE 60,07 OF oPanel PIXEL FONT oFont //'Usuario' 
     @ 015,070 MSGET oUsuario VAR cTmsUsu SIZE 60,10 OF oPanel PIXEL FONT oFont 

     @ 030,070 SAY STR0038 SIZE 53,07 OF oPanel PIXEL FONT oFont //'Senha' 
     @ 040,070 MSGET oSenha VAR cSenha SIZE 60,10 PASSWORD OF oPanel PIXEL FONT oFont 

     DEFINE SBUTTON oOk FROM 60,70 TYPE 1 ENABLE OF oPanel PIXEL ACTION (lEndDlg := TmsVldSenh(cTmsUsu,cSenha), lRet := lEndDlg, Iif(lRet,oDlg:End(),.F.)) 

     DEFINE SBUTTON oCancel FROM 60,100 TYPE 2 ENABLE OF oPanel PIXEL ACTION (lEndDlg := .T.,lRet := .F.,oDlg:End()) 

ACTIVATE MSDIALOG oDlg CENTERED VALID lEndDlg 

Return({lRet,cTmsUsu,cSenha}) 

Function TmsVldSenh(cTmsUsu,cSenha) 

Local lRet          := .F. 

cTmsUsu := AllTrim(cTmsUsu) 
cSenha     := AllTrim(cSenha) 

PswOrder(2) 
If     PswSeek(cTmsUsu) 
     If     ! PswName(cSenha) 
          Help('',1,'USR_EXIST') //"Codigo de usuario nao existe" 
          lRet := .F. 
     Else 
          lRet := .T. 
     EndIf      
Else 
     Help('',1,'USR_EXIST') //"Codigo de usuario nao existe" 
     lRet := .F. 
EndIf 

Return(lRet) 
