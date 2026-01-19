//{IX} ================================================================================
//{IX} 000006 = user function MT100AGR
//{IX} ================================================================================.
#include 'totvs.ch'

user function MT100AGR
/*	Comentado por Dario Jr em 11/02/2020 para análise de lentidão no processo de gravação do Documento de Entrada.
   // grava o saldo de NDF liberado pelo compras nos titulos a pagar.
   // machado - 12/11/19
   local F1DOC    :=sf1->f1_doc
   local f1serie  :=sf1->f1_serie
   local f1fornece:=sf1->f1_fornece
   local f1loja   :=sf1->f1_loja
   local filsf1   :=xfilial("SF1")
   local filsd1   :=xfilial("SD1")
   local filsc7   :=xfilial("SC7")
   local filse2   :=xfilial("SE2")
   local mt100area:=getarea()
   local numparc  :=0
   local valndd   :=0
   local valnddt  :=0
   dbselectarea("SD1")
   dbsetorder(1) // filial+doc+serie+fornece+loja
   dbseek(filsd1+f1doc+f1serie+f1fornece+f1loja)
   do while !eof() .and. ((f1doc+f1serie+f1fornece+f1loja)==(sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece+sf1->f1_loja))
      if !empty(sd1->d1_pedido)
         dbselectarea("SC7")
         dbsetorder(1)  // filial+num
         dbseek(filsc7+sd1->d1_pedido)
         if sc7->c7_ndfsldd>0
            valnddt:=sc7->c7_ndfsldd
            dbselectarea("SE2")
            dbsetorder(6)  // filial+fornece+loja+prefixo+num
            // VERIFICA QUANTAS PARCELAS FORAM GERADAS
            dbseek(filse2+f1fornece+f1loja+f1serie+f1doc)
            do while !eof() .and. ((f1fornece+f1loja+f1serie+f1doc)==(se2->e2_fornece+se2->e2_loja+se2->e2_prefixo+se2->e2_num))
               numparc:=numparc+1
               dbskip()
            enddo
            valndd:=round(valnddt/numparc,2)
            // REPETE ATRIBUINDO O VALOR
            dbseek(filse2+f1fornece+f1loja+f1serie+f1doc)
            do while !eof() .and. ((f1fornece+f1loja+f1serie+f1doc)==(se2->e2_fornece+se2->e2_loja+se2->e2_prefixo+se2->e2_num))
               reclock("SE2",.f.)
               se2->e2_ndfsldd:=valndd
               msunlock()
               dbskip()
               valnddt:=valnddt-valndd
            enddo
            exit  // só precisa fazer uma vez pois o C7 vai ter o mesmo valor em todos campos
         endif
      endif
      dbselectarea("SD1")
      dbskip()
   enddo
   dbselectarea("SD1")
   dbsetorder(1) // filial+doc+serie+fornece+loja
   dbseek(filsd1+f1doc+f1serie+f1fornece+f1loja)
   restarea(mt100area)
*/
return .t.
