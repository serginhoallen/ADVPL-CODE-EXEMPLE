//{IX} ================================================================================
//{IX} 000031 = User Function FB102WS(aParam,cCodCot,cParamDe,cParamAte)  // 21/12/21
//{IX} 000119 = User Function retEmailW(cUsuario)
//{IX} 000134 = static function wfError()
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
//±±³Programa  ?FB102WS  ?Autor ?Alisson R. Teles            ?Data ?01/06/15  ³±?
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
User Function FB102WS(aParam,cCodCot,cParamDe,cParamAte)
   Local   aTRB  := GetArea()
   Local   aParamWS := {}
   Local   cStatus  := ""
   Local   lAuto    := .T.
   Local _nx
   Local lRequest   :=.f.
   //local cFilSZ7 := xfilial("SZ7")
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
   PATH_XML:=GETMV("FB_FDXML")
   cDtDe    := dtoc(date())
   cDtAte   := dtoc(date())
   //--------------------------------------------------
   // -- inicia objeto para web service
   oObj := WSBionexoBeanService():New()
   dbSelectArea("SZ9")
   dbSetOrder(2)
   dbSeek(xFilial("SZ9") + "B")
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
      oObj:cparameters := "LAYOUT=WG;ID=" + cCodCot
      lAuto  := .F.
   else
      oObj:cparameters:= EncodeUTF8("LAYOUT=WG;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)// + ";ISO=1"
   endIf
   //-- caso parametros de e ate sejam preenchidos
   if cParamDe != nil .and. cParamAte!= nil
      oObj:cparameters:= EncodeUTF8("LAYOUT=WG;DT_BEGIN="+ cParamDe +";DT_END=" + cParamAte)// + ";ISO=1"
   endif
   //
   //u_lfconout("PARAMETROS : "+oObj:cparameters)
   // -- requisita dados
   lRequest:=oObj:request()
   if type("oObj:creturn")<>"O"
      if !isblind()
         Alert("Retorno Invalido Bionexo. Verifique C:\temp")
      endif   
      u_lfconout("Retorno Invalido Bionexo. Verifique C:\temp")
      cTimbre:="ErrBioObj_"+dtos(date())+"_"+u_pmsonum(time())+".TXT"
      MemoWrite(cTimbre, VarInfo("oObj", oObj, , .F.))
      lRequest:=.f.
   endif
   if lRequest
      aParamWS := strTokArr(oObj:creturn:text,";")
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
            u_lfconout("Falha "+cmsg)
            if !isblind()
               msgalert(cmsg, "Falha")
            endif
            wfError()
         Case val(cStatus) == 0
            cMsg := "102/121 não existe cotação dentro dos parâmetros informados"
            u_lfconout(cmsg)
            if !isblind()
               alert(cmsg)
            endif
         Case val(cStatus) > 0
            // -- gera arquivo xml e envia para importador xml
            for _nX := 3 to len(aParamWS)
               cMsg     += aParamWS[_nX]
            next _nX
            //MEMOWRITE( "C:\TEMP\ANTESUTF8"+cFilSZ7+".TXT", cMsg )
            _cXml     := EncodeUTF8(cMsg)  // machado retornado ao padrão em 13/07/19 ver maxStringSize em appserver.ini
            //MEMOWRITE( "C:\TEMP\DEPOISUTF8"+cFilSZ7+".TXT", _cXml )
            _cTempo   := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2)
            _sArq := PATH_XML + "cotacao_"+dtos(date())+"_" + _cTempo +".xml"
            _xTime := Time()
            _xDate := Date()
            u_FB103WS(_cXml,lAuto)
      EndCase
   else
      cMsg := "Houve erro na conexão com o servidor Bionexo"
      u_lfconout(cMsg)
      if !isblind()
         alert(cmsg)
      endif
      wfError()
   endif
   // -- restaura os arquivos temporarios
   IF Valtype(aParam) == "A"
      RpcClearEnv()
   endif
   RestArea(aTRB)
Return Nil
User Function retEmailW(cUsuario)
   Local aTRB    := GetArea()
   Local cEmail  := ''
   Local aRetUser:= {}
   nOrder := 2 // pesquisar pelo nome do usuário
   PswOrder(nOrder)
   If PswSeek( cUsuario, .T. )
      aRetUser := PswRet()
   endif
   if len(aRetUser) > 0
      cEmail := aRetUser[1,14]
   endif
   RestArea(aTRB)
Return cEmail
// -- funcao para envio de worwflow quando houver erro de ws
static function wfError()
   ///*
   //Local cDescri  := "Gera email de erro de download de cotacao"
   //Local cEmail  := "" //SZ9->Z9_EMAIL solicitado pelo fabio para tirar essa funcionalidade em 20 dec 2016
   //Local cSubject := "Erro no Download de Cotação"
   //Local oProcess := Nil
   //Local oHTML    := Nil
   //
   //// -- inicia processo que ira gerar email automatico
   //oProcess := TWFProcess():New( "FB102WS", cDescri)
   //oProcess:NewTask(cDescri , "\workflow\Fontes\FB102WS.htm" )
   //
   //// -- preenche dados de email a ser enviado
   //oProcess:cSubject := cSubject
   //oHTML :=oProcess:oHTML
   //
   //oHtml:ValByName( "cTitulo",EncodeUTF8(cSubject))
   //oHtml:ValByName( "cDataDe",cDtDe + " " + cHRDe)
   //oHtml:ValByName( "cDataAte",cDtAte + " " + cHRAte)
   //oHtml:ValByName( "cDescri",EncodeUTF8(cMsg))
   //
   //// -- envia email
   //oProcess:cTo := cEmail  //Coloque aqui o destinatario do Email.
   //cID := oProcess:Start("\workflow\copia")
   //oProcess:Free()
   //*/
return nil
