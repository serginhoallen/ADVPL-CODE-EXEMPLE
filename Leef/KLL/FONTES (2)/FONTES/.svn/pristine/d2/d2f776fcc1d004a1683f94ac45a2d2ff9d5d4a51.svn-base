#INCLUDE "TOTVS.ch"
#INCLUDE "FWMVCDEF.ch"

/*/{Protheus.doc} KLLG002
Função chamada via Gatilho no campo C6_OPER e irá retornar a própria Operação, porém a principal funcionalidade é 
incluir automaticamente um registro na tabela F3K - Produto X Código de valor declaratório.
IIF(FindFunction('U_KLLG002()'),U_KLLG002(),M->C6_OPER)
@type function
@version 12.1.27
@author Jorge Alberto - Solutio
@since 10/27/2021
@return character, código da TES
/*/
User Function KLLG002()

    Local cAliAtu     := Alias()
    Local cLog        := ""
    Local aArea       := GetArea()
    Local aAreaF3K    := F3K->( GetArea() )
    Local aParam      := GetParametros()
    Local aErro       := {}
    Local nPosCod	  := ASCAN(aHeader,{|x| ALLTRIM(x[2])=="C6_PRODUTO"})
    Local nPosClasFis := ASCAN(aHeader,{|x| ALLTRIM(x[2])=="C6_CLASFIS"})
    Local nPosOper	  := ASCAN(aHeader,{|x| ALLTRIM(x[2])=="C6_OPER"})
    Local nPosCF	  := ASCAN(aHeader,{|x| ALLTRIM(x[2])=="C6_CF"})
    Local cProd       := aCols[n,nPosCod]
    Local cClasFis    := aCols[n,nPosClasFis]
    Local cOper       := aCols[n,nPosOper]
    Local cCFOP       := aCols[n,nPosCF]
    Local cFilS3K     := xFilial("F3K")
    Local nLin        := 0
    Local nLinGrid    := 0
    Local nTmK3CodAju := TamSX3("F3K_CODAJU")[1]
    Local nTmK3CST    := TamSX3("F3K_CST")[1]
    Local nTmK3CFOP   := TamSX3("F3K_CFOP")[1]
    Local oModel
    Local oGrid

    If Right( AllTrim( cClasFis ), 2 ) <> "00" .And. Right( AllTrim( cCFOP ), 2 ) <> "00"

        For nLin := 1 To Len( aParam )

            If aParam[nLin,1] == AllTrim( cCFOP ) .And. aParam[nLin,3] == Right( AllTrim( cClasFis ), 2 )

                DbSelectArea("F3K")   // Prod. X Cod. V. Decl.
                DbSetOrder(1) // F3K_FILIAL + F3K_PROD + F3K_CFOP + F3K_CODAJU + F3K_CST
                If .NOT. DbSeek( cFilS3K + cProd + PadR(aParam[nLin,1],nTmK3CFOP) + PadR(aParam[nLin,2], nTmK3CodAju) + PadR(aParam[nLin,3], nTmK3CST) )

                    oModel := FwLoadModel("FISA140")
                    oGrid  := oModel:GetModel("F3KDETAIL")
                    oModel:SetOperation(MODEL_OPERATION_INSERT)
                    oModel:Activate()
                    oModel:SetValue( "MODEL_F3K", "F3K_FILIAL", cFilS3K )
                    oModel:SetValue( "MODEL_F3K", "F3K_PROD"  , cProd )
                    
                    nLinGrid := oGrid:ADDLine()
                    oGrid:SetLine( nLinGrid )
                    oGrid:SetValue( "F3K_CFOP"  , aParam[nLin,1] )
                    oGrid:SetValue( "F3K_CODAJU", aParam[nLin,2] )
                    oGrid:SetValue( "F3K_CST"   , aParam[nLin,3] )
                    oGrid:SetValue( "F3K_CODREF", aParam[nLin,4] )

                    If oModel:VldData()
                        oModel:CommitData()

                        cLog := "Incluído corretamente no cadastro de 'Prod. X Cod. V. Decl.' os dados do Produto: " + cProd +;
                                    " CFOP: " + aParam[nLin,1] +;
                                    " CodAju: " + aParam[nLin,2] +;
                                    " CST: " +aParam[nLin,3] +;
                                    " CodRef: " + aParam[nLin,4]
                        
                    Else
                        
                        aErro   := oModel:GetErrorMessage()

                        cLog := "Erro na inclusão no cadastro de 'Prod. X Cod. V. Decl.'" + CRLF
                        cLog += "Id do formulário de origem:" + ' [ ' + AllToChar( aErro[1]  ) + ' ]' + CRLF
                        cLog += "Id do campo de origem:"      + ' [ ' + AllToChar( aErro[2]  ) + ' ]' + CRLF
                        cLog += "Id do formulário de erro:"   + ' [ ' + AllToChar( aErro[3]  ) + ' ]' + CRLF
                        cLog += "Id do campo de erro:"        + ' [ ' + AllToChar( aErro[4]  ) + ' ]' + CRLF
                        cLog += "Id do erro:"                 + ' [ ' + AllToChar( aErro[5]  ) + ' ]' + CRLF
                        cLog += "Mensagem do erro:"           + ' [ ' + AllToChar( aErro[6]  ) + ' ]' + CRLF
                        cLog += "Mensagem da solução:"        + ' [ ' + AllToChar( aErro[7]  ) + ' ]' + CRLF
                        cLog += "Valor atribuido:"            + ' [ ' + AllToChar( aErro[8]  ) + ' ]' + CRLF
                        cLog += "Valor anterior:"             + ' [ ' + AllToChar( aErro[9]  ) + ' ]' + CRLF
                        
                    EndIf       

                    U_xConout( cLog )

                    oModel:DeActivate()
                    oModel:Destroy()
                    FreeObj( oModel )
                    oModel := NIL

                    Exit // Sai do Loop dando erro ou não.

                EndIf
            EndIf
        Next
    EndIf

    If .NOT. Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aAreaF3K )
    RestArea( aArea )

Return( cOper )


/*/{Protheus.doc} GetParametros
Carrega um array com os parâmetros a serem validados e gravados na F3K
@type function
@version 12.1.27
@author Jorge Alberto
@since 10/27/2021
@return array, Dados a serem validados e gravados
/*/
Static Function GetParametros()

    Local aDados := {}

    //              CFOP    CodAdJu     CST   CODREF
    AADD( aDados, {'5401', 'RS052427', '10', '0000180'} )
    AADD( aDados, {'5914', 'RS051005', '40', '0000185'} )
    AADD( aDados, {'5915', 'RS051505', '40', '0000183'} )
    AADD( aDados, {'5920', 'RS051011', '40', '0000185'} )
    AADD( aDados, {'5921', 'RS051012', '40', '0000185'} )
    AADD( aDados, {'6920', 'RS051011', '40', '0000185'} )
    AADD( aDados, {'6921', 'RS051012', '40', '0000185'} )
    AADD( aDados, {'5912', 'RS052999', '50', '0000182'} )
    AADD( aDados, {'6901', 'RS052002', '51', '0000170'} )
    AADD( aDados, {'5101', 'RS052139', '51', '0000182'} )
    AADD( aDados, {'5224', 'RS052002', '51', '0000182'} )
    AADD( aDados, {'5949', 'RS052019', '51', '0000170'} )
    AADD( aDados, {'5901', 'RS052002', '51', '0000182'} )
    AADD( aDados, {'5901', 'RS051012', '51', '0000182'} )
    AADD( aDados, {'5902', 'RS052002', '51', '0000182'} )
    AADD( aDados, {'5410', 'RS052003', '60', '0000184'} )
    AADD( aDados, {'6949', 'RS052999', '90', '0000182'} )
    AADD( aDados, {'6925', 'RS052999', '90', '0000182'} )
    AADD( aDados, {'5949', 'RS052999', '90', '0000182'} )
    AADD( aDados, {'5909', 'RS051514', '90', '0000182'} )
    AADD( aDados, {'5909', 'RS051514', '90', '0000182'} )
    AADD( aDados, {'6924', 'RS052300', '90', '0000182'} )
    AADD( aDados, {'6924', 'RS052999', '90', '0000182'} )
    AADD( aDados, {'6501', 'RS051504', '41', '0000188'} )
    AADD( aDados, {'7127', 'RS051504', '41', '0000188'} )
    AADD( aDados, {'6552', 'RS051506', '41', '0000182'} )
    AADD( aDados, {'7101', 'RS051504', '41', '0000188'} )
    AADD( aDados, {'6557', 'RS051506', '41', '0000185'} )
    AADD( aDados, {'5915', 'RS051505', '41', '0000183'} )
    AADD( aDados, {'7949', 'RS051504', '41', '0000182'} )

Return( aDados )

