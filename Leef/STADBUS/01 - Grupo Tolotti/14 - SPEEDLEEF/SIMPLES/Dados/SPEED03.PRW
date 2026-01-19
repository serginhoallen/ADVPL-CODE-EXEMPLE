//{IX} ================================================================================
//{IX} 000023 = User function SPEED03(aIdSpeed)
//{IX} 000059 = Static Function cVldArray(aIdSpeed)
//{IX} 000088 = Static Function SPEEDMS()
//{IX} ================================================================================
#include "protheus.ch"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED03.PRW                                                         ##
// Parâmetros: aIdSpeed (Array multidimensional de duas posições)                  ##
// ..........: > aIdSpeed[][1] = Numero do documento                               ##
// ..........: > aIdSpeed[][2] = Id Speed                                          ##
// Retorno...: String com descrição do erro ou Array com situação título           ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 16/12/2019                                                          ##
// Objetivo..: Programa responsavel por enviar um titulo para remassa. Chamada     ##
//           : no PE M460FIM.                                                      ##
// ##################################################################################
User function SPEED03(aIdSpeed)
   Local cFunCham   := ProcName(1)
   Local cRet       := ""
   Local aRet       := {}
   Local aRetVld    := {}
   Local nI         := 0
   Local cCNPJ      := SM0->M0_CGC
   cHoraInicio := TIME()
   ConOut( "[INFO][SPEEDLEEF] [" + cFunCham + "] [" + DtoC( Date() ) + "] [" + SPEEDMS() + "] EXECUTANDO ENVIO DE REMESSA")
   If ValType(aIdSpeed) != "A"
      cRet := "** Dados para o envio da remessa estão incorretos"
      ConOut( "[INFO][SPEEDLEEF] [" + cFunCham + "] - " + cRet)
      Return cRet
   EndIf
   aRetVld := cVldArr2(aIdSpeed)
   If Len(aRetVld[1]) > 0
      If ValType(aRet := U_ITSPost(aRetVld[1], 4, cCNPJ)) != "A"
         aRet := {{"", "ERRO: Array retornado nulo", "", .F.}}
      ElseIf aScan(aRet, {|x| Alltrim(x[1]) == "ERRO:"}) > 0
         aRet := {{"", "Erro Inesperado", "", .F.}}
      EndIf
      For nI := 1 to Len(aRet)
         If AllTrim(aRet[nI][3]) != ""
            U_SPEEDUPF(aRet[nI][1]) // ## Grava Situação na tabela SE1
         EndIf
      Next nI
   EndIf
   For nI := 1 to Len(aRetVld[2])
      aAdd(aRet, aRetVld[2][nI])
   Next nI
   ConOut( "[INFO][SPEEDLEEF] [" + cFunCham + "] [" + DtoC( Date() ) + "] [" + SPEEDMS() + "] - Tempo: " + ElapTime( cHoraInicio, TIME() ) )
Return aRet

Static Function cVldArr2(aIdSpeed)
   Local aEnvia  := {}
   Local aErro   := {}
   For nI := 1 to Len(aIdSpeed)
      aAdd(aEnvia, aIdSpeed[nI][2])
   Next nI
Return  {aEnvia, aErro}

// Valida Dados para a transmissão de remessa.
// Retorna array multidimensional de 2 posições:
// [1] = Array de Ids Speeds para o envio
// [2] = Array com remessas com problemas
Static Function cVldArray(aIdSpeed)
   Local nI
   Local aEnvia  := {}
   Local aErro   := {}
   Local cMsgErr := ""
   For nI := 1 to Len(aIdSpeed)
      dbSelectArea("YA1")
      dbSetOrder(2)
      cMsgErr := ""
      If !dbSeek(aIdSpeed[nI][2])
         cMsgErr := AllTrim(aIdSpeed[nI][2]) + " - Boleto não encontrado na Tabela de integração"
      Else
         dbSelectArea("SE1")
         dbSetOrder(1)
         If !dbSeek(xFilial("SE1")+YA1->YA1_PREFIX+YA1->YA1_NUM+YA1->YA1_PARCEL+YA1->YA1_TIPO)
            cMsgErr := AllTrim(aIdSpeed[nI][2]) + " - Título não encontrado"
         Else
            If AllTrim(aIdSpeed[nI][2]) != AllTrim(SE1->E1_IDSPEED)
               cMsgErr := AllTrim(aIdSpeed[nI][2]) + " - Divergência encontrada."
            Else
               aAdd(aEnvia, aIdSpeed[nI][2])
            EndIf
         EndIf
      EndIf
      If cMsgErr <> ""
         aAdd(aErro, {aIdSpeed[nI][1], "ERRO: " + cMsgErr, "", .F.})
      EndIf
   Next nI
Return {aEnvia, aErro}

Static Function SPEEDMS()
   Local nHH, nMM , nSS, nMS := seconds()
   nHH := int(nMS/3600)
   nMS -= (nHH*3600)
   nMM := int(nMS/60)
   nMS -= (nMM*60)
   nSS := int(nMS)
   nMS := (nMs - nSS)*1000
Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)
