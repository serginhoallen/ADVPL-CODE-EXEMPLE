 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"

User Function MT410ALT
 // alert ('PE MT410ALT - C5  Pedido:' + SC5->C5_NUM + 'C5_OK = ' + SC5->C5_OK)   
 RECLOCK("SC5",.F.)
 C5_OK := "  "
 if C5_LIBEROK == "P"
    C5_LIBEROK := " "
 endif                  
 MSUNLOCK()

return

