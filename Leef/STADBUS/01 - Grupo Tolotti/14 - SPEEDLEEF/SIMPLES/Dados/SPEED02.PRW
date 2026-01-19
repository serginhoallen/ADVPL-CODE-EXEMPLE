//{IX} ================================================================================
//{IX} 000026 = User function SPEED02()
//{IX} 000161 = Static Function vldPortado()
//{IX} 000188 = Static Function lVldOK()
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "aarray.ch"
#Include "json.ch"

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED02.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  () Ponto de Entrada                      ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 25/11/2019                                                          ##
// Objetivo..: Monta tela para usuário informar Portador para a transmissão e/ou   ##
//           : Impressão de boleto.                                                ##
//           : > Chamada via "Outras ações" do Funções contas a Receber            ##
//           : > Chamada via "Outras ações" do Pedido de Venda                     ##
//           : > A area de trabalho SE1 precisa estar ativa                        ##
// ##################################################################################
User function SPEED02()
   Local aAlias    := GetArea()
   Local lImpBol    := .F.
   Local lHPortado := .T.
//   Local cCNPJ     := ""
   Local aSpeedRet
   Local aMsg      := {}
   Local cImprime  := ""
   Private cGetAge    := Space(5)
   Private cGetBcNome := Space(30)
   Private cGetCli    := Space(50)
   Private cGetCont   := Space(10)
   Private cGetIDSPEED:= space(10)
   Private cGetNat    := Space(10)
   Private cGetParc   := Space(2)
   Private cGetPort   := Space(3)
   Private cGetURL    := ''
   Private cGetTip    := Space(3)
   Private cGetTit    := Space(9)
   Private cGetVal    := Space(16)
   Private cGetVen    := Space(10)
   Private cGetVenR   := Space(10)
   Private cTitTela   := "Boleto Speed Leef"
   Private lSLBol     := SuperGetMV("SL_IMPBOL", .F., "S")

   // PASS: Fazer filtro para o títulos que serão transmitidos
   If Select("SE1") <= 0 // ## Imprime boleto da posição SE1
      MsgBox("Título não encontrado.", cTitTela, "ALERT")
      Return
   EndIf
   dbSelectArea("SA1")
   dbSetOrder(1)
   If !dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
      MsgBox("Cliente não encontrado", cTitTela, "ALERT")
      RestArea(aAlias)
      Return
   EndIf
   if SA1->A1_SLGERA<>'S'
      MsgBox("Cliente não está habilitado para o SpeedLeef ", cTitTela, "ALERT")
      Return
   endif
/*   
   ApMsgInfo("Titulo " + SE1->E1_NUM  + CRLF + ;
   "Speed ID " + SE1->E1_IDSPEED + CRLF + ;
   "Tipo  " + SE1->E1_TIPO + CRLF + ;
   "Recno -> " + str(SE1->(recno())),"Aviso")
*/
   If !(lHPortado := Iif(Empty(SE1->E1_IDSPEED), .T., .F.))
      dbSelectArea("YA1")
      dbSetOrder(1)
      If DbSeek(SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)
         cGetPort := YA1->YA1_PORTAD
         cGetAge  := YA1->YA1_AGEDEP
         cGetCont := YA1->YA1_CONTA
         cGetIDSPEED := SE1->E1_IDSPEED
         cGetURL   := YA1->YA1_URLBOL
         vldPortado()
      EndIf
   EndIf
   SLCart(@cGetPort,@cGetAge,@cGetCont)
   cGetCli  := AllTrim(SE1->E1_CLIENTE) + " " + AllTrim(SE1->E1_LOJA) + " " + AllTrim(SA1->A1_NOME)
   cGetTit  := AllTrim(SE1->E1_NUM)
   cGetParc := AllTrim(SE1->E1_PARCELA)
   cGetTip  := AllTrim(SE1->E1_TIPO)
   cGetNat  := AllTrim(SE1->E1_NATUREZ)
   cGetVen  := AllTrim(DTOC(SE1->E1_VENCTO))
   cGetVenR := AllTrim(DTOC(SE1->E1_VENCREA))
   cGetVal  := AllTrim(STR(SE1->E1_VALOR))
   SetPrvt("oDlgImp","oSayCli","oSayTit","oSayParc","oSayTip","oSayNat","oSayVen","oSayVenR","oSayVal","oGetCli")
   SetPrvt("oGetParc","oGetTip","oGetNat","oGetVen","oGetVenR","oGetVal","oGrpBanco","oSayPort","oSayAgen","oSayIDSPEED")
   SetPrvt("oSayBcNome","oGetPort","oGetAge","oGetCont","oGetIDSPEED","oGetBcNome","oBtnOK","oBtnCanc")
   oDlgImp   := MSDialog():New( 166,350,430,876,cTitTela,,,.F.,,,,,,.T.,,,.T. )
   oSayCli   := TSay():New( 008,012,{||" Cliente"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayTit   := TSay():New( 024,012,{||"Titulo"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayParc  := TSay():New( 024,096,{||"Parcela"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayTip   := TSay():New( 024,140,{||"Tipo"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayNat   := TSay():New( 024,184,{||"Natureza"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayVen   := TSay():New( 040,012,{||"Vencimento"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayVenR  := TSay():New( 040,096,{||"Venc. Real"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayVal   := TSay():New( 040,176,{||"Valor"},oDlgImp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGetCli   := TGet():New( 008,048,{|u| If(PCount()>0,cGetCli:=u,cGetCli)},oDlgImp,164,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetCli",,)
   oGetTit   := TGet():New( 024,048,{|u| If(PCount()>0,cGetTit:=u,cGetTit)},oDlgImp,044,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetTit",,)
   oGetParc  := TGet():New( 024,120,{|u| If(PCount()>0,cGetParc:=u,cGetParc)},oDlgImp,012,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetParc",,)
   oGetTip   := TGet():New( 024,156,{|u| If(PCount()>0,cGetTip:=u,cGetTip)},oDlgImp,020,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetTip",,)
   oGetNat   := TGet():New( 024,212,{|u| If(PCount()>0,cGetNat:=u,cGetNat)},oDlgImp,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetNat",,)
   oGetVen   := TGet():New( 040,048,{|u| If(PCount()>0,cGetVen:=u,cGetVen)},oDlgImp,044,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetVen",,)
   oGetVenR  := TGet():New( 040,128,{|u| If(PCount()>0,cGetVenR:=u,cGetVenR)},oDlgImp,044,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetVenR",,)
   oGetVal   := TGet():New( 040,192,{|u| If(PCount()>0,cGetVal:=u,cGetVal)},oDlgImp,052,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetVal",,)
   oGrpBanco := TGroup():New( 060,012,105,244,"Dados Conta Bancária",oDlgImp,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSayPort  := TSay():New( 072,016,{||"Portador"},oGrpBanco,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayAgen  := TSay():New( 072,084,{||"Agencia"},oGrpBanco,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayCont  := TSay():New( 072,152,{||"Conta"},oGrpBanco,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayBcNome:= TSay():New( 088,016,{||"Nome"},oGrpBanco,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayIDSPEED  := TSay():New( 088,148,{||"Id TechFin"},oGrpBanco,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGetPort  := TGet():New( 072,040,{|u| If(PCount()>0,cGetPort:=u,cGetPort)},oGrpBanco,020,008,'',{|| vldPortado()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA6","cGetPort",,)
   oGetAge   := TGet():New( 072,112,{|u| If(PCount()>0,cGetAge:=u,cGetAge)},oGrpBanco,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetAge",,)
   oGetCont  := TGet():New( 072,176,{|u| If(PCount()>0,cGetCont:=u,cGetCont)},oGrpBanco,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetCont",,)
   oGetBcNome:= TGet():New( 088,040,{|u| If(PCount()>0,cGetBcNome:=u,cGetBcNome)},oGrpBanco,104,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetBcNome",,)
  oGetIDSPEED:= TGet():New( 088,176,{|u| If(PCount()>0,cGetIDSPEED:=u,cGetIDSPEED)},oGrpBanco,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cGetIDSPEED",,)
   oBtnOK    := TButton():New( 108,168,"OK",oDlgImp,{|| lImpBol := .T., If(!lHPortado, oDlgImp:End(), If(!lVldOK(), lImpBol := .F., oDlgImp:End()))},037,012,,,,.T.,,"",,,,.F. )
   oBtnCanc  := TButton():New( 108,208,"Cancelar",oDlgImp,{ || oDlgImp:End()},037,012,,,,.T.,,"",,,,.F. )
   oGetCli:Disable()
   oGetTit:Disable()
   oGetParc:Disable()
   oGetTip:Disable()
   oGetNat:Disable()
   oGetVen:Disable()
   oGetVenR:Disable()
   oGetVal:Disable()
   oGetAge:Disable()
   oGetCont:Disable()
   oGetBcNome:Disable()
   oGetIDSPEED:Disable() 
   If !lHPortado
      oGetPort:Disable()
   EndIf
   oDlgImp:Activate(,,,.T.)
   If lImpBol
      If lHPortado // True: Usuário informa portador (Precisa incluir boleto)
         aSpeedRet := U_SPEED01(4, cGetPort, cGetAge, cGetCont) // Inclui boleto e imprime
         memowrit("C:\TEMP\Retcru_assis_seped02.txt",varinfo("aSpeedRet",aSpeedRet))
         If ValType(aSpeedRet) == "A" .And. !Empty(aSpeedRet[1][3])
            If AllTrim(aSpeedRet[1][3]) $ "S3" // S3 = EMITIDO
               cImprime  := aSpeedRet[1][8]
               aSpeedRet := U_SPEED03({{aSpeedRet[1][1], aSpeedRet[1][2]}}) // ## Envia Remessa (NumDoc, IDSpeed)
               aMsg      := U_SPEEDRET(aSpeedRet, 3)
            EndIf
            if len(aSpeedRet[1])>=7
                 cImprime := aSpeedRet[1][7]
            endif
         EndIf
         If Len(aMsg) <= 0
            aMsg := U_SPEEDRET(aSpeedRet)  // Função que trata as MEnsagens de Retorno. OK ou com Erro.
         EndIf
         MsgBox(aMsg[1],aMsg[3], aMsg[2])
      Else
            cImprime := cGetURL 
            lSLBol := 'S'
            /*
            cCNPJ := SM0->M0_CGC
            If ValType(aSpeedRet := U_ITSPost({SE1->E1_IDSPEED}, 6, cCNPJ)) == "A"
               If AllTrim(aSpeedRet[1][1]) != "ERRO:"
                  //If AllTrim(aSpeedRet[1][3]) $ "S3|S9|S4|S5" // ## S3 - EMITIDO / S9 - *REMESSA / S4 - REJEITADO / S5 - REGISTRADO
                  //if AllTrim(aSpeedRet[1][3])  ="S1"   // assi tratar, conferir 16/11/20
                  if len(aSpeedRet[1])>=7
                     cImprime := aSpeedRet[1][7]
                  Else
                     MsgStop("Não é possível imprimir boleto com a Situação: " + U_SPEEDSIT(aSpeedRet[1][3]), "Atenção")
                  EndIf
                  If !Empty(U_SPEEDUPD(SE1->E1_ITSSIT, aSpeedRet[1][3])) // ## Verifica a necessidade de atualizar a situação na SE1
                     U_SPEEDUPF(aSpeedRet[1][1]) // ## Grava Situação na tabela SE1
                  EndIf
               else   
               EndIf
            EndIf
            */
      EndIf
      // ## Imprime Boleto
         If !Empty(cImprime) 
            U_SPEEDPDF(cImprime,lSLBol)
         EndIf
   EndIf
   RestArea(aAlias)
Return



Static Function SLCart(cGetPort,cGetAge,cGetCont)
    if empty(cGetPort)
      cGetPort:=PadR(AllTrim(SuperGetMV("SL_PORTAUT", .F., "")), TamSX3("A6_COD")[01])
    endif
    if empty(cGetAge)
      cGetAge:=PadR(AllTrim(SuperGetMV("SL_AGETAUT", .F., "")), TamSX3("A6_AGENCIA")[01])
    endif
    if empty(cGetCont)
      cGetCont:=PadR(AllTrim(SuperGetMV("SL_CONTAUT", .F., "")), TamSX3("A6_NUMCON")[01])
    endif
Return

// Valida Portador
// Retorno: .T. = Tudo certo; .F. = Problemas
Static Function vldPortado()
   Local lRetorna := .T.
   If Empty(cGetPort)
      cGetAge    := Space(5)
      cGetCont   := Space(10)
      cGetBcNome := Space(30)
      Return lRetorna
   EndIf
   If Empty(cGetAge)
      cGetAge := ""
   EndIf
   If Empty(cGetCont)
      cGetCont := ""
   EndIf
   dbSelectArea("SA6")
   dbSetOrder(1)
   If !(dbSeek(xFilial("SA6")+cGetPort+cGetAge+cGetCont))
      MsgBox("Portador inválido. Tente novamente", cTitTela, "ALERT")
      lRetorna := .F.
   Else
      cGetAge    := SA6->A6_AGENCIA
      cGetCont   := SA6->A6_NUMCON
      cGetBcNome := SA6->A6_NOME
   EndIf
Return lRetorna
// Valida tela
// Retorno: .T. = Tudo certo; .F. = Problemas
Static Function lVldOK()
   Local lRetorna := .T.
   If Empty(cGetPort) .Or. Empty(cGetAge) .Or. Empty(cGetCont)
      MsgBox("Portador inválido. Favor informar uma conta bancária ", cTitTela, "ALERT")
      lRetorna := .F.
   EndIf
Return lRetorna
