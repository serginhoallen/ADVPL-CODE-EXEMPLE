User function FA050INC   

Local   lRet := .T.
lOCAL   cTblPagar  := ""
lOCAL   cQuery     := ""
lOCAL __oTitPaga := NIL 

    If __oTitPaga == Nil
        cQuery := "SELECT * "
       
        cQuery += "FROM ? ZA3 "
        
        //Relacionamento: SE2 vs SED
       
        
        cQuery += "WHERE "
        cQuery += "ZA3.ZA3_FILIAL IN (?) "
        cQuery += "AND ZA3.ZA3_DTEMIS >= (?) "
        cQuery += "AND ZA3.ZA3_DTRECP <= (?) "
        cQuery += "AND (ZA3.ZA3_DTBLQL <= (?) "
         cQuery += "AND ZA3.ZA3_HRFIM <= (?)) "
        cQuery += "AND ZA3.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        __oTitPaga := FwPreparedStatement():New(cQuery)
    EndIf
    
    __oTitPaga:SetNumeric(1, RetSqlName("ZA3"))

    __oTitPaga:SetString(2, xFilial("ZA3"))
    __oTitPaga:SetString(3, Dtos(m->E2_VENCREA))
    __oTitPaga:SetString(4, Dtos(m->E2_VENCREA))
    __oTitPaga:SetString(5, Dtos(DAte()))
    __oTitPaga:SetString(6, SUBSTR(time(),1,5))


    cQuery    := __oTitPaga:GetFixQuery()
    cTblPagar := MpSysOpenQuery(cQuery)
     nTotal := Contar(cTblPagar,"!Eof()")
     (cTblPagar)->(DbGoTop())

     iF nTotal > 0 
      AVISO (  "MBLOQFIN","Periodo Bloqueado para lancamento ",{'ok'})	
      lRet:=.F.
    ENDIF
Return lRet


User function  A1031DUP

Local   lRet := .T.
lOCAL   cTblPagar  := ""
lOCAL   cQuery     := ""
lOCAL __oTitPaga := NIL 

    If __oTitPaga == Nil
        cQuery := "SELECT * "
       
        cQuery += "FROM ? ZA3 "
        
        //Relacionamento: SE2 vs SED
       
        
        cQuery += "WHERE "
        cQuery += "ZA3.ZA3_FILIAL IN (?) "
        cQuery += "AND ZA3.ZA3_DTEMIS >= (?) "
        cQuery += "AND ZA3.ZA3_DTRECP <= (?) "
        cQuery += "AND (ZA3.ZA3_DTBLQL <= (?) "
         cQuery += "AND ZA3.ZA3_HRFIM <= (?)) "
        cQuery += "AND ZA3.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        __oTitPaga := FwPreparedStatement():New(cQuery)
    EndIf
    
    __oTitPaga:SetNumeric(1, RetSqlName("ZA3"))

    __oTitPaga:SetString(2, xFilial("ZA3"))
    __oTitPaga:SetString(3, Dtos(dDatabase + val(substr(Posicione("SE4",1,xFilial("SE4")+CCONDICAO,"E4_COND"),1,iif(At(',',Posicione("SE4",1,xFilial("SE4")+CCONDICAO,"E4_COND")) == 0 ,3,At(',',Posicione("SE4",1,xFilial("SE4")+CCONDICAO,"E4_COND")))))))
    __oTitPaga:SetString(4, Dtos(dDatabase + val(substr(Posicione("SE4",1,xFilial("SE4")+CCONDICAO,"E4_COND"),1,iif(At(',',Posicione("SE4",1,xFilial("SE4")+CCONDICAO,"E4_COND")) == 0 ,3,At(',',Posicione("SE4",1,xFilial("SE4")+CCONDICAO,"E4_COND")))))))
    __oTitPaga:SetString(5, Dtos(DAte()))
    __oTitPaga:SetString(6, SUBSTR(time(),1,5))


     cQuery    := __oTitPaga:GetFixQuery()
     cTblPagar := MpSysOpenQuery(cQuery)
     nTotal := Contar(cTblPagar,"!Eof()")
     (cTblPagar)->(DbGoTop())

     iF nTotal > 0 
       AVISO (  "MBLOQFIN","Periodo Bloqueado para lancamento ",{'ok'})	
       lRet:=.F.
    ENDIF
Return lRet

User Function MTA103OK 


Local lRet := ParamIxb[1]


lOCAL   cTblPagar  := ""
lOCAL   cQuery     := ""
lOCAL __oTitPaga := NIL 

    If __oTitPaga == Nil
        cQuery := "SELECT * "
       
        cQuery += "FROM ? ZA3 "
        
        //Relacionamento: SE2 vs SED
       
        
        cQuery += "WHERE "
        cQuery += "ZA3.ZA3_FILIAL IN (?) "
        cQuery += "AND ZA3.ZA3_DTEMIS >= (?) "
        cQuery += "AND ZA3.ZA3_DTRECP <= (?) "
        cQuery += "AND (ZA3.ZA3_DTBLQL <= (?) "
         cQuery += "AND ZA3.ZA3_HRFIM <= (?)) "
        cQuery += "AND ZA3.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        __oTitPaga := FwPreparedStatement():New(cQuery)
    EndIf
    
    __oTitPaga:SetNumeric(1, RetSqlName("ZA3"))

    __oTitPaga:SetString(2, xFilial("ZA3"))
    __oTitPaga:SetString(3, Dtos(dNewVenc) )
    __oTitPaga:SetString(4, Dtos(dNewVenc) )
    __oTitPaga:SetString(5, Dtos(DAte()))
    __oTitPaga:SetString(6, SUBSTR(time(),1,5))


     cQuery    := __oTitPaga:GetFixQuery()
     cTblPagar := MpSysOpenQuery(cQuery)
     nTotal := Contar(cTblPagar,"!Eof()")
     (cTblPagar)->(DbGoTop())

     iF nTotal > 0 
       AVISO (  "MBLOQFIN","Periodo Bloqueado para lancamento ",{'ok'})	
       lRet:=.F.
    ENDIF

RETURN lRet

User Function FA050ALT 

Local   lRet := .T.
lOCAL   cTblPagar  := ""
lOCAL   cQuery     := ""
lOCAL __oTitPaga := NIL 

    If __oTitPaga == Nil
        cQuery := "SELECT * "
       
        cQuery += "FROM ? ZA3 "
        
        //Relacionamento: SE2 vs SED
       
        
        cQuery += "WHERE "
        cQuery += "ZA3.ZA3_FILIAL IN (?) "
        cQuery += "AND ZA3.ZA3_DTEMIS >= (?) "
        cQuery += "AND ZA3.ZA3_DTRECP <= (?) "
        cQuery += "AND (ZA3.ZA3_DTBLQL <= (?) "
         cQuery += "AND ZA3.ZA3_HRFIM <= (?)) "
        cQuery += "AND ZA3.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        __oTitPaga := FwPreparedStatement():New(cQuery)
    EndIf
    
    __oTitPaga:SetNumeric(1, RetSqlName("ZA3"))

    __oTitPaga:SetString(2, xFilial("ZA3"))
    __oTitPaga:SetString(3, Dtos(m->E2_VENCREA))
    __oTitPaga:SetString(4, Dtos(m->E2_VENCREA))
    __oTitPaga:SetString(5, Dtos(DAte()))
    __oTitPaga:SetString(6, SUBSTR(time(),1,5))


    cQuery    := __oTitPaga:GetFixQuery()
    cTblPagar := MpSysOpenQuery(cQuery)
     nTotal := Contar(cTblPagar,"!Eof()")
     (cTblPagar)->(DbGoTop())

     iF nTotal > 0 
      AVISO (  "MBLOQFIN","Periodo Bloqueado para lancamento ",{'ok'})	
      lRet:=.F.
    ENDIF
Return lRet


