#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} KLLA030
Cadastrod de textos que serão usados na montagem da Proposta Comercial no Televendas.
@type function
@author Jorge Alberto - Solutio
@since 23/11/2020
/*/
User Function KLLA030()

    Private cAlias := "SZ4"
    Private cCadastro := "Cadastro de Textos para Propostas"
    Private aRotina := {}
    
    //AADD(aRotina,{"Pesquisar" ,"AxPesqui"  ,0,1})
    AADD(aRotina,{"Visualizar","AxVisual"  ,0,2})
    AADD(aRotina,{"Incluir"   ,"AxInclui"  ,0,3})
    AADD(aRotina,{"Alterar"   ,"AxAltera"  ,0,4})
    AADD(aRotina,{"Excluir"   ,"AxDeleta"  ,0,5})

    AxCadastro(cAlias,cCadastro)

Return()


/*/{Protheus.doc} TextoProp
Função que monta uma tela para a marcação dos textos que irão compor a Proposta Comercial/Técnica.
Chamada pelos gatilhos UA_CLIENTE e UB_PRODUTO, além do PE_TMKCBPRO.prw
@type function
@author Jorge Alberto - Solutio
@since 23/11/2020
@param cTipo, character, Tipo do texto, sendo T para Técnico e C para Comercial.
@param lPE, logical, Se .T. informa que a chamada foi feita do PE_TMKCBPRO.
@return character, Texto da Proposta
/*/
User Function TextoProp( cTipo, lPE )

    Local oDlg, oOk, oNo, oFont
    Local aTextos  := {}
    Local aSize	   := {}
    Local nPosTxt  := aScan(aHeader,{|x| AllTrim(x[2])=="UB_TXTPROP"})
    Local nPosProd := aScan(aHeader,{|x| AllTrim(x[2])=="UB_PRODUTO"})
    Local cDesc    := ""
    Local cSegmento := ""

    Private oBrowse, oMGTextos
    Private cTxtProp := ""

    Default lPE := .F.

    // Técnica
    If cTipo == "T"

        cSegmento := SuperGetMV("ES_SEGEMPT",, "003/005/006/007")
    
        If !M->UA_SEGMENT $ cSegmento

            If lPE 
                MsgInfo( "Produto não terá Proposta Técnica devido ao seu Segmento !", "Proposta Técnica" )
            EndIf

            Return( aTextos )
        EndIf
    EndIf

    If cTipo == "T"
        cTxtProp := aCols[n, nPosTxt]
        cDesc    := "Proposta Técnica para o Produto " + AllTrim( aCols[n,nPosProd] ) + " - " + AllTrim( Posicione("SB1",1,FWxFilial("SB1")+aCols[n,nPosProd],"B1_DESC" ) )
    Else
        cTxtProp := M->UA_TXTPROP
        cDesc    := "Proposta Comercial para o cliente " + AllTrim(SA1->A1_NOME)
    EndIf

    aTextos := CarregaTextos( cTipo )

    // Caso a tabela de textos estiver vazia não dará erro
    If Len( aTextos ) <= 0
        MsgInfo( "Acesse a opção de Cadastros de Textos antes de utilizar !", "Sem cadastro de Textos" )
        Return( cTxtProp )
    EndIf

    aSize := MsAdvSize()

    oOk := LoadBitmap( GetResources(), "LBOK")
    oNo := LoadBitmap( GetResources(), "LBNO")
    oFont := TFont():New("Times New Roman",,21)

    oDlg  := MSDialog():New( aSize[2],aSize[1],aSize[6],aSize[5],"Texto para Proposta",,,,,,,,,.T. )

    tSay():New( 012,008,{||cDesc},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,400,020)

    oMGTextos := TMultiGet():New( 030,348,{|u| If(PCount()>0,cTxtProp:=u,cTxtProp)},oDlg,260,220,oFont,,,,,.T./*lPixel*/,,,,,,!( INCLUI .Or. ALTERA )/*lReadOnly*/,,,.F./*lNoBorder*/,.T./*lVScroll*/)

    oBrowse := TWBrowse():New(030,008,328,220,,{"", "Textos"},,oDlg,,,,,,,,,,,,, "ARRAY", .T. )
    oBrowse:SetArray(aTextos)
    oBrowse:bLine := { || {Iif(aTextos[oBrowse:nAT,1],oOk,oNo), aTextos[oBrowse:nAT,2] } }
    
    oBrowse:bLDblClick   := { || IIF( INCLUI .Or. ALTERA, AddTexto( aTextos, oBrowse:nAt ), MsgInfo("Ação só é permitida na Inclusão ou Alteração de atendimento !", "Opção inválida") ) }
    
    If( INCLUI .Or. ALTERA )
        TButton():New( 260,200,"Salvar"  ,oDlg,{|| IIF( ConfTxtProp(cTipo,nPosTxt,aTextos), oDlg:End(),NIL) },060,016,,,,.T.,,"",,,,.F. )
    EndIf

    TButton():New( 260,332,"Cancelar",oDlg,{|| oDlg:End() },060,016,,,,.T.,,"",,,,.F. )
    
    CargaTxtObrigatorio( aTextos, cTipo )

    oDlg:Activate(,,,.T.)

Return( cTxtProp )


/*/{Protheus.doc} CarregaTextos
Fazer a leitura dos dados da tabela SZ4 - Cadastro de textos para Proposta.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/11/2020
@param cTipo, character, Tipo de mensagens
@return array, dados com os textos
/*/
Static Function CarregaTextos( cTipo )

    Local aTextos := {}
    Local aArea   := GetArea()
    Local cAliAnt := Alias()
    Local lObrig  := .T.

    DbSelectArea("SZ4")
    DbSetOrder(1)
    DbGoTop()

    While SZ4->( !EOF() )
        
        If SZ4->Z4_OBRIGAT
            lObrig := .T.
        Else
            lObrig := .F.
        EndIf

        If cTipo == SZ4->Z4_TIPO
            /*
            POSIÇÔES:
            1 - Marcar / desmarcar na tela;
            2 - Título apresentado para o usuário;
            3 - Obrigatorio, sendo que isso será usado em algumas validações;
            4 - Texto que será listado no Memo;
            5 - Usado somente para Ordenar, então os textos obrigatórios ficaram na parte superior e sempre marcados.
            */
            AADD( aTextos, { IIF( INCLUI, lObrig, .F. ), AllTrim(SZ4->Z4_TITULO), lObrig, AllTrim(SZ4->Z4_TEXTO), IIF( lObrig, 1, 0) } )
        EndIf

        SZ4->( DbSkip() )
    EndDo

    aTextos := aSort( aTextos,,, { |x,y| x[5] > y[5] } )

    DbSelectArea( cAliAnt )
    RestArea( aArea )

Return( aTextos )


/*/{Protheus.doc} ConfTxtProp
Função que carrega o texto da proposta no respectivo campo conforme o Tipo.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/11/2020
@param cTipo, character, Tipo da Proposta
@param nPosTxt, numeric, Posição do array aCols onde o campo UB_TXTPROP está
@param aTextos, array, Textos gravados na tabela SZ4
@return logical, Se retornar .T. então permite gravar, ou .F. não permitira gravar
/*/
Static Function ConfTxtProp( cTipo, nPosTxt, aTextos )

    Local lOk  := .T.
    //Local nLin := 0
    //Local nPos := 0

    // For nLin := 1 To Len( aTextos )
    //     If aTextos[ nLin, 3 ] // é obrigatório
    //         nPos := At( AllTrim(aTextos[ nLin, 4 ]), cTxtProp )
    //         If nPos <= 0
    //             MsgInfo("Texto marcado como Obrigatório não foi localizado na proposta !", "Texto Obrigatório excluído")
    //             lOk := .F.
    //             Exit
    //         EndIf
    //     EndIf
    // Next       

    If lOk
        If cTipo == "T"
            aCols[n, nPosTxt] := cTxtProp
        Else
            M->UA_TXTPROP := cTxtProp
        EndIf
    EndIf

Return( lOk )


/*/{Protheus.doc} AddTexto
Função que carrega na variavel private cTxtProp o texto marcado no browse.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/11/2020
@param aDados, array, Array com as informações
@param nLin, numeric, Linha que está processando o array
/*/
Static Function AddTexto( aDados, nLin )

    Local nPos := 0

    // If aDados[ nLin, 1 ] .And. aDados[ nLin, 3 ]
    //     MsgInfo("Texto obrigatório não pode ser retirado", "Texto para Proposta")
    // Else
        
        nPos := At( AllTrim(aDados[ nLin, 4 ]), cTxtProp )

        If aDados[ nLin, 1 ] // Se está marcado, então vamos retirar o texto da Proposta

            If nPos > 0
                cTxtProp := Stuff( cTxtProp, nPos, Len( AllTrim(aDados[ nLin, 4 ] + CRLF) ), "" )
            EndIf

        Else // Aqui será acidionado o texto a Proposta

            If nPos <= 0
                cTxtProp := cTxtProp + aDados[ nLin, 4 ] + CRLF
            EndIf
        EndIf

        aDados[ nLin, 1 ] := !aDados[ nLin, 1 ]
        oMGTextos:Refresh()
        oBrowse:Refresh()
    //EndIf

Return


/*/{Protheus.doc} CargaTxtObrigatorio
Função que faz a carga dos textos Obrigatorios que estão na SZ4 para o browse dos textos.
@type function
@author Jorge Alberto - Solutio
@since 23/11/2020
@param aDados, array, Dados dos textos no browse
@param cTipo, character, Tipo do texto
/*/
Static Function CargaTxtObrigatorio( aDados, cTipo )
    
    Local nLin := 0
    Local nPos := 0

    For nLin := 1 To Len( aDados )
        
        If INCLUI
            
            // já tem algo gravado anteriormente
            If !Empty(cTxtProp)

                nPos := At( AllTrim(aDados[ nLin, 4 ]), cTxtProp )
                If nPos > 0 
                    aDados[ nLin, 1 ] := !aDados[ nLin, 1 ]
                EndIf

            ElseIf aDados[ nLin, 3 ]  // é obrigatório
                aDados[ nLin, 1 ] := !aDados[ nLin, 1 ] // Desmarca pois a função interna irá marcar
                AddTexto( aDados, nLin )
            EndIf

        Else
            // Quando o texto no Browse não é obrigatório mas ja foi adicionado, deverá marcar a opção no Browse
            nPos := At( AllTrim(aDados[ nLin, 4 ]), cTxtProp )
            If nPos > 0 
                aDados[ nLin, 1 ] := !aDados[ nLin, 1 ]
            EndIf
        EndIf
    Next

Return
