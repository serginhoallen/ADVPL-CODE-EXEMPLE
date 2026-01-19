#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALDE02  ³ Autor ³ Edson Maricate        ³ Data ³ 24.01.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emprestimos                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function VIT019()
Local cPerg       := 'VIT019'


	//Aqui utilizo a função putSx1, ela cria a pergunta na tabela de perguntas
	oPerg := TPergunta():New(cPerg)
	oPerg:AddGet  ("De   Empresa        ?",            "C", 2, 0, Nil,"" ,"" )
	oPerg:AddGet  ("Ate  Empresa        ?",            "C", 2, 0, Nil,"" ,"" )
	oPerg:AddGet  ("De   Grupo          ?",            "C", TamSX3("BM_GRUPO")[1], 0, Nil,"SBM" ,"" )
	oPerg:AddGet  ("Ate  Grupo          ?",            "C", TamSX3("BM_GRUPO")[1], 0, Nil,"SBM" ,"" )
	oPerg:AddGet  ("De   Cliente        ?",            "C", TamSX3("A1_COD")[1], 0, Nil,"SA1" ,"" )
	oPerg:AddGet  ("Ate  Cliente        ?",            "C", TamSX3("A1_COD")[1], 0, Nil,"SA1" ,"" )
	oPerg:AddGet  ("De   Representante  ?",            "C", TamSX3("A3_COD")[1], 0, Nil,"SA3" ,"" )
	oPerg:AddGet  ("Ate  Representante  ?",            "C", TamSX3("A3_COD")[1], 0, Nil,"SA3" ,"" )
	oPerg:AddGet  ("De   Produtos       ?",            "C", TamSX3("B1_COD")[1], 0, Nil,"SB1" ,"" )
	oPerg:AddGet  ("Ate  Produtos       ?",            "C", TamSX3("B1_COD")[1], 0, Nil,"SB1" ,"" )
	oPerg:AddGet  ("De   Estado         ?",            "C", TamSX3("A1_EST")[1], 0, Nil,"" ,"" )
	oPerg:AddGet  ("Ate  Estado         ?",            "C", TamSX3("A1_EST")[1], 0, Nil,"" ,"" )
	oPerg:AddGet  ("De   Emissao        ?",            "D", 8, 0, Nil, , "")
	oPerg:AddGet  ("Ate  Emissao        ?",            "D", 8, 0, Nil, , "")
    oPerg:AddGet  ("Codigo Revisao      ?"  , "C", TamSX3("G1_REVINI")[1]  , 0, Nil, "", "")
	oPerg:AddGet  ("De   NOTA           ?",            "C", 9, 0, Nil,"" ,"" )
	oPerg:AddGet  ("Ate  NOTA           ?",            "C", 9, 0, Nil,"" ,"" )

	oPerg:Update()
	oPerg:Execute(.F.)	

  	If Pergunte(cPerg,.T.) 
        Processa({|| fVIT019R() },"Gera Margem De Contribuição","Atualizando...") 
    EndIf 
Return Nil 

**************************
Static Function fVIT019R() // Gera Margem De Contribuição
*************** 
Local cQuery      := ''
Local nI,nY       := 0 
Local sAba        := "Margem De Contribuição"
Local sTitulo     := "Margem De Contribuição"
Local aHeader     := {}
Local aCols       := {}
Local aEstrutura  := {}
Local aProcessados := {}    
Local nTotReg    := 0
Local oFWMsExcel
Local oExcel
Local cArquivo    := GetTempPath()+'VIT019.xml'

    cQuery := " SELECT D2_FILIAL, A1_EST, D2_CLIENTE, D2_COD, B1_GRUPO,B1_QB, F2_VEND1, F2_VEND1, F2_VEND2, F2_VEND3, F2_VEND4, F2_VEND5, SUM(D2_TOTAL) RECEITA, SUM(D1_TOTAL) DEVOLUCOES, SUM(FT_VALPIS) PIS, SUM(FT_VALICM) ICMS, SUM(FT_VALCOF) COFIS,  SUM(D2_COMIS1) D2_COMIS1, SUM(D2_COMIS2) D2_COMIS2, SUM(D2_COMIS3) D2_COMIS3, SUM(D2_COMIS4) D2_COMIS4, SUM(D2_COMIS5) D2_COMIS5  "
    cQuery += " FROM " + RetSqlName("SF2") + " SF2 "
    cQuery += " INNER JOIN " + RetSqlName("SD2") + " SD2 ON D2_FILIAL = F2_FILIAL AND D2_DOC = F2_DOC AND F2_SERIE = D2_SERIE AND SD2.D_E_L_E_T_ = ' ' "
    cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON A1_COD = D2_CLIENTE AND A1_LOJA = D2_LOJA AND A1_EST>= '" + MV_PAR11 + "' AND A1_EST<= '" + MV_PAR12 + "' AND SA1.D_E_L_E_T_ = ' ' "
    cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_COD = D2_COD AND B1_TIPO = 'PA' AND SB1.D_E_L_E_T_ = ' ' "
    cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_CODIGO = D2_TES AND F4_DUPLIC = 'S' AND SF4.D_E_L_E_T_ = ' ' "
    cQuery += " INNER JOIN " + RetSqlName("SFT") + " SFT ON FT_FILIAL = D2_FILIAL AND FT_SERIE = D2_SERIE AND FT_NFISCAL = D2_DOC AND FT_CLIEFOR = D2_CLIENTE AND FT_LOJA = D2_LOJA AND FT_ITEM = D2_ITEM AND FT_PRODUTO = D2_COD AND SFT.D_E_L_E_T_ = ' ' "
    cQuery += " LEFT  JOIN " + RetSqlName("SD1") + " SD1 ON D1_FILIAL = D2_FILIAL AND D1_NFORI = D2_DOC AND D1_SERIORI = D2_SERIE AND D1_ITEMORI = D2_ITEM  AND SD1.D_E_L_E_T_ = ' ' "
    cQuery += " WHERE SF2.D_E_L_E_T_ = ' ' "
    cQuery += " AND SUBSTRING(D2_FILIAL,1,2) >= '" + MV_PAR01 + "' AND SUBSTRING(D2_FILIAL,1,2) <= '" + MV_PAR02 + "' "
    cQuery += " AND B1_GRUPO >= '" + MV_PAR03 + "' AND B1_GRUPO <= '" + MV_PAR04 + "' "
    cQuery += " AND D2_CLIENTE >= '" + MV_PAR05 + "' AND D2_CLIENTE <= '" + MV_PAR06 + "' "
    cQuery += " AND ((F2_VEND1 >= '" + MV_PAR07 + "' AND F2_VEND1 <= '" + MV_PAR08 + "') OR (F2_VEND2 >= '" + MV_PAR07 + "' AND F2_VEND2 <= '" + MV_PAR08 + "') OR (F2_VEND3 >= '" + MV_PAR07 + "' AND F2_VEND3 <= '" + MV_PAR08 + "') OR (F2_VEND4 >= '" + MV_PAR07 + "' AND F2_VEND4 <= '" + MV_PAR08 + "') OR (F2_VEND5 >= '" + MV_PAR07 + "' AND F2_VEND5 <= '" + MV_PAR08 + "'))"
    cQuery += " AND B1_COD >= '" + MV_PAR09 + "' AND B1_COD <= '" + MV_PAR10 + "' "
    cQuery += " AND F2_DOC >= '" + MV_PAR16 + "' AND F2_DOC <= '" + MV_PAR17 + "' "
    cQuery += " AND D2_EMISSAO >= '" + dTos(MV_PAR13) + "' AND D2_EMISSAO <= '" + dTos(MV_PAR14) + "' "
    cQuery += " Group By D2_FILIAL, A1_EST, D2_CLIENTE, D2_COD, B1_GRUPO,B1_QB, F2_VEND1, F2_VEND1, F2_VEND2, F2_VEND3, F2_VEND4, F2_VEND5"

    If Select("TRBQRY") > 0
        dbSelectArea("TRBQRY")
        dbCloseArea()
    EndIf
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBQRY",.T.,.T.)
    DbGoTop()
    Count to nTotReg
    DbGoTop()
    Procregua(nTotReg)

    aHeader := {}
    If Empty(aHeader)
        AADD(aHeader, "Descrição") 
        AADD(aHeader, "Valor") 
        AADD(aHeader, " % Percentual") 
        AADD(aHeader, "") 
        oFWMsExcel := FWMSExcel():New()
        oFWMsExcel:AddworkSheet(sAba) //Não utilizar número junto com sinal de menos. Ex.: 1-
        oFWMsExcel:AddTable(sAba,sTitulo)
        For nI := 1 To len(aHeader)
            oFWMsExcel:AddColumn(sAba,sTitulo,aHeader[nI],iif(nI==1,1,2),iif(nI==1,1,2)) //1 = Modo Texto
        Next nI
    EndIf 
    nReceita := 0 
    nDevolucoes := 0
    nRecBruta := 0
    nImpostos := 0
    nPIS := 0
    nCofis := 0
    nICMS := 0            
    nRecLiq := 0
    nCpv := 0
    nComissao := 0
    nFrete := 0
    nMC    := 0

    aEmpresa := {}
    aGrupo   := {}
    aCliente := {}
    aVendedor := {}
    aProduto := {}
    aEstado := {}

    aCampos := {}
    aAbas   := {}
    aAdd(aAbas, {'aEmpresa','aGrupo','aCliente','aProduto','aEstado'})
    aAdd(aCampos, { 'D2_FILIAL','B1_GRUPO','D2_CLIENTE','D2_COD','A1_EST'})

    While !Eof() 
        incproc()
        nReceita    += TRBQRY->RECEITA
        nDevolucoes += TRBQRY->DEVOLUCOES
        nRecBruta   += TRBQRY->RECEITA - TRBQRY->DEVOLUCOES
        nImpostos   += TRBQRY->PIS + TRBQRY->ICMS + TRBQRY->COFIS
        nPIS        += TRBQRY->PIS 
        nCofis      += TRBQRY->ICMS
        nICMS       += TRBQRY->COFIS
        nRecLiq     += nRecBruta - nImpostos

        aEstrutura      := {}
        aProcessados    := {}
        aAdd(aEstrutura, {TRBQRY->D2_COD, 0, "",'',TRBQRY->B1_QB,0,0}) // Nível 0 (Produto Principal)
        u_BuscaComponentes(TRBQRY->D2_COD, 1, @aEstrutura, @aProcessados, Alltrim(MV_PAR15)) // Busca recursiva
        nCpv   += u_VIT018C(aEstrutura)

        nComissao   += TRBQRY->D2_COMIS1 + TRBQRY->D2_COMIS2 + TRBQRY->D2_COMIS3 + TRBQRY->D2_COMIS4 + TRBQRY->D2_COMIS5
        nFrete      += 0
        nValorMC    := (nRecBruta - nImpostos) - (nCpv + nComissao + nFrete)
        nMC         += nValorMC

        For nI := 1 to Len(aCampos[1])              
            sNmCampo := Alltrim('TRBQRY->'+aCampos[1,nI])
            sNmAba   := Alltrim(aAbas[1,nI])
            If nI == 1
                nPos := aSCAN(&sNmAba, {|x| AllTrim(Upper(X[1])) == SUBSTRING(TRBQRY->D2_FILIAL,1,2)})
            Else
                nPos := aSCAN(&sNmAba, {|x| AllTrim(Upper(X[1])) == Alltrim(&sNmCampo)})
            EndIF             
            If nPos > 0
                sPosCMP := sNmAba+'[nPos,2]' 
                &sPosCMP += nValorMC // Nível 0 (Produto Principal)
            Else
                If nI == 1 // Empresa
                    aAdd(&sNmAba, {SUBSTRING(TRBQRY->D2_FILIAL,1,2),nValorMC}) // Nível 0 (Produto Principal)
                Else
                    aAdd(&sNmAba, {&sNmCampo,nValorMC}) // Nível 0 (Produto Principal)
                EndIf   
            EndIf
        Next nI

//vendedor    
        For nI := 1 to 5              
            sNmCampo := Alltrim('TRBQRY->F2_VEND'+Alltrim(Str(nI)))
            nPos := aSCAN(aVendedor, {|x| AllTrim(Upper(X[1])) == Alltrim(&sNmCampo)})
            iF !Empty(Alltrim(&sNmCampo))
                If nPos > 0
                    aVendedor[nPos,2] += nValorMC
                Else
                    aAdd(aVendedor, {Alltrim(&sNmCampo),nValorMC}) // Nível 0 (Produto Principal)
                EndIf
            EndIf
        Next nI

        dbSelectArea("TRBQRY")
        DbSkip()
    EndDo 

    aCols := {}
    AADD( aCols, "Receita" )
    AAdd( aCols,Transf(nReceita  , "@E 999,999,999.99" ))
    AAdd( aCols,"" )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(-) Devoluções:"  )
    AAdd( aCols,Transf(nDevolucoes  , "@E 999,999,999.99" ))
    AAdd( aCols,"" )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(=) Receita Bruta:"   )
    AAdd( aCols,Transf(nRecBruta  , "@E 999,999,999.99" ))
    AAdd( aCols,"" )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(-) Impostos:" )
    AAdd( aCols,Transf(nImpostos  , "@E 999,999,999.99" ))
    AAdd( aCols,"" )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "      (-) PIS:"  )
    AAdd( aCols,Transf(nPIS  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nPIS/nImpostos)*100   , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "      (-) Cofins:"   )
    AAdd( aCols,Transf(nCofis  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nCofis/nImpostos)*100   , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "      (-) ICMS:"  )
    AAdd( aCols,Transf(nICMS  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nICMS/nImpostos)*100   , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(=) Receita Líquida:"  )
    AAdd( aCols,Transf(nRecLiq  , "@E 999,999,999.99" ))
    AAdd( aCols,"" )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(-) CPV (Materia Prima)"  )
    AAdd( aCols,Transf(nCpv  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nCpv/nRecLiq)*100  , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(-) Comissao"  )
    AAdd( aCols,Transf(nComissao  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nComissao/nRecLiq)*100  , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, "(-) Frete De Vendas" )
    AAdd( aCols,Transf(nFrete  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nFrete/nRecLiq)*100  , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aCols := {}
    AADD( aCols, " MC Rec. - Custos e Desp. "  )
    AAdd( aCols,Transf(nMC  , "@E 999,999,999.99" ))
    AAdd( aCols,Transf( (nMC/nRecLiq)*100  , "@E 999,999,999.99" )  )
    AAdd( aCols,"" )
    oFWMsExcel:AddRow(sAba,sTitulo,aCols)

    aAbas := {}
    aAdd(aAbas, {'Empresa','Grupo','Cliente','Vendedor','Produto','Estado'})

    For nI := 1 to Len(aAbas[1])
        NmAba := 'a'+Alltrim(aAbas[1,nI])
        If Len(&NmAba) > 0
            aHeader := {}
            AADD(aHeader, "MC Por " + Alltrim(aAbas[1,nI]) )
            AADD(aHeader, "Valor") 
            AADD(aHeader, " % MC") 
            AADD(aHeader, " % VOLUME (kg)") 
            sAba := "MC Por " + Alltrim(aAbas[1,nI])
            sTitulo := 'Margem De Contribuição Por ' + Alltrim(aAbas[1,nI])
            oFWMsExcel:AddworkSheet(sAba) //Não utilizar número junto com sinal de menos. Ex.: 1-
            oFWMsExcel:AddTable(sAba,sTitulo)
            For nY := 1 To len(aHeader)
                oFWMsExcel:AddColumn(sAba,sTitulo,aHeader[nY],iif(nY==1,1,2),iif(nY==1,1,2)) //1 = Modo Texto
            Next nY

            For nY := 1 To len(&NmAba)
                aCols := {}
                sVar1 := Alltrim(NmAba+'[nY,1]')
                sVar2 := Alltrim(NmAba+'[nY,2]')
                AADD( aCols, &sVar1 )
                AAdd( aCols,Transf(&sVar2  , "@E 999,999,999.99" ))
                AAdd( aCols,Transf((&sVar2/nMC)*100  , "@E 999,999,999.99" ))
                AAdd( aCols,"" )
                oFWMsExcel:AddRow(sAba,sTitulo,aCols)
            Next nY
        EndIf     
    Next nI

    If Len(aHeader) > 0 
        oFWMsExcel:Activate()
        oFWMsExcel:GetXMLFile(cArquivo)
            
        //Abrindo o excel e abrindo o arquivo xml
        oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
        oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
        oExcel:SetVisible(.T.)                 //Visualiza a planilha
        oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas
    EndIf 
    
Return Nil





