#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User Function slbauth()
Local oNewDialog
Local xArea := GetArea()
Local nopcao:=0
Local nLastKey  := 0
Local _cUsuPct, pUsuPct := Space(25)
Local _cSuPct, pSuPct := space(20)
Local aArray := {}
Local _aUser := {}
Local _cnome := "ERRADO" 
Local oBtnConf
While .T.
  DEFINE MSDIALOG oNewDialog TITLE 'Usuário Pacote '  FROM 000, 000  TO 150, 300 COLORS 0, 16777215 PIXEL
  @ 010,010 SAY "Usuario  :" OF oNewDialog PIXEL SIZE 070,009
  @ 010,070 MSGET _cUsuPct VAR pUsuPct VALID (len(alltrim(pUsuPct))>0) OF oNewDialog PIXEL SIZE 80,009
  @ 020,010 SAY "Senha    :" OF oNewDialog PIXEL SIZE 070,009
  @ 020,070 MSGET _cSuPct VAR pSuPct PASSWORD VALID (len(alltrim(pSuPct))>0) OF oNewDialog PIXEL SIZE 80,009
  @ 050,010 BUTTON '&Ok' SIZE 35 ,15 ACTION (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
  
  @ (nJanAltu/2)-18, 006 BUTTON oBtnConf PROMPT "Confirmar"             SIZE (nJanLarg/2)-12, 015 OF oDlgPvt ACTION (fVldUsr()) PIXEL
            oBtnConf:SetCss("QPushButton:pressed { background-color: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, stop: 0 #dadbde, stop: 1 #f6f7fa); }")
  

  
  @ 050,100 BUTTON '&Sair' SIZE 35 ,15 ACTION (nopcao := 0,_cnome := "ERRADO", oNewDialog:End()) Of oNewDialog PIXEL
  ACTIVATE MSDIALOG oNewDialog CENTERED

  If lastkey() == 27 .or. nLastKey == 27 .or. nopcao = 0
     EXIT
  endif

// INDICE - ORDER     
// nOrder
// 1 - ID do usuário/grupo
// 2 - Nome do usuário/grupo;
// 3 - Senha do usuário
// 4 - E-mail do usuário
// 
  
  pUsuPct := alltrim(pUsuPct)
  PswOrder(2)
  If PswSeek( alltrim(pUsuPct))  
    _aUser := PswRet() // Retorna vetor com informações do usuário
    _cnome := alltrim(_aUser[1,2])
    If PswName(alltrim(pSuPct)) 
       if _aUser[1,17]     // verifico se a senha esta correta e se login está ativo
          MsgInfo('Usuario Bloqueado' + chr(13) + chr(10) + ' Usuario :' + _cnome, "AUTENTICAÇÃO DE USUARIO")
          _cnome := "ERRADO"
          exit
       endif
    else   
       MsgInfo('Problema de Usuario Senha Invalida' + chr(13) + chr(10) + ' Usuario :' + _cnome  + ' ' +  _cUsuPct + ' -- ' + _cSuPct , "AUTENTICAÇÃO DE USUARIO")
       _cnome := "ERRADO"
       exit
    endif
  else   
//    MsgInfo('Problema de Usuario Senha Invalida' + chr(13) + chr(10) + ' Usuario :' + _cnome, "AUTENTICAÇÃO DE USUARIO")
    MsgInfo('Usuario nao Encontrado ! ' , "AUTENTICAÇÃO DE USUARIO")
  EndIf
enddo

return(_cnome)

