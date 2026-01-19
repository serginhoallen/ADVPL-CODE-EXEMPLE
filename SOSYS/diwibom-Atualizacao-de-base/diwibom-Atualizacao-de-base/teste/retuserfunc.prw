//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"

//Legendas
Static oBmpVerde    := LoadBitmap( GetResources(), "BR_VERDE")
Static oBmpVermelho := LoadBitmap( GetResources(), "BR_VERMELHO")
Static oBmpPreto    := LoadBitmap( GetResources(), "BR_PRETO")


User Function TestaGetFuncArray()
	Local aArea := GetArea()
	//Objetos da Janela
	Private oDlgPvt
	Private oMsGetSBM
	Private aHeadSBM := {}
	Private aColsSBM := {}
	Private oBtnFech
	Private oBtnLege
	//Tamanho da Janela
	Private    nJanLarg    := 700
	Private    nJanAltu    := 500
	//Fontes
	Private    cFontUti   := "Tahoma"
	Private    oFontAno   := TFont():New(cFontUti,,-38)
	Private    oFontSub   := TFont():New(cFontUti,,-20)
	Private    oFontSubN  := TFont():New(cFontUti,,-20,,.T.)
	Private    oFontBtn   := TFont():New(cFontUti,,-14)

	//Criando o cabeçalho da Grid
	//              Título               Campo        Máscara                        Tamanho                   Decimal                   Valid               Usado  Tipo F3     Combo
	aAdd(aHeadSBM, {"",                  "XX_COR",    "@BMP",                        15,                        ".F.",                    "   ",              "C",   "",    "V",     "",      "",        "", "V"})
	aAdd(aHeadSBM, {"Nome",              "BM_GRUPO",  "",                            15,                        ".F.",                    ".T.",              "C",   "",    ""} )
	aAdd(aHeadSBM, {"Arquivo",           "BM_STATUS", "",                            15,                        ".F.",                    ".T.",              "C",   "",    "1=Novo;2=Remanufaturado;3=Reciclado;4=Usado"} )
	aAdd(aHeadSBM, {"Data",              "BM_DESC",   "",                            15,                        ".F.",                    ".T.",              "C",   "",    ""} )
	aAdd(aHeadSBM, {"Hora",              "BM_PROORI", "",                            15,                        ".F.",                    ".T.",              "C",   "",    "1=Original;0=Nao Original"} )

	Processa({|| fCarAcols()}, "Processando")

	//Criação da tela com os dados que serão informados
	DEFINE MSDIALOG oDlgPvt TITLE "SOSYS - Buisness Insight" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
	//Labels gerais
	@ 004, 003 SAY "TST"                SIZE 200, 030 FONT oFontAno  OF oDlgPvt COLORS RGB(149,179,215) PIXEL
	@ 004, 050 SAY "Listagem de"        SIZE 200, 030 FONT oFontSub  OF oDlgPvt COLORS RGB(031,073,125) PIXEL
	@ 014, 050 SAY "Fontes Diferentes"  SIZE 200, 030 FONT oFontSubN OF oDlgPvt COLORS RGB(031,073,125) PIXEL

	//Botões
	@ 006, (nJanLarg/2-001)-(0067*01) BUTTON oBtnFech  PROMPT "Fechar"        SIZE 065, 018 OF oDlgPvt ACTION (oDlgPvt:End())                               FONT oFontBtn PIXEL
	@ 006, (nJanLarg/2-001)-(0067*02) BUTTON oBtnLege  PROMPT "Legenda"       SIZE 065, 018 OF oDlgPvt ACTION (fLegenda())                                  FONT oFontBtn PIXEL

	//Grid dos grupos
	oMsGetSBM := MsNewGetDados():New(    029,;                //nTop      - Linha Inicial
	003,;                //nLeft     - Coluna Inicial
	(nJanAltu/2)-3,;     //nBottom   - Linha Final
	(nJanLarg/2)-3,;     //nRight    - Coluna Final
	,;                   //nStyle    - Estilos para edição da Grid (GD_INSERT = Inclusão de Linha; GD_UPDATE = Alteração de Linhas; GD_DELETE = Exclusão de Linhas)
	"AllwaysTrue()",;    //cLinhaOk  - Validação da linha
	,;                   //cTudoOk   - Validação de todas as linhas
	"",;                 //cIniCpos  - Função para inicialização de campos
	{},;                 //aAlter    - Colunas que podem ser alteradas
	,;                   //nFreeze   - Número da coluna que será congelada
	9999,;               //nMax      - Máximo de Linhas
	,;                   //cFieldOK  - Validação da coluna
	,;                   //cSuperDel - Validação ao apertar '+'
	,;                   //cDelOk    - Validação na exclusão da linha
	oDlgPvt,;            //oWnd      - Janela que é a dona da grid
	aHeadSBM,;           //aHeader   - Cabeçalho da Grid
	aColsSBM)            //aCols     - Dados da Grid
	oMsGetSBM:lActive := .F.

	ACTIVATE MSDIALOG oDlgPvt CENTERED

	RestArea(aArea)
Return

/*------------------------------------------------*
 | Func.: fCarAcols                               |
 | Desc.: Função que carrega o aCols              |
 *------------------------------------------------*/
 
Static Function fCarAcols()
    Local aArea  := GetArea()
    Local cQry   := ""
    Local nAtual := 0
    Local nTotal := 0
    Local nX     := 0
    Local aRet   := {} 
    Local nCount := {}   
    Local aType  := {}  
    Local aFile  := {}  
    Local aLine  := {}  
    Local aDate  := {}  
    Local aTime  := {}    
    Local oBmpAux

    aRet := GetFuncArray('U_*', aType, aFile, aLine, aDate,aTime)
     
     
    //Setando o tamanho da régua
    For nX := 0 to len(aRet) 
     
        //Atualizar régua de processamento
        nAtual++
        IncProc("Adicionando " + Alltrim(aRet[nX]) + " (" + cValToChar(nAtual) + " de " + cValToChar(nTotal) + ")...")
         
        //Definindo a legenda padrão como preto
        oBmpAux := oBmpPreto
         
        //Se for Original será verde
        If aRet[nX] $ "U_"
            oBmpAux := oBmpVerde
         
        //Senão, se for Não Original, será vermelho
        //ElseIf QRY_SBM->BM_PROORI == '0'
        //    oBmpAux := oBmpVermelho
        EndIf
         
        //Adiciona o item no aCols
        aAdd(aColsSBM, { ;
            oBmpAux,;
            aret,;
            afile ,;
            adate,;
            atime,;
            .F.;
        })
         
    next 
 
     
Return
 
/*--------------------------------------------------------*
 | Func.: fLegenda                                        |
 | Desc.: Função que mostra uma descrição das legendas    |
 *--------------------------------------------------------*/
 
Static Function fLegenda()
    Local aLegenda := {}

    aAdd(aLegenda, {"BR_PRETO",    "Padrão"})
    aAdd(aLegenda, {"BR_VERDE",    "Igual"})
    aAdd(aLegenda, {"BR_VERMELHO", "Divergente"})
     
    BrwLegenda("Fontes", "Legenda", aLegenda)
Return
