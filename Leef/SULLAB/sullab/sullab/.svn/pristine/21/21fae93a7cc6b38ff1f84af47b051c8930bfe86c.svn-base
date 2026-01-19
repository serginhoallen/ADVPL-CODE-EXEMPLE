#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TBICONN.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออ
ปฑฑฑฑบPrograma  ณMyTECA040  บAutor  ณVendas Clientes     บ Data ณ  20/01/11  
บฑฑฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออ
นฑฑฑฑบDesc.     ณ Cria a base instalada atraves de rotina automatica         
บฑฑฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ
นฑฑฑฑบUso       ณ Field Service                                              
บฑฑฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ
ผฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function MyTECA040()
Local aCab040   := {}    // Cabecalho do AA3
Local aItens040 := {}    // Itens AA4
Local lRet      := .T.   
Local nI
Local aNrsSerie := {} // Array com o numero de serie para gravacao da base instaladaLocal nRegs     := 0
Local dData     := "20/01/2011"
PRIVATE lMsErroAuto := .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//| Abertura do ambiente                                         |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ConOut(Repl("-",80))
ConOut(PadC("Teste de Inclusao Base Instalada",80))
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "TEC" TABLES "AA3"
Aadd(aNrsSerie,"10203040506070809010")
nRegs     := Len(aNrsSerie)  
For nI := 1 to nRegs                                        
 Aadd(aCab040, { "AA3_FILIAL"  , ""                         , NIL } )                
 Aadd(aCab040, { "AA3_CODCLI"              , "000001"                           , NIL } )                
 Aadd(aCab040, { "AA3_LOJA"                   , "01"                    , NIL } )                
 Aadd(aCab040, { "AA3_CODPRO"            , "PRODUTO01"   , NIL } )                
 Aadd(aCab040, { "AA3_NUMSER"            , aNrsSerie[nI]  , NIL } )                 
 Aadd(aCab040, { "AA3_DTVEN"                   , dData             , NIL } )              
 TECA040(,aCab040,aItens040,3)                
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                
 //ณVerIfica se houveram erros durante a geracao da base   ณ                
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                
 If lMsErroAuto                               
   lRet := !lMsErroAuto                
 Endif                                                                               
 aCab040 := {}
Next
Return lRet