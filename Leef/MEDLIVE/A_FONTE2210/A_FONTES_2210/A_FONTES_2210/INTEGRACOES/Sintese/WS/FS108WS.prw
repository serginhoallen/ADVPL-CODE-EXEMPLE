//{IX} ================================================================================
//{IX} 000027 = User Function FS108WS(aParam)
//{IX} 000135 = static function formatTime(cFormat)
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'RWMAKE.CH'
Static cTitWebSrv := "WebService - Síntese"
Static cNomeB2Bws := "SINTESE"

User Function FS108WS(aParam)  // baixa cotacoes por schedule
   Local aTRB    := GetArea()
   Local cTimeNow:= Time()
   Local dDateNow:= Date()
   Local cTimeAux:= ''
   Local cDataAux:= ''
   // -- parametro para guardar ultima execucao de rotina de dowload de cotacoes bionexo
   Local aMVTime := {}
   // -- separa data e hora  da ultima execucao de download de cotacoes
   Local cDataPas:= ''
   Local cTimePas:= ''
   Local cPasso  := ''
   Local cMvApoTm:= ""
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
   // -- prepara ambiente para schedule.
   IF Valtype(aParam) == "A"
      RpcSetType(3)
      RpcSetEnv(aParam[1],aParam[2],,,"FAT")
      Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   endif
   aMVTime := strTokArr(GetMV('MV_APOTM'),';')
   PATH_XML:=GETMV("FS_FDXML")
   cMvApoTm:=dToc(date())+';'+left(time(),5)+":00;00:05:00"
   // -- separa data e hora  da ultima execucao de download de cotacoes
   cDataPas:= aMVTime[1]
   cTimePas:= left(aMVTime[2],5)+":00" // tira os segundos 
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
      //-------------------------------------------
      //-------------------------------------------
      // -- chama rotina de dowload
      u_FS102ws(nil,nil,cParamDe,cParamAte)
      //-------------------------------------------
      //-------------------------------------------
      // -- condicao de parada
      IF ( ctod(cDataPas) > dDateNow )
         restarea(aTRB)
         exit
      elseif (ctod(cDataPas) == dDateNow )
         aHora1:= strTokArr(cTimePas,':')
         aHora2:= strTokArr(cTimeNow,':')
         // -- verifica se periodo ja foi alcancado
         if val(aHora1[1]) > val(aHora2[1])
            restarea(aTRB)
            exit
         elseif val(aHora1[1]) == val(aHora2[1])
            if val(aHora1[2]) > val(aHora2[2])
               restarea(aTRB)
               exit
            endif
         endif
      endif
   EndDo
   // -- atualiza com ultima data de execucao
   putMV('MV_APOTM',cMvAPOTM)
   //
   RestArea(aTRB)
   IF Valtype(aParam) == "A"
      RpcClearEnv()
   endif   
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
