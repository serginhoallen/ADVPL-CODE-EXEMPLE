#include "Protheus.ch"
#INCLUDE "TOPCONN.CH"

// funcionalidades para a Resposta Automatica Bionexo.
// status do Z8_ROBO
// SIM = na fila, ainda nao respondido
// NAO ou branco = Não será tratado pelo robo
// ERR = foi respondido pelo robo, mas nao foi portado para CCN
// CCN = foi respondido pelo robo e portado para CCN
// --- = deveria ter sido respondida pelo robo, mas nao tenho confirmação e já venceu


user function robobio(aParam)    // schedule para portar as cotações respondidas pelo robo bionexo
   // para o CCN. com Z8_ROBO=="SIM"; atribui o vendedor 204 e copia para CCN (SUA/SUB)
   // chamado no SCH_BIO / BIONEXO
   local cquery   :=""
   local cVendedor:="000204"
   local cZ8Cod   :=""
   local cagora   :=dtos(date())+left(time(),5)
   local cz7tsvenc:=""  // time stamp do sql exemplo (2021-12-08 11:30:00.000)
   local filsz7   :=""
   local filsz8   :=""
   cz7tsvenc:=cz7tsvenc+substr(cagora,1,4)+"-"
   cz7tsvenc:=cz7tsvenc+substr(cagora,5,2)+"-"
   cz7tsvenc:=cz7tsvenc+substr(cagora,7,2)+" "
   cz7tsvenc:=cz7tsvenc+substr(cagora,9,5)+":00.000"
   RpcSetType(3)
   RpcSetEnv(aParam[1],aParam[2],,,"FAT")
   u_lfconout("Inicio do ROBOBIO "+dtoc(date())+" "+time())
   filsz7   :=xfilial("SZ7")
   filsz8   :=xfilial("SZ8")
   // METODO DE TRANSFERENCIA PARA O CCN PELA VIEW DO ROBO DE RESPOSTA
   cQuery:="SELECT DISTINCT CODIGOCOTACAO AS CODBIO FROM Bionexo_Premium.dbo.COTACOES_RESPONDIDAS ORDER BY CODIGOCOTACAO"
   tcquery cquery new alias "QRSP"
   DBGOTOP()
   u_lfconout(REPLICATE("*",40))
   u_lfconout("BAIXA BASEADO NA VIEW DO ROBO DE RESPOSTA AUTOMATICA")
   do while !eof()
      u_lfconout(REPLICATE("*",40))
      u_lfconout(qrsp->codbio)
      DbSelectArea("SZ7")
      DbSetOrder(3)  // FILIAL+CODBION
      DBSEEK(filSZ7+padr(qrsp->codbio,10)+"B")
      IF !found()
         u_lfconout("NAO LOCALIZADO PARA TRANSFERIR PRO CCN")
         dbselectarea("QRSP")
         dbskip()
         loop
      endif
      if !empty(SZ7->Z7_DTALTER)
         //u_lfconout("JA RESPONDIDA "+DTOC(SZ7->Z7_DTALTER)+" "+SZ7->Z7_HRALTER)
         dbselectarea("QRSP")
         dbskip()
         loop
      endif
      ruanum:=u_ToCCN(SZ7->Z7_CODBION, cVendedor, .t.)
      DbSelectArea("SZ8")
      DbSetOrder(1)  // filial+cod
      dbseek(filsz8+sz7->z7_cod)
      do while !eof() .and. filsz8+sz7->z7_cod==sz8->z8_filial+sz8->z8_cod
         if sz8->z8_robo=="SIM"  // se foi respondida pelo robo bionexo
            reclock("SZ8",.f.)
            IF empty(ruanum)
               sz8->z8_robo:="ERR"  // nao foi possivel portar para o CCN
            else   
               sz8->z8_robo:="CCN"  // marca que foi portada para o CCN
            endif   
            msunlock()
         endif
         DbSelectArea("SZ8")
         dbskip()
      enddo
      u_lfconout(filsz8+"  "+sz7->z7_cod+" para CCN "+ruanum)
      if !empty(ruanum)
         dbselectarea("SZ7")
         u_lfconout("-------->Z7_DTVENC+Z7_HRVENC="+DTOS(SZ7->Z7_DTVENC)+SZ7->Z7_HRVENC+"     Z7_TSVENC="+SZ7->Z7_TSVENC)         
         // -- muda status da cotacao
         Reclock("SZ7",.F.)
         SZ7->Z7_STATUS := '4'
         SZ7->Z7_DTALTER:= date()
         SZ7->Z7_HRALTER:= time()
         SZ7->Z7_UPLOAD := 'S'
         msUnlock()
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
   cquery:="SELECT Z8_FILIAL, Z8_COD, Z8_ROBO"
   CQUERY+=" ,Z7_COD, Z7_DTALTER, Z7_CODBION"
   CQUERY+=" FROM "+retsqlname("SZ8")+" Z8 "
   CQUERY+=" INNER JOIN "+ retsqlname("SZ7")+" Z7 ON (Z8_FILIAL=Z7_FILIAL AND Z8_COD=Z7_COD AND Z7.D_E_L_E_T_<>'*' AND Z7_DTVENC<='"+DTOS(DATE())+"' AND Z7_HRVENC<'"+left(time(),5)+"')"
   CQUERY+=" WHERE Z8_ROBO='SIM' AND Z8.D_E_L_E_T_<>'*' AND Z8_FILIAL='"+aParam[2]+"'"
   CQUERY+=" ORDER BY Z8_COD"
   tcquery cquery new alias "QSZ8"
   dbselectarea("QSZ8")
   dbgotop()
   u_lfconout(REPLICATE("*",40))
   u_lfconout("BAIXA VENCIDAS E NAO TRATADAS")
   do while !eof()
      if cz8cod<>qsz8->z8_cod
         u_lfconout(REPLICATE("*",40))
         cz8cod:=qsz8->z8_cod
         DbSelectArea("SZ8")
         DbSetOrder(1)  // filial+cod
         dbseek(qsz8->z8_filial+cz8cod)
         do while !eof() .and. cz8cod==sz8->z8_cod
            if sz8->z8_robo=="SIM"  // se foi respondida pelo robo bionexo
               reclock("SZ8",.f.)
               sz8->z8_robo:="---"  // marca que nao foi portada para o CCN
               msunlock()
            endif
            DbSelectArea("SZ8")
            dbskip()
         enddo
         u_lfconout(qsz8->z8_filial+"  "+qsz8->z8_cod+" NAO RESPONDIDA ")
      endif   
      dbselectarea("QSZ8")
      dbskip()
   enddo
   dbselectarea("QSZ8")
   dbclosearea()
   u_lfconout("Fim do ROBOBIO "+dtoc(date())+" "+time())
   u_lfconout(REPLICATE("*",40))
   RpcClearEnv()
return
//************************************
user function RecZ8Vlr(aParam)   // schedule para atualizar valores em produtos de cotações que serão utilizadas pelo 
   // robo bionexo.
   local cquery   :=""
   local cagora   :=dtos(date())+left(time(),5)
   local aFxPrecos:={}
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
   RpcSetType(3)
   RpcSetEnv(aParam[1],aParam[2],,,"FAT")
   u_lfconout("Inicio RecZ8Vlr "+dtoc(date())+" "+time())
   DbSelectArea("SZ8")
   cquery:="SELECT Z8_FILIAL, Z8_COD, Z8_ROBO, Z8_PROD, Z8_SEQ"
   CQUERY+=" ,Z7_COD, Z7_DTALTER, Z7_CODBION, Z7_CLIENTE, Z7_LOJA, Z7_TPCLIEN, Z7_UFCLI"
   CQUERY+=" FROM "+retsqlname("SZ8")+" Z8 "
   CQUERY+=" INNER JOIN "+ retsqlname("SZ7")+" Z7 ON (Z8_FILIAL=Z7_FILIAL AND Z8_COD=Z7_COD AND Z7.D_E_L_E_T_<>'*' AND Z7_DTALTER='')"
   CQUERY+=" WHERE Z8_ROBO='SIM' AND Z8.D_E_L_E_T_<>'*' AND Z8_FILIAL='"+aParam[2]+"'"
   CQUERY+=" ORDER BY Z8_COD"
   u_lfconout(cquery)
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
      u_lfconout(QSZ8->Z8_FILIAL+QSZ8->Z8_COD+QSZ8->Z8_SEQ+QSZ8->Z8_PROD)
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
return
//************************************
User Function ViewFila
   LOCAL cquery := ""
   local filsz7   :=xfilial("SZ7")
   local filsz8   :=xfilial("SZ8")
   local aFields  :={}
   Local aHead    := {}   
   Private cCadastro := "COTACOES NA FILA DO ROBO DE RESP AUTOMATICA"
   Private aRotina := {}
   oTempTable := FWTemporaryTable():New( "TRB")
   aadd(aFields,{"Z7COD"    ,"C",06,0})
   aadd(aFields,{"Z7CODBION","C",10,0})
   aadd(aFields,{"Z7UFCLI"  ,"C",02,0})
   aadd(aFields,{"Z7DTVENC ","D",08,0})
   aadd(aFields,{"Z7HRVENC" ,"C",05,0})
   aadd(aFields,{"Z7CLIENTE","C",06,0})
   aadd(aFields,{"Z7LOJA"   ,"C",02,0})
   aadd(aFields,{"Z7HOSPNOM","C",30,0})
   //
   aadd(aFields,{"Z8PROD"   ,"C",15,0})
   aadd(aFields,{"Z8DESC"   ,"C",30,0})
   aadd(aFields,{"Z8QUANT"  ,"N",12,4})
   aadd(aFields,{"Z8PRCUNIT","N",12,6})
   aadd(aFields,{"Z8MPLUCRO","N",11,4})
   aadd(aFields,{"Z7TIMBRE" ,"C",15,0})
   aadd(aFields,{"Z8TSRECAL","C",15,0})
   //
   oTemptable:SetFields( aFields )
   oTempTable:AddIndex("1", {"Z7DTVENC", "Z7HRVENC","Z7CODBION"} )
   oTempTable:AddIndex("2", {"Z7CODBION"} )
   oTempTable:AddIndex("3", {"Z7COD"} )
   oTempTable:AddIndex("4", {"Z7UFCLI","Z7DTVENC", "Z7HRVENC","Z7CODBION"} )
   oTempTable:Create()
   //
   //cQuery:="SELECT DISTINCT CODIGOCOTACAO AS CODBIO FROM Bionexo_Premium.dbo.COTACOES_RESPONDIDAS ORDER BY CODIGOCOTACAO"
   cQuery:="SELECT NCOTACAO AS CODBIO FROM VW_MBS_COTACOESRESPONDIDAS
   TcQuery cquery new alias "QRSP"
   dbgotop()
   do while !eof()
      DbSelectArea("SZ7")
      DbSetOrder(3)  // FILIAL+CODBION
      DBSEEK(filSZ7+padr(qrsp->codbio,10)+"B")
      DbSelectArea("SZ8")
      DbSetOrder(1)  // filial+cod
      dbseek(filsz8+sz7->z7_cod)
      do while !eof() .and. filsz8+sz7->z7_cod==sz8->z8_filial+sz8->z8_cod
         if sz8->z8_robo=="SIM"
            DbSelectArea("TRB")
            RecLock("TRB",.t.)
            trb->Z7COD    :=sz7->z7_cod
            trb->Z7CODBION:=sz7->z7_codbion
            trb->Z7DTVENC :=sz7->z7_dtvenc
            trb->Z7HRVENC :=sz7->z7_hrvenc
            trb->Z7CLIENTE:=sz7->z7_cliente
            trb->Z7LOJA   :=sz7->z7_loja
            trb->Z7HOSPNOM:=sz7->z7_hospnom
            trb->Z7TIMBRE :=sz7->z7_timbre
            trb->Z7UFCLI  :=sz7->z7_ufcli

            //
            trb->Z8PROD   :=sz8->z8_prod
            trb->Z8DESC   :=sz8->z8_desc
            trb->Z8QUANT  :=sz8->z8_quant
            trb->Z8PRCUNIT:=sz8->z8_prcunit
            trb->Z8MPLUCRO:=sz8->z8_mplucro
            trb->Z8TSRECAL:=sz8->z8_tsrecal
            MsUnlock()
         endif   
         DbSelectArea("SZ8")
         dbskip()
      enddo
      dbselectarea("QRSP")
      dbskip()
   enddo   
   DbSelectArea("QRSP")
   dbclosearea()
   DbSelectArea("TRB")
   dbgotop()
   //             Título,            Campo,           Tipo, Tamanho,           Decimal, Picture
   AAdd( aHead, { "Cod ML"     , {|| trb->Z7COD }    ,"C", 06   , 0, "" } )
   AAdd( aHead, { "Cod Bionexo", {|| trb->Z7CODBION },"C", 10   , 0, "" } )
   AAdd( aHead, { "Dt Vencim"  , {|| trb->Z7DTVENC } ,"D", 08   , 0, "" } )
   AAdd( aHead, { "Hr Vencim"  , {|| trb->Z7HRVENC } ,"C", 05   , 0, "" } )
   AAdd( aHead, { "Cod Cli"    , {|| trb->Z7CLIENTE },"C", 06   , 0, "" } )
   AAdd( aHead, { "Loja"       , {|| trb->Z7LOJA   } ,"C", 02   , 0, "" } )
   AAdd( aHead, { "UF"         , {|| trb->Z7UFCLI  } ,"C", 02   , 0, "" } )
   AAdd( aHead, { "Nome"       , {|| trb->Z7HOSPNOM },"C", 30   , 0, "" } )
   AAdd( aHead, { "Produto"    , {|| trb->Z8PROD   } ,"C", 15   , 0, "" } )
   AAdd( aHead, { "Descricao"  , {|| trb->Z8DESC   } ,"C", 30   , 0, "" } )
   AAdd( aHead, { "Quantid"    , {|| trb->Z8QUANT   },"N", 12   , 4, "@e 999,999.9999" } )
   AAdd( aHead, { "Vlr.Unit"   , {|| trb->Z8PRCUNIT} ,"N", 12   , 6, "@e 9,999.999999" } )
   AAdd( aHead, { "Margem"     , {|| trb->Z8MPLUCRO },"N", 11   , 4, "@e 999,999.9999" } )
   AAdd( aHead, { "Inc no Prt" , {|| trb->Z7TIMBRE } ,"C", 15   , 0, "" } )
   AAdd( aHead, { "Ult.Atu Prc", {|| trb->Z8TSRECAL },"C", 15   , 0, "" } )
   AAdd( aRotina,{"Visualizar","AxVisual",0,2})
   MBrowse(,,,,"TRB",aHead,,,,,,"","")
   DbSelectArea("TRB")
   dbclosearea()
   oTempTable:Delete() 
Return
//************************************
