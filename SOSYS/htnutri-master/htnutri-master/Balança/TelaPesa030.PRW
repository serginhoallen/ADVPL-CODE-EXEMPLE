#INCLUDE "protheus.ch"
#include "totvs.ch"
#INCLUDE 'topconn.ch'
#include "fwmvcdef.ch"
#INCLUDE "jpeg.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TBICONN.ch"
#INCLUDE "TBICODE.ch"

USER FUNCTION GridConsultaPesagem()

    LOCAL aVetor := {}, aColumns
    PRIVATE cCavalo := SPACE(7), cTicket := SPACE(7)
    PRIVATE oData, oPlaca, oTicket, oGrid
    PRIVATE dData := Date() - 10
    PRIVATE oDlg1
    PRIVATE aSeek := {}

    TCLink()

    oGrid := FWBrowse():New()

    aVetor := ConsultaPesagens()
    aColumns:={'Placa','Ticket','Entrada', 'Saida', 'Filial', 'Fornecedor', 'Produto'}
    nLenColumn := LEN(aColumns)

    oDlg1 = TDialog():New( 0, 0, 950, 1000, "Tela de Consulta" ,,,,, CLR_BLACK,CLR_WHITE ,,, .T. )

    oPanel1:= tPanel():New(50,0,,oDlg1,,.T.,,,CLR_WHITE,450,500)

    oGrid:setDataArray(.T.)
    oGrid:setArray( aVetor )
    oGrid:disableConfig()
    oGrid:disableReport()
    oGrid:setOwner( oPanel1 )

    oGrid:AddColumn({"PLACA",{||aVetor[oGrid:At(), 1]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"TICKET",{||aVetor[oGrid:At(), 2]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"ENTRADA",{||aVetor[oGrid:At(), 3]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"SAIDA",{||aVetor[oGrid:At(), 4]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"FILIAL",{||aVetor[oGrid:At(), 5]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"FORN/CLIEN",{||aVetor[oGrid:At(), 6]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"PRODUTO",{||aVetor[oGrid:At(), 7]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})

    oGrid:Activate(.T.)

    oFontMenor := TFont():New('Courier new',,-14,.T.)

    TSay():Create(oDlg1,{||'Ticket'},10,10,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oTicket := TGet():Create( oDlg1,{|u|If( PCount()==0,cTicket,cTicket:=u)},20,10,60,10,"@!",{|| IIF( !Empty(cTicket), Filtrar(),)},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cTicket,,,, )

    TSay():Create(oDlg1,{||'Placa'},10,80,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPlaca := TGet():Create( oDlg1,{|u|If( PCount()==0,cCavalo,cCavalo:=u)},20,80,60,10,"@!",{|| IIF( !Empty(cCavalo), Filtrar(),)},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cCavalo,,,, )

    TSay():Create(oDlg1,{||'Data'},10,150,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oData := TGet():New(20,150, {|u|If( PCount()==0,dData,dData:=u ) },oDlg1,60,10,"@D",{|| IIF( !Empty(dData), Filtrar(),)},0,16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dData",,,,.T. )

    // Rotina liberada apenas para usuários na MV_LIBBALA.
    if ValidaUsr()
        oButtonAlterar := TButton():New( 20, 220, "Alterar", oDlg1,{|| oDlg1:End(), FreeObj(oDlg1), TelaPesagem():New( .T., oGrid:oData:aArray[oGrid:nAt][2] ) },50,15,,,.F.,.T.,.F.,,.F.,,,.F. )
    endif 

    oButtonImprimir := TButton():New( 20, 280, "Imprimir", oDlg1,{|| ImprimirTicket(oGrid:oData:aArray[oGrid:nAt][2]) },50,15,,,.F.,.T.,.F.,,.F.,,,.F. )
    oButtonSair := TButton():New( 20, 340, "Sair", oDlg1,{|| oDlg1:End(), FreeObj(oDlg1) },50,15,,,.F.,.T.,.F.,,.F.,,,.F. )
    oButtonFiltrar := TButton():New( 20, 400, "Filtrar", oDlg1,{|| Filtrar() },50,15,,,.F.,.T.,.F.,,.F.,,,.F. )

    oDlg1:Activate( , , , .T. )

    TCUnlink()

RETURN

STATIC FUNCTION Filtrar()
    LOCAL aVetor := ConsultaPesagens()
    FreeObj(oGrid)
    FreeObj(oPanel1)

    oGrid := FWBrowse():New()
    oPanel1:= tPanel():New(50,0,,oDlg1,,.T.,,,CLR_WHITE,450,500)

    oGrid:SetDataArray(.T.) 
    oGrid:SetArray(aVetor) 
    oGrid:disableConfig()
    oGrid:disableReport()
    oGrid:setOwner( oPanel1 )

    oGrid:AddColumn({"PLACA",{||aVetor[oGrid:At(), 1]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"TICKET",{||aVetor[oGrid:At(), 2]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"ENTRADA",{||aVetor[oGrid:At(), 3]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"SAIDA",{||aVetor[oGrid:At(), 4]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"FILIAL",{||aVetor[oGrid:At(), 5]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"FORN/CLIEN",{||aVetor[oGrid:At(), 6]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oGrid:AddColumn({"PRODUTO",{||aVetor[oGrid:At(), 7]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})

    oGrid:Activate(.T.)

RETURN

STATIC FUNCTION ConsultaPesagens()
    LOCAL aTotalPesagens := {}
    Local nI := 0
    Local lValNum := .F.

    For nI := 1 to Len(AllTrim(cTicket)) // Valida números no campo ticket
    	lValNum := IsDigit(SubStr(AllTrim(cTicket),nI,1))
    	If lValNum == .F. 
    		MsgAlert('Ticket contém letras. Ajuste.')
    		aTotalPesagens := {}
            Return(aTotalPesagens)
    	EndIf 
    Next nI 

    IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    ENDIF

    cSql := " SELECT * "
    cSql += " FROM ZBB010 "
    cSql += " WHERE ZBB_CANCEL<9"

    IF !Empty(cTicket)
        cSql += " AND ZBB_TCK = '" + AllTrim( cTicket ) + "'"        
    END IF
    IF !Empty(dData) .AND. Empty(cTicket)
            cSql += " AND ZBB_DAMBAL > '" + DTOS(dData) + "'"
    END IF
    IF !Empty(cCavalo)
        cSql += " AND ZBB_PLACAV='" + AllTrim(cCavalo) + "'"
    END IF

    cSql += " ORDER BY ZBB_TCK DESC"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

    WHILE !Eof()
        aItens := {}
        AADD(aItens, ALLTRIM(ZBB01->ZBB_PLACAV))
        AADD(aItens, ALLTRIM(STR(ZBB01->ZBB_TCK)))
        AADD(aItens, ALLTRIM(ZBB01->ZBB_DATAEN))
        AADD(aItens, ALLTRIM(ZBB01->ZBB_DATASA))
        AADD(aItens, ALLTRIM(ZBB01->ZBB_FILIAL))
        AADD(aItens, ALLTRIM(ZBB01->ZBB_DSFORN))
        AADD(aItens, ALLTRIM(ZBB01->ZBB_DSPROD))
        AADD(aTotalPesagens, aItens)
        DbSkip()
    ENDDO
    
    ZBB01->(DBCloseArea())

RETURN( aTotalPesagens )

STATIC FUNCTION SelectFilial(pFilial)
    Local aVetor := {}

    DO CASE
    CASE pFilial == "01"
        AAdd( aVetor, "HT NUTRI ALIMENTOS LTDA" )
        AAdd( aVetor, "RUA SAO CARLOS, S/N" )
        AAdd( aVetor, "CAMAQUA - RS  CEP 96.180-000" )
        AAdd( aVetor, "CNPJ: 05.252.578/0001-59 IE: 017/0102840")
    CASE pFilial == "21"
        AAdd( aVetor, "HELMUT TESSMANN INDUSTRIA DE OLEOS LTDA")
        AAdd( aVetor, "RODOVIA BR 116 A 300m DO KM 388" )
        AAdd( aVetor, "VILA SAO CARLOS - CAMAQUA - RS" )
        AAdd( aVetor, "CNPJ: 91.597.617/0001-91 IE: 017/0056791")
    CASE pFilial == "41"
        AAdd( aVetor, "RECONEX TABACOS RECONSTITUIDOS LTDA")
        AAdd( aVetor, "RUA SAO CARLOS, 88  BAIRRO SAO CARLOS" )
        AAdd( aVetor, "CAMAQUA - RS" )
        AAdd( aVetor, "CNPJ: 09.297.534/0001-04 IE: 017/0114236")
    CASE pFilial == "61"
        AAdd( aVetor, "WALTER SZORTIKA TESSMANN E OUTROS")
        AAdd( aVetor, "FAZENDA DO BUTIA, S/N - PACHECA")
        AAdd( aVetor, "CAMAQUA - RS" )
        AAdd( aVetor, "CNPJ: 731.360.420-34 - IE: 017/110224-0")
    CASE pFilial == "62"
        AAdd( aVetor, "WALTER E LUCIANE")
        AAdd( aVetor, "ESTRADA BONITO, S/N - PACHECA")
        AAdd( aVetor, "CAMAQUA - RS" )
        AAdd( aVetor, "CNPJ: 731.360.420-34 - IE: 017/112124-4")
    CASE pFilial == "63"
        AAdd( aVetor, "WALTER S.T.,CRISTIANE S.T., LUCIANE S.T.")
        AAdd( aVetor, "FAZENDA DO BUTIA, S/N - PACHECA")
        AAdd( aVetor, "CAMAQUA - RS" )
        AAdd( aVetor, "CNPJ: 731.360.420-34 - IE: 017/110224-0")
    OTHERWISE
        AAdd( aVetor, "----------------------------------------")
        AAdd( aVetor, "           B I O M A S S A")
        AAdd( aVetor, "")
        AAdd( aVetor, "----------------------------------------")
    END CASE

Return(aVetor)

STATIC FUNCTION ImprimirTicket( cTicket )
    Local oFont08   := TFont():New( "Courier New",,08,,.T.,,,,.F.,.F. )
    Local oFont14   := TFont():New( "Courier New",,14,,.T.,,,,.F.,.F. )
    Local oFont20   := TFont():New( "Courier New",,20,,.T.,,,,.F.,.F. )
    Local cPath     := "htnutri_ticket.bmp"
    Local cArquivo  := ""//"Teste Gui\ticket"
    Local cPrinter := ''
    Local nCorr
    Local aFiles := {}
    Local nFiles
    Local cIPBalanca := AllTrim(SuperGetMV("HT_IPBAL",.F.,'10.0.0.97'))
    Local cIPPortaria := AllTrim(SuperGetMV("HT_IPPOR",.F.,'10.0.0.51'))
    Local cIPAlex := AllTrim(SuperGetMV("HT_IPALE",.F.,'10.0.0.162'))
    Local cIPElton := AllTrim(SuperGetMV("HT_IPELT",.F.,'10.0.0.188'))
    Local nI := 0
    Local lValNum := .F.
    
    ConOut('Ping: ' + cValToChar(Ping()))
    If Empty(cTicket)
        Return(.T.)
    EndIf

    For nI := 1 to Len(AllTrim(cTicket)) // Numero da NFSe ?
    	lValNum := IsDigit(SubStr(AllTrim(cTicket),nI,1))
    	If lValNum == .F. 
    		MsgAlert('Ticket contém letras. Ajuste.')
    		Return(.T.)
    	EndIf 
    Next nI 

    //Cria as pastas dentro do spool
    MakeDir( "D:\TOTVS\PRODUCAO\Protheus_Data\spool\Portaria" )
    MakeDir( "D:\TOTVS\PRODUCAO\Protheus_Data\spool\Balanca" )
    MakeDir( "D:\TOTVS\PRODUCAO\Protheus_Data\spool\Teste Gui" )
    ConOut('Ping: ' + cValToChar(Ping()))

    IF GetClientIP() == cIPBalanca // IP na Balança
        cPrinter  := GetImpWindows( .F. )[1]
        cArquivo := Alltrim(cTicket) + "_tck30_balanca" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    ElseIf GetClientIP() == cIPElton // Sala Elton
        cPrinter  := "\\htserver0.htnutri2.local\MP-5100 TH - Balança"
        cArquivo := Alltrim(cTicket) + "_tck30_Elton" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    elseIf GetClientIP() == cIPAlex // IP Alexandro
        cPrinter  := GetImpWindows( .F. )[1] // "\\htserver0.htnutri2.local\Canon MB5400 series Printer - Homero"
        cArquivo := Alltrim(cTicket) + "_tck30_Alexandro" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    elseif GetClientIP() == cIPPortaria
        cPrinter  := GetImpWindows( .F. )[1] // Portaria
        cArquivo := Alltrim(cTicket) + "_tck30_Portaria" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    ENDIF

    IF Len(GetImpWindows( .F. )) > 0
      conout(Alltrim(GetClientIP()))
      conout(GetImpWindows( .F. )[1])
      conout(Alltrim(cTicket))
    ENDIF

    //FOR nFiles := 1 TO Len(aFiles)
    //  Ferase('D:\TOTVS\PRODUCAO\Protheus_Data\spool\' + aFiles[nFiles][1], 1)
    //NEXT nFiles

    

    //FOR nLoop := 1 TO 4
    //  IF !FILE('D:\TOTVS\PRODUCAO\Protheus_Data\spool\' + cArquivo + '.rel')
    //    Sleep( 2000 )
    oImpressora := FWMSPrinter():New(cArquivo ,IMP_SPOOL,.F.,,.T.,,,cPrinter,.F.,.F.,,,2)
        // oPrinter := FWMSPrinter():New(cArquivo ,IMP_PDF,.F.,,.T.,,,cPrinter,.F.,.F.,,,2)
    //  ENDIF
    //NEXT nLoop

    aCorrecoes := PopCorrTicket(cTicket)

    IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    ENDIF

    cSql := " SELECT * "
    cSql += " FROM ZBB010 "
    cSql += " WHERE ZBB_TCK = '"+ cTicket +"'"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

    oImpressora:SetParm("-RFS")
    oImpressora:StartPage()
    oImpressora:SetPortrait()
    oImpressora:SetPaperSize(0, 300, 80)
    oImpressora:SayBitmap( 10, 20, cPath, 60, 70)

    oImpressora:SetFont(oFont20, .T. )
    oImpressora:Say( 50,90,"BALANÇA",oFont20)

    // WHILE !Eof()  
    IF !Eof()
        aVetor := SelectFilial(ZBB01->ZBB_FILIAL)
        oImpressora:Say(90, 0,   aVetor[1], oFont08)
        oImpressora:Say(100, 0,  aVetor[2], oFont08)
        oImpressora:Say(110, 0,  aVetor[3], oFont08)
        oImpressora:Say(120, 0,  aVetor[4], oFont08)
        oImpressora:Say(130, 120, "TICKET: " + CastToString(ZBB01->ZBB_TCK), oFont08)
        oImpressora:Say(140, 10,  "ENT: " + ZBB01->ZBB_OPEENT, oFont08)
        oImpressora:Say(140, 90, "SAI: " + ZBB01->ZBB_OPESAI, oFont08)
        oImpressora:Say(140, 160, "ANO: " + CastToString(year(dDatabase)), oFont08)
        oImpressora:Say(150, 0,  "=================================================", oFont08)
        oImpressora:Say(160, 0,  "CAVALO", oFont08)
        oImpressora:Say(170, 0,  ZBB01->ZBB_PLACAV, oFont08)
        oImpressora:Say(160, 40,  "CARRETA", oFont08)
        oImpressora:Say(170, 40,  ZBB01->ZBB_PLACAR, oFont08)
        oImpressora:Say(160, 80, "REBOQUE", oFont08)
        oImpressora:Say(170, 80, ZBB01->ZBB_PLAREB, oFont08)
        oImpressora:Say(160, 120, "NOTAFIS", oFont08)
        oImpressora:Say(170, 120, ZBB01->ZBB_NOTAFI, oFont08)
        oImpressora:Say(160, 160, "PESO NF", oFont08)
        oImpressora:Say(170, 180, CastToString(ZBB01->ZBB_PESONF), oFont08)
        oImpressora:Say(180, 0,   "CONTRA", oFont08)
        oImpressora:Say(190, 0,   ZBB01->ZBB_CONTRA, oFont08)
        oImpressora:Say(180, 60,  "ORDEMV", oFont08)
        oImpressora:Say(190, 60,  ZBB01->ZBB_ORDVEN, oFont08)
        oImpressora:Say(180, 120, "MOTORISTA", oFont08)
        oImpressora:Say(190, 120, ZBB01->ZBB_MOTORI, oFont08)
        oImpressora:Say(200, 0,  "TRANSPORTADOR", oFont08)
        oImpressora:Say(210, 0,  ZBB01->ZBB_DSTRAN, oFont08)
        oImpressora:Say(220, 0,  "FORNECEDOR/CLIENTE", oFont08)
        oImpressora:Say(230, 0,  ZBB01->ZBB_CDFORN + " - " + ZBB01->ZBB_DSFORN, oFont08)
        oImpressora:Say(240, 0,  "PRODUTO - LOCAL:  CENTRO DE DISTRIBUICAO", oFont08)
        oImpressora:Say(250, 0,  ZBB01->ZBB_CDPROD, oFont)
        oImpressora:Say(270, 0,  ZBB01->ZBB_DSPROD, oFont14)
        oImpressora:Say(280, 0,  "=================================================", oFont08)
        oImpressora:Say(290, 0,  "ENTRAD", oFont08)
        oImpressora:Say(300, 0,  CastToString(ZBB01->ZBB_PESOEN), oFont08)
        oImpressora:Say(290, 40,  "DATA", oFont08)
        oImpressora:Say(300, 40,  substr(dtoc(stod(ZBB01->ZBB_DATAEN)), 0, 5), oFont08)
        oImpressora:Say(290, 80,  "HORA", oFont08)
        oImpressora:Say(300, 80,  ZBB01->ZBB_HORAEN, oFont08)
        oImpressora:Say(290, 110, "|", oFont08)
        oImpressora:Say(300, 110, "|", oFont08)
        oImpressora:Say(290, 120, "SAIDA", oFont08)
        oImpressora:Say(300, 120, CastToString(ZBB01->ZBB_PESOSA), oFont08)
        oImpressora:Say(290, 150, "DATA", oFont08)
        oImpressora:Say(300, 150, substr(dtoc(stod(ZBB01->ZBB_DATASA)), 0, 5), oFont08)
        oImpressora:Say(290, 180, "HORA", oFont08)
        oImpressora:Say(300, 180, ZBB01->ZBB_HORASA, oFont08)
        oImpressora:Say(310, 0,  "-------------------------------------------------------", oFont08)
        oImpressora:Say(320, 0,  "LIQ: ", oFont08)
        oImpressora:Say(320, 20,  CastToString(ZBB01->ZBB_PESOLQ), oFont08)
        oImpressora:Say(320, 80, "CORR: ", oFont08)
        oImpressora:Say(320, 110, CastToString(ZBB01->ZBB_PESOCR), oFont08)
        oImpressora:Say(320, 160, "DIF: ", oFont08)
        IF ZBB01->ZBB_PESONF == 0
            oImpressora:Say(320, 180, "0", oFont08)
        ELSE
            oImpressora:Say(320, 180, CastToString(ZBB01->ZBB_PESOLQ - ZBB01->ZBB_PESONF), oFont08)
        ENDIF 
        oImpressora:Say(330, 0,  "-------------------------------------------------------", oFont08)
        oImpressora:Say(340, 0,  "OBS: " + ZBB01->ZBB_OBS, oFont08)        
        oImpressora:Say(370, 0,  "-------------------------------------------------------", oFont08)
        oImpressora:Say(380, 0,  "CORRECOES: ", oFont08)
        nLine := 460

        IF !Empty(aCorrecoes)
        nLine := 390
            FOR nCorr := 1 TO LEN( aCorrecoes )
                oImpressora:Say(nLine, 0,  aCorrecoes[nCorr][1], oFont08) //TITULO
                oImpressora:Say(nLine, 50,  "=", oFont08)
                oImpressora:Say(nLine, 70,  aCorrecoes[nCorr][4] + "KG|", oFont08) //DESCONTO
                oImpressora:Say(nLine, 120,  CastToString(aCorrecoes[nCorr][2]) + "%", oFont08) //MEDICAO
                nLine := nLine + 20
            NEXT nCorr
        ENDIF

        oImpressora:Say(nLine, 0,  "====================[ " + CastToString(ZBB01->ZBB_TCK) + " ]====================", oFont08)
        oImpressora:Say(nLine + 20, 0,  "** TICKET REIMPRESSO **")
    ENDIF            
    
    ZBB01->(DBCloseArea())

    oImpressora:EndPage()
    oImpressora:Print()

    FreeObj(oImpressora)
    oImpressora := Nil

    // Apagando arquivo recem gerado 
    aFiles := Directory('D:\TOTVS\PRODUCAO\Protheus_Data\spool\' + cArquivo + '.rel',,1,.F.)
    ConOut('Ping: ' + cValToChar(Ping()))
    FOR nFiles := 1 TO Len(aFiles)
      Ferase('D:\TOTVS\PRODUCAO\Protheus_Data\spool\Teste Gui\' + aFiles[nFiles][1],1)
      Sleep(1000)
    NEXT nFiles
    MS_FLUSH()

Return(.T.)

STATIC FUNCTION PopCorrTicket( cTicket )
    aVetorCorrecoes := {}
    IF TcCanOpen("SZ90")
        TCDelFile("SZ90")
    ENDIF

    cSql := " SELECT Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT"
    cSql += " FROM " + RetSqlName("SZ9")
    cSql += " WHERE Z9_TCK='" + CastToString(cTicket) + "'"
    cSql += " AND D_E_L_E_T_=''"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90" , .F., .T. )

    WHILE SZ90->(!Eof())
      aCorrecoes := {}
      AADD( aCorrecoes, CastToString(SZ90->Z9_TITULO) )
      AADD( aCorrecoes, CastToString(SZ90->Z9_MEDICAO) )
      AADD( aCorrecoes, CastToString(SZ90->Z9_INDAPLI) )
      AADD( aCorrecoes, CastToString(SZ90->Z9_DESCONT) )

      AADD( aVetorCorrecoes, aCorrecoes )

      DbSkip()
    ENDDO

    SZ90->(DBCloseArea())

Return(aVetorCorrecoes)

Static function CastToString( cString )

  Local cVariable

  IF ValType(cString) == "C"
    cVariable := AllTrim(cString)
  ELSE
    cVariable := AllTrim(Str(cString))
  ENDIF

Return( cVariable )

Static Function ValidaUsr()

    Local lOk := .F.
    Local cUsrLiberados := Upper(SuperGetMV("MV_LIBBALA",.F.,"Administrador"))

    If Upper(UsrRetName(RetCodUsr())) $ cUsrLiberados
        lOk := .T.
    endif 
Return lOk
