/*/{Protheus.doc} FPerAGG
Calcula o percentual do Item de Rateio de acordo com o Total do Item do PV
@param none
@author Mauricio de Barros
@since 12/07/2021
@version P12.1.27
 /*/
User Function FPerAGG

GdFieldPut("AGG_PERC",((M->AGG_XTOTAL/GdFieldGet("C6_VALOR",nOrigN,,aOrigHeader, aOrigAcols))*100))

Return .T.
/*/{Protheus.doc} FPerSDE
Calcula o percentual do Item de Rateio de acordo com o Total do Item do Doc Entrada
@param none
@author Mauricio de Barros
@since 12/07/2021
@version P12.1.27
 /*/
User Function FPerSDE

GdFieldPut("DE_PERC",((M->DE_XTOTAL/GdFieldGet("D1_TOTAL",nOrigN,,aOrigHeader,aOrigAcols))*100))

Return .T.
#INCLUDE"PROTHEUS.CH" 
/*/{Protheus.doc} ValNumber
Verifica digitacao numerica
@param none
@author Mauricio de Barros
@since 12/07/2021
@obs  o mesmo deve ser validação de usuário do campo X3_VALID 
@version P12.1.27
 /*/

User Function ValNumber()

Local lret      := .t.
Local cVarRet   := ReadVar()
Local xConteudo := &(cVarRet)
Local lAlpha    := .F.
Local nIx       := 0
Local oModelPad := FWModelActive()

If ! Empty(xConteudo) 
    for nIx := 1 To Len(xConteudo)
        IF ISAlpha(Substr(xConteudo,nIx,1))
           lAlpha := .T.
           EXIT
        ENDIF   
    Next    
    If ! lAlPha 
        &(cVarRet) := StrZero(Val(xConteudo),Len(xConteudo),0)
        IF oModelPad <> NIL
            FwFldPut(Strtran(cVarRet,"M->",""),xConteudo)
        ENDIF        
    Else
        AVISO("Atencao","Este campo precisa ser digitado com o conteúdo numérico.",{"Retornar"},3,cVarRet)
        lRet := .f.
    Endif
Else
    AVISO("Atencao","Precisa ser digitado o conteúdo deste campo.",{"Retornar"},3,cVarRet)
    lret := .f.
Endif
AVISO("Atencao","M->B1_COD: "+M->B1_COD+" FwFlwGet: "+FwFlwGet("B1_COD"),{"Retornar"},3,cVarRet)
return(lret)
