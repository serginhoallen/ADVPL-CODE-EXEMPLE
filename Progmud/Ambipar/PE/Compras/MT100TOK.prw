#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

/*/{Protheus.doc} Funcao
Ponto de entrada para validar se a NFE

@type        	Function
@author      	Daniel Tornisielo
@since       	22/06/16

@obs			Atualização 2022.08.02. Eurai Rapelli - #86582 - DESENV - MT100TOK
@obs			Atualização 2023.01.03. Anderson Fernandes - #92612 - Erro inutilização CTE
/*/
User Function MT100TOK()
    Local lRet         := .T.
    Local aArea1       := GetArea()
    Local aArea2       := SC6->(GetArea())
    Local aArea3       := SC7->(GetArea())
    Local aArea4       := SD1->(GetArea())
    Local aArea5       := SF4->(GetArea())
    Local aAreaSD2     := SD2->(GetArea())

    Local nCF          := GdFieldPos("D1_CF" , aHeader)
    Local nBem         := GdFieldPos("D1_ZZBEM", aHeader)
    Local nI           := 0
    Local cCFOPRem     := GetMv("ZZ_CFOPREM") //CFOP de Remessa
    Local cLinhas      := ""

    Local cM0_ESTADO   := SM0->M0_ESTENT
    Local cBloqSerie   := SuperGetMV("ZZ_BLQSERI",, '' )
    Local cBloqUF      := SuperGetMV("ZZ_BLQSRUF",, '' )

    Local cRecIss      := ''
    Local _CCHAMADO    := ''


    Private cFunName   := AllTrim(FUNNAME())
    Private nTamCols   := Len( aCols )
    Private nTamHeader := Len( aHeader )

    Private fD1ITEM     := GdFieldPos('D1_ITEM')
    Private lIsBlind    := IsBlind() .OR. Type('__LocalDriver') == 'U'




    Begin Sequence


    If cFunName == "MATA920"
        Break
    Endif
    If cFunName == 'SPEDNFE'
        Break
    Endif
    If cFunName == 'TMSA500'
        Break
    Endif
    If cFunName == 'TMSA200'
        Break
    Endif

    If !( lRet := fNatRen() )
        Break
    Endif

    For nI := 1 To Len(aCols)
        If !aCols[nI,Len(aHeader)+1]
            If AllTrim(aCols[nI,nCF]) $ cCFOPRem .And. Empty(aCols[nI,nBem])
                If nI > 1 .And. !Empty(cLinhas)
                    cLinhas += ', '
                EndIf
                cLinhas += AllTrim(Str(nI))
                lRet := .F.
            EndIf
        EndIf
    Next nI

    If !Empty(cLinhas)
        If Msgyesno('As linhas ' + cLinhas + ' são de Remessa porém não foi informado o Código do Bem, deseja continuar assim mesmo?','Atenção')
            lRet := .T.
        EndIf
    EndIf

    If (ALLTRIM(FUNNAME()) != 'MLXMLEAL') .and. (ALLTRIM(FUNNAME()) != 'TMSA500')
        DbSelectArea("SD1")
        If FieldPos("D1_ZZGRUPO") > 0

            If lRet
                For nI := 1 To Len(aCols)
                    If !GdDeleted(nI)
                        lRet := U_fValGru(GdFieldGet("D1_ZZGRUPO",nI),GdFieldGet("D1_COD",nI))
                        If !lRet
                            Help(NIL, NIL, 'MT100TOK', NIL, "Produto " + AllTrim(GdFieldGet("D1_COD",nI)) + " não pertence ao Grupo " + AllTrim(GdFieldGet("D1_ZZGRUPO",nI)) + ".", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
                            Break
                        EndIf
                    EndIf
                Next nI
            EndIf
        EndIf
    EndIf
    //cFormul == "S" // Formulário próprio

    if alltrim(cEspecie) $ "|CTE|CTEOS|"
        if alltrim(aInfAdic[10]) == '' .or. alltrim(aInfAdic[11]) == '' .or. alltrim(aInfAdic[12]) == '' .or. alltrim(aInfAdic[13]) == ''
            Help(NIL, NIL, 'MT100TOK', NIL, 'Doctos. Espécie CTE ou CTEOS devem conter dados dos municípios de origem e destino na aba Informações Adicinais', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
            lRet := .F.; Break           
        endif
    endif

    if (cSerie $ cBloqSerie) .and. (cBloqSerie != '') .and. (cM0_ESTADO $ cBloqUF)
        Help(NIL, NIL, 'MT100TOK', NIL, 'Série de documento bloqueada para lançamento. Favor efetuar nota fiscal de entrada de formulário próprio', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
        lRet := .F.; Break        
    endif

    //If (ALLTRIM(FUNNAME()) != 'TMSA500') .and. (ALLTRIM(FUNNAME()) != 'AMBCOA01')   //roberto
    // If !( Funname() $ "TMSA500/AMBCOA01/RPC" )

     If !( Funname() $ "TMSA500/AMBCOA01/RPC/MATA310" ) //ADICIONADO MATA310 ACT TOTVS SÉRGIO
        If Empty(_cChamado)
            lRet := fChamado()
        EndIf
    EndIf

// Incluido por Wilson em 01/08/20223, por conta do chamado 202307201173869
    cRecIss	:=	MaFisRet(,"NF_RECISS")

    If AllTrim(FunName()) = 'MATA103' // Documento de Entrada
        If (Empty(CFORNISS) .Or. CFORNISS = 'MUNIC') .And. cRecIss = '2'
            Help(NIL, NIL, 'MT100TOK', NIL, 'Para Serviços Tomados, é obrigatório informar o fornecedor, e o fornecedor não poderá ser MUNIC', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
            lRet := .F.; Break
        EndIf
    EndIf

    //Se Pré-nota integrada do sistema Thompson - Compara linhas do aCols com valores do SD1
    If lRet .AND. !Empty(SF1->F1_ZZIDTHO)
        lRet := COMPARA_VALOR()
    EndIf

    End Sequence

    RestArea(aAreaSD2)
    RestArea(aArea5)
    RestArea(aArea4)
    RestArea(aArea3)
    RestArea(aArea2)
    RestArea(aArea1)
Return(lRet)


//+-------------------------------------------
//|Função: fChamado
//+-------------------------------------------
STATIC Function fChamado()
    Local oSay1     := NIL
    Local oTGet1    := NIL
    Local oDlgCha  	:= NIL
    Local oTButton1 := NIL
    Local oFont		:= NIL
    Local cValor 	:= Space(TamSX3("F1_ZZCHAMA")[1])
    Local nOp		:= 0
    Local lRet		:= .F.

    Define Dialog oDlgCha Title "Chamado" From 000,000 To 080,360 Pixel
    oSay1		:= 	TSay():Create(oDlgCha,{ || "Número do Chamado :" },08,05,,oFont,,,,.t.,Nil,)
    oTGet1 		:= 	TGet():New(05,60,bSetGet(cValor),oDlgCha,115,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
    oTButton1	:= 	TButton():New(25,135,"Ok",oDlgCha,{ || nOp := 1 , iif(Empty(cValor),nOp:=0,oDlgCha:End()) },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
    Activate Dialog oDlgCha Centered

    If Empty(cValor)
        Help(NIL, NIL, 'MT100TOK', NIL, 'Este Documento não pode ser incluido sem o número de chamado', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
        _cChamado := ""
        lRet := .F.
    Else
        If nOp == 1
            _cChamado := cValor
            lRet := .T.
        EndIf
    EndIf
RETURN(lRet)



/*/{Protheus.doc} fNatRen
Verifica a natureza de rendimento
#119179 - Natureza Rendimento

@type          function
@author        Eurai Rapelli
@since         2024.10.16

@obs           Atualização 2024.10.16. Eurai Rapelli - #119179 - Natureza Rendimento
/*/
Static Function fNatRen()
Local lRet       := .T.

Local cFilialFKX := xFilial( 'FKX' )

Local nI         := 00
Local nX         := 00
Local nPos       := 00

Local aFKXCODIGO := TamSX3( 'FKX_CODIGO' )





Begin Sequence

For nI := 01 to nTamCols

    If aCols[nI,nTamHeader+1]
        Loop
    Endif

    nPos := aScan( aColsDHR, { |UD| UD[01] == aCols[nI,fD1ITEM]  } )
    If nPos > 0
        For nX := 01 to Len( aColsDHR[nPos,02] )

            If aColsDHR[nPos,02,nX,02]
                Loop
            Endif
                        
            If FKX->( dbSeek( cFilialFKX + Padr( aColsDHR[nPos,02,nX,01], aFKXCODIGO[01] ) ) )
                If At( FKX->FKX_TRIBUT, '1/7' ) > 0
                    If !FWAlertYesNo( 'A natureza de rendimento [' + aColsDHR[nPos,02,nX,01] + '] informado no item [' + aCols[nI,fD1ITEM] + '] é IR/PCC. Confirma a inclusão?', 'MT100TOK/fNatRen' )
                        lRet := .F.; Break
                    Endif
                Endif
            Endif

        Next nX
    Endif
    


Next nI

End Sequence

Return( lRet )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} COMPARA_VALOR

Compara linhas do aCols com valores do SD1

@author    Joaquim Novaes Jr
@version   12
@since     18/07/2024
/*/
//------------------------------------------------------------------------------------------

Static Function COMPARA_VALOR()

    Local lRet := .T.
    Local nI := 0
    Local aAreaSD1 := SD1->(GetArea())
    
    SD1->(dbSetOrder(1))

    For nI := 1 To Len(aCols)
        If aCols[nI,Len(aHeader)+1] .OR. ;
        ( SD1->(dbSeek(xFilial("SD1")+cNFiscal+cSerie+ca100For+cLoja+aCols[nI,GdFieldPos("D1_COD")]+aCols[nI,GdFieldPos("D1_ITEM")])) .AND. aCols[nI,GdFieldPos("D1_TOTAL")] <> SD1->D1_TOTAL )
            lRet := .F.
            Exit
        EndIf
    Next nI

    If !lRet
        Aviso("Atenção!!!","Pré-nota integrada a partir do sistema Thompson não pode sofrer alterações de valores pelo Protheus. Se necessário, exclua a pré-nota e refaça pelo portal.",{"Ok"})
    ElseIf cCondicao <> SF1->F1_COND
        Aviso("Atenção!!!","Pré-nota integrada a partir do sistema Thompson não pode sofrer alteração de condição de pagamento pelo Protheus. Se necessário, exclua a pré-nota e refaça pelo portal.",{"Ok"})
        lRet := .F.
    EndIf

    RestArea(aAreaSD1)

Return(lRet)
