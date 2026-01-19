//{IX} ================================================================================
//{IX} 000013 = User Function RelPont
//{IX} 000076 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{IX} 000225 = user function popula_p8
//{IX} 000241 = Static function DtToSd(pdt)
//{IX} 000257 = Static function SdToDt(psd)
//{IX} 000288 = Static function SdToTp(psd)
//{IX} 000318 = Static function QryToTrb(pQuery, pAdCpo, pIdx)  // query para ArqTrab
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"
//*******************************************************
User Function RelPont()
   Local cDesc1       := "Relação de ponto fora de padrão."
   Local cDesc2       := "Relatório personalizado."
   Local cDesc3       := "Irregularidades no Ponto Eletronico"
   Local cPict        := ""
   Local titulo       := "Irregularidades no Ponto Eletronico"
   Local nLin         := 80
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd         := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 132
   Private tamanho    := "M"
   Private nomeprog   := "RELPONTO"
   Private nTipo      := 18
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "ERROS__SP8"
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "RELPONTO"
   Private cArqTrb   :=""
   Private cString := "SP8"
   Private aPerg :={}
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3
   aAdd( aPerg , { "01", "Matricula De..?" , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SRA"})
   aAdd( aPerg , { "02", "Matricula Ate.?" , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SRA"})
   aAdd( aPerg , { "03", "C.Custo De....?" , "mv_ch3", "C",  9 , 0 ,"MV_PAR03","G" ,"CTT"})
   aAdd( aPerg , { "04", "C.Custo Ate...?" , "mv_ch4", "C",  9 , 0 ,"MV_PAR04","G" ,"CTT"})
   aAdd( aPerg , { "05", "Data De.......?" , "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,""   })
   aAdd( aPerg , { "06", "Data Ate......?" , "mv_ch6", "D",  8 , 0 ,"MV_PAR06","G" ,""   })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09]
         MsUnlock()
      End
   Next
   Pergunte(CPERG,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   Cabec1:="Da Matricula: "+mv_par01+" Ate "+mv_par02+" Do C.Custo: "+mv_par03+" Ate : "+mv_par04+" De : "+dtoc(mv_par05)+" Ate "+dtoc(mv_par06)
   Cabec2:="Relaciona : Intervalo <1H ou >2H; >10H Trabalhadas ou <11H de Descanso; >7 Dias Sem Descanso e >6H sem intervalo."
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//*******************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //1.      >10 horas trabalhadas
   //2.      <11 horas de descanso
   //3.      <1 ou >2 horas de intervalo
   //4.      >6 horas sem intervalo
   //5.      >7 dias ininterruptos
   // considera que a busca seja por DATAAPO de forma que sempre o primeiro registro seja a primeira batida (entrada) na data.
   // --------------------------------
   Local nDescMin:=0.45833 // descanso minimo 11 HORAS
   Local nIntMin :=0.04167 // intervalo minimo 1 HORA
   Local nIntMax :=0.08333 // intervalo maximo 2 HORAS
   Local nTurnMax:=0.25    // turno maximo 6 HORAS sem intervalo
   Local nHMaxDia:=0.41667 // maximo trablhado por dia 10 HORAS
   Local nMaxDTrb:=7       // maximo 7 DIAS consecutivos sem folga
   Local nOrdem
   local filsp8:=xFilial("SP8")
   local filsra:=xFilial("SRA")
   lOCAL cquery
   cquery:="SELECT P8_FILIAL,P8_MAT,P8_DATA, P8_DATAAPO,P8_HORA, P8_SYSDAT, ' ' AS P8_TM "
   cquery+=" FROM SP8010 P8 "
   cquery+=" WHERE  P8_FILIAL='"+FILSP8+"'"
   cquery+=" AND P8_MAT>='"     +MV_PAR01+"'"
   cquery+=" AND P8_MAT<='"     +MV_PAR02+"'"
   cquery+=" AND P8_DATAAPO>="  +DTOS(MV_PAR05)
   cquery+=" AND P8_DATAAPO<="  +DTOS(MV_PAR06)
   cquery+=" AND P8_CC>='"      +mv_Par03+"'"
   cquery+=" AND P8_CC<='"      +mv_Par04+"'"
   cquery+=" AND P8_TPMCREP<>'D'"
   cquery+=" AND P8.D_E_L_E_T_=' '  "
   cquery+=" ORDER BY  P8_FILIAL, P8_MAT, P8_DATA, P8_DATAAPO, P8_HORA"
   up8:=qrytotrb(cquery)  // cria arquivo de trabalho com dados da query
   // calcula sysdat
   DBSELECTAREA(UP8)
   dbgotop()
   xmt:=(up8)->p8_mat
   xmv:="E"
   do while !eof()
      reclock(UP8,.f.)
      shora:=PADL(ALLTRIM(STR((up8)->p8_hora,5,2)),5,"0")
      datp8:=dtoc(STOD((up8)->p8_data))+" "+substr(shora,1,2)+":"+substr(shora,4,2)+":00"
      (up8)->p8_sysdat:=DTTOSD(datp8)
      (up8)->p8_TM:=xmv
      msunlock()
      xmv:=if(xmv=="E","S","E")
      dbskip()
      if xmt<>(up8)->p8_mat
         xmt:=(up8)->p8_mat
         xmv:="E"
      endif
   enddo
   // posiciona e inicia analise
   dbgotop()
   xmat :=""
   esta :=0
   ante :=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      errp8 :=""
      erro7 :=""
      erro10:=""
      if xmat<>(up8)->p8_mat  //primeira leitura...não trata.
         dbselectarea("SRA")
         dbsetorder(1) // filial+mat
         dbseek(filsra+(up8)->p8_mat)
         NLIN:=NLIN+1
         @nlin,000 psay sra->ra_mat+"  "+sra->ra_nome+"  "+sra->ra_codfunc+"-"+POSICIONE("SRJ", 1, xFilial("SRJ")+sra->ra_codfunc,"RJ_DESC"   )+"  "+;
         sra->ra_cc     +"-"+POSICIONE("CTT", 1, xFilial("CTT")+sra->ra_cc     ,"CTT_DESC01")
         DBSELECTAREA(UP8)
         nlin:=nlin+1
         pDia :=int((up8)->p8_sysdat)
         dia7 :=int((up8)->p8_sysdat)
         esta :=(up8)->p8_sysdat
         xmat :=(up8)->p8_mat
         turno:=0
         dttur:=(up8)->p8_dataapo
      else
         esta:=(up8)->p8_sysdat
         tempo:=esta-ante
         if (UP8)->P8_TM=="E
            if tempo<nIntMin
               errp8:="Menos de 1 H de Intervalo    "
            elseif tempo>nIntMax .and. tempo<nDescMin
               errp8:="Intervalo Irregular >2 e <11 "
            endif
         else
            if tempo>nTurnMax
               errp8:="Mais de 6 Horas Sem Intervalo"
            endif
            if dttur==(up8)->p8_dataapo
               turno:=turno+tempo
               if turno>nHMaxDia
                  erro10:="Mais de 10 H Trabalhadas em " +dtoc(stod((up8)->p8_dataapo))
               endif
            else
               dttur:=(up8)->p8_dataapo
               turno:=0
            endif
         endif
         // avalia dias corridos
         IF int((up8)->p8_sysdat)<>dia7
            if int((up8)->p8_sysdat)>dia7+1
               // houve folga recomeça controle
               pdia:=int((up8)->p8_sysdat)
               dia7:=int((up8)->p8_sysdat)
            else
               dia7:=int((up8)->p8_sysdat)
               if dia7-pdia+1>nMaxDTrb
                  erro7:="Mais de 7 dias sem folga. de "+sdtodt(pdia)+" ate "+sdtodt(dia7)
               endif
            endif
         endif
      endif
      if !empty(errp8) .or. !empty(erro7) .or. !empty(erro10)
         //@nlin, 00 psay (up8)->p8_mat
         if !empty(errp8)
            errp8:=errp8+" ("+sdtodt(ante)+" -> "+sdtodt(esta)+")="+SdToTp(tempo)
            @nlin, 20 psay errP8
            nLin := nLin + 1
         endif
         if !empty(erro7)
            @nlin , 20 psay erro7
            nLin := nLin + 1
         endif
         if !empty(erro10)
            @nlin , 20 psay erro10
            nLin := nLin + 1
         endif
      endif
      ante:=esta
      dbskip()
   enddo
   dbselectarea(up8)
   dbclosearea(up8)
   ferase(cArqTrb+".dtc")
   ferase(cArqTrb+".cdx")
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//*******************************************************
user function popula_p8
   // funcao utilizada para carga inicial de sp8->p8_sysdat
   dbselectarea("SP8")
   dbsetorder(1)
   dbgotop()
   do while !eof() .and. lastkey()<>27
      shora:=str(sp8->p8_hora,5,2)
      reclock("SP8",.f.)
      datp8:=dtoc(sp8->p8_data)+" "+substr(shora,1,2)+":"+substr(shora,4,2)+":00"
      sp8->p8_sysdat:=U_DTTOSD(datp8)
      msunlock()
      dbskip()
   enddo
   alert("FIM")
return .t.
//*******************************************************
Static function DtToSd(pdt)
   // ------------------------------------------------
   // Paulo Machado - 13/12/18
   // converte um string datetime em system time windows.
   // parametro : pdt ("dd/mm/yyyy hh:mm:ss")
   // retorno   : float
   // ------------------------------------------------
   local dini :=ctod("30/12/1899")
   local ddata:=ctod(substr(pdt,1,10))
   local ndias:=ddata-dini
   Local fator:=0.000011574074074
   local hor  :=val(substr(pdt,12,2))*(fator*3600)
   local min  :=val(substr(pdt,15,2))*(fator*  60)
   local seg  :=val(substr(pdt,18,2))*(fator)
return round(ndias+hor+min+seg,5)
// -------------------------------------------
Static function SdToDt(psd)
   // ------------------------------------------------
   // Paulo Machado - 13/12/18
   // converte um system time windows em um string datetime
   // parametro : psd (float)
   // retorno   : "dd/mm/yyyy hh:mm"
   // ------------------------------------------------
   local dini :=ctod("30/12/1899")
   local ddata:=dini+int(psd)
   Local fator:=0.000011574074074
   local seg  :=(psd-int(psd))/fator
   local hor  :=0
   local min  :=0
   if seg>3600
      hor:=int(seg/3600)
      seg:=seg-(hor*3600)
   endif
   if seg>60
      min:=int(seg/60)
      seg:=INT(seg-(min*60))
   endif
   // ARREDONDA SEGUNDOS PARA MINUTOS.
   if seg>=30
      min:=min+1
   endif
   if min>59
      hor:=hor+1
      min:=0
   endif
return dtoc(ddata)+" "+padl(hor,2,"0")+":"+padl(min,2,"0")
//*********************************************************************
Static function SdToTp(psd)
   // ------------------------------------------------
   // Paulo Machado - 21/12/18
   // converte um system time windows em um string de tempo
   // parametro : psd (float)
   // retorno   : "999d 99h 99m 99s"
   // ------------------------------------------------
   Local fator:=0.000011574074074
   local dias :=int(psd)
   local seg  :=(psd-dias)/fator
   local hor  :=0
   local min  :=0
   if seg>3600
      hor:=int(seg/3600)
      seg:=seg-(hor*3600)
   endif
   if seg>60
      min:=int(seg/60)
      seg:=INT(seg-(min*60))
   endif
   // ARREDONDA SEGUNDOS PARA MINUTOS.
   if seg>=30
      min:=min+1
   endif
   if min>59
      hor:=hor+1
      min:=0
   endif
return str(dias,4,0)+"d "+str(hor,2,0)+"h "+str(min,2,0)+"m "
//*********************************************************************
Static function QryToTrb(pQuery, pAdCpo, pIdx)  // query para ArqTrab
   // -------------------------------------------------
   // Paulo Machado - 15/12/18
   // Recebe um string query e retorno o alias de uma tabela temporaria carregada com dados da query
   // Parametros:
   //     pQuery = Query a ser executada
   //     pAdCpo = Array (tipo struct) com campos a serem adiconados <opcional>
   //     pIdx   = Chave de indice "cpo1+cpo2+cpon" <opcional>
   // -------------------------------------------------
   Local cQuery:=pQuery
   Local aStru :={}
   Local f:=1
   Local cName, cType, nTam, nDec
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"Q_R_Y",.T.,.T.)
   for f:=1 to fcount()
      cName:=field(f)
      cType:=valtype(fieldget(f))
      if     cType=="C"
         nTam:=len(fieldget(f))
         nDec:=0
      elseif cType=="D"
         nTam:=8
         nDec:=0
      elseif cType=="L"
         nTam:=1
         nDec:=0
      elseif cType=="N"
         nTam:=16
         nDec:=6
      endif
      aadd(aStru,{cName, cType , nTam, nDec})
   next
   if pAdCpo<>nil
      for f:=1 to len(pAdCpo)
         aadd(aStru, padCpo[f])
      next
   endif
   cArqTrb := CriaTrab(aStru, .T.)
   DBUseArea(.T., "DBFCDX", cArqTrb, "T_R_B", .F.)
   dbselectarea("Q_R_Y")
   dbgotop("Q_R_Y")
   do while !eof()
      dbselectarea("T_R_B")
      reclock("T_R_B",.t.)
      for f:=1 to fcount()
         T_R_B->(fieldput(f,Q_R_Y->(fieldget(f))))
      next
      msunlock()
      dbselectarea("Q_R_Y")
      dbskip()
   enddo
   dbselectarea("Q_R_Y")
   dbclosearea("Q_R_Y")
   if pIdx<>NIL
      cArqInd := CriaTrab(Nil, .F.)
      IndRegua(cTemp, cArqInd, pIdx)
   endif
   dbselectarea("T_R_B")
   DBGOTOP()
return "T_R_B"
// **********************************************
