#Include "TBICONN.CH"
#Include "TopConn.CH"
//usado na validacao de usuario do campo DA0_TBBASE (SIM/NAO)
User Function VLTBASE(existe,de,ate)

Private vald := .T.

IF existe == "1"

 Private _aAnt      := getarea()

 cQuery := "Select DA0.DA0_DATDE,DA0.DA0_DATATE "
 cQuery += "from "   
 cQuery += RetSQLName("DA0")+" AS DA0 "
 cQuery += "WHERE "
 cQuery += "DA0.D_E_L_E_T_ <> '*' And "
 cQuery += "DA0.DA0_FILIAL = '"+xFilial("DA0")+"' AND " 
 cQuery  += "(('" + DTOS(de) +"' between DA0.DA0_DATDE  and DA0.DA0_DATATE) or  ('" + DTOS(ate) 
 cQuery  += "' between  DA0.DA0_DATDE and DA0.DA0_DATATE) OR ('" + DTOS(de) +"' = DA0.DA0_DATDE) ) AND "
 
 
 cQuery += "DA0.DA0_TBBASE = '1'"
 
 TcQuery cQuery New Alias "DAOTB2" // dados dos grupos    
 dbselectarea("DAOTB2")
 DAOTB2->(Dbgotop())
 
 IF DAOTB2->(EOF())  
  vald  := .T. 
 ELSE         
  vald  := .F.
  Alert('Ja existe Tabela Base com data abrangendo esta Vigencia!!!')
 ENDIF

 dbclosearea("DAOTB2")
 Restarea(_aAnt)
endif


Return (vald)

