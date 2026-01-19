#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"


/*/{Protheus.doc} KLLR040A
Impressão de OP Gráfica - com desenho convertido de PDF
Substitui a versão KLLR040 que usava TMSPrinter

@type function
@author Rafael Scheibler
@since 12/02/2020
@version P12.1.25

@return nil
/*/

User Function KLLR040A()

Local wnrel		:= "KLLR040A_" + dtos(date()) + "_" + StrTran(TIME(),":","")
Local titulo	:= "Ordens de Producao"

Private aSays     := { }
Private aButtons  := { }
Private cCadastro := OemToAnsi('Impressão Ordem de Produção')
Private nOpca     := 0
Private aPerg     := {}
Private cPerg     := Pad("KLLR040",10)

IF !"KLLA650" $ FUNNAME()

	Pergunte(cPerg,.F.)

	AADD(aSays,OemToAnsi('Este programa faz a impressão das Ordens de Produção KLL (PDF ou Impressora).' ) )
	AADD(aSays,OemToAnsi('Fique atendo aos parâmetros!!!'))

	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )

	FormBatch( cCadastro, aSays, aButtons )

	If nOpca == 1
		Processa( {|lEnd| Imprime(@lEnd,wnRel,titulo) }, "Aguarde...", "Imprimindo Ordem de Produção...",.T.)
	EndIf

ELSE

	Processa( {|lEnd| Imprime(@lEnd,wnRel,titulo) }, "Aguarde...", "Imprimindo Ordem de Produção...",.T.)

ENDIF

Return Nil


//Função para Impressão das OPS
Static Function Imprime(lEnd,wnRel,titulo)

Private cFilePrint		:= wnRel //Arquvio a ser gerado pelo relatório
Private cPathInServer	:= "\spool\"
Private cSession		:= GetPrinterSession()
Private aDevice			:= {}
Private lOk				:= .F.
Private lExec			:= .F.

Private oPrinter	  	:= Nil
Private oSetup  		:= Nil

Private lRefresh 		:= .T.

//Fontes usadas pelo relatório
Private oFont08    	:= TFont():New("Arial"	,,08,,.F.,,,,,.F.,.F.)
Private oFont10    	:= TFont():New("Arial"	,,10,,.F.,,,,,.F.,.F.)
Private oFont10n   	:= TFont():New("Arial"	,,10,,.T.,,,,,.F.,.F.)
Private oFont11    	:= TFont():New("Arial"	,,11,,.F.,,,,,.F.,.F.)
Private oFont12    	:= TFont():New("Arial"	,,12,,.F.,,,,,.F.,.F.)
Private oFont12n   	:= TFont():New("Arial"	,,12,,.T.,,,,,.F.,.F.)
Private oFont13n   	:= TFont():New("Arial"	,,13,,.T.,,,,,.F.,.F.)
Private oFont14n   	:= TFont():New("Arial"	,,14,,.T.,,,,,.F.,.F.)
Private oFont16n   	:= TFont():New("Arial"	,,16,,.T.,,,,,.F.,.F.)

Private lPagPar   :=.T.

//INICIALIZAÇÃO PARA OBJETO FWMSPRINTER
aAdd(aDevice,"DISCO") // 1
aAdd(aDevice,"SPOOL") // 2
aAdd(aDevice,"EMAIL") // 3
aAdd(aDevice,"EXCEL") // 4
aAdd(aDevice,"HTML" ) // 5
aAdd(aDevice,"PDF"  ) // 6

nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
oSetup := FWPrintSetup():New( nFlags , cFilePrint )

oSetup:SetPropert(PD_PRINTTYPE   , IMP_PDF)
oSetup:SetPropert(PD_ORIENTATION , nOrientation)
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
oSetup:SetPropert(PD_PAPERSIZE   , 2)

lAdjustToLegacy := .F.
lDisableSetup   := .T.
lViewPDF        := .T.
lPdfAsPng       := .T.

oPrinter := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

oSetup:aOptions[6] := GetTempPath()

//Abre tela de configuração da Impressão
If oSetup:Activate() == PD_OK // PD_OK =1

	// Define saida de impressão
	oPrinter:SetPortrait()
	oPrinter:SetMargin( 0,0,0,0 ) //nEsquerda, nSuperior, nDireita, nInferior

    If	oSetup:GetProperty(PD_PRINTTYPE) = IMP_SPOOL

		oPrinter:nDevice := IMP_SPOOL

		// Salva impressora selecionada
		fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
		oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]

    ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF

		oPrinter:nDevice := IMP_PDF

		// Define para salvar o PDF
		oPrinter:cPathPDF := oSetup:aOptions[PD_VALUETYPE]

    EndIf

	//Nro de Cópias
    _nCopy := val(oSetup:CQTDCOPIA)

	lExec := PrintOP(_nCopy)

    If lExec
		oPrinter:Preview() // Abre preview
    EndIf

EndIf

FreeObj( oPrinter )
FreeObj( oSetup )
oPrinter	:= Nil
oSetup		:= Nil

Return


//Static Function que faz o processo de impressão efetiva
Static Function PrintOP(nCopias)

//Variáveis da função específica
Local aArea      	:= GetArea()
Local cQuery     	:= ""
Local cOPDe      	:= ""
Local cOPAte     	:= ""
Local dDataDe    	:= Ctod('')
Local dDataAt    	:= Ctod('')

Local lOPEncer   	:= IIF("000000" $ RetCodUsr(),.T.,.F.)//Admin permite imprimir encerrada

Local nK
Local nF
Local nL
Local i2
Local nT
Local nX
Local nFileImp

//Variáveis para uso do relatório
Private nLinha     	:= 9999
Private nLinhaAnt  	:= 0
Private nLinhaAtu  	:= 0
Private aArray     	:= {}
Private lItemNeg   	:= .F.
Private li         	:= 80
Private cLogo      	:= FisxLogo("1")
Private cLogoD     	:= ""
Private lMv_Logod  	:= If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )
Private cTitulo 	:= "ORDEM DE PRODUÇÃO NRO: "
Private cCabec1 	:= "Empresa: " + RTrim(SM0->M0_NOME) + " / " + "Filial: " + Alltrim(SM0->M0_FILIAL)
Private nPagina 	:= 1
Private lImpCodBar 	:= .f.
Private cDiretImag 	:= "" // diretorio onde estao as imagens

Private lAbortPrint:=.F. //Para abortar a impressão

//LOGO USADO NA IMPRESSÃO
If lMv_Logod
	cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
EndIf

IF !"KLLA650" $ FUNNAME()

	Pergunte(cPerg,.F.)

	cOPDe    := MV_PAR01
	cOPAte   := MV_PAR02
	dDataDe  := MV_PAR03
	dDataAt  := MV_PAR04
ENDIF

cDiretImag	:= SuperGetMV( 'ES_DJPGOP', .f., '\images\' )
cDiretImag := Iif( Right( Trim( cDiretImag ), 1 ) <> "\", Trim( cDiretImag ) + "\", Trim( cDiretImag ) )

DBSelectArea("SB1")
DbSetOrder(1)

// Jorge Alberto - Solutio 16/08/2021 - Incluído o campo RECURSO
cQuery := " SELECT SG2.R_E_C_N_O_ AS SG2REC,SC2.*, SB1.*, SG2.*, SH1.*, SH4.*, CASE WHEN TRIM(SH8.H8_RECURSO) IS NULL THEN SG2.G2_RECURSO ELSE SH8.H8_RECURSO END AS RECURSO " + CRLF
cQuery += " FROM " + RetSqlName("SC2") + " SC2 "+ CRLF
cQuery += "   INNER JOIN "+RetSqlName("SB1") + " SB1 ON "+ CRLF
cQuery += "   B1_FILIAL = '"+xFilial("SB1")+"'"+ CRLF
cQuery += "   AND B1_COD = C2_PRODUTO "+ CRLF
cQuery += "   AND SB1.D_E_L_E_T_=''"+ CRLF

cQuery += "   LEFT JOIN "+RetSqlName("SG2") + " SG2 ON "+ CRLF
cQuery += "   G2_FILIAL = '"+xFilial("SG2")+"'"+ CRLF
cQuery += "   AND G2_PRODUTO= C2_PRODUTO "+ CRLF
cQuery += "   AND G2_CODIGO= (CASE C2_ROTEIRO WHEN '  ' THEN '01' ELSE C2_ROTEIRO END) "+ CRLF
cQuery += "   AND SG2.D_E_L_E_T_='' "+ CRLF

// Jorge Alberto - Solutio 16/08/2021 - Incluído o relacionamento com a SH8
cQuery += "   LEFT JOIN " + RetSqlName("SH8") + " SH8 ON SC2.C2_FILIAL = SH8.H8_FILIAL AND "+ CRLF
cQuery +=                                                "SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD = SH8.H8_OP AND "+ CRLF
cQuery +=                                                "SG2.G2_OPERAC = SH8.H8_OPER AND "+ CRLF
cQuery +=                                                "SH8.D_E_L_E_T_ = ' ' "+ CRLF

cQuery += "   LEFT JOIN "+ RetSqlName("SH1") + " SH1 ON "+ CRLF
cQuery += "   SH1.D_E_L_E_T_='' "+ CRLF
cQuery += "   AND H1_CODIGO = CASE WHEN TRIM(SH8.H8_RECURSO) IS NULL THEN G2_RECURSO ELSE SH8.H8_RECURSO END "+ CRLF
cQuery += "   AND H1_FILIAL='"+XfILIAL("SH1")+"'"+ CRLF

cQuery += "   LEFT JOIN "+ RetSqlName("SH4") + " SH4 ON "+ CRLF
cQuery += "   SH4.D_E_L_E_T_='' "+ CRLF
cQuery += "   AND H4_CODIGO = G2_FERRAM "+ CRLF
cQuery += "   AND H4_FILIAL='"+XfILIAL("SH4")+"'"+ CRLF

cQuery += " WHERE C2_FILIAL = '" + xFilial("SC2") + "' " + CRLF

IF "KLLA650" $ FUNNAME()
	cQuery += "   AND C2_NUM || C2_ITEM || C2_SEQUEN IN " + cOpsPrn
ELSE
	cQuery += "   AND C2_NUM || C2_ITEM || C2_SEQUEN || C2_ITEMGRD BETWEEN '" + AllTrim(cOPDe) + "' AND '" + AllTrim(cOPAte) + "' " + CRLF
	cQuery += "   AND C2_EMISSAO BETWEEN '" + Dtos(dDataDe) + "' AND '" + Dtos(dDataAt) + "' " + CRLF

	//User corrente ou todos
	IF MV_PAR05 == 1
		cQuery += "   AND C2_BATUSR = '"+RetCodUsr()+"' "
	EndIF

ENDIF

If !lOPEncer
	cQuery += "   AND SC2.C2_DATRF = ' ' " + CRLF
EndIf

cQuery += "  AND SC2.D_E_L_E_T_ = ' ' " + CRLF
cQuery += "  ORDER BY C2_FILIAL,C2_NUM,C2_ITEM,C2_SEQUEN,C2_ITEMGRD,G2_OPERAC "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "OP", .F., .T.) // executa query dos orcamentos
TcSetField("OP", "C2_DATPRF", "D",  8, 0)
TcSetField("OP", "D4_QUANT", "N",  12, 2)

//Contagem de registros
nRegistros := Contar("OP","!Eof()")
ProcRegua(nRegistros)
OP->(DbGoTop())

cAuxOp		:=""

aSC2		:={}
_POSOP		:=1
_POSPROD	:=2
_POSOBS		:=3
_POSDESC	:=4
_POSQUANT	:=5
_POSROT     :=6
_POSLOC     :=7
_POSPRF     :=8
_POSCLSS    :=9

If SB1->(FieldPos("B1_IMAGEOP")) > 0
	_TAMOP		:=10
	_POSIMAGE   :=10
ELSE
	_TAMOP		:=9
END

aSD4		:={}
_EMPOP		:=1
_EMPCOD		:=2
_EMPQUANT	:=3
_EMPTRT		:=4
_EMPSG1     :=5
_EMPOPORI   :=6
_TAMEMP		:=6
aSD4OK      :={}

aSG2		:={}
_SG2ROT		:=1
_SG2COD		:=2
_SG2RECUR	:=3
_SG2DSRECU	:=4
_SG2DSREC	:=5
_SG2OPERAC	:=6
_SG2SETUP   :=7
_SG2TEMORI  :=8
_SG2FERRAM  :=9
_SG2DSFERR  :=10
_TAMSG2		:=10

If SG2->(FieldPos("G2_OBSPRO")) > 0
	_TAMSG2		++
	_SG2OBSPRO	:= _TAMSG2
END

If SG2->(FieldPos("G2_OBSQUA")) > 0
	_TAMSG2		++
	_SG2OBSQUA	:= _TAMSG2
END

If SG2->(FieldPos("G2_OBSERV")) > 0
	_TAMSG2		++
	_SG2OBSERV	:= _TAMSG2
END

For nK:=1 to 40
	_TAMSG2++
	cVar:="_SG2FER"+Strzero(nK,2)
	&(cVar):=_TAMSG2

	_TAMSG2++
	cVar:="_SG2DSFE"+Strzero(nK,2)
	&(cVar):=_TAMSG2
Next

While OP->(!Eof())

    IncProc("Carregando dados da OP " + ALLTrim(OP->(C2_NUM+C2_ITEM+C2_SEQUEN)) + " ...")

	IF OP->SG2REC <> 0
		DBSelectArea("SG2")
		DBGOTO(OP->SG2REC)
	End

	DBSelectArea("OP")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ CARREGAS AS INFORMACOES DA ORDEM DE PRODUCAO
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	IF aScan(aSC2,{|x| x[_POSOP] == OP->(C2_NUM+C2_ITEM+C2_SEQUEN) }) == 0

		Aadd(aSC2,ARRAY(_TAMOP))

		aSC2[Len(aSC2),_POSOP]		:=OP->C2_NUM+C2_ITEM+C2_SEQUEN
		aSC2[Len(aSC2),_POSPROD]	:=OP->C2_PRODUTO
		aSC2[Len(aSC2),_POSOBS]		:=OP->C2_OBS
		aSC2[Len(aSC2),_POSDESC]	:=OP->B1_DESC
		aSC2[Len(aSC2),_POSCLSS]	:=alltrim(OP->C2_CLASPRD)
		
		// Jorge Alberto - Solutio 06/08/2021 - Utilizando o Saldo da OP.
		aSC2[Len(aSC2),_POSQUANT]	:=OP->C2_QUANT - OP->C2_QUJE
		aSC2[Len(aSC2),_POSROT]		:=IF(EMPTY(OP->C2_ROTEIRO),'01',OP->C2_ROTEIRO)

		//Rafael Scheibler - 07/12/2021
		aSC2[Len(aSC2),_POSPRF]		:=DTOC(OP->C2_DATPRF)
		
		If SB1->(FieldPos("B1_IMAGEOP")) > 0
			aSC2[Len(aSC2),_POSIMAGE]	:= OP->B1_IMAGEOP
		END

		aSC2[Len(aSC2),_POSLOC]		:= OP->B1_LOCPAD + "-" + Posicione('NNR',1,Xfilial("NNR")+OP->B1_LOCPAD,'NNR->NNR_DESCRI')
	END

	nAchou:=aScan(aSD4OK,{|x| x[1] ==OP->(C2_NUM+C2_ITEM+C2_SEQUEN) })

	If nAchou==0
		Aadd(aSD4OK,{OP->(C2_NUM+C2_ITEM+C2_SEQUEN)})

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ CARREGAS AS INFORMACOES DOS EMPENHOS
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cQuery1 := " SELECT D4_TRT, SUM(D4_QUANT) TOTQUANT, MAX(D4_OPORIG) D4_OPORIG, MAX(D4_OP) D4_OP, MAX(D4_COD) D4_COD "
		cQuery1 += " FROM " + RetSqlName("SD4") + " SD4 "+ CRLF
		cQuery1 += " WHERE D4_FILIAL = '"+xFilial("SD4")+"'"+ CRLF
		cQuery1 += " AND D4_OP='"+OP->(C2_NUM+C2_ITEM+C2_SEQUEN)+"'"+ CRLF
		cQuery1 += " AND D4_QTDEORI <> 0 "+ CRLF
		cQuery1 += " AND SD4.D_E_L_E_T_ <> '*'"+ CRLF
		cQuery1 += " GROUP BY D4_TRT, D4_COD"+ CRLF
		cQuery1 += " ORDER BY D4_TRT, D4_COD"+ CRLF

		cQuery1 := ChangeQuery(cQuery1)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery1), "OPSD4", .F., .T.) // executa query dos orcamentos

		While OPSD4->(!EOF())
			nPosSD4:=aScan(aSD4,{|x| x[_EMPOP]+x[_EMPCOD]+x[_EMPTRT]==OPSD4->(D4_OP+D4_COD+D4_TRT) })
			IF nPosSD4==0
				Aadd(aSD4,ARRAY(_TAMEMP))
				aSD4[Len(aSD4),_EMPOP]		:=OPSD4->D4_OP
				aSD4[Len(aSD4),_EMPCOD]		:=OPSD4->D4_COD
				aSD4[Len(aSD4),_EMPQUANT]	:=OPSD4->TOTQUANT
				aSD4[Len(aSD4),_EMPTRT]		:=OPSD4->D4_TRT
				aSD4[Len(aSD4),_EMPOPORI]	:=OPSD4->D4_OPORIG
				aSD4[Len(aSD4),_EMPSG1]		:=POSICIONE("SG1",1,xFilial("SG1")+OP->G2_PRODUTO+OPSD4->D4_COD+OPSD4->D4_TRT,"SG1->G1_QUANT")
			ELSE
				aSD4[nPosSD4,_EMPQUANT]	:=aSD4[nPosSD4,_EMPQUANT] + OPSD4->TOTQUANT
			END
			OPSD4->(DBSKIP())
		EndDo

		OPSD4->(DBCloseArea())
		DBSelectArea("OP")

	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ CARREGAS AS INFORMACOES DOS ROTEIROS
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	IF aScan(aSG2,{|x| x[_SG2ROT]+x[_SG2COD]+x[_SG2OPERAC]==OP->(G2_CODIGO+G2_PRODUTO+G2_OPERAC)})==0

		Aadd(aSG2,ARRAY(_TAMSG2))

		aSG2[Len(aSG2),_SG2ROT]	:=OP->G2_CODIGO
		aSG2[Len(aSG2),_SG2COD]	:=OP->G2_PRODUTO
		// Jorge Alberto - Solutio 16/08/2021 - Alterado pelo o campo RECURSO ( H8_RECURSO ou G2_RECURSO )
		aSG2[Len(aSG2),_SG2RECUR]	:=OP->RECURSO
		aSG2[Len(aSG2),_SG2DSRECU]	:=OP->H1_DESCRI
		aSG2[Len(aSG2),_SG2DSREC]	:=OP->G2_DESCRI
		aSG2[Len(aSG2),_SG2OPERAC]	:=OP->G2_OPERAC
		aSG2[Len(aSG2),_SG2SETUP]	:=OP->G2_SETUP
		aSG2[Len(aSG2),_SG2TEMORI]	:=OP->G2_TEMORI
		aSG2[Len(aSG2),_SG2FERRAM]	:=OP->H4_GRUPO+OP->G2_FERRAM+OP->H4_SUBGR
		aSG2[Len(aSG2),_SG2DSFERR]	:=OP->H4_DESCRI+"/ END: "+OP->H4_ENDFERR

		If SG2->(FieldPos("G2_OBSPRO")) > 0
			aSG2[Len(aSG2),_SG2OBSPRO]	:=SG2->G2_OBSPRO
		END
		If SG2->(FieldPos("G2_OBSPRO")) > 0
			aSG2[Len(aSG2),_SG2OBSQUA]	:=SG2->G2_OBSQUA
		END
		If SG2->(FieldPos("G2_OBSERV")) > 0
			aSG2[Len(aSG2),_SG2OBSERV]	:=SG2->G2_OBSERV
		END

		//INCLUIR  AQUI AS FERRAMENTAS de 1 a 40
		FOR nF:=1 to 40
			cVar :="G2_FERRA"+Strzero(nF,2)
			If ! SG2->(FieldPos(cVar)) > 0
				loop
			End

			cVar1:="_SG2FER"+Strzero(nF,2)
			cVar2:="_SG2DSFE"+Strzero(nF,2)

			IF !Empty(OP->&(cVar))
				Posicione("SH4",1,xFilial("SH4")+OP->&(cVar),'SH4->H4_DESCRI')

				aSG2[Len(aSG2),&(cVar1)]:=SH4->H4_GRUPO+OP->&(cVar)
				aSG2[Len(aSG2),&(cVar2)]:=SH4->H4_DESCRI+"/ END: "+SH4->H4_ENDFERR
			ELSE
				aSG2[Len(aSG2),&(cVar1)]:=""
				aSG2[Len(aSG2),&(cVar2)]:=""
			END
		Next
	END

	OP->(DBskip())

Enddo

IF LEN(aSG2)+LEN(aSD4)+LEN(aSC2) = 0
	ALERT("Não foram encontradas informacoes para exibir")
	dbSelectArea("OP")
	dbCloseArea()
	RestArea(aArea)
	return
end

DbSelectArea("OP")
DbCloseArea()

IncProc(" ")

//Config Impressão oPrinter
Private nHorzSize:=oPrinter:nHorzSize()
Private nHorzRes :=oPrinter:nHorzRes()
Private nVertSize:=oPrinter:nVertSize()
Private nVertRes :=oPrinter:nVertRes()
//aDeletJPG:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ CARREGAS AS DEFINICOES DO RELATORIO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If FT_FUse( "KLLR040A.INI" ) <> -1 //Verifica se o Projeto esta Disponivel para uso

	// posiciona no Inicio do Arquivo
	FT_FGOTOP()

	While !FT_FEOF()

		cLinha := AllTrim( FT_FREADLN() )
		cVar   :=alltrim(Left(cLinha,10))
		nVal   :=Val(Substr(cLinha,14,4))
		&(cVar):=0
		&(cVar):=nVal

		// Proxima linha
		FT_FSKIP()
	EndDo

	// libera o arquivo
	FT_FUSE()
Else
	MsgAlert("Nao foi possivel abrir o arquivo KLLR040A.INI" )
	RETURN
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³INICIA A IMPRESSAO DOS ARRAYS CARREGADOS ANTERIORMENTE
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

ProcRegua(len(aSC2))

For nK:=1 to Len(aSC2)

    IncProc("Imprimindo OP " + alltrim(aSC2[nk,_POSOP]))

	If nLinha>nMaxLin
		nLinha := cabecOp(nPagina++,aSC2[nK],.t.)  //3o parametro = eh primeira pagina?
	End

	//-----------------------------------------------
	//IMPRIME OS EMPENHOS DA OP POSICIONADA
	//-----------------------------------------------
	
	nLnIni:=nLinha -10
	oPrinter:Line( nLnIni , nMinCol, nLnIni, nMaxCol ) //Primeira linha itens TRT

	lEntrou:=.F.
    nCountSD4 := 0

	For nL:=1 to Len(aSD4)

		IF aSD4[nL,_EMPOP] <> aSC2[nK,_POSOP]
			LOOP
		END
		lEntrou:=.T.
        nCountSD4 ++

		Posicione("SB1",1,xFilial("SB1")+aSD4[nL,_EMPCOD],"SB1->B1_DESC")

		oPrinter:say (nLinha ,NCOCLASS     	," I "											,oFont11	)
		oPrinter:say (nLinha ,nCoTRT   		,aSD4[nL,_EMPTRT]								,oFont11	)
		oPrinter:say (nLinha ,nCoCodigo   	,aSD4[nL,_EMPCOD]								,oFont11	)
		oPrinter:say (nLinha ,nCoDescr   	,alltrim(SB1->B1_DESC)		 					,oFont11	)
		oPrinter:say (nLinha ,nCoPeca  -12	,Transform(aSD4[nL,_EMPSG1],"@E 999,999.999")	,oFont11	) //PECA
		oPrinter:say (nLinha ,nCoTotal -12 	,Transform(aSD4[nL,_EMPQUANT],"@E 999,999.999")	,oFont11	) //TOTAL

		oPrinter:Line(nLinha + 4 ,nMinCol        ,nLinha + 4 ,nMaxCol       ) //linha abaixo dos itens

		nLinha+=15

		If nCountSD4 == 42

			nLnFim:=nLinha-11

			oPrinter:line(nLnIni ,nMinCol       ,nLnFim ,nMinCol      ) //primeira coluna
			oPrinter:line(nLnIni ,nCoTRT    -05 ,nLnFim ,nCoTRT    -05)
			oPrinter:line(nLnIni ,nCoCodigo -05 ,nLnFim ,nCoCodigo -05)
			oPrinter:line(nLnIni ,nCoDescr  -05 ,nLnFim ,nCoDescr  -05)
			oPrinter:line(nLnIni ,nCoSetup  -05 ,nLnFim ,nCoSetup  -05)
			oPrinter:line(nLnIni ,nCoPeca   -05 ,nLnFim ,nCoPeca   -05)
			oPrinter:line(nLnIni ,nCoTotal  -05 ,nLnFim ,nCoTotal  -05)
			oPrinter:line(nLnIni ,nMaxCol       ,nLnFim ,nMaxCol      ) //ultima coluna

			nLinha := cabecOp(nPagina++,aSC2[nK])

			nLnIni:=nLinha -10
			oPrinter:Line( nLnIni , nMinCol, nLnIni, nMaxCol ) //Primeira linha itens TRT

            nCountSD4 := 0

		End

	Next

	If lEntrou
		nLnFim:=nLinha-11

		oPrinter:line(nLnIni ,nMinCol        ,nLnFim ,nMinCol      ) //primeira coluna
		oPrinter:line(nLnIni ,nCoTRT    -05  ,nLnFim ,nCoTRT    -05)
		oPrinter:line(nLnIni ,nCoCodigo -05  ,nLnFim ,nCoCodigo -05)
		oPrinter:line(nLnIni ,nCoDescr  -05  ,nLnFim ,nCoDescr  -05)
		oPrinter:line(nLnIni ,nCoSetup  -05  ,nLnFim ,nCoSetup  -05)
		oPrinter:line(nLnIni ,nCoPeca   -05  ,nLnFim ,nCoPeca   -05)
		oPrinter:line(nLnIni ,nCoTotal  -05  ,nLnFim ,nCoTotal  -05)
		oPrinter:line(nLnIni ,nMaxCol        ,nLnFim ,nMaxCol      ) //ultima coluna

	End

	nLinha+=15
	If nLinha>nMaxLin
		nLinha := cabecOp(nPagina++,aSC2[nK])
	End

	nLnIni2:=nLinha -10

	//-----------------------------------------------
	//IMPRIME O ROTEIRO DO PRODUTO E ROTEIRO DA OP POSICIONADA
	//-----------------------------------------------

	For nX:=1 to Len(aSG2)

		IF aSG2[nX,_SG2COD]+aSG2[nX,_SG2ROT] <> aSC2[nK,_POSPROD]+aSC2[nK,_POSROT]
			LOOP
		END

		//antes eu calculo a ultima linha que seria impressa para er  se precisa pular de pagina antes
		nSG2 :=	nFERR:=	0
		nObs := 1
		IF !EMPTY(aSG2[nX,_SG2FERRAM])
			nFerr++
		End

		For nF:=1 to 40
			cVar :="_SG2FER"+Strzero(nF,2)
			IF aSG2[nX,&(cVar)]<>NIL.AND.!Empty(aSG2[nX,&(cVar)]) 
				nFERR++
			End
		Next

		IF SG2->(FieldPos("G2_OBSQUA")) > 0 .and. !Empty(aSG2[nX,_SG2OBSQUA])
			numlinhas := MLCOUNT( aSG2[nX,_SG2OBSQUA],NLNMEMO )
			FOR  i2 := 1 TO numlinhas
				If Empty(MEMOLINE( aSG2[nX,_SG2OBSQUA] ,NLNMEMO, i2 ))
					loop
				End
				nObs++

			NEXT
		END

		IF SG2->(FieldPos("G2_OBSPRO")) > 0 .and. !Empty(aSG2[nX,_SG2OBSPRO])
			numlinhas := MLCOUNT( aSG2[nX,_SG2OBSPRO],NLNMEMO )
			FOR  i2 := 1 TO numlinhas
				If Empty(MEMOLINE( aSG2[nX,_SG2OBSPRO] ,NLNMEMO, i2 ))
					loop
				End
				nObs++
			NEXT
		END

		IF SG2->(FieldPos("G2_OBSSERV")) > 0 .and. !Empty(aSG2[nX,_SG2OBSSERV])
			numlinhas := MLCOUNT( aSG2[nX,_SG2OBSSERV],NLNMEMO )
			FOR  i2 := 1 TO numlinhas
				If Empty(MEMOLINE( aSG2[nX,_SG2OBSSERV] ,NLNMEMO, i2 ))
					loop
				End
				nObs++
			NEXT
		END

		nUltLin:=nLinha + ((nSG2+nFerr+nObs)*50) +270+30+20+ CMToPix(nTamBarra) //PODE SER QUE DÊ ERRO AQUI

		If nUltLin >= nMaxLin
			nLinha := cabecOp(nPagina++,aSC2[nK])
		End

		//-----------------------------------------------------------------------------------
		//impressao da OPERACAO
		//-----------------------------------------------------------------------------------

		oPrinter:Line( nLinha -10 , nMinCol, nLinha - 10, nMaxCol ) //Primeira linha das etapas

		oPrinter:say (nLinha ,NCOCLASS     ," P ",oFont12n	)
		oPrinter:say (nLinha ,nCoCodigo    ,aSG2[nX,_SG2OPERAC]	 ,oFont12n	)
		oPrinter:say (nLinha ,nCoDescr     ,aSG2[nX,_SG2DSREC]	 ,oFont12n	)
		nQtdPecas := 1/aSG2[nX,_SG2TEMORI]
		oPrinter:say (nLinha ,nCoSetup -05    ,transform(nQtdPecas,"@E 9,999.999")											,oFont12n	) //SETUP
//		oPrinter:say (nLinha ,nCoSetup -05    ,fHorario(aSG2[nX,_SG2SETUP])											,oFont12n	) //SETUP
		oPrinter:say (nLinha ,nCoPeca  -05    ,fHorario(aSG2[nX,_SG2TEMORI])										,oFont12n	) //PECA x qtd op
		oPrinter:say (nLinha ,nCoTotal -05    ,fHorario(aSG2[nX,_SG2SETUP]+(aSG2[nX,_SG2TEMORI]*aSC2[nK,_POSQUANT])),oFont12n	) //TOTAL

		oPrinter:line(nLinha + 3 ,nMinCol      ,nLinha + 3  ,nMaxCol) // Linha abaixo do item

		//Imprime as colunas do Item
		oPrinter:line(nLinha - 10 ,nMinCol   	,nLinha + 3 ,nMinCol) 		//primeira coluna
		oPrinter:line(nLinha - 10 ,nMinCol  +60 ,nLinha + 3 ,nMinCol  +60)
		oPrinter:line(nLinha - 10 ,nCoDescr -05 ,nLinha + 3 ,nCoDescr -05)
		oPrinter:line(nLinha - 10 ,nCoSetup -05 ,nLinha + 3 ,nCoSetup -05)
		oPrinter:line(nLinha - 10 ,nCoPeca  -05 ,nLinha + 3 ,nCoPeca  -05)
		oPrinter:line(nLinha - 10 ,nCoTotal -05 ,nLinha + 3 ,nCoTotal -05)
		oPrinter:line(nLinha - 10 ,nMaxCol     ,nLinha + 3 ,nMaxCol) 		//ultima coluna

		nLinha+=15
		
		//-----------------------------------------------------------------------------------
		//impressao do RECURSO ( H8_RECURSO ou G2_RECURSO )
		//-----------------------------------------------------------------------------------

		oPrinter:say (nLinha ,NCOCLASS     ," R ",oFont12n	)
		oPrinter:say (nLinha ,nCoCodigo    ,aSG2[nX,_SG2RECUR]	 ,oFont12n	)
		oPrinter:say (nLinha ,nCoDescr     ,aSG2[nX,_SG2DSRECU]	 ,oFont12n	)

		oPrinter:line(nLinha + 3    ,nMinCol     ,nLinha + 3 ,nMaxCol) //Linha abaixo do recurso

		//Imprime as colunas do Item
		oPrinter:line(nLinha - 12 ,nMinCol   	,nLinha + 3 ,nMinCol) 		//primeira coluna
		oPrinter:line(nLinha - 12 ,nMinCol  +60 ,nLinha + 3 ,nMinCol  +60)
		oPrinter:line(nLinha - 12 ,nCoDescr -05 ,nLinha + 3 ,nCoDescr -05)
		oPrinter:line(nLinha - 12 ,nCoSetup -05 ,nLinha + 3 ,nCoSetup -05)
		oPrinter:line(nLinha - 12 ,nMaxCol     ,nLinha + 3 ,nMaxCol) 		//ultima coluna

		nLinha+=15

		//-----------------------------------------------------------------------------------
		//impressao da ferramenta - G2_FERRAM
		//-----------------------------------------------------------------------------------
		IF !EMPTY(aSG2[nX,_SG2FERRAM])

			oPrinter:say (nLinha ,NCOCLASS     ," F ",oFont12n	)
			oPrinter:say (nLinha ,nCoCodigo    ,aSG2[nX,_SG2FERRAM]	 ,oFont12n	)
			oPrinter:say (nLinha ,nCoDescr     ,aSG2[nX,_SG2DSFERR]	 ,oFont12n	)

			oPrinter:line(nLinha + 3    ,nMinCol     ,nLinha + 3 ,nMaxCol) //Linha abaixo da ferramenta

            //Imprime as colunas do Item
		    oPrinter:line(nLinha - 12 ,nMinCol   	,nLinha + 3 ,nMinCol) 		//primeira coluna
		    oPrinter:line(nLinha - 12 ,nMinCol  +60 ,nLinha + 3 ,nMinCol  +60)
		    oPrinter:line(nLinha - 12 ,nCoDescr -05 ,nLinha + 3 ,nCoDescr -05)
		    oPrinter:line(nLinha - 12 ,nCoSetup -05 ,nLinha + 3 ,nCoSetup -05)
		    oPrinter:line(nLinha - 12 ,nMaxCol     ,nLinha + 3 ,nMaxCol) 		//ultima coluna

			nLinha+=15
			
		End

		//-----------------------------------------------------------------------------------
		//ferramentas - 40 CAMPOS CUSTOMIZADOS
		//-----------------------------------------------------------------------------------
		For nF:=1 to 40
			cVar :="_SG2FER"+Strzero(nF,2)
			cVar1:="_SG2DSFE"+Strzero(nF,2)

			IF aSG2[nX,&(cVar)]<>NIL.AND.!Empty(aSG2[nX,&(cVar)]) //LEFT(aSG2[nX,&(cVar)],1)<>' '
				oPrinter:say (nLinha ,NCOCLASS     ," F "									    ,oFont12n)

				oPrinter:line(nLinha ,nCoCodigo-20  ,nLinha+15 ,nCoCodigo-20)

				oPrinter:line(nLinha ,nCoSetup-10 ,nLinha+15 ,nCoSetup-10)
				oPrinter:line(nLinha ,nCoPeca-10  ,nLinha+15 ,nCoPeca-10)
				oPrinter:line(nLinha ,nCoTotal-10 ,nLinha+15 ,nCoTotal-10)

				oPrinter:say (nLinha ,nCoCodigo   ,aSG2[nX,&(cVar)]  ,oFont12n)
				oPrinter:say (nLinha ,nCoDescr    ,aSG2[nX,&(cVar1)] ,oFont12n)

				oPrinter:line(nLinha + 3    ,nMinCol     ,nLinha + 3 ,nMaxCol) //Linha abaixo dos customizados

                //Imprime as colunas do Item
                oPrinter:line(nLinha - 12 ,nMinCol   	,nLinha + 3 ,nMinCol) 		//primeira coluna
                oPrinter:line(nLinha - 12 ,nMinCol  +60 ,nLinha + 3 ,nMinCol  +60)
                oPrinter:line(nLinha - 12 ,nCoDescr -05 ,nLinha + 3 ,nCoDescr -05)
                oPrinter:line(nLinha - 12 ,nCoSetup -05 ,nLinha + 3 ,nCoSetup -05)
                oPrinter:line(nLinha - 12 ,nMaxCol     ,nLinha + 3 ,nMaxCol) 		//ultima coluna

				nLinha+=15

			End
		Next

		nLinhaI := nLinha - 12

		IF SG2->(FieldPos("G2_OBSQUA")) > 0 .and. !Empty(aSG2[nX,_SG2OBSQUA])
			numlinhas := MLCOUNT( aSG2[nX,_SG2OBSQUA],NLNMEMO )
			FOR  i2 := 1 TO numlinhas
				If Empty(MEMOLINE( aSG2[nX,_SG2OBSQUA] ,NLNMEMO, i2 ))
					loop
				End
				oPrinter:say (nLinha ,nMinCol+10,"OBS  -  "+STRTRAN(MEMOLINE( aSG2[nX,_SG2OBSQUA] ,NLNMEMO, i2 ),chr(10),"  |  "),oFont12n	)
				nLinha+=15
			NEXT
		END

		IF SG2->(FieldPos("G2_OBSPRO")) > 0 .and. !Empty(aSG2[nX,_SG2OBSPRO])
			numlinhas := MLCOUNT( aSG2[nX,_SG2OBSPRO],NLNMEMO )
			FOR  i2 := 1 TO numlinhas
				If Empty(MEMOLINE( aSG2[nX,_SG2OBSPRO] ,NLNMEMO, i2 ))
					loop
				End
				oPrinter:say (nLinha ,nMinCol+10,"OBS  -  "+STRTRAN(MEMOLINE( aSG2[nX,_SG2OBSPRO] ,NLNMEMO, i2 ),chr(10),"  |  "),oFont12n	)
				nLinha+=15
			NEXT
		END
        
		IF SG2->(FieldPos("G2_OBSERV")) > 0 .and. !Empty(aSG2[nX,_SG2OBSERV])
			numlinhas := MLCOUNT( aSG2[nX,_SG2OBSERV],NLNMEMO )
			FOR  i2 := 1 TO numlinhas
				If Empty(MEMOLINE( aSG2[nX,_SG2OBSERV] ,NLNMEMO, i2 ))
					loop
				End
				oPrinter:say (nLinha ,nMinCol+10,"OBS  -  "+STRTRAN(MEMOLINE( aSG2[nX,_SG2OBSERV] ,NLNMEMO, i2 ),chr(10),",  "),oFont12n	)
				nLinha+=15
			NEXT
		END

		//-----------------------------------------------------------------------------------
		// CODIGO DE BARRAS DA OPERACAO
		//-----------------------------------------------------------------------------------

		cCode:=aSC2[nK,_POSOP]+aSG2[nX,_SG2OPERAC]

		// Imprime o codigo de barras
		nWidth		:= 3 //Numero da Largura da barra. Default 0.025
		nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
		nTotalWidth := 80

	  //oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
		oPrinter:Code128(nLinha + 008,250,cCode,nWidth,nHeigth,.T.,oFont10,nTotalWidth)

		nLinha+=60 //Salto do codigo de barras

		For nT:=1 to 3
			oPrinter:say (nLinha ,nMinCol+010    ,"Qts Produzidas:______________",oFont10	)
			oPrinter:say (nLinha ,nMinCol+0150   ,"Qts Reprovadas:______________",oFont10	)
			oPrinter:say (nLinha ,nMinCol+0300   ,"Data:____/____/____"          ,oFont10	)
			oPrinter:say (nLinha ,nMinCol+0450   ,"Aprovador Por:______________" ,oFont10	)

			if nT < 3 //Ultima linha não precisa fazer o incremento de 20 ... 
				nLinha+=20
			endif
		Next

		oPrinter:line(nLinha + 3    ,nMinCol     ,nLinha + 3 ,nMaxCol) //Linha abaixo dos locais assinatura

		//Imprime as colunas
		oPrinter:line(nLinhaI ,nMinCol   	,nLinha + 3 ,nMinCol) 		//primeira coluna
		oPrinter:line(nLinhaI ,nMaxCol   	,nLinha + 3 ,nMaxCol) 		//ultima coluna

		nLinha := nLinha + 25 //Salto final

	Next

	oPrinter:EndPage()
	nLinha:=9999

	//--------------------------------------------------------------------
	// Imprime a imagem do produto
	//--------------------------------------------------------------------
	
	aOPJPEG := {}
	
	If SB1->(FieldPos("B1_IMAGEOP"))>0 .and. File(cDiretImag + aSC2[nK,_POSIMAGE])

		aOPJPEG:=u_PDFConv(cDiretImag,aSC2[nK,_POSIMAGE])
		
		if len(aOPJPEG) > 0
			For nFileImp:=1 to len(aOPJPEG)
	
				oPrinter:StartPage() // Inicia uma nova pagina
                lPagPar:=If(lPagPar,.F.,.T.)

				ndesloc := 20 
				oPrinter:SayBitmap(nMinLin+10,nMinCol,aOPJPEG[nFileImp],nMaxCol,nMaxLin - 200) //Linha, Coluna, Largura, Altura
				oPrinter:say (nMinLin + ndesloc ,nMinCol    ,"OP: "+ alltrim(aSC2[nK,_POSOP])  , oFont16N	)
			
				//Aadd(aDeletJPG,aOPJPEG[nFileImp])
	
				oPrinter:EndPage()
			End
		endif
		
	End

    If !lPagPar .and. nK < Len(aSC2)
		oPrinter:StartPage() // Inicia uma nova pagina
		oPrinter:SetPortrait()
		lPagPar:=If(lPagPar,.F.,.T.)
		oPrinter:EndPage()
	END

next

Return .t.

//Função para montagem do Cabeçalho da OP
Static Function CabecOp(nPagOp,aRelat,lPrimPag)

Local cCode
Local _cLogo := "\system\logo_kll.png"
Local nLLogo := 0040 //Largura do Logo
Local nALogo := 0033 //Altura  do Logo

DEFAULT lPrimPag:=.F.

If !lPrimPag
	oPrinter:EndPage()
End

oPrinter:StartPage() // Inicia uma nova pagina
oPrinter:SetPortrait()

lPagPar:=If(lPagPar,.F.,.T.)

//Box Cabeçalho Padrão
oPrinter:Box( nMinLin , nMinCol, nMinLin+nLnPagiRel+08, nMaxCol )
oPrinter:SayBitmap(nMinLin+0001,nMinCol+0002,_cLogo,nLLogo,nALogo) //Linha, Coluna, Largura, Altura

oPrinter:say (nMinLin+nLnNomeCom ,nCoNomeCom ,SM0->M0_NOMECOM				  , oFont12	)
oPrinter:say (nMinLin+nLnNomeRel ,nCoNomeRel ,"ORDEM DE PRODUÇÃO"			  , oFont16n)

oPrinter:say (nMinLin+nLnDataRel ,nCoDataRel ,"Data : " + Dtoc(dDataBase)	  ,	oFont10	)
oPrinter:say (nMinLin+nLnHoraRel ,nCoHoraRel ,"Hora : " + Left(Time(),5) 	  ,	oFont10	)

oPrinter:say (nMinLin+nLnPagiRel ,nCoPagiRel ,"Folha:"+Str(nPagOp,3) 		  ,	oFont10)

//oPrinter:line(nMinLin ,270           ,nMinLin+nLnPagiRel+50 ,270)
oPrinter:line(nMinLin ,nCoHoraRel-10 ,nMinLin+nLnPagiRel+08 ,nCoHoraRel-10)

nLiIni := nLnPagiRel+27
nLi    := nLiIni + 2

//Box Dados da OP
oPrinter:Box(nLiIni -11 , nMinCol, 150, nMaxCol )

//Config Impressao Codigos de Barra
nWidth		:= 3 //Numero da Largura da barra. Default 0.025
nHeigth		:= 22 //Numero da Altura  da barra. Default 1.5
nTotalWidth := 110

nLiIni:= nLi
_nColDados := 120

//RAFAEL SCHEIBLER = 07/12/2021 == OP + DATA ENTREGA
oPrinter:say (nLi ,nMinCol+10     		,"OP:"			, oFont16N	)
oPrinter:say (nLi ,nMinCol+_nColDados 	,ALLTRIM(aRelat[_POSOP]) + "         - ENTR.: " + aRelat[_POSPRF] , oFont14N	)

// Imprime o codigo de barras NRO OP
cCode 		:= aRelat[_POSOP]
oPrinter:Code128(nLi-08,470,cCode,nWidth,nHeigth,.T.,oFont08,nTotalWidth)
nLi+=15

oPrinter:say (nLi ,nMinCol+10     		,"Código:"					, oFont16N	)
oPrinter:say (nLi ,nMinCol+_nColDados 	,Alltrim(aRelat[_POSPROD])	, oFont14N	)

// Imprime o codigo de barras COD PRODUTO
cCode := ALLTRIM(aRelat[_POSPROD])
oPrinter:Code128(nLi+23,470,cCode,nWidth,nHeigth,.T.,oFont08,nTotalWidth)
nLi+=15

oPrinter:say (nLi ,nMinCol+10     		,"Descrição:"				, oFont16N	)
oPrinter:say (nLi ,nMinCol+_nColDados 	,Alltrim(aRelat[_POSDESC])	, oFont13N	)
nLi+=15

oPrinter:say (nLi ,nMinCol+10     ,"Qts:"													    , oFont16N	)
oPrinter:say (nLi ,nMinCol+_nColDados ,Alltrim(TRANSFORM(aRelat[_POSQUANT],"@E  999,999,999"))	, oFont14N	)
nLi+=15

//Destino = Endereço Posterior
_cEndDestino := xEndEnt(aRelat[_POSPROD],aRelat[_POSLOC])

IF !Empty(_cEndDestino) .AND. "20" $ aRelat[_POSLOC]
	oPrinter:say (nLi ,nMinCol+10     ,"Local Destino:"    , oFont16N	)
	oPrinter:say (nLi ,nMinCol+_nColDados ,aRelat[_POSLOC] + " - " + ALLTRIM(_cEndDestino), oFont14N	)
ELSE
	oPrinter:say (nLi ,nMinCol+10     ,"Local Destino:"    , oFont16N	)
	oPrinter:say (nLi ,nMinCol+_nColDados ,aRelat[_POSLOC] , oFont14N	)
END
nLi+=15

oPrinter:say (nLi ,nMinCol+10    ,"OBS:"			    , oFont16N	)
oPrinter:say (nLi ,nMinCol+_nColDados ,aRelat[_POSOBS]	, oFont14N	)
nLi+=15

//Box TRT
nLiIni:=nLi+5
nLiFim:= nLiIni + 35
oPrinter:Box( nLiIni , nMinCol, nLiFim ,nMaxCol )

oPrinter:say (nLi+25 ,nCoClass   ,"  C"			, oFont12n	)
oPrinter:line(nLiIni ,nCoTRT    -05 	,nLiFim ,nCoTRT    -05)

oPrinter:say (nLi+25 ,nCoTRT     ,"TRT"        	, oFont12n	)
oPrinter:line(nLiIni ,nCoCodigo -05 	,nLiFim ,nCoCodigo -05)

oPrinter:say (nLi+25 ,nCoCodigo  ,"Código"     	, oFont12n	)
oPrinter:line(nLiIni ,nCoDescr  -05 	,nLiFim ,nCoDescr  -05)

//oPrinter:say (nLi+25 ,nCoDescr   ,"Descrição"  	, oFont12n	)    - Assis em 11/08/23 - Chamado 67181
oPrinter:say (nLi+25 ,nCoDescr   ,"Descrição                                    << "+aRelat[_POSCLSS]+" >>"  	, oFont12n	)

oPrinter:line(nLiIni ,nCoSetup  -05 	,nLiFim ,nCoSetup  -05)

oPrinter:say (nLi+15 ,nCoPeca-03 ,"Tempos"      , oFont12n	)
nLi+=20
oPrinter:line(nLi ,nCoSetup-05 ,nLi ,nMaxCol)

nLi+=15
//oPrinter:say (nLi ,nCoSetup   	 ,"Setup"       , oFont12n	)
oPrinter:say (nLi ,nCoSetup   	 ,"Pç/Hr"       , oFont12n	)
oPrinter:line(nLi-15 ,nCoPeca   -05  ,nLiFim ,nCoPeca   -05)

oPrinter:say (nLi ,nCoPeca       ,"Peça"        , oFont12n	)
oPrinter:line(nLi-15 ,nCoTotal  -05 	,nLiFim ,nCoTotal  -05)

oPrinter:say (nLi ,nCoTotal      ,"Total"       , oFont12n	)

nLi := nLiFim + 15

Return nLi


Static Function CMToPix(nVlrCM)
	nfator:=(10 * nVertRes / nVertSize )
	nVlrPix := Round(nVlrCM * nFator,1)
Return nVlrPix

Static Function fHorario(nVal)
	nHor  :=INT(nVal)
	nDec  :=nVal-nHor
	nMin  :=nDec*60
	nDec  :=nMin-Int(nMin)
	nMin  :=Int(nMin)
	nSeg  :=nDec*60

	cTime:=alltrim(Str(nHor,5))+":"+Strzero(nMin,2)+":"+Strzero(nSeg,2)

Return cTime


//----------------------------------------------------------------------------------------------------------------------
User Function PDFConv(cDiretorio,cArquivo)
//----------------------------------------------------------------------------------------------------------------------

Local cJPGFileName  := ""
Local cWaitRunExec  := ""
Local cPDFFileToJPG := Alltrim(cDiretorio + cArquivo)
Local cIPServer     := GetServerIP()

Private cImgMagickPath := ALLTRIM(GETMV("ES_IMAGEMA")) //Caminho da instalação do Image Magick - nao executao de Program Files

BEGIN SEQUENCE

IF !File( cPDFFileToJPG , 1 ) //FullPath Use File( cJPGFileName ) se desejar verificar a Partir do RootPath do Protheus
	BREAK
EndIF

cNomeTraba		:= IIF(!EMPTY(cArquivo),alltrim(STRTRAN(cArquivo,".pdf","")),CriaTrab( NIL , .F. ))
cJPGFileName 	:= "\\"+cIPServer+"\ImageTemp\"+( cNomeTraba + ".jpg" )
cTXTFileName 	:= "\\"+cIPServer+"\ImageTemp\"+( cNomeTraba + ".txt" )

//Aadd(aDeletJPG,cTXTFileName)
//Aadd(aDeletJPG,cJPGFileName)

cImgMagickPath := AllTrim( cImgMagickPath )
IF !( SubStr( cImgMagickPath , -1 ) == "\" )
	cImgMagickPath += "\"
EndIF

cWaitRunExec := cImgMagickPath + "convert.exe"
IF ( " " $ cWaitRunExec )
	cWaitRunExec  := '"' + cWaitRunExec   + '"'
EndIF

cOrient:=fOrient(cPDFFileToJPG,cTXTFileName,cNomeTraba) //verifica a orientacao do PDF e faz a rotacao (se necessario) durante a conversao para JPG

If cOrient='P'
	cComando:=cWaitRunExec + " -density 400  -rotate 90 " + alltrim(cPDFFileToJPG) + " "+alltrim(cJPGFileName)
else

	cComando:=cWaitRunExec + " -quality 60 -density 200  " + alltrim(cPDFFileToJPG) + " "+alltrim(cJPGFileName)
end

IF !( WaitRunSrv( cComando, .T. , cImgMagickPath ) )
//	cJPGFileName := ""
//	BREAK
EndIF

nContFile:=0
aRetFile:={}

If File(cJPGFileName)
	Aadd(aRetFile,cJPGFileName)
	//Aadd(aDeletJPG,cJPGFileName)
End

cPulaNome:=STRTRAN(cJPGFileName,".jpg","")

While File(cPulanome+"-"+Str(nContFile,1)+".jpg")
	Aadd(aRetFile,cPulanome+"-"+Str(nContFile,1)+".jpg")
	//Aadd(aDeletJPG,cPulanome+"-"+Str(nContFile,1)+".jpg")
	nContFile++
End

END SEQUENCE

Return( aRetFile )

//-----------------------------------------------------------
Static Function fOrient(cPDFFileToJPG,cTXTFileName,cNomeArq)
//-----------------------------------------------------------
Local cOrient:='R'
Local nDim2:=0
Local nDim1:=0

Local cIPServer     := GetServerIP()

cWaitRunExec := cImgMagickPath + "identify.exe"

cComando:=cWaitRunExec+' -verbose ' +alltrim(cPDFFileToJPG) +" > "+cTXTFileName

MEMOWRITE(  "\\"+cIPServer+"\ImageTemp\"+( cNomeArq + ".bat" ),ccomando ) // Grava comando no bat
WaitRunSrv( "\\"+cIPServer+"\ImageTemp\"+( cNomeArq + ".bat" ), .f.,cImgMagickPath )

//Aadd(aDeletJPG,"\\"+cIPServer+"\ImageTemp\"+ cNomeTraba + ".bat" )

nContSeg:=0
While !file(cTXTFileName).And.nContSeg<100
	nContSeg++
	inkey(1)
End

If FT_FUse( cTXTFileName ) <> -1
	FT_FGOTOP()
	While !FT_FEOF()

		cLinha := AllTrim( FT_FREADLN() )

		IF !"Geometry" $ cLinha
			FT_FSKIP()
			LOOP
		End
		nPos:=AT(":",cLinha)
		cLinha:=Alltrim(Substr(cLinha,nPos+1))

		nPos:=AT("x",cLinha)
		nDim1:=Val(Substr(cLInha,1,nPos-1))

		cLinha:=Alltrim(Substr(cLinha,nPos+1))
		nPos:=AT("+",cLinha)

		nDim2:=Val(Substr(cLInha,1,nPos-1))

		Exit
	End

	If nDim1>nDim2 //indica que a largura eh maior que a altura = paisagem
		cOrient:='P'
	Else
		cOrient:='R'
	End
else
	alert('Não consegui abrir detalhes do arquivo '+cTXTFileName)
End
FT_FUSE()

Return cOrient


//Busca Endereço Entrada (WMS)
Static Function xEndEnt(cProduto,cLocal)

Local cRet := ""
Local cArmaz := SubStr(cLocal, 1, 2)

IF cArmaz == "20"
	DbSelectArea("SB5")
	DbSetOrder(1)
	SB5->(dbGotop())
	
	IF DBSeek(xFilial("SB5")+cProduto)
		cRet := ALLTRIM(SB5->B5_ENDENT)
	ENDIF

ENDIF
Return cRet
