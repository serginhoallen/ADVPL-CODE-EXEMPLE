//{IX} ================================================================================
//{IX} 000027 = User Function SPEED10(cSerie, cNotaIni, cNotaFim, dEmissaoI, dEmissaoF, cCancOK, cMsgFail)
//{IX} 000129 = Static Function UPDREG(cCancOK, cLote)
//{IX} ================================================================================
#include "protheus.ch"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED10.PRW                                                         ##
// Parâmetros: cSerie, cNotaIni, cNotaFim, dEmissaoI, dEmissaoF, cCancOK, cMsgFail ##
// ..........: > cSerie   : Filtro NFs (Serie)                                     ##
// ..........: > cNotaIni : Filtro NFs (NF Inicio)                                 ##
// ..........: > cNotaFim : Filtro NFs (NF Fim)                                    ##
// ..........: > dEmissaoI: Filtro NFs (Data Inicio)                               ##
// ..........: > dEmissaoF: Filtro NFs (Data Fim)                                  ##
// ..........: > cCancOK  : Retorno por referencia. Mensagem para usuario          ##
// ..........: > cMsgFail : Retorno por referencia. Erro ocorrido                  ##
// Retorno...: Nil                                                                 ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 19/02/2020                                                          ##
// Objetivo..: Programa responsavel por Cancelar Nota Fiscal de Servico. Se        ##
//           :  transmitido para a SPEEDLEEF, transmite cancelamento               ##
// ##################################################################################
// Chamada do SPEED08 - SP08CAN()
//	Processa( {|| U_SPEED10(MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, @cNotasOk, @cMsgErr) }, "Aguarde...", "Buscando Notas Fiscais...", .F. )

User Function SPEED10(cSerie, cNotaIni, cNotaFim, dEmissaoI, dEmissaoF, cCancOK, cMsgFail)
   Local aArea        := GetArea()
   Local cFunCham     := ProcName(1)
   Local cHoraInicio  := TIME()
   Local cWhere       := ""
   Local cSerieIni    := "   "
   Local cSerieFim    := "ZZZ"
   Local aRet         := Nil
   Local aNFSCANC     := {}
   Local cAuxText     := ""
   Private cAF3       := GetNextAlias()
   cCancOK  := ""
   cMsgFail := ""
   ConOut( "[INFO][SPEEDLEEFNFS][SPEED10][" + cFunCham + "] [" + DtoC( Date() ) + "] [" + U_SPEEDMS() + "] EXECUTANDO")
   cWhere := "%(SubString(SF3.F3_CFO,1,1) >= '5') AND SF3.F3_CODISS <> ''%"
   If !Empty(cSerie)
      cSerieIni := cSerie
      cSerieFim := cSerie
   EndIf
   BeginSql Alias cAF3
      COLUMN F3_ENTRADA AS DATE
      COLUMN F3_DTCANC AS DATE
      SELECT F3_FILIAL, F3_ENTRADA, F3_NFELETR, F3_CFO, F3_FORMUL, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_LOJA, F3_ESPECIE,
      F3_DTCANC,F3_CODNFE, F3_ISSSUB, F3_ISSMAT, F3_RECISS, F3_VALICM, F3_CODRSEF
      FROM %Table:SF3% SF3
      WHERE SF3.F3_FILIAL = %xFilial:SF3%
      AND SF3.F3_SERIE >= %Exp:cSerieIni%
      AND SF3.F3_SERIE <= %Exp:cSerieFim%
      AND SF3.F3_NFISCAL >= %Exp:cNotaIni%
      AND SF3.F3_NFISCAL <= %Exp:cNotaFim%
      AND SF3.F3_ENTRADA >= %Exp:dEmissaoI%
      AND SF3.F3_ENTRADA <= %Exp:dEmissaoF%
      AND SF3.F3_DTCANC = %Exp:Space(8)%
      AND %Exp:cWhere%
      AND SF3.%notdel%
   EndSql
   ProcRegua((cAF3)->(LASTREC()))
   (cAF3)->(Dbgotop())
   While (cAF3)->(!Eof())
      IncProc("Cancelamento Nota: " + (cAF3)->F3_NFISCAL)
      DbSelectArea("SF2")
      DbSetOrder(1)
      If DbSeek(xFilial("SF2")+(cAF3)->F3_NFISCAL+(cAF3)->F3_SERIE+(cAF3)->F3_CLIEFOR+(cAF3)->F3_LOJA)
         If !Empty((cAF3)->F3_CODRSEF)
            DbSelectArea("YA2")
            DbSetOrder(2)
            If DbSeek(xFilial("YA2")+(cAF3)->F3_NFISCAL+(cAF3)->F3_SERIE+(cAF3)->F3_CLIEFOR+(cAF3)->F3_LOJA)
               aNFSCANC := { SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA }
               If !Empty(cMsgFail := U_SLNFSRET(aRet := U_SLNFSCON(aNFSCANC)))
                  Exit
               Else
                  If Empty(cAuxText := AllTrim(Upper(aRet[1][2])))
                     Exit
                  EndIf
                  memowrit("C:\TEMP\RET54_CANCNFS.TXT",cAuxText)
                  If cAuxText == "CANCELADA"
                     If !UPDREG(@cCancOK)
                        cMsgFail := "Não foi possível cancelar Nota" + (cAF3)->F3_NFISCAL
                        Exit
                     EndIf
                  ElseIf cAuxText == "AUTORIZADA"
                     aNFSCANC := { AllTrim( STR(Val((cAF3)->F3_NFISCAL)) ), AllTrim( (cAF3)->F3_SERIE ), "1" }
                     If !Empty(cMsgFail := U_SLNFSRET(aRet := U_ITSPost(aNFSCANC, 12)))
                        Exit
                     Else
                        If (!Empty(aRet[1][1])) .And. (AT("HOMOLOGADO", Upper(aRet[1][3])) > 0)
                           If !UPDREG(@cCancOK, YA2->YA2_LOTE)
                              cMsgFail := "Não foi possível cancelar Nota" + (cAF3)->F3_NFISCAL
                              Exit
                           EndIf
                        EndIf
                     EndIf
                  Else
                     cMsgFail := "Cancelamento Nota: " + (cAF3)->F3_NFISCAL + CRLF
                     cMsgFail += "Situação na SPEED LEEF:" + cAuxText + CRLF
                     cMsgFail += "Apenas as notas com situação igual a AUTORIZADA são possiveis de cancelamento"
                     Exit
                  EndIf
               EndIf
            Else
               cMsgFail := "Não encontrado registro SPEED para a Nota" + (cAF3)->F3_NFISCAL
               Exit
            EndIf
         Else
            If !UPDREG(@cCancOK)
               cMsgFail := "Não foi possível cancelar Nota" + (cAF3)->F3_NFISCAL
               Exit
            EndIf
         EndIf
      EndIf
      (cAF3)->(dbSkip())
   EndDo
   (cAF3)->(dbCloseArea())
   If Empty(cCancOK) .And. Empty(cMsgFail)
      cMsgFail := "Não encontrado notas para o cancelamento"
   ElseIf !Empty(cCancOK) .And. !Empty(cMsgFail)
      cCancOK := "Uma ou mais notas não foram canceladas. " + CRLF
   ElseIf !Empty(cCancOK)
      cCancOK := Iif(Len(cCancOK) < 200, "Notas Canceladas: " + CRLF + cCancOK, "Notas Canceladas")
   EndIf
   ConOut( "[INFO][SPEEDLEEFNFS][SPEED10][" + cFunCham + "] [" + DtoC( Date() ) + "] [" + U_SPEEDMS() + "] - Tempo: " + ElapTime( cHoraInicio, TIME() ) )
   RestArea(aArea)
Return Nil

/*

Asiss 29/12/20 17:40

            cchv:=xfilial("YA1")+ (cAF3)->F3_SERIE + (cAF3)->F3_NFISCAL
            YA1->(DbSetOrder(1))
            If YA1->(DBSEEK(cchv))
	            U_SPEEDBAI(YA1->YA1_NRDOC, YA1->YA1_SPEED)
            endif




*/


Static Function UPDREG(cCancOK, cLote)
   Local aArea         := GetArea()
   Local lOk           := .T.
   Local aHeader       := {}
   Private lMsErroAuto := .F.
   Default cLote       := ""
   AAdd(aHeader, {"F2_DOC",   (cAF3)->F3_NFISCAL, NIL})
   AAdd(aHeader, {"F2_SERIE", (cAF3)->F3_SERIE,   NIL})
   Begin Transaction
      If !Empty(cLote)
         lOk := U_SLNFSDEL(cLote)
      EndIF
      If lOk
         MsExecAuto( {|x| MATA520(x)}, aHeader)
         If lMsErroAuto
            lOk := .F.
            If Empty(cCancOK)
               MostraErro()
            EndIF
            DisarmTran()
            Break
         Else
            If !Empty(cCancOK)
               cCancOK += ", "
            EndIf
            cCancOK += (cAF3)->F3_NFISCAL+(cAF3)->F3_SERIE
            /*
            if SF2->(DbSeek(xFilial("SF2")+(cAF3)->F3_NFISCAL+(cAF3)->F3_SERIE+(cAF3)->F3_CLIEFOR+(cAF3)->F3_LOJA))
               if Reclock("SF2",.F.)
                  SF2->F2_SLFLAG   := 'C'
                  MSUNLOCK()
               endif  
            endif
            */
         EndIf
      EndIf
   End Transaction
   RestArea(aArea)
Return lOk
            