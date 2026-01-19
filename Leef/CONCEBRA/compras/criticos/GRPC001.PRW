#include "rwmake.ch"   
#INCLUDE "FiveWin.ch"
#INCLUDE "COLORS.CH"  
#include "tbiconn.ch"
#DEFINE CAB_ARQTMP1  01
#DEFINE CAB_POSATU  02
#DEFINE CAB_SAYGET  03
#DEFINE CAB_HFLD1   04
#DEFINE CAB_HFLD2   05
#DEFINE CAB_HFLD3   06
#DEFINE CAB_MARK	 07
#DEFINE CAB_GETDAD  08
#DEFINE CAB_PCFORN 09
#DEFINE CAB_MSMGET  10
#DEFINE CAB_ULTAVAL 11 
#DEFINE CAB_ULTOCOR  12 
//#DEFINE CAB_HFLD4 13
//#DEFINE CAB_ARQTMP3  14 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmenter Mostra os Campos                        ³
//³    3 - Avalia Grupo Critico                                  ³
//³    4 - Consolida Avaliação                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GRPC001   ³Autor  ³Reiner Trennepohl      ³ Data ³14.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de analise dos grupos criticos                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³MV_PAR01: Filtra Grupo CriticoxAvaliador?                    ³±±
±±³Parametros³MV_PAR02: Trazer Marcado p/Avaliacao?                        ³±±
±±³Parametros³MV_PAR03: Trazer Marcado p/Consolidacao?                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina permite as operacoes de pesquisa e analise dos   ³±±
±±³          ³Grupos Criticos. Ele tem como objetivo permitir a analise dos³±±
±±³          ³Grupos Criticos e seus Fornecedores, bem como avaliar o Gru- ³±±
±±³          ³po Crítico do Fornececedor e Consolidação dessa avaliação pe-³±±
±±³          ³lo Comprador.                                                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User FUNCTION GRPC001()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aFixe 	:= {	{ OemToAnsi("Dt Validade "),"AD_DTVALGC" },;
{ OemToAnsi("Grp Crítico"),"AD_GRUPO" },;
{ OemToAnsi("Descrição"),"AD_NOMGRUP" },;
{ OemToAnsi("Fornecedor"),"AD_FORNECE" },;
{ OemToAnsi("Loja Fornec."),"AD_LOJA" },;
{ OemToAnsi("Nome"),"AD_NOMEFOR" },;
{ OemToAnsi("Avaliador"),"AD_USRAVAL" },;
{ OemToAnsi("Nome"),"AD_NOMEUSR" }}
Local aIndexSAD := {}
Local aGrupo	:= UsrGrComp(RetCodUsr())
Local aCores    := {{ "AD_CONSOLI=='S'.And. !Empty(AD_DTAVALT)",'BR_PRETO'},;// Esperando consolidacao Comprador
{ "Empty(AD_DTAVALT).Or.AD_DTVALGC<=dDataBase",'DISABLE' },;	//Validade expirada ou nao Avaliado
{ "(AD_DTVALGC-nLimMinGC) > dDataBase",'ENABLE'},;					        // No Prazo da Validade
{ "AD_DTVALGC>dDataBase.And.((AD_DTVALGC-nLimMinGC) <= dDataBase)",'BR_AMARELO'}} //No Prazo Limite
Local cFiltraSAD:= ""
Local lFiltra   := .F.

PRIVATE lAvali    := GetMv("MV_RESTAVA")=="S"   // Restringe Avaliador
PRIVATE nLimMaxGC	:= GetMv("MV_AVMAXGC")  //365  --> buscar do cadastro de grupo critico AD_PRZAVAL
PRIVATE nLimMinGC	:= GetMv("MV_AVMINGC")  // 30         
PRIVATE cEmailCom := GetMv("MV_MAILCOM")
PRIVATE aRotina := {{"Pesquisar", "Pesqbrw", 0 , 1 },;
{"Visualisar", "U_gc001Analis", 0 , 2 },;
{"Avaliar", "U_gc001Analis", 0 , 3 },;
{"Consolidar", "U_gc001Analis", 0 , 4 },;
{"Ocorrências", "U_gc001Analis", 0 , 5 },;
{"Legenda","U_A001Legenda", 0 , 8 }}
PRIVATE MT001CUser := RetCodUsr()
PRIVATE MT001NUser := UsrRetName(RetCodUsr())   
PRIVATE bFiltraBrw := {|| Nil }
PRIVATE cCadastro := OemToAnsi("Grupo CríticoxFornecedor")
PRIVATE cNumGC    := Space(4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("MTGC01",.F.)
SetKey( VK_F12 ,{|| Pergunte("MTGC01",.T.)})
lAvali  := If(MV_PAR01==1,lAvali,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Filtragem                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltraSAD := "AD_FILIAL=='"+xFilial("SAD")+"' .And. AD_GRUPCRI=='S' "   
If lAvali // Filtrar tb o Usuário
	cFiltraSAD  += ".And. AD_USRAVAL=='"+MT001CUser+"'"
	/*
	If ( Ascan(aGrupo,"*") == 0 )  // Pegar o Grupo q esta no cad Solicitantes????
	// assim não precisaria pegar o código do usario no SBM
	// Ver como funcionaria isso
	cFiltraSAD  += ".And.(AD_GRUPCOM=='"+Space(Len(SAD->AD_GRUPCOM))+"'"
	aEval(aGrupo,{|x| cFiltraSAD += ".Or.AD_GRUPCOM=='"+x+"'"})
	cFiltraSAD  += ")"
	EndIf
	*/
EndIf
bFiltraBrw := {|| FilBrowse("SAD",@aIndexSAD,@cFiltraSAD) }
Eval(bFiltraBrw)
MBrowse( 6, 1,22,75,"SAD",aFixe,,,,,aCores )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade da rotina                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SAD")
RetIndex("SAD")
dbClearFilter()
aEval(aIndexSAD,{|x| Ferase(x[1]+OrdBagExt())})
SetKey( VK_F12, Nil )
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³gc001Analis³Autor  ³Reiner Trennepohl      ³ Data ³14.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de analise dos grupos griticos                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                      ³±±
±±³          ³ExpN2: Numero do Registro                                    ³±±
±±³          ³ExpN3: Opcao do MBrowse                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function gc001Analis(cAlias,nReg,nOpcX)

Local aArea		:= GetArea()
Local aTitles   := { OemToAnsi("Avaliar"),OemToAnsi("Fornecedor"),OemToAnsi("Histórico"),OemToAnsi("Ocorrências") }	
Local aAvalia   := {}
Local aHeadUltA := {}  
Local aHeadUltO := {}
Local aHeadLstN := {}
Local aCabec    := {"",0,Array(15,2),Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil}
Local bPage	:= {|n| Eval(oFolder:bSetOption,1),oFolder:nOption:=1,gc001Page(n,@aCabec,@aAvalia,nOpcX)}
Local cLoteCtb  := ""
Local cArqCtb   := ""
Local c652      := ""
Local nOpcA	    := 0
Local nX	    := 0
Local nOpcGetd  := nOpcX
Local nHdlPrv   := 0
Local nTotalCtb := 0
Local nScanCot  := 0
Local nPosNumCot:= 0
Local nSaveSX8  := GetSX8Len()
Local lUsr      := Iif(nOpcX>2,VldUsuGC(RetCodUsr(),nOpcX),.T.) 
Local oDlg
Local oFolder
Local oFont

PRIVATE lMarkAval := MV_PAR02==1
PRIVATE lMarkCons := MV_PAR03==1
PRIVATE aHeader := {}
PRIVATE aCols   := {}
PRIVATE aTela   := {}
PRIVATE aGets   := {}

If lUsr      

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Efetua a montagem dos dados referentes ao fornecedor            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SA2")
   dbSetOrder(1)
   MsSeek(xFilial("SA2")+SAD->AD_FORNECE+SAD->AD_LOJA)
   RegToMemory("SA2",.F.,.T.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Efetua a montagem dos dados a serem exibidos pelo programa      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaMontaGC(@aCabec,@aAvalia,@aHeadUltA,@aHeadUltO,@aHeadLstN,nOpcX==2,nOpcX)

		dbSelectArea(aCabec[CAB_ARQTMP1]) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Folder 1 - Cabeçalho                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		DEFINE MSDIALOG oDlg TITLE OemToAnsi("Análise dos Grupos Críticos") From 09,05 TO 60,180 OF oMainWnd		
		DEFINE FONT oFont SIZE 8,0 BOLD
		@ 018,001 SAY   aCabec[CAB_SAYGET,1,1] PROMPT RetTitle("AD_GRUPO") SIZE 20,09 PIXEL OF oDlg
		@ 018,025 MSGET aCabec[CAB_SAYGET,2,1] VAR aCabec[CAB_SAYGET,2,2] PICTURE PesqPict("SAD","AD_GRUPO",4) SIZE 40,09 WHEN .F. PIXEL OF oDlg
		@ 018,080 MSGET aCabec[CAB_SAYGET,3,1] VAR aCabec[CAB_SAYGET,3,2] PICTURE PesqPict("SAD","AD_NOMGRUP",30) SIZE 150,09 WHEN .F. PIXEL OF oDlg
		oFolder := TFolder():New(40,01,aTitles,{"HEADER"},oDlg,,,,.T.,.F.,500,250)
		oFolder:bSetOption:={|x| gc001Fld(x,oFolder:nOption,oFolder,@aCabec)}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Folder 1 - Planilha de Avaliacao/Consolidacao                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                              l.bx/col.dir
	   aCabec[CAB_MARK]:=MsSelect():New(aCabec[CAB_ARQTMP1],"PLN_OK",,aCabec[CAB_HFLD1],.F.,"XX",{003,004,235,496},,,oFolder:aDialogs[1])
		aCabec[CAB_MARK]:oBrowse:lCanAllMark := .F.
		If nOpcX > 2
			aCabec[CAB_MARK]:bMark := {|| gc001Marca(@aCabec,@aAvalia,nOpcX) }
		Else
			aCabec[CAB_MARK]:bAval := {|| .T. }
			nOpcGetd := 2
		EndIf 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Folder 2 - Planilha do Fornecedor                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		MaListNFF("","","",@aHeadLstN)
		@ 001,002 TO 145,496 LABEL OemToAnsi("Fornecedor") PIXEL OF oFolder:aDialogs[2] 
		aCabec[CAB_MSMGET] := MsMGet():New("SA2",SA2->(RecNo()),1,,,,,{006,006,140,492 },,2,,,,oFolder:aDialogs[2],,.T.,,,.T.)
		@ 150,002 TO 235,496 LABEL OemToAnsi("Histórico Fornecedor") PIXEL OF oFolder:aDialogs[2]
		@ 156,006 LISTBOX aCabec[CAB_PCFORN] FIELDS TITLE "" SIZE 486,075	OF oFolder:aDialogs[2] PIXEL
				
	    aCabec[CAB_PCFORN]:aHeaders := aHeadLstN
		aCabec[CAB_PCFORN]:SetArray({aHeadLstN})
		aCabec[CAB_PCFORN]:bLine := {|| aCabec[CAB_PCFORN]:aArray[aCabec[CAB_PCFORN]:nAt] } 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Folder 3 - Planilha de Historico de Avaliacoes                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	MaUltAval("","","",@aHeadUltA) 
	                        
		@ 001,002 TO 065,496 LABEL OemToAnsi("Fornecedor") PIXEL OF oFolder:aDialogs[3]
		
		@ 008,005 MSGET aCabec[CAB_SAYGET,07,1] VAR aCabec[CAB_SAYGET,07,2] PICTURE PesQPict("SAD","AD_FORNECE",6) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]
		@ 008,060 MSGET aCabec[CAB_SAYGET,08,1] VAR aCabec[CAB_SAYGET,08,2] PICTURE PesQPict("SAD","AD_LOJA",6) SIZE 20,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]
		@ 008,090 SAY RetTitle("AD_NOMEFOR") SIZE 38,09 PIXEL OF oFolder:aDialogs[3]
		@ 008,110 MSGET aCabec[CAB_SAYGET,09,1] VAR aCabec[CAB_SAYGET,09,2] PICTURE PesqPict("SAD","AD_NOMEFOR",40) SIZE 258,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]
		@ 008,390 SAY RetTitle("AD_DTVALGC") SIZE 38,09 PIXEL OF oFolder:aDialogs[3]
		@ 008,430 MSGET aCabec[CAB_SAYGET,10,1] VAR aCabec[CAB_SAYGET,10,2] PICTURE PesqPict("SAD","AD_DTVALGC",10) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]
		
		@ 024,005 TO 061,490 LABEL OemToAnsi("Última Avaliação Técnica") PIXEL OF oFolder:aDialogs[3]
		
		@ 030,007 SAY "Obs.Avaliador" SIZE 38,09 PIXEL OF oFolder:aDialogs[3]
		@ 030,058 MSGET aCabec[CAB_SAYGET,05,1] VAR aCabec[CAB_SAYGET,05,2] PICTURE PesQPict("SAD","AD_OBSAVAL",120) SIZE 310,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]	
		@ 030,390 SAY RetTitle("AD_DTAVALT") SIZE 38,09 PIXEL OF oFolder:aDialogs[3]
		@ 030,430 MSGET aCabec[CAB_SAYGET,06,1] VAR aCabec[CAB_SAYGET,06,2] PICTURE PesQPict("SAD","AD_DTAVALT",10) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]
		@ 045,007 SAY "Obs.Comprador" SIZE 38,09 PIXEL OF oFolder:aDialogs[3]
		@ 045,058 MSGET aCabec[CAB_SAYGET,12,1] VAR aCabec[CAB_SAYGET,12,2] PICTURE PesQPict("SAD","AD_OBSCONS",120) SIZE 310,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]	
		@ 045,390 SAY RetTitle("AD_DTCONSC") SIZE 38,09 PIXEL OF oFolder:aDialogs[3]
		@ 045,430 MSGET aCabec[CAB_SAYGET,11,1] VAR aCabec[CAB_SAYGET,11,2] PICTURE PesQPict("SAD","AD_DTCONSC",10) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[3]
		
		@ 070,002 TO 235,496 LABEL OemToAnsi("Avaliações") PIXEL OF oFolder:aDialogs[3]
	 	@ 078,006 LISTBOX aCabec[CAB_ULTAVAL] FIELDS TITLE "" SIZE 485,153	OF oFolder:aDialogs[3] PIXEL
		
		aCabec[CAB_ULTAVAL]:aHeaders := aHeadUltA
		aCabec[CAB_ULTAVAL]:SetArray({aHeadUltA})
		aCabec[CAB_ULTAVAL]:bLine := {|| aCabec[CAB_ULTAVAL]:aArray[aCabec[CAB_ULTAVAL]:nAt] } 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Folder 4 - Planilha de Ocorrências                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	MaUltOcor("","","",@aHeadUltO) 
	                        
		@ 001,002 TO 053,496 LABEL OemToAnsi("Fornecedor") PIXEL OF oFolder:aDialogs[4]
		
		@ 008,005 MSGET aCabec[CAB_SAYGET,07,1] VAR aCabec[CAB_SAYGET,07,2] PICTURE PesQPict("SAD","AD_FORNECE",6) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]
		@ 008,060 MSGET aCabec[CAB_SAYGET,08,1] VAR aCabec[CAB_SAYGET,08,2] PICTURE PesQPict("SAD","AD_LOJA",6) SIZE 20,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]
		@ 008,090 SAY RetTitle("AD_NOMEFOR") SIZE 38,09 PIXEL OF oFolder:aDialogs[4]
		@ 008,110 MSGET aCabec[CAB_SAYGET,09,1] VAR aCabec[CAB_SAYGET,09,2] PICTURE PesqPict("SAD","AD_NOMEFOR",40) SIZE 270,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]
		@ 008,390 SAY RetTitle("AD_DTVALGC") SIZE 38,09 PIXEL OF oFolder:aDialogs[4]
		@ 008,430 MSGET aCabec[CAB_SAYGET,10,1] VAR aCabec[CAB_SAYGET,10,2] PICTURE PesqPict("SAD","AD_DTVALGC",10) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]
		
		@ 024,005 TO 045,490 LABEL OemToAnsi("Última Ocorrência") PIXEL OF oFolder:aDialogs[4]
		                   
		@ 030,008 MSGET aCabec[CAB_SAYGET,13,1] VAR aCabec[CAB_SAYGET,13,2] PICTURE PesQPict("SAD","AD_OCORREN",120) SIZE 290,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]	
		@ 030,306 SAY "N.FIscal" SIZE 38,09 PIXEL OF oFolder:aDialogs[4]
		@ 030,330 MSGET aCabec[CAB_SAYGET,15,1] VAR aCabec[CAB_SAYGET,15,2] PICTURE PesQPict("SAD","AD_NFSROCO",10) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]	
		
		@ 030,390 SAY RetTitle("AD_DTOCOR") SIZE 38,09 PIXEL OF oFolder:aDialogs[4]
		@ 030,430 MSGET aCabec[CAB_SAYGET,14,1] VAR aCabec[CAB_SAYGET,14,2] PICTURE PesQPict("SAD","AD_DTOCOR",10) SIZE 50,09 WHEN .F. PIXEL OF oFolder:aDialogs[4]
		
		@ 055,002 TO 235,496 LABEL OemToAnsi("Ocorrências") PIXEL OF oFolder:aDialogs[4]
	 	@ 064,006 LISTBOX aCabec[CAB_ULTOCOR] FIELDS TITLE "" SIZE 485,163	OF oFolder:aDialogs[4] PIXEL
		
		aCabec[CAB_ULTOCOR]:aHeaders := aHeadUltO
		aCabec[CAB_ULTOCOR]:SetArray({aHeadUltO})
		aCabec[CAB_ULTOCOR]:bLine := {|| aCabec[CAB_ULTOCOR]:aArray[aCabec[CAB_ULTOCOR]:nAt] }
		//Acerto na movimentacao do folder
		For nX := 1 to Len(oFolder:aDialogs)
			DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
		Next nX
		ACTIVATE MSDIALOG oDlg ON INIT gc001Bar(oDlg,{||Eval(bPage,0),nOpcA:=1,oDlg:End()},{||oDlg:End()},nOpcX,bPage)
		If ( Select(aCabec[CAB_ARQTMP1])<> 0 )
			dbSelectArea(aCabec[CAB_ARQTMP1])
			dbCloseArea()
			dbSelectArea("SAD")
		EndIf
	Else
		nOpcA := 0
	EndIf
Else	          
   nOpcA := 0
EndIf	

If ( nOpcA == 1 )
	Begin Transaction
//	If ( MaAvalSAD(nOpcX,aCabec[CAB_HFLD1]) ) // so tem a estrutura dos 11 campos do SAD
	If ( MaAvalSAD(nOpcX,@aAvalia) )
		EvalTrigger()
		While ( GetSX8Len() > nSaveSX8 )
			ConfirmSx8()
		EndDo
	Else
		While ( GetSX8Len() > nSaveSX8 )
			RollBackSx8()
		EndDo
	EndIf
	
	End Transaction
Else
	While ( GetSX8Len() > nSaveSX8 )
		RollBackSx8()
	EndDo
	MsUnLockAll()
EndIf

If !lUsr

	Aviso("Acesso Restrito","O acesso a esta rotina é destinada apenas a usuários com permissão.",{"Voltar"},2)

EndIf

RestArea(aArea)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaMontaGC³ Autor ³ Reiner Trennepohl      ³ Data ³14.03.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de montagem dos dados para analise do Grupo Critico   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array com os dados do cabecalho dos Grupos Criticos   ³±±
±±³          ³       [1] Nome do arquivo temporario                        ³±±
±±³          ³       [2] Numero da pagina selecionada                      ³±±
±±³          ³       [3] Array com os objetos do cabecalho                 ³±±
±±³          ³       [4] Header da Planilha de Cotacao (MarkBrowse)        ³±±
±±³          ³       [5] Header da Planilha de avaliacoes(GetDados)        ³±±
±±³          ³       [6] Header do Listbox                                 ³±±
±±³          ³       [7] Objeto da markbrowse                              ³±±
±±³          ³       [8] Objeto da GetDados                                ³±±
±±³          ³       [9] Objeto do ListBox                                 ³±±
±±³          ³       [A] Objeto da data da ultima avalicao                 ³±±
±±³          ³       [B] Objeto do ListBox Data da ultima Consolidacao     ³±±
±±³          ³       [C] Objeto do ListBox da Ultima Obs da Consolidacao   ³±±
±±³          ³       [D] Objeto do ListBox da Ocorrencia                   ³±±
±±³          ³       [E] Objeto do ListBox da data da Ocorrencia           ³±±
±±³          ³       [F] Objeto do ListBox da NFiscal da Ocorrencia        ³±±
±±³          ³ExpA2:*Array com os os dados dos FornecedoresXGCritico       ³±±
±±³          ³       [x] Array com a pagina atual a ser demonstrada        ³±±
±±³          ³       [x,y] Array com o conteudo dos campos a serem exibidos³±±
±±³          ³ExpA3:*Array com os dados das Avaliacoes                     ³±±
±±³          ³       [x] Array com a pagina atual a ser demonstrada        ³±±
±±³          ³       [x,y] Array com o conteudo do acols da getdados       ³±±
±±³          ³ExpA4:*Array com os dados das Ocorrencias                    ³±±
±±³          ³       [x] Array com a pagina atual a ser demonstrada        ³±±
±±³          ³       [x,y] Array com o conteudo do acols da getdados       ³±±
±±³          ³ExpA5:*Array com os dados das ultimas avaliacoes             ³±±
±±³          ³       [x] Array com a pagina atual a ser demonstrada        ³±±
±±³          ³       [x,1] Nome do campo                                   ³±±
±±³          ³       [x,2] Conteudo do campo                               ³±±
±±³          ³ExpA6:*Array com os dados das NFiscais                       ³±±
±±³          ³       [x,1] Codigo de referencia do imposto                 ³±±
±±³          ³       [x,2] Nome do campo                                   ³±±
±±³          ³ExpL7: Indica se eh uma visualizacao                         ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina efetua a montagem dos dados para a analise dos   ³±±
±±³          ³Grupos Críticos                                              ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
8±±³Uso       ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaMontaGC(aCabec,aAvalia,aHeadUltA,aHeadUltO,aHeadLstN,lVisual,nOpcX)

Local aArea 	:= GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aStruQry1:= SAD->(dbStruct())
Local aStruTmp1:= {}
Local aStruQry2:= SD1->(dbStruct()) 
Local aStruTmp2:= {}
Local aCampoSD1:= {}
Local cQuery	:= ""
Local cAliasSAD:= "SAD"  
Local cAliasSD1:= "SD1"
Local cQuebra  := ""
Local cGrupCri := ""
Local cFiltro  := ""
Local nX	    	:= 0
Local nY	   	:= 0
Local nZ	   	:= 0
Local nUsadoSZ3:= 0
Local nUsadoSD1:= 0 
Local cOK      := ""
//Local lSolic    := SuperGetMv("MV_RESTCOM")=="S"

DEFAULT aAvalia  := {}
DEFAULT aHeadUltA:= {} 
DEFAULT aHeadUltO:= {} 
DEFAULT aCabec   := Array(11)
DEFAULT aCabec[CAB_HFLD1] := {}
DEFAULT aCabec[CAB_HFLD2] := {}
DEFAULT aCabec[CAB_HFLD3] := {}
DEFAULT lVisual  := .F. 

cNumGC := SAD->AD_GRUPO                                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a preparacao dos dados que serao mostrados na planilha          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aCabec[CAB_HFLD1],{"PLN_OK"     ,"","",""}) 
aadd(aCabec[CAB_HFLD1],{"PLN_DTVLGC","",RetTitle("AD_DTVALGC"),PesqPict("SAD","AD_DTVALGC")})
aadd(aCabec[CAB_HFLD1],{"PLN_FORNEC","",RetTitle("AD_FORNECE"),PesqPict("SAD","AD_FORNECE")})
aadd(aCabec[CAB_HFLD1],{"PLN_LOJA"   ,"",RetTitle("AD_LOJA"),PesqPict("SAD","AD_LOJA")})
aadd(aCabec[CAB_HFLD1],{"PLN_NOMEFO" ,"",RetTitle("AD_NOMEFOR"),PesqPict("SAD","AD_NOMEFOR")})
aadd(aCabec[CAB_HFLD1],{"PLN_DTINGC" ,"",RetTitle("AD_DTINIGC"),PesqPict("SAD","AD_DTINIGC")})
aadd(aCabec[CAB_HFLD1],{"PLN_DTAVLT" ,"",RetTitle("AD_DTAVALT"),PesqPict("SAD","AD_DTAVALT")})
aadd(aCabec[CAB_HFLD1],{"PLN_OBSAVL" ,"",RetTitle("AD_OBSAVAL"),PesqPict("SAD","AD_OBSAVAL")})
aadd(aCabec[CAB_HFLD1],{"PLN_DTCONC","",RetTitle("AD_DTCONSC"),PesqPict("SAD","AD_DTCONSC")}) 
aadd(aCabec[CAB_HFLD1],{"PLN_OBSCON" ,"",RetTitle("AD_OBSCONS"),PesqPict("SAD","AD_OBSCONS")})
aadd(aCabec[CAB_HFLD1],{"PLN_CONSOL" ,"",RetTitle("AD_CONSOLI"),PesqPict("SAD","AD_CONSOLI")})

dbSelectArea("SX3")
dbSetOrder(2) 

aadd(aStruTmp1,{"PLN_OK","C",2,0})
MsSeek("AD_DTVALGC")
aadd(aStruTmp1,{"PLN_DTVLGC",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_FORNECE")
aadd(aStruTmp1,{"PLN_FORNEC",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_LOJA")
aadd(aStruTmp1,{"PLN_LOJA",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_NOMEFOR")
aadd(aStruTmp1,{"PLN_NOMEFO",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_DTINIGC")
aadd(aStruTmp1,{"PLN_DTINGC",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_DTAVALT")
aadd(aStruTmp1,{"PLN_DTAVLT",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_OBSAVAL")
aadd(aStruTmp1,{"PLN_OBSAVL",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL}) 
MsSeek("AD_DTCONSC")
aadd(aStruTmp1,{"PLN_DTCONC",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
MsSeek("AD_OBSCONS")
aadd(aStruTmp1,{"PLN_OBSCON",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL}) 
MsSeek("AD_CONSOLI")
aadd(aStruTmp1,{"PLN_CONSOL",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo temporario com os dados dos grupos criticos             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCabec[CAB_ARQTMP1] := CriaTrab(aStruTmp1,.T.)
dbUseArea(.T.,__LocalDrive,aCabec[CAB_ARQTMP1],aCabec[CAB_ARQTMP1],.F.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a montagem das paginas do Grupo Critico                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SAD")
dbSetOrder(2)
cAliasSAD:= "MAMONTAGC"
cQueryAD := ""
For nX := 1 To Len(aStruQry1)
	cQueryAD += "SAD."+aStruQry1[nX][1]+","
Next nX 
cQuery := "SELECT "+cQueryAD+"SAD.R_E_C_N_O_ SADRECNO "
cQuery += "FROM "+RetSqlName("SAD")+" SAD "
cQuery += "WHERE SAD.AD_FILIAL='"+xFilial("SAD")+"' AND "
cQuery += "SAD.AD_GRUPO='"+cNumGC+"' AND "
cQuery += "SAD.D_E_L_E_T_=' ' "                
cQuery += "ORDER BY "+SqlOrder(SAD->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSAD,.T.,.T.)
For nX := 1 To Len(aStruQry1)
	If ( aStruQry1[nX][2] <> "C" )
		TcSetField(cAliasSAD,aStruQry1[nX][1],aStruQry1[nX][2],aStruQry1[nX][3],aStruQry1[nX][4])
	EndIf
Next nX
nX      := 0
cQuebra := ""
lTem    := .F.
Do While ( !Eof() .And. (cAliasSAD)->AD_FILIAL == xFilial("SAD") .And.; 
	(cAliasSAD)->AD_GRUPO == cNumGC )
	cOK := " "
	If !lTem      
	   aadd(aAvalia,{}) 
	   lTem := .T.
	EndIf
	If ( Empty(cQuebra) .Or. cQuebra <> (cAliasSAD)->AD_FORNECE+(cAliasSAD)->AD_LOJA )
		cQuebra := (cAliasSAD)->AD_FORNECE+(cAliasSAD)->AD_LOJA
		nGCF := Len(aAvalia)
						             
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Planilha dos Grupos criticos a serem avaliados/consolidados/Ocorrencias³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	   If nOpcX == 5   // Ocorrencia
         If (dDataBase < (cAliasSAD)->AD_DTVALGC ) 
            cOK := "XX"
         EndIf
      ElseIf nOpcX == 4  // Consolida
         If (cAliasSAD)->AD_CONSOLI == "S" .And. lMarkCons
            cOK := "XX"
         EndIf
		ElseIf nOpcX == 3  // Avalia
		   If lMarkAval .And. (cAliasSAD)->AD_CONSOLI <> "S" 
		      If Empty((cAliasSAD)->AD_DTAVALT).Or.(cAliasSAD)->AD_DTVALGC<=dDataBase .Or.;
		         ((cAliasSAD)->AD_DTVALGC>dDataBase .And. ((cAliasSAD)->AD_DTVALGC-nLimMinGC) <= dDataBase) 
		         cOK := "XX"
		      EndIf
		   EndIf
      EndIf      
      
	   aadd(aAvalia[nGCF],{cOK,;
	       (cAliasSAD)->AD_DTVALGC,;
		    (cAliasSAD)->AD_FORNECE,;
		    (cAliasSAD)->AD_LOJA,;
		    (cAliasSAD)->AD_NOMEFOR,;
		    (cAliasSAD)->AD_DTINIGC,;
		    (cAliasSAD)->AD_DTAVALT,;
		    (cAliasSAD)->AD_OBSAVAL,;
		    (cAliasSAD)->AD_DTCONSC,;
		    (cAliasSAD)->AD_OBSCONS,;
		    (cAliasSAD)->AD_CONSOLI})   
		 
		nX := Len(aAvalia[nGCF])
		
	EndIf
	
	dbSelectArea(cAliasSAD)
	dbSkip()
EndDo   

dbSelectArea(cAliasSAD)
dbCloseArea()

dbSelectArea("SAD")

If !lTem
   Aviso("Sem Avaliação","O Fornecedor selecionado não possui Avaliações.",{"Voltar"},2)
EndIf

RestArea(aAreaSX3)
RestArea(aArea)

Return(Len(aAvalia)>0)  

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldUsuGC ³ Autor ³ Reiner Trennepohl      ³ Data ³ 18.03.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se usuario pode avaliar/consolidar Grupo Critico ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do usuario a ser verificado.                ³±±
±±³          ³ ExpC2 = Codigo do grupo a ser verificado.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ RetL1 = .T. / .F.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA160.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldUsuGC(cUser,nOpcX)

Local aArea		:= GetArea()
Local aAreaCG  := {}
Local lRet		:= .F. 

cNumGC := SAD->AD_GRUPO

If !Empty(cUser) 

   If nOpcX == 3        // Avaliação
      aAreaGC := SAD->(GetArea())

      dbSelectArea("SAD")   // CAD. GRUPOS X FORNECEDORES
	  dbSetOrder(3) // AD_FILIAL+AD_USRAVAL+AD_GRUPCRI
	  If dbSeek(xFilial()+cUser+cNumGC)
	     lRet := .T.
	  EndIf
   Else
      aAreaGC := SY1->(GetArea())
      
      dbSelectArea("SY1")   // Cad. Compradores
	  dbSetOrder(3)        // USUARIO
	  If dbSeek(xFilial()+cUser)
	    lRet := .T.
      EndIf
   EndIf
	
	
Endif   
     
// Retirar controle abaixo após validacao da rotina
If !lRet .And. cUser == "000000"
   lRet := .T.
EndIf
RestArea(aAreaGC)
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaUltAval ³ Autor ³ Reiner Trennepohl     ³ Data ³19.03.09   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Busca as ultimas avaliacoes do GrupoxFornecedor              ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Grupo                                       ³±±
±±³Parametros³ExpC2: Codigo do Fornecedor                                  ³±±
±±³Parametros³ExpC3: Codigo da Loja                                        ³±±
±±³          ³ExpA4: Array de retorno daos avaliacoes dos campos definidos ³±±
±±³          ³       e ExpA3.                                              ³±±
±±³          ³ExpA5: Array com a estrutura dos campos a serem retornados   ³±±
±±³          ³       [1] Nome do Campo                                     ³±±
±±³          ³       [2] Tipo do campo                                     ³±±
±±³          ³       [3] Tamanho do campo                                  ³±±
±±³          ³       [4] Numero de decimais do campo                       ³±±
±±³          ³       * Somente do SZ3                                      ³±±
±±³          ³ExpL6: Efetua a conversao para a picture contida no diciona- ³±±
±±³          ³       rio de dados.                                         ³±±
±±³          ³       * DEFAULT .T.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array contendo os ultimos fornecimentos com os campos ³±±
±±³          ³       solicitados no parametro ExpA2.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo avaliar as ultimas <ExpN4>     ³±±
±±³          ³entregas do produto <ExpC1> retornando os campos ExpA3.      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Compras                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaUltAval(cGrupo,cFornece,cLoja,aTitles,aCampos,lPicture)

Local aArea     := GetArea()
Local aAreaSz3  := Sz3->(GetArea())
Local aAreaSX3  := SX3->(GetArea())
Local aUltAval  := {}
Local cAliasSZ3 := "SZ3"
Local nX        := 0
Local nY	       := 0
Local cQuery    := ""

DEFAULT aTitles := {}
DEFAULT aCampos := {}
DEFAULT lPicture:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a estrutura default da rotina                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Empty(aCampos) )

	dbSelectArea("SX3")
	dbSetOrder(2)
   //MsSeek("Z3_DTVALGC")
	//aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("Z3_DTAVALT")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("Z3_OBSAVAL")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("Z3_DTCONSC")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("Z3_OBSCONS")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	dbSelectArea("SX3")
	dbSetOrder(1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona as Avaliações do Fornecedor/Grupo Critico                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasSZ3 := "MaUltAval"
For nX := 1 To Len(aCampos)
	cQuery += ","+aCampos[nX][1]
Next nX
cQuery := "SELECT "+SubStr(cQuery,2)+" "
cQuery += "FROM "+RetSqlName("SZ3")+" SZ3 "
cQuery += "WHERE SZ3.Z3_FILIAL='"+xFilial("SZ3")+"' AND "
cQuery += "SZ3.Z3_GRUPCRI='"+cGrupo+"' AND "
cQuery += "SZ3.Z3_FORNECE='"+cFornece+"' AND "
cQuery += "SZ3.Z3_LOJA='"+cLoja+"' AND "
cQuery += "SZ3.D_E_L_E_T_=' ' "
cQuery += "ORDER BY SZ3.R_E_C_N_O_ DESC "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSZ3,.T.,.T.)
For nX := 1 To Len(aCampos)
	If ( aCampos[nX][2]<>"C" )
		TcSetField(cAliasSZ3,aCampos[nX,1],aCampos[nX,2],aCampos[nX,3],aCampos[nX,4])
	EndIf
Next nX
If EOF()
   aadd(aUltAval,Array(Len(aCampos)))
EndIf
While ( !Eof() )
	aadd(aUltAval,Array(Len(aCampos)))
	nY++
	For nX := 1 To Len(aCampos)
		aUltAval[nY][nX] := FieldGet(FieldPos(aCampos[nX][1]))
	Next nX
				
	dbSelectArea(cAliasSZ3)
	dbSkip()
EndDo	

dbSelectArea(cAliasSZ3)
dbCloseArea()

dbSelectArea("SZ3") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem os titulos com base no dicionario de dados             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lPicture )
	If ( Len(aUltAval) == 0 )
		aadd(aUltAval,{})
		For nX := 1 To Len(aCampos)
			aadd(aUltAval[1],"")
		Next nX
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	For nX := 1 To Len(aCampos)
		MsSeek(Trim(aCampos[nX][1]))
		aadd(aTitles,X3Titulo())
		For nY := 1 To Len(aUltAval)
			aUltAval[nY][nX] := TransForm(aUltAval[nY][nX],SX3->X3_PICTURE)
		Next nY
	Next nX
EndIf     

RestArea(aAreaSX3)
RestArea(aAreaSZ3)
RestArea(aArea)

Return(aUltAval)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaUltOcor ³ Autor ³ Reiner Trennepohl     ³ Data ³25.05.09   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Busca as ultimas Ocorrencias do GrupoxFornecedor             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Grupo                                       ³±±
±±³Parametros³ExpC2: Codigo do Fornecedor                                  ³±±
±±³Parametros³ExpC3: Codigo da Loja                                        ³±±
±±³          ³ExpA4: Array de retorno das ocorrencias dos campos definidos ³±±
±±³          ³       em ExpA3.                                             ³±±
±±³          ³ExpA5: Array com a estrutura dos campos a serem retornados   ³±±
±±³          ³       [1] Nome do Campo                                     ³±±
±±³          ³       [2] Tipo do campo                                     ³±±
±±³          ³       [3] Tamanho do campo                                  ³±±
±±³          ³       [4] Numero de decimais do campo                       ³±±
±±³          ³       * Somente do SZ4                                      ³±±
±±³          ³ExpL6: Efetua a conversao para a picture contida no diciona- ³±±
±±³          ³       rio de dados.                                         ³±±
±±³          ³       * DEFAULT .T.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array contendo os ultimos fornecimentos com os campos ³±±
±±³          ³       solicitados no parametro ExpA2.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo avaliar as ultimas <ExpN4>     ³±±
±±³          ³entregas do produto <ExpC1> retornando os campos ExpA3.      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Compras                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaUltOcor(cGrupo,cFornece,cLoja,aTitles,aCampos,lPicture)

Local aArea     := GetArea()
Local aAreaSZ4  := SZ4->(GetArea())
Local aAreaSX3  := SX3->(GetArea())
Local aUltOcor  := {}
Local cAliasSZ4 := "SZ4"
Local nX        := 0
Local nY	       := 0
Local cQuery    := ""

DEFAULT aTitles := {}
DEFAULT aCampos := {}
DEFAULT lPicture:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a estrutura default da rotina                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Empty(aCampos) )

	dbSelectArea("SX3")
	dbSetOrder(2)
	MsSeek("Z4_DTOCOR")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("Z4_NFISCAL")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
   MsSeek("Z4_NSERIE")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("Z4_OCORREN")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})    
	MsSeek("Z4_ACAO")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	dbSelectArea("SX3")
	dbSetOrder(1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona as Ocorrencias do Fornecedor/Grupo Critico                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasSZ4 := "MaUltOcor"
For nX := 1 To Len(aCampos)
	cQuery += ","+aCampos[nX][1]
Next nX
cQuery := "SELECT "+SubStr(cQuery,2)+" "
cQuery += "FROM "+RetSqlName("SZ4")+" SZ4 "
cQuery += "WHERE SZ4.Z4_FILIAL='"+xFilial("SZ4")+"' AND "
cQuery += "SZ4.Z4_GRUPCRI='"+cGrupo+"' AND "
cQuery += "SZ4.Z4_FORNECE='"+cFornece+"' AND "
cQuery += "SZ4.Z4_LOJA='"+cLoja+"' AND "
cQuery += "SZ4.D_E_L_E_T_=' ' "
cQuery += "ORDER BY SZ4.R_E_C_N_O_ DESC "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSZ4,.T.,.T.)
For nX := 1 To Len(aCampos)
	If ( aCampos[nX][2]<>"C" )
		TcSetField(cAliasSZ4,aCampos[nX,1],aCampos[nX,2],aCampos[nX,3],aCampos[nX,4])
	EndIf
Next nX
If EOF()
   aadd(aUltOcor,Array(Len(aCampos)))
EndIf
While ( !Eof() )
	aadd(aUltOcor,Array(Len(aCampos)))
	nY++
	For nX := 1 To Len(aCampos)
		aUltOcor[nY][nX] := FieldGet(FieldPos(aCampos[nX][1]))
	Next nX
				
	dbSelectArea(cAliasSZ4)
	dbSkip()
EndDo	

dbSelectArea(cAliasSZ4)
dbCloseArea()

dbSelectArea("SZ4") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem os titulos com base no dicionario de dados             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lPicture )
	If ( Len(aUltOcor) == 0 )
		aadd(aUltOcor,{})
		For nX := 1 To Len(aCampos)
			aadd(aUltOcor[1],"")
		Next nX
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	For nX := 1 To Len(aCampos)
		MsSeek(Trim(aCampos[nX][1]))
		aadd(aTitles,X3Titulo())
		For nY := 1 To Len(aUltOcor)
			aUltOcor[nY][nX] := TransForm(aUltOcor[nY][nX],SX3->X3_PICTURE)
		Next nY
	Next nX
EndIf     

RestArea(aAreaSX3)
RestArea(aAreaSZ4)
RestArea(aArea)

Return(aUltOcor)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³gc001Bar  ³ Autor  ³Reiner Trennepohl      ³ Data ³14.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ EnchoiceBar especifica do GRPC001                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1: Objeto Dialog                                       ³±±
±±³          ³ ExpB2: Code Block para o Evento Ok                         ³±±
±±³          ³ ExpB3: Code Block para o Evento Cancel                     ³±±
±±³          ³ ExpN4: nOpc transmitido pela mbrowse                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function gc001Bar(oDlg,bOk,bCancel,nOpc,bPage)

Local aButtons    := {}
Local aButtonUsr  := {}
Local nX		  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os botoes padroes                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//aadd(aButtons,{"PREV"    ,{|| Eval(bPage,-1)},OemToAnsi("Anterior"),OemToAnsi("Anterior")})	//"Anterior"
//aadd(aButtons,{"NEXT"    ,{|| Eval(bPage,+1)},OemToAnsi("Proximo"),OemToAnsi("Proximo")})	//"Proximo"
//aadd(aButtons,{"LJPRECO" ,{|| gc001SelF() },OemToAnsi(STR0022)})		//"Analise automatica"
Eval(bPage,1)
Return(EnchoiceBar(oDlg,bOK,bCancel,,aButtons))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³gc001Page ³ Autor  ³Reiner Trennepohl      ³ Data ³14.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1:                                                     ³±±
±±³          ³ ExpB2:                                                     ³±±
±±³          ³ ExpB3:                                                     ³±±
±±³          ³ ExpN4:                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function gc001Page(nSoma,aCabec,aAvalia,OpcX)


Local aArea 	 := GetArea()
Local cAlias1   := aCabec[CAB_ARQTMP1]
Local nPosAtu   := aCabec[CAB_POSATU]
Local nPosAnt   := nPosAtu
Local nX		    := 0
Local nY		    := 0        
Local cUserName := PadR(MT001NUser,30) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta a nova posicao atual                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosAtu += nSoma
nPosAtu := Min(nPosAtu,Len(aAvalia))
nPosAtu := Max(1,nPosAtu)
aCabec[CAB_POSATU] := nPosAtu

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa o arquivo temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias1)
ZAP
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os dados da Planilha dos Grupos                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aAvalia[nPosAtu])
	RecLock(cAlias1,.T.)
	For nY := 1 To FCount()
		FieldPut(nY,aAvalia[nPosAtu][nX][nY])
	Next nY
	MsUnLock()
Next nX     

aCabec[CAB_MARK]:oBrowse:GoTop()
aCabec[CAB_MARK]:oBrowse:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os dados do cabecalho da analise dos Grupos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SAD")
dbSetOrder(2)
MsSeek(xFilial("SAD")+cNumGC+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)

aCabec[CAB_SAYGET,2,2] := SAD->AD_GRUPO	//Codigo do Grupo Critico
aCabec[CAB_SAYGET,2,1] :Refresh()
	
aCabec[CAB_SAYGET,3,2] := SAD->AD_NOMGRUP //Descricao do Grupo Critico
aCabec[CAB_SAYGET,3,1] :Refresh()

aCabec[CAB_SAYGET,5,2] := SAD->AD_OBSAVAL
aCabec[CAB_SAYGET,5,1] :Refresh()  
   
aCabec[CAB_SAYGET,6,2] := SAD->AD_DTAVALT
aCabec[CAB_SAYGET,6,1] :Refresh() 

aCabec[CAB_SAYGET,7,2] := SAD->AD_FORNECE 
aCabec[CAB_SAYGET,7,1] :Refresh()  

aCabec[CAB_SAYGET,8,2] := SAD->AD_LOJA
aCabec[CAB_SAYGET,8,1] :Refresh() 

aCabec[CAB_SAYGET,09,2] := SAD->AD_NOMEFOR
aCabec[CAB_SAYGET,09,1] :Refresh() 

aCabec[CAB_SAYGET,10,2] := SAD->AD_DTVALGC
aCabec[CAB_SAYGET,10,1] :Refresh() 

aCabec[CAB_SAYGET,11,2] := SAD->AD_DTCONSC
aCabec[CAB_SAYGET,11,1] :Refresh() 

aCabec[CAB_SAYGET,12,2] := SAD->AD_OBSCONS
aCabec[CAB_SAYGET,12,1] :Refresh() 

aCabec[CAB_SAYGET,13,2] := SAD->AD_OCORREN
aCabec[CAB_SAYGET,13,1] :Refresh()

aCabec[CAB_SAYGET,14,2] := SAD->AD_DTOCOR
aCabec[CAB_SAYGET,14,1] :Refresh()  

aCabec[CAB_SAYGET,15,2] := SAD->AD_NFSROCO
aCabec[CAB_SAYGET,15,1] :Refresh() 

RestArea(aArea)
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³gc001Marca³Autor  ³Reiner Trennepohl      ³ Data ³14.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1:                                                       ³±±
±±³          ³ExpN3:                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function gc001Marca(aCabec,aAvalia,nOpcX)

Local aArea    := GetArea()
Local cAlias   := aCabec[CAB_ARQTMP1]
Local nPosAtu  := aCabec[CAB_POSATU]
Local nLinha   := (cAlias)->(RecNo())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se um novo fornecedor pode ser escolhido e atualiza os dados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cAlias)->(IsMark("PLN_OK",ThisMark(),ThisInv()))
          
   If nOpcX == 5  // Ocorrencia
      If dDataBase > (cAlias)->PLN_DTVLGC
         MsgBox(Substr(cUsuario,7,13) +", o grupo terá que ser primeiramente Avaliado!","ALERT")   
         RecLock(cAlias)
		      (cAlias)->PLN_OK := ""
	      MsUnLock()
      EndIf
	ElseIf nOpcX == 4  // Consolidar
      If (cAlias)->PLN_CONSOL <> "S"  
         MsgBox(Substr(cUsuario,7,13) +", grupo já Consolidado!","ALERT")   
         RecLock(cAlias)
		      (cAlias)->PLN_OK := ""
	      MsUnLock()
      EndIf
	ElseIf nOpcX == 3      // Avaliar
	   If (cAlias)->PLN_CONSOL == "S"   
	      MsgBox(Substr(cUsuario,7,13) +", grupo já Avaliado, faltando Consolidar!","ALERT")           
	      RecLock(cAlias)
		      (cAlias)->PLN_OK := ""
	      MsUnLock()
	   Else         
	      If !(Empty((cAlias)->PLN_DTAVLT).Or.(cAlias)->PLN_DTVLGC<=dDataBase .Or.;
	         ((cAlias)->PLN_DTVLGC>dDataBase.And.((cAlias)->PLN_DTVLGC-nLimMinGC) <= dDataBase)) 
	         MsgBox(Substr(cUsuario,7,13) +", grupo já Avaliado e dentro da data da Validade!","ALERT")
	         RecLock(cAlias)
		         (cAlias)->PLN_OK := ""
	         MsUnLock()
	      EndIf        
	   EndIf
   EndIf 
EndIf      
aAvalia[nPosAtu][nLinha][1] := (cAlias)->PLN_OK

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os dados do cabecalho da analise dos Grupos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SAD")
dbSetOrder(2)
MsSeek(xFilial("SAD")+cNumGC+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)

aCabec[CAB_SAYGET,2,2] := SAD->AD_GRUPO	//Codigo do Grupo Critico
aCabec[CAB_SAYGET,2,1] :Refresh()
	
aCabec[CAB_SAYGET,3,2] := SAD->AD_NOMGRUP //Descricao do Grupo Critico
aCabec[CAB_SAYGET,3,1] :Refresh()

aCabec[CAB_SAYGET,5,2] := SAD->AD_OBSAVAL
aCabec[CAB_SAYGET,5,1] :Refresh()  
   
aCabec[CAB_SAYGET,6,2] := SAD->AD_DTAVALT
aCabec[CAB_SAYGET,6,1] :Refresh() 

aCabec[CAB_SAYGET,7,2] := SAD->AD_FORNECE 
aCabec[CAB_SAYGET,7,1] :Refresh()  

aCabec[CAB_SAYGET,8,2] := SAD->AD_LOJA
aCabec[CAB_SAYGET,8,1] :Refresh() 

aCabec[CAB_SAYGET,09,2] := SAD->AD_NOMEFOR
aCabec[CAB_SAYGET,09,1] :Refresh() 

aCabec[CAB_SAYGET,10,2] := SAD->AD_DTVALGC
aCabec[CAB_SAYGET,10,1] :Refresh() 

aCabec[CAB_SAYGET,11,2] := SAD->AD_DTCONSC
aCabec[CAB_SAYGET,11,1] :Refresh() 

aCabec[CAB_SAYGET,12,2] := SAD->AD_OBSCONS
aCabec[CAB_SAYGET,12,1] :Refresh() 

aCabec[CAB_SAYGET,13,2] := SAD->AD_OCORREN
aCabec[CAB_SAYGET,13,1] :Refresh()

aCabec[CAB_SAYGET,14,2] := SAD->AD_DTOCOR
aCabec[CAB_SAYGET,14,1] :Refresh()  

aCabec[CAB_SAYGET,15,2] := SAD->AD_NFSROCO
aCabec[CAB_SAYGET,15,1] :Refresh() 

RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³gc001Fld  ³ Autor  ³Reiner Trennepohl      ³ Data ³14.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Tratamento dos Folders                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Folder de Destino                                    ³±±
±±³          ³ExpN2: Folder Atual                                         ³±±
±±³          ³ExpO3: Objeto do Folder                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function gc001Fld(nFldDst,nFldAtu,oFolder,aCabec)

Local aArea		:= GetArea()
Local bCampo   := { |n| FieldName(n) }
Local nX       := 0
Local nPosAtu  := aCabec[CAB_POSATU]
Local aUltAval := {}  
Local aUltOcor := {}
lOCAL aListNFF := {}

DEFAULT aCabec[CAB_ULTAVAL]:CARGO := ""
DEFAULT aCabec[CAB_PCFORN]:CARGO := ""
DEFAULT aCabec[CAB_ULTOCOR]:CARGO := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os dados do cabecalho da analise dos Grupos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SAD")
dbSetOrder(2)
MsSeek(xFilial("SAD")+cNumGC+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)

aCabec[CAB_SAYGET,2,2] := SAD->AD_GRUPO	//Codigo do Grupo Critico
aCabec[CAB_SAYGET,2,1] :Refresh()
	
aCabec[CAB_SAYGET,3,2] := SAD->AD_NOMGRUP //Descricao do Grupo Critico
aCabec[CAB_SAYGET,3,1] :Refresh()

aCabec[CAB_SAYGET,5,2] := SAD->AD_OBSAVAL
aCabec[CAB_SAYGET,5,1] :Refresh()  
   
aCabec[CAB_SAYGET,6,2] := SAD->AD_DTAVALT
aCabec[CAB_SAYGET,6,1] :Refresh() 

aCabec[CAB_SAYGET,7,2] := SAD->AD_FORNECE 
aCabec[CAB_SAYGET,7,1] :Refresh()  

aCabec[CAB_SAYGET,8,2] := SAD->AD_LOJA
aCabec[CAB_SAYGET,8,1] :Refresh() 

aCabec[CAB_SAYGET,09,2] := SAD->AD_NOMEFOR
aCabec[CAB_SAYGET,09,1] :Refresh() 

aCabec[CAB_SAYGET,10,2] := SAD->AD_DTVALGC
aCabec[CAB_SAYGET,10,1] :Refresh() 

aCabec[CAB_SAYGET,11,2] := SAD->AD_DTCONSC
aCabec[CAB_SAYGET,11,1] :Refresh() 

aCabec[CAB_SAYGET,12,2] := SAD->AD_OBSCONS
aCabec[CAB_SAYGET,12,1] :Refresh()  

aCabec[CAB_SAYGET,13,2] := SAD->AD_OCORREN
aCabec[CAB_SAYGET,13,1] :Refresh()

aCabec[CAB_SAYGET,14,2] := SAD->AD_DTOCOR
aCabec[CAB_SAYGET,14,1] :Refresh()  

aCabec[CAB_SAYGET,15,2] := SAD->AD_NFSROCO
aCabec[CAB_SAYGET,15,1] :Refresh() 

If ( nFldDst <> nFldAtu )
	aCabec[CAB_MARK]:oBrowse:lDisablePaint := .T.
	aCabec[CAB_PCFORN]:lDisablePaint := .T.
	aCabec[CAB_ULTAVAL]:lDisablePaint := .T.
	aCabec[CAB_ULTOCOR]:lDisablePaint := .T.
	
	Do Case
		Case ( nFldDst == 1 )     
			aCabec[CAB_MARK]:oBrowse:lDisablePaint := .F.
			aCabec[CAB_MARK]:oBrowse:Reset()
		Case ( nFldDst == 2 )		           

			aCabec[CAB_PCFORN]:lDisablePaint := .F.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua atualizacao dos dados do fornecedor                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			dbSelectArea("SA2")
			dbSetOrder(1)
			MsSeek(xFilial("SA2")+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)
			If ( M->A2_COD <> (aCabec[CAB_ARQTMP1])->PLN_FORNEC .Or.;
				M->A2_LOJA <> (aCabec[CAB_ARQTMP1])->PLN_LOJA )
				For nX := 1 To FCount()
					M->&(EVAL(bCampo,nX)) := FieldGet(nX)
				Next nX
				aCabec[CAB_MSMGET]:EnchRefreshAll()
			EndIf                                                                   
         
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua atualizacao dos dados dos itens das NFiscais                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			If aCabec[CAB_PCFORN]:CARGO <> aCabec[CAB_SAYGET,2,2]+aCabec[CAB_SAYGET,7,2]+aCabec[CAB_SAYGET,8,2]  
			
			   dbSelectArea("SD1") 
            If !dbOrderNickName("D1_GCFORLJ")  
               MsgBox("Indice nao encontrado (D1_GCFORLJ)")
            Else    
               dbOrderNickName("D1_GCFORLJ") 
            EndIf
            MsSeek(cNumGC+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)
			
            aListNFF := MaListNFF(aCabec[CAB_SAYGET,2,2],aCabec[CAB_SAYGET,7,2],aCabec[CAB_SAYGET,8,2])
			   
			   aCabec[CAB_PCFORN]:CARGO := aCabec[CAB_SAYGET,2,2]+aCabec[CAB_SAYGET,7,2]+aCabec[CAB_SAYGET,8,2]
			   aCabec[CAB_PCFORN]:SetArray(aListNFF)
			   aCabec[CAB_PCFORN]:bLine := {|| aCabec[CAB_PCFORN]:aArray[aCabec[CAB_PCFORN]:nAt] }
			   aCabec[CAB_PCFORN]:Refresh()
			   
			EndIf   
		Case ( nFldDst == 3 )  // Historicos
   
			aCabec[CAB_ULTAVAL]:lDisablePaint := .F.     
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua atualizacao dos dados referentes ao historico das Avaliações   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aCabec[CAB_ULTAVAL]:CARGO <> aCabec[CAB_SAYGET,2,2]+aCabec[CAB_SAYGET,7,2]+aCabec[CAB_SAYGET,8,2]  
			     
			
				dbSelectArea("SZ3")
				dbSetOrder(1)
				MsSeek(xFilial("SZ3")+cNumGC+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)
				
				aUltAval := MaUltAval(aCabec[CAB_SAYGET,2,2],aCabec[CAB_SAYGET,7,2],aCabec[CAB_SAYGET,8,2])
				aCabec[CAB_ULTAVAL]:CARGO := aCabec[CAB_SAYGET,2,2]+aCabec[CAB_SAYGET,7,2]+aCabec[CAB_SAYGET,8,2]
				aCabec[CAB_ULTAVAL]:SetArray(aUltAval)
				aCabec[CAB_ULTAVAL]:bLine := {|| aCabec[CAB_ULTAVAL]:aArray[aCabec[CAB_ULTAVAL]:nAt] }
				aCabec[CAB_ULTAVAL]:Refresh()
				
			EndIf
			
		Case ( nFldDst == 4 )  // Ocorrencias
   
			aCabec[CAB_ULTOCOR]:lDisablePaint := .F.     
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua atualizacao dos dados referentes as ocorrencias                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aCabec[CAB_ULTOCOR]:CARGO <> aCabec[CAB_SAYGET,2,2]+aCabec[CAB_SAYGET,7,2]+aCabec[CAB_SAYGET,8,2]  
			     
			
				dbSelectArea("SZ4")
				dbSetOrder(1)
				MsSeek(xFilial("SZ4")+cNumGC+(aCabec[CAB_ARQTMP1])->PLN_FORNEC+(aCabec[CAB_ARQTMP1])->PLN_LOJA)
				
				aUltOcor := MaUltOcor(aCabec[CAB_SAYGET,2,2],aCabec[CAB_SAYGET,7,2],aCabec[CAB_SAYGET,8,2])
				aCabec[CAB_ULTOCOR]:CARGO := aCabec[CAB_SAYGET,2,2]+aCabec[CAB_SAYGET,7,2]+aCabec[CAB_SAYGET,8,2]
				aCabec[CAB_ULTOCOR]:SetArray(aUltOcor)
				aCabec[CAB_ULTOCOR]:bLine := {|| aCabec[CAB_ULTOCOR]:aArray[aCabec[CAB_ULTOCOR]:nAt] }
				aCabec[CAB_ULTOCOR]:Refresh()
				
			EndIf	
	EndCase
EndIf
RestArea(aArea)
Return(.T.)  

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaListNFF ³ Autor ³ Reiner Trennepohl     ³ Data ³19.03.09   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Busca Notas Fiscais Fornecedor, somente compras do Grp.Cririco±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Grupo                                       ³±±
±±³Parametros³ExpC2: Codigo do Fornecedor                                  ³±±
±±³Parametros³ExpC3: Codigo da Loja                                        ³±±
±±³          ³ExpA4: Array de retorno dos titulos dos campos definidos em  ³±±
±±³          ³       ExpA3.                                                ³±±
±±³          ³ExpA5: Array com a estrutura dos campos a serem retornados   ³±±
±±³          ³       [1] Nome do Campo                                     ³±±
±±³          ³       [2] Tipo do campo                                     ³±±
±±³          ³       [3] Tamanho do campo                                  ³±±
±±³          ³       [4] Numero de decimais do campo                       ³±±
±±³          ³       * Somente do SZ3                                      ³±±
±±³          ³ExpL6: Efetua a conversao para a picture contida no diciona- ³±±
±±³          ³       rio de dados.                                         ³±±
±±³          ³       * DEFAULT .T.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array contendo os ultimos fornecimentos com os campos ³±±
±±³          ³       solicitados no parametro ExpA2.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo avaliar as ultimas <ExpN4>     ³±±
±±³          ³entregas do produto <ExpC1> retornando os campos ExpA3.      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaListNFF(cGrupo,cFornece,cLoja,aTitles,aCampos,lPicture) 

Local aArea     := GetArea()
Local aAreaSD1  := SD1->(GetArea())
Local aAreaSX3  := SX3->(GetArea())
Local aListNFF  := {}
Local cAliasSD1 := "SD1
Local nX        := 0
Local nY	       := 0
Local cQuery    := ""

DEFAULT aTitles := {}
DEFAULT aCampos := {}
DEFAULT lPicture:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a estrutura default da rotina                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Empty(aCampos) )

	dbSelectArea("SX3")
	dbSetOrder(2) 
	            
	MsSeek("D1_EMISSAO")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_DOC")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_ITEM")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_SERIE")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_PEDIDO")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_ITEMPC")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_COD")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_DESCRI")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_QUANT")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_VUNIT")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
	MsSeek("D1_TOTAL")
	aadd(aCampos,{Trim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	dbSelectArea("SX3")
	dbSetOrder(1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona as Notas FIscais de Entrada do Fornecedor          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasSD1 := "MaListNFF"
For nX := 1 To Len(aCampos)
	cQuery += ","+aCampos[nX][1]
Next nX
cQuery := "SELECT "+SubStr(cQuery,2)+" "
cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
cQuery += "WHERE SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
cQuery += "SD1.D1_GRUPCRI='"+cGrupo+"' AND "
cQuery += "SD1.D1_FORNECE='"+cFornece+"' AND "
cQuery += "SD1.D1_LOJA='"+cLoja+"' AND "
cQuery += "SD1.D_E_L_E_T_=' ' "
cQuery += "ORDER BY SD1.R_E_C_N_O_ DESC "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
For nX := 1 To Len(aCampos)
	If ( aCampos[nX][2]<>"C" )
		TcSetField(cAliasSD1,aCampos[nX,1],aCampos[nX,2],aCampos[nX,3],aCampos[nX,4])
	EndIf
Next nX
While ( !Eof() )
	aadd(aListNFF,Array(Len(aCampos)))
	nY++
	For nX := 1 To Len(aCampos)
		aListNFF[nY][nX] := FieldGet(FieldPos(aCampos[nX][1]))
	Next nX
				
	dbSelectArea(cAliasSD1)
	dbSkip()
EndDo	

dbSelectArea(cAliasSD1)
dbCloseArea()

dbSelectArea("SD1") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem os titulos com base no dicionario de dados             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lPicture )
	If ( Len(aListNFF) == 0 )
		aadd(aListNFF,{})
		For nX := 1 To Len(aCampos)
			aadd(aListNFF[1],"")
		Next nX
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	For nX := 1 To Len(aCampos)
		MsSeek(Trim(aCampos[nX][1]))
		aadd(aTitles,X3Titulo())
		For nY := 1 To Len(aListNFF)
			aListNFF[nY][nX] := TransForm(aListNFF[nY][nX],SX3->X3_PICTURE)
		Next nY
	Next nX
EndIf     

RestArea(aAreaSX3)
RestArea(aAreaSD1)
RestArea(aArea)

Return(aListNFF)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaAvalSAD ³ Autor ³ Reiner Trennepohl     ³ Data ³24.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de avaliacao dos eventos do processo de cotacao       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1:*Alias da tabela de cotacao                            ³±±
±±³          ³ExpN2:*Codigo do Evento                                      ³±±
±±³          ³       [01] Avaliacao                                        ³±±
±±³          ³       [02] Consolidaçao                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo atualizar os eventos vinculados³±±
±±³          ³a uma avaliacao/consolidacao, como:                          ³±±
±±³          ³A) Atualizacao das tabelas complementares.                   ³±±
±±³          ³B) Atualizacao das informacoes complementares a avaliacao/   ³±±
±±³          ³   consolidacao                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MaAvalSAD(nOpcX,aSADArq)

Local aArea 	 := GetArea()
Local aAreaSAD  := SAD->(GetArea())  
Local aAreaSZ3  := SZ3->(GetArea()) 
Local nX        := 0
Local nY        := 0  
Local cOK       := Space(2)
Local cFornece  := Space(6)
Local cLoja     := Space(2) 
Local cTitle    := Space(10) 
Local cTitle1   := Space(10)
Local cObsGC    := Space(250)
Local cNFiscal  := Space(6)     
Local cNSerie   := Space(3)
Local oObsGC    

If nOpcX < 5   
   If nOpcX == 4
      cTitle    :=OemToAnsi("Consolidação")
   Else 
      cTitle    :=OemToAnsi("Avaliação")
   EndIf
   cTitle1   :=OemToAnsi("Observação: ")    
Else                                  
   cTitle    :=OemToAnsi("Ocorrência")
   cTitle1   :=OemToAnsi("Ocorrência: ")
EndIf

nX := Len(aSADArq)
For ny := 1 To Len(aSADArq[nX])
    cObsGC := CriaVar('AD_OBSCONS')                           
    cOk    := aSADArq[nX][nY][1]
      
    If cOK == "XX"     
       lEmail   := .F.
       cFornece := aSADArq[nX][nY][3] 
       cLoja    := aSADArq[nX][nY][4]
       cNomeF   := AllTrim(aSADArq[nX][nY][5]) 
       
       DEFINE MSDIALOG oObsGC TITLE cTitle FROM 082,055 TO 200,650 PIXEL OF oMainWnd
      
       @ 05,018 Say OemToAnsi("Preencha o campo referente ao Fornecedor abaixo: ") Size 200,008 of oObsGC PIXEL
       @ 15,018 Say OemToAnsi("Código :"+cFornece+"-"+cLoja+" Nome: "+cNomeF)      Size 250,008 of oObsGC PIXEL
       @ 26,018 Say OemToAnsi(cTitle1)                                             Size 040,008 of oObsGC PIXEL
       @ 26,055 MsGet cObsGC Picture '@!'                                          Size 230,009 of oObsGC PIXEL
       If nOpcX == 5
          @ 40,018 Say OemToAnsi("N.Fiscal:")                                       Size 040,008 of oObsGC PIXEL
          @ 40,055 MsGet cNFiscal Picture '@!'                                     Size 040,008 of oObsGC PIXEL
          @ 40,105 Say OemToAnsi("N.Serie:")                                         Size 040,008 of oObsGC PIXEL
          @ 40,130 MsGet cNSerie Picture '@!'                                      Size 040,008 of oObsGC PIXEL
       EndIf
       @ 45,260 BUTTON "Confirme"        Size 034,011 of oObsGC PIXEL ACTION FContinua(nOpcX,cObsGC,cFornece,cLoja,cNFiscal,cNSerie,oObsGC)
        
       ACTIVATE DIALOG oObsGC CENTERED

	 EndIf	
	 
Next   

RestArea(aAreaSAD)
RestArea(aAreaSZ3)
RestArea(aArea)

Return(.T.)
                           


Static Function FContinua(nOpcX,cObsGC,cFornece,cLoja,cNFiscal,cNSerie,oObsGC)

Local dDataOK   := dDataBase
Local dDataAvl  := dDataBase
Local lEmail    := .F.
Local cCorpo    := "Grupo Cítico X Fornecedor(es): "

If !Empty(cObsGC)

	dbSelectArea("SAD") 
	dbSetOrder(2)
	dbSeek(xFilial("SAD")+cNumGC+cFornece+cLoja) 
	
	If nOpcX == 5     
	    
	    RecLock("SAD",.F.)  
	        SAD->AD_DTOCOR  := dDataOK
	        SAD->AD_NFSROCO := cNFiscal+"/"+cNSerie
	        SAD->AD_OCORREN := cObsGC  
	    MsUnLock()  
	          
	    dbSelectArea("SZ4") 
	    dbSetOrder(1)
	    RecLock("SZ4",.T.)    
	       SZ4->Z4_FILIAL  := xFilial("SZ4")
	       SZ4->Z4_GRUPCRI := cNumGC 
	       SZ4->Z4_FORNECE := cFornece
	       SZ4->Z4_LOJA    := cLoja
	       SZ4->Z4_NFISCAL := cNFiscal       
	       SZ4->Z4_NSERIE  := cNSerie 
	       SZ4->Z4_DTOCOR  := dDataOK
	       SZ4->Z4_OCORREN := cObsGC
	    MsUnLock() 
	    
	ElseIf nOpcX == 4  // Consolidar   
	    nPrazo := AD_PRZAVAL 
	    
	    RecLock("SAD",.F.)  
	        SAD->AD_DTCONSC := dDataOK
	        SAD->AD_DTVALGC := (dDataOK+nPrazo)  
	        SAD->AD_OBSCONS := cObsGC  
	        SAD->AD_CONSOLI := "N"
	    MsUnLock()  
	          
	    dbSelectArea("SZ3") 
	    dbSetOrder(1)
	    If dbSeek(xFilial("SZ3")+cNumGC+cFornece+cLoja+DToS(SAD->AD_DTAVALT))
	       RecLock("SZ3",.F.) 
	          SZ3->Z3_DTVALGC := SAD->AD_DTVALGC
	  	       SZ3->Z3_DTCONSC := SAD->AD_DTCONSC
	          SZ3->Z3_OBSCONS := cObsGC
	       MsUnLock()
	    EndIf   
	ElseIf nOpcX == 3  // Avaliar   
	    lEmail := .T.
	    cCorpo := cCorpo + cNumGC+" - "+cFornece+"/"+cLoja+"   "
	    RecLock("SAD",.F.)  
	        SAD->AD_DTAVALT := dDataOK
	        SAD->AD_OBSAVAL := cObsGC
	        SAD->AD_CONSOLI := "S"
	    MsUnLock()    
	          
	    dbSelectArea("SZ3") 
	    RecLock("SZ3",.T.)    
	       SZ3->Z3_FILIAL := xFilial("SZ3")
	       SZ3->Z3_GRUPCRI := cNumGC 
	       SZ3->Z3_FORNECE := cFornece
	       SZ3->Z3_LOJA    := cLoja
	       SZ3->Z3_DTAVALT := dDataOK
	       SZ3->Z3_OBSAVAL := cObsGC
	    MsUnLock()
	EndIf  

   If lEmail
      fMailGC01OK(cEmailCom,cCorpo)
   EndIf
       
   Close(oObsGC)
   
Else	
   MsgBox(Substr(cUsuario,7,13) +", inclua uma observação, ou finalize sem confirmar!","ALERT")  
EndIf
   
	       
Return	       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fMailGC01OK³ Autor ³ Reiner              ³ Data ³ 24.03.09  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envio dos e-mail                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                       
// NÃO ESTÁ ENVIANDO EMAIL AO FORNECEDOR, FALTA DEFINIR
Static Function fMailGC01OK(cEmail,cCorpo)

//  cArqAttach := cArqEmail  // arq. attachado no email
//  cBody := MemoRead(cArqEmail)  // Qdo o arq. vai no corpo do email
//If lInclui
	cBody     := cCorpo
	cSubject  := "Consolidar Grupos Críticos"
//ElseIf lAltera
//	cBody     := "Foi alterada pelo usuário "+AllTrim(substr(cUsuario,7,13))+", a Ordem de Produção de nº "+SC1->C1_OP+". Verificar se houve alteração na Solicitação de nº "+SC1->C1_NUM+"."
//	cSubject  := "Alteração de OP com Solicitação de Compra já apontada"
//EndIf

cEmailTo  := cEmail //rp.bit@hotmail.com"  //
cEmailBcc := ""
cServer   := GetMV('MV_RELSERVE')  // GetMV('MV_SNDMAIL')
cAccount  := AllTrim(Substr(cUsuario,7,15)) //GetMV('MV_WFMAIL') 
cRemete   := AllTrim(Substr(cUsuario,7,15))  //GetMV('MV_WFREM') 
cPassword := " " //GetMV('MV_WFPASSW') // wkf01c
lAuth     := .T. //Getmv("MV_RELAUTH") // Com Senha ou sem senha
lOk       := .F.
cError    := ""

CONNECT SMTP SERVER "10.0.5.5:25"; //GETMV("MV_RELSERV") ;
   ACCOUNT "workflow";
   PASSWORD "12345" ;
   RESULT LOK 

If !lOk
	
	//Erro na conexao com o SMTP Server
	GET MAIL ERROR cError
	MsgInfo( cError, OemToAnsi( "........, Erro de Conexao" ) )
	
EndIf

// enviando e-mail
If lOk
	//     email com arquivo atachado
	//	   SEND MAIL FROM cAccount TO cEmailTo BCC cEmailBcc SUBJECT cSubject BODY cBody ATTACHMENT cArqAttach RESULT lResult
	//     email sem arquivo atachado
	SEND MAIL FROM cAccount TO cEmailTo BCC cEmailBcc SUBJECT cSubject BODY cBody RESULT lOk
	
	if !lOk
      GET MAIL ERROR cerro
      MsgAlert(cerro,"send mail message error")
   endif
	
	DISCONNECT SMTP SERVER
	
EndIf

Return( lOk )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A001Legend³Rev.   ³ Edson Maricate        ³ Data ³29.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Demonstra a legenda das cores da mbrowse                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina monta uma dialog com a descricao das cores da    ³±±
±±³          ³Mbrowse.                                                     ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function A001Legenda()
BrwLegenda(cCadastro,"Legenda",{	{"ENABLE","Fornecedor OK"},;
{"DISABLE","Sem Avaliação ou Vencida"},;
{"BR_AMARELO","A Vencer"},;
{"BR_PRETO","Sem Consolidação"}})
Return(.T.)