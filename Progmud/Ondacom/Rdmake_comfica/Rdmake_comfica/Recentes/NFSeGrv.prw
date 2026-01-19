
#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"      

////////////////////////////////////////////////////////////////////////////
///                                                                       //
///  Grava NFS-e Em virtude de falta de retorno da Prefeitura de Cajamar  //
///                                                                       //
///  Autor: Clarice Magyar Kun    -   Triyo Tecnologia                    //
////////////////////////////////////////////////////////////////////////////


User Function NFSeGrv()
Local aArea 	   :=  GetArea()      
Local oBut1       := {}
Local oBut2       := {}   
Local oBut3       := {}    

Public nFecha     := .F. 
Public wRPS       :=' '
Public nData      :=ctod('  /  /    ')
Public nCliente   :=' '
Public nNFSe      :=' '
Public nValor     :=0.00
Public nSerie     :='E  '
Public _wFlag     :='0'  

 


DEFINE DIALOG oDlg TITLE "Grava NFS-e" FROM 150,180 TO 375,650 PIXEL  


@ 07,10 SAY "Número RPS    : " OF oDlg PIXEL SIZE 60,09 SHADED  
wRPS:=space(9)
@ 07,66 MSGET oRPS VAR wRPS	OF oDlg  valid(u_AchaRPS()) Picture  "999999999"  PIXEL   SIZE 042,07

@ 22,10 SAY "Data          : " OF oDlg PIXEL SIZE 60,09 SHADED 
nData:=ctod('  /  /    ')
@ 22,66 msGet oData VAR nData	OF oDlg when .F. Picture "@D" PIXEL   SIZE 042,07

@ 37,10 SAY "Cliente       : " OF oDlg PIXEL SIZE 60,09 SHADED 
nCliente:=space(60)
@ 37,66 msGet oCliente VAR nCliente	OF oDlg when .F. PIXEL   SIZE 150,07

@ 52,10 SAY "Valor         : " OF oDlg PIXEL SIZE 60,09 SHADED 
nValor:=0.00
@ 52,66 msGet oValor VAR nValor	OF oDlg when .F. color 0, 16777215 pict "@e 9,999,999.99"  PIXEL   SIZE 042,07

@ 67,10 SAY "Número NFS-e  : " OF oDlg PIXEL SIZE 60,09 SHADED 
nNFSe:=space(9)
@ 67,66 MSGET oNFSe VAR nNFSe	OF oDlg       PIXEL   SIZE 042,07  
   
 
oBut1	:= TButton():New(90,105, OemToAnsi("Confirma"), oDlg ,{||  u_GrvNfse(), oRps:SetFocus() ,.T.  }  , 36, 15,,,.F.,.T.,.F.,,.F.,,,.F. )   
oBut2	:= TButton():New(90,150, OemToAnsi("Cancela") , oDlg ,{||  u_GrvCan() , oRps:SetFocus() ,.T.   }  , 36, 15,,,.F.,.T.,.F.,,.F.,,,.F. )   
oBut3	:= TButton():New(90,195, OemToAnsi("Fecha")   , oDlg ,{||  wRPS:=space(6),  nFecha:=.T.,  oDlg:End()      } , 36, 15,,,.F.,.T.,.F.,,.F.,,,.F. )    
  

ACTIVATE DIALOG oDlg CENTERED   


RestArea(aArea) 

Return  

/////////////////////////////////////////////////////

user Function GrvCan() 
     u_Limpgrv()
return .T.


////////////////////////////////////////////////////

User Function AchaRPS()

if nFecha=.T.   .or.  Empty(wRPS)
   return .T.
Endif   

 
wRPS:=strzero(val(wRPS),6)+space(3)

oRps:refresh()
     
///////////////////////////////////////////

  
dbselectarea('SE1') 
dbsetorder(1) 

wChave:=xFilial("SE1")+nSerie+wRPS
IF dbseek(wChave, .T.) 
   ndata   :=SE1->E1_EMISSAO
   nCliente:=SE1->E1_NOMCLI  
   nNFSe   :=SE1->E1_NFELETR    
else
   Alert("RPS não encontrado")
   return .F. 
Endif
 
/////////////////////////////////////////

dbselectarea('SF2') 
dbsetorder(1) 

wChave:=xFilial("SF2")+wRPS+nSerie
if dbseek(wchave, .T.) 
   nValor  :=SF2->F2_VALBRUT 
Endif

///////////////////////////////////////

dbselectarea('SF3') 
dbsetorder(6) 

wChave:=xFilial("SF3")+wRPS+nSerie
if dbseek(wChave, .T.)     
Endif

/////////////////////////////////////

dbselectarea('SFT') 
dbsetorder(6) 

wChave:=xFilial("SFT")+'S'+wRPS+nSerie
if dbseek(wChave, .T.)   
Endif
 

Return

///////////////////////////////////////////////////////////////
                     
User Function GrvNfse() 
  

if  Empty(wRPS)  
    u_Limpgrv()
    return .F.
Endif    
 

if empty(nNFSe)
   Alert('Digite o número da NFS-e')
   Return .F.
Endif   



///////////////////////////////////////////
dbselectarea('SE1') 
dbsetorder(1) 

wChave:=xFilial("SE1")+nSerie+wRPS
IF dbseek(wChave, .T.)   
      While ! SE1->( EOF()  ) .And. SE1->E1_NUM=wRPS .and. SE1->E1_PREFIXO=nSerie
          if RecLock("SE1",.F.)
             SE1->E1_NFELETR :=nNFSe
             MsUnlock()
          endif 
          DBSKIP()
          LOOP
      Enddo    
Endif
 
/////////////////////////////////////////

dbselectarea('SF2') 
dbsetorder(1) 

wChave:=xFilial("SF2")+wRPS+nSerie
if dbseek(wchave, .T.)  
      While ! SF2->( EOF()  ) .And. SF2->F2_DOC=wRPS .and. SF2->F2_SERIE=nSerie
             if RecLock("SF2",.F.)
                SF2->F2_NFELETR :=nNFSe
                MsUnlock()
             endif         
             DBSKIP()
      LOOP
      Enddo    
Endif

///////////////////////////////////////

dbselectarea('SF3') 
dbsetorder(6) 

wChave:=xFilial("SF3")+wRPS+nSerie
if dbseek(wChave, .T.)  
      While ! SF3->( EOF()  ) .And. SF3->F3_NFISCAL=wRPS .and. SF3->F3_SERIE=nSerie
             if RecLock("SF3",.F.)
                SF3->F3_NFELETR :=nNFSe
                MsUnlock()
             endif
             DBSKIP()
      LOOP
      Enddo    
Endif

/////////////////////////////////////

dbselectarea('SFT') 
dbsetorder(6) 

wChave:=xFilial("SFT")+'S'+wRPS+nSerie
if dbseek(wChave, .T.)
       While ! SFT->( EOF()  ) .And.  SFT->FT_NFISCAL=wRPS  .and. SFT->FT_SERIE=nSerie
          if RecLock("SFT",.F.)
             SFT->FT_NFELETR :=nNFSe
             MsUnlock()
          endif         
          DBSKIP()
       LOOP
       Enddo    
Endif
  
Alert("Gravação Efetuada !")


u_Limpgrv()

oDlg:refresh()

return  .T.

/////////////////////////////////////////////////////// 

User function Limpgrv() 

wRPS:=space(9) 
oRps:cText:=wRPS
oRps:refresh()

 
nData:=ctod('  /  /    ')
oData:cText:=nData
oData:refresh()  

nCliente:=space(60) 
oCliente:cText:=nCliente
oCliente:Refresh()

nValor:=0.00 
oValor:cText:=nValor
oValor:Refresh()

nNFSe:=space(9) 
oNFSe:cText:=nNFSe
oNFSe:Refresh()


 
Return .T. 
