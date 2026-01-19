#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TBICONN.CH"
//
//------------------------------------------
// Leef - Machado - 09/10/21
// Rest para gravação da STL
//------------------------------------------
//************************************************
WSRESTFUL gravastl DESCRIPTION "Gravação da STL"
   WSDATA count         AS INTEGER
   WSDATA startIndex    AS INTEGER
   WSMETHOD POST DESCRIPTION "Gravação da STL" WSSYNTAX "/gravastl"
END WSRESTFUL
//************************************************
WSMETHOD POST WSSERVICE gravastl
   Local lRet        := .F.  // Recebe o Retorno
   Local cJson       := ''
   Local oObjItens   := NIL
   Local oObjCabec   := NIL
   Local oObjRet     := Nil
   Private cErroM120 := ''
   CONOUT("2124 "+REPLICATE("=",80))
   RpcClearEnv()
   RPCSetType(3)
 	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "010100" FUNNAME "GRAVASTL" TABLES "STL" MODULO "MNT"
	conout("##GRAVA STL - REST - POST ## INICIADO")
   //
   dbselectarea("STL")
   oObjRet          := JsonObject():New()
   oOBjRet['result']:= JSonObject():New()
   Self:SetContentType("application/json")
   cJson  := ::GetContent()
   oJson  := JsonObject():New()
   cError := oJson:FromJson(cJson)
   aVldJjon:={}
   IF .NOT. Empty(cError)
      conout('erro 38')
      aadd(aVldJjon , 'PROBLEMAS COM O JSON ou INEXISTENTE '  + CRLF + cError)
      oOBjRet['status']     := 'FALHOU'
      oOBjRet['result']     := aVldJjon
      Self:SetResponse(oOBjRet:ToJson())
      Self:SetStatus(400)
   else
      oObjCabec  := iif(Valtype(oJson['zofilial'])<>'U',oJson,Nil)
      if oObjCabec == Nil
         aadd(aVldJjon , "Estrutura de Json Objeto 'zofilial' não encontrado")
         conout('erro 49')
      endif
      if Len(aVldJjon)>0
         oOBjRet['status']     := 'FALHOU'
         oOBjRet['result']     := aVldJjon
         Self:SetResponse(oOBjRet:ToJson())
         Self:SetStatus(400)
         conout('erro 60')
      endif
   endif
   if Len(aVldJjon)==0
      nRetGrv:= GravaSTL(oObjCabec,@cErroM120)
      if nRetGrv>0
         oOBjRet['status'] := '_OK_'
         oOBjRet['result'] := alltrim(str(nRetGrv))
         Self:SetResponse(oOBjRet:ToJson())
         Self:SetStatus(201)
         lRet:=.T.
         conout('Gravacao Bem Sucedida')
      else
         oOBjRet['status']     := 'FALHA'
         oOBjRet['result']     := '0'
         Self:SetResponse(oOBjRet:ToJson())
         Self:SetStatus(200)
         lRet:=.T.
         conout('erro 77')
      endif
   endif
   CONOUT(REPLICATE("=",80))
   //RpcClearEnv()
   FreeObj(oJson)
   FreeObj(oOBjRet)
   FreeObj(oObjCabec)
   FreeObj(oObjItens)
Return lRet
//***************************************************
static function GravaSTL(aLinha,cErroM120)
   local nTent      :=0
   local lContinua  :=.f.
   Private filstl   := xfilial("STL")
   zofilial :=aLinha['zofilial']
   zoordem  :=aLinha['zoordem']
   zoseqrela:=aLinha['zoseqrela']
   zocodigo :=aLinha['zocodigo']
   zodtinici:=stod(aLinha['zodtinici'])
   zohoinici:=aLinha['zohoinici']
   zodtfim  :=stod(aLinha['zodtfim'])
   zohofim  :=aLinha['zohofim']
   zoplano  :=aLinha['zoplano']
   zorecno  :=aLinha['zorecno']
   dbselectarea("STL")
   dbsetorder(1) // TL_FILIAL+TL_ORDEM+TL_PLANO+TL_TAREFA+TL_TIPOREG+TL_CODIGO+TL_SEQRELA+TL_SEQTARE
   TLFILIAL :=zofilial
   TLORDEM  :=padr(zoordem  ,06)
   TLPLANO  :=padr(zoplano  ,06)
   TLTAREFA :=padr('0'      ,06)
   TLTIPOREG:='M'
   TLCODIGO :=padr(zocodigo ,15)
   TLSEQRELA:=padr(zoseqrela,03)
   TLSEQTARE:=space(3)
   // verifica seqrela para nao dar duplicidade
   dbgobottom()
   dbseek(TLFILIAL+TLORDEM+TLPLANO+TLTAREFA+TLTIPOREG+TLCODIGO+TLSEQRELA+TLSEQTARE)
   if found()
      for ntent:=1 to 200  // limita tentativas para nao entrar em loop infinito
         TLSEQRELA:=padr(alltrim(str(val(TLSEQRELA)+1,3,0)),3)
         dbseek(TLFILIAL+TLORDEM+TLPLANO+TLTAREFA+TLTIPOREG+TLCODIGO+TLSEQRELA+TLSEQTARE)
         if !found()
            lContinua:=.t.
            exit
         endif   
      next
   else
      lContinua:=.t.   
   endif      
   if lContinua
      // calcula quantidade de horas (hexadecimal)
      tlquantid:=elaptime(zohoinici+":00", zohofim+":00")
      // tranforma em decimal
      inteiro:=val(left(tlquantid,2))
      fracao :=val(substr(tlquantid,4,2))/60
      //
      dbselectarea("STJ")
      dbsetorder(1)  // filial + ordem
      dbseek(xFilial("STJ"+zoordem))
      //
      dbselectarea("STL")
      reclock("STL",.t.)
      stl->tl_filial :=zofilial
      stl->tl_ordem  :=zoordem
      stl->tl_plano  :=zoplano
      stl->tl_seqrela:=TLSEQRELA
      stl->tl_tarefa :='0'
      stl->tl_tiporeg:='M'
      stl->tl_codigo :=zocodigo
      stl->tl_usacale:='N'   // verificar
      stl->tl_quantid:=inteiro+fracao
      stl->tl_unidade:='H'
      stl->tl_dtinici:=zodtinici
      stl->tl_hoinici:=zohoinici
      stl->tl_dtfim  :=zodtfim
      stl->tl_hofim  :=zohofim
      stl->tl_repfim :='S'  // verificar
      stl->tl_numseq :=''   // verificar
      stl->tl_garanti:='N'
      stl->tl_tipohor:='D'  // decimal
      stl->tl_zorecno:=zorecno
      msunlock()
      return STL->(R_E_C_N_O_)
   else
      conout('------->ABORTADO - TLSEQRELA JA EXISTE '+TLSEQRELA)
      cErroM120 := 'NÃO FOI POSSIVEL INCLUIR REGISTRO - SEQRELA JÁ EXISTENTE !'
      return 0
   endif   
return STL->(R_E_C_N_O_)
//******************************************************
