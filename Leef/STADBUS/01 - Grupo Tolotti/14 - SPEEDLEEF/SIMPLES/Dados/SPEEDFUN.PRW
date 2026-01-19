//{IX} ================================================================================
//{IX} 000055 = User function SPEEDRET(aSpeedRet, nTipo)
//{IX} 000098 = User Function SPEEDTMB()
//{IX} 000143 = User Function SPEEDTIT(cNumDoc)
//{IX} 000173 = Static Function SPEEDNUM(cTexto)
//{IX} 000205 = User Function SPEEDGTMP(logGrav)
//{IX} 000236 = Static Function criaTemp(cAlias)
//{IX} 000255 = User Function SPEEDPV()
//{IX} 000295 = User Function SPEEDGRE(logGrav)
//{IX} 000318 = User Function SPEEDPRM()
//{IX} 000338 = User Function SPEEDREV()
//{IX} 000376 = User Function SPEEDRRE(aSpeedRet)
//{IX} 000401 = User Function SPEEDIRM(aSpeedRet)
//{IX} 000463 = User Function SPEEDENV(aCodigos, nTipo, cNumDoc)
//{IX} 000481 = User Function SPEEDSIT(cCodigo)
//{IX} 000494 = User Function SPEEDUPF(cNumDoc, lAtuID, lLimpa)
//{IX} 000534 = User Function SPEEDPDF(cArquivo)
//{IX} 000554 = User Function SPEEDSX1(aPerg, cPerg)
//{IX} 000613 = User Function SPEEDUPD(cSit, cSiSL)
//{IX} 000634 = User Function SPEEDDEL(cNumDoc)
//{IX} 000657 = User Function SPEEDBAI(cNumDoc, cIdSpeed, lMsgErro)
//{IX} 000721 = User Function SPEEDREG(cNossoNumero)
//{IX} 000771 = User Function SPEEDJA(cSeekSE1)
//{IX} 000790 = User Function SPEEDLEG()
//{IX} 000803 = User Function SPEEDTFI(oTabela, cAlias)
//{IX} ================================================================================
#INCLUDE "TOTVS.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEEDFUN.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  () Ponto de Entrada                      ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 25/11/2019                                                          ##
// Objetivo..: Funções genericas ultizadas no SPEED Leef                           ##
//           :                                                                     ##
// ##################################################################################
// SPEEDRET():
// Objetivo:
// ** Formatar texto para informar ao usuário situação do título transmitido (Inclusão Boleto/Envio Remessa)
// Função usada na transmissão de um título unico
// Parametros:
// ** aSpeedRet: Array de retorno da função de transmissão (Array de um elemento)
// ** [nTipo]  : Tipo retorno (1 = Inclusão Boleto; 2 = Envio Remessa; 3 = Inclusão e Envio de Remessa)
// Retorno:
// ** Retorna array com informações para o MsgBox()
User function SPEEDRET(aSpeedRet, nTipo)
   Local cMsgRet
   Local cTipRet := "ALERT"
   Local cTitMsg := "SPEED Leef"
   Local aTitulo
   Default nTipo := 1
   MemoWrite("C:\TOTVS\ENTRADA_RETORNO_ASSIS.TXT",varinfo("aSpeedRet",aSpeedRet))
   If ValType(aSpeedRet) == "C"
      cMsgRet := aSpeedRet
   ElseIf ValType(aSpeedRet) == "A" .AND. !('Error'$aSpeedRet[1][1])
      MemoWrite("C:\TOTVS\RETORNO_ASSIS.TXT",varinfo("aSpeedRet",aSpeedRet))
      If nTipo == 1
         If AllTrim(aSpeedRet[1][1]) == ""
            cMsgRet := "Transmissão " + CRLF
         Else
            aTitulo := U_SPEEDTIT(aSpeedRet[1][1])
            cMsgRet := "Transmissão do Título: " + aTitulo[3] + "/" + aTitulo[2] /* + " - " + aTitulo[4] */ + CRLF
         EndIf
      ElseIf nTipo == 2
         cMsgRet := CRLF + "Envio de Remessa:" + CRLF
      ElseIf nTipo == 3
         aTitulo := U_SPEEDTIT(aSpeedRet[1][1])
         cMsgRet := "Transmissão e Envio de Remessa " + CRLF
         cMsgRet += "Título: " + aTitulo[3] + " " + aTitulo[2] + " " + aTitulo[4] + CRLF
      Else
         Return {cMsgRet, cTipRet, cTitMsg}
      EndIf
      cMsgRet += Replicate("-", 35) + CRLF
      If AT(" ", AllTrim(aSpeedRet[1][2])) > 0
         cMsgRet += "Mensagem: " + AllTrim(U_LFRemEsp(aSpeedRet[1][2])) + CRLF
      EndIf
      //
     // cMsgRet += "Situação: " + U_SPEEDSIT(aSpeedRet[1][3])
      cTipRet := Iif(aSpeedRet[1][4], "INFO", "ALERT")
   Else
      cMsgRet := "Ocorreu um erro ao tentar transmitir título."
   EndIf
Return {cMsgRet, cTipRet, cTitMsg}
// SPEEDTMB():
// Objetivo:
// ** Mostrar tela com situação dos titulos transmitidos (com base na tabela temporaria SPEED)
// Função ultilizada na transmissão de varios títulos
// Parametros:
// ** Nil
// Retorno:
// ** Nil
User Function SPEEDTMB()
   Local aAlias   := GetArea()
   Local cAlias   := "SPEED"
   Local aLista   := {}
   Local oDlg
   Local OList
   Local nLista   := 2
   Local aTitulo
   Local cSitTit  := ""
   Local cMsgRet  := ""
   If ChkFile(cAlias, .T.)
      DbSelectArea(cAlias)
      DbGotop()
      While !Eof()
         aTitulo := U_SPEEDTIT((cAlias)->TITULO)
         cSitTit := (cAlias)->SITUACAO
         cMsgRet := AllTrim((cAlias)->IDSPEED)
         cMsgRet := Iif(AT(" ", cMsgRet) > 0, StrTran(cMsgRet, CRLF, " "), " ")
         AADD( aLista, { aTitulo[2], aTitulo[3], aTitulo[4], cSitTit, cMsgRet } )
         Reclock(cAlias,.F.)
         DbDelete()
         Msunlock()
         (cAlias)->(DBSKIP())
      EndDo
      If Len(aLista) > 0
         oDlg := MSDialog():New(0, 0, 260, 730, "Títulos Transmitidos para SPeed Leef",,,,,,,,,.T.)
         @ 005, 005 LISTBOX OList VAR nLista FIELDS HEADER 'Pref', 'Num', 'Parc', 'Situação', 'Problema' COLSIZES 20, 40, 20, 40, 250 PIXEL SIZE 360, 100 OF oDlg
         @ 110, 005 BUTTON oBtOK PROMPT "OK" SIZE 040, 015 ACTION (oDlg:End()) OF oDlg PIXEL
         OList:SetArray(aLista)
         OList:Bline := {|| { aLista[OList:nAt, 1], aLista[OList:nAt, 2], aLista[OList:nAt, 3], aLista[OList:nAt, 4], aLista[OList:nAt, 5] }}
         oDlg:lCentered := .T.
         oDlg:Activate()
      EndIf
      DBCloseArea()
   EndIf
   RestArea(aAlias)
Return
// SPEEDTIT():
// Objetivo:
// ** Retornar informações de um titulo cadastrado na YA1
// Parametros:
// ** cNumDoc: Numero de Documento cadastrado na YA1,
//    ou string referente ao indice 1 da tabela SE1
// Retorno:
// ** Retorna array com informações do titulo
User Function SPEEDTIT(cNumDoc)
   Local aAlias   := GetArea()
   Local cAYa1    := "YA1"
   Local cFilTit  := ""
   Local cPrefixo := ""
   Local cTitulo  := ""
   Local cParcela := ""
   Local cTipo    := ""
   If !Empty(cNumDoc)
      dbSelectArea(cAYa1)
      dbSetOrder(3)
      If dbSeek(xFilial(cAYa1)+cNumDoc)
         cFilTit  := AllTrim((cAYa1)->YA1_FILIAL)
         cPrefixo := AllTrim((cAYa1)->YA1_PREFIX)
         cTitulo  := AllTrim((cAYa1)->YA1_NUM)
         cParcela := AllTrim((cAYa1)->YA1_PARCEL)
         cTipo    := AllTrim((cAYa1)->YA1_TIPO)
      Else
         Return SPEEDNUM(cNumDoc)
      EndIf
   EndIf
   RestArea(aAlias)
Return {cFilTit, cPrefixo, cTitulo, cParcela, cTipo}
// SPEEDNUM():
// Objetivo:
// ** Formatar texto de acordo com sua informação: Filial, Prefixo, Titulo, Parcela e Tipo
// Parametros:
// ** cTexto: Texto referente a primeira posição do array de retono da transmissão do boleto.
// Retorno:
// ** Retorna array com informações do titulo
Static Function SPEEDNUM(cTexto)
   Local cFilTit  := ""
   Local cPrefixo := ""
   Local cTitulo  := ""
   Local cParcela := ""
   Local cTipo    := ""
   Local nCort    := 1
   Local nTamFil
   Local nTamPre
   Local nTamcTit
   Local nTamcPar
   Local nTamcTip
   If !Empty(cTexto) .And. Len(AllTrim(cTexto)) > 5
      nTamFil  := TamSx3("E1_FILIAL")[1]
      nTamPre  := TamSx3("E1_PREFIXO")[1]
      nTamcTit := TamSx3("E1_NUM")[1]
      nTamcPar := TamSx3("E1_PARCELA")[1]
      nTamcTip := TamSx3("E1_TIPO")[1]
      cFilTit  := AllTrim(Substr(cTexto, nCort, nTamFil)); nCort += nTamFil
      cPrefixo := AllTrim(Substr(cTexto, nCort, nTamPre)); nCort += nTamPre
      cTitulo  := AllTrim(Substr(cTexto, nCort, nTamcTit)); nCort += nTamcTit
      cParcela := AllTrim(Substr(cTexto, nCort, nTamcPar)); nCort += nTamcPar
      cTipo    := AllTrim(Substr(cTexto, nCort, nTamcTip))
   EndIf
Return {cFilTit, cPrefixo, cTitulo, cParcela, cTipo}
// SPEEDGTMP():
// Objetivo:
// ** Gravar em tabela temporaria o retorno da transmissão do boleto
// Parametros:
// ** logGrav: Array/String retono da tramissão do boleto. String precisa estar posicionado na SE1
// Retorno:
// ** Nil
User Function SPEEDGTMP(logGrav)
   Local aAlias  := GetArea()
   Local cAlias  := "SPEED"
   If VALTYPE(logGrav) $ "C|A"
      If !ChkFile(cAlias,.T.)
         criaTemp(cAlias)
      EndIf
      DbSelectArea(cAlias)
      RecLock(cAlias,.T.)
      If VALTYPE(logGrav) == "C"
         // ## Erro antes de transmitir título para a tecno (FONTE SPEED01)
         // ## (Está posicionado na SE1).
         (cAlias)->TITULO   := SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
         (cAlias)->IDSPEED  := logGrav
         (cAlias)->SITUACAO := "PROTHEUS"
      Else
         (cAlias)->TITULO   := logGrav[1][1]
         (cAlias)->IDSPEED  := logGrav[1][2]
         (cAlias)->SITUACAO := U_SPEEDSIT(logGrav[1][3])
      EndIf
      MsUnlock()
   EndIf
   RestArea(aAlias)
Return
// criaTemp():
// Objetivo:
// ** Criar tabela temporaria
// Parametros:
// ** cAlias: Alias para criar tabela temporaria
// Retorno:
// ** Nil
Static Function criaTemp(cAlias)
   Local oTable
   Local aFields := {}
   oTable := FWTemporaryTable():New(cAlias, /*aFields*/)
   aAdd(aFields, {"TITULO"  , "C", 20 , 0})
   aAdd(aFields, {"IDSPEED" , "C", 100, 0}) // Pode retornar mensagem de erro
   aAdd(aFields, {"SITUACAO", "C", 10 , 0})
   oTable:SetFields(aFields)
   oTable:AddIndex("01", {"TITULO"} )
   oTable:Create()
Return
// SPEEDPV():
// Objetivo:
// ** Posiciona no titulo a partir do pedido de venda (SC5) para
// ** a transmissão e/ou impressão de boleto
// Parametros:
// ** Nil
// Retorno:
// ** Nil
User Function SPEEDPV()
   Local aAlias    := GetArea()
   Local cTitTela  := "Impressão de Boleto Speed Leef"
   Local cSeek  := ""
   Local lOk       := .F.
   If Alias() != "SC5"
      Return
   EndIf
   If !Empty(SC5->C5_NOTA)
      dbSelectArea("SF2")
      dbSetOrder(1)
      If dbSeek(xFilial("SF2")+SC5->C5_NOTA+SC5->C5_SERIE+SC5->C5_CLIENT+SC5->C5_LOJACLI)
         cSeek := xFilial("SE1")
         cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
         cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
         cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
         cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
         cSeek += PadR( " "            , TamSX3("E1_PARCELA")[01])
         cSeek += "NF"
         dbSelectArea("SE1")
         dbSetOrder(2)
         If dbSeek(cSeek)
            U_SPEED02()
            lOk := .T.
         EndIf
      EndIf
   EndIf
   If !lOk
      MsgBox("Título não encontrado.", cTitTela, "ALERT")
   EndIf
   RestArea(aAlias)
Return
// SPEEDGRE():
// Objetivo:
// ** Gravar em tabela temporaria o retorno da transmissão do
// ** boleto para posteriormente enviar remessa
// Parametros:
// ** logGrav: Array retono da tramissão do boleto
// Retorno:
// ** Nil
User Function SPEEDGRE(logGrav)
   Local aAlias   := GetArea()
   Local cAlias  := "SPEEDREM"
   If VALTYPE(logGrav) == "A"
      If !ChkFile(cAlias,.T.)
         criaTemp(cAlias)
      EndIf
      DbSelectArea(cAlias)
      RecLock(cAlias,.T.)
      (cAlias)->TITULO  := logGrav[1][1]
      (cAlias)->IDSPEED := logGrav[1][2]
      MsUnlock()
   EndIf
   RestArea(aAlias)
Return
// SPEEDPRM():
// Objetivo:
// ** Verifica se existe tabela temporaria com titulos
// ** para o envio de remessa
// Parametros:
// ** Nil
// Retorno:
// ** True / False
User Function SPEEDPRM()
   Local aAlias := GetArea()
   Local cAlias := "SPEEDREM"
   Local lRet   := .F.
   If ChkFile(cAlias, .T.)
      DbSelectArea(cAlias)
      DbGotop()
      If !Eof()
         lRet := .T.
      EndIf
   EndIf
   RestArea(aAlias)
Return lRet
// SPEEDREV():
// Objetivo:
// ** Envia titulos armazenados em tabela temporaria para remessa
// Parametros:
// ** Nil
// Retorno:
// ** Retorna True se mostrou MSDialog() com registros enviados para Remessa
User Function SPEEDREV()
   Local aAlias    := GetArea()
   Local cAlias    := "SPEEDREM"
   Local aLista    := {}
   Local cMsgErro  := "Não foi possível enviar remessa! Verifique a situação dos títulos enviados"
   Local cMsgErrT  := "SPeed Leef"
   Local lRet      := .F.
   If !ChkFile(cAlias, .T.)
      MsgBox(cMsgErro, cMsgErrT, "ALERT")
      Return lRet
   EndIf
   DbSelectArea(cAlias)
   DbGotop()
   While !Eof()
      If AllTrim( U_SPEEDENV( {(cAlias)->TITULO}, 51 )[1][3] ) $ "S3" // ## Pesquisa situação título (NumDoc, 51 = PesqPorNumDoc) / S3 = EMITIDO
         AADD( aLista, {(cAlias)->TITULO, (cAlias)->IDSPEED} )
      EndIf
      Reclock(cAlias,.F.)
      DbDelete()
      Msunlock()
      (cAlias)->(DBSKIP())
   EndDo
   DBCloseArea()
   If Len(aLista) <= 0
      MsgBox(cMsgErro, cMsgErrT, "ALERT")
      Return lRet
   EndIf
   lRet := U_SPEEDRRE(U_SPEED03(aLista)) // ## Envia remessa e trata retorno
   RestArea(aAlias)
Return lRet
// SPEEDRRE():
// Objetivo:
// ** Mostrar mensagem para o usuário com situação do(s) titulo(s)
// ** enviado(s) para remessa
// Parametros:
// ** aSpeedRet: Array do retorna do envio da remessa
// Retorno:
// ** Retorna True se mostrou MSDialog() com registros enviados para Remessa
User Function SPEEDRRE(aSpeedRet)
   Local cMsgErro := "Inconsistência econtrada! Verifique a situação dos títulos enviados"
   Local cMsgErrT := "SPeed Leef"
   Local lRet     := .F.
   If !(VALTYPE(aSpeedRet) $ "C|A")
      MsgBox(cMsgErro, cMsgErrT, "ALERT")
      Return lRet
   EndIf
   If ValType(aSpeedRet) == "C"
      MsgBox(aSpeedRet, cMsgErrT, "ALERT")
      Return lRet
   EndIf
   If Len(aSpeedRet) <= 0
      MsgBox(cMsgErro, cMsgErrT, "ALERT")
      Return lRet
   EndIf
   lRet := U_SPEEDIRM(aSpeedRet) // ## Mostra tela com a situação dos titulos transmitidos
Return lRet
// SPEEDIRM():
// Objetivo:
// ** Mostrar tela com situação dos titulos enviados para remessa
// Parametros:
// ** aSpeedRet: Array do retorna do envio da remessa
// Retorno:
// ** Retorna True se mostrou MSDialog() com registros enviados para Remessa
User Function SPEEDIRM(aSpeedRet)
   Local nI
   Local aTitulo
   Local aListTela := {}
   Local oDlg
   Local OList
   Local nLista    := 2
   Local cMsgRet   := ""
   Local lRet      := .F.
   Local cAlias    := "SPEED"
   Local aAlias    := GetArea()
   Local cSitTit   := ""
   For nI := 1 to Len(aSpeedRet)
      aTitulo   := U_SPEEDTIT(aSpeedRet[nI][1])
      cMsgRet   := AllTrim(aSpeedRet[nI][2])
      cMsgRet   := Iif(AT(" ", cMsgRet) > 0, StrTran(cMsgRet, CRLF, " "), " ")
      AADD( aListTela, { aTitulo[2], aTitulo[3], aTitulo[4], U_SPEEDSIT(aSpeedRet[nI][3]), cMsgRet } )
   Next nI
   If Len(aListTela) <= 0
      MsgBox("Envio de Remessa." + CRLF + "Títulos para a listagem não econtrados", "SPeed Leef", "ALERT")
      Return lRet
   EndIf
   // ## --------------------------------------------------------------------------------
   If ChkFile(cAlias, .T.)
      DbSelectArea(cAlias)
      DbGotop()
      While !Eof()
         If aScan(aSpeedRet, {|x| AllTrim(x[1]) == AllTrim((cAlias)->TITULO)}) <= 0
            aTitulo := U_SPEEDTIT((cAlias)->TITULO)
            cSitTit := (cAlias)->SITUACAO
            cMsgRet := AllTrim((cAlias)->IDSPEED)
            cMsgRet := Iif(AT(" ", cMsgRet) > 0, StrTran(cMsgRet, CRLF, " "), " ")
            AADD( aListTela, { aTitulo[2], aTitulo[3], aTitulo[4], cSitTit, cMsgRet } )
         EndIf
         Reclock(cAlias,.F.)
         DbDelete()
         Msunlock()
         (cAlias)->(DBSKIP())
      EndDo
      DBCloseArea()
      lRet := .T.
   EndIf
   // ## --------------------------------------------------------------------------------
   oDlg := MSDialog():New(0, 0, 260, 730, "SPEED LEEF - " + Iif(lRet, "Transmissão e Envio de Remessa", "Envio de Remessas"),,,,,,,,,.T.)
   @ 005, 005 LISTBOX OList VAR nLista FIELDS HEADER 'Pref', 'Num', 'Parc', 'Situação', 'Problema' COLSIZES 20, 40, 20, 40, 250 PIXEL SIZE 360, 100 OF oDlg
   @ 110, 005 BUTTON oBtOK PROMPT "OK" SIZE 040, 015 ACTION (oDlg:End()) OF oDlg PIXEL
   OList:SetArray(aListTela)
   OList:Bline := {|| { aListTela[OList:nAt, 1], aListTela[OList:nAt, 2], aListTela[OList:nAt, 3], aListTela[OList:nAt, 4], aListTela[OList:nAt, 5] }}
   oDlg:lCentered := .T.
   oDlg:Activate()
   RestArea(aAlias)
Return .T.
// SPEEDENV():
// Objetivo:
// ** Fazer consulta da situação de títulos no Speed Leef
// ** Precisa estar atribuido um valor na variavel Private cCNPJ
// Parametros:
// ** aCodigos  : Array de códigos para pesquisa. Pode ser Numero do Doc ou Nosso Numero
// ** nTipo     : 52 = Pesquisa pelo nosso Numero; 51 Pesquisa pelo Numero do Doc; 53 Pesquisa pelo ID Speed
// ** [cNumDoc] : Numero do documento
// Retorno:
// ** Array. Erro ou Retorno da função U_ITSGet
User Function SPEEDENV(aCodigos, nTipo, cNumDoc)
   Local aRet  := Nil
   Local cCNPJ := SM0->M0_CGC
   Default cNumDoc := aCodigos[1]
   If ValType(aRet := U_ITSGet(aCodigos, nTipo, cCNPJ)) != "A"
      Return { {cNumDoc, "Array retornado nulo", "", .F., .F.} }
   EndIf
   If aScan(aRet, {|x| Alltrim(x[1]) == "ERRO:"}) > 0
      Return { {cNumDoc, "Erro Inesperado", "", .F., .F.} }
   EndIf
Return aRet
// SPEEDSIT():
// Objetivo:
// ** Retornar descrição da situação de um título
// Parametros:
// ** cCodigo : Codigo de uma situção cadastrada na SX5
// Retorno:
// ** String com a Descrição de uma situação
User Function SPEEDSIT(cCodigo)
   Local cSitTit := ""
   cCodigo := Iif(Empty(cCodigo), "S8", cCodigo) // S8 = Pendente
   cSitTit := Posicione("SX5", 1, xFilial("SX5")+"LS"+cCodigo, "SX5->X5_DESCRI") + CRLF
Return cSitTit
// SPEEDUPF():
// Objetivo:
// ** Atualizar ID Speed / Situação da tabela SE1 com base na YA1
// Parametros:
// ** cNumDoc    : Numero do documento cadastrado na YA1
// ** [lAtuID]   : Se atualiza IDSPeed
// Retorno:
// ** Logoico: True caso sucesso
User Function SPEEDUPF(cNumDoc, lAtuID, lLimpa)
   Local aAlias := GetArea()
   Local cAYa1  := "YA1"
   Local cASE1  := "SE1"
   Local lRet   := .F.
   Default lAtuID  := .F.
   Default lLimpa  := .F.
   If Empty(cNumDoc)
      Return lRet
   EndIf
   dbSelectArea(cAYa1)
   dbSetOrder(3)
   If dbSeek(xFilial(cAYa1)+cNumDoc)
      dbSelectArea(cASE1)
      dbSetOrder(1)
      If dbSeek((cAYa1)->YA1_FILIAL+(cAYa1)->YA1_PREFIX+(cAYa1)->YA1_NUM+(cAYa1)->YA1_PARCEL+(cAYa1)->YA1_TIPO)
         If Reclock(cASE1, .F.)
            If lLimpa
               (cASE1)->E1_ITSSIT  := ""
               (cASE1)->E1_IDSPEED := ""
            Else
               (cASE1)->E1_ITSSIT := (cAYa1)->YA1_ITSSIT
               If lAtuID
                  (cASE1)->E1_IDSPEED := (cAYa1)->YA1_SPEED
               EndIf
            EndIf
            Msunlock()
            lRet := .T.
         EndIf
      EndIf
   EndIf
   RestArea(aAlias)
Return lRet
// SPEEDPDF():
// Objetivo:
// ** Abrir um arquivo no Sistema Operacional (PDF Boleto)
// Parametros:
// ** cArquivo: Caminho arquivo
// Retorno:
// **
User Function SPEEDPDF(cArquivo,lFile)
   Local nRet := 0
   Local cMsg := "Não foi possível abrir Boleto."
   Default lFile := 'S'
   /*
   if lFile
      If !File(cArquivo)
         MsgStop(cMsg, "Atenção")
         Return
      EndIf
   endif
   */
   if lFile = "S"
      nRet := ShellExecute("open", cArquivo, "", "", 1)
      If nRet <= 32
         MsgStop(cMsg + CRLF + cArquivo, "Atenção")
      EndIf
   endif
Return
// SPEEDSX1():
// Objetivo:
// ** Atualizar tabela de perguntas (SX1)
// Parametros:
// ** aPerg: Array[][30] com os dados a serem gravadas na SX1
// ** cPerg: String com o nome do Grupo a ser alterado
// Retorno:
// ** Nil
User Function SPEEDSX1(aPerg, cPerg)
   Local aArea     := GetArea()
   Local nX        := 0
   Local nY        := 0
   Local aCpoPerg  := {}
   aadd( aCpoPerg, 'X1_ORDEM'   ) // 01
   aadd( aCpoPerg, 'X1_PERGUNT' ) // 02
   aadd( aCpoPerg, 'X1_PERSPA'  ) // 03
   aadd( aCpoPerg, 'X1_PERENG'  ) // 04
   aadd( aCpoPerg, 'X1_VARIAVL' ) // 05
   aadd( aCpoPerg, 'X1_TIPO'    ) // 06
   aadd( aCpoPerg, 'X1_TAMANHO' ) // 07
   aadd( aCpoPerg, 'X1_DECIMAL' ) // 08
   aadd( aCpoPerg, 'X1_PRESEL'  ) // 09
   aadd( aCpoPerg, 'X1_GSC'     ) // 10
   aadd( aCpoPerg, 'X1_VALID'   ) // 11
   aadd( aCpoPerg, 'X1_VAR01'   ) // 12
   aadd( aCpoPerg, 'X1_DEF01'   ) // 13
   aadd( aCpoPerg, 'X1_DEFSPA1' ) // 14
   aadd( aCpoPerg, 'X1_DEFENG1' ) // 15
   aadd( aCpoPerg, 'X1_CNT01'   ) // 16
   aadd( aCpoPerg, 'X1_DEF02'   ) // 17
   aadd( aCpoPerg, 'X1_DEFSPA2' ) // 18
   aadd( aCpoPerg, 'X1_DEFENG2' ) // 19
   aadd( aCpoPerg, 'X1_DEF03'   ) // 20
   aadd( aCpoPerg, 'X1_DEFSPA3' ) // 21
   aadd( aCpoPerg, 'X1_DEFENG3' ) // 22
   aadd( aCpoPerg, 'X1_DEF04'   ) // 23
   aadd( aCpoPerg, 'X1_DEFSPA4' ) // 24
   aadd( aCpoPerg, 'X1_DEFENG4' ) // 25
   aadd( aCpoPerg, 'X1_F3'      ) // 26
   aadd( aCpoPerg, 'X1_PYME'    ) // 27
   aadd( aCpoPerg, 'X1_GRPSXG'  ) // 28
   aadd( aCpoPerg, 'X1_HELP'    ) // 29
   aadd( aCpoPerg, 'X1_PICTURE' ) // 30
   dbSelectArea("SX1")
   dbSetOrder(1)
   For nX := 1 To Len(aPerg)
      If !dbSeek(PADR(cPerg, 10) + aPerg[nX][1])
         RecLock("SX1", .T.)
         For nY := 1 To Len(aPerg[nX])
            If aPerg[nX][nY] <> NIL .And. !Empty(aPerg[nX][nY])
               SX1->(&(aCpoPerg[nY])) := aPerg[nX][nY]
            EndIf
         Next nY
         SX1->X1_GRUPO := PADR(cPerg, 10)
         MsUnlock()
      EndIf
   Next nX
   RestArea( aArea )
Return
// SPEEDUPD():
// Objetivo:
// ** Verificar sé é necessário atualziar a situação na SE1
// Parametros:
// ** cSit : Situação atual na SE1
// ** cSiSL: Situação na YA1
// Retorno:
// ** Retorna string com nova situação (caso necessário)
User Function SPEEDUPD(cSit, cSiSL)
   Local cSitTit   := ""
   Local cSitTitSL := ""
   Local cRet      := ""
   If Empty(cSit) .Or. Empty(cSiSL)
      Return cRet
   EndIf
   cSitTit   := AllTrim(cSit)
   cSitTitSL := AllTrim(cSiSL)
   cSitTitSL := cSitTitSL
   If cSitTit <> cSitTitSL
      cRet := cSitTitSL
   EndIf
Return cRet
// SPEEDDEL():
// Objetivo:
// ** Deletar um título na tabela YA1
// Parametros:
// ** cNumDoc: Numero do cocumento. (YA1_NRDOC)
// Retorno:
// ** Retorna .T. caso excluído
User Function SPEEDDEL(cNumDoc)
   Local aAlias := GetArea()
   Local cAYa1  := "YA1"
   Local lRet   := .F.
   dbSelectArea(cAYa1)
   dbSetOrder(3)
   If dbSeek(xFilial(cAYa1)+cNumDoc)
      Reclock(cAYa1,.F.)
      DbDelete()
      Msunlock()
      lRet := .T.
   EndIf
   RestArea(aAlias)
Return lRet
// SPEEDBAI():
// Objetivo:
// ** Efetua o Descarte ou Baixa de um título
// Parametros:
// ** cNumDoc : Numero do documento título
// ** cIdSpeed: ID Speed título
// ** lMsgErro: Referencia para imprimir mensagem para o user
// Retorno:
// ** Retorna .T. caso sucesso
User Function SPEEDBAI(cNumDoc, cIdSpeed, lMsgErro)
   Local aAlias  := GetArea()
   Local lOk     := .F.
   Local aRet    := Nil
   Local nMod    := 0
   Local cCNPJ   := SM0->M0_CGC
   Default lMsgErro := .F.
   If Empty(cNumDoc) .Or. Empty(cIdSpeed)
      Return lOk
   EndIf
   dbSelectArea("YA1")
   dbSetOrder(6)
   If (dbSeek(xFilial("YA1")+cIdSpeed))      
      cSitSL:=AllTrim(YA1->YA1_ITSSIT)
      nMod := 9
      Begin Transaction
         aRet := U_ITSPost({cIdSpeed}, nMod, cCNPJ)
         If ValType(aRet) == "A" .And. Len(aRet) > 0
            If AllTrim(Upper(aRet[1][1])) != "ERRO:"
               lOk := U_SPEEDUPF(cNumDoc, , .T.) // ## Chama função para limpar dados da SE1
               If lOk .And. nMod == 9
                  // lOk := U_SPEEDDEL(cNumDoc)
               EndIf
            EndIf
         EndIf
         If !lOk
            DisarmTran()
            Break
         EndIf
      End Transaction
   EndIf
   RestArea(aAlias)
Return lOk


// Cria Registro na tabela de Integração SPEED Leef
User Function SPEEDREG(cNossoNumero)
   Local aAlias   := GetArea()
   Local cAYa1    := "YA1"
   Local nProxND  := 0
   Local lOk      := .T.
   Local cSQL     := ""
   Local cArea    := ""
   If !ChkFile(cAYa1, .T.)
      Sleep(10000)
      If !ChkFile(cAYa1, .T.)
         lOk := .F.
         ConOut("[INFO][SPEEDLEEF][SPEED01][NAO CONSEGUIU ABRIR TABELA " + cAYa1 + "]")
      EndIf
   EndIf
   If lOk
      dbSelectArea(cAYa1)
      dbSetOrder(5)
      cSQL := "Select Max(CAST(YA1_NRDOC AS NUMERIC)) AS NRDOC From " + RetSqlName("YA1")
      cSQL += " Where YA1_FILIAL = '" + xFilial(cAYa1) + "'"
      cSQL := ChangeQuery(cSQL)
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), (cArea := GetNextAlias()), .F., .T. )
      If (cArea)->(!EOF())
         nProxND := (cArea)->(NRDOC)
      EndIf
      nProxND := nProxND + 1
      If RecLock(cAYa1, .T.)
         (cAYa1)->YA1_FILIAL := SE1->E1_FILIAL
         (cAYa1)->YA1_PREFIX := SE1->E1_PREFIXO
         (cAYa1)->YA1_NUM    := SE1->E1_NUM
         (cAYa1)->YA1_PARCEL := SE1->E1_PARCELA
         (cAYa1)->YA1_TIPO   := SE1->E1_TIPO
         (cAYa1)->YA1_NRDOC  := STRzero(nProxND,10)
         (cAYa1)->YA1_NOSSON := cNossoNumero
         (cAYa1)->YA1_PORTAD := SA6->A6_COD
         (cAYa1)->YA1_AGEDEP := SA6->A6_AGENCIA
         (cAYa1)->YA1_CONTA  := SA6->A6_NUMCON
         MsUnlock()
      Else
         nProxND := 0
         ConOut("[INFO][SPEEDLEEF][SPEED01][NAO CONSEGUIU INSERIR REGISTRO NA TABELA " + cAYa1 + "] ")
      EndIf
   EndIf
   If Select(cAYa1) <> 0
      dbCloseArea()
   EndIf
   RestArea(aAlias)
Return nProxND
// Função que verifica se título já foi enviado para a Tecno. Retorna um array caso sim:
// [1] = Numero do documento
// [2] = Nosso Numero
User Function SPEEDJA(cSeekSE1)
   Local aAlias := GetArea()
   Local cSQL   := ""
   Local cArea  := ""
   cSQL := "Select YA1_NRDOC, YA1_NOSSON From " + RetSqlName("YA1") + " Where D_E_L_E_T_ <> '*' "
   If TCGetDB() == "POSTGRES"
      cSQL += "And (YA1_FILIAL || YA1_PREFIX || YA1_NUM || YA1_PARCEL || YA1_TIPO) = "
   Else
      cSQL += "And CONCAT(YA1_FILIAL, YA1_PREFIX, YA1_NUM, YA1_PARCEL, YA1_TIPO) = "
   EndIf
   cSQL += "'" + cSeekSE1 + "' "
   cSQL += "Order By YA1_NOSSON Desc"
   dbUseArea( .T., "TOPCONN", TcGenQry(,,ChangeQuery(cSQL)), (cArea := GetNextAlias()), .F., .T. )
   If (cArea)->(!EOF())
      (cArea)->(DbGotop())
      RestArea(aAlias)
      Return {(cArea)->YA1_NRDOC, (cArea)->YA1_NOSSON}
   EndIf
Return .F.


User Function SPEEDLEG()
   Local aLegenda := {}
   Aadd(aLegenda, {"BR_AMARELO"  , "SALVO"})  // S1
   Aadd(aLegenda, {"BR_AZUL"     , "EMITIDO"})  //S3
   Aadd(aLegenda, {"BR_BRANCO"   , "REMESSA"})  // S9
   Aadd(aLegenda, {"BR_VERDE"    , "REGISTRADO"})  // S5
   Aadd(aLegenda, {"BR_PINK"     , "LIQUIDADO"})   // S6
   Aadd(aLegenda, {"BR_MARROM"   , "PENDENTE"})  // S8
   Aadd(aLegenda, {"BR_VERMELHO" , "FALHA"}) // S2 
   Aadd(aLegenda, {"BR_LARANJA"  , "REJEITADO"})  // S4 
   Aadd(aLegenda, {"BR_PRETO"    , "CANCELADO"})  // S10
   BrwLegenda(cCadastro, "Legenda", aLegenda)
Return Nil

User Function SpeedID(cId)

   Local SPDIarea:= Getarea()
   Local lRet := .F.
   Local cFilTit  := ''
   Local cPrefixo := ''
   Local cTitulo  := ''
   Local cParcela := ''
   Local cTipo    := ''
   dbSelectArea("YA1")
   dbSetOrder(6)
   If (dbSeek(xFilial("YA1")+cId))
      cFilTit  := AllTrim(YA1->YA1_FILIAL)
      cPrefixo := AllTrim(YA1->YA1_PREFIX)
      cTitulo  := AllTrim(YA1->YA1_NUM)
      cParcela := AllTrim(YA1->YA1_PARCEL)
      cTipo    := AllTrim(YA1->YA1_TIPO)
      lRet     := .T.
   EndIf
   restarea(SPDIarea)
Return({lRet,cFilTit, cPrefixo, cTitulo, cParcela, cTipo})


User Function SPEEDTFI(oTabela, cAlias)
   Local aFields := {}
   oTabela := FWTemporaryTable():New(cAlias, /*aFields*/)
   aAdd(aFields, {"OK"    , "C", 02                      , 0})
   aAdd(aFields, {"FILIAL", "C", TamSX3("E1_FILIAL")[1]  , 0})
   aAdd(aFields, {"PREF"  , "C", TamSX3("E1_PREFIXO")[1] , 0})
   aAdd(aFields, {"TITULO", "C", TamSX3("E1_NUM")[1]     , 0})
   aAdd(aFields, {"PARC"  , "C", TamSX3("E1_PARCELA")[1] , 0})
   aAdd(aFields, {"TIPO"  , "C", TamSX3("E1_TIPO")[1]    , 0})
   aAdd(aFields, {"VALOR" , "N", 17                      , 2})
   aAdd(aFields, {"EMISSA", "D", TamSX3("E1_EMISSAO")[1] , 0})
   aAdd(aFields, {"VENC"  , "D", TamSX3("E1_VENCTO")[1]  , 0})
   aAdd(aFields, {"BORDER", "C", TamSX3("E1_NUMBOR")[1]  , 0})
   aAdd(aFields, {"CLIENT", "C", TamSX3("E1_CLIENTE")[1] , 0})
   aAdd(aFields, {"LOJA"  , "C", TamSX3("A1_LOJA")[1]    , 0})
   aAdd(aFields, {"NOMEC" , "C", TamSX3("A1_NOME")[1]    , 0})
   aAdd(aFields, {"ITSSIT", "C", TamSX3("E1_ITSSIT")[1]  , 0})
   aAdd(aFields, {"NRDOC",  "C", TamSX3("YA1_NRDOC")[1]  , 0})
   aAdd(aFields, {"IDSPEED","C", TamSX3("E1_IDSPEED")[1] , 0})
   aAdd(aFields, {"PORTAD", "C", TamSX3("YA1_PORTAD")[1] , 0})
   aAdd(aFields, {"AGEDEP", "C", TamSX3("YA1_AGEDEP")[1] , 0})
   aAdd(aFields, {"CONTA",  "C", TamSX3("YA1_CONTA")[1]  , 0})
   oTabela:SetFields(aFields)
   oTabela:AddIndex("01", {"FILIAL", "PREF", "TITULO", "PARC", "TIPO"} )
   oTabela:Create()
Return





User Function LFRemEsp(cWord)
  cWord := OemToAnsi(AllTrim(cWord))
  cWord := FwNoAccent(cWord)
  cWord := FwCutOff(cWord,.T.)
  cWord := strtran(cWord,"ã","a")
  cWord := strtran(cWord,"º","")
  cWord := strtran(cWord,"%","")
  cWord := strtran(cWord,"*","")     
  cWord := strtran(cWord,"&","")
  cWord := strtran(cWord,"$","")
  cWord := strtran(cWord,"#","")
  cWord := strtran(cWord,"§","") 
  cWord := strtran(cWord,"ä","a")
  cWord := strtran(cWord,""+'"'+"","")
Return(cWord)
