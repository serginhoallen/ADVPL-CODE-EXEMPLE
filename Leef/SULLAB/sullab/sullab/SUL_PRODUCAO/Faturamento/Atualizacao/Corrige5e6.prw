#INCLUDE "TOTVS.CH"
#Include "TopConn.ch"

user function corr5e6
   local qry   :=""
   if retcodusr()<>'000264'   // pm
      alert("exclusivo para usuario pm")
      Return
   endif   
   alert("Corrige VALIMP e BASIMP ")
   qry:="SELECT D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA"
   qry+=" ,SUM(D2_BASIMP5) AS BASIMP5, SUM(D2_BASIMP6) AS BASIMP6"
   qry+=" ,SUM(D2_VALIMP5) AS VALIMP5, SUM(D2_VALIMP6) AS VALIMP6"
   qry+=" FROM SD2030 D2"
   qry+=" WHERE D2_FILIAL IN ('0301','0302')"
   qry+=" AND D2_EMISSAO>='20211101' AND D2_EMISSAO<='20211112'"
   qry+=" AND D2.D_E_L_E_T_=' '"
   qry+=" GROUP BY D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA"
   qry+=" ORDER BY D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA"
   tcquery qry new alias xsd2
   dbgotop()
   do while !eof()
      dbselectarea("SF2")
      dbsetorder(1 ) // filial+doc+serie+cliente+loja
      x:=padr(xsd2->d2_filial, 4 )+;
      padr(xsd2->d2_doc,9  )+;
      padr(xsd2->d2_serie, 3 )+;
      padr(xsd2->d2_cliente, 6 )+;
      padr(xsd2->d2_loja,4  )
      dbseek(x)
      if found()
         reclock("SF2",.f.)
         sf2->f2_basimp5:=xsd2->basimp5
         sf2->f2_basimp6:=xsd2->basimp6
         sf2->f2_valimp5:=xsd2->valimp5
         sf2->f2_valimp6:=xsd2->valimp6
         sf2->f2_lojarem:="*"
         MsUnLock()
      endif   
      dbselectarea("XSD2")
      dbskip()
   Enddo
   dbselectarea("XSD2")
   dbclosearea()
   alert("Feito")
Return
