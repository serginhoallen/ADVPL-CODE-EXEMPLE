#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³MTA416PV  ºAutor  ³GEORGE S RODRIGUES  º Data ³  19/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada P/ atualizar o PV campos C6_EMBL2 e       º±±
±±º          ³ C6_POSIPI                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10                                                       º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MTA416PV()
Local nAux 	   := PARAMIXB 
local _nQTD2   := 0 
LOCAL aArea    := GetArea()   	//protejo o ambiente ativo 

// Atualiza o cabeçalho do pedido de venda com o número da proposta.
M->C5_PROPOST:= SCJ->CJ_NUM

DBSELECTAREA("SCK")
_aCols[nAux][05] :=  CK_QTDVEN     	// _aHeader[05][2] => C6_QTDCLI   
_aCols[nAux][06] :=  CK_UM         	// _aHeader[06][2] => C6_EMBL   
_aCols[nAux][08] :=  CK_PRCVEN     	// _aHeader[08][2] => C6_PREMB1   <=>  SCK_PRCVEN 
_aCols[nAux][10] :=  CK_QTDVEN     	// _aHeader[10][2] => C6_XEMBLIB  <=>
//_aCols[nAux][19] :=  CK_QTDVEN    // _aHeader[19][2] => C6_QTDLIB           George 14/10/2014
_aCols[nAux][22] :=  CK_UNSVEN     	// _aHeader[22][2] => C6_UNSVEN  <=> QTD 2 UNIDADE DE MEDIDA

// 
cQuery := "SELECT B1_POSIPI POSIPI, B1_RLEMB01 EMB, B1_CONV CONV, B1_TIPCONV TIPCONV " 
cQuery += "FROM " + retsqlname("SB1") 
cQuery += " WHERE B1_COD = '" + _aCols[nAux][2] + "' AND D_E_L_E_T_ <> '*'"
//
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'SQ1',.T.,.T.) 
dbselectarea("SQ1")
SQ1->(dbgotop())

_aCols[nAux][04] := SQ1->POSIPI
_aCols[nAux][07] := substr(SQ1->EMB,3,4)      // _aHeader[7][2] = C6_EMBL2  

/*
IF SQ1->TIPCONV = "M"
   _nQTD2 := _aCols[nAux][05] * SQ1->CONV 
ELSEIF SQ1->TIPCONV = "D"
   _nQTD2 := _aCols[nAux][05] / SQ1->CONV
ELSE
   _nQTD2 := 0    
ENDIF   
*/

DbCloseArea()

RestArea(aArea)				// restaura o ambiente ativo

//_aCols[nAux][04] := Posicione("SB1",1,xFilial("SB1")+_aCols[nAux][2],"B1_POSIPI")   				// C6_POSIPI    
//_aCols[nAux][07] := substr(Posicione("SB1",1,xFilial("SB1")+_aCols[nAux][2],"B1_RLEMB01"),3,4)   // EMBALAGEM 2  _aHeader[7][2] = C6_EMBL2  
                       
//Alert('Passou pelo ponto entrada MTA416PV.')

Return Nil
