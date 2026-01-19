//{IX} ================================================================================
//{IX} 000010 = user function robobio(aParam)    // schedule para portar as cotações respondidas pelo robo bionexo
//{IX} 000152 = static function rtoccn
//{IX} 000283 = static function atuz8(cZ8ROBO)
//{IX} 000301 = user function RecZ8Vlr(aParam)   // schedule para atualizar valores em produtos de cotações que serão utilizadas pelo
//{IX} 000367 = User Function ViewFila
//{IX} ================================================================================
#include "Protheus.ch"
#INCLUDE "TOPCONN.CH"
user function robobio(aParam)    // schedule para portar as cotações respondidas pelo robo bionexo
   // para o CCN. com Z8_ROBO=="SIM"; atribui o vendedor 204 e copia para CCN (SUA/SUB)
   // chamado no SCH_BIO / BIONEXO
   // ----------------------------------------
   // STATUS DO ROBO
   // primeira parte baseado na view do yago
   //    SIM = na fila para ser respondido      //    NAO OU BRANCO = nao será tratado pelo robo
   //    CCN := respondida e transferida para CCN com sucesso
   //    JRS := respondida por outros metodos antes do robo. (nao copia pro CCN pois ja deve estar lá)
   //    RES := respondida pelo robo, mas falhou ao copiar pro CCN
   // segunda parte, baseado no vencimento
   //    NRS := era pra ter sido respondida pelo robo, mas nao foi.
   // ----------------------------------------
   local cquery   :=""
   local cagora   :=dtos(date())+left(time(),5)
   local cz7tsvenc:=""  // time stamp do sql exemplo (2021-12-08 11:30:00.000)
   local filsz7   :=""
   local filsz8   :=""
   Local cLock    := ""
   local aNres    := {}  // cotacoes que deveriam ter sido respondidas mas nao foram
   local ne       := 0
   local p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at
   cz7tsvenc:=cz7tsvenc+substr(cagora,1,4)+"-"
   cz7tsvenc:=cz7tsvenc+substr(cagora,5,2)+"-"
   cz7tsvenc:=cz7tsvenc+substr(cagora,7,2)+" "
   cz7tsvenc:=cz7tsvenc+substr(cagora,9,5)+":00.000"
   //-----------------------------
   u_lfconout("ROBOBIO JOB para "+aParam[1]+aParam[2])
   cLock    := 'ROBOBIO'+aParam[1]+aParam[2]
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23
      u_lfconout("ROBOBIO ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
      return .t.
   endif
   RpcSetType(3)
   RpcSetEnv(aParam[1],aParam[2],,,"FAT")
   u_lfconout("Inicio do ROBOBIO "+dtoc(date())+" "+time())
   filsz7   :=xfilial("SZ7")
   filsz8   :=xfilial("SZ8")
   // METODO DE TRANSFERENCIA PARA O CCN PELA VIEW DO ROBO DE RESPOSTA
   // AS COTAÇÕES FICAM SEM VENDEDOR NO SZ7 ATE QUE SEJAM RESPONDIDAS OU APROPRIADAS.
   // SE TEM VENDEDOR, OU JA FOI RESPONDIDA OU APROPRIADA.
   cQuery:="SELECT DISTINCT CODIGOCOTACAO AS CODBIO"
   CQUERY+=" FROM Bionexo_Premium.dbo.COTACOES_RESPONDIDAS"
   cquery+=" INNER JOIN "+retsqlname("SZ7")+" Z7 ON (Z7_FILIAL='"+filsz7+"' AND CODIGOCOTACAO=Z7_CODBION AND Z7_VEND1='')"
   CQUERY+="  ORDER BY CODIGOCOTACAO"
   tcquery cquery new alias "QRSP"
   DBGOTOP()
   //u_lfconout(REPLICATE("*",40))
   //u_lfconout("BASEADO NA VIEW DO ROBO DE RESPOSTA AUTOMATICA")
   // ----------------------------------------
   // STATUS DO ROBO
   // SIM = na fila para ser respondido
   // NAO OU BRANCO = nao será tratado pelo robo
   // CCN = respondida e transferida para CCN com sucesso
   // JRS = respondida por outros metodos antes do robo. (nao copia pro CCN pois ja deve estar lá)
   // RES = respondida pelo robo, mas falhou ao copiar pro CCN
   // NRS = era pra ter sido respondida pelo robo, mas nao foi.
   // ----------------------------------------
   do while !eof()
      //u_lfconout(REPLICATE("-",40))
      //u_lfconout(qrsp->codbio)
      DbSelectArea("SZ7")
      DbSetOrder(3)  // FILIAL+CODBION
      cCotacao:=filSZ7+padr(qrsp->codbio,15)+"B"
      DBSEEK(cCotacao)
      IF !found()
         u_lfconout(cCotacao+" NAO LOCALIZADO PARA TRANSFERIR PRO CCN ")
         dbselectarea("QRSP")
         dbskip()
         loop
      endif
      if !empty(SZ7->Z7_DTALTER)
         u_lfconout(cCotacao+" Ja respondida em SZ7->Z7_DTALTER="+dtoc(SZ7->Z7_DTALTER))
         IF SZ7->z7_vend1=='000204'  // ROBO COMERCIAL
            atuz8("CCN")
         ELSE
            atuz8("JRS")
         ENDIF
         dbselectarea("QRSP")
         dbskip()
         loop
      endif
      //
      // -- muda status da cotacao
      dbselectarea("SZ7")
      Reclock("SZ7",.F.)
      SZ7->Z7_STATUS := '4'
      SZ7->Z7_DTALTER:= date()
      SZ7->Z7_HRALTER:= time()
      SZ7->Z7_UPLOAD := 'S'
      msUnlock()
      // tenta transferir para o CCN
      cUANUM:=rtoccn()
      if empty(cuanum)
         u_lfconout(cCotacao+" foi respondida mas nao pode ser copiada pro CCN")
         atuz8("RES")
      else
         u_lfconout(cCotacao+" Respondida e copiada para CCN "+cuanum)
         atuz8("CCN")
      endif
      dbselectarea("QRSP")
      dbskip()
   enddo
   dbselectarea("QRSP")
   dbclosearea()
   // ********************************************************************************
   // age sobre cotações VENCIDAS que nao tenham sido apropriadas por nenhum vendedor
   // ********************************************************************************
   // METODO DE TRANSFERENCIA PARA O CCN PELO VENCIMENTO
   u_lfconout(REPLICATE("*",40))
   u_lfconout("TIRA DA FILA DO ROBO VENCIDAS E NAO TRATADAS")
   cquery:="SELECT Z8_FILIAL, Z8_COD"+CRLF
   CQUERY+=" , Z7_CODBION, Z7_DTVENC, Z7_HRVENC"+CRLF
   CQUERY+=" FROM "+retsqlname("SZ8")+" Z8 "+CRLF
   CQUERY+=" INNER JOIN "+ retsqlname("SZ7")+" Z7 ON (Z8_FILIAL=Z7_FILIAL AND Z8_COD=Z7_COD AND Z7.D_E_L_E_T_<>'*' AND Z7_PRTINT='BIO' AND "+CRLF
   CQUERY+=" (Z7_DTVENC<'"+DTOS(DATE())+"' OR  (Z7_DTVENC<='"+DTOS(DATE())+"' AND Z7_HRVENC<'"+left(time(),5)+"')))"+CRLF
   CQUERY+=" WHERE Z8_ROBO='SIM' AND Z8.D_E_L_E_T_<>'*' AND Z8_FILIAL='"+aParam[2]+"'"+CRLF
   cquery+=" GROUP BY Z8_FILIAL, Z8_COD, Z7_CODBION,Z7_DTVENC, Z7_HRVENC"
   CQUERY+=" ORDER BY Z8_COD"+CRLF
   u_lfconout(cquery)
   tcquery cquery new alias "QSZ8"
   dbselectarea("QSZ8")
   dbgotop()
   aNRes:={}
   do while !eof()
      aadd(aNRes, {QSZ8->Z8_COD,QSZ8->Z7_CODBION,DTOC(STOD(QSZ8->Z7_DTVENC)),QSZ8->Z7_HRVENC})
      DbSelectArea("SZ8")
      DbSetOrder(1)  // filial+cod
      dbseek(qsz8->z8_filial+QSZ8->Z8_COD)
      do while !eof() .and. QSZ8->Z8_COD==sz8->z8_cod .AND. QSZ8->Z8_FILIAL==SZ8->Z8_FILIAL
         if sz8->z8_robo=="SIM"  // deveria ter sido respondida pelo robo bionexo
            reclock("SZ8",.f.)
            sz8->z8_robo:="NRS"  // marca que nao foi respondida
            msunlock()
         endif
         DbSelectArea("SZ8")
         dbskip()
      enddo
      dbselectarea("QSZ8")
      dbskip()
   enddo
   dbselectarea("QSZ8")
   if len(aNREs)>0
      p4rm:="erp@medlive.com.br"
      p5ds:="machado@leef.com.br;cmachado@medlive.com.br;ti@medlive.com.br"
      p5cc:="'"
      p5bc:=""
      p6ti:="Registro de Possivel Falha na Resp Autom BIONEXO"
      p8at:=""
      //------------------------------
      p7cp := '<!DOCTYPE HTML>' 
      P7cp += '<html>'
		p7cp += '<body>'
		p7cp += '<p>Cotações BIONEXO que deviam ter sido respondidas pelo ROBO mas aparentemente NAO FORAM</p>'
		p7cp += '<p></p>' + CRLF
      for ne:=1 to len(aNRes)
         p7cp+="<p>Cotacao "+aNRes[ne][1]+" Cod. Bionexo "+aNRes[ne][2]+" Vencimento "+aNRes[ne][3]+" "+aNRes[ne][4]+"</p>"
      next
		p7cp += '</body></html>'
      //--------------------------------
      u_lfconout("p7cp html= "+p7cp)
      u_EnvMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
   ELSE
      u_lfconout("Aparentemente todas cotacoes foram respondidas corretamente.")   
   endif
   dbclosearea()
   u_lfconout("Fim do ROBOBIO "+dtoc(date())+" "+time())
   u_lfconout(REPLICATE("*",40))
   RpcClearEnv()
   UnLockByName(cLock, .F., .F.)// machado 16/07/23
return
//************************************
static function rtoccn
   // leef - machado - 25/06/2023
   // gera SZ7 -> CCN    // SZ7->SUA  SZ8->SUB
   // use apenas no robobio.prw
   // SZ7 esta posicioinado.
   //-------------------------------------------
   local filsua :=xfilial("SUA")
   local filsuB :=xfilial("SUB")
   local filsZ8 :=xfilial("SZ8")
   local filsA1 :=xfilial("SA1")
   local filsUS :=xfilial("SUS")
   local filsB1 :=xfilial("SB1")
   local filSA3 :=xfilial("SA3")
   local cVendedor:="000204"  // ROBO COMERCIAL/ROBOCOM
   local uanum  :=""
   local ultitem:="00"
   local itemtot:=0
   local ccnarea:=getarea()
   // ja passa a cotação pro robo
   // acha vendedor
   dbSelectArea("SA3")
   dbSetOrder(1)  // filial+cod
   dbSeek(filsa3+cVendedor)
   //
   dbselectarea("SZ7")
   reclock("SZ7",.f.)
   sz7->z7_vend1  :=SA3->A3_COD
   sz7->z7_usuario:=sa3->a3_NREDUZ
   MSUNLOCK()
   // verifica se ja está no CCN
   DbSelectArea("SUA")
   Dbsetorder(14)  // filial+codbio
   dbseek(FILSUA+sz7->z7_codBION)
   If found()
      if sua->UA_VEND=='000204'
         return sua->ua_num
      else
         return ""
      endif
   endif
   //posiciona no cliente
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filsa1+sz7->z7_cliente+sz7->z7_loja)
   //posiciona nos prospects
   dbselectarea("SUS")
   dbsetorder(1)
   dbseek(filsus+sz7->z7_cliente+sz7->z7_loja)
   // grava SUA
   uanum:=GetSXENum("SUA", "UA_NUM")
   ConfirmSx8()
   dbselectarea("SUA")
   reclock("SUA",.t.)
   SUA->UA_FILIAL := filSUA
   SUA->UA_NUM    := uanum
   sua->ua_codbion:= sz7->z7_codBION
   SUA->UA_EMISSAO:= dDatabase
   SUA->UA_VEND   := sa3->a3_cod
   SUA->UA_MVEND  := sa3->A3_NOME
   SUA->UA_CLIENTE:= sz7->z7_cliente
   SUA->UA_LOJA   := sz7->z7_loja
   SUA->UA_MORIGEM:= '06'  // bionexo ver SX5 1Z
   SUA->UA_PROSPEC:= (SZ7->Z7_TPCLIEN=='P')
   SUA->UA_DTLIM  := SZ7->Z7_DTVENC+2  // cleiton 061020
   SUA->UA_VEND2  := if(SZ7->Z7_TPCLIEN=='P' .or. empty(SA1->A1_VEND2),"000127",SA1->A1_VEND2)
   SUA->UA_VOPE   := sa3->a3_cod
   if (SZ7->Z7_TPCLIEN=='C')
      SUA->UA_MVLCURT:=SA1->A1_MDIAVLT
   ENDIF
   SUA->UA_PRTINT :='BIO'
   SUA->UA_LABINT :='BIO'
   SUA->UA_STATINT:='001'
   MSUNLOCK()
   //inclui itens
   dbselectarea("SZ8")
   dbsetorder(1)  // filial+cod+seq
   dbseek(filsz8+sz7->z7_cod)
   ultitem:='00'
   do while !eof() .and. sz7->z7_cod==sz8->z8_cod .and. sz7->z7_filial=sz8->z8_filial
      if !empty(sz8->z8_prod)
         //if sz8->z8_robo<>"SIM"   // 19/07/23 Cleiton pede que copie tudo para o CCN
         //   // neste ponto, o item ainda está sob dominio do robo (ver RoboBio.Prw)
         //   // entao itens que não sao controlados pelo robo nao devem ir pro CCN.
         //   dbselectarea("SZ8")
         //   dbskip()
         //   loop
         //endif
         DBselectarea("SB1")
         dbsetorder(1)
         dbseek(filSB1+sz8->z8_prod)
         //-------------------
         dbselectarea("SUB")
         novoitem:=soma1(ultitem)
         ultitem :=novoitem
         reclock("SUB",.t.)
         SUB->UB_FILIAL:=filSUB
         SUB->UB_ITEM  :=novoitem
         SUB->UB_NUM   :=uanum
         SUB->UB_CODBIO:=sz8->z8_COD
         SUB->UB_SEQBIO:=sz8->z8_seq
         SUB->UB_COTCLI:=SZ7->Z7_CODBION
         SUB->UB_PRDCLI:=SZ8->Z8_PRODBIO
         SUB->UB_ITEMPC :=PADL(ALLTRIM(sz8->z8_seq),6,'0')
         SUB->UB_PRODUTO:=sz8->z8_prod
         SUB->UB_DTVALID:=SB1->B1_MVALIDA
         SUB->UB_UM     :=SB1->B1_UM
         SUB->UB_QUANT  :=sz8->z8_quant
         SUB->UB_VRUNIT :=sz8->z8_prcunit
         SUB->UB_VLRITEM:=sz8->z8_quant*sz8->z8_prcunit
         SUB->UB_MPLUCRO:=sz8->z8_mplucro
         SUB->UB_PRESP  :=if(sz8->z8_prcunit==sz8->z8_prcesp,"S","N")
         SUB->UB_PRTINT :='BIO'
         SUB->UB_LABINT :='BIO'
         SUB->UB_STATINT:=if(sz8->z8_robo=='SIM','001','')
         SUB->UB_MODINT :="RAU"
         msunlock()
         itemtot:=itemtot+1
         dbselectarea("SZ8")
         RECLOCK( "SZ8", .f.)
         sz8->z8_robo:='CCN'
         msunlock()
      endif
      dbselectarea("SZ8")
      dbskip()
   enddo
   reclock("SUA",.f.)
   SUA->UA_MNITECL:=itemtot
   msunlock()
   restarea(ccnarea)
return sua->ua_num
//************************************
static function atuz8(cZ8ROBO)
   DbSelectArea("SZ8")
   DbSetOrder(1)  // filial+cod
   dbseek(sz7->z7_filial+sz7->z7_cod)
   do while !eof() .and. sz8->z8_filial=sz7->z7_filial .and. sz8->z8_cod=sz7->z7_cod
      reclock("SZ8",.f.)
      if cZ8ROBO=='CCN' .and. sz8->z8_robo=='SIM'
         // o processa anterior ja deveria ter transferido, se nao fez entao esta em erro
         //u_lfconout(sz8->z8_filial+sz8->z8_cod+" robo falhou em responder.")
         sz8->z8_robo:='ER1'
      else
         sz8->z8_robo:=cZ8ROBO
      endif
      msunlock()
      dbskip()
   enddo
return
//************************************
user function RecZ8Vlr(aParam)   // schedule para atualizar valores em produtos de cotações que serão utilizadas pelo
   // robo bionexo.
   local cquery   :=""
   local cagora   :=dtos(date())+left(time(),5)
   local aFxPrecos:={}
   local cLock   := ""
   //-----------------------------------------
   // variaveis utilizadas pelo T11 e CalcVals
   Private n5ValCur  := 0
   Private c5TpVndn  := '01'
   Private nbPrMinCad:= 0
   Private nbTotal   := 0
   Private cAvisos   := ""
   Private UBSTATINT := ""
   Private lPrivado  := .T.       // CH 53897
   //-----------------------------------------
   cLock:= "RECZ8VLR"+alltrim(aParam[1])+alltrim(aParam[2])
   u_lfconout("RECZ8VLR JOB para "+aParam[1]+aParam[2])
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23
      u_lfconout("RECZ8VLR ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
      return .t.
   endif
   RpcSetType(3)
   RpcSetEnv(aParam[1],aParam[2],,,"FAT")
   //u_lfconout("Inicio RecZ8Vlr "+dtoc(date())+" "+time())
   DbSelectArea("SZ8")
   cquery:="SELECT Z8_FILIAL, Z8_COD, Z8_ROBO, Z8_PROD, Z8_SEQ"
   CQUERY+=" ,Z7_COD, Z7_DTALTER, Z7_CODBION, Z7_CLIENTE, Z7_LOJA, Z7_TPCLIEN, Z7_UFCLI"
   CQUERY+=" FROM "+retsqlname("SZ8")+" Z8 "
   CQUERY+=" INNER JOIN "+ retsqlname("SZ7")+" Z7 ON (Z8_FILIAL=Z7_FILIAL AND Z8_COD=Z7_COD AND Z7.D_E_L_E_T_<>'*' AND Z7_DTALTER='')"
   CQUERY+=" WHERE Z8_ROBO='SIM' AND Z8.D_E_L_E_T_<>'*' AND Z8_FILIAL='"+aParam[2]+"'"
   CQUERY+=" ORDER BY Z7_CLIENTE, Z7_LOJA, Z8_PROD"
   //u_lfconout(cquery)
   tcquery cquery new alias "QSZ8"
   dbselectarea("QSZ8")
   dbgotop()
   do while !eof()
      //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16
      //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod
      //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c
      // o calcval() me retorna o preço sugerido para a faixa do cliente.
      //           calcvals(pnovo, pT11, pprod, pccli, pcloj, PPPK, PUFCLI)   // calcula total, margem e disponivel
      aFxPrecos:=u_calcvals(.t., .f., QSZ8->Z8_PROD,QSZ8->z7_cliente,QSZ8->z7_loja, QSZ8->z7_tpclien, QSZ8->z7_ufcli)
      DbSelectArea("SZ8")
      DbSetOrder(3)  // FILIAL+COD+SEQ+PROD
      //u_lfconout(QSZ8->Z8_FILIAL+QSZ8->Z8_COD+QSZ8->Z8_SEQ+QSZ8->Z8_PROD)
      IF dbseek(QSZ8->Z8_FILIAL+QSZ8->Z8_COD+QSZ8->Z8_SEQ+QSZ8->Z8_PROD)
         reclock("SZ8",.f.)
         SZ8->Z8_PRCUNIT:=afxprecos[1]
         SZ8->Z8_MPLUCRO:=afxprecos[13]
         SZ8->Z8_PRCESP :=afxprecos[14]
         SZ8->Z8_TOTAL  :=ROUND(SZ8->Z8_QUANT*afxprecos[1],2)
         SZ8->Z8_MPERCS2:=SZ8->Z8_MPERCS2+1  //  123456.7890 marquinha pra saber quantas vezes calculou
         SZ8->Z8_TSRECAL:=cagora
         msunlock()
      endif
      dbselectarea("QSZ8")
      dbskip()
   enddo
   dbselectarea("QSZ8")
   dbclosearea()
   u_lfconout("Fim RecZ8Vlr "+dtoc(date())+" "+time())
   RpcClearEnv()
   UnLockByName(cLock, .F., .F.)// machado 16/07/23
return
//************************************
User Function ViewFila
   LOCAL cquery   := ""
   local cfilsz7  :=xfilial("SZ7")
   local aFields  :={}
   LOCAL aHeads   :={}
   //
   local ctsini   := ""
   local ctsfim   := ""
   LOCAL aColumns := {}
   local nx       := 0
   //
   Private cCadastro := "Status das COTACOES NA FILA DO ROBO DE RESP AUTOMATICA"
   Private aRotina := xMenuDef()
   //
   cTsIni:=u_TSDTVEN(date()-1, time(), 0 )
   cTsFim:=u_TSDTVEN(date()+1, time(), 0 )
   //
   cQuery:="SELECT Z7_FILIAL, Z7_COD, Z7_CODBION, Z7_TIMBRE, Z7_DTVENC, Z7_HRVENC"
   cQuery+=" ,Z7_TSVENC, Z7_CLIENTE, Z7_LOJA, Z7_UFCLI"
   cQuery+=" ,Z8_SEQ, Z8_PRODBIO, Z8_PROD, Z8_ROBO"
   cQuery+=" ,A1_RAUTO"
   cQuery+=" ,B5_RAUTO"
   cQuery+=" ,Z7_VEND1, Z7_DTALTER, Z7_USUARIO"
   cQuery+=" FROM SZ7010 (NOLOCK) Z7"
   cQuery+=" INNER JOIN SZ8010 (NOLOCK) Z8 ON (Z7_FILIAL=Z8_FILIAL AND Z7_COD=Z8_COD AND Z8_PROD<>'' AND Z8.D_E_L_E_T_<>'*')"
   cQuery+=" INNER JOIN SB5010 (NOLOCK) B5 ON (Z8_FILIAL=B5_FILIAL AND Z8_PROD=B5_COD AND B5.D_E_L_E_T_<>'*')"
   cQuery+=" INNER JOIN SA1010 (NOLOCK) A1 ON (Z7_CLIENTE=A1_COD AND Z7_LOJA=A1_LOJA AND A1.D_E_L_E_T_<>'*')"
   cQuery+=" WHERE Z7_FILIAL='"+cFilSZ7+"'"
   cQuery+="  AND Z7_PRTINT='BIO'"
   cQuery+="  AND Z7.D_E_L_E_T_<>'*'"
   cQuery+="  AND Z7_TSVENC>='"+cTsIni+"'"
   cQuery+="  AND Z7_TSVENC<='"+cTsFim+"'"
   cQuery+="  ORDER BY Z7_TSVENC, Z7_CODBION, Z8_SEQ"
   TcQuery cquery new alias "QRSP"
   //
   aadd(aFields,{"Z7FILIAL" ,"C",04,0})
   aadd(aFields,{"Z7COD"    ,"C",06,0})
   aadd(aFields,{"Z7CODBION","C",15,0})
   aadd(aFields,{"Z7TIMBRE" ,"C",15,0})
   aadd(aFields,{"Z7DTVENC ","D",08,0})
   aadd(aFields,{"Z7HRVENC" ,"C",05,0})
   aadd(aFields,{"Z7TSVENC" ,"C",23,0})
   aadd(aFields,{"Z7CLIENTE","C",06,0})
   aadd(aFields,{"Z7LOJA"   ,"C",02,0})
   aadd(aFields,{"Z7UFCLI"  ,"C",02,0})
   aadd(aFields,{"Z8SEQ"    ,"C",04,0})
   aadd(aFields,{"Z8PRODBIO","C",30,0})
   aadd(aFields,{"Z8PROD"   ,"C",15,0})
   aadd(aFields,{"Z8ROBO"   ,"C",03,0})
   aadd(aFields,{"A1RAUTO"  ,"C",03,0})
   aadd(aFields,{"B5RAUTO"  ,"C",03,0})
   aadd(aFields,{"Z7VEND1"  ,"C",06,0})
   aadd(aFields,{"Z7DTALTER","D",08,0})
   aadd(aFields,{"Z7USUARIO","C",20,0})
   //
   aadd(aHeads,{"Z7FILIAL" ,"C",04,0,"Filial"})
   aadd(aHeads,{"Z7COD"    ,"C",06,0,"Cot ML"})
   aadd(aHeads,{"Z7CODBION","C",15,0,"Cot Bio"})
   aadd(aHeads,{"Z7TIMBRE" ,"C",15,0,"Download"})
   aadd(aHeads,{"Z7DTVENC ","D",08,0,"Dt Venc"})
   aadd(aHeads,{"Z7HRVENC" ,"C",05,0,"Hr Venc"})
   aadd(aHeads,{"Z7TSVENC" ,"C",23,0,"Venc ROBO"})
   aadd(aHeads,{"Z7CLIENTE","C",06,0,"Cliente"})
   aadd(aHeads,{"Z7LOJA"   ,"C",02,0,"Loja"})
   aadd(aHeads,{"Z7UFCLI"  ,"C",02,0,"UF"})
   aadd(aHeads,{"Z8SEQ"    ,"C",04,0,"Seq Bio"})
   aadd(aHeads,{"Z8PRODBIO","C",30,0,"Prod Bio"})
   aadd(aHeads,{"Z8PROD"   ,"C",15,0,"Prod ML"})
   aadd(aHeads,{"Z8ROBO"   ,"C",03,0,"Sts ROBO"})
   aadd(aHeads,{"A1RAUTO"  ,"C",03,0,"A1_RAUTO"})
   aadd(aHeads,{"B5RAUTO"  ,"C",03,0,"B5_RAUTO"})
   aadd(aHeads,{"Z7VEND1"  ,"C",06,0,"Vend"})
   aadd(aHeads,{"Z7DTALTER","D",08,0,"Respondido"})
   aadd(aHeads,{"Z7USUARIO","C",20,0,"Usuario"})
   //
   oTempTable := FWTemporaryTable():New( "TSZ7")
   oTemptable:SetFields( aFields )
   oTempTable:AddIndex("1", {"Z7TSVENC" } )
   oTempTable:AddIndex("2", {"Z7CODBION"} )
   oTempTable:AddIndex("3", {"Z7COD"    } )
   oTempTable:Create()
   DBSELECTAREA( "QRSP" )
   dbgotop()
   do while !qrsp->(eof())
      DbSelectArea("TSZ7")
      RecLock("TSZ7",.t.)
      TSZ7->Z7FILIAL :=QRSP->Z7_FILIAL
      TSZ7->Z7COD    :=QRSP->z7_cod
      TSZ7->Z7CODBION:=QRSP->z7_codbion
      TSZ7->Z7TIMBRE :=QRSP->z7_timbre
      TSZ7->Z7DTVENC :=STOD(QRSP->z7_dtvenc)
      TSZ7->Z7HRVENC :=QRSP->z7_hrvenc
      TSZ7->Z7TSVENC :=QRSP->Z7_TSVENC
      TSZ7->Z7CLIENTE:=QRSP->z7_cliente
      TSZ7->Z7LOJA   :=QRSP->z7_loja
      TSZ7->Z7UFCLI  :=QRSP->z7_ufcli
      TSZ7->Z8SEQ    :=QRSP->Z8_SEQ
      TSZ7->Z8PRODBIO:=QRSP->Z8_PRODBIO
      TSZ7->Z8PROD   :=QRSP->z8_prod
      TSZ7->Z8ROBO   :=QRSP->Z8_ROBO
      TSZ7->A1RAUTO  :=QRSP->A1_RAUTO
      TSZ7->B5RAUTO  :=QRSP->B5_RAUTO
      TSZ7->Z7VEND1  :=QRSP->Z7_VEND1
      TSZ7->Z7DTALTER:=STOD(QRSP->Z7_DTALTER)
      TSZ7->Z7USUARIO:=QRSP->Z7_USUARIO
      MsUnlock()
      dbselectarea("QRSP")
      dbskip()
   enddo
   DbSelectArea("QRSP")
   dbclosearea()
   DbSelectArea("TSZ7")
   dbgotop()
   //
   aColumns := {}
   For nX := 02 To Len(aFields)
      AAdd(aColumns,FWBrwColumn():New())
      aColumns[Len(aColumns)]:SetData( &("{||"+aHeads[nX][1]+"}") )
      aColumns[Len(aColumns)]:SetTitle(aHeads[nx][5])
      aColumns[Len(aColumns)]:SetSize(aHeads[nX][3])
      aColumns[Len(aColumns)]:SetDecimal(aHeads[nX][4])
   Next nX
   //
   aSeek  := {}
   AAdd(aSeek, {"Venc Robo",{{"", "C",23 , 0 , "Venc Robo" }},	})
   AAdd(aSeek, {"Cot Bio"  ,{{"", "C",15 , 0 , "Cot Bio"   }},	})
   AAdd(aSeek, {"Cor ML"   ,{{"", "C",06 , 0 , "Cot ML"    }},	})
   //
   oBrowse:= FWMBrowse():New()
   oBrowse:SetDescription( cCadastro )
   oBrowse:SetAlias("TSZ7")  //Temporary Table Alias
   oBrowse:SetTemporary(.T.) //Using Temporary Table
   oBrowse:SetUseFilter(.T.) //Using Filter
   oBrowse:OptionReport(.F.) //Disable Report Print
   oBrowse:AddLegend("Z8ROBO=='SIM'" ,"RED"    ,"Na Fila")
   oBrowse:AddLegend("Z8ROBO=='NRS'" ,"BLACK"  ,"Nao Respondido")
   oBrowse:AddLegend("Z8ROBO=='CCN'" ,"GREEN"  ,"Respondido")
   oBrowse:AddLegend("Z8ROBO=='NAO'" ,"WHITE"  ,"Nao Responder")
   oBrowse:AddLegend("Z8ROBO=='   '" ,"WHITE"  ,"Nao Responder")
   oBrowse:AddLegend("Z8ROBO=='107'" ,"ORANGE" ,"Prod Indisponivel")
   oBrowse:AddLegend("Z8ROBO=='cla'" ,"BROWN"  ,"Sem Classe")
   oBrowse:SetColumns(aColumns)
   oBrowse:SetSeek(, aSeek )
   oBrowse:Activate()
   //
   DbSelectArea("TSZ7")
   dbclosearea()
   oTempTable:Delete()
Return
static function xMenuDef()
   local aRotina := {}
   aAdd( aRotina, { oemToAnsi( 'Visualizar' ),NIL , 0 , 2,} )
return(aRotina)
//************************************
