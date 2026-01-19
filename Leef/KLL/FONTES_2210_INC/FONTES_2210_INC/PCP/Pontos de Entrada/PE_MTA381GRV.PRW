#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA381GRV
Rotina para gravar dados alterados nos empenhos e/ou inclusão de novo item

@type function
@author Rafael Scheibler
@since 10/08/2020
@version P12.1.25

@return
/*/

User Function MTA381GRV

Local nPosProd  := aScan( aHeader, { |x| AllTrim( x[2] ) == "D4_COD" } )
Local nPosQuant := aScan( aHeader, { |x| AllTrim( x[2] ) == "D4_QUANT" } )
Local nPosQOrig := aScan( aHeader, { |x| AllTrim( x[2] ) == "D4_QTDEORI" } )

Local i

Local dData := Date()
Local cHora := Time()
Local cRotina := Funname()

IF ALTERA .and. LEN(aCols) == LEN(aColsOri)
    
    For i:=1 to len(aCols)

        if aCols[i,nPosProd] <> aColsOri[i,nPosProd]
            RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "A"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_COD"
                ZZL_OLDV    := aColsOri[i,nPosProd]
                ZZL_NEWV    := aCols[i,nPosProd]
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_ROTINA  := cRotina
            MsUnlock()
        ENDIF

        if aCols[i,nPosQuant] <> aColsOri[i,nPosQuant]
            RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "A"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_QUANT"
                ZZL_OLDV    := CValToChar(aColsOri[i,nPosQuant])
                ZZL_NEWV    := CValToChar(aCols[i,nPosQuant])
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_ROTINA  := cRotina
                ZZL_PRODUT  := aCols[i,nPosProd]
            MsUnlock()
        ENDIF

        if aCols[i,nPosQOrig] <> aColsOri[i,nPosQOrig]
            RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "A"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_QTDEORI"
                ZZL_OLDV    := CValToChar(aColsOri[i,nPosQOrig])
                ZZL_NEWV    := CValToChar(aCols[i,nPosQOrig])
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_ROTINA  := cRotina
                ZZL_PRODUT  := aCols[i,nPosProd]
            MsUnlock()
        ENDIF

    Next i

ELSEIF ALTERA .AND. len(aCols) > len(aColsOri)

    _nDif := len(aCols) - len(aColsOri) //Qtde linhas a mais

    For i:=1 to len(aColsOri)

        if aCols[i,nPosProd] <> aColsOri[i,nPosProd]
            RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "A"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_COD"
                ZZL_OLDV    := aColsOri[i,nPosProd]
                ZZL_NEWV    := aCols[i,nPosProd]
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_ROTINA  := cRotina
            MsUnlock()
        ENDIF

        if aCols[i,nPosQuant] <> aColsOri[i,nPosQuant]
            RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "A"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_QUANT"
                ZZL_OLDV    := CValToChar(aColsOri[i,nPosQuant])
                ZZL_NEWV    := CValToChar(aCols[i,nPosQuant])
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_ROTINA  := cRotina
                ZZL_PRODUT  := aCols[i,nPosProd]
            MsUnlock()
        ENDIF

        if aCols[i,nPosQOrig] <> aColsOri[i,nPosQOrig]
            RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "A"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_QTDEORI"
                ZZL_OLDV    := CValToChar(aColsOri[i,nPosQOrig])
                ZZL_NEWV    := CValToChar(aCols[i,nPosQOrig])
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_ROTINA  := cRotina
                ZZL_PRODUT  := aCols[i,nPosProd]
            MsUnlock()
        ENDIF

    Next i

    For i:=len(aColsOri)+1 to len(aCols)
        RecLock("ZZL", .T.)
                ZZL_FILIAL  := xFilial("ZZL")
                ZZL_TIPO    := "I"
                ZZL_OP      := cOP
                ZZL_DATA    := dData
                ZZL_HORA    := cHora
                ZZL_USER    := RetCodUsr()
                ZZL_CAMPO   := "D4_COD"
                ZZL_NEWV    := aCols[i,nPosProd]
                ZZL_HOST    := UPPER(GetComputerName())
                ZZL_MODULO  := CMODULO
                ZZL_INC     := "QUANT: " + CValToChar(aCols[i,nPosQuant])
                ZZL_ROTINA  := cRotina
            MsUnlock()
    Next i
    
ENDIF

If FindFunction( "U_KLLA009" )
    U_KLLA009()
Endif

Return
