#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} MT103QPC
Manipular query ao selecionar Pedido de Compras no Documento de Entrada

@type		function
@author		Eurai Rapelli
@since 		2020.11.24

@obs		Atualização 2020.11.24. Eurai Rapelli - #63685 - Campo de pesquisa
/*/
User Function MT103QPC()
Local cQuery        := PARAMIXB[01]
Local nChamada      := PARAMIXB[02]


Local oDlg		:= Nil

Local oBar01  	:= Nil 
Local oBtnBmp01	:= Nil
Local oBtnBmp02	:= Nil

Local nOpca		:= 000
Local nLinha	:= 010

Local oPnlItens	:= Nil


Local oSay01	:= Nil
Local oGet01	:= Nil
Local cGet01	:= Space(TamSX3('C7_NUM')[01])


Local oSay02	:= Nil
Local oCombo02	:= Nil
Local aCombo02	:= {'P=PADRAO','E=EMISSAO'}
Local cCombo02	:= 'P'


Local cSelect   := ''
Local cWhere    := ''
Local cOrder    := ''

Local lIsBlind	:= IsBlind() .OR. Type('__LocalDriver') == 'U'




If lIsBlind .OR. _SetAutoMode() 
    Return( Nil )
Endif


If nChamada == 01



    oDlg		    := MSDialog():New( 000,000,220,430,'Customizado | Editar Filtro Inicial',,,.F.,,,,,,.T.,,,.T. )

    oPnlItens		:= TPanel():NEW( 000, 000, '', oDlg, , .T., , CLR_BLUE, , 000, 000, .T., .T.)
    oPnlItens:Align	:= CONTROL_ALIGN_ALLCLIENT



    oSay01          := TSay():New( nLinha+00,005,{|| 'Pedido:' },oPnlItens,,,.F.,.F.,.F.,.T.,,,550,008)
    oGet01          := TGet():New( nLinha-02,050,bSETGET(cGet01),oPnlItens,040,010,,,,/*10*/,,,,.T.,/*15*/,,,,,/*20*/,,)
    oGet01:cF3      := 'SC7'


    nLinha              += 015
    oSay02              := TSay():New( nLinha+00,005,{|| 'Ordenação:' },oPnlItens,,,.F.,.F.,.F.,.T.,,,550,008)
    oCombo02	        := TComboBox():New( nLinha-02,050,{|u|if(PCount()>0,cCombo02:=u,cCombo02)},aCombo02,150,010,oPnlItens,,,,CLR_BLACK,CLR_WHITE,.T.,,'',,,,,,, )
    oCombo02:cTooltip	:= ' Selecione a Ordenação '
    oCombo02:bHelp		:= {|| ShowHelpCpo( 'Ordenação dos Pedidos', {' Selecione a Ordenação '}, 0 ) } 



    oBar01		:= TBar():New( oDlg,25,35,.T.,,,'login_background',.T. )
    oBtnBmp01 	:= TBtnBmp2():New( 000, 000, 035, 070, 'OK' ,,,,			{|| nOpca := 01, oDlg:End() }, oBar01,'Confirmar',,.F.,.F. )
    oBtnBmp02 	:= TBtnBmp2():New( 000, 000, 035, 070, 'CANCEL' ,,,,		{|| nOpca := 00, oDlg:End() }, oBar01,'Cancelar',,.F.,.F. )

    oDlg:Activate(,,,.T.) 

    If nOpca == 01

        cSelect := AllTrim(SubStr(cQuery, 1, At("WHERE", cQuery) - 1))
        cWhere  := AllTrim(SubStr(SubStr(cQuery, At("WHERE", cQuery)  + 5), 1, At("ORDER", SubStr(cQuery, At("WHERE", cQuery)  + 5)) - 1))
        cOrder  := AllTrim(SubStr(cQuery, At("ORDER", cQuery)))

        If !Empty(cGet01)
            cWhere  += " AND C7_NUM = '" + cGet01 + "' "
        Endif

        If cCombo02 == 'E'
            cOrder  := " ORDER BY C7_EMISSAO "
        Endif

        cQuery :=  cSelect + " WHERE " + cWhere + cOrder

    Endif


Endif



Return( cQuery )
