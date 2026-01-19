//{HT} ================================================================================
//{HT} 000005 = User Function FIXDTW
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User Function FIXDTW
   //=====================================================//
   //NOMEAR: FIX_DTW.PRW
   //NOMEFU: FIXDTW
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //tentativa de ajustar o DTW que esta gravado errado
   Local minharea:=getarea()
   LOCAL NCONT:=0
   dbselectarea("DTW")
   dbsetorder(1)
   dbgobottom()
   FOR NCONT:=1 TO 50 // VOLTA NO MAXIMO 50 REGISTROS
      IF DTW->DTW_ATIVID<>'000'
         DBSKIP(-1)
         LOOP
      ENDIF
      alert(dtw->dtw_viagem)
      pFilori:=dtw->dtw_filori
      pViagem:=dtw->dtw_viagem
      if dtw->dtw_servic + dtw->dtw_tarefa == "021021"
         alert("Parece Certo !")
         EXIT
      endif
      reclock("DTW",.f.)
      dbdelete()
      msunlock()
      cHora:=u_pmsonum(time())
      reclock("DTW",.t.)
      dtw->dtw_filori:=pFilori
      dtw->dtw_viagem:=pViagem
      dtw->dtw_sequen:="000001"
      dtw->dtw_tipope:="1"
      dtw->dtw_datpre:=dDatabase
      dtw->dtw_horpre:=cHora
      dtw->dtw_servic:="021"
      dtw->dtw_tarefa:="021"
      dtw->dtw_ativid:="049"
      dtw->dtw_sertms:="2"
      dtw->dtw_tiptra:="1"
      dtw->dtw_filati:="01"
      dtw->dtw_status:="1"
      dtw->dtw_filatu:="01"
      dtw->dtw_catope:="1"
      msunlock()
      reclock("DTW",.t.)
      dtw->dtw_filori:=pFilori
      dtw->dtw_viagem:=pViagem
      dtw->dtw_sequen:="000002"
      dtw->dtw_tipope:="1"
      dtw->dtw_datpre:=dDatabase
      dtw->dtw_horpre:=cHora
      dtw->dtw_servic:="021"
      dtw->dtw_tarefa:="021"
      dtw->dtw_ativid:="050"
      dtw->dtw_sertms:="2"
      dtw->dtw_tiptra:="1"
      dtw->dtw_filati:="01"
      dtw->dtw_status:="1"
      dtw->dtw_filatu:="01"
      dtw->dtw_catope:="1"
      msunlock()
      alert("Recriei as atividades ")
      EXIT
   NEXT
   restarea(minharea)
return
