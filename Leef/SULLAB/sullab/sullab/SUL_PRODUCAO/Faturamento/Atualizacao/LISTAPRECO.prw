#INCLUDE "PROTHEUS.CH"
#include "MSOle.Ch"

#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

#define OLECREATELINK  400
#define OLECLOSELINK   401
#define OLEOPENFILE    403
#define OLESAVEASFILE  405
#define OLECLOSEFILE   406
#define OLESETPROPERTY 412
#define OLEWDVISIBLE   "206"
#define WDFORMATTEXT   "2" 
#define WDFORMATPDF    "17" // Formato PDF

User Function LisPreSlb()
Static aArea			:= GetArea()						//Armazena area atual
Static hWord         := Nil
Static xWord 		:= GetMv("MV_PATWORD") 
Static xORCA         := "LISPRE.DOT"	//Objeto usado para preenchimento
//  Static DOS DOTS
// E:\TOTVS\ERP\Protheus12\Protheus_Data\system\dots
Static xCaminho      := GetMv("MV_PATTERM")
Static cDtEmissao,cProposta,nProposta,nNOME_LINHA := ""
Static cDirP         := xCaminho + "\"
Static nTotProsp		:= 0								//Total da proposta comercial
Static nTotProdutos  := 0								//Total dos Produtos
Static nI			:= 0                               	//Usado no laco do WHILE
Static kk            := 0
Static kkd           := 0
Static aParc         := {}
Static nRet          := 0
Static _Linha        := space(4)
Static _cAlias		:= GetNextAlias()    
private _e_saida      := .F.
cDtEmissao	:= Dtoc(date())
cProposta := DA0->DA0_CODTAB
nProposta := alltrim(DA0->DA0_DESCRI)
_CONF_ := "N"
cNomeWord	:=	""
cNomeWord	:= xCaminho + "\listapreco_"+cProposta+".doc"
cNomePDF    := xCaminho + "\Lista_Precos_"+nProposta+".pdf" 
DEFINE MSDIALOG _oPT00005 FROM  50, 050 TO 300,600 TITLE OemToAnsi('Impressão L. Preço Cod: ' + cProposta + "-" + nProposta) PIXEL	// "Movimenta‡„o Banc ria"
@ 010,005 SAY "Todas Linhas?[S/N]:" OF _oPT00005 PIXEL SIZE 070,009
@ 010,070 MSGET _CONF_ PICTURE "@!" valid _CONF_$('SN') OF _oPT00005 PIXEL SIZE 010,009 
@ 020,005 SAY "Linha(Grupo/Estoq):" OF _oPT00005 PIXEL SIZE 070,009
@ 020,070 MSGET _Linha PICTURE PesqPict('SBM','BM_GRUPO') F3 CpoRetF3('BM_GRUPO','SBM') WHEN _CONF_='N' OF _oPT00005 PIXEL SIZE 80,009 HASBUTTON 
@ 035,005 Button OemToAnsi("Ok")  Size 036,016 Action (_oPT00005:End())
@ 035,070 Button OemToAnsi("Sair")   Size 036,016 Action Fecha()
Activate Dialog _oPT00005 CENTERED

if _e_saida .or. cProposta = ""
//       OLE_CloseFile( hWord )                                                                      
 //      OLE_CloseLink( hWord, .F. )
   return 
endif
If !File(xWord + '\' + xORCA)
   	MsgInfo("Arquivo Modelo nãp Staticizado " + chr(13) + chr(10) + " Arq :" + xWord + '\' + xORCA ,cCadastro)
   	Return
Endif
if ! ExistDir(xCaminho)  
    nRet := MakeDir( xCaminho )
    if nRet != 0
        MsgInfo( "Não foi possível criar o diretório. Erro: " + cValToChar( FError() ) )
        Return
     endif
endif     
cQuery := "SELECT DISTINCT DA1.DA1_FILIAL,DA1.DA1_CODTAB,DA1.DA1_CODPRO, CASE WHEN DA1.DA1_PRCVEN > 1 THEN format(DA1.DA1_PRCVEN, 'C', 'pt-br') ELSE ('SOB CONSULTA') END AS PRECO, DA1.R_E_C_N_O_,SB1.B1_DESC AS PRODUTO,SBM.BM_DESC AS LINHA"
cQuery += " FROM "+RetSqlName('DA1')+" AS DA1 "
cQuery += " INNER JOIN "+RetSqlName('SB1')+" AS SB1 ON SB1.B1_COD = DA1.DA1_CODPRO "
cQuery += " INNER JOIN "+RetSqlName('SBM')+" AS SBM ON SBM.BM_GRUPO = SB1.B1_GRUPO "
cQuery += " WHERE DA1.D_E_L_E_T_ <> '*' "
cQuery += "   AND SBM.D_E_L_E_T_ <> '*' "
cQuery += "   AND SB1.D_E_L_E_T_ <> '*' "
cQuery += "   AND SB1.B1_MSBLQL = '2' "
cQuery += "   AND SB1.B1_CODFAB IN " + FormatIn("000001/000002/000003/000004","/") 
if _CONF_ = "N"
	cQuery += "   AND SB1.B1_GRUPO = '" + _Linha + "' "
endif
cQuery += "   AND (DA1.DA1_CODTAB = '" + cProposta + "') "
cQuery += "   ORDER BY DA1.DA1_CODTAB, LINHA, PRODUTO"
//Criar alias temporário
TCQUERY cQuery NEW ALIAS (_cAlias)
DbSelectArea(_cAlias)
DbGoTop()
If (_cAlias)->(Eof())
	MsgAlert('Nada Selecionado ',' ATENCAO ')  //"Relatório vazio! Verifique os parâmetros."##"Atenção"
	return
else
bOk := CpyS2T( xWord + '\' + xORCA, xCaminho, .F. )
hWord := (execInClient(OLECREATELINK, {"TMSOLEWORD97"}))[1]
if !OLE_WordIsOk(hWord)
	MsgStop("Não Está Ok a Conexao com MSOLE ")
	Return
endif
OLE_NewFile( hWord, xCaminho + '\' + xORCA ) //indica que deve ser arquivo o .Dot da variavel cArquivo
OLE_SetPropertie( hWord, oleWdVisible, .F. ) //indica que o word deve estar visivel
OLE_SetProperty( hWord, oleWdWindowState, '1' )
lFim = .F.
MsAguarde({|lFim| CarregaMSWD(@lFim)},"Processamento","Aguarde a finalização do processamento...",.T.)

//        /*  INICIO - SOMENTE UMA LINHA */ 
//        nNOME_LINHA:= (_cAlias)->LINHA
//        OLE_SetDocumentVar(hWord,'NOME_LINHA'	,nNOME_LINHA)
//        OLE_SetDocumentVar(hWord,'cDtEmissao'	,cDtEmissao)
//       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//       //³ Atualiza variaveis do item - Tabela³
//       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//    	While (_cAlias)->(!Eof()) 
//	    	nI++
//	    	OLE_SetDocumentVar(hWord,"cCodProd1"+Alltrim(str(nI))  ,Alltrim((_cAlias)->DA1_CODPRO) )
//	    	OLE_SetDocumentVar(hWord,"cProd1"+Alltrim(str(nI))  ,(_cAlias)->PRODUTO )
//      		OLE_SetDocumentVar(hWord,"nValUni1"+Alltrim(str(nI)),alltrim((_cAlias)->PRECO))
//     		dbSelectArea((_cAlias))
//	    	dbSkip()
//	    Enddo
//        /*  FINAL - SOMENTE UMA LINHA */ 
//        If nI > 0
//        	OLE_SetDocumentVar(hWord,"nItens_LP",alltrim(Str(nI))) //Nome do indicado da tabela no WORD
//            OLE_UpdateFields( hWord ) //faz o update dos campos
//        	OLE_ExecuteMacro(hWord,"Itens_LP") // Nome da macro usada para atualizar os itens	
//        else	
//            MsgStop("Não foi possível Gerar a Lista !", "Atenção")
//            RestArea(aARea)                              
//            Return
//        Endif
endif
OLE_UpdateFields( hWord ) //faz o update dos campos
execInClient(OLESAVEASFILE, { hWord, cNomePDF, "", "", "0", WDFORMATPDF } )
sleep(500)
execInClient( OLECLOSEFILE, { hWord } )
hWinWord := execInClient( OLECLOSELINK, { hWord, 1 } )
(_cAlias)->(DbCloseArea())
nRet := ShellExecute("open", cNomePDF, "", cDirP, 1)
 If nRet <= 32
     MsgStop("Não foi possível abrir o arquivo " +cNomePDF+ "!", "Atenção")
 EndIf
RestArea(aARea)                              
Return

StatiC Function Fecha()
_e_saida := .T.
cProposta := ""
//MsgStop("o _e_saida esta " + iif(_e_saida,"VERDADEIRO","FALSO"))
Close(_oPT00005)
Return





Static Function CarregaMSWD(lFim)
 
local nI			:= 0                               	//Usado no laco do WHILE
local kk            := 0
local kkd           := 0
        /*  INICIO - SOMENTE UMA LINHA */ 
        nNOME_LINHA:= (_cAlias)->LINHA
        OLE_SetDocumentVar(hWord,'NOME_LINHA'	,nNOME_LINHA)
        OLE_SetDocumentVar(hWord,'cDtEmissao'	,cDtEmissao)
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Atualiza variaveis do item - Tabela³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        _codlinatu := (_cAlias)->LINHA
    	While (_cAlias)->(!Eof()) 
    	    if (_cAlias)-LINHA <> _codlinatu
    	        OLE_SetDocumentVar(hWord,'NOME_LINHA'	,nNOME_LINHA)
        		_codlinatu := (_cAlias)->LINHA
    	    endif
     		If lFim
          		MsgInfo("Cancelado!","Fim")
          		Exit
      		Endif  
      		MsProcTxt("Lendo Linha "+ trim(_codlinatu) + CRLF +  " Item: " + (_cAlias)->DA1_CODPRO )
	    	nI++
	    	OLE_SetDocumentVar(hWord,"cCodProd1"+Alltrim(str(nI))  ,Alltrim((_cAlias)->DA1_CODPRO) )
	    	OLE_SetDocumentVar(hWord,"cProd1"+Alltrim(str(nI))  ,(_cAlias)->PRODUTO )
      		OLE_SetDocumentVar(hWord,"nValUni1"+Alltrim(str(nI)),alltrim((_cAlias)->PRECO))
     		dbSelectArea((_cAlias))
	    	dbSkip()
	    Enddo
        /*  FINAL - SOMENTE UMA LINHA */ 
        if !lFim
        	If nI > 0
        		OLE_SetDocumentVar(hWord,"nItens_LP",alltrim(Str(nI))) //Nome do indicado da tabela no WORD
        		OLE_ExecuteMacro(hWord,"Itens_LP") // Nome da macro usada para atualizar os itens	
        	else	
            	MsgStop("Não foi possível Gerar a Lista !", "Atenção")
            	RestArea(aARea)                              
            	return
        	Endif
        endif

Return

