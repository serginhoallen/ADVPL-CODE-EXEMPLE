//{IX} ================================================================================
//{IX} 000028 = User Function FB108WS(aParam)
//{IX} 000129 = static function formatTime(cFormat)
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'RWMAKE.CH'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB108ws   ³ Autor ³ Alisson R. Teles           ³ Data ³ 11/08/15  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄsÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Rotina que trata de restauracao de cotacoes que nao foram baixadas³±±
//±±³          ³BIONEXO                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FB108WS(aParam)  // 21/12/21
   Local aTRB    := GetArea()
   Local nHdl    := 0
   Local cTimeNow:= Time()
   Local dDateNow:= Date()
   Local cTimeAux:= ''
   Local cDataAux:= ''
   // -- parametro para guardar ultima execucao de rotina de dowload de cotacoes bionexo.
   Local aMVTime := {}
   // -- separa data e hora  da ultima execucao de download de cotacoes
   Local cDataPas:= ''
   Local cTimePas:= ''
   Local cPasso  := ''
   //-----------------------------------------
   // variaveis utilizadas pelo T11 e CalcVals
   Private n5ValCur  := 0
   Private c5TpVndn  := '01'
   Private nbPrMinCad:= 0
   Private nbTotal   := 0
   Private cAvisos   := ""
   Private UBSTATINT := ""
   private PATH_XML  :=""
   //-----------------------------------------
   // -- prepara ambiente para schedule
   conout(replicate("#",80))
   conout("MACHADO - MONITOR BIONEXO - FB108WS - INICIO "+dtoc(date())+" "+time())
   conout("Empresa/Filial "+aParam[1]+aParam[2])
   conout(replicate("-",80))
   IF Valtype(aParam) == "A"
      ////conout("--> SCHEDULE APARAM[1]:"+APARAM[1]+" APARAM[2]:"+APARAM[2])
      RpcSetType(3)
      lMac:=RpcSetEnv(aParam[1],aParam[2],,,"FAT")
      ////conout("--> SCHEDULE RPCSETENV:"+IF(LMAC," OK"," ERRO"))
      Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
      // -- validacao de semaforo
      nHdl := u_Sem006("dowload_cotacoes_kalvin"+aParam[2])
      IF nHdl == 0
         conout("dowload de cotacoes ja em uso-Processo interrompido para "+aParam[1]+aParam[2])
         RpcClearEnv()
         Return
      endif
   endif
   aMVTime := strTokArr(GetMV('MV_BIOTM'),';')
   PATH_XML:=GETMV("FB_FDXML")
   // -- separa data e hora  da ultima execucao de download de cotacoes
   cDataPas:= aMVTime[1]
   cTimePas:= aMVTime[2]
   cPasso  := aMVTime[3]
   // -- faz a sequencia de repeticoes ate chegar no horario atual
   While (.T.)
      cTimeAux := cValToChar(SomaHoras(cTimePas,cPasso)) // -- soma ao horario ate um passo do horario anterio
      cTimeAux := formatTime(cTimeAux)
      cDataAux := cDataPas
      cTimePas := formatTime(cTimePas)
      // -- verifica se houve troca de dia para devidas conversoes
      aHoraAux := strTokArr(cTimeAux,':')
      // -- validacao para qunado hegar a meia noite
      if val(aHoraAux[1]) == 24
         cDataAux    := dToc(ctod(cDataPas) + 1 )
         cTimeAux    := formatTime(cValToChar(SubHoras(cTimeAux,'24:00:00')))
      endif
      cParamDe  := cDataPas + ' ' + cTimePas
      cParamAte := cDataAux + ' ' + cTimeAux
      // -- hora passada assume a hora anterior com passo
      cTimePas := cTimeAux
      cDataPas := cDataAux
      // -- chama rotina de dowload
      conout("cParamDe : " + cParamDe)
      conout("cParamAte: " + cParamAte)
      u_fb102ws(nil,nil,cParamDe,cParamAte)
      // -- condicao de parada
      IF ( ctod(cDataPas) > dDateNow )
         restarea(aTRB)
         return nil
      elseif (ctod(cDataPas) == dDateNow )
         aHora1:= strTokArr(cTimePas,':')
         aHora2:= strTokArr(cTimeNow,':')
         // -- verifica se periodo ja foi alcancado
         if val(aHora1[1]) > val(aHora2[1])
            restarea(aTRB)
            return nil
         elseif val(aHora1[1]) == val(aHora2[1])
            if val(aHora1[2]) > val(aHora2[2])
               restarea(aTRB)
               return nil
            endif
         endif
      endif
   EndDo
   If nHdl > 0
      u_Sem006(nHdl)
      nHdl := 0
   Endif
   IF Valtype(aParam) == "A"
      RpcClearEnv()
   endif
   RestArea(aTRB)
   conout(replicate("-",80))
   conout("Empresa/Filial "+aParam[1]+aParam[2])
   conout("MACHADO - MONITOR BIONEXO - FB108WS - FIM "+dtoc(date())+" "+time())
   conout(replicate("#",80))
Return nil
// -- funcao para formatar variavel de horas
static function formatTime(cFormat)
   Local cRetFormat := StrTran(cFormat,'.',':')
   Local aFormat    := strTokArr(cRetFormat,':')
   local _nX
   cRetFormat := ''
   if len(aFormat) < 3
      for _nX := len(aFormat) + 1 to 3
         aadd(aFormat, '00')
      next _nX
   endif
   // -- formata em tamanho dois e :
   for _nX := 1 to len(aFormat)
      // --- valida caracteristicas de hora
      if _nX == 1
         cRetFormat += padl(aFormat[_nX],2,'0')
      endif
      if _nX != 1
         cRetFormat += padr(aFormat[_nX],2,'0')
      endif
      // -- validacao para ocorrencia de ultimo :
      if _nX != len(aFormat)
         cRetFormat += ':'
      endif
   next _nX
Return cRetFormat
