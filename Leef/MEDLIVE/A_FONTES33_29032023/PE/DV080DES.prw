//{IX} ================================================================================
//{IX} 000014 = User Function DLGV001G()
//{IX} 000518 = Static Function VldVol(cPedido, nVol)
//{IX} 000546 = User Function DV080SCR()
//{IX} 000664 = User Function DV030PRD()
//{IX} 000674 = User Function DV080DES()
//{IX} ================================================================================
#include "protheus.ch"
#include "topconn.ch"
#include "apvt100.ch"

Static _aEtqLid := {}

User Function DLGV001G()
   Local aArea   := GetArea()
   Local aAreaSDB
   Local nRecno  := 0
   Local cFunExe   := PARAMIXB[1]
   Local nVolume  := 0
   Local cCodPro  := SDB->DB_PRODUTO
   Local cLoteOri  := SDB->DB_LOTECTL
   Local cSubLoteOri := SDB->DB_NUMLOTE
   Local nQtdTot  := SDB->DB_QUANT
   Local cLocal  := SDB->DB_LOCAL
   Local cLocaliz  := SDB->DB_LOCALIZ
   Local cPedido  := SDB->DB_DOC
   Local cTrans  := ""
   Local cUFCidade  := ""
   Local cQuery  := ""
   Local aZonas  := {}
   Local nZona   := 0
   Local cCodEtiDe  := ""
   Local cCodEtiAte := ""
   Local nQtdDiv  := 0
   Local nQtdSom  := 0
   Local nAviso  := 0
   Local lPedEtq  := .T.
   Local aEtiquetas := {}
   Local aEti   := {}
   //conout(cFunExe)
   //conout(SDB->DB_STATUS)
   //conout(SDB->DB_TAREFA)
   //conout(DC5->DC5_SERVIC)
   //DLENDERECA -
   //leio o vetor _aEtqLid e atualizo o endereco da CB0
   IF SDB->DB_STATUS $ '3'

      // Efetua a impressao das etiquetas no Apanhe, caso nao tenha ainda para o lote
      if alltrim(cFunExe) $ "DLGXABAST()" .and. (SDB->DB_QUANT - SDB->DB_QTDLID) > 0

         SBE->(DbSetOrder(1))
         SBE->(MsSeek(xFilial("SBE") + SDB->(DB_LOCAL+DB_LOCALIZ)))

         aEti := {}
         cQuery := "SELECT SDB.R_E_C_N_O_ RECNO, DB_QTDLID "
         cQuery += " FROM " + RetSqlTab("SDB,SBE")
         cQuery += " WHERE " + RetSqlCond("SDB,SBE")
         cQuery += "   AND DB_LOCAL   = BE_LOCAL "
         cQuery += "   AND DB_LOCALIZ = BE_LOCALIZ "
         cQuery += "   AND BE_CODZON  = '"+SBE->BE_CODZON+"'"
         cQuery += "   AND DB_ATUEST  = '"+SDB->DB_ATUEST+"'"
         cQuery += "   AND DB_SERVIC  = '"+SDB->DB_SERVIC+"'"
         cQuery += "   AND DB_TAREFA  = '"+SDB->DB_TAREFA+"'"
         cQuery += "   AND DB_ATIVID  = '"+SDB->DB_ATIVID+"'"
         cQuery += "   AND DB_DOC     = '"+SDB->DB_DOC+"'"
         cQuery += "   AND DB_ORIGEM  = '"+SDB->DB_ORIGEM+"'"
         cQuery += "   AND DB_RHFUNC  = '"+SDB->DB_RHFUNC+"'"
         cQuery += "   AND DB_RECHUM  = '"+SDB->DB_RECHUM+"'"
         cQuery += "   AND DB_DATAFIM = ''"
         cQuery += "   AND DB_ESTORNO <> 'S'"
         cQuery += "   ORDER BY DB_QTDLID, DB_PRODUTO, DB_LOCAL, DB_LOCALIZ "
         //conout(cQuery)
         TCQUERY cQuery NEW ALIAS "TRBETQ"

         DbSelectArea("TRBETQ")

         While !TRBETQ->(Eof())

            aADD(aEti,TRBETQ->RECNO)

            IF TRBETQ->DB_QTDLID > 0
               lPedEtq := .F.
               Exit
            endif

            TRBETQ->(DbSkip())
         End
         TRBETQ->(DbCloseArea())
         ////conout(Len(aEti))
         IF lPedEtq
            // Nao tirar pois é o posicionamento da rotina padrao
            aAreaSDB := SDB->(GetArea())
            nRecno := SDB->(Recno())
            nAviso := DLVTAviso("DLGV001G",'Deseja emitir as etiquetas dos produtos ?', {"Sim","Nao"})
            IF nAviso == 1
               aEtiquetas := {}
               For _xis := 1 to Len(aEti)
                  aRet := {}

                  SDB->(DbGoTo(aEti[_xis]))

                  nQtdTot := SDB->DB_QUANT
                  nQuant  := 0
                  nQtdSom := 0

                  SB8->(DbSetOrder(5))

                  SB1->(DbSetOrder(1))
                  SB1->(DBSeek(xFilial("SB1") + SDB->DB_PRODUTO ))

                  SB5->(DbSetOrder(1))
                  SB5->(DBSeek(xFilial("SB5") + SDB->DB_PRODUTO ))

                  DbSelectArea("DC8")
                  DC8->(DbSetOrder(1))
                  if DC8->(DBSeek(xFilial("DC8") + SDB->DB_ESTFIS ))
                     IF DC8->DC8_TPESTR == "2"
                        nQtdDiv := SB1->B1_QE
                     ELSEIF DC8->DC8_TPESTR == "1"
                        nQtdDiv := SB5->B5_QEL
                     ENDIF

                     IF nQtdDiv <= 0
                        VTBeep(2)
                        VTAlert("Parametros de Impressao de Etiquetas estao em branco. Etiquetas nao serao impressas.","Aviso",.T.)
                        nQtdSom := nQtdTot
                     endif

                     nQuant := nQtdTot / nQtdDiv
                     While nQtdSom < nQtdTot

                        nQtdSom += nQtdDiv
                        aRet  := {}

                        IF nQtdSom > nQtdTot
                           nQtdSom -= nQtdDiv
                           nQtdDiv := SB1->B1_QE
                           nQtdSom += nQtdDiv
                        endif

                        SB8->(DBSeek(xFilial("SB9") + SDB->DB_PRODUTO + SDB->DB_LOTECTL ))

                        aadd(aRet,SDB->DB_PRODUTO)   //1-codigo do produto
                        aadd(aRet,nQtdDiv)        //2-quantidade
                        aadd(aRet,__cUserID)      //3-codigo do usuario
                        aadd(aRet,SDB->DB_DOC)       //4-nota fiscal de entrada
                        aadd(aRet,SDB->DB_SERIE)     //5-serie da NF de entrada
                        aadd(aRet,SDB->DB_CLIFOR)    //6-codigo do fornecedor
                        aadd(aRet,SDB->DB_LOJA)      //7-Loja do fornecedor
                        aadd(aRet,"")        //8-Pedido de compra
                        aadd(aRet,SDB->DB_LOCALIZ)   //9-Localizacao
                        aadd(aRet,SDB->DB_LOCAL)     //10-Almoxarifado

                        aadd(aRet,"")           //11-OP
                        aadd(aRet,"")       //12-Numero de Sequencia
                        aadd(aRet,"")         //13-nota fiscal de SAIDA
                        aadd(aRet,"")        //14-serie da NF de SAIDA
                        aadd(aRet,"")       //15-codigo da etiqueta do cliente
                        aadd(aRet,SDB->DB_LOTECTL)   //16-Lote
                        aadd(aRet,"")         //17-Sub-Lote
                        aadd(aRet,SB8->B8_DTVALID)    //18-data de validade
                        aadd(aRet,"")           //19-centro de custo
                        aadd(aRet,"")        //20-Armazem Original
                        aadd(aRet,"")       //21-Codigo do Pallet
                        aadd(aRet,"")         //22-OP para qual o produto foi requisitado
                        aadd(aRet,"")       //23-Numero de Serie
                        aadd(aRet,"")        //24-Origem
                        aadd(aRet,"")        //25-CB0_ITNFE

                        // Grava a Etiqueta na CB0
                        cCodEti := CBGrvEti("01",aRet,nil)
                        aADD(aEtiquetas,cCodEti)
                        ////conout(cCodEti)
                        IF Empty(cCodEtiDe)
                           cCodEtiDe := cCodEti
                           cCodEtiAte:= cCodEti
                        else
                           cCodEtiAte := cCodEti
                        endif
                     End
                  endif
               next _xis

               // Dispara a impressao da Etiqueta
               IF Len(aEtiquetas) > 0
                  U_FB601ACD(DC5->DC5_CODIMP,cCodEtiDe,cCodEtiAte,aEtiquetas)
                  aEtiquetas  := {}
                  aRet     := {}
                  cCodEti  := ""
                  cCodEtiDe  := ""
                  cCodEtiAte := ""
               endif
            endif

            // Nao tirar pois é o posicionamento da rotina padrao
            SDB->(DbGoTo(nRecno))
            RestArea(aAreaSDB)
         endif

      elseif alltrim(cFunExe) $ "DLAPANHE()" .and. (SDB->DB_QUANT-SDB->DB_QTDLID) > 0


         SBE->(DbSetOrder(1))
         SBE->(MsSeek(xFilial("SBE") + SDB->(DB_LOCAL+DB_LOCALIZ)))

         aEti := {}
         cQuery := "SELECT SDB.R_E_C_N_O_ RECNO, DB_QTDLID "
         cQuery += " FROM " + RetSqlTab("SDB,SBE")
         cQuery += " WHERE " + RetSqlCond("SDB,SBE")
         cQuery += "   AND DB_LOCAL   = BE_LOCAL "
         cQuery += "   AND DB_LOCALIZ = BE_LOCALIZ "
         cQuery += "   AND BE_CODZON  = '"+SBE->BE_CODZON+"'"
         cQuery += "   AND DB_ATUEST  = '"+SDB->DB_ATUEST+"'"
         cQuery += "   AND DB_SERVIC  = '"+SDB->DB_SERVIC+"'"
         cQuery += "   AND DB_TAREFA  = '"+SDB->DB_TAREFA+"'"
         cQuery += "   AND DB_ATIVID  = '"+SDB->DB_ATIVID+"'"
         cQuery += "   AND DB_DOC     = '"+SDB->DB_DOC+"'"
         cQuery += "   AND DB_ORIGEM  = '"+SDB->DB_ORIGEM+"'"
         cQuery += "   AND DB_RHFUNC  = '"+SDB->DB_RHFUNC+"'"
         cQuery += "   AND DB_RECHUM  = '"+SDB->DB_RECHUM+"'"
         //cQuery += "   AND DB_STATUS  <> '1'"
         //cQuery += "   AND DB_QTDLID  = 0"
         cQuery += "   AND DB_ESTORNO <> 'S'"
         cQuery += "   ORDER BY DB_PRIORI "
         //conout(cQuery)
         TCQUERY cQuery NEW ALIAS "TRBETQ"

         DbSelectArea("TRBETQ")

         While !TRBETQ->(Eof())

            aADD(aEti,TRBETQ->RECNO)

            IF TRBETQ->DB_QTDLID > 0
               lPedEtq := .F.
               Exit
            endif

            TRBETQ->(DbSkip())
         End
         TRBETQ->(DbCloseArea())
         ////conout(Len(aEti))
         IF lPedEtq
            // Nao tirar pois é o posicionamento da rotina padrao
            aAreaSDB:= SDB->(GetArea())
            nRecno  := SDB->(Recno())
            // =====================================
            // Machado Leef 26/09/19 - chamado 43785
            //aADD(aEti,SDB->(Recno()))
            //nAviso := DLVTAviso("DLGV001G",'Deseja emitir as etiquetas de produto do pedido ' + SDB->DB_DOC + ' ?', {"Sim","Nao"})
            // =====================================
            nAviso:=2
            IF nAviso == 1
               aEtiquetas  := {}
               For _xis1 := 1 to Len(aEti)
                  aRet   := {}

                  SDB->(DbGoTo(aEti[_xis1]))
                  ////conout(aEti[_xis1])

                  nQtdTot := SDB->DB_QUANT
                  nQuant  := 0
                  nQtdSom := 0

                  SB8->(DbSetOrder(5))

                  SB1->(DbSetOrder(1))
                  SB1->(DBSeek(xFilial("SB1") + SDB->DB_PRODUTO ))

                  SB5->(DbSetOrder(1))
                  SB5->(DBSeek(xFilial("SB5") + SDB->DB_PRODUTO ))

                  DbSelectArea("DC8")
                  DC8->(DbSetOrder(1))
                  if DC8->(DBSeek(xFilial("DC8") + SDB->DB_ESTFIS ))
                     IF DC8->DC8_TPESTR == "2"
                        nQtdDiv := SB1->B1_QE
                     ELSEIF DC8->DC8_TPESTR == "1"
                        nQtdDiv := SB5->B5_QEL
                     ENDIF

                     IF nQtdDiv <= 0
                        VTBeep(2)
                        VTAlert("Parametros de Impressao de Etiquetas estao em branco. Etiquetas nao serao impressas.","Aviso",.T.)
                        nQtdSom := nQtdTot
                     endif

                     nQuant := nQtdTot / nQtdDiv
                     While nQtdSom < nQtdTot

                        nQtdSom  += nQtdDiv
                        aRet   := {}

                        IF nQtdSom > nQtdTot
                           nQtdSom -= nQtdDiv
                           nQtdDiv := SB1->B1_QE
                           nQtdSom += nQtdDiv
                        endif

                        SB8->(DBSeek(xFilial("SB9") + SDB->DB_PRODUTO + SDB->DB_LOTECTL ))

                        aadd(aRet,SDB->DB_PRODUTO)   //1-codigo do produto
                        aadd(aRet,nQtdDiv)        //2-quantidade
                        aadd(aRet,__cUserID)      //3-codigo do usuario
                        aadd(aRet,SDB->DB_DOC)       //4-nota fiscal de entrada
                        aadd(aRet,SDB->DB_SERIE)     //5-serie da NF de entrada
                        aadd(aRet,SDB->DB_CLIFOR)    //6-codigo do fornecedor
                        aadd(aRet,SDB->DB_LOJA)      //7-Loja do fornecedor
                        aadd(aRet,"")        //8-Pedido de compra
                        aadd(aRet,SDB->DB_LOCALIZ)   //9-Localizacao
                        aadd(aRet,SDB->DB_LOCAL)     //10-Almoxarifado

                        aadd(aRet,"")           //11-OP
                        aadd(aRet,"")       //12-Numero de Sequencia
                        aadd(aRet,"")         //13-nota fiscal de SAIDA
                        aadd(aRet,"")        //14-serie da NF de SAIDA
                        aadd(aRet,"")       //15-codigo da etiqueta do cliente
                        aadd(aRet,SDB->DB_LOTECTL)   //16-Lote
                        aadd(aRet,"")         //17-Sub-Lote
                        aadd(aRet,SB8->B8_DTVALID)    //18-data de validade
                        aadd(aRet,"")           //19-centro de custo
                        aadd(aRet,"")        //20-Armazem Original
                        aadd(aRet,"")       //21-Codigo do Pallet
                        aadd(aRet,"")         //22-OP para qual o produto foi requisitado
                        aadd(aRet,"")       //23-Numero de Serie
                        aadd(aRet,"")        //24-Origem
                        aadd(aRet,"")        //25-CB0_ITNFE

                        // Grava a Etiqueta na CB0
                        cCodEti := CBGrvEti("01",aRet,nil)
                        aADD(aEtiquetas,cCodEti)
                        ////conout(cCodEti)
                        IF Empty(cCodEtiDe)
                           cCodEtiDe := cCodEti
                           cCodEtiAte:= cCodEti
                        else
                           cCodEtiAte := cCodEti
                        endif

                     End

                  endif
               next _xis1

               // Dispara a impressao da Etiqueta
               IF Len(aEtiquetas) > 0
                  U_FB601ACD(DC5->DC5_CODIMP,cCodEtiDe,cCodEtiAte,aEtiquetas)
                  cCodEtiDe := ""
                  cCodEtiAte:= ""
                  aRet := {}
                  aEtiquetas := {}
               endif

            endif

            // Nao tirar pois é o posicionamento da rotina padrao
            SDB->(DbGoTo(nRecno))
            RestArea(aAreaSDB)

         endif

         // Mostra o numero de Zonas antes da Conferencia Cega
      elseif Alltrim(cFunExe) == "DLCONFSAI()"
         aZonas := {}
         cQuery := "SELECT BE_CODZON, DB_LOCAL, DB_LOCALIZ "
         cQuery += " FROM " + RetSqlTab("SDB,SBE")
         cQuery += " WHERE " + RetSqlCond("SDB,SBE")
         cQuery += "   AND DB_LOCAL = BE_LOCAL "
         cQuery += "   AND DB_LOCALIZ = BE_LOCALIZ "
         cQuery += "   AND DB_DOC = '"+cPedido+"'"
         cQuery += "   AND DB_ATUEST = 'N'"
         cQuery += "   AND DB_ESTORNO <> 'S'"
         cQuery += "   AND DB_TAREFA = '014'"
         cQuery += " GROUP BY BE_CODZON, DB_LOCAL, DB_LOCALIZ"
         cQuery += " ORDER BY BE_CODZON, DB_LOCAL, DB_LOCALIZ"

         TCQUERY cQuery NEW ALIAS "TRBZON"

         DbSelectArea("TRBZON")

         While !TRBZON->(Eof())

            nPos := aScan(aZonas,TRBZON->BE_CODZON)
            IF nPos == 0
               aADD(aZonas, TRBZON->BE_CODZON)
               nPos := Len(aZonas)
            endif

            IF cLocal == TRBZON->DB_LOCAL .and. cLocaliz == TRBZON->DB_LOCALIZ
               nZona := nPos
            endif

            TRBZON->(DbSkip())
         End
         TRBZON->(DbCloseArea())

         aTela  := Vtsave()
         VtClear
         DLVTCabec("_ConferenciaCega_",.F.,.F.,.T.)
         @ 01,00 VTSay PadR('Pedido', VTMaxCol())
         @ 02,00 VTSay cPedido
         @ 03,00 VTSay SubStr('Zona',1, VTMaxCol())
         @ 04,00 VTSay cValtoChar(nZona) + "/" + cValtoChar(Len(aZonas))
         @ 05,00 VTSay "Confira as Zonas"
         DLVTRodaPe()

         VTRestore(,,,,aTela)

      endif

   elseIF SDB->DB_STATUS $ '1'

      if alltrim(cFunExe) == "DLAPANHE()"
         cQuery := "SELECT BE_CODZON, DB_LOCAL, DB_LOCALIZ "
         cQuery += " FROM " + RetSqlTab("SDB,SBE")
         cQuery += " WHERE " + RetSqlCond("SDB,SBE")
         cQuery += "   AND DB_LOCAL = BE_LOCAL "
         cQuery += "   AND DB_LOCALIZ = BE_LOCALIZ "
         cQuery += "   AND DB_DOC = '"+cPedido+"'"
         cQuery += "   AND DB_ATUEST = 'N'"
         cQuery += "   AND DB_ESTORNO <> 'S'"
         cQuery += "   AND DB_TAREFA = '015'"
         cQuery += " GROUP BY BE_CODZON, DB_LOCAL, DB_LOCALIZ"
         cQuery += " ORDER BY BE_CODZON, DB_LOCAL, DB_LOCALIZ"

         TCQUERY cQuery NEW ALIAS "TRBZON"

         DbSelectArea("TRBZON")

         While !TRBZON->(Eof())

            nPos := aScan(aZonas,TRBZON->BE_CODZON)
            IF nPos == 0
               aADD(aZonas, TRBZON->BE_CODZON)
               nPos := Len(aZonas)
            endif

            IF cLocal == TRBZON->DB_LOCAL .and. cLocaliz == TRBZON->DB_LOCALIZ
               nZona := nPos
            endif

            TRBZON->(DbSkip())
         End
         TRBZON->(DbCloseArea())

         //Gera Ordem de Separacao
         U_FB207FAT(xFilial("SC9"), cPedido)

         SC5->(DbSetOrder(1))
         SC5->(MsSeek(xFilial("SC5") + Left(cPedido,Len(SC5->C5_NUM))))

         IF SC5->C5_TIPO $ "DB"
            SA2->(DbSetOrder(1))
            SA2->(MsSeek(xFilial("SA2") + SC5->C5_CLIENTE + SC5->C5_LOJACLI))
            cUFCidade := SA2->A2_EST + "-" + Alltrim(SA2->A2_MUN)
         else
            SA1->(DbSetOrder(1))
            SA1->(MsSeek(xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI))
            cUFCidade := SA1->A1_EST + "-" + Alltrim(SA1->A1_MUN)
         endif

         IF !Empty(SC5->C5_TRANSP)
            SA4->(DbSetOrder(1))
            SA4->(MsSeek(xFilial("SA4") + SC5->C5_TRANSP))
            cTrans := Alltrim(SA4->A4_NOME)
         endif

         aTela  := Vtsave()

         VtClear
         DLVTCabec("___Finalizacao___",.F.,.F.,.T.)
         @ 01,00 VTSay PadR('Pedido '+cPedido, VTMaxCol())
         @ 02,00 VTSay SubStr('Zona '+cValtoChar(nZona) + "/" + cValtoChar(Len(aZonas)),1, VTMaxCol())
         @ 03,00 VTSay SubStr(cTrans,1, VTMaxCol())
         @ 04,00 VTSay SubStr(cUFCidade,1, VTMaxCol())
         @ 05,00 VTSay "Identifique os"
         @ 06,00 VTSay "Volumes"
         DLVTRodaPe()

         VTRestore(,,,,aTela)

      elseif Alltrim(cFunExe) == "DLCONFSAI()"

         dbselectarea("SB1")
         SB1->(DbSetOrder(1))
         SB1->(DBSeek(xFilial("SB1") + cCodPro ))

         dbselectarea("SB5")
         SB5->(DbSetOrder(1))

         aTela  := Vtsave()

         While .t.
            cEtiqueta := Space(20)

            VtClear
            DLVTCabec("_Numero de Volumes_",.F.,.F.,.T.)
            @ 01,00 VTSay PadR('Pedido', VTMaxCol()) //'Pegue o Produto'
            @ 02,00 VTSay cPedido
            @ 04,00 VTSay SubStr('Informe o numero deVolumes',1, VTMaxCol())
            @ 05,00 VTSay SubStr('Informe o numero deVolumes',VTMaxCol()+1)
            @ 06,00 VTGet nVolume Pict "@e 999" Valid VldVol(cPedido, nVolume)
            VTRead
            If VtLastKey() == 27 .or. nVolume > 0
               Exit
            Endif
         Enddo
         VTRestore(,,,,aTela)

      endif
   endif

   RestArea(aArea)
Return



Static Function VldVol(cPedido, nVol)
   Local lRet := .T.

   IF nVol <= 0
      VTBeep(2)
      VTAlert("Numero de Volumes deve ser informado.","Aviso",.T.)
      lRet := .F.
   endif

   IF lRet
      DbSelectArea("SC9")
      DbSetOrder(1)
      SC9->(MsSeek(xFilial("SC9") + SubStr(cPedido,1,Len(SC9->C9_PEDIDO))))
      While !SC9->(Eof()) .and. SC9->(C9_FILIAL+C9_PEDIDO) == xFilial("SC9") + SubStr(cPedido,1,Len(SC9->C9_PEDIDO))

         IF Empty(SC9->C9_NFISCAL)
            RecLock("SC9",.F.)
            SC9->C9_MQTDVOL := nVol
            MsUnLock()
         Endif

         SC9->(DbSkip())
      End
   endif

Return lRet


User Function DV080SCR()
   Local aArea  := GetArea()
   Local aRet   := {}
   Local nQuant  := 0
   Local cCodEti := ""
   Local cCodEtiDe := ""
   Local cCodEtiAte:= ""
   Local nQtdTot := SDB->DB_QUANT
   Local nQtdDiv := 0
   Local nQtdSom := 0
   Local cEtiqueta
   Local aTela
   Local aEtiquetas:= {}

   dbselectarea("SD1")
   SD1->(DbSetOrder(1))

   dbselectarea("SB1")
   SB1->(DbSetOrder(1))
   SB1->(DBSeek(xFilial("SB1") + SDB->DB_PRODUTO ))

   dbselectarea("SB5")
   SB5->(DbSetOrder(1))

   if SDB->DB_ATUEST == "N"
      IF  SDB->DB_ORIGEM == "SD1" .OR. (SDB->DB_ORIGEM = "SD3" .AND. SDB->DB_TM = "401")

         IF SDB->DB_ORIGEM == "SD1"
            VTAlert("Imprimindo etiquetas de Entrada.","Aviso",.T.)
         ELSE
            VTAlert("Imprimindo etiquetas de Mov.Internas.","Aviso",.T.)
         EndIF
         //IF nAviso == 1
         dbselectarea("DC8")
         DC8->(DbSetOrder(1))
         if DC8->(DBSeek(xFilial("DC8") + SDB->DB_ESTDES ))
            IF DC8->DC8_TPESTR == "2"
               nQtdDiv := SB1->B1_QE
            ELSEIF DC8->DC8_TPESTR == "1"
               SB5->(DBSeek(xFilial("SB5") + SDB->DB_PRODUTO ))
               nQtdDiv := SB5->B5_QEL
            ENDIF

            IF nQtdDiv <= 0
               VTBeep(2)
               VTAlert("Parametros de Impressao de Etiquetas estao em branco. Etiquetas nao serao impressas.","Aviso",.T.)
               nQtdSom := nQtdTot
            endif

            nQuant := nQtdTot / nQtdDiv
            While nQtdSom < nQtdTot

               nQtdSom += nQtdDiv
               aRet  := {}

               IF nQtdSom > nQtdTot
                  nQtdSom -= nQtdDiv
                  nQtdDiv := SB1->B1_QE
                  nQtdSom += nQtdDiv
               endif

               SD1->(DBSeek(xFilial("SD1") + SDB->DB_DOC + SDB->DB_SERIE + SDB->DB_CLIFOR + SDB->DB_LOJA + SDB->DB_PRODUTO + SDB->DB_ITEM  ))

               aadd(aRet,SDB->DB_PRODUTO)  //1-codigo do produto
               aadd(aRet,nQtdDiv)       //2-quantidade
               aadd(aRet,__cUserID)     //3-codigo do usuario
               aadd(aRet,SDB->DB_DOC)      //4-nota fiscal de entrada
               aadd(aRet,SDB->DB_SERIE)    //5-serie da NF de entrada
               aadd(aRet,SDB->DB_CLIFOR)   //6-codigo do fornecedor
               aadd(aRet,SDB->DB_LOJA)     //7-Loja do fornecedor
               aadd(aRet,"")       //8-Pedido de compra
               aadd(aRet,SDB->DB_ENDDES)      //9-Localizacao
               aadd(aRet,SDB->DB_LOCAL)    //10-Almoxarifado

               aadd(aRet,"")          //11-OP
               aadd(aRet,"")      //12-Numero de Sequencia
               aadd(aRet,"")        //13-nota fiscal de SAIDA
               aadd(aRet,"")       //14-serie da NF de SAIDA
               aadd(aRet,"")      //15-codigo da etiqueta do cliente
               aadd(aRet,SDB->DB_LOTECTL)  //16-Lote
               aadd(aRet,"")        //17-Sub-Lote
               aadd(aRet,SD1->D1_DTVALID)  //18-data de validade
               aadd(aRet,"")          //19-centro de custo
               aadd(aRet,"")       //20-Armazem Original
               aadd(aRet,"")      //21-Codigo do Pallet
               aadd(aRet,"")        //22-OP para qual o produto foi requisitado
               aadd(aRet,"")      //23-Numero de Serie
               aadd(aRet,"")       //24-Origem
               aadd(aRet,"")       //25-CB0_ITNFE

               // Grava a Etiqueta na CB0
               cCodEti := CBGrvEti("01",aRet,nil)
               aADD(aEtiquetas,cCodEti)
               IF Empty(cCodEtiDe)
                  cCodEtiDe := cCodEti
                  cCodEtiAte:= cCodEti
               else
                  cCodEtiAte := cCodEti
               endif

            End
            // Dispara a impressao da Etiqueta
            IF !Empty(cCodEtiDe)
               U_FB601ACD(DC5->DC5_CODIMP,cCodEtiDe,cCodEtiAte,aEtiquetas)
               aEtiquetas := {}
            endif

         endif
         //endif
      endif
   endif


   RestArea(aArea)
return



User Function DV030PRD()

   Local cEtq := PARAMIXB[1]

   aADD(_aEtqLid, cEtq)

Return NIL



User Function DV080DES()



Return .T.

