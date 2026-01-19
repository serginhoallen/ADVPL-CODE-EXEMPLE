#include "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "vkey.ch"

/*/{Protheus.doc} KLLA105
cadastro de ressuprimento de almoxarifado

@type function
@author Rodrigo Carvalho
@since 18/07/14
@version P12.1.17

@return null
/*/

// Posições do array dos Componentes da OP ( aComp )
#DEFINE POS_NUM_OP		1
#DEFINE POS_SEQUEN_OP	2
#DEFINE POS_EMISSAO_OP	3
#DEFINE POS_COD_PROD	4
#DEFINE POS_DESC_PROD	5
#DEFINE POS_LOCAL		6
#DEFINE POS_QUANT		7
#DEFINE POS_B1PE		8
#DEFINE POS_OP_COMPLETA 9

User Function KLLA105()

	Private cCadastro := "Solicitações Manual de PR"

	// Jorge Alberto - Solutio - 22/01/2019 - Inclusão da nova opção de OP ( U_105FilOP ).
	Private aRotina := {{ "Visualizar"	,"AxVisual"			, 0, 2},;
						{ "Incluir"		,"U_KLLA105I"		, 0, 3},;
						{ "Alterar"		,"U_KLLA105A"		, 0, 4},;
			   			{ "OP"			,"U_105FilOP" 		, 0 ,2},;
						{ "Excluir OP"	,"U_KLLA105D(.T.)"	, 0, 5},;
						{ "Excluir"		,"U_KLLA105D(.F.)"	, 0, 5} }

	Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
	Private cString := "ZZA"

	dbSelectArea(cString)
	dbSetOrder(1)

	dbSelectArea(cString)
	mBrowse(6,1,22,75,cString)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FLO500   ºAutor  ³Microsiga           º Data ³  11/16/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Digitação de Inventário Florestal Modelo 1                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KLL				                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function KLLA105I()

    Local nx := 0

    Private nProdut
    Private nQuant
    Private nDatprv
    Private nDatnes
    Private nOpRefer
    Private nLinGetD

    Private cAliasX3 := GetNextAlias()

    // Variaveis para o controle da digitação
    nOpcx:=3

    OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)

    dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(1))
    dbSeek("ZZA")

    nUsado:=0
    aHeader:={}
    While !Eof() .And. ((cAliasX3)->x3_arquivo == "ZZA")
        If AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_FILIAL" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_DATA";
                .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_LOCAL" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_DOC" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_USUARI";
                .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_STATUS" .Or. AllTrim((cAliasX3)->X3_CAMPO)=="ZZA_ACAO"
            dbSkip()
            Loop
        Endif
        IF X3USO((cAliasX3)->X3_USADO) .AND. cNivel >= (cAliasX3)->X3_NIVEL
            nUsado := nUsado + 1
            AADD(aHeader,{ TRIM((cAliasX3)->X3_TITULO),(cAliasX3)->X3_CAMPO,;
                (cAliasX3)->X3_PICTURE,(cAliasX3)->X3_TAMANHO,(cAliasX3)->X3_DECIMAL,;
                "",(cAliasX3)->X3_USADO,;
                (cAliasX3)->X3_TIPO, (cAliasX3)->X3_ARQUIVO, (cAliasX3)->X3_CONTEXT } )
        Endif
        dbSkip()
    EndDo

    For nx := 1 to Len(aHeader)
        Do Case
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_PRODUT"
            nProdut  := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_QUANT"
            nQuant	 := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_DATPRV"
            nDatprv  := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_DATNES"
            nDatnes := nx
        Case ALLTRIM(aHeader[nx,2]) == "ZZA_OPREFE"
            nOpRefer := nx
        Endcase
    Next nx

    aCols:=Array(1,nUsado+1)

    dbSelectArea(cAliasX3)
    (cAliasX3)->(DBGotop())
    dbSeek("ZZA")

    nUsado := 0
    While !Eof() .And. ((cAliasX3)->X3_ARQUIVO == "ZZA")
        If AllTrim(X3_CAMPO) $ "ZZA_FILIAL|ZZA_DATA|ZZA_LOCAL|ZZA_DOC|ZZA_USUARI|ZZA_STATUS|ZZA_ACAO"
            dbSkip()
            Loop
        EndIf
        If X3USO( (cAliasX3)->X3_USADO ) .AND. cNivel >= (cAliasX3)->X3_NIVEL
            nUsado := nUsado + 1
            If nOpcx == 3
                If (cAliasX3)->X3_TIPO == "C"
                    aCOLS[1][nUsado] := SPACE((cAliasX3)->X3_TAMANHO)
                ElseIf (cAliasX3)->X3_TIPO == "N"
                    aCOLS[1][nUsado] := 0
                ElseIf (cAliasX3)->X3_TIPO == "D"
                    aCOLS[1][nUsado] := dDataBase
                ElseIf (cAliasX3)->X3_TIPO == "M"
                    aCOLS[1][nUsado] := ""
                Else
                    aCOLS[1][nUsado] := .F.
                EndIf
            EndIf
        EndIf
        dbSkip()
    EndDo

    aCOLS[1][nUsado+1] := .F.
    DbSelectArea("ZZA")
    DbSetOrder(1) // ZZA_FILIAL + ZZA_DOC
    cDoc := GetSx8Num("ZZA","ZZA_DOC")

    While ZZA->( DbSeek( xFilial( "ZZA" ) + cDoc ) )
        ConfirmSX8()
        cDoc := GetSx8Num( "ZZA", "ZZA_DOC" )
    EndDo
    cUser := AllTrim(SubStr(cUsuario,7,15))
    dData := Date()
    cLocal := Space( Len( ZZA->ZZA_LOCAL ) )
    nLinGetD := ""

    RegToMemory( "ZZA", .T. )

    // ##################################################################################################################
    // Alteração realizada por Harald Hans Löschenkohl                                                                 ##
    // Conforme solicitação via e-mail da KLL, foi solicitado que na inclusão o campo ZZA_DATPRV ficasse em branco ##
    // ##################################################################################################################
    For nx := 1 to Len(aCols)
        aCols[nx,nDatprv] := Ctod("  /  /    ")
    Next nx

    cTitulo := "Solicitações Manual"
    aC := {}
    // aC[n,1] = Nome da Variavel Ex.:"cCliente"
    // aC[n,2] = Array com coordenadas do Get [x,y], em
    // Windows estao em PIXEL
    // aC[n,3] = Titulo do Campo
    // aC[n,4] = Picture
    // aC[n,5] = Validacao
    // aC[n,6] = F3
    // aC[n,7] = Se campo e' editavel .t. se nao .f.
    #IFDEF WINDOWS
        AADD(aC,{"dData"  ,{15,10} ,"Data",,,,.F.})
        AADD(aC,{"cUser"  ,{15,70} ,"Usuário",,,,.F.})
        AADD(aC,{"cDoc"   ,{15,180},"Doc","@!",,,.F.})
        AADD(aC,{"cLocal" ,{15,260},"Local Necessidade","@!","ExistCpo('NNR',cLocal)","NNR",.T.})
    #ENDIF
        aR := {}
        // aR[n,1] = Nome da Variavel Ex.:"cCliente"
        // aR[n,2] = Array com coordenadas do Get [x,y], em
        // Windows estao em PIXEL
        // aR[n,3] = Titulo do Campo
        // aR[n,4] = Picture
        // aR[n,5] = Validacao
        // aR[n,6] = F3
        // aR[n,7] = Se campo e' editavel .t. se nao .f.
        AADD(aR,{"nLinGetD"	,{120,10},"KLL"	,,,,.F.})

        #IFDEF WINDOWS
            aCGD := {44,25,118,315}
        #ENDIF

            // http://tdn.totvs.com/pages/releaseview.action?pageId=6814982
            If Modelo2( cTitulo, aC, aR, aCGD, nOpcx, "U_LFA105VL()"/*cLinhaOk*/, /*cTudoOk*/, /*aGetsD*/, /*bF4*/, /*cIniCpos*/, 999/*nMax*/, /*aCordW*/, /*lDelGetD*/, .T./*lMaximazed*/, /*aButtons*/ )
                ConfirmSX8()
                DbSelectArea("ZZA")
                DbSetOrder(1)
                For nx := 1 to Len(aCols)
                    // Se não está deletada a linha irá gravar
                    If !aCols[nx][Len(aHeader)+1]
                        Reclock("ZZA",.T.)
                        ZZA->ZZA_FILIAL	:= xfilial("ZZA")
                        ZZA->ZZA_DATA	:= dData
                        ZZA->ZZA_DOC	:= cDoc
                        ZZA->ZZA_PRODUT	:= aCols[nx,nProdut]
                        ZZA->ZZA_LOCAL	:= cLocal
                        ZZA->ZZA_QUANT	:= aCols[nx,nQuant]
                        ZZA->ZZA_DATPRV	:= aCols[nx,nDatprv]
                        ZZA->ZZA_STATUS	:= "A"
                        ZZA->ZZA_USUARI	:= cUser
                        ZZA->ZZA_DATNES	:= aCols[nx,nDatnes]
                        ZZA->ZZA_OPREFE	:= aCols[nx,nOpRefer]
                        MsUnlock()
                    EndIf

                Next nx
            Else
                RollBackSx8()
            Endif

Return


User Function LFA105VL()

    Local lRet := .T.
    Local cProd := ""
    Local cOpRef := ""
    Local cAliAtu := ""
    Local cUsuOk  := ""
    Local aArea   := {}
    Local aTamD4OP := {}
    Local nPos := 0
    Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_PRODUT"})
    Local nPosQuant := aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_QUANT"})
    Local nPosOPRef := aScan(aHeader,{|x| AllTrim(x[2])=="ZZA_OPREFE"})
    Local nTamOPRef := TamSX3("ZZA_OPREFE")[1]

    If !aCols[n][Len(aHeader)+1]

        If aCols[n][nPosQuant] <= 0
            MsgAlert( "É obrigatório que seja informada uma Quantidade maior do que zero.", "Informe uma Quantidade" )
            lRet := .F.
        EndIf

        If Empty( aCols[n][nPosProd] )
            MsgAlert( "É obrigatório que seja informado um Produto.", "Informe um Produto" )
            lRet := .F.
        EndIf

        // Não pode duplicar o Produto sem ter pelo menos uma OP informada
        If ( !Empty( aCols[n][nPosProd] ) .And. Empty( aCols[n][nPosOPRef] ) .And. Len(aCols) > 1 )

            cProd  := aCols[n][nPosProd]
            nPos := aScan( aCols, { |x| x[nPosProd] == cProd .And. x[nPosOPRef] == Space(nTamOPRef) } )

            If ( n <> nPos .And. nPos > 0 .And. Empty( aCols[nPos][nPosOPRef] ) )
                MsgAlert( "O Produto já foi informado na linha " + cValToChar( nPos ) + " e também não tem OP.", "Produto já informado" )
                lRet := .F.
            EndIf
        EndIf

        // Não pode existir o mesmo Produto e OP em outra linha
        If ( !Empty( aCols[n][nPosProd] ) .And. !Empty( aCols[n][nPosOPRef] ) .And. Len(aCols) > 1 )

            cProd  := aCols[n][nPosProd]
            cOpRef := aCols[n][nPosOPRef]
            nPos := aScan( aCols, { |x| x[nPosProd] + x[nPosOPRef] == cProd + cOpRef } )

            If ( n <> nPos .And. nPos > 0 )
                MsgAlert( "O Produto e a OP informados já existem na linha " + cValToChar( nPos ) + ".", "Produto e OP já informados" )
                lRet := .F.
            EndIf
        EndIf


        If ( lRet .And. !Empty( aCols[n][nPosOPRef] ) )

            cAliAtu := Alias()
            aArea := GetArea()

            DbSelectArea("SC2")
            DbSetOrder(1) // C2_FILIAL + C2_OP

            If SC2->( DbSeek( xFilial("SC2") + aCols[n][nPosOPRef] ) )
                If Empty( SC2->C2_DATRF )
                    lRet := .T.
                Else
                    MsgInfo( "OP informada já está finalizada e não poderá ser utilizada." , "Solicitações Manual" )
                    lRet := .F.
                EndIf
            Else
                MsgInfo( "Número da OP informada não foi localizada no cadastro." , "Solicitações Manual" )
                lRet := .F.
            EndIf

            If lRet .And. !Empty( aCols[n][nPosProd] )

                // Jorge Alberto - Solutio - 25/01/2019 - Ressuprimento VI - Validar se o Produto informado está na estrutura(SD4) da OP.
                aTamD4OP := TamSX3("D4_OP")

                DbSelectArea("SD4")
                DbSetOrder(2) // D4_FILIAL + D4_OP + D4_COD
                If !SD4->( DbSeek( xFilial("SD4") + PadR( AllTrim( aCols[n][nPosOPRef] ), aTamD4OP[1], "" ) + aCols[n][nPosProd] ) )

                    // Os usuários se logam com a matricula da empresa.
                    cUsuOk := Upper( AllTrim( SuperGetMV( "ES_MA5PSD4",, "1175" ) ) )

                    If Upper( AllTrim( UsrRetName( RetCodUsr() ) ) ) $ cUsuOk

                        If !MsgNoYes( "Produto não está na Estrutura da OP. Deseja continuar a digitação ?", "Solicitações Manual" )
                            lRet := .F.
                        EndIf
                    Else
                        MsgAlert( "Produto não está na Estrutura da OP.", "Solicitações Manual" )
                        lRet := .F.
                    EndIf
                EndIf
            EndIf

            RestArea(aArea)
            If !Empty( cAliAtu )
                DbSelectArea( cAliAtu )
            EndIf

        EndIf // If !Empty( aCols[n][nPosOPRef] )
    EndIf

Return( lRet )


User Function KLLA105A()

    If ZZA->ZZA_STATUS <> "A"
        MsgInfo( 'Não é permitida Alteração pois essa solicitação já teve ação de Pré Transferência.', "Solicitações Manual" )
    Else
        AxAltera("ZZA", Recno(), 3)
    EndIf

Return


User Function KLLA105D( lExcluirOP )

    Local aZZAArea := ZZA->( GetArea() )
    Local cOp := ZZA->ZZA_OPREFE
    Local cZZAFil := xFilial("ZZA")
    Local lFoiExcluido := .F.

    If ( lExcluirOP .And. !Empty( cOp ) )

        If MsgNoYes( "Confirma a Exclusão de TODOS dos componentes da OP " + cOp, "Exclusão de Componentes da OP" )

            Begin Transaction

                DbSelectArea("ZZA")
                DbSetOrder(3) // ZZA_FILIAL + ZZA_OPREFE + ZZA_PRODUT
                DbGoTop() // Garantir que vai para o início os registros
                DbSeek( cZZAFil + cOp )
                While ZZA->( !EOF() ) .And. ZZA->ZZA_FILIAL + ZZA->ZZA_OPREFE == cZZAFil + cOp

                    If ZZA->ZZA_STATUS <> "A"
                        MsgAlert( "O Componente " + AllTrim( ZZA->ZZA_PRODUT ) + " já teve ação de Pré Transferência e não será excluído", "Componente já Tranferido" )
                    Else
                        RecLock( "ZZA", .F. )
                        DbDelete()
                        MsUnLock()
                        lFoiExcluido := .T.
                    EndIf

                    ZZA->( DbSkip() )
                EndDo
            End Transaction

            If lFoiExcluido
                MsgInfo( "Foram excluídos os componentes da OP " + cOP, "Exclusão de Componentes da OP" )
                ZZA->( DbGoTop() )
            EndIf
        EndIf

    Else

        If ZZA->ZZA_STATUS <> "A"
            MsgInfo( 'Não é permitida Exclusão pois essa solicitação já teve ação de Pré Transferência.', "Solicitações Manual" )
        Else
            AxDeleta("ZZA", Recno(), 4)
        EndIf

    EndIf

    RestArea(aZZAArea)

Return


User Function KLLA105V()

    Local cProd := M->ZZA_PRODUT
    Local nPrazent := 0

    dbselectarea("SB1")
    dbsetorder(1)
    dbseek(xFilial('SB1') + cProd)
    nPrazent := SB1->B1_PE

    // ATENÇÃO: Se alterar essa regra, também deverá alterar na função 105FilOP() que está aqui nesse fonte.
    M->ZZA_DATPRV := ddatabase + nPrazent

Return( M->ZZA_DATPRV )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ 105FilOP ³ Autor ³ Jorge Alberto-Solutio ³ Data ³ 22/01/19 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Filtras as OP's para que possa incluir registros na tela   ³±±
±±³          ³ de Solicitacao Manual. 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLL                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function 105FilOP()

    Local oDlg, oLBox, oBtnConf, oBtnCanc
    Local cQuery := ""
    Local cNumOP := ""
    Local cSeqenOP := ""
    Local cAliOP := GetNextAlias()
    Local bConfirmar := {|| oDlg:End(), nOpc := oLBox:nAt }
    Local nOpc := 0
    Local nComp := 0
    Local aOP := {}
    Local aCompOP := {}
    Local aFiltro := {}
    Local aTamQTDE := TamSX3( "D4_QUANT" )

    // Monta uma tela para que o usuário possa informar os dados do Filtro da OP
    If !ParamBox( {	{ 1,"Da OP", Space(06),"","","","",40,.F. },;
            { 1,"Até OP", Space(06),"","","","",40,.F. },;
            { 1,"Da Emissão:", CtoD(""),"","","","",50,.F. },;
            { 1,"Até Emissão:", CtoD(""),"","","","",50,.F. };
            }, "Filtrar OP", @aFiltro, ,,,,,,"105FilOP", .T., .T. )

        Return
    EndIf

    cQuery := "SELECT SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SC2.C2_EMISSAO, SD4.D4_COD, SC2.C2_PRODUTO, SB1.B1_DESC, SD4.D4_LOCAL, SD4.D4_QUANT, SB1.B1_PE "
    cQuery += "     , SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD AS OP_COMPLETA"
    cQuery += "  FROM " + RetSqlName("SD4") + " SD4 "
    cQuery += " INNER JOIN " + RetSqlName("SC2") + " SC2 ON ( SD4.D4_FILIAL = SC2.C2_FILIAL AND SD4.D4_OP = SC2.C2_NUM || SC2.C2_ITEM || SC2.C2_SEQUEN || SC2.C2_ITEMGRD AND SC2.C2_TPOP = 'F' AND SC2.D_E_L_E_T_ = ' ' ) "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON ( SC2.C2_PRODUTO = SB1.B1_COD AND SB1.D_E_L_E_T_ = ' ' ) "
    // Jorge Alberto - Solutio - 05/02/2019 - Incluido o campo B1_KANBAN para desconsiderar o Componente na geração da Solicitação.
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1_SD4 ON (SD4.D4_COD = SB1_SD4.B1_COD AND SB1_SD4.B1_KANBAN <> '1' AND SB1_SD4.D_E_L_E_T_ = ' ' ) "
    cQuery += " WHERE SD4.D_E_L_E_T_ = ' ' "
    cQuery += "   AND SD4.D4_FILIAL = '" + xFilial("SD4") + "' "
    cQuery += "   AND SD4.D4_QUANT > 0 "
    cQuery += "   AND SC2.C2_DATRF = '        ' "

    If Len( aFiltro ) > 0

        If !Empty( aFiltro[1] ) .And. !Empty( aFiltro[2] )
            cQuery += "AND SC2.C2_NUM BETWEEN '" + aFiltro[1] + "' AND '" + aFiltro[2] + "' "
        ElseIf !Empty( aFiltro[1] ) .And. Empty( aFiltro[2] )
            cQuery += "AND SC2.C2_NUM >= '" + aFiltro[1] + "' "
        ElseIf Empty( aFiltro[1] ) .And. !Empty( aFiltro[2] )
            cQuery += "AND SC2.C2_NUM <= '" + aFiltro[2] + "' "
        EndIf

        If !Empty( aFiltro[3] ) .And. !Empty( aFiltro[4] )
            cQuery += "AND SC2.C2_EMISSAO BETWEEN '" + DtoS( aFiltro[3] ) + "' AND '" + DtoS( aFiltro[4] ) + "' "
        ElseIf !Empty( aFiltro[3] ) .And. Empty( aFiltro[4] )
            cQuery += "AND SC2.C2_EMISSAO >= '" + DtoS( aFiltro[3] ) + "' "
        ElseIf Empty( aFiltro[3] ) .And. !Empty( aFiltro[4] )
            cQuery += "AND SC2.C2_EMISSAO <= '" + DtoS( aFiltro[4] ) + "' "
        EndIf
    EndIf

    cQuery += "   AND SUBSTR( SD4.D4_COD,1,3 ) <> 'MOD' "
    // OP não pode existir na tabela de Solicitação Manual de Ressuprimento ( ZZA ).
    cQuery += "   AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD NOT IN ( SELECT ZZA_OPREFE FROM " + RetSqlName("ZZA") + " WHERE ZZA_FILIAL = '"+xFilial("ZZA")+"' AND ZZA_OPREFE <> '' AND D_E_L_E_T_ = ' ' ) "
    // OP não pode ter tido Apontamento ( SH6 ).
    cQuery += "   AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD NOT IN ( SELECT H6_OP FROM " + RetSqlName("SH6") + " WHERE H6_FILIAL   = '"+xFilial("SH6")+"' AND D_E_L_E_T_  = ' ' ) "
    // OP não pode ter tido Movimentação Interna ( SD3 ).
    cQuery += "   AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD NOT IN ( SELECT D3_OP FROM " + RetSqlName("SD3") + " WHERE D3_FILIAL   = '"+xFilial("SD3")+"' AND D3_ESTORNO <> 'S' AND D_E_L_E_T_  = ' ' ) "
    cQuery += "ORDER BY SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN, SD4.D4_COD "

    cQuery := ChangeQuery(cQuery)
    //MemoWrit( "c:\temp\KLLA105_FiltraOP.sql ", cQuery )

    DbUseArea(.T.,"TOPCONECT",TcGenQry(,,cQuery),cAliOP,.F.,.F.)
    TCSetField( cAliOP, "C2_EMISSAO", "D" )
    TcSetField( cAliOP, "D4_QUANT"  , "N", aTamQTDE[1], aTamQTDE[2] )

    While (cAliOP)->( !EOF() )

        AADD( aCompOP, { (cAliOP)->C2_NUM,;
            (cAliOP)->C2_SEQUEN,;
            (cAliOP)->C2_EMISSAO,;
            AllTrim( (cAliOP)->D4_COD ),;
            "",;
            (cAliOP)->D4_LOCAL,;
            (cAliOP)->D4_QUANT,;
            (cAliOP)->B1_PE,;
            (cAliOP)->OP_COMPLETA;
            } )

        // Carrego aqui as OP's que serão mostradas para o usuário
        If aScan( aOP, { |x| x[POS_NUM_OP] + x[POS_SEQUEN_OP] == (cAliOP)->C2_NUM + (cAliOP)->C2_SEQUEN } ) <= 0
            AADD( aOP, { (cAliOP)->C2_NUM,;
                (cAliOP)->C2_SEQUEN,;
                (cAliOP)->C2_EMISSAO,;
                AllTrim( (cAliOP)->C2_PRODUTO ),;
                AllTrim( (cAliOP)->B1_DESC );
                } )
        EndIf

        (cAliOP)->( DbSkip() )
    EndDo
    (cAliOP)->( DbCloseArea() )

    If Len( aOP ) <= 0
        MsgInfo( "Não foram localizadas OP's para seleção." )
    Else

        // Monta a tela para seleção dos Fornecedores
        oDlg := MSDialog():New( 092,232,429,1235, "Selecione uma OP para gerar a solicitação de TODOS os seus componentes." ,,,,,,,,,.T.,,,)
        oLBox := TWBrowse():New( 004, 004, 484, 120,,,,oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
        oLBox:aHeaders := { 'Número OP', 'Sequen. OP', 'Emissão OP', 'Produto', 'Descrição' }
        oLBox:SetArray(aOP)
        oLBox:nAt := 1
        oLBox:bLine := {||{ aOP[oLBox:nAt,POS_NUM_OP],;
            aOP[oLBox:nAt,POS_SEQUEN_OP],;
            DtoC( aOP[oLBox:nAt,POS_EMISSAO_OP] ),;
            aOP[oLBox:nAt,POS_COD_PROD],;
            aOP[oLBox:nAt,POS_DESC_PROD] } }
        oLBox:bLDblClick := bConfirmar
        oLBox:Refresh()
        oBtnConf := TButton():New( 136, 024, "Confirma",oDlg, bConfirmar,40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
        oBtnCanc := TButton():New( 136, 092, "Cancela" ,oDlg,{|| oDlg:End(), nOpc := 0 },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
        oDlg:Activate( {||.T.} , , ,.T., , , )

        If nOpc > 0

            // Aqui pego o número da OP e Sequencia selecinada
            cNumOP   := aOP[ nOpc, POS_NUM_OP ]
            cSeqenOP := aOP[ nOpc, POS_SEQUEN_OP ]

            // Só irá fazer a inclusão da Solicitação se o usuário confirmar.
            If MsgNoYes( "Deseja incluir a Solicitação Manual dos componentes da OP " + cNumOP + " e sequencia " + cSeqenOP, "Confirmação" )

                Begin Transaction

                    DbSelectArea("ZZA")
                    DbSetOrder(1) // ZZA_FILIAL + ZZA_DOC
                    cDoc := GetSx8Num("ZZA","ZZA_DOC")

                    While ZZA->( DbSeek( xFilial( "ZZA" ) + cDoc ) )
                        ConfirmSX8()
                        cDoc := GetSx8Num( "ZZA", "ZZA_DOC" )
                    EndDo
                    ConfirmSX8()

                    // ATENÇÃO: Aqui eu faço um LOOP nos COMPONENTES da OP selecionada !!
                    For nComp := 1 To Len( aCompOP )

                        If aCompOP[ nComp, POS_NUM_OP ] + aCompOP[ nComp, POS_SEQUEN_OP ] == cNumOP + cSeqenOP

                            // Incluir registro na ZZA
                            RecLock("ZZA", .T. )
                            ZZA->ZZA_FILIAL	:= xFilial("ZZA")
                            ZZA->ZZA_DATA	:= Date()
                            ZZA->ZZA_DOC	:= cDoc
                            ZZA->ZZA_PRODUT	:= aCompOP[ nComp, POS_COD_PROD ]
                            ZZA->ZZA_LOCAL	:= aCompOP[ nComp, POS_LOCAL ]
                            ZZA->ZZA_QUANT	:= aCompOP[ nComp, POS_QUANT ]
                            // ATENÇÃO: Essa é a mesma regra existente na função KLLA105V() existente aqui nesse fonte
                            ZZA->ZZA_DATPRV	:= ddatabase + aCompOP[ nComp, POS_B1PE ]
                            ZZA->ZZA_STATUS	:= "A"
                            ZZA->ZZA_USUARI	:= AllTrim(SubStr(cUsuario,7,15))
                            ZZA->ZZA_DATNES	:= Date()
                            ZZA->ZZA_OPREFE	:= aCompOP[ nComp, POS_OP_COMPLETA ]
                            MsUnLock()

                        EndIf
                    Next
                End Transaction
                ZZA->( DbGoBottom() )

                MsgInfo( "Incluída a Solicitação número " + cDoc )
            EndIf // If MsgNoYes( "Deseja incluir a Solicitação Manual dos componentes da OP " + cNumOP, "Confirmação" )

        EndIf // If nOpc > 0

    EndIf

Return
