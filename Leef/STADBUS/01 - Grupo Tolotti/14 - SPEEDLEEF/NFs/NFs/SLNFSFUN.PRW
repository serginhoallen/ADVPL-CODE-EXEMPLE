//{IX} ================================================================================
//{IX} 000032 = User Function SLNFSSX1(aPerg, cPerg)
//{IX} 000085 = User Function SPEEDMS()
//{IX} 000095 = User Function SLNFSUFI(cUf)
//{IX} 000135 = User Function SLNFSDEL(cNumLote)
//{IX} 000150 = User Function SLNFSCON(aDoc)
//{IX} 000177 = User Function SLNFSUP(nRecSF2, cFlag, cNumNota)
//{IX} 000208 = User Function SLNFSRET(aRet)
//{IX} 000220 = User Function SLNFSRPS(aDoc)
//{IX} 000254 = User Function SLNFSPDF(cArquivo)
//{IX} 000267 = User Function SLNFSXML(aDoc)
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
// Referencia: SLNFSFUN.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  () Ponto de Entrada                      ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 30/01/2020                                                          ##
// Objetivo..: Funções genericas ultizadas na NFs SPEED Leef                       ##
//           :                                                                     ##
// ##################################################################################
User Function SLNFSSX1(aPerg, cPerg)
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
   aadd( aCpoPerg, 'X1_DEF05'   ) // 31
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
//****************************************
User Function SPEEDMS()
   Local nHH, nMM , nSS, nMS := seconds()
   nHH := int(nMS/3600)
   nMS -= (nHH*3600)
   nMM := int(nMS/60)
   nMS -= (nMM*60)
   nSS := int(nMS)
   nMS := (nMs - nSS)*1000
Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)
//****************************************
User Function SLNFSUFI(cUf)
   Local nX         := 0
   Local cRetorno   := ""
   Local aUF        := {}
   aadd(aUF, {"RO","11"})
   aadd(aUF, {"AC","12"})
   aadd(aUF, {"AM","13"})
   aadd(aUF, {"RR","14"})
   aadd(aUF, {"PA","15"})
   aadd(aUF, {"AP","16"})
   aadd(aUF, {"TO","17"})
   aadd(aUF, {"MA","21"})
   aadd(aUF, {"PI","22"})
   aadd(aUF, {"CE","23"})
   aadd(aUF, {"RN","24"})
   aadd(aUF, {"PB","25"})
   aadd(aUF, {"PE","26"})
   aadd(aUF, {"AL","27"})
   aadd(aUF, {"SE","28"})
   aadd(aUF, {"BA","29"})
   aadd(aUF, {"MG","31"})
   aadd(aUF, {"ES","32"})
   aadd(aUF, {"RJ","33"})
   aadd(aUF, {"SP","35"})
   aadd(aUF, {"PR","41"})
   aadd(aUF, {"SC","42"})
   aadd(aUF, {"RS","43"})
   aadd(aUF, {"MS","50"})
   aadd(aUF, {"MT","51"})
   aadd(aUF, {"GO","52"})
   aadd(aUF, {"DF","53"})
   aadd(aUF, {"EX","99"})
   If !Empty(cUF)
      nX := aScan(aUF,{|x| x[1] == cUF})
      If nX <> 0
         cRetorno := aUF[nX][2]
      EndIf
   EndIf
Return cRetorno
//****************************************
User Function SLNFSDEL(cNumLote)
   Local aAlias := GetArea()
   Local cAYa2  := "YA2"
   Local lRet   := .F.
   DbSelectArea(cAYa2)
   DbSetOrder(1)
   If DbSeek(xFilial(cAYa2)+cNumLote)
      Reclock(cAYa2,.F.)
      DbDelete()
      Msunlock()
      lRet := .T.
   EndIf
   RestArea(aAlias)
Return lRet
//****************************************
User Function SLNFSCON(aDoc)
   Local aAlias  := GetArea()
   Local cAYa2   := "YA2"
   Local aBusca  := {}
   Local aRet    := Nil
   If Len(aDoc) <= 0
      aRet := {{'ERRO:', 'Nenhum registro SPEED encontrado.', ''}}
      Return aRet
   EndIf
   DbSelectArea(cAYa2)
   DbSetOrder(2)
   If DbSeek(xFilial(cAYa2)+aDoc[1]+aDoc[2]+aDoc[3]+aDoc[4])
      aBusca := {(cAYa2)->YA2_LOTE, (cAYa2)->YA2_SERIE, STR(VAL((cAYa2)->YA2_DOC))}
      aBusca := U_ITSGet(aBusca, 54)
      If ValType(aBusca) == "C"
         aRet := {{"", aBusca, ""}}
      ElseIf ValType(aBusca) == "A"
         aRet := aBusca
      Else
         aRet := {}
      EndIf
   Else
      aRet := {{'ERRO:', 'Nenhum registro SPEED encontrado.', ''}}
   EndIf
   RestArea(aAlias)
Return aRet
//****************************************
User Function SLNFSUP(nRecSF2, cFlag, cNumNota)
   Local aAlias   := GetArea()
   Local aAreaSF2 := SF2->(GetArea())
   Local aAreaSF3 := SF3->(GetArea())
   Default cNumNota := ""
   DbSelectArea("SF2")
   DbGoTo(nRecSF2)
   If !EOF()
      // Tratar Aqui. o SLFLAG  - assis 26/08
      // cFlag := AllTrim(Posicione("SA1", 1, xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA, "A1_SLGERA"))
      RecLock("SF2")
      SF2->F2_SLFLAG := cFlag
      MsUnlock()
      DbSelectArea("SF3")
      DbSetOrder(5)
      If MsSeek(xFilial("SF3")+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_CLIENTE+SF2->F2_LOJA)
         RecLock("SF3")
         SF3->F3_CODRSEF := cFlag
         If cFlag == "S"
            SF3->F3_NFELETR := cNumNota
            SF3->F3_EMINFE  := SF2->F2_EMISSAO
         ElseIf Empty(cFlag)
            SF3->F3_NFELETR := ""
            SF3->F3_EMINFE  := CtoD("")
         EndIF
         MsUnlock()
      EndIf
   EndIf
   RestArea(aAlias)×
   RestArea(aAreaSF2)
   RestArea(aAreaSF3)
Return Nil
//****************************************
User Function SLNFSRET(aRet)
   Local cAuxText := ""
   Local cMsgErr  := ""
   If ValType(aRet) != "A" .Or. Len(aRet) <= 0
      cMsgErr := "Erro Inesperado! Favor entrar em contato com Leef Tecnologia!"
   ElseIf (cAuxText := AllTrim(Upper(aRet[1][1]))) == "ERRO:"
      cMsgErr := aRet[1][2]
   ElseIf cAuxText == "EXCEPTION"
      cMsgErr := aRet[1][3]
   EndIf
Return cMsgErr
//****************************************
User Function SLNFSRPS(aDoc)
   Local aAlias  := GetArea()
   Local cAYa2   := "YA2"
   Local aBusca  := {}
   Local aNota   := {}
   Local aRet    := {}
   If Len(aDoc) <= 0
      aRet := {{'ERRO:', 'Nenhum registro SPEED encontrado.', ''}}
      Return aRet
   EndIf
   DbSelectArea(cAYa2)
   DbSetOrder(2)
   If DbSeek(xFilial(cAYa2)+aDoc[1]+aDoc[2]+aDoc[3]+aDoc[4])
      aNota  := { AllTrim( STR(Val((cAYa2)->YA2_DOC)) ), AllTrim( (cAYa2)->YA2_SERIE ), "1" }
      aBusca := U_ITSGet(aNota, 55)
      If ValType(aBusca) == "C"
         If Alltrim(Substr(Upper(aBusca), 1, 4)) == "HTTP"
            If Alltrim(Substr(U_ITSDowNF(@aBusca, aNota[1]+aNota[2]), 1, 5)) $ 'ERRO:'
               aRet := {{'ERRO:', 'Não foi possível realizar o Download do PDF do RPS', ''}}
            Else
               aRet := {{"", aBusca, ""}}
            EndIf
         Else
            aRet := {{'ERRO:', 'URL Inconsistente para o Download do RPS', ''}}
         EndIF
      ElseIf ValType(aBusca) == "A"
         aRet := aBusca
      EndIf
   Else
      aRet := {{'ERRO:', 'Nenhum registro SPEED encontrado.', ''}}
   EndIf
   RestArea(aAlias)
Return aRet
//****************************************
User Function SLNFSPDF(cArquivo)
   Local nRet := 0
   Local cMsg := "Não foi possível abrir Boleto."
   If !File(cArquivo)
      MsgStop(cMsg, "Atenção")
      Return
   EndIf
   nRet := ShellExecute("open", cArquivo, "", "", 1)
   If nRet <= 32
      MsgStop(cMsg + CRLF + cArquivo, "Atenção")
   EndIf
Return
//****************************************
User Function SLNFSXML(aDoc)
   Local aAlias  := GetArea()
   Local cAYa2   := "YA2"
   Local aBusca  := {}
   Local aNota   := {}
   Local aRet    := {}
   If Len(aDoc) <= 0
      aRet := {{'ERRO:', 'Nenhum registro SPEED encontrado.', ''}}
      Return aRet
   EndIf
   DbSelectArea(cAYa2)
   DbSetOrder(2)
   If DbSeek(xFilial(cAYa2)+aDoc[1]+aDoc[2]+aDoc[3]+aDoc[4])
      aNota  := { AllTrim( STR(Val((cAYa2)->YA2_DOC)) ), AllTrim( (cAYa2)->YA2_SERIE ), "1" }
      aBusca := U_ITSGet(aNota, 56)
      If ValType(aBusca) == "C"
         aRet := {{"", aBusca, ""}}
      ElseIf ValType(aBusca) == "A"
         aRet := aBusca
      EndIf
   Else
      aRet := {{'ERRO:', 'Nenhum registro SPEED encontrado.', ''}}
   EndIf
   RestArea(aAlias)
Return aRet
//****************************************
