#Include 'Protheus.ch'

User function ShowCte(lEmVisual)
   // exibe cte relacionado a nota
   // machado - leef - 09/10/20
   Local showarea   :=getarea()
   local f1doc      :=sf1->f1_doc
   local f1serie    :=sf1->f1_serie
   local f1fornece  :=sf1->f1_fornece
   local f1loja     :=sf1->f1_loja
   local filsf1     :=xFilial("SF1")
   Default lEmVisual:=.f.
   if lEmVisual
      if ALTERA .or. INCLUI
         alert("Recurso Disponivel Apenas no Modo de VISUALIZACAO")
         return .t.
      endif
   endif
   dbselectarea("SF8")
   dbsetorder(2)  // filial+nforig+serorig+fornece+loja
   dbseek(xfilial("SF8")+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece+sf1->f1_loja)
   if found()
      dbselectarea("SF1")
      dbsetorder(1)
      dbseek(xFilial("SF1")+sf8->f8_nfdifre+sf8->f8_sedifre+sf8->f8_transp+sf8->f8_lojtran)
      FwMsgRun(,{||A103NFiscal(,,2)},"Processando","Carregando CTE")
   else
      alert("Não existe CTE associado.")   
   endif   
   restarea(showarea)
   if lEmVisual
      // quando em visualização o ponteiro tem que ser reposicionado manualmente
      dbselectarea("SF1")
      dbsetorder(1)
      dbseek(filsf1+f1doc+f1serie+f1fornece+f1loja)
   endif   
return .t.   
