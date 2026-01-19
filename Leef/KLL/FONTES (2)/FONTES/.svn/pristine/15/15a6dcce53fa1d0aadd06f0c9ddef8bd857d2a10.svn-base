#INCLUDE "TOTVS.ch"
#INCLUDE "TOPCONN.ch"
#INCLUDE "MSEXCEL.ch"

/*/{Protheus.doc} KLLC010
Tela para acompanhamento de Carga dos Recursos.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
User Function KLLC010()

    Local oSize
    Local oDlg
    Local cRecurso  := Space(6)
    Local cCodUsr   := RetCodUsr()
    Local aParamBox := {}
    Local aRet      := {}

    Private lTopConn  := IIf(Type("__lTopConn") == "L", __lTopConn, IfDefTopCTB())
    Private nPrecisao := GETMV("MV_PRECISA")
    Private nTamDia   := 1440/(60/nPrecisao)
    Private cTitulo   :=  "Acompanhamento de Carga dos Recursos de " + cValToChar( Year( dDataBase ) )
    Private aDados    := {}
    Private aRecPrint := {}
    
    oSize := FwDefSize():New( .F. )
    oSize:aMargins := { 3, 3, 3, 3 }
	oSize:AddObject( "PRINCIPAL", 100, 80, .T., .T. )
	oSize:AddObject( "OPCOES", 100, 10, .T., .T. )
    oSize:lProp := .T.
	oSize:Process()
    
    oDlg := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4], cTitulo,,,,nOr(WS_VISIBLE,WS_POPUP),,,,,.T.)
    
    TButton():New(  oSize:GetDimension("OPCOES","LININI"),;
                    oSize:GetDimension("OPCOES","COLINI"),;
                    "Sair",oDlg,{|| oDlg:End() },;
                    035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  oSize:GetDimension("OPCOES","LININI"),;
                    oSize:GetDimension("OPCOES","COLINI") + 75,;
                    "Relatório",oDlg,{|u| Relatorio() },;
                    035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  oSize:GetDimension("OPCOES","LININI"),;
                    oSize:GetDimension("OPCOES","COLINI") + 150,;
                    "Exp. Excel",oDlg,{|u| ExpExcel() },;
                    035,012,,,,.T.,,"",,,,.F. )

    aAdd(aParamBox,{1,"Recurso", cRecurso ,"","ExistCPO('SH1')","SH1","",50,.T.})

    If !ParamBox( aParamBox, "Filtro", @aRet,,,,,,,"KLLC010"+cCodUsr,.T.,.T. )
        Return
    EndIf

    cRecurso  := aRet[1]

    MsgRun( "Consultando os Recursos...  Aguarde...", cTitulo, {|| CarregaDados(@oDlg,oSize,cRecurso)} )

    If Len( aDados ) > 0
        oDlg:Activate()
    Endif

Return



/*/{Protheus.doc} CarregaDados
Função responsável por executar a consulta e carregar no array
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function CarregaDados(oDlg,oSize,cRecurso)

    Local cDebugRecurso :=  "110.04"
    Local cQuery    := ""
    Local cAlias    := ""
    Local cLin      := ""
    Local cHora     := ""
    Local cAnoAtual := cValToChar( Year( dDataBase ) )
    Local nMes      := 0
    Local nMesTot   := 0
    Local nPos      := 0
    Local nPosTot   := 0
    Local nLin      := 0
    Local nCol      := 0
    Local nQtdCol   := 0
    Local nColRec   := 0
    Local nCRecPlan := 0
    Local nCRecReal := 0
    Local nCRecDif  := 0
    Local aRecursos := {}
    Local aHeader   := {}
    Local oFont     := TFont():New('Courier new',,-14)
    Local oListBox

    dbSelectArea("SH7")
    DbSetOrder(1)

    cQuery := "SELECT G2_RECURSO, C2_DATPRI, C2_DATPRF, C2_NUM||C2_ITEM||C2_SEQUEN AS OP, C2_PRODUTO, B1_DESC, C2_ROTEIRO, H1_CALEND, G2_OPERAC "
    cQuery +=      ", G2_DESCRI AS DESCOPER, C2_QUANT, SG2.G2_SETUP, G2_TPOPER, G2_TEMPAD, G2_LOTEPAD "
    cQuery += "FROM " + RetSqlName("SC2") + " SC2 "
    cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 ON ( SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND SC2.C2_PRODUTO = SB1.B1_COD AND SB1.D_E_L_E_T_ = ' ' ) "
    cQuery += "INNER JOIN " + RetSqlName("SG2") + " SG2 ON ( SC2.C2_FILIAL = SG2.G2_FILIAL AND SC2.C2_ROTEIRO = SG2.G2_CODIGO AND SC2.C2_PRODUTO = SG2.G2_PRODUTO AND SG2.G2_RECURSO LIKE '" + AllTrim(cRecurso) + "%' AND SG2.G2_ATIVADO <> '2' AND SG2.D_E_L_E_T_ = ' ' ) "
    cQuery += "INNER JOIN " + RetSqlName("SH1") + " SH1 ON ( SC2.C2_FILIAL = SH1.H1_FILIAL AND SG2.G2_RECURSO = SH1.H1_CODIGO AND SH1.D_E_L_E_T_ = ' ' ) "
    cQuery += "WHERE SC2.D_E_L_E_T_ = ' ' "
    cQuery += "AND SC2.C2_FILIAL = '" + xFilial("SC2") + "' "
    // Jorge Alberto - Solutio - 13/07/2021 - Alteração para mostrar todas as OP's conforme solicitado no treinamento de 10/07/2021.
    //cQuery += "AND SC2.C2_DATPRI BETWEEN '" + DtoS( dDataBase ) + "' AND '" + cAnoAtual + "1231' "
    cQuery += "AND SC2.C2_DATPRI BETWEEN '" + cAnoAtual + "0101' AND '" + cAnoAtual + "1231' "
    // Deve mostrar OP firme ou prevista
    //cQuery += "AND SC2.C2_TPOP = 'F' "
    cQuery += "AND SC2.C2_DATRF = ' ' "
    cQuery += "ORDER BY G2_RECURSO, C2_DATPRI "
    
    //MemoWrit( "c:\temp\KLLC010.sql", cQuery )
    cAlias := GetNextAlias()
    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAlias,.F.,.T. )
    TcSetField((cAlias), "C2_DATPRI" , "D",  8, 0)
    TcSetField((cAlias), "C2_DATPRF" , "D",  8, 0)
    TcSetField((cAlias), "C2_QUANT"  , "N", 12, 2)
    TcSetField((cAlias), "G2_SETUP"  , "N",  5, 2)
    TcSetField((cAlias), "G2_TEMPAD" , "N",  5, 2)
    TcSetField((cAlias), "G2_LOTEPAD", "N",  6, 0)

    (cAlias)->( DbGoTop() )
    While (cAlias)->( !EOF() )

        // ####################################
        // Adiciona as Horas Planejadas
        // ####################################
        nPos := AddRecurso( (cAlias)->G2_RECURSO )
        nMes := AddMes( nPos, (cAlias)->C2_DATPRI )

        // ####################################
        // Soma o TOTAL das Horas Planejadas
        // ####################################
        nPosTot := AddRecurso( "TOTAL" )
        nMesTot := AddMes( nPosTot, (cAlias)->C2_DATPRI )

        If AllTrim((cAlias)->G2_RECURSO) == cDebugRecurso // 19/04/2021
            cHora := cHora
        Endif

        // ####################################
        // Adiciona as Horas de Carga
        // ####################################
        cHora := AjustaHora(  CalcDuracao( (cAlias)->G2_TPOPER, (cAlias)->C2_QUANT, (cAlias)->G2_TEMPAD, (cAlias)->G2_LOTEPAD, (cAlias)->H1_CALEND, (cAlias)->C2_DATPRI, (cAlias)->G2_SETUP ) )
        
        If Val( cHora ) > 0
            // Atualiza a quantidade de horas de Carga
            aDados[nPos   ,2,nMes   ,4] := SomaHoras( aDados[nPos   ,2,nMes   ,4], cHora )
            aDados[nPosTot,2,nMesTot,4] := SomaHoras( aDados[nPosTot,2,nMesTot,4], cHora )
        Endif

        (cAlias)->( dbSkip() )
    EndDo
    (cAlias)->( DbCloseArea() )

    If Len( aDados ) <= 0
        MsgInfo( "Não existem registros para o Recurso informado" )
        Return
    Endif
    
    // Loop nos Recursos para completar os Meses que não tiveram nenhuma OP    
    For nPos := 1 To Len( aDados )
        // For nMes := Month( dDataBase ) To 12
        For nMes := 1 To 12
            AddMes( nPos, CtoD( '01/' + cValToChar( nMes ) + '/' +  cAnoAtual ) )
        Next
    Next

    // Planejado: Total de horas multiplicado pelos dias uteis faltante em cada mês ( função padrão A680TimeCale() faz isso ).
    For nPos := 1 To Len( aDados )
        // For nMes := Month( dDataBase ) To 12
        For nMes := 1 To 12
            
            // Busca a posição do mês dentro do array, pois o array poderá ter menos do que 12 posições
            nMesProc := aScan( aDados[nPos,2], {|x| x[1] = nMes } )

            If( AllTrim(aDados[ nPos, 1 ]) <> "TOTAL" .And. !Empty( aDados[ nPos, 1 ] ) )

                If nMes == Month( dDataBase ) // Mes atual, então pega somente o restante do mês
                    dDay := CtoD( cValToChar( Day( dDataBase ) ) + '/' + cValToChar( nMes ) + '/' +  cAnoAtual )
                Else// Demais meses pega o período cheio
                    dDay := Lastday( CtoD( '01/' + cValToChar( nMes ) + '/' +  cAnoAtual ), 1/*Primeiro dia útil*/ )
                Endif

                dLastDay  := Lastday( CtoD( '01/' + cValToChar( nMes ) + '/' +  cAnoAtual ), 2/*Último dia útil*/ )
                
                cHora := AjustaHora( MyTimeCale( dDay, "00:00", dLastDay, "24:00", aDados[ nPos, 1 ] /*Recurso*/ ) )
                aDados[nPos,2,nMesProc,3] := SomaHoras( aDados[nPos,2,nMesProc,3], cHora )


                // ####################################
                // Soma o TOTAL das Horas Planejadas
                // ####################################
                nPosTot := AddRecurso( "TOTAL" )
                nMesTot := AddMes( nPosTot, dLastDay )
                aDados[nPosTot,2,nMesTot,3] := SomaHoras( aDados[nPosTot,2,nMesTot,3], cHora )
            EndIf
        Next
    Next

    // Ordenar por Recurso
    aSort( aDados,,, {|x,y| x[1] < y[1] } )

    // Ordenar o array pelos Meses( número do mes )
    For nPos := 1 To Len( aDados )
        aSort( aDados[nPos,2],,, {|x,y| x[1] < y[1] } )
    Next
    
    nColRec := 0
    nCRecPlan := 2
    nCRecReal := 3
    nCRecDif  := 4

    // A quantidade de Linhas do aCols, serão as Colunas da tela, sendo que para cada Recurso serão 3 colunas: Planejado, Carga e Diferença.
    nQtdCol := (Len( aDados ) * 3) + 1 // A primeira Coluna são os Meses
    aRecursos := {}
    AADD( aRecursos, Array( nQtdCol ) ) // Linha do código dos Recursos... 110.01  110.02  110.03  ...
    AADD( aRecursos, Array( nQtdCol ) ) // Linha dos títulos... Planejado, Carga, Diferença

    // vou criar as linhas dos Meses
    // For nLin := Month( dDataBase ) To 12
    For nLin := 1 To 12
        AADD( aRecursos, Array( nQtdCol ) )
        // Preenche o Mes
        aRecursos[ Len(aRecursos), 1 ] := MesExtenso( nLin )
    Next

    // #####################################################
    // Qquantidade de Colunas são tem uma Limitação
    // pois dependerá da quantidade de Recursos ( aDados ).
    // #####################################################

    nColRec += 1
    aRecursos[ 1, nColRec ] := "Meses de " + cAnoAtual
    aRecursos[ 2, nColRec ] := ""

    // Vai lendo as Linhas do aDados para carregar o array aRecursos
    For nLin := 1 To Len( aDados )

        nColRec += 1
        aRecursos[ 1, nColRec ] := IIF(aDados[ nLin, 1 ] == "TOTAL", cRecurso, "Recurso")
        aRecursos[ 2, nColRec ] := "Planejado"
        
        nColRec += 1
        aRecursos[ 1, nColRec ] := aDados[ nLin, 1 ] // Código do Recurso
        aRecursos[ 2, nColRec ] := "Carga"
        
        nColRec += 1
        // aRecursos[ 1, nColRec ] := IIF(aDados[ nLin, 1 ] == "TOTAL", "", Left( Posicione("SH1",1,xFilial("SH1")+aDados[ nLin, 1 ],"H1_DESCRI"), 13 ) )
        aRecursos[ 1, nColRec ] := IIF(aDados[ nLin, 1 ] == "TOTAL", "", AllTrim( Posicione("SH1",1,xFilial("SH1")+aDados[ nLin, 1 ],"H1_DESCRI") ) )
        aRecursos[ 2, nColRec ] := "Diferença"

        For nMes := 1 To Len( aDados[ nLin, 2 ] )

            nPlan := aDados[ nLin, 2, nMes, 3 ]
            nReal := aDados[ nLin, 2, nMes, 4 ]
            nDif  := SubHoras( nPlan, nReal )
        
            // Finalmente carrego as Linhas dos Recursos !!
            aRecursos[ nMes + 2, nCRecPlan ] := IIF( nPlan <> 0, AjustaHora(nPlan), "00:00" )
            aRecursos[ nMes + 2, nCRecReal ] := IIF( nReal <> 0, AjustaHora(nReal), "00:00" )
            aRecursos[ nMes + 2, nCRecDif  ] := IIF( nDif  <> 0, AjustaHora(nDif) , "00:00" )
        Next
        
        nCRecPlan += 3
        nCRecReal += 3
        nCRecDif  += 3

    Next

    cLin := ""
    aHeader := {}
    For nCol := 1 To Len( aRecursos[1] )
        AADD( aHeader, aRecursos[1,nCol] )
        cLin += "aRecursos[oListBox:nAt," + cValToChar( nCol ) + "],"
    Next

    // Copio aqui o array pois precisaremos do Código e a Descrição dos recursos
    aRecPrint := aClone( aRecursos )

    // Retira a primeira linha com o Código e a Descrição dos recursos pois isso estará no cabeçalho das colunas
    aDel( aRecursos, 1 )
    aSize( aRecursos, Len(aRecursos)-1 )

    cLin :=  "{||{" + Left( cLin, Len(cLin)-1) + "}}"

    @ oSize:GetDimension("PRINCIPAL","LININI"), oSize:GetDimension("PRINCIPAL","COLINI") LISTBOX oListBox ;
    Fields HEADER aHeader ;
    SIZE oSize:GetDimension("PRINCIPAL","XSIZE"), oSize:GetDimension("PRINCIPAL","YSIZE") FONT oFont OF oDlg PIXEL

    oListBox:setArray( aRecursos )
    oListBox:aHeaders := aClone( aHeader )
    oListBox:bLine := &cLin
    oListBox:nFreeze := 1
    oListBox:nAt := 1
    oListBox:SetFocus()

Return


/*/{Protheus.doc} AjustaHora
Ajustar a hora para que fique como Caracter com 4 números separados por :
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 27/04/2021
@param cHora, character, Hora em formato caracter
@return character, Hora em formato caracter
/*/
Static Function AjustaHora( cHora )
    
    Local cRet    := ""
    Local nSep    := At( '.', cValToChar(cHora) )
    Local nTmHora := 2

    If nSep > 0
        cRet := Alltrim( Transform( cHora, "@E 999999.99" ) )

        //Se o tamanho da hora for menor que 5, adiciona zeros a esquerda
        If Len(cRet) < 5
            cRet := Replicate('0', 5-Len(cRet)) + cRet
        EndIf
        cRet := StrTran(cRet, ',', ':')
    Else
        nSep    := At( ':', cValToChar(cHora) )
        nTmHora := Max( nTmHora, Len(cValToChar(cHora)) )

        If nSep  > 0
            cRet := PadL( AllTrim(SubStr( cHora, 1, nSep-1)), nTmHora, '0' ) + ":" + PadL( AllTrim(SubStr( cHora, nSep+1, 2)), 2, '0' )
        Else
            cRet := PadL( cValToChar( cHora ), nTmHora, '0' ) + ':00'
        EndIf
    EndIf

Return( cRet )


/*/{Protheus.doc} MyTimeCale
Retorna calendario do recurso na data especificada.
Copiado da função padrão A680TimeCale() do MATA680.prx
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 08/09/2021
@param dDataIni, date, Data inicial 
@param cHoraIni, character, Hora inicial
@param dDataFim, date, Data final
@param cHoraFim, character, Hora final
@param cRecurso, character, Recurso
@return numeric, Horas
/*/
Static Function MyTimeCale(dDataIni, cHoraIni, dDataFim, cHoraFim, cRecurso)

    Local nDuracao := 0
    Local dDataFor

    For dDataFor := dDataIni to dDatafim
        cCalend  := ASHICalen(cRecurso, dDataFor, .T.,.F.)
        nDuracao += MyHrsItvl(dDataFor,If(dDataFor == dDataIni, cHoraIni, "00:00"),dDataFor,If(dDataFor == dDataFim, cHoraFim, "24:00"),cCalend,"",cRecurso,.T./*lPCP*/)
    Next

Return(nDuracao)



/*/{Protheus.doc} MyHrsItvl
Retorna o numero de horas uteis em um determinado intervalo.
Copiado da função padrão PmsHrsItvl() em PMSXFUN.prx
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 08/09/2021
@param dDataIni, date, Data inicial
@param cHoraIni, character, Hora inicial
@param dDataFim, date, Data final
@param cHoraFim, character, Hora final
@param cCalend, character, Calendário
@param cProjeto, character, Projeto
@param cRecurso, character, Recurso
@param lPcP, logical, .T. se eh PCP
@param lAponta, logical, .T. se aponta
@param aTrbs, array, Trabalho
@return numeric, Horas
/*/
Static Function MyHrsItvl(dDataIni,cHoraIni,dDataFim,cHoraFim,cCalend,cProjeto,cRecurso,lPcP,lAponta,aTrbs)

    Local cAloc
    Local nTamanho
    Local nDuracao	    := 0
    Local nMinBit		:= 0
    Local aArea		    := {}
    Local nx			:= 0
    Local cAliasAFY 	:= ""
    Local cQuery		:= ""
    Local cFilAFY 	    := ""

    DEFAULT cProjeto	:= ""
    DEFAULT cRecurso	:= ""
    DEFAULT lPcp		:= .F.
    DEFAULT lAponta	    := .F.

    aArea := GetArea()
        
    cFilAFY := ""
    nMinBit	:= 60 / nPrecisao //SuperGetMV("MV_PRECISA")
    cFilAFY := xFilial("AFY")

    cAliasAFY := GetNextAlias()
    cQuery := " SELECT AFY_FILIAL, AFY_RECURS, AFY_PROJET, AFY_DATA, AFY_DATAF, AFY_ALOC, R_E_C_N_O_ "
    cQuery += " FROM "+RetSqlName("AFY")+" "
    cQuery += " WHERE ( AFY_PROJET = '' OR AFY_PROJET = '"+cProjeto+"' ) "
    cQuery += " AND ( AFY_RECURS = '' OR AFY_RECURS = '"+cRecurso+"' ) "
    cQuery += " AND ( "
    cQuery += "		( AFY_DATA <= '"+Dtos(dDataIni)+"' AND AFY_DATAF >= '"+Dtos(dDataIni)+"'  ) "
    cQuery += " 	OR ( AFY_DATA <= '"+Dtos(dDataFim)+"' AND AFY_DATAF >= '"+Dtos(dDataFim)+"'  ) "
    cQuery += " 	OR ( AFY_DATA BETWEEN '"+Dtos(dDataIni)+"' AND '"+Dtos(dDataFim)+"' ) "
    cQuery += " 	OR ( AFY_DATAF BETWEEN '"+Dtos(dDataIni)+"' AND '"+Dtos(dDataFim)+"' ) "
    cQuery += " ) "
    cQuery += " AND D_E_L_E_T_ != '*' "

    cQuery := ChangeQuery(cQuery)

    dbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery), cAliasAFY, .T., .T.)

    TcSetField(cAliasAFY,"AFY_DATA","D",8,0)
    TcSetField(cAliasAFY,"AFY_DATAF","D",8,0)

    dbSelectArea("SH7")
    If MsSeek(xFilial("SH7")+cCalend)
        cAloc    := Upper(SH7->H7_ALOC)
        nTamanho := Len(cAloc) / 7
    Else
        Aviso("Inconsistencia na base de dados", "O Calendario Cod. "+cCalend+" nao existe no cadastro de calendarios !",{"Fechar"},2)
        cAloc	:= ""
        nTamanho:= 0
    EndIf
    Do Case
        Case dDataIni==dDataFim
            nDuracao += MyHrUtil(dDataIni,"00"+cHoraIni,"00"+cHoraFim,cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
        Case dDataFim-dDataIni < 14
            nDuracao += MyHrUtil(dDataIni,"00"+cHoraIni,"0024:00",cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
            dDataIni++
            While dDataIni <= dDataFim
                If dDataIni==dDataFim
                    nDuracao += MyHrUtil(dDataIni,"0000:00","00"+cHoraFim,cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
                Else
                    nDuracao += MyHrUtil(dDataIni,"0000:00","0024:00",cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
                EndIf
                dDataIni++
            End
        OtherWise
            nDuracao += MyHrUtil(dDataIni,"00"+cHoraIni,"0024:00",cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
            dDataIni++
            (cAliasAFY)->(dbGotop())
            For nx := 1 to ((dDataFim-dDataIni-1)/7)
                lSeek := .F.
                dbSelectArea(cAliasAFY)

                Do While !lSeek .And. !(cAliasAFY)->(Eof()) .And. (cAliasAFY)->AFY_FILIAL==cFilAFY .And. (cAliasAFY)->AFY_DATA<=dDataIni+7
                    If dDataIni<=(cAliasAFY)->AFY_DATAF
                        If (Empty((cAliasAFY)->AFY_PROJET) .Or. ((cAliasAFY)->AFY_PROJET == cProjeto)) .And. ;
                            (Empty((cAliasAFY)->AFY_RECURS) .Or. ((cAliasAFY)->AFY_RECURS == cRecurso))
                            lSeek := .T.
                            Exit
                        EndIf
                    EndIf
                    (cAliasAFY)->(dbSkip())
                EndDo

                If lSeek
                    dAuxData := dDataIni+6
                    While dDataIni < dAuxData
                        nDuracao += MyHrUtil(dDataIni,"0000:00","0024:00",cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
                        dDataIni++
                    EndDo
                Else
                    nDuracao += ((Len(StrTran(Substr(cAloc,1,Len(cAloc))," ","")))*nMinBit)/60
                    dDataIni += 7
                EndIf
            Next nX

            While dDataIni <= dDataFim
                If dDataIni==dDataFim
                    nDuracao += MyHrUtil(dDataIni,"0000:00","00"+cHoraFim,cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
                Else
                    nDuracao += MyHrUtil(dDataIni,"0000:00","0024:00",cCalend,,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY)
                EndIf
                dDataIni++
            EndDo
    EndCase

    If Select(cAliasAFY)>0
        (cAliasAFY)->(dbCloseArea())
    Endif

    RestArea(aArea)

Return If(lPcp,nDuracao,NoRound(nDuracao,2))



/*/{Protheus.doc} MyHrUtil
Retorna o numero de horas uteis em uma determinada Data.
Copiado da função padrão PmsHrUtil() em PMSXFUN.prx
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 08/09/2021
@param dData, date, Data inicial
@param cHoraIni, character, Hora inicial
@param cHoraFim, character, Hora final
@param cCalend, character, Calendário
@param aForaDeUso, array, Fora de uso
@param cProjeto, character, Projeto
@param cRecurso, character, Recurso
@param lPcp, logical, .T. eh PCP
@param cAloc, character, Horas alocadas
@param nTamanho, numeric, Tamanho
@param lAponta, logical, .T. se aponta
@param cAliasAFY, character, Alias da AFY
@param lFirstDay, logical, FirstDay
@param lLastDay, logical, LastDay
@param aTrbs, array, Trabalho
@return variant, Horas
/*/
Static Function MyHrUtil(dData,cHoraIni,cHoraFim,cCalend,aForaDeUso,cProjeto,cRecurso,lPcp,cAloc,nTamanho,lAponta,cAliasAFY,lFirstDay,lLastDay, aTrbs)

    Local nHoras		:= 0
    Local nRet			:= 0
    Local aArea		    := GetArea()
    Local nDayWeek	    := DOW(dData)
    Local nMinBit		:= 0
    Local nBitIni		:= 0
    Local nBitFim		:= 0
    Local aExcRec		:= {}
    Local nPrioridade	:= 0
    Local bGoToAFY	    := {|| AFY->(dbGoTo((cAliasAFY)->(R_E_C_N_O_))) }
    Local lPmsHrsItv2	:= .F.
    Local cFilAFY		:= ""
    Local nPerc		    := 0
    Local nQntVz		:= 0
    Local nMin			:= 0
    Local cFilSH9		:= xFilial("SH9")

    DEFAULT lPcp		:= .F.
    DEFAULT lAponta	    := .F.
    DEFAULT cAliasAFY	:= "AFY"

    nMinBit		:= 60 / nPrecisao //SuperGetMV("MV_PRECISA")
    nBitIni		:= Round((Val(Substr(cHoraIni,3,2))*60+Val(Substr(cHoraIni,6,2)))/nMinBit,0)+1
    nBitFim		:= Round((Val(Substr(cHoraFim,3,2))*60+Val(Substr(cHoraFim,6,2)))/nMinBit,0)+1
    
    cFilAFY     := xFilial("AFY")
    nDayWeek    := If(nDayWeek==1,7,nDayWeek-1)
    lPmsHrsItv2 := Alltrim(cAliasAFY) != "AFY"

    
    If cAloc == Nil
        dbSelectArea("SH7")
        If MsSeek(xFilial("SH7")+cCalend)
            cAloc    := Upper(SH7->H7_ALOC)
            nTamanho := Len(cAloc) / 7
        Else
            Aviso("Inconsistencia na base de dados", "O Calendario Cod. "+cCalend+" nao existe no cadastro de calendarios !",{"Fechar"},2)
            cAloc	:= ""
            nTamanho:= 0
        EndIf
    EndIf
    cAloc := Substr(cAloc,(nTamanho*(nDayWeek-1))+1,nTamanho)
    If lPcp
        dbSelectArea("SH9")
        dbSetOrder(2)
        If MsSeek(cFilSH9 +"E"+ Dtos(dData))
            While SH9->(!Eof() .And. (H9_FILIAL+H9_TIPO == cFilSH9+"E") .And. (dData == H9_DTINI))
                // Quando o recurso e o CC NAO sao informados.
                If Empty(SH9->H9_RECURSO) .And. Empty(SH9->H9_CCUSTO)
                    cAloc 	:= SH9->H9_ALOC
                    aExcRec := {}
                    Exit
                // Quando o recurso e o CC sao informados, o mesmo tem prioridade
                ElseIf (SH9->H9_RECURSO == cRecurso) .And. !Empty(SH9->H9_CCUSTO)
                    cAloc 	:= SH9->H9_ALOC
                    aExcRec := {}
                    Exit
                // Quando so o recurso eh informado
                ElseIf (SH9->H9_RECURSO == cRecurso) .And. Empty(SH9->H9_CCUSTO)
                    Aadd(aExcRec,{"1",SH9->H9_ALOC})
                // Se o recurso nao for informado a prioridade eh o CCusto
                ElseIf Empty(SH9->H9_RECURSO) .AND. !Empty(SH9->H9_CCUSTO)
                    Aadd(aExcRec,{"2",SH9->H9_ALOC})
                EndIf
                SH9->(dbSkip())
            End
    
            If !Empty(aExcRec)
                aExcRec := ASort(aExcRec,,, { |x, y| x[1] < y[1] } )
                cAloc 	:= aExcRec[1,2]
            EndIf
        EndIf
    Else
        nPrioridade := 0
        dbSelectArea(cAliasAFY)
        If !lTopConn
            dbSetOrder(2)
            AFY->(dbSeek(cFilAFY))
        Endif
        While (cAliasAFY)->(!Eof())
            If ( (cAliasAFY)->AFY_FILIAL==cFilAFY )
                IF (dData >= (cAliasAFY)->AFY_DATA .AND. dData <= (cAliasAFY)->AFY_DATAF)
                    // ******** RECURSO E PROJETO PREENCHIDOS
                    // Calendario de excecao do recurso sobrepõe do projeto ou geral,isto é, projeto e recurso em brancos.
                    // Se a excecao de calendario ter informado recurso e projeto, assume este.
                    If (!Empty((cAliasAFY)->AFY_RECURS).AND.(cAliasAFY)->AFY_RECURS == cRecurso) .AND. (!Empty((cAliasAFY)->AFY_PROJET) .AND. (cAliasAFY)->AFY_PROJET == cProjeto)
                        If lPmsHrsItv2
                            eval(bGoToAFY)
                        Endif
                        nPrioridade := 4
                        cAloc := AFY->AFY_MALOC 
                        Exit
                    EndIf
                    // ******** RECURSO PREENCHIDO E PROJETO EM BRANCO
                    // Calendario de excecao do recurso sobrepõe do projeto ou geral,isto é, projeto e recurso em brancos.
                    // Se a excecao de calendario ter informado recurso e projeto em branco, assume este.
                    If (nPrioridade < 4) .AND. (!Empty((cAliasAFY)->AFY_RECURS).AND.(cAliasAFY)->AFY_RECURS == cRecurso) .AND. (Empty((cAliasAFY)->AFY_PROJET))
                        If lPmsHrsItv2
                            eval(bGoToAFY)
                        Endif
                        nPrioridade := 3
                        cAloc := AFY->AFY_MALOC 
                    EndIf
                    // ******** PROJETO PREENCHIDO E RECURSO EM BRANCO
                    // Calendario de excecao do projeto sobrepõe o geral, isto é projeto e recurso em brancos
                    // Se a excecao de calendario ter informado projeto e recurso em branco, assume este.
                    If (nPrioridade < 3) .AND. (!Empty((cAliasAFY)->AFY_PROJET) .AND. (cAliasAFY)->AFY_PROJET == cProjeto) .AND. Empty((cAliasAFY)->AFY_RECURS)
                        If lPmsHrsItv2
                            eval(bGoToAFY)
                        Endif
                        nPrioridade := 2
                        cAloc := AFY->AFY_MALOC 
                    EndIf
                    // ******** PROJETO E RECURSO EM BRANCOS
                    // Calendario de excecao do projeto sobrepõe o geral, isto é projeto e recurso em brancos
                    // Se a excecao de calendario ter projeto e recurso em brancos, assume este.
                    //
                    If (nPrioridade < 2) .AND. (Empty((cAliasAFY)->AFY_PROJET) .AND. Empty((cAliasAFY)->AFY_RECURS))
                        If lPmsHrsItv2
                            eval(bGoToAFY)
                        Endif
                        nPrioridade := 1
                        cAloc := AFY->AFY_MALOC 
                    EndIf

                EndIf
            EndIf
            (cAliasAFY)->(dbSkip())
        EndDo
    EndIf
    
    nHoras := ((Len(StrTran(Substr(cAloc,nBitIni,nBitFim-nBitIni)," ","")))*nMinBit)/60
    
    If( !Empty(nHoras) .And. nPrecisao == 60 )
    // If SuperGetMV("MV_PRECISA",.F.,4) == 60
        nPerc := Mod(nHoras,1)
        nQntVz := 1/nPerc
        nMin := (60/nQntVz)/100
        nHoras := Int(nHoras) + nMin
    EndIf
    
    nRet := IIF(lPcp,nHoras,NoRound(nHoras,2))
    
    (cAliasAFY)->(dbGotop())
    
    RestArea(aArea)
Return( nRet )
 

/*/{Protheus.doc} CalcDuracao
Calcula o tempo de duração 
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 16/04/2021
@param cTpOper, character, Tipo de operação
@param nQuant, numeric, Quantidade da OP
@param nTemPad, numeric, Tempo padrão da OP
@param nLotePad, numeric, Lote padrão da OP
@param cCalend, character, Código do Calendário da OP
@param dDataMov, date, Data da movimentação
@param nSetup, numeric, Tempo de Setup
@return numeric, Tempo de Duração
/*/
Static Function CalcDuracao( cTpOper, nQuant, nTemPad, nLotePad, cCalend, dDataMov, nSetup )

    Local nDurTot  := 0
    Local nHoraIni := 0
    Local nTmp     := 0
    Local nweek    := 0
    Local nInicio  := 1
    Local nDias    := 0
    Local aCalend  := {}


    If cTpOper $ " /1"

        nTmp := Round( nQuant * ( IIF( nTemPad == 0, 1, nTemPad) / IIF( nLotePad == 0, 1, nLotePad ) ),5 )

    ElseIf cTpOper $ "2/3"

        nTmp := IIF( nTemPad == 0 , 1 , nTemPad )

    ElseIf cTpOper == "4"
        
        nQtdAloc := nQuant % IIF(nLotePad == 0, 1, nLotePad)

        nQtdAloc := Int( nQuant ) + IIF(nQtdAloc > 0,IIF(nLotePad == 0, 1, nLotePad) - nQtdAloc, 0 )

        nTmp := Round(nQtdAloc * ( IIF( nTemPad == 0, 1, nTemPad) / IIF( nLotePad == 0, 1, nLotePad ) ),5)

    Endif

    If SH7->( DbSeek(xFilial("SH7") + cCalend ) )
        cCalend := SH7->H7_ALOC
    Endif

    nweek := DOW( dDataMov )
    nweek := nweek - 1 //O calendário do Protheus começa na segunda e a funçao DOW a semana começa no Domingo.

    For nDias := 1 to 7
        // carrego somente o dia da OP
        If  nweek == nDias
            AADD(aCalend,Substr(cCalend,nInicio,nTamDia)) //separa o calendário em dias da semana
            Exit
        Endif
        nInicio += nTamDia
    Next

    //hora inicial e final do calendário em número para cálculo.
    For nDias := 1 To Len(aCalend)
        If !Empty(aCalend[nDias])
            nHoraIni := ((60/nPrecisao)/60)*(AT("X",Upper(aCalend[nDias]))-1)
            nDurTot  := SomaHoras( nHoraIni, nSetup )
            nDurTot  := SomaHoras( nDurTot, nTmp )
        Endif
    Next

Return( nDurTot )



/*/{Protheus.doc} AddRecurso
Adiciona o Recurso no array aDados
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 13/04/2021
@param cRecurso, character, Código do Recurso
@return numeric, Posição do Recurso no array
/*/
Static Function AddRecurso( cRecurso )

    Local nPos := 0

    nPos := aScan( aDados, {|x| x[1] == cRecurso } )

    If nPos <= 0
        AADD( aDados, Array( 2 ) )
        nPos := Len( aDados )

        // Primeira posição é o código do Recurso, a Segunda posição será um sub-array com os Meses e as Horas
        //aDados['300', {}]
        aDados[nPos,1] := cRecurso
        aDados[nPos,2] := {}
    Endif

Return( nPos )



/*/{Protheus.doc} AddMes
Adiciona o Mês no array aDados
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 13/04/2021
@param nPos, numeric, Posição do recurso no array
@param dApont, date, Data da operação
@return numeric, Posição do Mês no array
/*/
Static Function AddMes( nPos, dApont )

    Local nPosMes := 0
    Local nMes := 0

    nMes := Month( dApont )

    nPosMes := aScan( aDados[nPos,2], {|x| x[1] == nMes } )

    If nPosMes <= 0
        AADD( aDados[nPos,2], Array( 4 ) )
        nPosMes := Len( aDados[nPos,2] )
        
        // Posições: Número do Mes, Nome/Descrição do Mes, Planejado, Carga
        aDados[nPos,2,nPosMes,1] := nMes
        aDados[nPos,2,nPosMes,2] := MesExtenso( nMes )
        aDados[nPos,2,nPosMes,3] := 0
        aDados[nPos,2,nPosMes,4] := 0
    Endif    

Return( nPosMes )



/*/{Protheus.doc} ExpExcel
Montar uma tela para que o usuário informe o Diretório onde o arquivo será salvo
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function ExpExcel()

    Local cDir := cGetFile(,"Selecione o Diretório...",1,"C:\Temp\",.F.,nOR( GETF_LOCALHARD, GETF_RETDIRECTORY),.F.)
    Local cArq := "KLLC010.xls"

    MsgRun( "Gerando e Abrindo arquivo excel...  Aguarde...", cTitulo, {|| GeraXLS( cDir + cArq ) } )
    
Return


/*/{Protheus.doc} GeraXLS
Gerar o arquivo XLS no diretório selecionado pelo usuário
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
@param cDirArq, character, Diretório informado pelo usuário para salvar o arquivo.
/*/
Static Function GeraXLS( cDirArq )

    Local oXls
    Local oExcel     := FWMSEXCEL():New()
    Local nLin       := 0
    Local nCol       := 0
    Local nAlign     := 0
    Local nFormat    := 0
    Local nLenHeader := 0
    Local cAba       := ""
    Local cTabela    := ""
    Local aLinha  := {}

    cAba := "Recursos "
    cTabela := "Acompamento de Cargas do " + cAba + " a partir de " + DtoC( dDataBase )
    oExcel:AddworkSheet( cAba )
    oExcel:AddTable( cAba, cTabela )

    For nLin := 1 To Len( aRecPrint )

        nLenHeader := Len( aRecPrint[ nLin ] )

        If nLin == 1
            For nCol := 1 To nLenHeader

                If nCol == 1
                    nAlign  := 1
                    nFormat := 1
                Else
                    nAlign  := 2
                    nFormat := 1
                EndIf

                // nAlign -> Alinhamento da coluna ( 1-Left,2-Center,3-Right )
                // nFormat -> Codigo de formatação ( 1-General,2-Number,3-Monetário,4-DateTime )
                oExcel:AddColumn( cAba, cTabela, aRecPrint[ nLin, nCol ], nAlign, nFormat )
            Next
        Else
            aLinha := {}
            aLinha := Array( nLenHeader )

            For nCol := 1 To nLenHeader
                aLinha[ nCol ] := aRecPrint[ nLin, nCol ]
            Next

            oExcel:AddRow( cAba, cTabela, aLinha )
        Endif
    Next
    
    oExcel:SetLineHeight( 20 ) // Tamanho das Linhas
    oExcel:SetLineVAlign( 2 ) // Alinhamento vertical das linhas será centralizado
    oExcel:Activate()
    oExcel:GetXMLFile( cDirArq )

    oXls := MsExcel():New()
    oXls:WorkBooks:Open( cDirArq  )
    oXls:SetVisible(.T.)
    oXls:Destroy()
Return


/*/{Protheus.doc} Relatorio
Geração do relatório padrão Protheus
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function Relatorio()

    Local Cabec1    := ""
	Local Cabec2    := ""
    Private cbTxt	:= ""
    Private cbCont	:= ""
    Private nOrdem 	:= 0
    Private Tamanho	:= "M"
    Private Limite	:= 80
    Private cImpri  := ""
    Private nTotal  := 0
    Private Titulo  := "Acompanhamento de cargas por Recursos a partir de " + DtoC( dDataBase )
    Private cDesc1  := Titulo
    Private cDesc2  := ""
    Private cDesc3  := ""
    Private aReturn	:= { "Zebrado", 1,"Administração", 2, 2/*Retrato*/, 1,"",1 }
    Private NomeProg := "KLLC010"
    Private cPerg	 := ""
    Private nLastKey := 0 
	Private CONTFL   := 01
	Private m_pag    := 01
    Private nTipo    := 18
    Private nLinPrt  := 99
    Private wnrel 	 := "KLLC010"
    Private cString  := ""
    Private lAbortPrint := .F.

    wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,,,,.F.)
    If ( nLastKey == 27 .Or. LastKey() == 27 )
        Return
    Endif

    SetDefault(aReturn,cString)
    If ( nLastKey == 27 .Or. LastKey() == 27 )
        Return
    Endif

    nTipo := If(aReturn[4]==1,15,18)
    RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLinPrt) },Titulo)

Return


/*/{Protheus.doc} RunReport
Processamento do array aDados para a impressão no relatório
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
@param Cabec1, character, Cabeçalho 1
@param Cabec2, character, Cabeçalho 2
@param Titulo, character, Título
@param nLinPrt, numeric, Linha do relatório
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLinPrt)

    Local nLBpos    := 0
    Local nTotRec   := 0
    Local nLinRec   := 0
    Local nLenLinRec:= Len( aRecPrint )
    Local nCont     := 0
    Local nCol      := 0
    Local nColIni   := 0
    Local nColInter := 15 // Intervalo entre as Colunas impressas

    SetRegua( nLenLinRec * 3 )

    Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
    nLinPrt := 6
    nLBpos := 1

    // Percorre todas as LINHAS
    For nLinRec := 1 To nLenLinRec

        // Quantidade total de Recursos ( que estão em Colunas )
        nTotRec := Len( aRecPrint[ nLinRec ] )

        If nLinRec == 1

            // Linha 1 sempre terá o código e a Descrição
            // por isso tem que fazer um loop
            For nCont := 1 To 2

                nCol := 28

                If nCont == 1
                    nColIni := 3 // Posição dentro do array
                Else
                    nColIni := 4 // Posição dentro do array
                Endif
                
                // Percorre todas as COLUNAS
                For nLBpos := nColIni To nTotRec Step 3

                    @nLinPrt,nCol psay PadL( Left( AllTrim( aRecPrint[ nLinRec, nLBpos ] ), 8 ), 10 )
                    nCol += nColInter

                Next
                nLinPrt := nLinPrt + 1
                
            Next

        //ElseIf nLinRec == 2 // Planejado ou Carga ou Diferenca
        
        ElseIf nLinRec >= 3 // A partir da 3 linha terão as HORAS( Planejado ou Carga ou Diferenca, sempre de 3 em 3 colunas )

            @nLinPrt,01 psay aRecPrint[ nLinRec, 1 ] // Mês

            nColIni := 2 // Posição dentro do array
            
            For nCont := 1 To 3
            
                @nLinPrt,15 psay aRecPrint[ 2, nCont + 1 ] // Planejado ou Carga ou Diferenca
                nCol := 28

                // Percorre todas as COLUNAS
                For nLBpos := nColIni To nTotRec Step 3

                    @nLinPrt,nCol psay PadL( AllTrim( aRecPrint[ nLinRec, nLBpos ] ), 10 )
                    nCol += nColInter

                Next
                nColIni += 1
                nLinPrt := nLinPrt + 1
            Next

        EndIf

        //          1         2         3         4         5         6         7         8         9
        //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
        //                             200        200.02      200.03      200.04
        //                            XXXXXXX    AAAAAAA     BBBBBBB     YYYYYYY
        // Janeiro      Planejado   999999:99  999999:99   999999:99   999999:99
        //              Carga       999999:99  999999:99   999999:99   999999:99
        //              Diferença   999999:99  999999:99   999999:99   999999:99
        // Fevereiro    Planejado   999999:99  999999:99   999999:99   999999:99
        //              Carga       999999:99  999999:99   999999:99   999999:99
        //              Diferença   999999:99  999999:99   999999:99   999999:99
            
        nLinPrt := nLinPrt + 1

        If lAbortPrint
            @nLinPrt,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
        Endif

        IncRegua()
    Next

	SET DEVICE TO SCREEN
	If aReturn[5]==1
	   SET PRINTER TO
	   OurSpool(wnrel)
	Endif
	MS_FLUSH()

Return
