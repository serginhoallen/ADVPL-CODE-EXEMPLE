//{IX} ================================================================================
//{IX} 000032 = User Function FA102WS(aParam,cCodCot,cParamDe,cParamAte)
//{IX} 000114 = User Function retEmailW(cUsuario)
//{IX} 000129 = static function wfError()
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
//±±³Programa  ?FA102WS  ?Autor ?Alisson R. Teles            ?Data ?01/06/15  ³±?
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
User Function FA102WS(aParam,cCodCot,cParamDe,cParamAte)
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
   //aParam := {'01','01',"Administrador"}
   // -- PREPARA AMBIENTE PARA SER
   IF Valtype(aParam) == "A"
      RpcSetType(3)
      LMAC:=RpcSetEnv(aParam[1],aParam[2],,,"FAT")
      Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   endif
   cDtDe    := dtoc(date())
   cDtAte   := dtoc(date())
   //--------------------------------------------------
   // -- inicia objeto para web service
   oObj := WSApoioBeanService():New()
   dbSelectArea("SZ9")
   dbSetOrder(2)
   dbSeek(xFilial("SZ9") + 'A')
   if !found()
      alert("Configuração de conexão não localizada em "+"SZ9")
      restarea(aTRB)
      return
   endif
   // -- preenchimento de parametros para requisitar dados
   CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+"LOGIN : "+alltrim(SZ9->Z9_USUARIO))
   CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+"SENHA : "+alltrim(SZ9->Z9_SENHA))
   oObj:clogin     := EncodeUTF8(alltrim(SZ9->Z9_USUARIO))
   oObj:cpassword  := EncodeUTF8(alltrim(SZ9->Z9_SENHA))
   oObj:coperation := EncodeUTF8("WGG")
   if cCodCot != Nil
      oObj:cparameters := "LAYOUT=WSF01;ID=" + alltrim(cCodCot)
      lAuto  := .F.
   else
      oObj:cparameters:= EncodeUTF8("LAYOUT=WSF01;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)// + ";ISO=1"
      // oObj:cparameters:= EncodeUTF8("LAYOUT=WG;DT_BEGIN=03/09/2021 09:15:00;DT_END=03/09/2021 09:29:00")// + ";ISO=1"
   endIf
   //-- caso parametros de e ate sejam preenchidos
   if cParamDe != nil .and. cParamAte!= nil
      oObj:cparameters:= EncodeUTF8("LAYOUT=WSF01;DT_BEGIN="+ cParamDe +";DT_END=" + cParamAte)// + ";ISO=1"
   endif
   //
   CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+' PARAMETROS : '+oObj:cparameters)
   // -- requisita dados
   if oObj:request()
      CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+" Entrou no request")
      aParamWS := strTokArr(oObj:creturn,";")
      cStatus := ""
      cData   := ""
      if len(aParamWS)!=0
         cStatus  := aParamWS[1]
         cData   := aParamWS[2]
      endif
      // -- verifica qual o status da consulta
      CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+" Status :"+cStatus)
      Do Case
         Case val(cStatus) < 0
            // -- envia workflow com erro
            cMsg     := aParamWS[3]
            CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+" Falha "+cmsg)
            wfError()
            CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+replicate("/\",80)) 
         Case val(cStatus) == 0
            // -- nao existe registro com os parametros informados
            cMsg := "não existe cotação dentro dos parâmetros informados"
            CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+" "+cMsg)
         Case val(cStatus) > 0
            // -- gera arquivo xml e envia para importador xml
            for _nX := 3 to len(aParamWS)
               cMsg     += aParamWS[_nX]
            next _nX
            //_cXml     := EncodeUTF8(cMsg)  // machado retornado ao padrão em 13/07/19 ver maxStringSize em appserver.ini
            //_cXml     := DecodeUTF8(cMsg, "cp1252")
            //_cXml := StrIConv( cMsg, "UTF-8","CP1252" )
            _cXml     := cMsg
            _cTempo   := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2)
            _sArq := PATH_XML + "cotacao_"+dtos(date())+"_" + _cTempo +".xml"
            _xTime := Time()
            _xDate := Date()
            u_FA103WS(_cXml,lAuto)
      EndCase
   else
      cMsg := "Houve erro na conexão com o servidor APOIO"
      CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+" erro de conexao APOIO") 
      wfError()
      CONOUT("[APOIO FA102WS]"+padl(procline(),4,'0')+replicate("/\",80)) 
   endif
   // -- restaura os arquivos temporarios.
   IF Valtype(aParam) == "A"
      RpcClearEnv()
   endif
   RestArea(aTRB)
Return Nil
