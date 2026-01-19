#include 'FileIO.ch'
#Include 'Protheus.ch'

#define nPosFilCod 1
#define nPosFilDsc 2

#define nPosDFil   1 
#define nPosDDsFil 2
#define nPosDCta   3
#define nPosDDsCta 4
#define nPosDVlr01 5
#define nPosDVlr03 6
#define nPosDVlr04 7
#define nPosDVlr05 8
#define nPosDVlr06 9
#define nPosDVlr20 10

#define nPosTCta   1
#define nPosTDsCta 2
#define nPosTVlr01 3
#define nPosTVlr03 4
#define nPosTVlr04 5
#define nPosTVlr05 6
#define nPosTVlr06 7
#define nPosTVlr20 8
        
User Function AATFR001()
Local cFileName := ""
Local cPerg     := "AATFR001"

Local aDados    := {}
Local aTotais   := {}

DbSelectArea("SN3")
DbSetOrder(1)

DbSelectArea("SN4")
DbSetOrder(1)

DbSelectArea("CT1")
DbSetOrder(1)

DbSelectArea("SM0")
DbSetOrder(1)
    
GeraX1(@cPerg)
If Pergunte(cPerg, .T.)

    Processa( { || LoadDados( @aDados, @aTotais) }, "AATFR001", "Carregando dados, aguarde....", .F. )
//    Processa( { || LoadData( @aDados, @aTotais) }, "AATFR001", "Carregando dados, aguarde....", .F. )
    Processa( { || cFileName := GetWorkSheet( aDados, aTotais ) } , "AATFR001", "Gerando planilha, aguarde....", .F. )
     
    If (CpyS2T("\system\"+cFileName, Alltrim(GetTempPath())))
        fErase(cFileName)

        // Abre excell
        If !ApOleClient( 'MsExcel' )
           MsgAlert("O excel não foi encontrado. Arquivo " + cFileName + " gerado em " + GetTempPath() + ".", "MsExcel não encontrado" )
        Else
           oExcelApp := MsExcel():New()
           oExcelApp:WorkBooks:Open( GetTempPath()+cFileName )
           oExcelApp:SetVisible(.T.)
        EndIf
    Else
        MsgAlert("Não foi possivel criar o arquivo " + cFileName + " no cliente no diretório " + GetTempPath() + ". Por favor, contacte o suporte.", "Não foi possivel criar Planilha." )
    EndIf

EndIf

Return Nil

Static Function LoadDados(aDados, aTotais)

Local oMeter
Local oText
Local oDlg
Local lEnd
Local cAliasQry 	:= GetNextAlias()
Local cAliasTRB 	:= GetNextAlias()
Local dDataSLD  	:= MV_PAR01
Local dAquIni		:= SToD("20140101")
Local dAquFim   	:= SToD("20141249")
Local cBemIni   	:= MV_PAR02
Local cItemIni  	:= MV_PAR03
Local cBemFim   	:= MV_PAR04
Local cItemFim  	:= MV_PAR05
Local cContaIni 	:= MV_PAR06
Local cContaFim 	:= MV_PAR07
Local cCCIni   	:= MV_PAR08
Local cCCFim   	:= MV_PAR09
Local cItCtbIni	:= MV_PAR10
Local cItCtbFim	:= MV_PAR11
Local cClvlIni		:= MV_PAR12
Local cClVlFim		:= MV_PAR13
Local cGrupoIni	:= "      "
Local cGrupoFim	:= "ZZZZZZ"
Local n_pagini 	:= 0
Local n_pagFim		:= 0
Local n_pagRes		:= 0
Local nTipoTotal	:= MV_PAR14
Local cTipoSLD		:= MV_PAR19
Local cChave		:= ""
Local cCond			:= ""
Local nCount		:= 0
Local aGerFiscal 	:= {}
Local aGerGerenci := {}
Local aGerIncenti := {}
Local nX          := 0
Local nTotal 	 	:= 0
Local cCabCond1 	:= ""
Local cQuery		:= ""
Local aSelFil     := {}
Local aSelClass   := AdmGetClas()
Local lTodasFil   := .F.

Local aValorFis   := {}
Local aValorGer   := {}
Local aValorInc   := {}
Local aTipo       := {}
Local cTipoFiscal := ATFXTpBem(1)
Local cTipoGerenc := ATFXTpBem(2)
Local cTipoIncent := ATFXTpBem(3)

Local lRealProv   := .T.

// Determina a moeda 01 
aSelMoed := {"01"}

// Identifica o tipo do relatorio
If nTipoTotal == 1 //Fiscal
	aTipo := ATFXTpBem(1,.T.)
ElseIf nTipoTotal == 2 //Gerencial
	aTipo := ATFXTpBem(2,.T.)
EndIf

// Identificacao das filiais que farao parte do relatorio
If mv_par17 == 1 .And. Len( aSelFil ) <= 0
    aSelFil := AdmGetFil(@lTodasFil)
    If Len( aSelFil ) <= 0
        Return Nil
    EndIf
Else
    aAreaSM0 := SM0->(GetArea())
    SM0->(DbSeek(cEmpAnt+mv_par15, .T.))
    While !SM0->(Eof()) .and. SM0->M0_CODIGO == cEmpAnt .and. SM0->M0_CODFIL <= mv_par16
        AAdd(aSelFil, SM0->M0_CODFIL )
        SM0->(DbSkip())
    End  
    SM0->(RestArea(aAreaSM0))    
EndIf

//Ordem do Arquivo
cChave := "FILIAL+CONTA+CCUSTO+CBASE+ITEM+TIPO+SEQ+SEQREAV+MOEDA"
cCabCond1 := OemToAnsi("Conta   : ") //"Conta   : "
cCpoEnt := "CONTA"

/*
 * VerificaÁ„o do campo para ativos de custo de provis„o
 */
DbSelectArea("SN3")
If SN3->(FieldPos("N3_ATFCPR")) > 0
	lRealProv := 2
EndIf

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Monta Arquivo Temporario para Impressao						 =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
ATFGERSLDM(oMeter,oText,oDlg,lEnd,cAliasTRB,dAquIni,dAquFim,dDataSLD,cBemIni,cBemFim,cItemIni,cItemFim,cContaIni,cContaFim,;
cCCIni,cCCFim,cItCtbIni,cItCtbFim,cClvlIni,cClVlFim,cGrupoIni,cGrupoFim,aSelMoed,aSelFil,lTodasFil,cChave,.T.,aTipo,Nil,Nil,cTipoSLD,aSelClass,lRealProv) },;
OemToAnsi(OemToAnsi("Criando Arquivo Temporario...")),; 
OemToAnsi("Posicao Valorizada dos Bens na Data"))

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ ø
//=Estrutura do Arquivo=
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ Ÿ
/*
FILIAL 
CBASE 
ITEM 
MOEDA	
CLASSIF 
TIPO 
DESC_SINT 
AQUISIC 
DTBAIXA 
DTSALDO 
CHAPA 
GRUPO 
CONTA 
CCUSTO 
SUBCTA 
CLVL 
QUANTD 
ORIGINAL 
AMPLIACAO 
ATUALIZ 
DEPRECACM
RESIDUAL 
CORRECACM 
CORDEPACM 
VLBAIXAS
*/
///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//=SeleÁ„o do arquivo agrupando por bem=
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
cQuery += " SELECT "
cQuery += " 	FILIAL, "
cQuery += cCpoEnt

cQuery += " FROM " + cAliasTRB
cQuery += " GROUP BY   "
cQuery += " 	FILIAL,  "
cQuery += cCpoEnt

cQuery := ChangeQuery(cQuery )
dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cAliasQry , .T. , .F.)

// Orderna de acordo com a Ordem do relatorio
(cAliasQry)->(dbGoTop())
While (cAliasQry)->(!EOF()) .And. !oReport:Cancel()
	
	///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//= Controla a quebra no 1o. nivel                                         =
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cFilQbr1 := (cAliasQry)->FILIAL
	
	cEntidade := (cAliasQry)->CONTA
	
	aValorFis 	:= {}
	aValorGer	:= {}
	aValorInc	:= {}
	
	If nTipoTotal == 1 .Or. nTipoTotal == 4
		aValorFis		:= TotalCtb(cAliasTRB,(cAliasQry)->FILIAL,1,cEntidade,cTipoFiscal)
	EndIf
	If nTipoTotal == 2 .Or. nTipoTotal == 4
		aValorGer		:= TotalCtb(cAliasTRB,(cAliasQry)->FILIAL,1,cEntidade,cTipoGerenc)
	EndIf
	If nTipoTotal == 3 .Or. nTipoTotal == 4
      aValorInc		:= TotalCtb(cAliasTRB,(cAliasQry)->FILIAL,1,cEntidade,cTipoIncent)
	EndIf
	
	If Empty(aValorFis) .And. Empty(aValorGer) .And. Empty(aValorInc)
		(cAliasQry)->(dbSkip())
		Loop
	EndIf
	
	
	cDescrFil:= GetAdvFval("SM0","M0_FILIAL",cEmpAnt + cFilQbr1 )
	
   /*
	If Len(aValorFis) > 0
		oTxtFiscal:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0037) } )//"TOTAL FISCAL "
		
		oTxtFiscal:Init()
		oTxtFiscal:PrintLine()
		oSecValores:Init()
		
		For nX := 1 To Len(aValorFis)
			cMoeda	:= aValorFis[nX][1]
			cSuf 	:= CValtoChar(Val( cMoeda ))
			oSecValores:Cell("SIMBMOEDA"):SetBlock( 	{ || SuperGetMV("MV_SIMB"+cSuf) } )
			oSecValores:Cell("N3_VORIG1"):SetBlock( 	{ || aValorFis[nX][2] } )
			oSecValores:Cell("N3_AMPLIA1"):SetBlock( 	{ || aValorFis[nX][3] } )
			oSecValores:Cell("VLATUALIZADO"):SetBlock(	{ || aValorFis[nX][4] } )
			oSecValores:Cell("N3_VRDACM1"):SetBlock( 	{ || aValorFis[nX][5] } )
			oSecValores:Cell("VLRESIDUAL"):SetBlock( 	{ || aValorFis[nX][6] } )
			oSecValores:Cell("N3_VRCDA1"):SetBlock( 	{ || aValorFis[nX][8] } )
			oSecValores:Cell("N3_VRCACM1"):SetBlock( 	{ || aValorFis[nX][7] } )
			oSecValores:PrintLine()
			
			///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ$ø
			//=Soma os totais da quebra=
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ$Ÿ
			nPos := aScan(aGerFiscal,{ |x| Alltrim(x[1]) == Alltrim(cMoeda)})
			If nPos == 0
				AAdd(aGerFiscal, { "", 0, 0, 0, 0, 0, 0, 0 } )
				nPos := Len(aGerFiscal)
				aGerFiscal[nPos][1] := cMoeda
			EndIf
			aGerFiscal[nPos][2] += aValorFis[nX][2]
			aGerFiscal[nPos][3] += aValorFis[nX][3]
			aGerFiscal[nPos][4] += aValorFis[nX][4]
			aGerFiscal[nPos][5] += aValorFis[nX][5]
			aGerFiscal[nPos][6] += aValorFis[nX][6]
			aGerFiscal[nPos][7] += aValorFis[nX][8]
			aGerFiscal[nPos][8] += aValorFis[nX][7]
		Next
		oTxtFiscal:Finish()
		oSecValores:Finish()
	EndIf
	
	
	If Len(aValorGer) > 0
		oTxtGerencial:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0038) } )//"TOTAL GERENCIAL "
		
		oTxtGerencial:Init()
		oTxtGerencial:PrintLine()
		oSecValores:Init()
		
		For nX := 1 To Len(aValorGer)
			cMoeda	:= aValorGer[nX][1]
			cSuf 	:= CValtoChar(Val( cMoeda ))
			oSecValores:Cell("SIMBMOEDA"):SetBlock( 	{ || SuperGetMV("MV_SIMB"+cSuf) } )
			oSecValores:Cell("N3_VORIG1"):SetBlock( 	{ || aValorGer[nX][2] } )
			oSecValores:Cell("N3_AMPLIA1"):SetBlock( 	{ || aValorGer[nX][3] } )
			oSecValores:Cell("VLATUALIZADO"):SetBlock(	{ || aValorGer[nX][4] } )
			oSecValores:Cell("N3_VRDACM1"):SetBlock( 	{ || aValorGer[nX][5] } )
			oSecValores:Cell("VLRESIDUAL"):SetBlock( 	{ || aValorGer[nX][6] } )
			oSecValores:Cell("N3_VRCDA1"):SetBlock( 	{ || aValorGer[nX][8] } )
			oSecValores:Cell("N3_VRCACM1"):SetBlock( 	{ || aValorGer[nX][7] } )
			oSecValores:PrintLine()
			
			///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ$ø
			//=Soma os totais da quebra=
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ$Ÿ
			nPos := aScan(aGerGerencial,{ |x| Alltrim(x[1]) == Alltrim(cMoeda)})
			If nPos == 0
				AAdd(aGerGerencial, { "", 0, 0, 0, 0, 0, 0, 0 } )
				nPos := Len(aGerGerencial)
				aGerGerencial[nPos][1] := cMoeda
			EndIf
			aGerGerencial[nPos][2] += aValorGer[nX][2]
			aGerGerencial[nPos][3] += aValorGer[nX][3]
			aGerGerencial[nPos][4] += aValorGer[nX][4]
			aGerGerencial[nPos][5] += aValorGer[nX][5]
			aGerGerencial[nPos][6] += aValorGer[nX][6]
			aGerGerencial[nPos][7] += aValorGer[nX][8]
			aGerGerencial[nPos][8] += aValorGer[nX][7]
			
		Next
		oTxtGerencial:Finish()
		oSecValores:Finish()
	EndIf
	
	If Len(aValorInc) > 0
		
		oTxtIncentivada:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0039) } )//"TOTAL INCENTIVADA "
		
		oTxtIncentivada:Init()
		oTxtIncentivada:PrintLine()
		oSecValores:Init()
		
		For nX := 1 To Len(aValorInc)
			cMoeda	:= aValorInc[nX][1]
			cSuf 	:= CValtoChar(Val( cMoeda ))
			oSecValores:Cell("SIMBMOEDA"):SetBlock( 	{ || SuperGetMV("MV_SIMB"+cSuf) } )
			oSecValores:Cell("N3_VORIG1"):SetBlock( 	{ || aValorInc[nX][2] } )
			oSecValores:Cell("N3_AMPLIA1"):SetBlock( 	{ || aValorInc[nX][3] } )
			oSecValores:Cell("VLATUALIZADO"):SetBlock(	{ || aValorInc[nX][4] } )
			oSecValores:Cell("N3_VRDACM1"):SetBlock( 	{ || aValorInc[nX][5] } )
			oSecValores:Cell("VLRESIDUAL"):SetBlock( 	{ || aValorInc[nX][6] } )
			oSecValores:Cell("N3_VRCDA1"):SetBlock( 	{ || aValorInc[nX][8] } )
			oSecValores:Cell("N3_VRCACM1"):SetBlock( 	{ || aValorInc[nX][7] } )
			oSecValores:PrintLine()
			
			///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ$ø
			//=Soma os totais da quebra=
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ$Ÿ
			nPos := aScan(aGerIncentivada,{ |x| Alltrim(x[1]) == Alltrim(cMoeda)})
			If nPos == 0
				AAdd(aGerIncentivada, { "", 0, 0, 0, 0, 0, 0, 0 } )
				nPos := Len(aGerIncentivada)
				aGerIncentivada[nPos][1] := cMoeda
			EndIf
			aGerIncentivada[nPos][2] += aValorInc[nX][2]
			aGerIncentivada[nPos][3] += aValorInc[nX][3]
			aGerIncentivada[nPos][4] += aValorInc[nX][4]
			aGerIncentivada[nPos][5] += aValorInc[nX][5]
			aGerIncentivada[nPos][6] += aValorInc[nX][6]
			aGerIncentivada[nPos][7] += aValorInc[nX][8]
			aGerIncentivada[nPos][8] += aValorInc[nX][7]
		Next
		oTxtIncentivada:Finish()
		oSecValores:Finish()
	EndIf
	
	oTxtSubtotal:Init()
	oTxtSubtotal:PrintLine()
	*/
	(cAliasQry)->(dbSKip())
EndDo

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Efetua a impressao da totalizacao na quebra do segundo nivel        =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
/*
If Len(aGerFiscal) > 0 .Or. Len(aGerGerencial) > 0  .Or. Len(aGerIncentivada) > 0
	oReport:SkipLine()
	oReport:ThinLine()
	oTxtTotGer:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0040) } ) // "* * *   T O T A L   G E R A L   * * *"
	
	oTxtTotGer:Init()
	oTxtTotGer:PrintLine()
	
	If Len(aGerFiscal) > 0
		oTxtFiscal:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0037) } )//"TOTAL FISCAL "
		oTxtFiscal:Init()
		oTxtFiscal:PrintLine()
		
		oTotalGeral:Init()
		For nX := 1 To Len(aGerFiscal)
			cMoeda	:= aGerFiscal[nX][1]
			cSuf 	:= CValtoChar(Val( cMoeda ))
			
			oTotalGeral:Cell("SIMBMOEDA"):SetBlock( 	{ || SuperGetMV("MV_SIMB"+cSuf) } )
			oTotalGeral:Cell("N3_VORIG1"):SetBlock( 	{ || aGerFiscal[nX][2] } )
			oTotalGeral:Cell("N3_AMPLIA1"):SetBlock( 	{ || aGerFiscal[nX][3] } )
			oTotalGeral:Cell("VLATUALIZADO"):SetBlock({ || aGerFiscal[nX][4] } )
			oTotalGeral:Cell("N3_VRDACM1"):SetBlock( 	{ || aGerFiscal[nX][5] } )
			oTotalGeral:Cell("VLRESIDUAL"):SetBlock( 	{ || aGerFiscal[nX][6] } )
			oTotalGeral:Cell("N3_VRCDA1"):SetBlock( 	{ || aGerFiscal[nX][7] } )
			oTotalGeral:Cell("N3_VRCACM1"):SetBlock( 	{ || aGerFiscal[nX][8] } )
			
			oTotalGeral:PrintLine()
		Next
		oTotalGeral:Finish()
	EndIf
	
	If Len(aGerGerencial) > 0
		oTxtGerencial:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0038) } ) //"TOTAL GERENCIAL "
		oTxtGerencial:Init()
		oTxtGerencial:PrintLine()
		
		oTotalGeral:Init()
		For nX := 1 To Len(aGerGerencial)
			cMoeda	:= aGerGerencial[nX][1]
			cSuf 	:= CValtoChar(Val( cMoeda ))
			
			oTotalGeral:Cell("SIMBMOEDA"):SetBlock( 	{ || SuperGetMV("MV_SIMB"+cSuf) } )
			oTotalGeral:Cell("N3_VORIG1"):SetBlock( 	{ || aGerGerencial[nX][2] } )
			oTotalGeral:Cell("N3_AMPLIA1"):SetBlock( 	{ || aGerGerencial[nX][3] } )
			oTotalGeral:Cell("VLATUALIZADO"):SetBlock({ || aGerGerencial[nX][4] } )
			oTotalGeral:Cell("N3_VRDACM1"):SetBlock( 	{ || aGerGerencial[nX][5] } )
			oTotalGeral:Cell("VLRESIDUAL"):SetBlock( 	{ || aGerGerencial[nX][6] } )
			oTotalGeral:Cell("N3_VRCDA1"):SetBlock( 	{ || aGerGerencial[nX][7] } )
			oTotalGeral:Cell("N3_VRCACM1"):SetBlock( 	{ || aGerGerencial[nX][8] } )
			
			oTotalGeral:PrintLine()
		Next
		oTotalGeral:Finish()
	EndIf
	
	If Len(aGerIncentivada) > 0
		oTxtIncentivada:Cell("TEXTO"):SetBlock( { || OemToAnsi(STR0039) } )//"TOTAL INCENTIVADA "
		oTxtIncentivada:Init()
		oTxtIncentivada:PrintLine()
		
		oTotalGeral:Init()
		For nX := 1 To Len(aGerIncentivada)
			cMoeda	:= aGerIncentivada[nX][1]
			cSuf 	:= CValtoChar(Val( cMoeda ))
			
			oTotalGeral:Cell("SIMBMOEDA"):SetBlock( 	{ || SuperGetMV("MV_SIMB"+cSuf) } )
			oTotalGeral:Cell("N3_VORIG1"):SetBlock( 	{ || aGerIncentivada[nX][2] } )
			oTotalGeral:Cell("N3_AMPLIA1"):SetBlock( 	{ || aGerIncentivada[nX][3] } )
			oTotalGeral:Cell("VLATUALIZADO"):SetBlock({ || aGerIncentivada[nX][4] } )
			oTotalGeral:Cell("N3_VRDACM1"):SetBlock( 	{ || aGerIncentivada[nX][5] } )
			oTotalGeral:Cell("VLRESIDUAL"):SetBlock( 	{ || aGerIncentivada[nX][6] } )
			oTotalGeral:Cell("N3_VRCDA1"):SetBlock( 	{ || aGerIncentivada[nX][7] } )
			oTotalGeral:Cell("N3_VRCACM1"):SetBlock( 	{ || aGerIncentivada[nX][8] } )
			
			oTotalGeral:PrintLine()
			
		Next
		oTotalGeral:Finish()
	EndIf
	oTxtTotGer:Finish()
EndIf
*/
(cAliasTRB)->(dbCloseArea())
(cAliasQry)->(dbCloseArea())
MSErase(cAliasTRB)

Return Nil

Static Function LoadData(aDados, aTotais)
//Local cTipo     := ""
Local nPos      := 0
Local aSelFil   := {}
Local aEmpFil   := {}
Local cFiliais  := ""
Local lTodasFil := .F.
Local nLen      := 0
Local aAreaSM0  := SM0->(GetArea())
Local i := 0

    ProcRegua(0)

    aDados  := {}
    aTotais := {}

    If mv_par17 == 1 .And. Len( aSelFil ) <= 0
        aSelFil := AdmGetFil(@lTodasFil)
        If Len( aSelFil ) <= 0
            Return Nil
        EndIf
    EndIf
    
    If !Empty(aSelFil)
        nLen := Len(aSelFil)
        For i := 1 To nLen
            SM0->(DbSeek(cEmpAnt+aSelFil[i]))
            AAdd(aEmpFil, { SM0->M0_CODFIL, SM0->M0_FILIAL } )
        Next
    Else
        SM0->(DbSeek(cEmpAnt+mv_par15, .T.))
        While !SM0->(Eof()) .and. SM0->M0_CODIGO == cEmpAnt .and. SM0->M0_CODFIL <= mv_par16
            AAdd(aEmpFil, { SM0->M0_CODFIL, SM0->M0_FILIAL } )
            SM0->(DbSkip())
        End  
    EndIf    

    SM0->(RestArea(aAreaSM0))

    For i := 1 To Len(aEmpFil)
        If Len(aEmpFil) == 1
            cFiliais := AllTrim(aEmpFil[i][1])
        Else
            If Empty(cFiliais)
                cFiliais += AllTrim(aEmpFil[i][1]) + "'"
            ElseIf i == Len(aEmpFil)
                cFiliais += ", '" + AllTrim(aEmpFil[i][1])
            Else
                cFiliais += ", '" + AllTrim(aEmpFil[i][1]) + "'"
            EndIf
        EndIf
    Next

    //cTipo := Iif(mv_par14==1, "01", "10")

    If mv_par14==1
        BeginSql Alias 'SN4TMP'
        
            select SN4.N4_FILIAL,  SN4.N4_CBASE,  SN4.N4_ITEM,    SN4.N4_TIPO,  SN4.N4_CONTA, CT1.CT1_DESC01, 
                   SN4.N4_OCORR,   SN4.N4_MOTIVO, SN4.N4_TIPOCNT, SN4.N4_DATA,  SN4.N4_VLROC1
              from %table:SN4% SN4
              join %table:CT1% CT1
                on CT1.CT1_FILIAL = %xFilial:CT1%
               and CT1.CT1_CONTA  = SN4.N4_CONTA
			      and CT1.%NotDel%
             where SN4.N4_FILIAL  in ( %Exp:cFiliais% )
               and SN4.N4_TIPO    = '01'
               and SN4.N4_OCORR   in ( '01', '03', '04', '05', '06' )
		 	      and SN4.N4_DATA    <=  %Exp:mv_par01%
               and SN4.N4_CBASE   between %Exp:mv_par02% and %Exp:mv_par04%
               and SN4.N4_ITEM    between %Exp:mv_par03% and %Exp:mv_par05%
               and SN4.N4_CONTA   between %Exp:mv_par06% and %Exp:mv_par07%
               and SN4.N4_CCUSTO  between %Exp:mv_par08% and %Exp:mv_par09%
               and SN4.N4_SUBCTA  between %Exp:mv_par10% and %Exp:mv_par11%
               and SN4.N4_CLVL    between %Exp:mv_par12% and %Exp:mv_par13%
               and SN4.%NotDel% 
          order by SN4.N4_FILIAL, SN4.N4_CBASE, SN4.N4_ITEM, SN4.N4_OCORR, SN4.N4_CONTA, CT1.CT1_DESC01, SN4.N4_MOTIVO
        		
        EndSql 
    Else 
        BeginSql Alias 'SN4TMP'
        
            select SN4.N4_FILIAL,  SN4.N4_CBASE,  SN4.N4_ITEM,    SN4.N4_TIPO,  SN4.N4_CONTA, CT1.CT1_DESC01, 
                   SN4.N4_OCORR,   SN4.N4_MOTIVO, SN4.N4_TIPOCNT, SN4.N4_DATA,  SN4.N4_VLROC1
              from %table:SN4% SN4
              join %table:CT1% CT1
                on CT1.CT1_FILIAL = %xFilial:CT1%
               and CT1.CT1_CONTA  = SN4.N4_CONTA
			      and CT1.%NotDel%
             where SN4.N4_FILIAL  in ( %Exp:cFiliais% )
               and SN4.N4_TIPO    = '10'
               and (SN4.N4_OCORR   in ( '01', '03', '04', '05') or (SN4.N4_OCORR in ('06', '20') and SN4.N4_TIPOCNT = '4'))
		 	      and SN4.N4_DATA    <=  %Exp:mv_par01%
               and SN4.N4_CBASE   between %Exp:mv_par02% and %Exp:mv_par04%
               and SN4.N4_ITEM    between %Exp:mv_par03% and %Exp:mv_par05%
               and SN4.N4_CONTA   between %Exp:mv_par06% and %Exp:mv_par07%
               and SN4.N4_CCUSTO  between %Exp:mv_par08% and %Exp:mv_par09%
               and SN4.N4_SUBCTA  between %Exp:mv_par10% and %Exp:mv_par11%
               and SN4.N4_CLVL    between %Exp:mv_par12% and %Exp:mv_par13%
               and SN4.%NotDel% 
          order by SN4.N4_FILIAL, SN4.N4_CBASE, SN4.N4_ITEM, SN4.N4_OCORR, SN4.N4_CONTA, CT1.CT1_DESC01, SN4.N4_MOTIVO
        		
        EndSql 
    EndIf
	 IncProc()
	 
    If mv_par18 == 1 // Imprimie Listagem
        nLen := SN4TMP->(fCount())
        For i := 1 To nLen
            AAdd(aDados, SN4TMP->(FieldName(i)))
        Next
        AAdd(aTotais, aDados)
        
        While !SN4TMP->(Eof())
            aDados := {}
            For i := 1 To nLen
                AAdd(aDados, SN4TMP->(FieldGet(i)))
            Next
            AAdd(aTotais, aDados)
            
            IncProc()
            SN4TMP->(DbSkip())
        End
        aDados := {}
        aSort(aTotais,,,{|X, Y| X[nPosTCta] <= Y[nPosTCta] })
    Else 
        While !SN4TMP->(Eof())
    
            SN3->(DbSeek(SN4TMP->N4_FILIAL + SN4TMP->N4_CBASE + SN4TMP->N4_ITEM + SN4TMP->N4_TIPO))

            If Empty(aDados) .or. ( nPos := aScan( aDados, { |aMat| aMat[nPosDFil] == SN4TMP->N4_FILIAL .and. aMat[nPosDCta] == SN4TMP->N4_CONTA } ) ) = 0
                nPos := aScan(aEmpFil, { |aMat| AllTrim(aMat[nPosFilCod]) == AllTrim(SN4TMP->N4_FILIAL) } )
                AAdd( aDados, { SN4TMP->N4_FILIAL, AllTrim(aEmpFil[nPos][nPosFilDsc]), SN4TMP->N4_CONTA, SN4TMP->CT1_DESC01, 0, 0, 0, 0, 0 } )
                nPos := Len(aDados)
            EndIf

            If SN4TMP->N4_OCORR == '01'
                aDados[nPos][nPosDVlr01] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR == '03'
                aDados[nPos][nPosDVlr03] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR == '04'
                aDados[nPos][nPosDVlr04] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR == '05'
                aDados[nPos][nPosDVlr05] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR $ '06|20'
                aDados[nPos][nPosDVlr06] += SN4TMP->N4_VLROC1
            EndIf
        
            If SN4TMP->N4_OCORR == '01' .and. SN4TMP->N4_MOTIVO == '01' .and. SN4TMP->N4_TIPOCNT = '1' //$ '1|4'
                aDados[nPos][nPosDVlr05] -= SN4TMP->N4_VLROC1
            EndIf

            If Empty(aTotais) .or. ( nPos := aScan( aTotais, {|aMat| aMat[nPosTCta] == SN4TMP->N4_CONTA } ) ) == 0
                AAdd( aTotais, { SN4TMP->N4_CONTA, SN4TMP->CT1_DESC01, 0, 0, 0, 0, 0 } )
                nPos := Len(aTotais)
            EndIf
        
            If SN4TMP->N4_OCORR == '01'
                aTotais[nPos][nPosTVlr01] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR == '03'
                aTotais[nPos][nPosTVlr03] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR == '04'
                aTotais[nPos][nPosTVlr04] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR == '05'
                aTotais[nPos][nPosTVlr05] += SN4TMP->N4_VLROC1
            ElseIf  SN4TMP->N4_OCORR $ '06|20'
                aTotais[nPos][nPosTVlr06] += SN4TMP->N4_VLROC1
            EndIf
        
            If SN4TMP->N4_OCORR == '01' .and. SN4TMP->N4_MOTIVO == '01' .and. SN4TMP->N4_TIPOCNT = '1' //$ '1|4'
                aTotais[nPos][nPosTVlr05] -= SN4TMP->N4_VLROC1
            EndIf

            IncProc()
            SN4TMP->(DbSkip())
        End
        aSort(aDados,,,{|X, Y| X[nPosDFil]+X[nPosDCta] <= Y[nPosDFil]+Y[nPosDCta] })
        aSort(aTotais,,,{|X, Y| X[nPosTCta] <= Y[nPosTCta] })
    EndIf    

    SN4TMP->(DbCloseArea())


Return Nil

Static Function GetWorkSheet( aDados, aTotal )
Local cXml       := ""
Local i          := 0
Local nLen       := 0
Local j          := 0
Local nLin       := 0
Local aPosTotal  := {}
Local cCreate    := AllTrim( Str( Year( dDataBase ) ) ) + "-" + AllTrim( Str( Month( dDataBase ) ) ) + "-" + AllTrim( Str( Day( dDataBase ) ) ) + "T" + SubStr( Time(), 1, 2 ) + ":" + SubStr( Time(), 4, 2 ) + ":" + SubStr( Time(), 7, 2 ) + "Z" // string de data no formato <Ano>-<Mes>-<Dia>T<Hora>:<Minuto>:<Segundo>Z
Local nPosIni    := 0
Local aPosTotal  := {}
Local cQuebra    := ""
	
Local nHandle    := 0
Local cFileName  := CriaTrab(,.F.)+".xml"

If !( nHandle := FCreate( cFileName, FC_NORMAL ) ) != -1
    MsgAlert("Não foi possivel criar a planilha [" + cFileName + "]. Por favor, verifique se existe espaço em disco ou você possui pemissão de escrita no diretório \system\", "Erro de criação de arquivo")
    Return Nil
EndIf

ProcRegua(0)
IncProc()

cXml := '<?xml version="1.0"?>' + CRLF
cXml += '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet" xmlns:html="http://www.w3.org/TR/REC-html40">' + CRLF
cXml += ' <DocumentProperties xmlns="urn:schemas-microsoft-com:office:office">' + CRLF
cXml += '  <Author>' + AllTrim(SubStr(cUsuario, 7, 15)) + '</Author>' + CRLF
cXml += '  <LastAuthor>' + AllTrim(SubStr(cUsuario, 7, 15)) + '</LastAuthor>' + CRLF
cXml += '  <Created>' + cCreate + '</Created>' + CRLF
cXml += '  <Version>14.0</Version>' + CRLF
cXml += ' </DocumentProperties>' + CRLF
cXml += ' <OfficeDocumentSettings xmlns="urn:schemas-microsoft-com:office:office">' + CRLF
cXml += '  <AllowPNG/>' + CRLF
cXml += ' </OfficeDocumentSettings>' + CRLF
cXml += ' <ExcelWorkbook xmlns="urn:schemas-microsoft-com:office:excel">' + CRLF
cXml += '  <WindowHeight>8460</WindowHeight>' + CRLF
cXml += '  <WindowWidth>20420</WindowWidth>' + CRLF
cXml += '  <WindowTopX>120</WindowTopX>' + CRLF
cXml += '  <WindowTopY>140</WindowTopY>' + CRLF
cXml += '  <TabRatio>600</TabRatio>' + CRLF
cXml += '  <ProtectStructure>False</ProtectStructure>' + CRLF
cXml += '  <ProtectWindows>False</ProtectWindows>' + CRLF
cXml += ' </ExcelWorkbook>' + CRLF

cXml += ' <Styles>' + CRLF
cXml += '  <Style ss:ID="Default" ss:Name="Normal">' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="Header">' + CRLF
cXml += '   <Alignment ss:Horizontal="Center" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Borders>' + CRLF
cXml += '    <Border ss:Position="Bottom" ss:LineStyle="Continuous" ss:Weight="2"/>' + CRLF
cXml += '   </Borders>' + CRLF
cXml += '   <Font ss:FontName="Courier New" x:Family="Modern" ss:Size="8" ss:Color="#FFFFFF" ss:Bold="1"/>' + CRLF
cXml += '   <Interior ss:Color="#000000" ss:Pattern="Solid"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="FooterLeft">' + CRLF
cXml += '   <Alignment ss:Horizontal="Left" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '   <Interior ss:Color="#808080" ss:Pattern="Solid"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="FooterRight">' + CRLF
cXml += '   <Alignment ss:Horizontal="Right" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '   <Interior ss:Color="#808080" ss:Pattern="Solid"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="FooterCurrency" ss:Parent="FooterRight">' + CRLF
cXml += '   <NumberFormat ss:Format="_(* #,##0.00_);_(* \(#,##0.00\);_(* &quot;-&quot;??_);_(@_)"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="HardLeft">' + CRLF
cXml += '   <Alignment ss:Horizontal="Left" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '   <Interior ss:Color="#969696" ss:Pattern="Solid"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="HardRight">' + CRLF
cXml += '   <Alignment ss:Horizontal="Right" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '   <Interior ss:Color="#969696" ss:Pattern="Solid"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="SoftLeft">' + CRLF
cXml += '   <Alignment ss:Horizontal="Left" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="SoftLeftDate">' + CRLF
cXml += '   <Alignment ss:Horizontal="Left" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '   <NumberFormat ss:Format="Short Date"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="SoftRight">' + CRLF
cXml += '   <Alignment ss:Horizontal="Right" ss:Vertical="Bottom"/>' + CRLF
cXml += '   <Font ss:FontName="Courier New" ss:Size="8"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="Currency" ss:Parent="SoftRight">' + CRLF 
cXml += '   <NumberFormat ss:Format="_(* #,##0.00_);_(* \(#,##0.00\);_(* &quot;-&quot;??_);_(@_)"/>' + CRLF
cXml += '  </Style>' + CRLF
cXml += '  <Style ss:ID="DefaultDateTime" ss:Parent="Default">' + CRLF
cXml += '   <NumberFormat ss:Format="Short Date"/>" + CRLF
cXml += '  </Style>  + CRLF
cXml += ' </Styles>' + CRLF

cXml += ' <Worksheet ss:Name="Relatorio_Suporte">' + CRLF
cXml += '  <Table x:FullColumns="1" x:FullRows="1" ss:DefaultColumnWidth="45" ss:DefaultRowHeight="10">' + CRLF
FWrite(nHandle, cXml)

If mv_par18 == 1 .and. !Empty(aTotal)
    cXml := ''
    For i := 1 To Len(aTotal[1])
        cXml += '   <Column ss:AutoFitWidth="0" ss:Width="86"/>' + CRLF
    Next
    FWrite(nHandle, cXml)

    For i := 1 To Len(aTotal)
        cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
        For j := 1 To Len(aTotal[i])
            cXml += '    ' +  FS_GetCell( aTotal[i][j] ) + CRLF
        Next
        cXml += '   </Row>' + CRLF
        FWrite(nHandle, cXml)
    Next
    
ElseIf mv_par18 == 2
    cXml := '   <Column ss:AutoFitWidth="0" ss:Width="14"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="100"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="200"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="100"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="200"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="86"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="86"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="86"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="86"/>' + CRLF
    cXml += '   <Column ss:AutoFitWidth="0" ss:Width="86"/>' + CRLF
    FWrite(nHandle, cXml)

    // Primeira Linha em branco
    FWrite(nHandle, XmlWhiteLine())
    nLin++

    // Imprime Data
    cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
    cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
    cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">Data</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="SoftLeftDate"><Data ss:Type="DateTime">' + SubStr(DToS(mv_par01), 1, 4) + "-" + SubStr(DToS(mv_par01), 5, 2) + "-" + SubStr(DToS(mv_par01), 7, 2) + 'T00:00:00.000</Data></Cell>' + CRLF
    cXml += '   </Row>' + CRLF
    FWrite(nHandle, cXml)
    nLin++

    // Linha em branco
    FWrite(nHandle, XmlWhiteLine())
    nLin++

    // Cabecalho
    cXml := '   <Row ss:AutoFitHeight="0" ss:Height="11">' + CRLF
    cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">Filial</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">Nome</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">Conta Contabil</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">Descricao</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">01-Baixa</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">03-Trasnf. De</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">04-Transf. Para</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">05-Custo Aquisic.</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">06-Depreciacao</Data></Cell>' + CRLF
    cXml += '   </Row>' + CRLF
    FWrite(nHandle, cXml)
    nLin++

    nLen := Len(aDados)
    For i := 1 To nLen
        If cQuebra <> aDados[i][nPosDFil]
            If !Empty(cQuebra)
                // Imprime Rodape com formula
                cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
                cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterLeft"><Data ss:Type="String">TOTAL</Data></Cell>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
                cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
                cXml += '   </Row>' + CRLF

                FWrite(nHandle, cXml)
                nLin++
            
                AAdd(aPosTotal, nLin)
            
            EndIf
        
            nPosIni := nLin+1
            cQuebra := aDados[i][nPosDFil]

        EndIf

        cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
        cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
        cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">'  + aDados[i][nPosDFil] + '</Data></Cell>' + CRLF // Filial
        cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">'  + aDados[i][nPosDDsFil] + '</Data></Cell>' + CRLF // Descricap Filial
        cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">'  + aDados[i][nPosDCta] + '</Data></Cell>' + CRLF // Conta
        cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">'  + aDados[i][nPosDDsCta] + '</Data></Cell>' + CRLF // Descricao Cta
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aDados[i][nPosDVlr01])) + '</Data></Cell>' + CRLF // Vlr01
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aDados[i][nPosDVlr03])) + '</Data></Cell>' + CRLF // Vlr03
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aDados[i][nPosDVlr04])) + '</Data></Cell>' + CRLF // Vlr04
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aDados[i][nPosDVlr05])) + '</Data></Cell>' + CRLF // Vlr05
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aDados[i][nPosDVlr06])) + '</Data></Cell>' + CRLF // Vlr06
        cXml += '   </Row>' + CRLF
        FWrite(nHandle, cXml)
        nLin++

    Next

    // Imprime Rodape com formula
    If nLen > 0
        // Imprime Rodape com formula
        cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
        cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"><Data ss:Type="String">TOTAL</Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '   </Row>' + CRLF
    
        FWrite(nHandle, cXml)
        nLin++
        AAdd(aPosTotal, nLin)
    
        FWrite(nHandle, XmlWhiteLine())
        nLin++

        // Imprime Tototal Geral
        cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
        cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterLeft"><Data ss:Type="String">TOTAL GERAL</Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=' + SumAmount(aPosTotal, nLin) + '"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=' + SumAmount(aPosTotal, nLin) + '"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=' + SumAmount(aPosTotal, nLin) + '"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=' + SumAmount(aPosTotal, nLin) + '"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=' + SumAmount(aPosTotal, nLin) + '"><Data ss:Type="Number"></Data></Cell>' + CRLF
        cXml += '   </Row>' + CRLF
        FWrite(nHandle, cXml)
        nLin++
            
    Endif

    // Linha em branco
    FWrite(nHandle, XmlWhiteLine())
    nLin++
    FWrite(nHandle, XmlWhiteLine())
    nLin++

    // Imprime Total por Conta
    // Cabecalho
    cXml := '   <Row ss:AutoFitHeight="0" ss:Height="11">' + CRLF
    cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"/>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"/>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">Conta Contabil</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">Descricao</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">01-Baixa</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">03-Trasnf. De</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">04-Transf. Para</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">05-Custo Aquisic.</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="Header"><Data ss:Type="String">06-Depreciacao</Data></Cell>' + CRLF
    cXml += '   </Row>' + CRLF
    FWrite(nHandle, cXml)
    nLin++

    nPosIni := nLin+1
    nLen := Len(aTotal)
    For i := 1 To nLen

        cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
        cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
        cXml += '    <Cell ss:StyleID="SoftLeft"/>' + CRLF 
        cXml += '    <Cell ss:StyleID="SoftLeft"/>' + CRLF 
        cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">'  + aTotal[i][nPosTCta] + '</Data></Cell>' + CRLF // Conta
        cXml += '    <Cell ss:StyleID="SoftLeft"><Data ss:Type="String">'  + aTotal[i][nPosTDsCta] + '</Data></Cell>' + CRLF // Descricao Cta
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aTotal[i][nPosTVlr01])) + '</Data></Cell>' + CRLF // Vlr01
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aTotal[i][nPosTVlr03])) + '</Data></Cell>' + CRLF // Vlr03
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aTotal[i][nPosTVlr04])) + '</Data></Cell>' + CRLF // Vlr04
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aTotal[i][nPosTVlr05])) + '</Data></Cell>' + CRLF // Vlr05
        cXml += '    <Cell ss:StyleID="Currency"><Data ss:Type="Number">' + AllTrim(Str(aTotal[i][nPosTVlr06])) + '</Data></Cell>' + CRLF // Vlr06
        cXml += '   </Row>' + CRLF

        FWrite(nHandle, cXml)
        nLin++
    
    Next

    cXml := '   <Row ss:AutoFitHeight="0">' + CRLF
    cXml += '    <Cell ss:StyleID="Default"/>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterLeft"/>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterLeft"><Data ss:Type="String">TOTAL GERAL</Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
    cXml += '    <Cell ss:StyleID="FooterCurrency" ss:Formula="=SUM(R[-' + AllTrim(Str(nLin-nPosIni+1)) + ']C:R[-1]C)"><Data ss:Type="Number"></Data></Cell>' + CRLF
    cXml += '   </Row>' + CRLF

    FWrite(nHandle, cXml)
    nLin++
EndIf

cXml := '  </Table>' + CRLF
cXml += '  <WorksheetOptions xmlns="urn:schemas-microsoft-com:office:excel">' + CRLF
cXml += '   <PageSetup>' + CRLF
cXml += '    <Header x:Margin="0.4921259845"/>' + CRLF
cXml += '    <Footer x:Margin="0.4921259845"/>' + CRLF
cXml += '    <PageMargins x:Bottom="0.984251969" x:Left="0.78740157499999996" x:Right="0.78740157499999996" x:Top="0.984251969"/>' + CRLF
cXml += '   </PageSetup>' + CRLF
cXml += '   <Unsynced/>' + CRLF
cXml += '   <Print>' + CRLF
cXml += '    <ValidPrinterInfo/>' + CRLF
cXml += '    <PaperSizeIndex>9</PaperSizeIndex>' + CRLF
cXml += '    <HorizontalResolution>600</HorizontalResolution>' + CRLF
cXml += '    <VerticalResolution>600</VerticalResolution>' + CRLF
cXml += '   </Print>' + CRLF
cXml += '   <PageLayoutZoom>0</PageLayoutZoom>' + CRLF
cXml += '   <Selected/>' + CRLF
cXml += '   <DoNotDisplayGridlines/>' + CRLF
cXml += '   <Panes>' + CRLF
cXml += '    <Pane>' + CRLF
cXml += '     <Number>3</Number>' + CRLF
cXml += '     <ActiveRow>1</ActiveRow>' + CRLF
cXml += '     <ActiveCol>1</ActiveCol>' + CRLF
cXml += '    </Pane>' + CRLF
cXml += '   </Panes>' + CRLF
cXml += '   <ProtectObjects>False</ProtectObjects>' + CRLF
cXml += '   <ProtectScenarios>False</ProtectScenarios>' + CRLF
cXml += '  </WorksheetOptions>' + CRLF
cXml += ' </Worksheet>' + CRLF
cXml += '</Workbook>' + CRLF

FWrite(nHandle, cXml)
cXml := ""
FClose(nHandle)

Return cFileName


Static Function FS_GetCell( xVar )
Local cRet  := ""
Local cType := ValType(xVar)

If cType == "U"
	cRet := '<Cell><Data ss:Type="General"></Data></Cell>'
ElseIf cType == "C"
	cRet := '<Cell><Data ss:Type="String">' + Format( xVar ) + '</Data></Cell>'
ElseIf cType == "N"
	cRet := '<Cell><Data ss:Type="Number">' + AllTrim( Str( xVar ) ) + '</Data></Cell>'
ElseIf cType == "D"
	xVar := DToS( xVar )
	cRet := '<Cell ss:StyleID="DefaultDateTime">' + Iif( Empty(xVar), '', '<Data ss:Type="DateTime">' + SubStr(xVar, 1, 4) + '-' + SubStr(xVar, 5, 2) + '-' + SubStr(xVar, 7, 2) + 'T00:00:00.000</Data>' ) + '</Cell>'
Else
	cRet := '<Cell><Data ss:Type="Boolean">' + Iif ( xVar , '=VERDADEIRO' ,  '=FALSO' ) + '</Data></Cell>'
EndIf

Return cRet

Static Function Format( cVar )
Local nLen := 0
Local i    := 0
Local aPad := { { '?', 'a' }, { '·' , 'a' }, { '?', 'a' }, { '?', 'a' }, ;
                { '?', 'A' }, { '¡' , 'A' }, { '¬', 'A' }, { '?', 'A' }, ;
                { 'È', 'e' }, { 'Í' , 'e' }, { 'Î', 'e' }, ;
                { '?', 'E' }, { ' ' , 'E' }, { 'À', 'E' }, ;
                { 'Ì', 'i' }, { 'Ó' , 'i' }, { 'Ô', 'i' }, ; 
                { '?', 'o' }, { 'Û' , 'o' }, { 'Ù', 'o' }, { '?', 'o' },;
                { '?', 'O' }, { '?' , 'O' }, { '?', 'O' }, { '÷', 'O' },;
                { '?', 'u' }, { '?' , 'u' }, { '¸', 'u' }, ;
                { '?', 'U' }, { '?' , 'U' }, { '?', 'U' }, ;
                { 'Á', 'c' }, ;
                { '«', 'C' }, ;
                { '&', '' } }
                
nLen := Len(aPad)
For i := 1 To nLen
   cVar := StrTran(cVar, aPad[i][1], aPad[i][2])
Next
Return AllTrim(cVar)

Static Function SumAmount(aPosTotal, nLin)
Local cFormula := "SUM("
Local i := 0
nLin++

For i := 1 To Len(aPosTotal)
    cFormula += Iif(i>1, ",", "") + "R[-" + AllTrim(Str(nLin-aPosTotal[i])) + "]C"
Next

cFormula += ")"
Return cFormula

Static Function XmlWhiteLine()
Return '   <Row ss:AutoFitHeight="0"/>' + CRLF

Static Function GeraX1(cPerg)
Local aArea := GetArea()
cPerg := PadR(cPerg, Len(SX1->X1_GRUPO))

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

If !SX1->(DbSeek(cPerg))
  //PutSX1( cGrupo, cOrdem, cPergunt,                         cPerSpa, cPerEng, cVar,     cTipo, nTam, nDec, nPresel, cGSC, cValid, cF3,    cGrpSxg,    cPyme, cVar01,    cDef01,    cDefSpa1, cDefEng1, cCnt01, cDef02,      cDefSpa2, cDefEng2, cDef03, cDefSpa3, cDefEng3, cDef04, cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor,                                                                  aHelpEng, aHelpSpa, cHelp )
  //                         123456789012345678901234567890                                                                                                                                                                                                                                                                          123456789012345678901234567890    123456789012345678901234567890    123456789012345678901234567890
    PutSX1( cPerg,  "01",   "Data do Saldo?                ", "",      "",      "mv_ch1", "D",   08,   00,   00,      "G",  "",     "",     "",         "S",   "mv_par01", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a data do saldo.      ", "                              ", "                              "}, {""},     {""},     "" )
    PutSX1( cPerg,  "02",   "Codigo base de?               ", "",      "",      "mv_ch2", "C",   10,   00,   00,      "G",  "",     "SN1",  "",         "S",   "mv_par02", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o codigo base inicial ", "do bem.                       ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "03",   "Item de?                      ", "",      "",      "mv_ch3", "C",   04,   00,   00,      "G",  "",     "",     "",         "S",   "mv_par03", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o item inicial do bem.", "                              ", "                              "}, {""},     {""},     "" )
    PutSX1( cPerg,  "04",   "Codigo base ate?              ", "",      "",      "mv_ch4", "C",   10,   00,   00,      "G",  "",     "SN1",  "",         "S",   "mv_par04", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o codigo base final do", "bem.                          ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "05",   "item ate?                     ", "",      "",      "mv_ch5", "C",   04,   00,   00,      "G",  "",     "",     "",         "S",   "mv_par05", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o item final do bem.  ", "                              ", "                              "}, {""},     {""},     "" )
    PutSX1( cPerg,  "06",   "Conta de?                     ", "",      "",      "mv_ch6", "C",   20,   00,   00,      "G",  "",     "CT1",  "003",      "S",   "mv_par06", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a conta inicial a ser ", "considerada.                  ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "07",   "Conta ate?                    ", "",      "",      "mv_ch7", "C",   20,   00,   00,      "G",  "",     "CT1",  "003",      "S",   "mv_par07", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a conta final a ser   ", "considerada.                  ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "08",   "Centro de custo de?           ", "",      "",      "mv_ch8", "C",   09,   02,   00,      "G",  "",     "CTT",  "004",      "S",   "mv_par08", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o centro de custo     ", "inicial a ser considerado.    ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "09",   "Centro de custo ate?          ", "",      "",      "mv_ch9", "C",   09,   02,   00,      "G",  "",     "CTT",  "004",      "S",   "mv_par09", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o centro de custo     ", "final a ser considerado.      ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "10",   "Item contabil de?             ", "",      "",      "mv_ch1", "C",   09,   00,   00,      "G",  "",     "CTD",  "005",      "S",   "mv_par10", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o item contabil       ", "inicial a ser considerado.    ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "11",   "Item contabil ate?            ", "",      "",      "mv_chb", "C",   09,   00,   00,      "G",  "",     "CTD",  "005",      "S",   "mv_par11", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe o item contabil final ", "a ser considerado.            ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "12",   "Classe de valor de?           ", "",      "",      "mv_chc", "C",   09,   00,   00,      "G",  "",     "CTH",  "006",      "S",   "mv_par12", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a classe de valor     ", "inicial a ser considerada.    ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "13",   "Classe de valor ate?          ", "",      "",      "mv_chd", "C",   09,   00,   00,      "G",  "",     "CTH",  "006",      "S",   "mv_par13", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a classe de valor     ", "final a ser considerada.      ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "14",   "Tipo?                         ", "",      "",      "mv_che", "N",   01,   00,   01,      "C",  "",     "",     "",         "S",   "mv_par14", "Fiscal",    "",       "",       "",     "Gerancial", "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe se deseja imprimir as ", "informacoes fiscais ou geren- ", "ciais                         "}, {""},     {""},     "" )
    PutSX1( cPerg,  "15",   "Filial de?                    ", "",      "",      "mv_chf", "C",   05,   00,   00,      "G",  "",     "SM0",  "033",      "S",   "mv_par15", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a filial inicial a ser", "considerada.                  ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "16",   "Filial ate?                   ", "",      "",      "mv_chg", "C",   05,   00,   00,      "G",  "",     "SM0",  "033",      "S",   "mv_par16", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe a filial final a ser  ", "considerada.                  ", "<F3 Disponivel>               "}, {""},     {""},     "" )
    PutSX1( cPerg,  "17",   "Seleciona Filiais?            ", "",      "",      "mv_chh", "N",   01,   00,   01,      "C",  "",     "",     "",         "S",   "mv_par17", "Sim",       "",       "",       "",     "Nao",       "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Indique se voce deseja        ", "selecionar as filiais         ", "separadamente.                "}, {""},     {""},     "" )
    PutSX1( cPerg,  "18",   "Imprime Analitico?            ", "",      "",      "mv_chi", "N",   01,   00,   02,      "C",  "",     "",     "",         "S",   "mv_par18", "Analitico", "",       "",       "",     "Sintetico", "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Imprime apenas os registros   ", "foram utilizados para gerar a ", "planilha.                     "}, {""},     {""},     "" )
    PutSX1( cPerg,  "19",   "Tipo Saldo ?                  ", "",      "",      "mv_chj", "C",   01,   00,   01,      "G",  "",     "SLD",  "",         "S",   "mv_par29", "",          "",       "",       "",     "",          "",       "",       "",     "",       "",       "",     "",       "",       "",     "",       "",       {"Informe qual o tipo de saldo  ","que sera mostrado (*) p/ Todos.", "<F3 Disponivel>               "}, {""},     {""},     "" )


EndIf
If !Empty(aArea)
	RestArea(aArea)
EndIf
Return Nil
