//{IX} ================================================================================
//{IX} 000054 = USER FUNCTION FB901COM(lReenv,cFilDoc,cFornece,cLoja,cDocto,lImpPC)
//{IX} 000187 = Static Function MailCont(cFornLoja)
//{IX} 000202 = Static Function EmailAprov(_cFilial , _cCodSAL, cNumSC7)
//{IX} 000245 = Static Function enviaEmail(_cFil,_cNumPed,cEmail,nTipo )
//{IX} 000475 = Static Function tipoFrete(cTipFrete)
//{IX} 000487 = Static Function _GetCodProd(cCod, cLoja, cProd)
//{IX} 000498 = Static Function CriahtmPC(_cFil,_cNumPed,cEmail,nTipo )
//{IX} 000786 = user function LeefMail(pMensagem)
//{IX} 000865 = user function pcNaoEnv
//{IX} ================================================================================
#include'Protheus.ch'
#include'RwMake.ch'
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"                           //  FONTE 15/12/21 10:54  DIFERENTE DO PRODUCAO 17/01/22 11:16 EM PRODUCAO EM 01/05/22
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#Include "TopConn.ch"
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³FB901COM³   Autor ³ Alisson R. Teles      ³ Data ³17.11.2015³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Programa de Envio Automatico de email do pedido de compras.³±±
//±±³          ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³                                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
//±±³          ³ ExpN1 = Numero do registro                                 ³±±
//±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ .T.                                                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
// lReenv : Reenvio sim ou não
///*/{Protheus.doc} FB901COM
//Rotina responsável pelo envio de e-mail para fornecedores e aprovadores dos
//Pedidos de Compra.
//@author TOTVSRS - Alisson R. Teles / Bruno Silva
//@since 17/11/2015
//@version 1.0
//@param lReenv, Lógicos, Define se será um reenvio de e-mail.
///*/
//User Function FB901COM(lReenv)
///* Alterado em 19/01/2019 por Dario Jr. Objetivo: Adequação Protheus versão 12. De:
//USER FUNCTION FB901COM(lReenv).Para: */
//REVISAO MACHADO - 28/04/2020 17:16
USER FUNCTION FB901COM(lReenv,cFilDoc,cFornece,cLoja,cDocto,lImpPC)
   ///* 19/01/2019 */
   Local aTRB      := GetArea()
   //Local cFornece  := ''
   Local cTitle    := 'Geração E-mail de Pedido de Compra'
   Local cMSG      := 'Gerando E-mail para Pedido de Compra: '
   Local _cPedPar  := GetMV("MV_SPEDCOM")
   Local lValidSC1 := .T. // se pedido não existir SC referenciada nao envia email
   Local lEnvPcBlq := .F. // Se envia e-mail mesmo com o pedido bloqueado.
   Local cEmail   := ''
   Local nTipo    := 1
   Local _cFil    := ''
   Local _cNumPed := ''
   Local cQuery  := ""
   Local aDadosC7 := ""
   Local cEMailSc  := ""
   Local aMailApr := {}
   Local lLibapro := .T.
   Local n
   Local nM
   Private c7lgenvio:="MAN"
   Default lImpPC      :=  .F.
   IF IsInCallStack("MT094END")
      c7lgenvio:="MT4"
   ELSEIF IsInCallStack("MT097END")
      c7lgenvio:="MT7"
   ELSEIF IsInCallStack("MATA094")
      c7lgenvio:="MV4"
   ELSEIF IsInCallStack("WFSOLRP2")
      c7lgenvio:="WFS"
   ENDIF
   //                      1          2        3        4      5       6          7       8
   cQuery := " SELECT  C7_FILIAL,C7_FORNECE,C7_LOJA,C7_NUM,C7_ITEM,C7_CONAPRO,C7_NUMSC,C7_ITEMSC "
   if (!lImpPC)
      cQuery += " ,C1_USER "
   endif
   cQuery += " ,C7_USER,C7_NUMCOT,C7_APROV,C7_LGENVIO "
   cQuery += " FROM   " + RetSqlName("SC7")
   if (!lImpPC)
      cQuery += " INNER JOIN  " + RetSqlName("SC1")
      cQuery += " ON   C1_FILIAL   = C7_FILIAL "
      cQuery += " AND   C1_NUM    = C7_NUMSC "
      cQuery += " AND   C1_ITEM    = C7_ITEMSC "
   endif
   cQuery += " WHERE  C7_FILIAL   = '" + cFilDoc  + "' "
   cQuery += " AND   C7_FORNECE   = '" + cFornece + "' "
   cQuery += " AND   C7_LOJA    = '" + cLoja  + "' "
   cQuery += " AND   C7_NUM    = '" + cDocto  + "' "
   cQuery += " AND   SC7010.D_E_L_E_T_ = '' "
   if (!lImpPC)
      cQuery += " AND   SC1010.D_E_L_E_T_ = '' "
   endif
   aDadosC7 := U_Qry2Array(cQuery)
   if (!lImpPC)
      If Len( aDadosC7 ) = 0
         Return
      EndIf
      For  n = 1 To Len(aDadosC7)
         // Não reenvia pedido já enviado (Requisitado por Daniel Fiss em 31/05/2019)
         If !lReenv .And. !EMPTY(aDadosC7[ n,13 ]) // Envia apenas pedidos não enviados C7_LGENVIO
            Return
         EndIf
         IF lReenv .And. ! aDadosC7[ n,6 ] == "L" // Reenvio de Pedido Bloqueado C7_CONAPRO
            lLibapro := .F.
         EndIf
      Next
   endif
   If !lLibapro .And. lReenv
      // Opção permitida apenas para o comprador (cUsuario == C7_USER)
      //If !MSGYESNO('ATENÇÃO!'                    + CHR(13) + CHR(10) + ;
      //   'O Pedido de Compras - ' + cDocto + ' - Ainda não está aprovado no sistema.' +       ;
      //   'Deseja enviar ao Fornecedor mesmo assim?'            + CHR(13) + CHR(10) + ;
      //   'Trata-se de uma excessão exclusiva para Aprovações por outro meio que não o Protheus!' + CHR(13) + CHR(10) + ;
      //   'Este procedimento será registrado para fins de auditoria'        + CHR(13) + CHR(10)    ,;
      //   "Envio de Pedido de Compras com Status 'NÃO LIBERADO PELO APROVADOR'"     )
      //   Return
      //Else
      //   lEnvPcBlq := .T.
      //EndIf
      alert('O Pedido de Compras - ' + cDocto + ' - Ainda não está aprovado no sistema.')  // machado 02/09/20
      return
   EndIf
   For n = 1 To Len( aDadosC7 )
      // -- parametros para envio de pedido de compra
      _cFil    := cFilDoc
      _cNumPed := cDocto
      If Empty(aDadosC7[ n,7 ] + aDadosC7[ n,8 ])  //C7_NUMSC,C7_ITEMSC
         lValidSC1 := .F.
      EndIf
      // Adicionada valiação para chamar impressão apenas para um item de cada Pedido de compra
      If Alltrim(_cPedPar) == _cNumPed
         RestArea(aTRB)
         Return
      EndIf
      // alterado para buscar e-mail do contato do fornecedor, gravado na tabela SC8 - Bruno - TRS - 12/02/2016
      // cEmail   := fBuscaCpo("SA2",1,xFilial("SA2") + cFornece , "A2_EMAIL")
      If ! Alltrim(fBuscaCpo("SC8",1,xFilial("SC8") + aDadosC7[ n,11] + cFornece + cLoja, "C8_MAILCOT")) $  cEmail
         cEmail   := Alltrim(fBuscaCpo("SC8",1,xFilial("SC8") + aDadosC7[ n,11] + cFornece + cLoja, "C8_MAILCOT"))
      EndIf
      //memoWrite("C:\temp\MailCot.txt", cEmail)
      If Empty(cEmail)
         // Quando vazio, significa que o pedido foi criado manualmente, vinculado a uma SC, mas sem analise e cotacao
         // Então busco o e-mail do primeiro contato do fornecedor
         cEmail  := MailCont(cFornece + cLoja)
         //memoWrite("C:\temp\MailCONTATO.txt", cEmail)
      EndIf
      // Adiciona aos destinatários de e-mail, o e-mail do solicitante
      If !Empty(cEmailSc) .And. !cEmailSc $ cEmail
         cEmail += cEMailSc
      EndIf
      // Adicionar ao endereço de email o email dos aprovadores superiores da alçada, com excessao do ultimo aprovador.
      aMailApr := EmailAprov(aDadosC7[ n,1 ], aDadosC7[ n,12 ], aDadosC7[ n,4 ])
      For nM = 1 To Len( aMailApr )
         If cEmail <> aMailApr[ nM ]
            If Empty(cEmail)
               cEmail += aMailApr[ nM ]
            Else
               cEmail += ';' + aMailApr[ nM ]
            EndIf
         EndIf
      Next nM
   Next
   if lImpPC
      msgRun("Imprime Pedido de Compra " + _cNumPed ,"Impressão Pedido de Compra",{|| CriahtmPC(_cFil,_cNumPed,cEmail,nTipo)})
   else
      If lValidSC1 .Or. lEnvPcBlq  // So envia e-mail se o pedido esta vinvulado a uma SC e se está aprovado em todos os níveis
         msgRun(cMSG + _cNumPed ,cTitle,{|| enviaEmail(_cFil,_cNumPed,cEmail,nTipo)})
         PutMv("MV_SPEDCOM", _cNumPed )
      endif
   EndIf
   RestArea(aTRB)
Return nil
//-- Retorna E-mail do primeiro contato do fornecedor
Static Function MailCont(cFornLoja)
   Local aTRB     := GetArea()
   Local cMailCont := ""
   dbSelectArea("SA2")
   SA2->(dbSetOrder(1))
   dbSelectArea("AC8")
   AC8->(dbSetOrder(2))
   If SA2->(dbSeek(xFilial("SA2")+ cFornLoja ))
      If AC8->(dbSeek(xFilial("AC8") + "SA2" + xFilial("SA2") + cFornLoja ))
         cMailCont := Alltrim(Posicione("SU5",1,xFilial("SU5") + AC8->AC8_CODCON, "U5_EMAIL"))
      EndIf
   EndIf
   RestArea(aTRB)
Return cMailCont
// -- Retorna e-mail dos aprovadoes superiores do grupo de aprovação
Static Function EmailAprov(_cFilial , _cCodSAL, cNumSC7)
   Local aMails := {}
   Local cQry
   Local aRet
   Local _ch := CHR(13) + CHR(10)
   Local aSCR
   Local nI
   cQry := " SELECT CR_USERLIB, CR_NIVEL " + _ch
   cQry += " FROM "+ RetSQLName("SCR") +" SCR " + _ch
   cQry += " WHERE SCR.D_E_L_E_T_ = '' "  + _ch
   cQry += " AND CR_FILIAL = '"+ _cFilial +"' "  + _ch
   cQry += " AND CR_NUM = '"+ cNumSC7 +"' "  + _ch
   cQry += " AND CR_STATUS = '03' "  + _ch
   cQry += " ORDER BY CR_NIVEL DESC "  + _ch
   //MemoWrite("C:\temp\EmailAprovSCR.TXT", cQry)
   aSCR := U_Qry2Array(cQry)
   If Len(aSCR) > 0
      cUserLib := aSCR[1,1]
      cNivelSCR := aSCR[1,2]
      cQry := " SELECT AK_USER, AK_SEMAIL "  + _ch
      cQry += " FROM SAK010 SAK, SAL010 SAL "  + _ch
      cQry += " WHERE SAK.D_E_L_E_T_ = '' "  + _ch
      cQry += " AND SAL.D_E_L_E_T_ = '' "  + _ch
      cQry += " AND AK_FILIAL = '"+ _cFilial +"' "  + _ch
      cQry += " AND AK_FILIAL = AL_FILIAL " + _ch
      cQry += " AND AL_COD = '"+ _cCodSAL +"' " + _ch
      cQry += " AND AL_APROV = AK_COD " + _ch
      cQry += " AND AL_NIVEL > '"+ cNivelSCR +"' " + _ch
      cQry += " AND AK_SEMAIL = 'S' " + _ch
      //MemoWrite("C:\temp\EmailAprovSAK.TXT", cQry)
      aRet := U_Qry2Array(cQry)
      If Len(aRet) > 0
         For nI := 1 To Len(aRet)
            If aRet[nI,2] == 'T'
               Aadd(aMails,Lower(Alltrim(UsrRetMail(aRet[nI,1]))))
            EndIf
         Next
      EndIf
   EndIf
Return aMails
///****************************************************************************************************************/
///****************************************************************************************************************/
///****************************************************************************************************************/
Static Function enviaEmail(_cFil,_cNumPed,cEmail,nTipo )
   // -- variaveis para processo
   Local lRet     := .F.
   Local cDescri  := "Gera email de Pedido de Compra"
   Local lfmailass
   Local oProcess := Nil
   Local oHTMLRet := Nil
   // -- variaveis para pedido de compra
   Local nValFrete:= 0
   Local nValPed  := 0
   Local nValDesp := 0
   Local nValSegu := 0
   Local nValDesc := 0
   Local nValIPI  := 0
   Local nValICMS := 0
   Local cTipFret := ""
   Local cCondPag := ""
   Local cURLLogo := ""// Endereço do logo da empresa carregado no html
   Local cWid     := ""// Largura do logo carregado no html
   Local cHei     := ""// Altura do logo carregado no html
   Local cTransp  := ""
   Local cMsgXML  := "" // Mensagem no topo do e-mail
   Local cNomeEmp := ""
   Local cEndEmp  := ""
   Local cBairEmp := ""
   Local cCidEmp  := ""
   Local cFoneEmp := ""
   Local cCNPJEmp := ""
   Local cCEPEmp  := ""
   Local cEstEmp  := ""
   Local cFaxEmp  := ""
   Local cIEEmp   := ""
   Local cTelEmp  := ""
   ///* Incluído em 19/01/2019 por Dario Jr. Objetivo: Adequação Protheus versão 12*/
   Local cEntrega := ""
   ///* 19/01/2019 */
   Local cProdForn := ""
   Local nI
   If !Empty(cEmail)
      // -- inicia processo que ira gerar email automatico
      oProcess := TWFProcess():New( "FB901com", cDescri)
      oProcess:NewTask(cDescri , "\workflow\wfpedcom11.htm" )
      // -- preenche dados de email a ser enviado
      lfmailass    := "Pedido de Compra: " + AllTrim(_cNumPed) + " - " + Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_FILIAL"))  //AllTrim(SM0->M0_FILIAL) //"NOVO PEDIDO DE COMPRA - E MAIL AUTOMÁTICO"
      oProcess:cSubject := lfmailass
      oHTMLRet := oProcess:oHTML
      dbSelectArea("SY1")
      SY1->(DbSetOrder(3)) // Y1_USER
      dbSelectArea("SC7")
      dbsetOrder(1)
      dbSeek(_cFil + _cNumPed )
      dbSelectArea("SA2")
      dbsetOrder(1)
      SA2->(msSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA))
      // Preenche informações para buscar logo conforme a empresa
      If SubStr(SM0->M0_CODFIL,1,2) == "01" // Stadtbus
         cURLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
         cWid := "201"
         cHei := "60"
         cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
      EndIf
      If SubStr(SM0->M0_CODFIL,1,2) == "02" // Conesul
         cURLLogo := "http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png"
         cWid := "200"
         cHei := "48"
         cMsgXML := "Enviar XML da NF-e para o e-mail: notas@conesulrs.com.br"
      EndIf
      If SubStr(SM0->M0_CODFIL,1,2) == "03" // Sevilha
         cURLLogo := "http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png"
         cWid := "200"
         cHei := "64"
         cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
      EndIf
      cNomeEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_NOMECOM"))
      cEndEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_ENDCOB"))
      cBairEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_BAIRCOB"))
      cCidEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CIDCOB"))
      cFoneEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_TEL"))
      cCNPJEmp  := Transform(Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CGC")) , "@R 99.999.999/9999-99")
      cCEPEmp   := Transform(Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CEPCOB")),"@R 99999-999")
      cEstEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_ESTCOB"))
      cFaxEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_FAX"))
      cIEEmp    := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_INSC"))
      cTelEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_TEL"))
      oHTMLRet:ValByName( "cURLLogo" , cURLLogo )
      oHTMLRet:ValByName( "cWid"     , cWid )
      oHTMLRet:ValByName( "cHei"     , cHei )
      oHTMLRet:ValByName( "cMsgXML"  , cMsgXML )
      //preenche dados da empresa
      oHTMLRet:ValByName( "PC_EMP"   ,cNomeEmp)
      oHTMLRet:ValByName( "PC_END"   ,cEndEmp  )
      oHTMLRet:ValByName( "PC_BAI"   ,cBairEmp )
      oHTMLRet:ValByName( "PC_CID"   ,cCidEmp )
      oHTMLRet:ValByName( "PC_FONE"  ,if(!empty(cFoneEmp),Alltrim(cFoneEmp),""))
      oHTMLRet:ValByName( "PC_CNPJ"  ,cCNPJEmp )
      oHTMLRet:ValByName( "PC_CEP"   ,cCEPEmp )
      oHTMLRet:ValByName( "PC_UF"    ,cEstEmp )
      oHTMLRet:ValByName( "PC_FAX"   ,if(!empty(cFaxEmp),Alltrim(cFaxEmp),""))
      oHTMLRet:ValByName( "PC_IE"    ,cIEEmp)
      If SY1->(dbSeek("0101  " + SC7->C7_USER))
         oHTMLRet:ValByName( "PC_COMPRA"  , Alltrim(UsrFullName(SC7->C7_USER)+" | " + Alltrim(SY1->Y1_EMAIL)+" | " + Alltrim(SY1->Y1_TEL)   ))
      Else
         oHTMLRet:ValByName( "PC_COMPRA"  , Alltrim(UsrFullName(SC7->C7_USER)))
      EndIf
      //preenche dados de fornecedor
      oHTMLRet:ValByName( "PC_FORN"   ,SA2->A2_NOME   )
      oHTMLRet:ValByName( "PC_CODF"   ,SA2->A2_COD    )
      oHTMLRet:ValByName( "PC_LOJAF"  ,SA2->A2_LOJA   )
      oHTMLRet:ValByName( "PC_ENDF"   ,SA2->A2_END    )
      oHTMLRet:ValByName( "PC_BAIF"   ,SA2->A2_BAIRRO )
      oHTMLRet:ValByName( "PC_CIDF"   ,SA2->A2_MUN )
      //oHTMLRet:ValByName( "PC_FONEF"  ,if(!empty(SA2->A2_TEL),transform(SA2->A2_DDD+SA2->A2_TEL,"@R (99) 9999-9999"),""))
      oHTMLRet:ValByName( "PC_FONEF"  ,if(!empty(SA2->A2_TEL),Alltrim(SA2->A2_DDD+SA2->A2_TEL),""))
      oHTMLRet:ValByName( "PC_CNPJF"  ,transform(SA2->A2_CGC,"@R 99.999.999/9999-99"))
      oHTMLRet:ValByName( "PC_CEPF"   ,transform(SA2->A2_CEP,"@R 99999-999"))
      oHTMLRet:ValByName( "PC_UFF"    ,SA2->A2_EST )
      //oHTMLRet:ValByName( "PC_FAXF"   ,if (!empty(SA2->A2_FAX),transform(SA2->A2_DDD+SA2->A2_FAX,"@R (99) 9999-9999"),""))
      oHTMLRet:ValByName( "PC_FAXF"   ,if (!empty(SA2->A2_FAX),Alltrim(SA2->A2_DDD+SA2->A2_FAX),""))
      oHTMLRet:ValByName( "PC_IEF"    ,SA2->A2_INSCR)
      oHTMLRet:ValByName( "PC_NUM"    ,SC7->C7_NUM     )
      oHTMLRet:ValByName( "PCEMIS"    ,dtoc(SC7->C7_EMISSAO))
      while !SC7->(EOF()) .AND. SC7->C7_FILIAL == _cFil .AND. SC7->C7_NUM == _cNumPed
         // Atualiza campo que determina que o e-mail foi enviado
         // validacao para nao permitir que o e-mail seja enviado uma vez para cada item
         RecLock("SC7",.F.)
         SC7->C7_SENVIA  := .T.
         SC7->C7_LGENVIO := c7lgenvio+"="+DTOS(DATE())+time()
         MsUnlock()
         cProdForn := _GetCodProd(SA2->A2_COD, SA2->A2_LOJA, SC7->C7_PRODUTO)
         AAdd( (oHTMLRet:ValByName( "PC.IT"     )) , SC7->C7_ITEM    )
         AAdd( (oHTMLRet:ValByName( "PC.COD"    )) , SC7->C7_PRODUTO )
         AAdd( (oHTMLRet:ValByName( "PC.CODFOR"    )) , Alltrim(SC7->C7_SPRDFOR))
         AAdd( (oHTMLRet:ValByName( "PC.DESC"   )) , Alltrim(fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_DESC")) + cProdForn )
         If nTipo == 2 .AND. !Vazio(SC7->C7_SEGUM)
            AAdd( (oHTMLRet:ValByName( "PC.QTD"    )) , transform(SC7->C7_QTSEGUM,"@e 99,999.99")   )
            AAdd( (oHTMLRet:ValByName( "PC.UN"     )) , fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_SEGUM")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLUNI"  )) , transform(SC7->C7_TOTAL/SC7->C7_QTSEGUM,"@e 9999,999.99")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLTOT"  )) , transform(SC7->C7_TOTAL,"@e 9999,999.99")  )
         Else
            AAdd( (oHTMLRet:ValByName( "PC.QTD"    )) , transform(SC7->C7_QUANT,"@e 99,999.99")   )
            AAdd( (oHTMLRet:ValByName( "PC.UN"     )) , fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_UM")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLUNI"  )) , transform(SC7->C7_PRECO,"@e 9999,999.99")  )
            AAdd( (oHTMLRet:ValByName( "PC.VLTOT"  )) , transform(SC7->C7_TOTAL,"@e 9999,999.99")  )
         EndIf
         AAdd( (oHTMLRet:ValByName( "PC.IPI"    )) , SC7->C7_IPI  )
         AAdd( (oHTMLRet:ValByName( "PC.DTENT"  )) , dtoc(SC7->C7_DATPRF))
         AAdd( (oHTMLRet:ValByName( "PC.OBS"    )) , alltrim(SC7->C7_OBS))
         nValPed   += SC7->C7_TOTAL
         nValFrete += SC7->C7_VALFRE
         nValDesp  += SC7->C7_DESPESA
         nValSegu  += SC7->C7_SEGURO
         nValDesc  += SC7->C7_VLDESC
         nValIPI   += SC7->C7_VALIPI
         nValICMS  += SC7->C7_VALICM
         cTipFret  := SC7->C7_TPFRETE
         cCondPag  := SC7->C7_COND
         If ! Empty(SC7->C7_STRANSP)
            cTransp := Alltrim(SC7->C7_STRANSP) +" "+ Alltrim(fBuscaCpo("SA4",1,xFilial("SA4") + SC7->C7_STRANSP , "A4_NOME"))
         Else
            cTransp := " - "
         EndIf
         If ! Empty(SC7->C7_SENTREG)
            cEntrega := Alltrim(SC7->C7_SENTREG)
         Else
            cEntrega := " - "
         EndIf
         SC7->(dbSkip())
      End
      // PREENCHE OBS
      oHTMLRet:ValByName( "PC_VLPRO"    , transform(nValPed  ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_VLFR"     , transform(nValFrete,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_DESP"     , transform(nValDesp ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_SEG"      , transform(nValSegu ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_TOTNF"    , transform((nValPed + nValFrete + nValDesp + nValSegu + nValIPI) - nValDesc,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_ICMS"     , transform(nValICMS ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_IPI"      , transform(nValIPI  ,"@e 9999,999.99"))
      oHTMLRet:ValByName( "PC_TPFR"     , tipoFrete(cTipFret))
      oHTMLRet:ValByName( "PC_CONPA"    , fBuscaCpo("SE4",1,xFilial("SE4") + cCondPag , "E4_DESCRI") )
      // Transportadora
      oHTMLRet:ValByName( "PC_TRANSP"   , cTransp )
      // Endereço de entrega informada na analise da cotação
      oHTMLRet:ValByName( "PC_ENTREGA"   , cEntrega )
      //****************************************************************
      // aviso de NDF
      aNdfs:=u_avisandf(SA2->A2_COD, SA2->A2_LOJA,3)
      // {ase2->e2_prefixo, ase2->e2_num, ase2->e2_parcela, ase2->e2_emissao, ase2->e2_saldo, ase2->e2_ndfsldd})
      if len(aNdfs)==0
         aNdfs:={{"","","","",0,0}}
      endif
      if len(aNdfs)>0
         for ni:=1 to len(aNDFs)
            AAdd( (oHTMLRet:ValByName( "NDF.DOC"    )) , andfs[ni][2])
            AAdd( (oHTMLRet:ValByName( "NDF.PFX"    )) , andfs[ni][1])
            AAdd( (oHTMLRet:ValByName( "NDF.DAT"    )) , andfs[ni][4])
            AAdd( (oHTMLRet:ValByName( "NDF.VAL"    )) , transform(andfs[ni][5],"@e 99,999,999.99")   )
         next
      endif
      //****************************************************************
      cFile:= dtos(date()) + strtran(time(),":","")+".htm"
      // Verifica log de email de PCs
      DBSELECTAREA("SC7")
      DBSETORDER(1)  // FILIAL+NUM
      DBSEEK(_cFil + _cNumPed )
      lc7reenv:=.f.
      dbselectarea("ZC7")
      dbsetorder(1) // filial+filped+num+data+HORA
      dbseek(xfilial("ZC7")+_cFil+ _cNumPed)
      if found()
         lc7reenv:=.t.
      endif
      reclock("ZC7",.T.)
      ZC7->ZC7_FILPED:=_cFil
      ZC7->ZC7_NUM   :=_cNumPed
      ZC7->ZC7_DATA  :=DATE()
      ZC7->ZC7_HORA  :=TIME()
      ZC7->ZC7_USR   :=RETCODUSR()
      ZC7->ZC7_REENV :=LC7REENV
      ZC7->ZC7_SCHED :=ISBLIND()
      MSUNLOCK()
      // -- envia email
      oProcess:cTo := cEmail  //Coloque aqui o destinatario do Email.
      oProcess:cBcc := "ti@stadtbus.com.br"
      cID := oProcess:Start("\workflow\copia")
      oProcess:Free()
      lRet := .T.
   Endif
Return lRet
///****************************************************************************************************************/
///****************************************************************************************************************/
///****************************************************************************************************************/
Static Function tipoFrete(cTipFrete)
   if cTipFrete == "C"
      Return "CIF"
   elseif cTipFrete == "F"
      Return "FOB"
   elseif cTipFrete == "T"
      Return "Por Conta Terceiros"
   elseif cTipFrete == "S"
      Return "Sem Frete"
   endIf
Return "Nenhum"

Static Function _GetCodProd(cCod, cLoja, cProd)
   Local cRet := ""
   dbSelectArea("SA5")
   SA5->(dbSetOrder(1)) // A5_FILIAL+A5_FORNECE+A5_LOJA+A5_PRODUTO
   If SA5->(MsSeek( xFilial("SA5") + cCod + cLoja + cProd ))
      cRet := " - (" + Alltrim(SA5->A5_CODPRF) + ")"
   Endif
Return cRet
///*######################################################################
////## *************  ASSIS ** 13/09/19                    ###############
////######################################################################*/
Static Function CriahtmPC(_cFil,_cNumPed,cEmail,nTipo )
   // -- variaveis para processo
   Local   lRet        := .F.
   // -- variaveis para pedido de compra
   Local   nValFrete  := 0
   Local   nValPed    := 0
   Local   nValDesp   := 0
   Local   nValSegu   := 0
   Local   nValDesc   := 0
   Local   nValIPI    := 0
   Local   nValICMS   := 0
   Local   cTipFret   := ""
   Local   cCondPag   := ""
   Local   cURLLogo    := ""// Endereço do logo da empresa carregado no html
   Local   cWid        := ""// Largura do logo carregado no html
   Local   cHei        := ""// Altura do logo carregado no html
   Local   cTransp     := ""
   Local   cMsgXML     := "" // Mensagem no topo do e-mail
   Local cNomeEmp := ""
   Local cEndEmp := ""
   Local cBairEmp := ""
   Local cCidEmp := ""
   Local cFoneEmp := ""
   Local cCNPJEmp := ""
   Local cCEPEmp := ""
   Local cEstEmp := ""
   Local cFaxEmp := ""
   Local cIEEmp := ""
   Local cTelEmp := ""
   ///* Incluído em 19/01/2019 por Dario Jr. Objetivo: Adequação Protheus versão 12*/
   Local cEntrega := ""
   ///* 19/01/2019 */
   Local cProdForn := ""
   Private cComprador := ""
   Private cAlter    := ""
   Private cAprov    := ""
   Private lNewAlc    := .F.
   Private lLiber     := .F.
   Private lRejeit    := .F.
   // --
   // Assis
   //
   cArquivo:="\workflow\pedcom_env.htm"    // Abre arquivo htm modelo.
   cArqTxt := cArquivo
   // Abre o arquivo
   nHdl := fOpen(cArqTxt,0)
   IF nHdl == -1
      IF FERROR()== 516
         ALERT("Feche o programa que gerou o arquivo.")
      EndIF
   EndIf
   If nHdl == -1
      MsgAlert("O arquivo de nome "+cArquivo+" nao pode ser aberto! Verifique os parametros.","Atencao!")
      Return
   Endif
   cString := FReadStr( nHdl, 1048476 ) //cópia do codigo do HTM-Modelo para variavel
   // -- preenche dados de email a ser enviado
   dbSelectArea("SA2")
   dbsetOrder(1)
   dbSelectArea("SC7")
   dbsetOrder(1)
   dbSelectArea("SY1")
   SY1->(DbSetOrder(3)) // Y1_USER
   SC7->(dbGoTop())
   SC7->(msSeek(_cFil + _cNumPed ))
   SA2->(msSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA))
   // Preenche informações para buscar logo conforme a empresa
   If SubStr(SM0->M0_CODFIL,1,2) == "01" // Stadtbus
      cURLLogo := "http://imagizer.imageshack.us/a/img924/56/eOEavi.png"
      cWid := "201"
      cHei := "60"
      cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
   EndIf
   If SubStr(SM0->M0_CODFIL,1,2) == "02" // Conesul
      cURLLogo := "http://imagizer.imageshack.us/a/img923/8764/6gqtrj.png"
      cWid := "200"
      cHei := "48"
      cMsgXML := "Enviar XML da NF-e para o e-mail: notas@conesulrs.com.br"
   EndIf
   If SubStr(SM0->M0_CODFIL,1,2) == "03" // Sevilha
      cURLLogo := "http://imagizer.imageshack.us/a/img923/4237/k4dDFj.png"
      cWid := "200"
      cHei := "64"
      cMsgXML := "Enviar XML da NF-e para o e-mail: notas@stadtbus.com.br"
   EndIf
   cNomeEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_NOMECOM"))
   cEndEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_ENDCOB"))
   cBairEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_BAIRCOB"))
   cCidEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CIDCOB"))
   cFoneEmp  := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_TEL"))
   cCNPJEmp  := Transform(Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CGC")) , "@R 99.999.999/9999-99")
   cCEPEmp   := Transform(Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_CEPCOB")),"@R 99999-999")
   cEstEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_ESTCOB"))
   cFaxEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_FAX"))
   cIEEmp    := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_INSC"))
   cTelEmp   := Alltrim(Posicione("SM0",1,"01"+_cFil,"M0_TEL"))
   //cString := STRTRAN(cString, “Ser”, “Programar”)
   cString := STRTRAN(cString, "!cURLLogo!" , cURLLogo )
   cString := STRTRAN(cString, "!cWid!"     , cWid )
   cString := STRTRAN(cString, "!cHei!"     , cHei )
   cString := STRTRAN(cString, "%cMsgXML%"  , cMsgXML )
   //preenche dados da empresa
   cString := STRTRAN(cString, "%PC_EMP%"   ,cNomeEmp)
   cString := STRTRAN(cString, "%PC_END%"   ,cEndEmp  )
   cString := STRTRAN(cString, "%PC_BAI%"   ,cBairEmp )
   cString := STRTRAN(cString, "%PC_CID%"   ,cCidEmp )
   cString := STRTRAN(cString, "%PC_FONE%"  ,if(!empty(cFoneEmp),Alltrim(cFoneEmp),""))
   cString := STRTRAN(cString, "%PC_CNPJ%"  ,cCNPJEmp )
   cString := STRTRAN(cString, "%PC_CEP%"   ,cCEPEmp )
   cString := STRTRAN(cString, "%PC_UF%"    ,cEstEmp )
   cString := STRTRAN(cString, "%PC_FAX%"   ,if(!empty(cFaxEmp),Alltrim(cFaxEmp),""))
   cString := STRTRAN(cString, "%PC_IE%"    ,cIEEmp)
   If SY1->(dbSeek("0101  " + SC7->C7_USER))
      cString := STRTRAN(cString, "%PC_COMPRA%"  , Alltrim(UsrFullName(SC7->C7_USER)+" | " + Alltrim(SY1->Y1_EMAIL)+" | " + Alltrim(SY1->Y1_TEL)   ))
   Else
      cString := STRTRAN(cString, "%PC_COMPRA%"  , Alltrim(UsrFullName(SC7->C7_USER)))
   EndIf
   //preenche dados de fornecedor
   cString := STRTRAN(cString, "%PC_FORN%"   ,SA2->A2_NOME   )
   cString := STRTRAN(cString, "%PC_CODF%"   ,SA2->A2_COD    )
   cString := STRTRAN(cString, "%PC_LOJAF%"  ,SA2->A2_LOJA   )
   cString := STRTRAN(cString, "%PC_ENDF%"   ,SA2->A2_END    )
   cString := STRTRAN(cString, "%PC_BAIF%"   ,SA2->A2_BAIRRO )
   cString := STRTRAN(cString, "%PC_CIDF%"   ,SA2->A2_MUN )
   //cString := STRTRAN(cString,% "PC_FONEF"  ,if(!empty(SA2->A2_TEL),transform(SA2->A2_DDD+SA2->A2_TEL,"@R (99) 9999-9999"),""))
   cString := STRTRAN(cString, "%PC_FONEF%"  ,if(!empty(SA2->A2_TEL),Alltrim(SA2->A2_DDD+SA2->A2_TEL),""))
   cString := STRTRAN(cString, "%PC_CNPJF%"  ,transform(SA2->A2_CGC,"@R 99.999.999/9999-99"))
   cString := STRTRAN(cString, "%PC_CEPF%"   ,transform(SA2->A2_CEP,"@R 99999-999"))
   cString := STRTRAN(cString, "%PC_UFF%"    ,SA2->A2_EST )
   //cString := STRTRAN(cString,% "PC_FAXF"   ,if (!empty(SA2->A2_FAX),transform(SA2->A2_DDD+SA2->A2_FAX,"@R (99) 9999-9999"),""))
   cString := STRTRAN(cString, "%PC_FAXF%"   ,if (!empty(SA2->A2_FAX),Alltrim(SA2->A2_DDD+SA2->A2_FAX),""))
   cString := STRTRAN(cString, "%PC_IEF%"    ,SA2->A2_INSCR)
   cString := STRTRAN(cString, "%PC_NUM%"    ,SC7->C7_NUM     )
   cString := STRTRAN(cString, "%PCEMIS%"    ,dtoc(SC7->C7_EMISSAO))
   //grade de produtos
   ccBlocoItens:=""  /// Variavel que recebrá todo o conteudo dos itens já com formatação do html.
   CrLf:=chr(13)+chr(10)
   BLOKITO:='<tr><td class="style167" align="left">%PC.IT%</td><td class="style162" align="left"><div class="style21" align="left">%PC.COD%</div></td><td class="style162" align="left"><div class="style21" align="left">%PC.CODFOR%</div></td><td class="style162" align="left"><div class="style21" align="left">%PC.DESC%</div></td><td class="style162" align="right">%PC.QTD%</td><td class="style162" align="right">%PC.QTDSALDO%</td><td class="style162" align="left">%PC.UN%</td><td class="style162" align="right"><span class="style179">%PC.VLUNI%</span></td><td class="style162" align="right"><span class="style179">%PC.VLTOT%</span></td><td class="style162" align="right"><span class="style179">%PC.IPI%</span></td><td class="style162" align="left"><span class="style179">%PC.DTENT%</span></td><td class="style162" align="left"><span class="style179">%PC.OBS%</span></td></tr>'
   cTipoSC7:= IIF((SC7->C7_TIPO == 1 .OR. SC7->C7_TIPO == 3),"PC","AE")
   If cTipoSC7 == "PC"
      dbSelectArea("SCR")
      dbSetOrder(1)
      If dbSeek(xFilial("SCR")+cTipoSC7+SC7->C7_NUM)
         cTst = ''
      Else
         If dbSeek(xFilial("SCR")+"IP"+SC7->C7_NUM)
            cTst = ''
         EndIf
      EndIf
   Else
      dbSelectArea("SCR")
      dbSetOrder(1)
      dbSeek(xFilial("SCR")+cTipoSC7+SC7->C7_NUM)
   EndIf
   If !Empty(SC7->C7_APROV) .Or. (Empty(SC7->C7_APROV) .And. SCR->CR_TIPO == "IP")
      lNewAlc := .T.
      cComprador := UsrFullName(SC7->C7_USER)
      If SC7->C7_CONAPRO != "B"
         IF SC7->C7_CONAPRO == "R"
            lRejeit   := .T.
         Else
            lLiber    := .T.
         EndIf
      EndIf
      While !Eof() .And. SCR->CR_FILIAL+Alltrim(SCR->CR_NUM) == xFilial("SCR")+Alltrim(SC7->C7_NUM) .And. SCR->CR_TIPO $ "PC|AE|IP"
         cAprov += SCR->CR_NIVEL+" ["
         Do Case
            Case SCR->CR_STATUS=="02" //Pendente
               cAprov += "BLQ"
            Case SCR->CR_STATUS=="03" //Liberado
               cAprov += "Ok"
            Case SCR->CR_STATUS=="04" //Bloqueado
               cAprov += "BLQ"
            Case SCR->CR_STATUS=="05" //Nivel Liberado
               cAprov += "##"
            Case SCR->CR_STATUS=="06" //Rejeitado
               cAprov += "REJ"
               OtherWise                 //Aguar.Lib
               cAprov += "??"
         EndCase
         cAprov += "] - "
         dbSelectArea("SCR")
         dbSkip()
      Enddo
      If !Empty(SC7->C7_GRUPCOM)
         dbSelectArea("SAJ")
         dbSetOrder(1)
         dbSeek(xFilial("SAJ")+SC7->C7_GRUPCOM)
         While !Eof() .And. SAJ->AJ_FILIAL+SAJ->AJ_GRCOM == xFilial("SAJ")+SC7->C7_GRUPCOM
            If SAJ->AJ_USER != SC7->C7_USER
               If SAJ->(FieldPos("AJ_MSBLQL") > 0)
                  If SAJ->AJ_MSBLQL == "1"
                     dbSkip()
                     LOOP
                  EndIf
               EndIf
               cAlter += AllTrim(UsrFullName(SAJ->AJ_USER))+"/"
            EndIf
            dbSelectArea("SAJ")
            dbSkip()
         EndDo
      EndIf
   EndIf
   lAtdParc:=.F.
   lAtdTOT:=.T.
   while !SC7->(EOF()) .AND. SC7->C7_FILIAL == _cFil .AND. SC7->C7_NUM == _cNumPed
      lAtdParciT:=.F.
      lAtdTOTiT:=.T.
      if (SC7->C7_QUANT-SC7->C7_QUJE)>0
         lAtdTOT:=.F.
         lAtdTOTiT:=.F.
         if SC7->C7_QUJE>0
            lAtdParc:=.T.
            lAtdParcIt:=.T.
         endif
      endif
      cItBlocoItens:=BLOKITO                 // Bloco de codigo HTML do item. setado acima.
      cProdForn := _GetCodProd(SA2->A2_COD, SA2->A2_LOJA, SC7->C7_PRODUTO)
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.IT%"      , SC7->C7_ITEM    )
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.COD%"     , SC7->C7_PRODUTO )
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.CODFOR%"     , Alltrim(SC7->C7_SPRDFOR))
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.DESC%"    , Alltrim(fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_DESC")) + cProdForn )
      If nTipo == 2 .AND. !Vazio(SC7->C7_SEGUM)
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.QTD%"     , transform(SC7->C7_QTSEGUM,"@e 99,999.99")   )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.UN%"      , fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_SEGUM")  )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.VLUNI%"   , transform(SC7->C7_TOTAL/SC7->C7_QTSEGUM,"@e 9999,999.99")  )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.VLTOT%"   , transform(SC7->C7_TOTAL,"@e 9999,999.99")  )
      Else
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.QTD%"     , transform(SC7->C7_QUANT,"@e 99,999.99")   )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.QTDSALDO%"     , transform((SC7->C7_QUANT-SC7->C7_QUJE),"@e 99,999.99")   )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.UN%"      , fBuscaCpo("SB1",1,xFilial("SB1") + SC7->C7_PRODUTO , "B1_UM")  )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.VLUNI%"   , transform(SC7->C7_PRECO,"@e 9999,999.99")  )
         cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.VLTOT%"   , transform(SC7->C7_TOTAL,"@e 9999,999.99")  )
      EndIf
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.IPI%"     , transform(SC7->C7_IPI,"@e 99.99")  )
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.DTENT%"   , dtoc(SC7->C7_DATPRF))
      cItBlocoItens := STRTRAN(cItBlocoItens, "%PC.OBS%"    , alltrim(SC7->C7_OBS)+IIF(lAtdParcIt,'<td class="style190" align="Left" height="30" width="15%">  Atend.Parcial </td>',iif(lAtdTOTiT,'<td class="style190" align="Left" height="30" width="15%">  ATD.TOTAL </td>','')))
      nValPed   += SC7->C7_TOTAL
      nValFrete += SC7->C7_VALFRE
      nValDesp  += SC7->C7_DESPESA
      nValSegu  += SC7->C7_SEGURO
      nValDesc  += SC7->C7_VLDESC
      nValIPI   += SC7->C7_VALIPI
      nValICMS  += SC7->C7_VALICM
      cTipFret  := SC7->C7_TPFRETE
      cCondPag  := SC7->C7_COND
      If ! Empty(SC7->C7_STRANSP)
         cTransp := Alltrim(SC7->C7_STRANSP) +" "+ Alltrim(fBuscaCpo("SA4",1,xFilial("SA4") + SC7->C7_STRANSP , "A4_NOME"))
      Else
         cTransp := " - "
      EndIf
      If ! Empty(SC7->C7_SENTREG)
         cEntrega := Alltrim(SC7->C7_SENTREG)
      Else
         cEntrega := " - "
      EndIf
      ccBlocoItens+=cItBlocoItens+CHR(13)+CHR(10)
      SC7->(dbSkip())
   End
   //Alert(ccBlocoItens)
   cString := STRTRAN(cString, BLOKITO  , ccBlocoItens)
   cString := STRTRAN(cString, "%PC_VLPRO%"    , transform(nValPed  ,"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_VLFR%"     , transform(nValFrete,"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_DESP%"     , transform(nValDesp ,"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_SEG%"      , transform(nValSegu ,"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_TOTNF%"    , transform(((nValPed + nValFrete + nValDesp + nValSegu + nValIPI) - nValDesc),"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_ICMS%"     , transform(nValICMS ,"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_IPI%"      , transform(nValIPI  ,"@e 9999,999.99"))
   cString := STRTRAN(cString, "%PC_TPFR%"     , tipoFrete(cTipFret))
   cString := STRTRAN(cString, "%PC_CONPA%"    , fBuscaCpo("SE4",1,xFilial("SE4") + cCondPag , "E4_DESCRI") )
   // Transportadora
   cString := STRTRAN(cString, "%PC_TRANSP%"   , cTransp )
   // Endereço de entrega informada na analise da cotação
   cString := STRTRAN(cString, "%PC_ENTREGA%"   , cEntrega )
   //******************* ASSIS - 24/09/19 15:36 *************************************************
   cString := STRTRAN(cString, "%PC_COMPRADOR%"   , cComprador )
   cString := STRTRAN(cString, "%PC_COMP_ALT%"   , cAlter )
   cString := STRTRAN(cString, "%PC_SITUACAOPED%"   , If( lLiber , "PEDIDO LIBERADO" , IF(lRejeit,"PEDIDO LIBERADO","PEDIDO BLOQUEADO !!!")))
   cString := STRTRAN(cString, "%PC_CAPROV%"   , cAprov )
   //********************************************************************************************
   cFile:= "C:\TEMP\"+ dtos(date()) + strtran(time(),":","")+".htm"
   MEMOWRITE(cFile, cString)
   fClose(nHdl)
   winexec ("cmd /c start " + cFile)
   // -- envia email
   lRet := .T.
Return lRet
//******************************************************
user function LeefMail(pMensagem)
   // envia email de eventos para leef
   //Exemplo de chamada :
   //leeflog:="<html><font face='Courier New'><font size='2'><br>"
   //lefflog+="texto<br>"
   //leeflog+="</font></html>"
   //u_leefMail(leeflog)
   Local lfmailsrv:=GETMV("MV_RELSERV")
   Local lfmailfro:=GETMV("MV_RELACNT")
   Local lfmailpsw:=GETMV("MV_RELPSW")
   //local lfmailsrv:="smtp.gmail.com"    do workflow
   //Local lfmailfro:=GETMV("MV_WFMAIL")   do workflow
   //Local lfmailpsw:=GETMV("MV_WFPASSW")   do workflow
   Local lfmaildst:="ti@stadtbus.com.br; machado@leef.com.br"
   Local lfmailass:="NOTIFICACAO DE APROVACAO PENDENTE"
   local lfi      :=0
   local lfprocnam:=""
   Local lfServer
   Local lfRet
   Local lfMensag
   Default pMensagem:=""
   if ":"$lfmailsrv // remove a porta
      lfmailsrv:=left(lfmailsrv,at(":",lfmailsrv)-1)
   endif
   if empty(lfmaildst)
      return .t.
   endif
   if empty(pMensagem)  // se nao tem mensagem, envia uma pulha de chamada.
      pMensagem:="<hmtl>"
      for lfi:=1 to 30
         lfprocnam:=procname(lfi)+" ("+str(procline(lfi),6,0)+")"
         if empty(lfprocnam)
            exit
         endif
         pMensagem:=pMensagem+"<br>"+lfProcNam
      next
      pMensagem:=pMensagem+"</html>"
   endif
   lfMailTxt:=pMensagem
   lfServer := tMailManager():New()
   lfServer:SetUseTLS( .T. )
   lfServer:SetUseSSL( .T. )
   lfRet := lfServer:Init( "", lfmailsrv, lfmailfro, lfmailpsw,0,587 )
   if lfRet != 0
      cMsg := "Falha na inicialização do servidor SMTP : " + lfServer:GetErrorString( lfRet )
      return 0
   endif
   lfRet := lfServer:SetSMTPTimeout( 60 )
   if lfRet != 0
      cMsg := "Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
   endif
   lfRet := lfServer:SMTPConnect()
   if lfRet <> 0
      cMsg := "Falha ao conectar no Servidor SMTP: " + lfServer:GetErrorString( lfRet )
      return 0
   endif
   lfRet := lfServer:SmtpAuth( lfmailfro, lfmailpsw )
   if lfRet <> 0
      cMsg := "Falha ao autenticar no servidor SMTP : " + lfServer:GetErrorString( lfRet )
      lfServer:SMTPDisconnect()
      return 0
   endif
   lfMensag := TMailMessage():New()
   lfMensag:Clear()
   lfMensag:cDate    := cValToChar( Date() )
   lfMensag:cFrom    := lfmailfro
   lfMensag:cTo      := lfmaildst
   lfMensag:cSubject := lfmailass
   lfMensag:cBody    := lfmailtxt
   lfRet :=lfMensag:Send( lfServer )
   if lfRet <> 0
      cMsg := "Falha ao enviar a mensagem : " + lfServer:GetErrorString( lfRet )
   endif
   lfRet := lfServer:SMTPDisconnect()
   if lfRet <> 0
      cMsg := "Falha ao disconectar do servidor SMTP: " + lfServer:GetErrorString( lfRet )
   endif
Return 0
//****************************************************
user function pcNaoEnv
   local nevarea:=getarea()
   local cquery
   Local nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
   Local cc
   Local ni
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private noBrw1  := 0
   // LIMPA PEDIDOS QUE PASSARAM POR REAPROVACAO E NAO FORAM RE-ENVIADOS.
   //cquery:="UPDATE SC7010 SET C7_LGENVIO='ENV'"
   //cquery+=" FROM SC7010 C7"
   //cquery+=" INNER JOIN SD1010 D1 ON (C7_FILIAL=D1_FILIAL AND C7_NUM=D1_PEDIDO AND C7_ITEM=D1_ITEMPC AND D1.D_E_L_E_T_=' ')"
   //cquery+=" WHERE C7_LGENVIO=''"
   //cquery+=" AND C7.D_E_L_E_T_=' '"
   //cquery+=" AND C7_NUMSC<>''"
   //cquery+=" AND C7_LGAPROV<>''"
   //TCSqlExec( CQUERY )
   //
   cquery:="SELECT DISTINCT C7_FILIAL, C7_NUM, C7_NUMSC, CAST(C7_EMISSAO AS DATETIME) AS C7_EMISSAO, C7_CONAPRO, C7_LGENVIO, C7_LGAPROV "
   CQUERY+=" FROM "+RETSQLNAME("SC7")
   CQUERY+=" WHERE D_E_L_E_T_=' ' AND C7_LGENVIO='' AND C7_LGAPROV<>'' AND C7_NUMSC<>''"
   CQUERY+=" ORDER BY C7_FILIAL, C7_NUM"
   TCQUERY cQuery NEW ALIAS 'NAOENV'
   aCampos:={"C7_FILIAL","C7_NUM","C7_NUMSC","C7_EMISSAO","C7_CONAPRO","C7_LGENVIO","C7_LGAPROV"}
   DbSelectArea("SX3")
   DbSetOrder(2)  // campo
   for cc:=1 to len(acampos)
      DbSeek(acampos[cc])
      noBrw1++
      Aadd(aHoBrw1,{Trim(X3Titulo()),;  // titulo
      SX3->X3_CAMPO,;              // campo
      SX3->X3_PICTURE,;            // picture
      SX3->X3_TAMANHO,;            // tamanho
      SX3->X3_DECIMAL,;            // decimal
      "",;                         // validacao
      "",;                         // reservado   // USADO
      SX3->X3_TIPO,;               // tipo
      NIL,;                        // reservado   // F3
      NIL,;                        // reservado   // CONTEXT  (Real ou Virtual)
      NIL,;                        // reservado   // CBOX     (opções co COMBO)
      NIL,;                        // reservado   // RELACAO  (inicializador padrão)
      'AllwaysTrue()',;            // reservado   // WHEN     (modo de edicao)
      "A"})                        // reservado   // VISUAL   (Alterar ou Visualizar)
   next
   aCoBrw1:={}
   DBSELECTAREA("NAOENV")
   DBGOTOP()
   do while !eof()
      linha:={}
      For nI := 1 To noBrw1
         campo:="NAOENV->"+aHoBrw1[ni][2]
         aadd(linha, &(campo))
      Next
      aadd(linha,.f.)
      aadd(aCoBrw1, linha)
      dbskip()
   enddo
   DBSELECTAREA("NAOENV")
   DBCLOSEAREA()
   SetPrvt("oNev","oBtn1","oBrw1")
   oNev  := MSDialog():New( 092,232,505,1017,"Pedidos Aprovados não Enviados Automaticamente",,,.F.,,,,,,.T.,,,.T. )
   oBtn1 := TButton():New( 176,176,"Fecha",oNev,{||oNev:End()},037,012,,,,.T.,,"",,,,.F. )
   oBrw1 := MsNewGetDados():New(004,004,172,380,nOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',oNev,aHoBrw1,aCoBrw1 )
   oNev:Activate(,,,.T.)
   restarea(nevarea)
return
//****************************************************
