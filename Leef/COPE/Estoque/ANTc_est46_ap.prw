//{IX} ================================================================================
//{IX} 000011 = User Function C_EST46()
//{IX} 000059 = Static Function Est46()
//{IX} 000063 = Static Function Proc_E46()
//{IX} 000215 = Static Function Fech46()
//{IX} 000220 = Static FUNCTION GRAVA_PRO()
//{IX} 000258 = Static FUNCTION PESQ_REQ()
//{IX} 000278 = Static FUNCTION GRAVA_REQ()
//{IX} ================================================================================
#include "rwmake.ch"
User Function C_EST46()
   SetPrvt("MDIR1,MEMPRESA,MARQ1,MARQ2,MARQ3,MARQ4")
   SetPrvt("MARQ5,DAFECH,MDATAIMP,MOPCAO,MERRO,MNRREG")
   SetPrvt("MOP,MCOD,MVALOR,MC_CUSTO,MEXERC,MIND")
   SetPrvt("MMES,MSEQ,MANO_MES,MDOC,MQUANT,MLOCAL")
   SetPrvt("MUM,MTIPO,MITEM,MNUMSEQ,MSEQ_PRO,MSEQ_REQ")
   DataFech  := GetMV("MV_ULMES")
   mMES   :=MONTH(DataFech+1)
   mANO   :=YEAR(DATAFECH+1)
   mMES_I :=STRZERO(MONTH(DataFech+1),2,0)
   mANO_I :=STR(YEAR(DataFech+1),4,0)
   mANOM_I:=mANO_I+mMES_I
   mMES1 :=STRZERO(mMES+1,2,0)
   mANO1 :=STR(mANO,4,0)
   IF mMES1 == "13"
      mMES1 := "01"
      mANO1 :=STR(mANO+1,4,0)
   ENDIF
   mDATA1:=CTOD("01/"+mMES1+"/"+mANO1)
   mDATAIMP:=mDATA1-1
   DbSelectArea("SX6")
   mFILIAL:=XFILIAL("SX6")
   mCHAVE := mFILIAL+"MV_DOCSEQ"
   SEEK mCHAVE
   mNUMSEQ:=""
   *******************************************************************
   *                                                                 *
   *                   PROGRAMA   C_EST46.PRG                        *
   *                                                                 *
   *******************************************************************
   *  AUTOR : MARGARETE
   *  DATA  : 29-08-06
   *  FUNCAO: Gerar Producao e Requisicao de OP encerradas.
   *
   ********************************************************************
   DO WHILE .T.
      mOpcao:=1
      @ 96,42 to 323,505 DIALOG oDlg1 TITLE " Gerar Producao p/OP encerradas"
      @ 10, 10 SAY "Confirme Geracao :"
      @ 10,114 SAY TRANSFORM(mDATAIMP,"")
      @ 61,168 BMPBUTTON TYPE 1 ACTION Est46()
      @ 61,196 BMPBUTTON TYPE 2 ACTION Fech46()
      ACTIVATE DIALOG oDlg1 CENTERED
      If mOpcao==2
         Return
      Endif
   ENDDO
RETURN
Static Function Est46()
   **********************
   Processa({||Proc_E46()})
Return
Static Function Proc_E46()
   *****************
   DBSELECTAREA("SC2")
   mNrReg:=Reccount()
   ProcRegua(mNrReg)
   DBGOTOP()
   DO WHILE !EOF()
      mOP:=SC2->C2_NUM
      ///*IF mOP == "311504"
      //ALERT ("TESTE")
      //ENDIF*/
      //IF mOP == '324346' .OR. mOP == '324352' .OR. mOP == '324694' .OR. mOP == '324323'
      //IF mOP == '322471' .OR. mOP == '322488' .OR. mOP == '322494' .OR. mOP == '322502'
      //IF mOP == '325707' .OR. mOP == '325713' .OR. mOP == '325720' .OR. mOP == '325736' .OR. ;
      //   mOP == '325742' .OR. mOP == '325759' .OR. mOP == '325765' .OR. mOP == '325771' .OR. ;
      ///*  Cardiga 30/05/2019
      //IF   mOP == '284492' .OR. mOP == '287480' .OR. mOP == '289236' .OR. mOP == '293351' .OR.  mOP == '293522' .OR. ;
      //mOP == '293901' .OR. mOP == '294792' .OR. mOP == '297862' .OR. mOP == '298146' .OR.  mOP == '301641' .OR. ;
      //mOP == '302209' .OR. mOP == '302669' .OR. mOP == '302801' .OR. mOP == '304444' .OR.  mOP == '307201' .OR. ;
      //mOP == '310924' .OR. mOP == '311214' .OR. mOP == '311881' .OR. mOP == '311906' .OR.  mOP == '314388' .OR. ;
      //mOP == '314939' .OR. mOP == '315407' .OR. mOP == '315873' .OR. mOP == '316111' .OR.  mOP == '316298' .OR. ;
      //mOP == '316364' .OR. mOP == '317033' .OR. mOP == '317317' .OR. mOP == '318742' .OR.  mOP == '318877' .OR. ;
      //mOP == '320348' .OR. mOP == '321135' .OR. mOP == '321313' .OR. mOP == '322241' .OR.  mOP == '322287' .OR. ;
      //mOP == '322637' .OR. mOP == '323051' .OR. mOP == '323631' .OR. mOP == '323826' .OR.  mOP == '323980' .OR. ;
      //mOP == '324531' .OR. mOP == '325357' .OR. mOP == '325890' .OR. mOP == '326279' .OR.  mOP == '326285' .OR. ;
      //mOP == '326492' .OR. mOP == '327215' .OR. mOP == '327646'
      //
      //alert(mOP)
      //ENDIF
      //*/
      mCOD   :=SC2->C2_PRODUTO
      mLOCAL :=SC2->C2_LOCAL
      mDATA_E:=SC2->C2_DTENCER
      mANOM_E:=STR(YEAR(mDATA_E),4,0)+STRZERO(MONTH(mDATA_E),2,0)
      mDATA_F:=SC2->C2_DTFATUR
      mANOM_F:=STR(YEAR(mDATA_F),4,0)+STRZERO(MONTH(mDATA_F),2,0)
      mVFIM1 :=SC2->C2_VFIM1
      mGRAVA:=.F.
      IF mANOM_E > mANOM_I    && Encerrada em mes posterior ao processamanto do estoque
         DBSKIP()
         LOOP
      ENDIF
      DBSELECTAREA("SB1")
      SEEK "  "+mCOD
      IF FOUND()
         mUM   :=SB1->B1_UM
         mTIPO :=SB1->B1_TIPO
         mGRUPO:=SB1->B1_GRUPO
      ELSE
         MsgBox("Produto "+mCOD+" nao encontrado no Arquivo SB1!","ALERT")
         Return
      ENDIF
      DBSELECTAREA("SC2")
      IF mGRUPO == "OS09"    && OP Entreposto - não encerra mais automático
         DBSKIP()
         LOOP
      ENDIF
      IF !mGRUPO $ "OS05/OS10/OS13/OS06/OS08/OS12/OS16/"
         IF EMPTY(mDATA_E).AND. C2_ENCER=="N"
            DBSKIP()
            LOOP
         ENDIF
      ENDIF
      IF mVFIM1 == 0    && OP sem Movimento no mes
         DBSKIP()
         LOOP
      ENDIF
      IncProc()
      mDOC:=mOP
      mITEM:=SC2->C2_ITEM
      mQUANT:=SC2->C2_QUANT
      IF mQUANT < 1
         mQUANT:=1
      ENDIF
      mC_CUSTO:="9999"
      IF mGRUPO$"OS05/OS10/OS13/"       && OS de Imobilizado
         mC_CUSTO:="9993"
      ELSEIF mGRUPO=="OS01"   && OS de Maquinas
         mC_CUSTO:="9995"
      ELSEIF mGRUPO$"OS02/OS07/OS14/OS18/"   && OS de Pecas/Pertences
         mC_CUSTO:="9996"
      ELSEIF mGRUPO=="OS03"   && OS de Servs.Inds.
         mC_CUSTO:="9997"
      ELSEIF mGRUPO=="OS09"   && OS de Pecas/Entreposto - não encerra mais automático
         mC_CUSTO:="9998"
      ENDIF
      mTM:="501"
      mCF:="RE0"
      mCUNIT:=0
      IF mGRUPO+"/" $"OS01/OS02/OS07/OS14/OS18/OS03/OS04/OS11/OS20/OS17/OS19/OS09/"
         DBSELECTAREA("SB9")
         SEEK mLOCAL+mCOD+mLOCAL+DTOS(DATAFECH)
         IF FOUND()
            IF SB9->B9_QINI > 0
               mQUANT:=SB9->B9_QINI
            ENDIF
         ENDIF
         IF mANOM_E < mANOM_I  && COMPLEMENTO
            mQUANT:=1
         ENDIF
         GRAVA_PRO()
         IF mAnoM_F <= mAnoM_I    && OS Já FATURADA
            mGRAVA:=.T.
         ENDIF
         IF mANOM_E== mANOM_I .AND.mGRUPO<>"OS01"   && OS ENCERRADA NO MES
            mGRAVA:=.T.
            IF mGRUPO=="OS09"
               DBSELECTAREA("SB2")
               SEEK mLOCAL+mCOD+mLOCAL
               IF FOUND()
                  IF B2_QFIM > 0
                     mTM:="503"
                     mCF:="RE6"
                     mCUNIT:=0
                  ENDIF
               ENDIF
            ENDIF
         ENDIF
         IF mANOM_E < mANOM_I  && COMPLEMENTO
            PESQ_REQ()
            mQUANT:=1
            mGRAVA:=.T.
            *            IF mGRUPO=="OS01"
            DBSELECTAREA("SB9")
            SEEK mLOCAL+mCOD+mLOCAL+DTOS(DATAFECH)
            IF FOUND()
               IF SB9->B9_QINI > 0
                  mTM:="503"
                  mCF:="RE6"
                  mCUNIT:=0
               ENDIF
            ENDIF
            *           ENDIF
         ENDIF
         IF mGRUPO=="OS01" .AND. EMPTY(mDATA_F) && OS DE MAQUINA N/FATURADA
            mTM:="503"
            mCF:="RE6"
            mCUNIT:=0
            mGRAVA:=.T.
         ENDIF
         IF mGRAVA
            GRAVA_REQ()
         ENDIF
      ELSE
         GRAVA_PRO()
         GRAVA_REQ()
         DBSELECTAREA("SC2")
         reclock("SC2",.f.)
         sc2->c2_qtsegum:=sc2->c2_qtsegum+1
         msunlock()
      ENDIF
      DBSELECTAREA("SC2")
      DBSKIP()
   ENDDO
   Fech46()
Return
Static Function Fech46()
   ************************
   mOpcao:=2
   Close(oDlg1)
RETURN
***************************
Static FUNCTION GRAVA_PRO()
   RETURN
   DO WHILE .T.
      mNUMSEQ:=ProxNum()
      DBSELECTAREA("SD3")
      DBAPPEND()      && gravando producao
      IF NETERR()
         LOOP
      ENDIF
      SD3->D3_FILIAL  := mLOCAL
      SD3->D3_DOC     := mDOC
      SD3->D3_TM      := "100"
      SD3->D3_OP      := mOP+mITEM+"001"
      SD3->D3_COD     := mCOD
      SD3->D3_UM      := mUM
      SD3->D3_LOCAL   := mLOCAL
      SD3->D3_QUANT   := mQUANT
      SD3->D3_CF      := "PR0"
      SD3->D3_EMISSAO := mDATAIMP
      SD3->D3_GRUPO   := mGRUPO
      SD3->D3_USUARIO := "SIGA"
      SD3->D3_NUMSEQ  := mNUMSEQ
      SD3->D3_CHAVE   := "R0"
      SD3->D3_TIPO    := mTIPO
      SD3->D3_PARCTOT := "P"
      SD3->D3_DTFATUR := mDATA_F
      DBUNLOCK()
      DbSelectArea("SX6")
      IF .NOT. RecLock("SX6",.F.)
         MsgBox("N†o foi possivel efetuar o travamento de registro no arq. SX6 !","ALERT")
         EXIT
      ENDIF
      SX6->X6_CONTEUD:= mNUMSEQ
      DbUnlock()
      DbSelectArea("SD3")
      EXIT
   ENDDO
RETURN
Static FUNCTION PESQ_REQ()
   **************************
   DBSELECTAREA("SB9")
   mQINI:=0
   SEEK mLOCAL+mCOD   && C2_PRODUTO
   DO WHILE B9_FILIAL+SUBSTR(B9_COD,1,8) == mLOCAL+SUBSTR(mCOD,1,8) .AND. .NOT. EOF()
      mQINI:=B9_QINI
      SKIP
   ENDDO
   mQFIM:=0
   DBSELECTAREA("SB2")
   SEEK mLOCAL+mCOD   && C2_PRODUTO
   IF FOUND()
      mQFIM:=B2_QFIM
   ENDIF
   IF mQINI > 0 .OR. mQFIM >0
      mGRAVA:=.T.
      mQUANT:=mQINI+mQUANT
   ENDIF
RETURN
***************************
Static FUNCTION GRAVA_REQ()
   RETURN 
   DO WHILE .T.
      mNUMSEQ:=ProxNum()
      DBSELECTAREA("SD3")
      DBAPPEND()       && gravando requisicoes p/zerar estoque e
      IF NETERR()           && jogando no c.custo equivalente
         LOOP
      ENDIF
      SD3->D3_FILIAL  := mLOCAL
      SD3->D3_DOC     := mDOC
      SD3->D3_TM      := mTM
      SD3->D3_COD     := mCOD
      SD3->D3_UM      := mUM
      SD3->D3_LOCAL   := mLOCAL
      SD3->D3_QUANT   := mQUANT
      SD3->D3_CUNIT   := mCUNIT
      SD3->D3_CF      := mCF
      SD3->D3_EMISSAO := mDATAIMP
      SD3->D3_GRUPO   := mGRUPO
      SD3->D3_USUARIO := "SIGA"
      SD3->D3_NUMSEQ  := mNUMSEQ
      SD3->D3_CHAVE   := "E0"
      SD3->D3_TIPO    := mTIPO
      SD3->D3_CC      := mC_CUSTO
      DBUNLOCK()
      DbSelectArea("SX6")
      IF .NOT. RecLock("SX6",.F.)
         MsgBox("N†o foi possivel efetuar o travamento de registro no arq. SX6 !","ALERT")
         EXIT
      ENDIF
      SX6->X6_CONTEUD:= mNUMSEQ
      DbUnlock()
      DBSELECTAREA("SD3")
      EXIT
   ENDDO
RETURN
*Eof.: Proc.: C_EST46
************************
