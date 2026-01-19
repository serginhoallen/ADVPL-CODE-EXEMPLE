 #include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 09/03/01
 #include "TOPCONN.CH"
 #INCLUDE "colors.ch" //#27976, item #38.					 

User Function MTA455P()
Local _lLibera := .T.
//MsgInfo("MTA455P - APOS OK NOVA LIBERACAO Chamada por :" + FunName() + chr(13) + chr(10) + " POS OK  " + chr(13) + chr(10) + " Ambiente = "  + GetEnvServer() , "MTA455P")
// u_zArrToTxt(aCols[n], .T., "G:\MTA455P_aCols.txt")
DTVL_VENC()
Return(_lLibera)


Static Function DTVL_VENC()
Local _oObj  := GetObjBrow()
Local nLinha := _oObj:nAt
// local aData := {}
//aData := ClassMethArr(_oObj,.T.)
//u_zArrToTxt(aData, .T., "G:\MTA455P__oOBJ.txt")
_oObj:SetClrAlterRow( RGB( 228, 228, 228 ) )

// Cor de Fundo da Linha
bColor:={|| GETDCLR(_oObj:nAt)}
_oObj:SetBlkBackColor(bColor)  

// Cor do Fonte
//  bColor:={|| GETDCLRF(_oObj:nAt)}
//  _oObj:SetBlkColor(bColor)  

// _oObj:Refresh()
return

Static Function GETDCLR(nLinha) 
Local _C_VERME 	:= RGB(172,11,11)
Local _C_LARAN 	:= RGB(255,192,0)
Local _C_AMARA 	:= RGB(255,255,0)
Local _C_VERDE 	:= RGB(15,146,15) 
Local nRet 		:= RGB(255,255,255)
if dtoc(SC9->C9_DTVALID) <> '  /  /    ' .and.  (SC9->C9_NFISCAL = '         ')
  if SC9->C9_DTVALID <= (date()+30)
     nRet := _C_VERME
  elseif SC9->C9_DTVALID > (date()+30) .and. SC9->C9_DTVALID <= (date()+45)
     nRet := _C_LARAN
  elseif  SC9->C9_DTVALID > (date()+45) .and. SC9->C9_DTVALID <= (date()+60)
     nRet := _C_AMARA
  elseif  SC9->C9_DTVALID > (date()+60) .and. SC9->C9_DTVALID <= (date()+180)
     nRet := _C_VERDE
  endif   
endif
return nRet 

USER FUNCTION SC9_NRED()
Local cAreaAnt:=alias(),;
aAreaSA1:=SA1->(Getarea()),;
aAreaSA2:=SA2->(Getarea())
Local nNome
nNome:=POSICIONE("SA1",1,XFILIAL("SA1")+SC9->C9_CLIENTE,"A1_NREDUZ")
if len(alltrim(nNome))<=0
   	nNome:=POSICIONE("SA2",1,XFILIAL("SA2")+SC9->C9_CLIENTE,"A2_NREDUZ")                       
Endif
// Restaura o ambiente
Restarea(aAreaSA1)
Restarea(aAreaSA2)
dbSelectArea(cAreaAnt) 
return (nNome)
