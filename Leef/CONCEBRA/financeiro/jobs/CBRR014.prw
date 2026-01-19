#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CBRR010   ºAutor  ³Carlos Galimberti   º Data ³  10/25/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Notifica por e-mail os Pedidos de Compra Pendentes de      º±±
±±º          ³ Liberação                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACOM                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CBRR014()

LOCAL aArray := {}

PRIVATE lMsErroAuto := .F.

aArray := { { "E1_PREFIXO"  , "AUT"             , NIL },;
{ "E1_NUM"      , "0001"            , NIL },;
{ "E1_TIPO"     , "NF"              , NIL },;
{ "E1_NATUREZ"  , "001"             , NIL },;
{ "E1_CLIENTE"  , "000001"          , NIL },;
{ "E1_EMISSAO"  , CtoD("17/02/2012"), NIL },;
{ "E1_VENCTO"   , CtoD("17/02/2012"), NIL },;
{ "E1_VENCREA"  , CtoD("17/02/2012"), NIL },;
{ "E1_VALOR"    , 5000              , NIL } }

RpcSetType(3)
RpcSetEnv("01", "01",,,"SX6")

cStmt := "select * from [172.25.1.151\OPENROAD_N3].Tesouraria_n3.[dbo].[Caixa] cx where cx.dtcx between convert(datetime,getdate()-30,121) and convert(datetime,getdate(),121) "

dbUseArea(.T., "TOPCONN", TCGenQry(,,cStmt), "TRB", .F., .T.)
dbgotop()

DbSelectArea("TRB") 
While !eof()        
	 dEmis :=  TRB->DTCX
     aArray[1,2] := TRB->pedagio
     aArray[2,2] := TRB->pedagio+DTOS(TRB->dtcx)  
     aArray[4,2] := Posicione("SED",5,XFILIAL("SED")+"01","ED_CODIGO")
     aArray[5,2] := dEmis
     aArray[6,2] := dEmis +2
     aArray[6,2] := dEmis +2
//     aArray[7,2] := 

     MsExecAuto( { |x,y,z| FINA040(x,y,z)}, aArray,, 5) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão 
           
enddo


For i1 := 1 to 31
	cVencto := strzero(i1,2) +"/"+Month(msdate())+"/"+year(msdate())
	aRet := TCSPExec("sp_retorCR "+ cVencto + ", 0")
	
	
Next

RPCClearEnv()
Return
