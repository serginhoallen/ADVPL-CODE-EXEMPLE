//{IX} ================================================================================
//{IX} 000040 = User Function CADZ02() // LOG DO CALLCENTERT
//{IX} 000047 = User Function CADZ03() // OBS DO CALLCENTERT
//{IX} 000054 = user function CADZ04  //  axCadastro para Administraores do CallCenter
//{IX} 000065 = User Function CADZ05() // PRODUTOS RELACIONADOS
//{IX} 000076 = User Function CADZ06()  // cadastro followup prodto
//{IX} 000083 = User Function CADSZK() // cadastro de concorrentes
//{IX} 000094 = User Function CADZ08() // relacionamentos entre vendedores
//{IX} 000105 = static function acessook
//{IX} 000122 = User Function CADZ07() // Tabela Anvisa
//{IX} 000130 = User Function ChkExec()    // na entrada da rotina após afterlogin
//{IX} 000133 = User Function AfterLogin()  // quando entra na rotina
//{IX} 000146 = User Function MSQUIT()     // quando fecha o protheus ou faz logoff
//{IX} 000152 = USER FUNCTION LFMOSTRA(PVAR)  // mostra saldos de produto por lote
//{IX} 000165 = USER FUNCTION LFIMP  // apresenta impostos
//{IX} 000214 = user function pilha  // mostra pilha de chamada
//{IX} 000231 = user function logccn(pusradm, pusrccn, pcota, pitem, pprod, pHist, pJust)  // log de liberações do ccn
//{IX} 000254 = User Function LGCCN // AXCADASTRO DE LOGS DO CALLCENTER
//{IX} 000261 = USER FUNCTION PRANV(pprod, pccli, pcloj, PPPK, PUFCLI, ppruni) // RETORNA O PRECO ANVISA
//{IX} 000298 = user function bconfsch(aParam)  //  obtem e marca cotações aprovadas em CCN schedule
//{IX} 000313 = user function bioconf(pnCota, pVended)  //  obtem e marca cotações aprovadas em CCN
//{IX} 000427 = user function aconfsch(aParam)  //  obtem e marca cotações aprovadas em CCN schedule
//{IX} 000442 = user function apoiocf(pnCota, pVended)  //  obtem e marca cotações aprovadas em CCN
//{IX} 000577 = static function GRVCONF(pXml, cZ7Origem)  // trata o xml de retorno
//{IX} 000694 = USER function qryucota(pcli,ploj,pprd)  // obtem o ultimo valor cotado.
//{IX} 000720 = user function lfconout(cTexto, nProc)
//{IX} 000755 = static function EnvMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
//{IX} 000910 = user function ReservaOk(cFil, cCod, cLoc)
//{IX} 000943 = USER FUNCTION VLDC6LOT
//{IX} 000971 = USER FUNCTION VLDC6PRC(N)
//{IX} ================================================================================
//****************************************************
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#Include "TBICONN.CH"
#include "fileio.ch"
#INCLUDE "apwebsrv.CH"
#INCLUDE "XMLXFUN.CH"
// MACHADO 05/05/21
User Function CADZ02() // LOG DO CALLCENTERT
   Private cCadastro := "LOG DO CALLCENTER-02/02/23"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z02",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
User Function CADZ03() // OBS DO CALLCENTERT
   Private cCadastro := "OBSERVAÇÕES DO CALLCENTER"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z03",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
user function CADZ04  //  axCadastro para Administraores do CallCenter
   Private cCadastro := "ADMINISTRADORES DO CALLCENTER"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if retcodusr()<>"000000" .and. retcodusr()<>"000427"
      msgalert("Acesso somente para Admin do Protheus", "Acesso Negado")
      return .t.
   endif
   AxCadastro("Z04",cCadastro,,,,,,,,,,,,)
return .t.
//****************************************************
User Function CADZ05() // PRODUTOS RELACIONADOS
   Private cCadastro := "PRODUTOS RELACIONADOS"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if !acessook()
      return .t.
   endif
   dbselectarea("Z05")
   AxCadastro("Z05",cCadastro,,,,,,,,,,,,)
Return
//****************************************************
User Function CADZ06()  // cadastro followup prodto
   Private cCadastro := "Follow UP produto"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z06",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
User Function CADSZK() // cadastro de concorrentes
   Private cCadastro := "Concorrentes"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if !acessook()
      return .t.
   endif
   dbselectarea("SZK")
   AxCadastro("SZK",cCadastro,,,,,,,,,,,,)
Return
//****************************************************
User Function CADZ08() // relacionamentos entre vendedores
   Private cCadastro := "Relacionamentos entre vendedores"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   if !acessook()
      return .t.
   endif
   dbselectarea("Z08")
   AxCadastro("Z08",cCadastro,,,,,,,,,,,,)
Return
//****************************************************
static function acessook
   local lRet:=.f.
   Private CodUsu :=alltrim(RetCodUsr())
   DBSELECTAREA("Z04")
   dbgotop()
   DO WHILE !EOF()
      if alltrim(z04->z04_codprt)==codusu
         lret:=.t.
         exit
      endif
      dbskip()
   enddo
   if !lRet
      msgalert("Acesso somente para Admin do Calcenter", "Acesso Negado")
   endif
return lRet
//****************************************************
User Function CADZ07() // Tabela Anvisa
   Private cCadastro := "Tabela Anvisa"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   aadd(aRotina,{"Importa","U_TBLANV",0,3})
   AxCadastro("Z07",cCadastro,".F.",".F.",aRotina,,,,,,,,,)
Return
//****************************************************
User Function ChkExec()    // na entrada da rotina após afterlogin
Return .t.                 // se .F. nao executa rotina
//****************************************************
User Function AfterLogin()  // quando entra na rotina
   //Local cId      := ParamIXB[1]  // codigo do usuario
   //Local cNome    := ParamIXB[2]  // nome do usuario
   // ***********************************************
   // informa se simfrete será executado em MT410TOK
   // solução antipática e forçada para atender necessidade do cliente. Machado 11/10/19
   // para que quando houver desdobramento de lotes em M410PVNF o sim frete só seja executado no fim da operacao
   // eh criado aqui de forma que a variavel seja visivel por qualquer modulo que o usuário acesse o protheus.
   // ***********************************************
   public exesmfrt := .t.
   Public cTeliga  := "" // Alertas do chamado 64813 - Sérgio 29/03/23
Return
//****************************************************
User Function MSQUIT()     // quando fecha o protheus ou faz logoff
   //Local lLogoff:= ParamIxb[1] //variável lógica que identifica se o P.E. está sendo executado pelo Logoff.
   //local hdlponto
   // sem codigo em 26092020 - machado
Return
//****************************************************
USER FUNCTION LFMOSTRA(PVAR)  // mostra saldos de produto por lote
   local cvar       :=varinfo("VARINFO", pvar, 0 ,.f.)
   local oDlg1
   local oSay1
   local oMGet1
   local oBtn1
   oDlg1  := MSDialog():New( 092,232,600,803,"VARINFO",,,.F.,,,,,,.T.,,,.T. )
   oSay1  := TSay():New( 004,004,{||"oSay1"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,072,008)
   oMGet1 := TMultiGet():New( 020,004,{|u| If(PCount()>0,cvar:=u,cvar)},oDlg1,272,204,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oBtn1  := TButton():New( 228,116,"OK",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
RETURN .T.
//****************************************************
USER FUNCTION LFIMP  // apresenta impostos
   local filsb1:=xfilial("SB1")
   local cTipo := Posicione("SA1",1,xFilial("SA1") + c5CodCli + c5Loja,"A1_TIPO")
   MaFisIni(c5CodCli,;                      // 01 - Codigo Cliente/Fornecedor
   c5loja,;                                 // 02 - Loja do Cliente/Fornecedor
   "C",;                                    // 03 - C:Cliente , F:Fornecedor
   "N",;                                    // 04 - Tipo da NF
   cTipo,;                                  // 05 - Tipo do Cliente/Fornecedor
   MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
   ,;                                       // 07 - Tipo de complemento
   ,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
   "SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
   "MATA461")                               // 10 - Nome da rotina que esta utilizando a funcao
   //Enquanto houver itens
   dbselectarea("SUB5")
   dbgotop()
   do While ! eof()
      //Adiciona o item nos tratamentos de impostos
      dbselectarea("SB1")
      dbsetorder(1)
      DbSeek(filsb1+sub5->ubproduto)
      cTes := MaTesInt(2,c5TpVndn,c5CodCli,c5Loja,"C",SB1->B1_COD)
      MaFisAdd( sub5->ubproduto   ,; // 01 - Codigo do Produto                    ( Obrigatorio )
      cTes           ,; // 02 - Codigo do TES                        ( Opcional )
      sub5->ubquant    ,; // 03 - Quantidade                           ( Obrigatorio )
      sub5->ubvrunit   ,; // 04 - Preco Unitario                       ( Obrigatorio )
      0                 ,; // 05 - Desconto
      ""              ,; // 06 - Numero da NF Original                ( Devolucao/Benef )
      ""                ,; // 07 - Serie da NF Original                 ( Devolucao/Benef )
      0      ,; // 08 - RecNo da NF Original no arq SD1/SD2
      0      ,; // 09 - Valor do Frete do Item               ( Opcional )
      0      ,; // 10 - Valor da Despesa do item             ( Opcional )
      0      ,; // 11 - Valor do Seguro do item              ( Opcional )
      0      ,; // 12 - Valor do Frete Autonomo              ( Opcional )
      sub5->ubvlritem   ,; // 13 - Valor da Mercadoria                  ( Obrigatorio )
      0      ,; // 14 - Valor da Embalagem                   ( Opcional )
      SB1->(RecNo())   ,; // 15 - RecNo do SB1
      0)                         // 16 - RecNo do SF4
      dbselectarea("SUB5")
      dbskip()
   EndDo
   dbselectarea("SUB5")
   dbgotop()
   oDlg1 := MSDialog():New( 092,232,322,970,"Impostos",,,.F.,,,,,,.T.,,,.T. )
   OiMP1 := MaFisRodape(1    ,oDlg1,           ,{004,008,356,100},,.T. )
   oDlg1:Activate(,,,.T.)
   MaFisEnd()
RETURN .T.
//****************************************************
user function pilha  // mostra pilha de chamada
   local cpilha:=""
   local crlf  :=chr(13)+chr(10)
   local npilha:=0
   local cname :=""
   local nlin  :=0
   for npilha:=1 to 50
      cname:=procname(npilha)
      nlin :=procline(npilha)
      if empty(cname)
         exit
      endif
      cpilha:=cpilha+cname+" "+str(nlin,6,0)+crlf
   next
   msgalert(cpilha, "Pilha de chamada")
return .t.
//****************************************************
user function logccn(pusradm, pusrccn, pcota, pitem, pprod, pHist, pJust)  // log de liberações do ccn
   local lgarea :=getarea()
   local filz10:=xFilial("Z10")
   LOCAL nomeadm:=posicione("SA3",7,xfilial("SA3")+pusradm, "A3_NREDUZ") // CODUSR
   LOCAL nomeven:=posicione("SA3",1,xfilial("SA3")+pusrccn, "A3_NREDUZ") // COD
   dbselectarea("Z10")
   reclock("Z10",.t.)
   z10->z10_filial:= filz10
   z10->z10_data  := date()
   z10->z10_hora  := time()
   z10->z10_usulog:= nomeven
   z10->z10_usuadm:= nomeadm
   z10->z10_docum := pcota
   z10->z10_item  := pitem
   z10->z10_produt:= pprod
   z10->z10_evento:= phist
   if fieldpos("Z10_JUSTIF") > 0  //Grava apenas se campo existir
      Z10->Z10_JUSTIF:= pJust
   Endif
   msunlock()
   restarea(lgarea)
return
//****************************************************
User Function LGCCN // AXCADASTRO DE LOGS DO CALLCENTER
   Private cCadastro := "LOG DE LIBERAÇÃO DO CALLCENTER NOVO"
   PRIVATE aRotina   := {}
   PRIVATE aTarefa   := {}
   AxCadastro("Z10",cCadastro,".F.",".F.",,,,,,,,,,)
Return
//****************************************************
USER FUNCTION PRANV(pprod, pccli, pcloj, PPPK, PUFCLI, ppruni) // RETORNA O PRECO ANVISA
   // leef - machado - 29/12/20 - chamado 51174
   // qdo informado ppruni retorno .t. ou .f. (logico) e mostra aviso
   // qdo nao informado ppruni retorno o preco anvisa (numerico)
   // valid em Z8_PRCUNIT = U_PRANV(acolsit[oGridIt:oBrowse:nAt][4],m->z7_cliente,m->z7_loja, m->z7_tpclien, m->z7_ufcli,M->Z8_PRCUNIT)
   // valid em C6_PRCVEN  = U_PRANV(acols[oGridIt:oBrowse:nAt][4],m->z7_cliente,m->z7_loja, m->z7_tpclien, m->z7_ufcli,M->Z8_PRCUNIT)
   local nbPrAnv :=999999
   local areaxx  :=getarea()
   local areab1  :=SB1->(getarea())
   local areaa1  :=SA1->(getarea())
   local xret
   default ppruni:=0
   //
   // posiciona no cliente
   IF PPPK=="P"  // PROPECT
      ACLILOJ:=U_PPKTOCLI(PUFCLI)
      PCCLI:=ACLILOJ[1]
      PCLOJ:=ACLILOJ[2]
   ENDIF
   nbpranv   := u_anvisa(pProd,pCCli,pCLoj )
   //
   restarea(areab1)
   restarea(areaa1)
   restarea(areaxx)
   xRet:=nbPrAnv
   if ppruni>0
      if round(ppruni,4)>round(nbpranv,4)
         msgALERT('Preço máximo ANVISA :'+transform(nbpranv,"@E 999,999.9999"), "Produto : "+pprod)
         xret:=.f.
      else
         xret:=.t.
      endif
   else
      xret := .t.
   endif
return xRet
//******************************************************************
user function bconfsch(aParam)  //  obtem e marca cotações aprovadas em CCN schedule
   local   cLock    := 'BIOCONF'
   u_lfconout("BIOCONF JOB para "+aParam[1]+aParam[2])
   cLock    := 'BIOCONF'+aParam[1]+aParam[2]
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23
      u_lfconout("BIOCONF ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
      return .t.
   endif
   RPCSetType(3)
   PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] MODULO 'TMK' TABLES 'SUA,SUB,SZ7'
   u_lfconout("BIOCONF iniciado para "+aParam[1]+aParam[2])
   u_bioconf()
   UnLockByName(cLock, .F., .F.)// machado 16/07/23
return
//******************************************************************
user function bioconf(pnCota, pVended)  //  obtem e marca cotações aprovadas em CCN
   // Leef - Machado - 17/03/21
   // chamado 53222 - obtem e marca cotações aprovadas em CCN
   //--------------------------------------------------------
   Local   aParamWS := {}
   Local   nStatus  := 0
   Local   nX       := 0
   Local   cXml     := ""
   Local   UltAtu   := "18/03/202115:00:00"
   Local   Partida  := ""
   Local   OldFmt
   Private cDtDe
   Private cDtAte
   Private cHRDe
   Private cHRAte
   Private cMsg     := ""
   Private oXml     := Nil
   Private oObj     := Nil
   Private filsua   :=""
   Private filsub   :=""
   Private filsz7   :=""
   Private lJob     := UPPER(ALLTRIM(PROCNAME(1)))=='U_BCONFSCH'  // Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu (.F.)
   Private erros    :=0
   //------------------------------
   OldFmt := Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   filsua := xfilial("SUA")
   filsub := xfilial("SUB")
   filsz7 := xfilial("SZ7")
   Partida:= dtoc(date())+time()
   cCodCot:= pnCota
   //------------------------------
   //u_lfconout(,2)  // liga log de processo para download de confirmacoes
   //u_lfconout("INICIO DA ATUALIZACAO CCN COM COTACOES APROVADAS BIONEXO")
   if lJob
      u_lfconout("PROCESSAMENTO POR SCHEDULE")
      //Verifica ultima atualização
      ultatu:=getmv("LF_BIOCONF")             // 18/03/202115:00:00
      cDtDe    := substr(ultatu,01,10)        // 123456789012345678
      cHRDe    := substr(ultatu,11,08)        //           12345678
      //-------------------------------------------------
      // proteção antitravamento - machado - 05/01/23
      if ctod(cDtDe)<date()
         cDtDe:=dtoc(date())
         PUTMV( "LF_BIOCONF", Partida )  // forca atualização do parametro.
      endif
      //-------------------------------------------------
   else
      u_lfconout("EXECUTADO POR USUARIO "+retcodusr()+"-"+UsrRetName(retcodusr())+" Cotacao: "+cCodCot+" Vendedor "+pVended)
      cDtDe    := dtoc(date())
      cHRDe    := "00:00:00"
   endif
   cDtAte   := dtoc(date())
   cHRAte   := "23:59:59"
   if empty(cDtDe)
      u_lfconout("Data de Inicio inválida - Processo interrompido")
      return
   ENDIF
   u_lfconout("De : "+cDtDe+cHRDe+" Ate "+cDtAte+cHRAte+" Cotacao : *")//+if(cCodCot!=NIL,cCodCot,""))
   //------------------------------
   oObj  := WSBionexoBeanService():New()
   dbselectarea("SZ9")
   DbSetOrder(2)
   DBSEEK(XFILIAL("SZ9")+"B")  // MACHADO - LEEF - 13/05/21
   oObj:clogin     := EncodeUTF8(alltrim(SZ9->Z9_USUARIO))
   oObj:cpassword  := EncodeUTF8(alltrim(SZ9->Z9_SENHA))
   oObj:coperation := EncodeUTF8("WJG")
   if lJob
      oObj:cparameters:= EncodeUTF8("LAYOUT=WJ;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)
      u_lfconout("LAYOUT=WJ;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)
   else
      if cCodCot != Nil
         oObj:cparameters += EncodeUTF8("ID=" + alltrim(cCodCot))
         u_lfconout("ID=" + cCodCot)
      endIf
   endif
   if oObj:request()
      IF TYPE("oObj:creturn:text")<>"U"
         aParamWS := strTokArr(oObj:creturn:text,";")
         nStatus  := val(aParamWS[1])
      ELSE
         nStatus:=-666
      endif    
      if nStatus< 0
         if nStatus==-666
            U_LFCONOUT("Retorno Invalido para cotacao "+cCodCot)
            conout(varinfo('bioconf', oObj))
            if !isblind()
               alert("Retorno Invalido para cotacao "+cCodCot)
            endif
         else
            cMsg     := aParamWS[3]
            u_lfconout("ERRO : "+cMsg)
         endif   
      elseif nStatus== 0
         cMsg := "não existe cotação dentro dos parâmetros informados"
         u_lfconout("ERRO : "+cMsg)
      elseif nStatus > 0
         // -- gera arquivo xml e envia para importador xml
         for nX :=3 to len(aParamWS)
            cMsg     += aParamWS[nX]
         next // nX
         cXml     := ENCODEUTF8(cMsg,"cp1252")
         //cXml := ENCODEUTF8(cMsg,"iso8859-1")
         GRVCONF(cXml,'B')
         if lJob
            PUTMV( "LF_BIOCONF", Partida )
         else
            if erros>0
               cMsg:="Foram ignoradas "+str(erros,4,0)+" confirmações inválidas."
               if isblind()
                  u_lfconout("ERRO : "+cMsg)
               else
                  alert(cMsg)
               endif
            endif
         endif
      endif
   else
      cMsg := "Houve erro na conexão com o servidor Bionexo"
      u_lfconout("ERRO : "+cMsg)
   endif
   oObj:Reset()
   //u_lfconout("FIM DA ATUALIZACAO CCN COM COTACOES APROVADAS PELO BIONEXO")
   Set(_SET_DATEFORMAT, OldFmt)
return
//******************************************************************
user function aconfsch(aParam)  //  obtem e marca cotações aprovadas em CCN schedule
   local   cLock    := 'APOIOCNF'
   u_lfconout("APOIOCNF JOB para "+aParam[1]+aParam[2])
   cLock    := 'APOIOCNF'+aParam[1]+aParam[2]
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23
      u_lfconout("APOIOCNF ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
      return .t.
   endif
   RPCSetType(3)
   PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] MODULO 'TMK' TABLES 'SUA,SUB,SZ7'
   u_lfconout("APOIOCNF iniciado para "+aParam[1]+aParam[2])
   u_apoiocf()
   UnLockByName(cLock, .F., .F.)// machado 16/07/23
return
//******************************************************************
user function apoiocf(pnCota, pVended)  //  obtem e marca cotações aprovadas em CCN
   // Leef - Machado - 17/05/2022
   // chamado 57165 - obtem e marca cotações aprovadas em CCN
   //--------------------------------------------------------
   Local   aParamWS := {}
   Local   nStatus  := 0
   Local   nX       := 0
   Local   cXml     := ""
   Local   UltAtu   := "18/03/202115:00:00"
   Local   Partida  := ""
   local   cAgora   :=dtos(date())+time()
   local   cDtHrAte :=""
   Local   OldFmt
   Private cDtDe
   Private cDtAte
   Private cHRDe
   Private cHRAte
   Private cMsg     := ""
   Private oXml     := Nil
   Private oObj     := Nil
   Private filsua   :=""
   Private filsub   :=""
   Private filsz7   :=""
   Private lJob     := UPPER(ALLTRIM(PROCNAME(1)))=='U_ACONFSCH'  // Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu (.F.)
   Private erros    :=0
   //------------------------------
   OldFmt := Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   filsua := xfilial("SUA")
   filsub := xfilial("SUB")
   filsz7 := xfilial("SZ7")
   Partida:= dtoc(date())+time()
   cCodCot:= pnCota
   //------------------------------
   //u_lfconout(,2)  // inicia log para download de confirmações
   //u_lfconout("INICIO DA ATUALIZACAO CCN COM COTACOES APROVADAS APOIO")
   if lJob
      //u_lfconout("PROCESSAMENTO POR SCHEDULE")
      //Verifica ultima atualização
      ultatu:=getmv("LF_APOIOCF")             // 18/03/202115:00:00
      cDtDe    := substr(ultatu,01,10)        // 123456789012345678
      cHRDe    := substr(ultatu,11,08)        //           12345678
      dDtAte   := ctod(substr(ultatu,01,10))
      cHRAte   := IncTime(cHrDe,0,15,0)
      if val(left(cHrAte,2))>24
         dDtAte:=dDtAte+1
         cHrAte:=DecTime(cHrAte,24,0,0)
      endif
      cDtAte :=dtoc(dDtAte)
      cDtHrAte:=dtos(dDtAte)+cHrAte
      Partida:=cDtAte+cHrAte
   else
      //u_lfconout("EXECUTADO POR USUARIO "+retcodusr()+"-"+UsrRetName(retcodusr())+" Cotacao: "+cCodCot+" Vendedor "+pVended)
      cDtDe    := dtoc(date())
      cHRDe    := "00:00:00"
      cDtAte   := dtoc(date())
      cHRAte   := "23:59:59"
   endif
   if empty(cDtDe)
      u_lfconout("Data de Inicio inválida - Processo interrompido")
      //u_lfconout(,0) // desliga log de processo
      return
   ENDIF
   oObj  := WSApoioBeanService():New()
   do while cDtHrAte<=cAgora
      //u_lfconout("De : "+cDtDe+cHRDe+" Ate "+cDtAte+cHRAte+" Cotacao: *")
      //------------------------------
      dbselectarea("SZ9")
      DbSetOrder(2)
      DBSEEK(XFILIAL("SZ9")+"A")
      oObj:clogin     := EncodeUTF8(alltrim(SZ9->Z9_USUARIO))
      oObj:cpassword  := EncodeUTF8(alltrim(SZ9->Z9_SENHA))
      oObj:coperation := EncodeUTF8("WJG")
      oObj:cparameters:= EncodeUTF8("LAYOUT=WSF06;DT_BEGIN="+ cDtDe +" "+ cHRDe +";DT_END=" + cDtAte + " "+ cHRAte)
      if !lJob
         if cCodCot != Nil
            oObj:cparameters := EncodeUTF8("LAYOUT=WSF06;ID=" + alltrim(cCodCot))
         endIf
      endif
      if oObj:request()
         aParamWS := strTokArr(oObj:creturn,";")
         nStatus  := val(aParamWS[1])
         if nStatus< 0
            cMsg     := aParamWS[3]
            u_lfconout("ERRO : "+cMsg)
         elseif nStatus== 0
            cMsg := "não existe cotação dentro dos parâmetros informados"
            u_lfconout("ERRO : "+cMsg)
         elseif nStatus > 0
            // -- gera arquivo xml e envia para importador xml
            cMsg:=""
            for nX :=3 to len(aParamWS)
               cMsg     += aParamWS[nX]
            next // nX
            cXml     := ENCODEUTF8(cMsg,"cp1252")
            GRVCONF(cXml,'A')
            if erros>0
               cMsg:="Foram ignoradas "+str(erros,4,0)+" confirmações inválidas."
               if isblind()
                  u_lfconout("ERRO : "+cMsg)
               else
                  alert(cMsg)
               endif
            endif
         endif
         if lJob
            PUTMV( "LF_APOIOCF", Partida )
         endif
      else
         cMsg := "Houve erro na conexão com o servidor APOIO"
         u_lfconout("ERRO : "+cMsg)
      endif
      oObj:Reset()
      if lJob
         //pega o proximo inicio
         ultatu:=getmv("LF_APOIOCF")             // 18/03/202115:00:00
         cDtDe    := substr(ultatu,01,10)        // 123456789012345678
         cHRDe    := substr(ultatu,11,08)        //           12345678
         dDtAte   := ctod(substr(ultatu,01,10))
         cHRAte   := IncTime(cHrDe,0,15,0)
         if val(left(cHrAte,2))>24
            dDtAte:=dDtAte+1
            cHrAte:=DecTime(cHrAte,24,0,0)
         endif
         cDtAte  :=dtoc(dDtAte)
         cDtHrAte:=dtos(dDtAte)+cHrAte
         Partida :=cDtAte+cHrAte
      else
         exit
      endif
   enddo
   //u_lfconout("FIM DA ATUALIZACAO CCN COM COTACOES APROVADAS PELO APOIO")
   //u_lfconout(,0) // desliga log de processo
   Set(_SET_DATEFORMAT, OldFmt)
return
//******************************************************************
static function GRVCONF(pXml, cZ7Origem)  // trata o xml de retorno
   local oXml
   local aConf     := {}
   Local nCot      := 0
   Local nIte      := 0
   Local aItApv    := {}
   local UABIOCONF := ""
   local cubprdcli :=""
   local cubcotcli :=""
   local nTamPdCli :=0
   local cObsCota  := ""
   local cNewObs   := ""
   local cError    := ""
   Local cWarning  := ""
   Local Cont      := 0
   Private oCabConf
   default cZ7Origem:="?"
   //
   nTamCtCli :=tamsx3('UB_COTCLI')[1]
   nTamPdCli :=tamsx3('UB_PRDCLI')[1]
   //
   if valtype(pXml)=="O"
      oXml := pXml
   else
      oXml := XmlParser(pXML, "_", @cError, @cWarning )
   endif
   //
   aConf := oXml:_Confirmados:_Confirmado
   If (valType(aConf) == "O")
      aConf := {oXml:_Confirmados:_Confirmado}
   EndIf
   cont:=0
   //u_lfconout(str(len(aConf),6,0)+" Confirmacoes Baixadas Origem : "+cZ7Origem)
   For nCot:= 1 to len(aConf)
      cubcotcli:=""
      cNewObs  :=""
      oCabConf := aConf[nCot]:_Cabecalho
      cubcotcli:= PADR(oCabConf:_ID_PDC:TEXT,nTamCtCli)
      //----------------
      dbselectarea('SUA')
      DbOrderNickName('CODBION')  // codbion
      dbSeek(filsua + cubcotcli)
      if !found()
         u_lfconout(cZ7Origem+" "+cubcotcli+" cotação nao está no CCN - loop")
         loop
      endif
      //u_lfconout(cZ7Origem+" Processando Cotacao : "+cubcotcli)
      if Type("oCabConf:_Observacao")<>"U"
         cNewObs:= oCabConf:_Observacao:TEXT
      endif
      cObsCota:= alltrim(MSMM(SUA->UA_CODOBS))
      //-----------------
      xxx:=aConf[nCot]:_Itens_Confirmados
      yyy:=type("xxx:_Item_Confirmado")
      if !(yyy$"CAO")
         u_lfconout(cZ7Origem+" "+cubcotcli+" "+str(nCot,6,0)+" Falta Item_Confirmado - loop")
         erros:=erros+1
         loop
      endif
      aItApv  := aConf[nCot]:_Itens_Confirmados:_Item_Confirmado
      If (valType(aItApv) == "O")
         aItApv := {aConf[nCot]:_Itens_Confirmados:_Item_Confirmado}
      EndIf
      UABIOCONF:=""
      if len(aItApv)==0
         u_lfconout(" aItApv tamanho ZERO")
      endif
      For nIte:= 1 to len(aItApv)
         //   cSeqIt := padr(aItApv[nIte]:_Sequencia:TEXT, nTamSeqBio)
         //   dbselectarea("SUB")
         //   DbOrderNickName('CODBIO')  // UB_codbio+UB_seqbio
         //   dbseek(filsub+cZ7Cod+cSeqIt)
         //---------------------------------------------
         //18/05/2022
         cubprdcli:=padr(aItApv[nIte]:_Codigo_Produto:TEXT, nTamPdCli)
         dbselectarea("SUB")
         DbOrderNickName('COTCLI')    // UB_FILIAL+UB_COTCLI+UB_PRDCLI = numcto bionexo + codprd bionexo
         Dbseek(filsub+cubcotcli+cubprdcli)
         if found()
            if empty(SUB->UB_BIOCONF)  // evita tratamento duplo.
               reclock("SUB",.F.)
               SUB->UB_BIOCONF:=dtos(date())+time()
               SUB->UB_STATINT:='004'
               msunlock()
               //u_lfconout(cZ7Origem+" "+cubcotcli+" PrdCli "+cubprdcli+" Confirmado na SUB")
               if empty(SUB->UB_NUMPV) // se ja tem pedido nao atualiza SUA posteriormente
                  UABIOCONF:=dtos(date())+time()
               ENDIF
               cont:=cont+1
            endif
         else
            u_lfconout(cZ7Origem+" "+cubcotcli+" PrdCli "+cubprdcli+" Nao encontrado na SUB.")
         endif
      next // nIte
      if !empty(UABIOCONF)
         uacodobs:=""
         if !empty(cNewObs)
            cObsCota:=alltrim(cObsCota)+" "+alltrim(cNewObs)
            uacodobs:=MSMM(SUA->UA_CODOBS,35,,cObsCota,1,,,"SUA","UA_CODOBS")
         endif
         dbselectarea("SUA")
         reclock("SUA",.f.)
         sua->ua_BIOCONF:=UABIOCONF
         if !empty(uacodobs)
            sua->ua_codobs:=uacodobs
            IF SUA->UA_STATINT<'004'
               SUA->UA_STATINT:='004'
            ENDIF
         ENDIF
         msunlock()
         //u_lfconout(cZ7Origem+" "+cubcotcli+" Confirmada da SUA")
      endif
   Next // nCot
   u_lfconout(str(cont,6,0)+" Itens Liberados.")
   //u_lfconout()
return
//******************************************************************
USER function qryucota(pcli,ploj,pprd)  // obtem o ultimo valor cotado.
   // chamado em gatilho do Z8_PROD
   local qucarea:=getarea()
   local cQuery :=""
   local ENTER  :=chr(13)+chr(10)
   local cRet   :=""
   local filsub :=xfilial("SUB")
   cQuery:=""
   cQuery+="SELECT TOP 1 UB_PRODUTO, UB_VRUNIT, CASE UB_NUMPV WHEN '' THEN 'NAO' ELSE 'SIM' END AS FATUR, UA_EMISSAO"+ENTER
   cQuery+=" FROM "+RetSqlName("SUB")+" UB"+ENTER
   cQuery+=" INNER JOIN "+RetSqlName("SUA")+" UA ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_=' ' AND UA_CLIENTE='"+pCli+"' AND UA_LOJA='"+pLoj+"')"+ENTER
   cQuery+=" WHERE UB_FILIAL='"+filSUB+"' AND UB_PRODUTO='"+pPrd+"' AND UB.D_E_L_E_T_=' '"+ENTER
   cQuery+=" ORDER BY UA_EMISSAO DESC"+ENTER
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSUB",.T.,.T.)
   dbgotop()
   //CRET:=FILSUB+'/'+PPRD+'/'+PCLI+'/'+pLoj
   if !eof()
      cRet:=dtoc(stod(xsub->ua_emissao))+" "+xsub->fatur+" R$ "+transform(xsub->ub_vrunit,"@E 9999,999.9999")
      // 1234567890123456789012345678901
      // 88/88/8888 SIM R$ 9999,999.9999
   endif
   dbclosearea()
   restarea(qucarea)
return cRet
//******************************************************************
user function lfconout(cTexto, nProc)
   // conout padrao leef
   // o segundo parametro inicia um lote de processamento.
   // deve ser informado no inicio da rotina que se quer monitorar
   local choje   :=dtoc(date())
   local cagora  :=left(time(),5)
   local crotina :=procname(1)
   local clinha  :=padl(procline(1),5,'0')
   local cstring :=""
   default cTexto:=""
   Static nIdProc
   if nIdProc==NIL
      nIdProc:=0
   endif
   if nProc<>NIL
      if nIdProc<>nProc
         nIdProc:=nProc
      endif
   endif
   if     nIdProc==1  // download cotações bio/apoio
      cString:="[dw_cot]"
   elseif nIdproc==2  // download confirmacoes bio/apoio
      cString:="[dw_cnf]"
   elseif nIdproc==3  // upload respostas bio/apoio
      cString:="[up_rsp]"
   endif
   cstring:=cstring+"["+crotina+"]["+clinha+" "+choje+" "+cagora+"] "
   if empty(cTexto)
      cstring:=cstring+replicate("-",40)
   else
      cstring:=cstring+cTexto
   endif
   conout(cString)
return
//******************************************************************
user function EnvMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
   // Parametros: remetente, destinatario, copia, copiaoculta, assunto, corpo, anexo
   Local lRet   := .f.
   local p3sv   := ALLTRIM(GetMv("MV_RELSERV"))
   local p1ct   := ALLTRIM(GetMv("MV_RELACNT"))
   local p2ps   := ALLTRIM(GetMv("MV_RELPSW"))
   local lstfrom:= ""
   local lstdest:= ""
   local lstccop:= ""
   local lstccoc:= ""
   local cAnexo := ""
   local lst_i  := 0
   local ap8at  := {}
   local p8     := 0
   Default p5cc := ""
   Default p5bc := ""
   Default p8at := ""
   //
   // --------------------------------------------
   if ":"$p3sv
      p3sv:=left(p3sv,at(":", p3sv)-1)  // nao pode ter porta no nome do server.
   endif
   //---------------------------------------------
   //remetente/FROM
   if valtype(p4rm)=="A"
      if len(p4rm)>0
         lstfrom:=p4rm[1]
         for lst_i:=2 to len(p4rm)
            lstfrom:=lstfrom+";"+p4rm[lst_i]
         next
      endif
   else
      lstfrom:=p4rm
   endif
   //destinatario/TO
   if valtype(p5ds)=="A"
      if len(p5ds)>0
         lstdest:=p5ds[1]
         for lst_i:=2 to len(p5ds)
            lstdest:=lstdest+";"+p5ds[lst_i]
         next
      endif
   else
      lstdest:=p5ds
   endif
   //copia/CC
   if valtype(p5cc)=="A"
      if len(p5cc)>0
         lstccop:=p5cc[1]
         for lst_i:=2 to len(p5cc)
            lstccop:=lstccop+";"+p5cc[lst_i]
         next
      endif
   else
      lstccop:=p5cc
   endif
   //copia oculta/CCo
   if valtype(p5bc)=="A"
      if len(p5bc)>0
         lstccoc:=p5bc[1]
         for lst_i:=2 to len(p5bc)
            lstccoc:=lstccoc+";"+p5bc[lst_i]
         next
      endif
   else
      lstccoc:=p5bc
   endif
   //anexo
   if !existdir("\ANEXOS")
      makedir("\ANEXOS")
   endif
   if valtype(p8at)=="A"
      ap8at:=p8at
   else
      if !empty(p8at)
         aadd(ap8at,p8at)
      endif
   endif
   if len(ap8at)>0
      for p8:=1 to len(ap8at)
         cAnexo:=alltrim(ap8at[p8])
         CpyT2S(cAnexo,"\ANEXOS\" , .T. )
         ap8at[p8]:="\ANEXOS\"+alltrim(substr(ap8at[p8], rat("\", ap8at[p8])+1,50))
      next
   endif
   //u_lfconout("Envio de Email pelo EnvMail(TCAD.PRW)")
   oServer:=tMailManager():New()
   oServer:SetUseTLS( .T. )
   oServer:SetUseSSL( .F. )
   xRet    := oServer:Init( "", p3sv, p1ct, p2ps,0,587 )
   if xRet != 0
      cMsg := "v.100321-Falha na inicializacao do servidor SMTP : " + oServer:GetErrorString( xRet )
      IF !ISBLIND()
         alert( cMsg )
      ENDIF   
      return
   endif
   xRet := oServer:SetSMTPTimeout( 60 )
   if xRet != 0
      cMsg := "v.100321-Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
      //u_lfconout( cMsg )
   endif
   xRet := oServer:SMTPConnect()
   if xRet <> 0
      cMsg := "v.100321-Falha ao conectar no Servidor SMTP: " + oServer:GetErrorString( xRet )
      //u_lfconout( cMsg )
      return
   endif
   xRet := oServer:SmtpAuth( p1ct, p2ps )
   if xRet <> 0
      cMsg := "v.100321-Falha ao autenticar no servidor SMTP : " + oServer:GetErrorString( xRet )
      //u_lfconout( cMsg )
      oServer:SMTPDisconnect()
      return
   endif
   //
   oMessage := TMailMessage():New()
   oMessage:Clear()
   oMessage:cDate    := cValToChar( Date() )
   oMessage:cFrom    := lstfrom
   oMessage:cTo      := lstdest
   oMessage:cCC      := lstccop
   oMessage:cBCC     := lstccoc
   oMessage:cSubject := p6ti
   oMessage:cBody    := p7cp
   if len(ap8at)>0
      for p8:=1 to len(ap8at)
         cAnexo:=ap8at[p8]
         xRet := oMessage:AttachFile( cAnexo )
         if xRet < 0
            cMsg := "v.100321-Falha ao anexar arquivo :" + cAnexo
            //u_lfconout( cMsg )
            oServer:SMTPDisconnect()
            return
         endif
      next
   endif
   xRet :=oMessage:Send( oServer )
   if xRet <> 0
      cMsg := "v.100321-Falha ao enviar a mensagem : " + oServer:GetErrorString( xRet )
      //u_lfconout( cMsg )
   else
      IF !ISBLIND()
         msginfo(lstdest, "Email Enviado !")
      ENDIF   
      lRet:= .T.
   endif
   if !empty(cAnexo)
      if file(cAnexo)
         ferase(cAnexo)
      endif
   endif
   xRet := oServer:SMTPDisconnect()
   if xRet <> 0
      cMsg := "v.100321-Falha ao disconectar do servidor SMTP: " + oServer:GetErrorString( xRet )
      //u_lfconout( cMsg )
   endif
Return lRet
//****************************************************
user function ReservaOk(cFil, cCod, cLoc)
   local aArea   := getarea()
   local cqry    := ""
   cQry:="SELECT C0_FILIAL, C0_PRODUTO, C0_LOCAL, B2_RESERVA, SUM(C0_QUANT) AS C0QUANT, SUM(C9_QTDRESE) AS C9QTDRESE"
   cQry+=" FROM SC0010 C0 "
   cQry+=" INNER JOIN SC9010 C9 ON (C0_FILIAL=C9_FILIAL AND C0_NUM=C9_RESERVA "
   cQry+="    AND C0_PRODUTO=C9_PRODUTO AND C9.D_E_L_E_T_<>'*' AND C0_LOCAL=C9_LOCAL"
   cQry+="    AND C9_NFISCAL='' AND C9_BLEST='' AND C9_BLCRED='')"
   cQry+=" INNER JOIN SB2010 B2 ON (C0_FILIAL=B2_FILIAL AND C0_PRODUTO=B2_COD"
   cQry+="    AND B2.D_E_L_E_T_<>'*' AND C0_LOCAL=B2_LOCAL)"
   cQry+=" WHERE C0.D_E_L_E_T_<>'*'"
   cQry+=" AND C0_LOCAL='01'"
   cQry+=" AND C0_FILIAL='"+cFil+"'"
   cQry+=" AND C0_PRODUTO='"+cCod+"'"
   cQry+=" GROUP BY C0_FILIAL, C0_PRODUTO, C0_LOCAL, B2_RESERVA"
   tcquery cQry new alias "XSC0"
   dbgotop()
   if xsc0->c0quant+xsc0->c9qtdrese<>xsc0->b2_reserva
      dbselectarea("SB2")
      dbsetorder(1)
      dbseek(cFil+cCod+cLoc)
      if found()
         RECLOCK( "SB2", .f. )
         sb2->b2_reserva:=xsc0->c0quant+xsc0->c9qtdrese
         msunlock()
         alert("SB2_RESERVA ajustada")
      endif
   endif
   DBSELECTAREA( "XSC0" )
   dbclosearea()
   restarea(aArea)
return .t.
//****************************************************
USER FUNCTION VLDC6LOT
   // MACHADO - LEEF - 22/05/23
   // valid padrao do C6_LOTCTL
   // ACUSA FALHA DE INEXISTENCIA DO BREFRESH E CAI SISTEMA
   local lRet:=.t.
   ///*
   //EVITA O ERRO
   //variable does not exist BREFRESH on MAFISREF(MATXFIS.PRX) 15/08/2022 10:09:56 line : 2707
   //[build: 7.00.210324P-20221215]
   //[appversion: 20.3.1.2]
   //[environment: MEDILAR]
   //[thread: 6516]
   //[dbthread: 11080]
   //[dbversion: 22.1.1.1]
   //[dbapibuild: 20220303-20221111]
   //[dbarch: 64]
   //[dbso: WINDOWS]
   //[rpodb: top]
   //[localfiles: CTREE]
   //[remark: Emp :01/0105 Logged :nfernandes                SIGAFAT  Obj :MATA410 - Pedidos de Venda]
   //[threadtype: RmtSockThread]
   //Called from MATESINT(MATA089.PRW) 27/05/2022 18:41:04 line : 1181
   //Called from A410LOTCTL(MATV410A.PRW) 26/08/2022 09:13:38 line : 4546
   //*/
   bRefresh:={||}
   lRet:=A410LotCTL()
RETURN lRet
//****************************************************
USER FUNCTION VLDC6PRC(N)
   Local lRet:=.f.
   // MACHADO - LEEF - 22/05/23
   // valid padrao do C6_PRCVEN
   // ACUSA FALHA DE INEXISTENCIA DO BREFRESH E CAI SISTEMA
   // NA EXECUCAO DO MTA410TROP(n)
   // A410QtdGra() .And. A410MultT() .And. A410Zera() .And. MTA410TROP(n)
   lRet:=A410QtdGra()
   if lRet
      lRet:=A410MultT()
   endif
   if lRet
      lRet:=A410Zera()
   endif
   if lRet
      ///*
      //EVITA O ERRO
      //variable does not exist BREFRESH on MAFISREF(MATXFIS.PRX) 15/08/2022 10:09:56 line : 2707
      //[build: 7.00.210324P-20221215]
      //[appversion: 20.3.1.2]
      //[environment: leef1]
      //[thread: 11808]
      //[dbthread: 9716]
      //[dbversion: 22.1.1.1]
      //[dbapibuild: 20220303-20221111]
      //[dbarch: 64]
      //[dbso: WINDOWS]
      //[rpodb: top]
      //[localfiles: CTREE]
      //[remark: Emp :01/0101 Logged :fheck                     SIGAFAT  Obj :MATA410 - Pedidos de Venda]
      //[threadtype: RmtSockThread]
      //Called from MATESINT(MATA089.PRW) 27/05/2022 18:41:04 line : 1181
      //Called from MTA410TROP(MATN410.PRW) 11/08/2022 14:27:20 line : 5155
      //...
      //*/
      bRefresh:={||}
      lRet:=MTA410TROP(n)
   endif
RETURN lRet
//****************************************************
