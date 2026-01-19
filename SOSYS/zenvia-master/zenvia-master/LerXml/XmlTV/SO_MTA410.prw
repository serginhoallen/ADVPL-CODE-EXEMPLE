#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
 
User Function SO_MTA410I(aCabec, aItens, nOpcX, bPrepEnv)
 
   Local cDoc       := "" // Número do Pedido de Vendas
   //Local cLogErro   := ""

   //Local aErroAuto  := {}
   //Local lOk        := .T.

   Local aRet       := {}

   Private lMsErroAuto    := .F.
   Private lAutoErrNoFile := .F.

   ConOut("Inicio: " + Time())
 
   nOpcX := 3
   MSExecAuto({|a, b, c, d| MATA410(a, b, c, d)}, aCabec, aItens, nOpcX, .F.)
   If !lMsErroAuto
      ConOut("Incluido com sucesso! " + cDoc)
      AADD( aRet, .T. )
   Else

      ConOut("Erro na inclusao!")
      //aErroAuto := mostraerro()
      AADD( aRet, .F. )
      /*For nCount := 1 To Len(aErroAuto)
         cLogErro += StrTran(StrTran(aErroAuto[nCount], "<", ""), "-", "") + " "
         AADD( aRet, cLogErro )
      Next nCount*/
      //MostraErro()
      //AADD( aRet, MostraErro())
   EndIf
Return(aRet)
