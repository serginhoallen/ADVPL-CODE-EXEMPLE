  
#include "protheus.ch"
#Include "Rwmake.ch"


//////////////////////////////////////////////////////////////////////////////
///                                                                         //
///  Customização - Exclusão do Movimento Financeiro direto no SE5          //
///                                                                         //
///                                                                         //
///  Autor: Clarice Magyar Kun    -   Triyo Tecnologia                      //
//////////////////////////////////////////////////////////////////////////////

 
User function FA100ROT()
Local aRotina:= aClone(PARAMIXB[1])
Local wUsuLib:= GetMV("MV_EXCMOV")    

if ALLTRIM(__cUserID) $ wUsuLib   
   aadd( aRotina, { 'Exclusão de Movimento', 'U_FA100MOV',0,7}) 
Endif   

RETURN aRotina

////////////////////////////////////////////////////////////////////////////

USER FUNCTION FA100MOV() 

///if SE5->E5_RECPAG<>'P'
///  ALERT('Exclusão permitida apenas para Conta a Pagar')
///   RETURN
///Endif     

If  MsgYesNo(' '+ chr(13) +; 
    'Data:        '+DTOC(SE5->E5_DATA) +CHR(13)+;
    'Nr. Documento: '+SE5->E5_DOCUMEN  +CHR(13)+;
    'Beneficiário:  '+SE5->E5_BENEF    +CHR(13)+;
    'Hist.:         '+SE5->E5_HISTOR   +CHR(13)+;
    'Valor:         '+Transform(SE5->E5_VALOR, "@E 9,999,999.99") +CHR(13)+CHR(13),;   
    'Atenção !!!'+chr(13)+chr(13)+'Confirma a Exclusão do Movimento ?')

      //// Efetua a Exclusão
      RecLock("SE5",.F.)             
      DbDelete()
      MsUnlock() 
      ////////////////////

EndIf
 
RETURN  

