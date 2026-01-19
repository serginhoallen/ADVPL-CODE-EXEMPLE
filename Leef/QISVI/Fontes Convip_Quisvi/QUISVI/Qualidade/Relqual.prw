#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "RPTDef.ch"
#Include "FWPrintSetup.ch"
 
*******************************************************************************
*+---------------------------------------------------------------------------+*
*|Fonte       | RELQUAL | Autor |    SOSYS  BUSINESS INSIGHT	             |*
*+------------+--------------------------------------------------------------+*
*|Data	      | 29/03/2023	                        		  				 |*
*+------------+--------------------------------------------------------------+*
*|Descricao   |    Relatorio de Cerficicado de Analise             		     |*  
*|                                                                           |*
*+------------+--------------------------------------------------------------+*
*|Solicitante | QUISVI                                                       |*
*+------------+--------------------------------------------------------------+*
*|Arquivos    |	                                                             |*
*+------------+--------------------------------------------------------------+*
*|	ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL   		                 |*
*+---------------------------------------------------------------------------+*
*| Programador	     |	Data	   |		Funcao e Descricao               |*
*+-------------------+-------------+-----------------------------------------+*
*| Eduardo Vasconcelos    | 29/03/2023  |     Criacao relatorio              |*
*|                                                                           |*
*+-------------------+-------------+-----------------------------------------+*


User Function RELQUAL()


Local aArea         := GetArea()
Local cPerg			:= 'RELQUAL'
Local oPrinter
Local lAdjustToLegacy := .F.
Local lDisableSetup  := .T.
Local cFilePrint := ""
Local cQry         := ""

Private dDataGer  := Date()
Private cHoraGer  := Time()

    If cEmpAnt <> "02"
        FWAlertError("Esta rotina apenas funciona na empresa 02-QUISVI","Erro Empresa")
        Return 
    Endif


    If !Pergunte(cPerg,.T.)
        Return()
    EndIf



    cPath     := alltrim(MV_PAR01)
    cNotade   := MV_PAR04
    cNotaate  := MV_PAR05
    cSeriede  := MV_PAR03
    cSerieate := MV_PAR02

    If Empty(cPath)
        FWAlertError("Por favor, indique o caminho onde salvara o arquivo","Erro")
        Return 
    Endif 


    cBitmap   := "LogoQuisvi.PNG"
    cNome     := "RELQUAL_" + dToS(dDataGer) + "_" + StrTran(cHoraGer, ':', '-') 
    oFont1 := TFont():New('Arial Black',26,28,.T.)
    oFont2 := TFont():New('Arial Black',18,17,,.F.,,,,.T.,.F.)
    oFont3 := TFont():New('Arial Black',6,8,.T.)
    oFont4 := TFont():New('Arial Black',10,11,,.F.,,,,.T.,.F.)
    oFont5 := TFont():New('Arial ',10,11,,.F.,,,,.T.,.F.)
    oFont6 := TFont():New('Arial ',6,8,.T.)

    cQry += " SELECT D2_FILIAL,B1_DESC,D2_COD,D2_DOC,D2_LOTECTL,D2_PEDIDO,ZP1_DATA,ZP1_PRAZO,ZP1_EMBALA,ZP1_QUANT, ZP1_EMBALA "
    cQry += " ZP5_PARAM,ZP2_DESC,ZP5_ESPECI,ZP2_MEDIA,ZP2_UNIDES,ZP2_RESULT,D2_QUANT,B8_DFABRIC,B8_DATA, B8_DTVALID, F2_MENNOTA, C6_NUMPCOM   FROM "+RetSqlName("SD2") + " SD2 "
    cQry += " inner join "+ RetSqlName("ZP1") + " ZP1 ON D2_COD = ZP1_COD AND D2_LOTECTL = ZP1_LOTE "
    cQry += " inner join "+RetSqlName("ZP2") + " ZP2 on ZP1_NUM = ZP2_NUM "
    cQry += " inner join "+RetSqlName("SB1") + " SB1 on D2_COD = B1_COD"
    cQry += " inner join "+RetSqlName("SB8") + " SB8 on B8_LOTECTL = D2_LOTECTL  AND B8_PRODUTO = D2_COD "
    cQry += " Inner join "+RetSqlName("ZP5") + " ZP5 on ZP5_PARAM = ZP2_PARAM  AND ZP5_PRODUT = D2_COD "
    cQry += " inner join "+RetSqlName("SC5") + " SC5 on D2_PEDIDO = C5_NUM"
    cQry += " inner join "+RetSqlName("SC6") + " SC6 on D2_PEDIDO = C6_NUM AND D2_COD = C6_PRODUTO AND D2_DOC = C6_NOTA AND D2_LOTECTL = C6_LOTECTL "
    cQry += " inner join "+RetSqlName("SF2") + " SF2 on F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE"
    cQry += " WHERE D2_DOC BETWEEN '"+cNotade+"' AND '"+cNotaate+"' "
    cQry += " AND D2_SERIE BETWEEN '"+cSeriede+"' AND '"+cSerieate+"' "
    cQry += " AND ZP2_TIPO <> 'I' "
    cQry += " AND ZP1.D_E_L_E_T_ = '' "
    cQry += " AND SB1.D_E_L_E_T_ = '' "
    cQry += " AND SB8.D_E_L_E_T_ = '' "
    cQry += " AND ZP5.D_E_L_E_T_ = '' "
    cQry += " AND SC5.D_E_L_E_T_ = '' "
    cQry += " AND SF2.D_E_L_E_T_ = '' "
    cQry += " AND SD2.D_E_L_E_T_ = '' "
    cQry += " AND SC6.D_E_L_E_T_ = '' "
    cQry += " ORDER BY D2_LOTECTL,ZP2_DESC "

    
    If Select("TMP") <> 0
        TMP->(DbCloseArea())
    EndIf

    TcQuery cQry New Alias "TMP"

    DbSelectArea("TMP")
    TMP->(DbGoTop())
    oPrinter := FWMSPrinter():New(cNome, IMP_PDF, lAdjustToLegacy,cPath, lDisableSetup, , , , , , .F., )
    oPrinter:SetResolution(72)
    oPrinter:SetPortrait()
    oPrinter:SetPaperSize(DMPAPER_A4)

    If TMP->(Eof())
        FWAlertError("Nenhuma nota foi encontrada, por favor verifique o cadastro de nota, produto, lotes e pedido","Erro!")
        Return 
    Else 
        While TMP->(!Eof())

            oPrinter:StartPage()
            nCenterPg := Round(oPrinter:nHorzSize() / 2 ,0)
            oPrinter:SetMargin(60, 60, 60, 60)
            oPrinter:Say( 105, nCenterPg-148, "CERTIFICADO DE ANÁLISES",oFont1)
            oPrinter:Say( 145, nCenterPg-260, "Produto: ",oFont2)
            oPrinter:Say( 145, nCenterPg-100, TMP->B1_DESC,oFont2)

            oPrinter:Say( 165, nCenterPg-260, "Lote: ",oFont2)
            oPrinter:Say( 165, nCenterPg-100, TMP->D2_LOTECTL,oFont5)

            oPrinter:Say( 185, nCenterPg-260, "Data de Fabricação: ",oFont2)
            oPrinter:Say( 185, nCenterPg-100, Substr(TMP->ZP1_DATA,7,2) + "/" + Substr(TMP->ZP1_DATA,5,2) + "/" +Substr(TMP->ZP1_DATA,1,4)  ,oFont5)

            oPrinter:Say( 205, nCenterPg-260, "Prazo de Validade: ",oFont2)
            oPrinter:Say( 205, nCenterPg-100, X3Combo("ZP1_PRAZO",(TMP->ZP1_PRAZO)),oFont5)

            oPrinter:Say( 225, nCenterPg-260, "Quantidade (kg): ",oFont2)
            oPrinter:Say( 225, nCenterPg-100, cvaltochar(TMP->D2_QUANT),oFont5)

            oPrinter:Say( 245, nCenterPg-260, "Embalagem: ",oFont2)
            oPrinter:Say( 245, nCenterPg-100, TMP->ZP1_EMBALA,oFont5)

            oPrinter:Say( 265, nCenterPg-260, "Número Nota Fiscal: ",oFont2)
            oPrinter:Say( 265, nCenterPg-100, TMP->D2_DOC,oFont5)

            oPrinter:Say( 285, nCenterPg-260, "Pedido de Compra: ",oFont2)
            oPrinter:Say( 285, nCenterPg-100, IIF(!Empty(Alltrim(TMP->C6_NUMPCOM)),Alltrim(TMP->C6_NUMPCOM),"Pedido Verbal"),oFont5)
            
            oPrinter:Say( 345, nCenterPg-225, "PARÂMETRO  ",oFont2)
        
            oPrinter:Say( 345, nCenterPg-55, "RESULTADO  ",oFont2)
            oPrinter:Say( 345, nCenterPg+95, "ESPECIFICAÇÃO  ",oFont2)

            oPrinter:Line( 315, nCenterPg-300, 315,600,,"-4")
            nDescelinha := 0
            nNumDoc := TMP->D2_DOC
            nLote   := TMP->D2_LOTECTL
            While TMP->(!Eof()) .and. nNumDoc == TMP->D2_DOC .and. nLote = TMP->D2_LOTECTL
                oPrinter:Say( 365+nDescelinha, nCenterPg-225, Alltrim(TMP->ZP2_DESC) + " (" + Alltrim(TMP->ZP2_UNIDES) + ")",oFont5)
                iF  "Aparen" $ TMP->ZP2_DESC
                    oPrinter:Say( 365+nDescelinha, nCenterPg-15, TMP->ZP2_RESULT,oFont5)
                    oPrinter:Say( 365+nDescelinha, nCenterPg+115, Alltrim(TMP->ZP5_ESPECI),oFont5)
                Else 
                    oPrinter:Say( 365+nDescelinha, nCenterPg-17, alltrim(STRTRAN(STR(TMP->ZP2_MEDIA,,2),".",",")),oFont5)
                    oPrinter:Say( 365+nDescelinha, nCenterPg+135, Alltrim(TMP->ZP5_ESPECI),oFont5)
                Endif
                nDescelinha +=20
                TMP->(DBSKIP())
            End

            oPrinter:Line( 535, nCenterPg-300, 535,600,,"-4")
            
            cObs1 := " Observações: 1 – Devido às diversas aplicações e métodos, o fabricante não se responsabiliza" 
            cObs2 := " pelo uso inadequado de seus produtos, assim como se reserva no direito de introduzir modificações." 
            cObs3 := " 2 – No caso de descarte de embalagens lacradas, entrar em contato com o fabricante. " 


            oPrinter:Say( 545, nCenterPg-260, cObs1, oFont6)
            oPrinter:Say( 553, nCenterPg-260, cObs2, oFont6)
            oPrinter:Say( 561, nCenterPg-260, cObs3, oFont6)

            oPrinter:Line( 570, nCenterPg-300, 570,600,,"-4")

            oPrinter:Say( 625, nCenterPg-200,"Susiane Jora", oFont4)
            oPrinter:Say( 635, nCenterPg-220,"Responsável Técnico", oFont4)
            oPrinter:Say( 645, nCenterPg-205,"CRQ: 05202437", oFont4)
            oPrinter:Say( 645, nCenterPg+40,"Roca Sales, " + AllTrim(IIF(Day(dDataBase) < 10 ,"0"+ alltrim(STR(Day(dDataBase))),STR(Day(dDataBase)))) + " de " +AllTrim(MesExtenso(dDataBase))+ " de " + Year2Str(ddatabase) + ". ", oFont4) 

            cObs4 := " Esta ficha de análises foi emitida eletronicamente, sendo válida sem assinatura. "

            oPrinter:Say(  710, nCenterPg-260,cObs4, oFont4)
            oPrinter:Line( 720, nCenterPg-300, 720,600,,"-4")
            cInfo := "Quisvi Indústria e Comércio de Produtos Químicos Ltda. "
            cEnd1 := "Rua 21 de Abril, 793 - Roca Sales - RS - CEP 95735-000 "
            cTel1 := "Fone: +55 (51) 3753-2375 " 
            cSite := "Home Page: www.quisvi.com.br - E-mail: laboratorio@quisvi.com.br"
            cRodp := "FM015 Revisão: 01 Data da Revisão: 26/04/2023"
            oPrinter:Say( 750, nCenterPg-130, cInfo, oFont3)
            oPrinter:Say( 760, nCenterPg-130, cEnd1, oFont3)
            oPrinter:Say( 770, nCenterPg-70, cTel1, oFont3)
            oPrinter:Say( 780, nCenterPg-140, cSite, oFont3)
            oPrinter:Say( 820, nCenterPg+70, cRodp, oFont5)
            cFileLogo	:= GetSrvProfString('Startpath','') + cBitmap
            oPrinter:SayBitmap(26,25,cFileLogo,150,60)
            cFilePrint := cPath+cNome
            File2Printer( cFilePrint, "PDF" )
            oPrinter:cPathPDF:= cPath
            If nNumDoc <> TMP->D2_DOC .and. nLote <> TMP->D2_LOTECTL
                TMP->(DBSKIP())
            Endif
            oPrinter:EndPage()
        End
    Endif

        TMP->(DBCLOSEAREA())
        oPrinter:Preview()

        RestArea(aArea)
Return 





/*Static Function R110Logo()

Local cBitmap := "LGRL"+SM0->M0_CODIGO+SM0->M0_CODFIL+".BMP" // Empresa+Filial

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao encontrar o arquivo com o codigo do grupo de empresas ³
//³ completo, retira os espacos em branco do codigo da empresa   ³
//³ para nova tentativa.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File( cBitmap )
	cBitmap := "LGRL" + AllTrim(SM0->M0_CODIGO) + SM0->M0_CODFIL+".BMP" // Empresa+Filial
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao encontrar o arquivo com o codigo da filial completo,  ³
//³ retira os espacos em branco do codigo da filial para nova    ³
//³ tentativa.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File( cBitmap )
	cBitmap := "LGRL"+SM0->M0_CODIGO + AllTrim(SM0->M0_CODFIL)+".BMP" // Empresa+Filial
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se ainda nao encontrar, retira os espacos em branco do codigo³
//³ da empresa e da filial simultaneamente para nova tentativa.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File( cBitmap )
	cBitmap := "LGRL" + AllTrim(SM0->M0_CODIGO) + AllTrim(SM0->M0_CODFIL)+".BMP" // Empresa+Filial
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao encontrar o arquivo por filial, usa o logo padrao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File( cBitmap )
	cBitmap := "LGRL"+SM0->M0_CODIGO+".BMP" // Empresa
EndIf

Return cBitmap
*/
