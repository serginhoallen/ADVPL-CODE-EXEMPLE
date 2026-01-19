//{IX} ================================================================================
//{IX} 000020 = WSSERVICE UNIWS_COBRANCA DESCRIPTION "Serviços utilizados no Portal Protheus UNIWS "
//{IX} 000033 = WSMETHOD LIB_PED WSRECEIVE WSFILIAL, WSLOGIN, WSSENHA, WSNUMPED, WSUSUARIO, WSAUTFIN WSSEND wsStat WSSERVICE UNIWS_COBRANCA
//{IX} 000165 = WSMETHOD LIB_PED_REGRA WSRECEIVE WSFILIAL, WSLOGIN, WSSENHA, WSNUMPED, WSUSUARIO WSSEND wsStat WSSERVICE UNIWS_COBRANCA
//{IX} 000251 = Static Function validUser(cLogin, cSenha)
//{IX} ================================================================================
#INCLUDE 'TOTVS.CH'
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#include "TOPCONN.ch"
#INCLUDE "FILEIO.CH"
//-------------------------------------------------------------------------------------
// UNIWS.PRW DE 06/01/23 - ERA O QUE ESTAVA RODANDO NO 27 ANTES DA MIGRAÇÃO PARA O 33
//-------------------------------------------------------------------------------------
WSSERVICE UNIWS_COBRANCA DESCRIPTION "Serviços utilizados no Portal Protheus UNIWS "
   // Retorno
   WSDATA wsStat AS String
   // Entrada Todos OS WS utilizam essas Informacoes de Validacao
   WSDATA WSFILIAL AS String // Filial
   WSDATA WSLOGIN AS String // Login
   WSDATA WSSENHA AS String // Senha
   WSDATA WSNUMPED AS String
   WSDATA WSUSUARIO AS String
   WSDATA WSAUTFIN AS String //Autorização Financeiro N = Não faturar
   WSMETHOD LIB_PED DESCRIPTION "Realiza a liberação financeira do pedido"
   WSMETHOD LIB_PED_REGRA DESCRIPTION "Realiza a liberação de regra do pedido"
ENDWSSERVICE
//*****************************************************
WSMETHOD LIB_PED WSRECEIVE WSFILIAL, WSLOGIN, WSSENHA, WSNUMPED, WSUSUARIO, WSAUTFIN WSSEND wsStat WSSERVICE UNIWS_COBRANCA
   //##################################################
   // METODO PARA LIBERACAO DE CREDITO
   //##################################################
   // Leef - Machado - 05/03/23
   // simplificação da rotina. MaLibDoFat não funciona no 33
   // liberacao por reclock()
   //--------------------------------------------------
   Local lRetorno    := .T.
   Local wsAutFin    := ::wsAutFin
   Local cMensFin    := ""
   Local nTotLiberado:= 0
   local lContinua   := .f.
   local cFilZA4     := xfilial("ZA4")
   local lSC9Ok      := .t.
   Private wsFilial    := ::wsFilial
   Private WsNumPed    := ::WsNumPed
   Private wsUsuario   := ::wsUsuario
   lUserPass := validUser(::wsLogin, ::wsSenha)
   //
   if wsfilial<>'0101'
      // o webservice inicia na 0101
      RpcClearEnv()
      RPCSetType(3)
      PREPARE ENVIRONMENT EMPRESA '01' FILIAL wsFilial FUNNAME "LIB_PED" TABLES "SA1","SC5","SC6","SC9","SB2","SC0" MODULO "FAT"
      u_lfconout("##LIB_PED CREDITO - ## INICIADO COM FILIAL "+wsFilial)
   endif   
   //
   If !lUserPass
      lRetorno := .F.
      SetSoapFault( "LIB_PED", "Usuario ou senha invalida!" )
   Else
      cFilAtual:= cFilAnt
      cFilAnt  := ::wsFilial
      Dbselectarea("SC5")
      Dbsetorder(1)
      lContinua:=Dbseek( wsFilial + WsNumPed)
      if lContinua
         DBSELECTAREA( "SC6" )
         dbsetorder(1)
         lContinua:=Dbseek( wsFilial + WsNumPed)
      ENDIF
      if lContinua
         // percorre sc6
         do while !eof() .and. sc6->c6_filial=wsFilial .and. sc6->c6_num=WsNumPed
            Dbselectarea("SC9")
            Dbsetorder(1)
            Dbseek( sc6->c6_filial+sc6->c6_num+sc6->c6_item )
            if found()
               nTotLiberado:=0
               // libera o item do sc6
               do While !EOF() .And. SC9->C9_pedido == sc6->c6_num .and. sc6->c6_item==sc9->c9_item
                  reclock("SC9", .f.)
                  sc9->c9_blcred:=""
                  msunlock()
                  nTotLiberado += SC9->C9_QTDlib
                  DbSkip()
               EndDo
               //Mensagem Financeiro
               If wsAutFin == "F"
                  cMensFin := "FATURAR E AGUARDAR OK FINANCEIRO"
               ElseIf wsAutFin == "N"
                  cMensFin := "AGUARDAR OK FINANCEIRO PARA FATURAR"
               Else
                  wsAutFin := ""
               EndIf
               RecLock("ZA4", .T.)
               ZA4->ZA4_FILIAL := cFilZA4
               ZA4->ZA4_PEDIDO := SC5->C5_NUM
               ZA4->ZA4_ITPED  := SC6->C6_ITEM
               ZA4->ZA4_PRODUT := SC6->C6_PRODUTO
               ZA4->ZA4_CONTRA := SC5->C5_CONTRA
               ZA4->ZA4_MEDICA := SC5->C5_MDCONTRA
               ZA4->ZA4_ROMANE := ""
               ZA4->ZA4_NOTA   := ''
               ZA4->ZA4_SERIE  := ''
               ZA4->ZA4_QUANTI := nTotLiberado
               ZA4->ZA4_ETAPA  := "Liberacao Credito Cobranca"
               ZA4->ZA4_USUARI := wsUsuario
               ZA4->ZA4_DATA   := date()
               ZA4->ZA4_HORA   := time()
               ZA4->ZA4_AUTFIN := wsAutFin
               ZA4->ZA4_MENFIN := cMensFin
               ZA4->ZA4_AMBIEN := 'WEBSERVICE'
               ZA4->(MSUNLOCK())
            else
               lSC9Ok:=.f.
            endif      
            DBSELECTAREA( "SC6" )
            dbskip()
         enddo   
         // atualiza o sc5
         DBSELECTAREA( "SC5" )
         RecLock("SC5", .F.)
         SC5->C5_LIBEROK := "S"
         SC5->C5_BLCRED  := ""
         SC5->C5_BLQ     := ""
         SC5->C5_MAVISO  := FwNoAccent(Trim(C5_MAVISO)) + Space(3) + cMensFin
         If !Empty(wsAutFin)
            SC5->C5_LIBFIN := .T.
         EndIf
         SC5->(MsUnLock())
         //-------------------------------------------------
         //BLOCO INCLUIDO POR: Carlos Galimberti - 02/01/2023
         if SuperGetMV("MV_SPARK",.F.)
            U_REFAZsc9(SC5->C5_NUM)
         endif
         //-------------------------------------------------
         if !lSC9Ok
            lRetorno := .F.
            cTexto:=  "Pedido " + WsNumPed +  " SC9 Com Problemas ! Faltam Itens !" 
            SetSoapFault("LIB_PED",cTexto)
            u_lfconout( cTexto)
            avisacml(cTexto)
         endif   
      Else
         lRetorno := .F.
         SetSoapFault( "LIB_PED", "Pedido " + WsNumPed +  " não encontrado!" )
      EndIf
      cFilAnt := cFilAtual
      ::wsStat = 'true'
   EndIf
Return lRetorno
//************************************************************
WSMETHOD LIB_PED_REGRA WSRECEIVE WSFILIAL, WSLOGIN, WSSENHA, WSNUMPED, WSUSUARIO WSSEND wsStat WSSERVICE UNIWS_COBRANCA
   //##################################################
   // METODO PARA LIBERACAO DE REGRAS
   //##################################################
   Local lRetorno := .T.
   Local wsFilial := ::wsFilial
   Local WsNumPed := ::WsNumPed
   Local wsUsuario := ::wsUsuario
   Local nTotLiberado := 0
   lUserPass := validUser(::wsLogin, ::wsSenha)
   u_lfconout(replicate("=",80))
   u_lfconout("LIB REGRA WEBSERVICE")
   u_lfconout("Pedido "+WsNumPed+" Filial "+wsFilial+" Usuario "+wsUsuario)
   //
   if wsfilial<>'0101'
      // o webservice inicia na 0101
      RpcClearEnv()
      RPCSetType(3)
      PREPARE ENVIRONMENT EMPRESA '01' FILIAL wsFilial FUNNAME "LIB_PED" TABLES "SA1","SC5","SC6","SC9","SB2","SC0" MODULO "FAT"
      u_lfconout("##LIB_PED REGRAS - ## INICIADO COM FILIAL "+wsFilial)
   endif   
   //
   If !lUserPass
      lRetorno := .F.
      SetSoapFault( "LIB_PED_REGRA", "Usuario ou senha invalida!" )
   Else
      //Procura Pedido
      DBSelectArea("SC5")
      DBSetOrder(1)
      If Dbseek( wsFilial + WsNumPed, .F.)
         //Limpa liberações anteriores
         Dbselectarea("SC6")
         Dbsetorder(1)
         Dbseek( wsFilial + WsNumPed, .f.)
         if !found()
            u_lfconout("Nao Achou SC6 1")
         endif
         While SC6->(!EOF()) .And. SC6->C6_NUM == WsNumPed
            NREC := SC6->(Recno())
            nQtdLib := SC6->C6_QTDVEN
            nQtd := SC6->C6_QTDVEN
            nTotLiberado += SC6->C6_QTDVEN
            dbSelectArea("SC9")
            SC9->(DbSetOrder(1))
            SC9->(MsSeek(SC6->C6_FILIAL + SC6->C6_NUM + SC6->C6_ITEM)) //FILIAL+NUMERO+ITEM
            if !found()
               u_lfconout("Nao Achou SC9 para estornar")
            endif
            While  (!SC9->(Eof())) .AND. SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM == xFilial('SC9')+SC6->C6_NUM+SC6->C6_ITEM
               SC9->(a460Estorna(.T.))
               SC9->(DbSkip())
            EndDo
            SC9->(DbCloseArea())
            SC6->(dBSkip())
         EndDo
         //Inicia Processo
         dbselectarea("SC5")
         RecLock("SC5",.F.)
         SC5->C5_BLQ := ""
         SC5->C5_LIBEROK := "S"
         MsUnLock()
         //Busca Itens
         Dbselectarea("SC6")
         Dbsetorder(1)
         Dbseek( wsFilial + WsNumPed, .f.)
         if !found()
            u_lfconout("Nao Achou SC6 2")
         endif
         nC9Tent:=1
         do While SC6->(!EOF()) .And. SC6->C6_NUM == WsNumPed
            //Libera item para faturamento
            //Begin Transaction
               Dbselectarea("SC6")
               RecLock("SC6", .F.)
               SC6->C6_BLOQUEI := ""
               MsUnLock()
               //
               u_lfconout("XFILIAL('SC5') antes do malibdofat : "+XFILIAL('SC5'))
               MaLibDoFat( SC6->(RecNo()), SC6->C6_QTDVEN,.T.,.T.,.T.,.T.,.F.,.F.)
               //
               DBSELECTAREA( "SC9" )
               MSUNLOCK()
               dbsetorder(1)  // filial+pedido+item
               dbseek(sc6->c6_filial+sc6->c6_num+sc6->c6_item)
               if !found() .and. nc9tent<10
                  u_lfconout("Nao criou SC9 para "+sc6->c6_filial+sc6->c6_num+sc6->c6_item +" Tentativa "+str(nC9Tent,3,0))
                  nC9Tent:=nC9Tent+1
                  LOOP
               endif   
               //
               dbselectarea("ZA4")
               RecLock("ZA4", .T.)
               ZA4->ZA4_FILIAL := xFilial('ZA4')
               ZA4->ZA4_PEDIDO := SC5->C5_NUM
               ZA4->ZA4_ITPED  := SC6->C6_ITEM
               ZA4->ZA4_PRODUT := SC6->C6_PRODUTO
               ZA4->ZA4_CONTRA := SC5->C5_CONTRA
               ZA4->ZA4_MEDICA := SC5->C5_MDCONTRA
               ZA4->ZA4_ROMANE := ""
               ZA4->ZA4_NOTA  := ''
               ZA4->ZA4_SERIE  := ''
               ZA4->ZA4_QUANTI := SC6->C6_QTDVEN
               ZA4->ZA4_ETAPA  := "Liberacao Regra de Negócio"
               ZA4->ZA4_USUARI := wsUsuario
               ZA4->ZA4_DATA  := DATE()
               ZA4->ZA4_HORA  := TIME()
               ZA4->ZA4_AMBIEN:= 'WEBSERVICE'
               ZA4->(MSUNLOCK())
            //End Transaction
            nC9Tent:=1
            Dbselectarea("SC6")
            dBSkip()
         EndDo
        
         ::wsStat = 'true'
      Else
         lRetorno := .F.
         SetSoapFault( "LIB_PED", "Pedido " + WsNumPed +  " não encontrado!" )
         u_lfconout("Nao Achou SC5")
      EndIf
      ::wsStat = 'true'
   EndIf
   u_lfconout(replicate("=",80))
Return lRetorno
//*****************************************************************
Static Function validUser(cLogin, cSenha)
   Local lRet := .F.
   If !Empty(cLogin) .And. Trim(cLogin) == GetNewPar("ES_USERWS","UNIWS")
      If !Empty(cSenha) .And. Trim(cSenha) == GetNewPar("ES_PASSWS","UNIWS")
         lRet := .t.
      EndIf
   EndIf
Return lRet
//*****************************************************************
static function avisacml(cTexto)
   cCorpo:=" Filial   : "+wsFilial+"    Pedido  : "+WsNumPed+CRLF
   cCorpo+=" Liberado : "+wsUsuario+crlf
   cCorpo+=" Data     : "+dtoc(date())+"   Hora : "+time()+crlf
   cCorpo+=" Vendedor : "+sc5->c5_vend1+" "+POSICIONE("SA3",1,xFilial("SA3")+sc5->c5_vend1, "A3_NOME")+crlf
   cCorpo+=" Cliente  : "+sc5->c5_cliente+"/"+sc5->c5_lojacli+"  "+POSICIONE("SA1",1,xFilial("SA1")+sc5->c5_cliente+sc5->c5_lojacli, "A1_NOME")+crlf
   u_envmail("erp@medlive.com.br", "machado@leef.com.br; cmachado@medlive.com.br", "","","Aviso de Liberação de Itens a Menos que o Pedido",cCorpo,"")   
   //fonte em TCAD.PRW
Return
//*****************************************************

