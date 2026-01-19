//{IX} ================================================================================
//{IX} 000029 = User Function FS102WS(aParam,cCodCot,cParamDe,cParamAte)
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#INCLUDE "apwebsrv.CH"
#INCLUDE "XMLXFUN.CH"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ?FS102WS  ?Autor ?Alisson R. Teles            ?Data ?01/06/15  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ?TRS              ³Contato ?alisson.teles@totvs.com.br            ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄsÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ?programa que ira baixar as cotacoes e produtos para upload no     ³±?
//±±?         ³BIONEXO                                                            ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?Especifico para cliente Medilar                                   ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ? Data  ?Manutencao Efetuada                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?         ? /  /  ?                                                         ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FS102WS(aParam,cCodCot,cParamDe,cParamAte)
   Local   aTRB  := GetArea()
   Local   aParamWS := {}
   Local   cStatus  := ""
   Local   lAuto    := .T.
   Local _nx
   Private cDtDe    := ""
   Private cDtAte   := ""
   Private cHRDe    := strtran(strZero(subhoras(time(),'00:12:00'),5,2),'.',':')+':00'
   Private cHRAte   := time()
   Private cMsg     := ""
   Private oXml     := Nil
   Private oObj     := Nil
   Private nHandle  := 0
   private PATH_XML:=""
   //aParam := {'01','01',"Administrador"}
   // -- PREPARA AMBIENTE PARA SER
   IF Valtype(aParam) == "A"
      RpcSetType(3)
      LMAC:=RpcSetEnv(aParam[1],aParam[2],,,"FAT")
      Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   endif
   PATH_XML:=GETMV("FS_FDXML")
   cDtDe    := dtoc(date())
   cDtAte   := dtoc(date())
   //--------------------------------------------------
   // -- inicia objeto para web service
   oObj := WSApoioBeanService():New()
   dbSelectArea("SZ9")
   dbSetOrder(2)
   dbSeek(xFilial("SZ9") + 'S')
   if !found()
      cMsg:="Configuração de conexão não localizada em "+"SZ9"
      if isblind()
         //u_lfconout(cMsg)
         //u_lfconout()
      else
         alert(cMsg)
      endif
      restarea(aTRB)
      return
   endif
   // -- preenchimento de parametros para requisitar dados.
   //u_lfconout("LOGIN : "+alltrim(SZ9->Z9_USUARIO)+" SENHA : "+alltrim(SZ9->Z9_SENHA))
   oObj:clogin     := EncodeUTF8(alltrim(SZ9->Z9_USUARIO))
   oObj:cpassword  := EncodeUTF8(alltrim(SZ9->Z9_SENHA))
   oObj:coperation := EncodeUTF8("WGG")
   if cCodCot != Nil
      oObj:cparameters := "LAYOUT=WSF01;ID=" + alltrim(cCodCot)
      lAuto  := .F.
   else
      oObj:cparameters:= EncodeUTF8("LAYOUT=WSF01;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)// + ";ISO=1"
   endIf
   //-- caso parametros de e ate sejam preenchidos
   if cParamDe != nil .and. cParamAte!= nil
      oObj:cparameters:= EncodeUTF8("LAYOUT=WSF01;DT_BEGIN="+ cParamDe +";DT_END=" + cParamAte)// + ";ISO=1"
   endif
   //
   //u_lfconout("PARAMETROS : "+oObj:cparameters)
   // -- requisita dados
   if oObj:request()
      aParamWS := strTokArr(oObj:creturn,";")
      cStatus := ""
      cData   := ""
      if len(aParamWS)!=0
         cStatus  := aParamWS[1]
         cData   := aParamWS[2]
      endif
      // -- verifica qual o status da consulta
      Do Case
         Case val(cStatus) < 0
            // -- envia workflow com erro
            cMsg     := aParamWS[3]
            //u_lfconout("Falha "+cmsg)
            wfError()
         Case val(cStatus) == 0
            cMsg := "não existe cotação dentro dos parâmetros informados"
            //u_lfconout(cMsg)
         Case val(cStatus) > 0
            // -- gera arquivo xml e envia para importador xml
            for _nX := 3 to len(aParamWS)
               cMsg     += aParamWS[_nX]
            next _nX
            _cXml     := cMsg
            _cTempo   := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2)
            _sArq := PATH_XML + "SINTESE_cotacao_"+dtos(date())+"_" + _cTempo +".xml"
            _xTime := Time()
            _xDate := Date()
            u_FS103WS(_cXml,lAuto)
      EndCase
   else
      cMsg := "Houve erro na conexão com o servidor Sintese"
      //u_lfconout(cMsg)
      wfError()
   endif
   // -- restaura os arquivos temporarios.
   IF Valtype(aParam) == "A"
      RpcClearEnv()
   endif
   RestArea(aTRB)
Return Nil
