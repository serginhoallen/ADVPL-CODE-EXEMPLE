#Include 'Protheus.ch' //Informa a biblioteca

User Function KLLA008() //U_exemplo1()

Local cPerg := PadR("KLLA008",10)
Local cUserLog  := RetCodUsr()
Local cUserPerm := GETMV("ES_UCONSE")

IF alltrim(cUserLog) $ cUserPerm

    If Pergunte(cPerg,.T.)
        IF MV_PAR07 = 1
            xTela()
        ELSE
            Processa({|| xExcel()}, "Carregando dados ... " ) 
        ENDIF
    Else
        Return
    ENDIF

ELSE

    MsgStop("Você não tem permissão para acessar esta rotina!", "ATENÇÃO")

ENDIF

Return

//Rotina para montar planilha em Excel
Static Function xExcel()

Local cArquivo  := CriaTrab(NIL,.F.)+".xml"
Local cPath     := GetTempPath()

Local oExcel
Local oExcelApp
Local i

Private cArqAnexo := ""
Private aCabecalho  := {}         //Variavel que montará o aHeader do grid
Private aColsEx     := {}         //Variável que receberá os dados

aColunas := {}
aLocais := {} 
oBrush1 := TBrush():New(, RGB(193,205,205))
 
// Verifica se o Excel está instalado na máquina
If !ApOleClient("MSExcel")
    MsgAlert("Microsoft Excel não instalado!")
    Return
EndIf

//Carga de Dados e Cabeçalho
CriaCabec()
Carregar(.t.)

oExcel  := FWMSExcel():New()
cAba    := "LOGS"
cTabela := "LOG EMPENHOS "

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

oExcel:AddColumn(cAba,cTabela,"ZZL_TIPO"   ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"ZZL_OP"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_PRODUT" ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_DATA"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_HORA"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_USER"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_CAMPO"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_OLDV"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_NEWV"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_INC"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_HOST"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ZZL_MODULO" ,1,1,.F.)

For i:=1 to len(aColsEx)

    oExcel:AddRow(cAba,cTabela, { aColsEx[i,1],;
                                  aColsEx[i,2],;
                                  aColsEx[i,3],;
                                  aColsEx[i,4],;
                                  aColsEx[i,5],;
                                  aColsEx[i,6],;
                                  aColsEx[i,7],;
                                  aColsEx[i,8],;
                                  aColsEx[i,9],;
                                  aColsEx[i,10],;
                                  aColsEx[i,11],;
                                  aColsEx[i,12]})

Next i

IncProc()

If !Empty(oExcel:aWorkSheet)

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)

    CpyS2T("\SYSTEM\"+cArquivo, cPath)
    
    oExcelApp := MsExcel():New()
    oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
    oExcelApp:SetVisible(.T.)

EndIf

Return

//Rotina para montar em tela os resultados dos Logs
Static Function xTela()

Local aaCampos  := {"CODIGO"} //Variável contendo o campo editável no Grid
Local aBotoes   := {}         //Variável onde será incluido o botão para a legenda
Local nAltura   := 400
Local nLargura  := 1024 

Private oLista                    //Declarando o objeto do browser
Private aCabecalho  := {}         //Variavel que montará o aHeader do grid
Private aColsEx     := {}         //Variável que receberá os dados

    CriaCabec()

    DEFINE MSDIALOG oDlg TITLE "Log - Empenhos de OP" FROM 000, 000  TO nAltura, nLargura  PIXEL

    //Monta o browser com inclusão, remoção e atualização
    oLista := MsNewGetDados():New( 053, 078, 415, 775, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "AllwaysTrue", aACampos,1, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aCabecalho, aColsEx)

    //Carregar os itens que irão compor o conteudo do grid
    Carregar(.f.)

    //Alinho o grid para ocupar todo o meu formulário
    oLista:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    oLista:oBrowse:SetFocus()
    //Crio o menu que irá aparece no botão Ações relacionadas
    aadd(aBotoes,{"NG_ICO_LEGENDA", {||Legenda()},"Legenda","Legenda"})
    EnchoiceBar(oDlg, {|| oDlg:End() }, {|| oDlg:End() },,aBotoes)

ACTIVATE MSDIALOG oDlg CENTERED

Return


Static Function CriaCabec()

Local cTabela    := "ZZL"
Local cCampos    := "ZZL_TIPO;ZZL_OP;ZZL_DATA;ZZL_HORA;ZZL_USER;ZZL_CAMPO;ZZL_OLDV;ZZL_NEWV;ZZL_INC;ZZL_HOST;ZZL_MODULO;ZZL_PRODUT"
Private cAliasX3 := GetNextAlias()

    //Abre o dicionário de dados
    OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)
	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(1))

    IF DBSeek(cTabela)

        //Bitmap
        Aadd(aCabecalho, {"","IMAGEM","@BMP",3,0,".F.","","C","","V","","","","V"})

        While (cAliasX3)->(!eof()) .AND. cTabela $ (cAliasX3)->X3_ARQUIVO

            IF ALLTRIM((cAliasX3)->X3_CAMPO) $ cCampos .and. ALLTRIM((cAliasX3)->X3_CAMPO) <> "ZZL_TIPO" .and. ALLTRIM((cAliasX3)->X3_CAMPO) <> "ZZL_USER"
                //X3_TITULO,X3_CAMPO,X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_F3,X3_CONTEXT,X3_CBOX,X3_RELACAO,X3_WHEN
                Aadd(aCabecalho, {(cAliasX3)->X3_TITULO,;
                                (cAliasX3)->X3_CAMPO,;
                                (cAliasX3)->X3_PICTURE,;
                                (cAliasX3)->X3_TAMANHO,;
                                (cAliasX3)->X3_DECIMAL,;
                                (cAliasX3)->X3_VALID,;
                                (cAliasX3)->X3_USADO,;
                                (cAliasX3)->X3_TIPO,;
                                (cAliasX3)->X3_F3,;
                                (cAliasX3)->X3_CONTEXT,;
                                (cAliasX3)->X3_CBOX,;
                                (cAliasX3)->X3_RELACAO,;
                                (cAliasX3)->X3_WHEN})

            ELSEIF ALLTRIM((cAliasX3)->X3_CAMPO) $ cCampos .and. ALLTRIM((cAliasX3)->X3_CAMPO) <> "ZZL_TIPO" .and. ALLTRIM((cAliasX3)->X3_CAMPO) == "ZZL_USER"

                Aadd(aCabecalho, {(cAliasX3)->X3_TITULO,;
                                (cAliasX3)->X3_CAMPO,;
                                (cAliasX3)->X3_PICTURE,;
                                30,; //Vai substituir o código pelo nome
                                (cAliasX3)->X3_DECIMAL,;
                                (cAliasX3)->X3_VALID,;
                                (cAliasX3)->X3_USADO,;
                                (cAliasX3)->X3_TIPO,;
                                (cAliasX3)->X3_F3,;
                                (cAliasX3)->X3_CONTEXT,;
                                (cAliasX3)->X3_CBOX,;
                                (cAliasX3)->X3_RELACAO,;
                                (cAliasX3)->X3_WHEN})

            ENDIF

            (cAliasX3)->(DBSkip())

        Enddo

    ENDIF

(cAliasX3)->(DBCloseArea())

Return


Static Function Carregar(lExcel)

Local i
Local cCampos  := ""
Local aVar     := {}
Local cQuery   := ""
Local cComando := ""
Local cBanco   := Alltrim(Upper(TCGetDb()))

//Declarando os objetos de cores para usar na coluna de status do grid
Private oVerde      := LoadBitmap( GetResources(), "BR_VERDE")
Private oAzul       := LoadBitmap( GetResources(), "BR_AZUL")
Private oVermelho   := LoadBitmap( GetResources(), "BR_VERMELHO")
Private oAmarelo    := LoadBitmap( GetResources(), "BR_AMARELO")

For i:=2 to len(aCabecalho)

    cCampos += ALLTRIM(aCabecalho[i,2])
    aadd(aVar,ALLTRIM(aCabecalho[i,2]) )

    if i < len(aCabecalho)
        cCampos += ","
    endif

Next i

//Executa limpeza automática dos registros com mais de 60 dias
cComando := "DELETE FROM "+RetSqlName("ZZL")+" WHERE ZZL_DATA <= '"+DTOS(Date()-60)+"'; "
TCSQLEXEC(cComando)
IF "ORACLE" $ cBanco
    TCSQLEXEC("COMMIT")
Endif

cQuery += "SELECT " + cCampos + ",ZZL_TIPO "
cQuery += "FROM "+RetSqlName("ZZL")+" "
cQuery += "WHERE D_E_L_E_T_ <> '*' "
cQuery += "  AND ZZL_OP >= '"+MV_PAR01+"' AND ZZL_OP <= '"+MV_PAR02+"' "
cQuery += "  AND ZZL_DATA >= '"+DTOS(MV_PAR03)+"' AND ZZL_DATA <= '"+DTOS(MV_PAR04)+"' "
cQuery += "  AND ZZL_USER >= '"+MV_PAR05+"' AND ZZL_USER <= '"+MV_PAR06+"' "

cQuery += "ORDER BY ZZL_DATA,ZZL_HORA"

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRB', .F., .T.)

//Transformando coluna no tipo Date
TCSetField("TRB", "ZZL_DATA", "D")

TRB->(DBGotop())

if lExcel
    nTotalReg := Contar("TRB", "!EOF()")
    TRB->(DBGoTop())
    ProcRegua(nTotalReg)
endif

nCount := 0

While TRB->(!EOF())

    _cUser := SUBSTR(UsrFullName(TRB->ZZL_USER),1,50)
    nCount ++

    if lExcel
        IncProc("Consultando registro ... " + cvaltochar(nCount) + " de " + cvaltochar(nTotalReg))
    endif
    
    IF TRB->ZZL_TIPO == "A"
        aadd(aColsEx,{IIF(lExcel,"ALTERACAO",oAmarelo),TRB->ZZL_OP,TRB->ZZL_PRODUT,TRB->ZZL_DATA,TRB->ZZL_HORA,_cUser,TRB->ZZL_CAMPO,TRB->ZZL_OLDV,TRB->ZZL_NEWV,TRB->ZZL_INC,TRB->ZZL_HOST,TRB->ZZL_MODULO,.F. })
    ELSEIF TRB->ZZL_TIPO == "E"
        aadd(aColsEx,{IIF(lExcel,"EXCLUSAO",oVermelho),TRB->ZZL_OP,"TODOS"        ,TRB->ZZL_DATA,TRB->ZZL_HORA,_cUser,TRB->ZZL_CAMPO,TRB->ZZL_OLDV,TRB->ZZL_NEWV,TRB->ZZL_INC,TRB->ZZL_HOST,TRB->ZZL_MODULO,.F. })
    ELSEIF TRB->ZZL_TIPO == "I"
        aadd(aColsEx,{IIF(lExcel,"INCLUSAO",oAzul)    ,TRB->ZZL_OP,TRB->ZZL_PRODUT,TRB->ZZL_DATA,TRB->ZZL_HORA,_cUser,TRB->ZZL_CAMPO,TRB->ZZL_OLDV,TRB->ZZL_NEWV,TRB->ZZL_INC,TRB->ZZL_HOST,TRB->ZZL_MODULO,.F. })
    ENDIF
    TRB->(DBSKIP())

Enddo

IF !lExcel
    //Setar array do aCols do Objeto.
    oLista:SetArray(aColsEx,.T.)

    //Atualizo as informações no grid
    oLista:Refresh()
ENDIF

Return


Static function Legenda()
    Local aLegenda := {}
    AADD(aLegenda,{"BR_AMARELO"     ,"ALTERACAO" })
    AADD(aLegenda,{"BR_AZUL"        ,"INCLUSAO"  })
    //AADD(aLegenda,{"BR_VERDE"        ,"" })
    AADD(aLegenda,{"BR_VERMELHO"    ,"EXCLUSAO"  })
    BrwLegenda("Legenda", "Legenda", aLegenda)
Return Nil
