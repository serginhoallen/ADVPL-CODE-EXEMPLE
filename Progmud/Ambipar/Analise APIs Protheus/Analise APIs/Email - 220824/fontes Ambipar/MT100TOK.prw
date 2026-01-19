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
    Local lRet       := .T.
    Local aArea1     := GetArea()
    Local aArea2     := SC6->(GetArea())
    Local aArea3     := SC7->(GetArea())
    Local aArea4     := SD1->(GetArea())
    Local aArea5     := SF4->(GetArea())
    Local aAreaSD2   := SD2->(GetArea())

    Local nCF        := GdFieldPos("D1_CF" , aHeader)
    Local nBem       := GdFieldPos("D1_ZZBEM", aHeader)
    Local nI         := 0
    Local cCFOPRem   := GetMv("ZZ_CFOPREM") //CFOP de Remessa
    Local cLinhas    := ""

    Local cM0_ESTADO := SM0->M0_ESTENT
    Local cBloqSerie := SuperGetMV("ZZ_BLQSERI",, '' )
    Local cBloqUF    := SuperGetMV("ZZ_BLQSRUF",, '' )

    Local cRecIss    := ''

    Private cFunName := AllTrim(FUNNAME())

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
                            Alert("Produto " + AllTrim(GdFieldGet("D1_COD",nI)) + " não pertence ao Grupo " + AllTrim(GdFieldGet("D1_ZZGRUPO",nI)) + ".")
                            Return(lRet)
                        EndIf
                    EndIf
                Next nI
            EndIf
        EndIf
    EndIf
    //cFormul == "S" // Formulário próprio

    if alltrim(cEspecie) $ "|CTE|CTEOS|"
        if alltrim(aInfAdic[10]) == '' .or. alltrim(aInfAdic[11]) == '' .or. alltrim(aInfAdic[12]) == '' .or. alltrim(aInfAdic[13]) == ''
            Alert("Doctos. Espécie CTE ou CTEOS devem conter dados dos municípios de origem e destino na aba Informações Adicinais [MT100TOK]")
            Return(.F.)
        endif
    endif

    if (cSerie $ cBloqSerie) .and. (cBloqSerie != '') .and. (cM0_ESTADO $ cBloqUF)
        Alert( "Série de documento bloqueada para lançamento. Favor efetuar nota fiscal de entrada de formulário próprio. [MT100TOK]" )
        RETURN(.F.)
    endif

    If (ALLTRIM(FUNNAME()) != 'TMSA500') .and. (ALLTRIM(FUNNAME()) != 'AMBCOA01')   //roberto
        If Empty(_cChamado)
            lRet := fChamado()
        EndIf
    EndIf

// Incluido por Wilson em 01/08/20223, por conta do chamado 202307201173869
    cRecIss	:=	MaFisRet(,"NF_RECISS")

    If AllTrim(FunName()) = 'MATA103' // Documento de Entrada
        If (Empty(CFORNISS) .Or. CFORNISS = 'MUNIC') .And. cRecIss = '2'
               Alert( "MT100TOK - Para Serviços Tomados, é obrigatório informar o fornecedor, e o fornecedor não poderá ser MUNIC." )
               Return(.F.)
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
        Alert("Este Documento não pode ser incluido sem o número de chamado!")
        _cChamado := ""
        lRet := .F.
    Else
        If nOp == 1
            _cChamado := cValor
            lRet := .T.
        EndIf
    EndIf
RETURN(lRet)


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
