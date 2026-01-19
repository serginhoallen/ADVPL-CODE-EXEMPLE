
/*/{Protheus.doc} XMLCTE29
Ponto de entrada para validar tela de confronto de impostos , se usuário pode ou não aceitar divergência. 
@type function
@version  
@author Marcelo Alberto Lauschner
@since 18/06/2023
@return variant, return_description
/*/
User Function XMLCTE29()

    Local   aAreaOld        := GetArea()
    Local   lRet            := .T. 
    Local   lContinua       := .F. 
    Local   aImpFra         := ParamIxb[1]
    Local   aImpSum         := ParamIxb[2]
    Local   nMvPar09        := ParamIxb[3]
    Local   nX 
    Local   lIsUsrLib       := RetCodUsr() $ GetNewPar("XM_USRLB29","000000")
    
    //aClone(aImpXml),aClone(aSumImp)}

    For nX := 1 To Len(oMulti:aCols)
        // Verifica se os itens tem o cfop de compra com icms ou st para validação 
		If !oMulti:aCols[nX,Len(oMulti:aHeader)+1] .And. Alltrim(oMulti:aCols[nX][nPxCF]) $ "1102#2102#1117#2117#1910#2910#1403#2403" 
            lContinua   := .T. 
        Endif 
    Next 


    //{"","Código","Descrição","Base Imposto XML","Aliquota XML","Vlr. Imposto XML","Base Imposto","Aliquota","Vlr Imposto","PosOri"},;
    //{" ","Código","Descrição - Somatória","Base Imposto XML","","Vlr. Imposto XML","Base Imposto","","Vlr Imposto","PosOri"}
    If nMvPar09 == 1 .And. lContinua
        For nX := 1 To Len(aImpSum)
            If aImpSum[nX,1] $ "ICM#ICR#IPI" .And. lRet 
                If aImpSum[nX,5] <> aImpSum[nX,8] // 
                    If lIsUsrLib
                        lRet := MsgYesNo("Valor do imposto '"+ aImpSum[nX,1] + "-"+aImpSum[nX,2] + " divergente entre a Nota Fiscal e o XML! Deseja continuar mesmo assim?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
                    Else 
                        MsgAlert("Valor do imposto '"+ aImpSum[nX,1] + "-"+aImpSum[nX,2] + " divergente entre a Nota Fiscal e o XML! Solicite ajude ao departamento fiscal para correção da tributação!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
                        lRet    := .F.  
                    Endif 
                Endif 
                If aImpSum[nX,3] <> aImpSum[nX,6] .And. lRet
                    If lIsUsrLib
                        lRet := MsgYesNo("Base do imposto '"+ aImpSum[nX,1] + "-"+aImpSum[nX,2] + " divergente entre a Nota Fiscal e o XML! Deseja continuar mesmo assim?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
                    Else 
                        MsgAlert("Base do imposto '"+ aImpSum[nX,1] + "-"+aImpSum[nX,2] + " divergente entre a Nota Fiscal e o XML! Solicite ajude ao departamento fiscal para correção da tributação!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
                        lRet    := .F. 
                    Endif 
                Endif 
            Endif 
        Next 

        For nX := 1 To Len(aImpFra)
            If aImpFra[nX,1] $ "ICM#ICR#IPI" .And. lRet 
                If aImpFra[nX,5] <> aImpFra[nX,8] // 
                    If lIsUsrLib
                        lRet := MsgYesNo("Valor do imposto '"+ aImpFra[nX,1] + "-"+aImpFra[nX,2] + " divergente entre a Nota Fiscal e o XML! Deseja continuar mesmo assim?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
                    Else 
                        MsgAlert("Valor do imposto '"+ aImpFra[nX,1] + "-"+aImpFra[nX,2] + " divergente entre a Nota Fiscal e o XML! Solicite ajude ao departamento fiscal para correção da tributação!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
                        lRet    := .F. 
                    Endif 
                Endif 
                If aImpFra[nX,3] <> aImpFra[nX,6] .And. lRet 
                    If lIsUsrLib
                        lRet := MsgYesNo("Base do imposto '"+ aImpFra[nX,1] + "-"+aImpFra[nX,2] + " divergente entre a Nota Fiscal e o XML! Deseja continuar mesmo assim?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
                    Else 
                        MsgAlert("Base do imposto '"+ aImpFra[nX,1] + "-"+aImpFra[nX,2] + " divergente entre a Nota Fiscal e o XML! Solicite ajude ao departamento fiscal para correção da tributação!",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
                        lRet    := .F. 
                    Endif 
                Endif 
            Endif 
        Next 
    Endif 

    RestArea(aAreaOld)

Return lRet 
