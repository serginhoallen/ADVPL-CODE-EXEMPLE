#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'

user function Teste
   qgtp:="SELECT Z1_DESC, R_E_C_N_O_ AS RECNO FROM SZ1010 WHERE Z1_LABINT='GTP'"   
   tcquery qgtp new alias "GTP"
   dbgotop()
   DO WHILE !GTP->(EOF())
      qsz1:="SELECT Z1_CODPAG FROM SZ1010 WHERE Z1_CODPAG<>'' AND Z1_DESC='" +GTP->Z1_DESC+"'"
      tcquery qsz1 new alias "QZ1"
      DBSELECTAREA( "QZ1" )
      dbgotop()
      if !eof()
         DBSELECTAREA( "SZ1" )
         dbgoto(gtp->recno)
         reclock("SZ1", .f.)
         sz1->z1_codpag:=qz1->z1_codpag
         MSUNLOCK()
      endif   
      DBSELECTAREA( "QZ1" )
      DBCLOSEAREA(  )
      DBSELECTAREA( "GTP" )
      DBSKIP()
   ENDDO
   DBSELECTAREA( "GTP" )
   DBCLOSEAREA(  )
   alert("fim")

return
