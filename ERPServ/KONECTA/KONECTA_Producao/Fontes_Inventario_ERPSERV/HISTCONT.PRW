User function HISTCONT(Lanc)
Local cRet:=""
//CT5_LANPAD

If ALLTRIM(Lanc)=="530"
    cRet:="PAGTO "
    //"PAGTO "+ALLTRIM(SUBSTR(SED->ED_DESCRIC,1,30))+"  "+ALLTRIM(SE5->E5_NUMERO)+" - "+SUBSTR(SA1->A1_NOME,1,15)     
    if !empty(SED->ED_DESCRIC)
        cRet+=ALLTRIM(SUBSTR(SED->ED_DESCRIC,1,30))
    endif 
    if !empty(SE5->E5_NUMERO)
        cRet+="- "+ALLTRIM(SE5->E5_NUMERO)
    endif 
    if !empty(SA1->A1_NOME)
        cRet+="- "+SUBSTR(SA1->A1_NOME,1,15)
    endif 
ELSEIF ALLTRIM(Lanc)=="531"
    cRet:="PEXCL. PAGTO "
    //"PAGTO "+ALLTRIM(SUBSTR(SED->ED_DESCRIC,1,30))+"  "+ALLTRIM(SE5->E5_NUMERO)+" - "+SUBSTR(SA1->A1_NOME,1,15)     
    if !empty(SED->ED_DESCRIC)
        cRet+=ALLTRIM(SUBSTR(SED->ED_DESCRIC,1,30))
    endif 
    if !empty(SE5->E5_NUMERO)
        cRet+="- "+ALLTRIM(SE5->E5_NUMERO)
    endif 
    if !empty(SA1->A1_NOME)
        cRet+="- "+SUBSTR(SA1->A1_NOME,1,15)
    endif
ELSEIF ALLTRIM(Lanc)=="532" 

    cRet:="PAGTO "
    //"PAGTO" +  "- " + SE2->E2_NUM + "/" + SE2->E2_NOMFOR + " - " + SE2->E2_HIST + " - " + SE2->E2_XNUMPRO                                                                                                       
    if !empty( SE2->E2_NUM + "/" + SE2->E2_NOMFOR )
        cRet+= SE2->E2_NUM + "/" + SE2->E2_NOMFOR
    endif 
    if !empty( SE2->E2_HIST )
        cRet+="- "+ SE2->E2_HIST
    endif 
    if !empty(SE2->E2_XNUMPRO )
        cRet+="- "+SE2->E2_XNUMPRO 
    endif


Endif 
                                                                          
return cRet
