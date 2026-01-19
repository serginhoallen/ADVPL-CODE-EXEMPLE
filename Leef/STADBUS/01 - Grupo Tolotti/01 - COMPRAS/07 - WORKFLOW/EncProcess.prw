//{IX} ================================================================================
//{IX} 000011 = user function encProc(cProcesso , cPedido )
//{IX} ================================================================================
#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
//U_encProc( '0002b806017e4310ad2a','956789' )
//U_encProc(cProcesso , cPedido)
user function encProc(cProcesso , cPedido )

   Local cCaminho := "\web\messenger\emp01\compras\envio\"+cProcesso+".htm"
   Local cHtm   := ''
   cHtm:= '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01//EN" "http://www.w3.org/TR/html4/strict.dtd">';
   +'<html><head> <meta http-equiv="CONTENT-TYPE" content="text/html; charset=windows-1252"> <title>Pedido de Compra</title>';
   +'<meta name="GENERATOR" content="BrOffice.org 3.1 (Win32)"> <meta name="CREATED" content="0;0"> <meta name="CHANGED" content="20090525;9410800">';
   +'<style type="text/css"> </style></head>';
   +'<body> <center> <table style="page-break-before: always;" border="0" cellpadding="0" cellspacing="0" width="1046"  height="50">';
   +'<tbody> <tr> <td width="215"> ';
   +'<img style="width: 201px; height: 60px;" alt="Stadtbus" src="http://imagizer.imageshack.us/a/img924/56/eOEavi.png"> </td> <td width="915">';
   +'<p class="style176"> <strong> <font face="Verdana, Arial, Helvetica, sans-serif" size="2">STADTBUS TRANSPORTES LTDA </font> </strong> </p>';
   +'</td></tr><tr><td colspan="1" height="1">';
   +'<p class="style176" ><strong><font face="Verdana, Arial, Helvetica, sans-serif" size="3">Pedido de Compras</font></strong></p>';
   +'</tr></tbody></table><tr><td colspan="1" height="1">';
   +'<p class="style185" ><strong><font face="Verdana, Arial, Helvetica, sans-serif"  size="2">ATENÇÃO PREZADO(A)  </font></strong></p>';
   +'<p class="style185" ><strong><font face="Verdana, Arial, Helvetica, sans-serif"  size="2">O PEDIDO '+cPedido+' JÁ FOI RESPONDIDO</font>';
   +'</strong></p><p class="style185" ><strong><font face="Verdana, Arial, Helvetica, sans-serif"  size="2"></font></strong></p></tr></form>';
   +'</body></html>'


   If FERASE(cCaminho) == -1
      //MsgStop('Falha na deleção do Arquivo')
   Else
      //MsgStop('Arquivo deletado com sucesso.')
   Endif

   nHandle := FCREATE(cCaminho)

   if nHandle = -1
      //conout("Erro ao criar arquivo - fError " + Str(Ferror()))
   else
      FWrite(nHandle, cHtm)
      FClose(nHandle)
   endif

Return

