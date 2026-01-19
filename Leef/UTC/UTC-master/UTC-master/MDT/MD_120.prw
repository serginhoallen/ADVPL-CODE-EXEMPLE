#INCLUDE "MDTA120.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 17 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA120      ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Exames do funcionario                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAMDT - Medicina e Seguranca do Trabalho                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre Perez   ³15/09/06³      ³O programa foi alterado para considerar um  ³±±
±±³              ³        ³      ³campo novo: TM5_HRPROG (Horario Programa -  ³±±
±±³              ³        ³      ³cao). Esse campo foi criado p/ permitir um  ³±±
±±³              ³        ³      ³exame varias vezes no mesmo dia (a chave u- ³±± 
±±³              ³        ³      ³nica da tabela TM5 foi alterada para        ³±±
±±³              ³        ³      ³considerar o horario).                      ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
User Function MD_120()                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
Private lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Private aAC  := { "Abandona","Confirma" },;  //"Abandona"###"Confirma"
        aCRA := { "Confirma","Redigita","Abandona" }  //"Confirma"###"Redigita"###"Abandona"

Private aRotina :=	MenuDef()
PRIVATE cCadastro
Private asMenu

//MSGALERT("CUSTOMIZADO")

If FindFunction("MDTRESTRI") .AND. !MDTRESTRI(cPrograma)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 			 			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NGRETURNPRM(aNGBEGINPRM)
	Return .F.
Endif
    
	asMenu := NGRIGHTCLICK("MDTA005")
	
	nSizeCli := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))	
	nSizeLoj := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCadastro := "Exames do Funcionario" //"Exames do Funcionario"
	Private cAlias    := "TM5"
	Private cNUMFIC   := space(09)
	Private cPrograma := "MD_120"
	
	cCadastro := OemtoAnsi(cCadastro)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse( 6, 1,22,75,"TM0",,,,,,fFichaCor() )

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EXAME120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Permite visualizar, incluir, alterar, excluir exames do        ³±±
±±³          ³ funcionario selecionado.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EXAME120()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120/MDTA110/MDTA145/MDTA155/MDTA160                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
User Function EXAME120(lMDTA110)
Local aNGBEGINPRM := If(!IsInCallStack("U_MD_120"),NGBEGINPRM(_nVERSAO,"MD_120",/*aChkAlias*/,.f.),{})
Local lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
Local cAcSalvo := acbrowse

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

Default lMDTA110 := .F.
Private asMenu 

If FindFunction("MDTRESTRI") .AND. !MDTRESTRI("MD_120")
	Return .F.
Endif 

aOldMenu := ACLONE(asMenu)
asMenu := NGRIGHTCLICK("MD_120")  
aAreaTM0 := TM0->(GetArea())

//msgalert("exames")

If lMDTA110
	If !SitFunFicha(TM0->TM0_NUMFIC,.f.,.t.,.t.)
		RestArea(aAreaTM0)
		Return
	Endif
	If lSigaMdtPS
		cCliMdtps := TM0->(TM0_CLIENT+TM0_LOJA)
	Endif
Endif

dbSelectArea("TM0")
dbSetOrder(1)
If !dbSeek(xFilial("TM0"))	
	RestArea(aAreaTM0)
	MsgStop("Nao existe Ficha Medica Cadastrada.") //"Nao existe Ficha Medica Cadastrada."
	Return .T.
Endif
RestArea(aAreaTM0)

oldROTINA := aCLONE(aROTINA)     
acbrowse  := NgAcBrowse("MD_120") //Altera configuracao de permissão aos botões do aRotina

Private aIndSTP := {}, bFiltraBrw := {|| Nil}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina :=	{ { STR0004 ,"PesqBrw"  , 0, 1},;    //"Pesquisar"
                      { STR0005 ,"VIEXA120" , 0, 2},;    //"Visualizar"
                      { STR0008 ,"INEXA120" , 0, 3},;    //"Incluir"
                      { STR0009 ,"ALEXA120" , 0, 4},;    //"Alterar"
                      { STR0010 ,"EXEXA120" , 0, 5, 3},; //"Excluir"
                      { STR0011 ,"U_REXAME120", 0, 2},;    //"Resultado"
                      { STR0100 ,"MDT120Leg" , 0 , 6} }  //"Legenda"

If !lPyme
   AAdd( aRotina, { STR0069, "MsDocument", 0, 4 } )  //"Conhecimento"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TM0")
dbSetOrder(1)
Private LENUMFIC := .F.
cNUMFIC := TM0->TM0_NUMFIC

cAlias  := "TM5"

dbSelectArea( "TM5" )
dbSetOrder( 8 )
dbSeek( xFilial("TM5")+TM0->TM0_NUMFIC )

ccondistp  := "TM5->TM5_FILIAL ='"+ xFilial("TM5")+"'"+".And. TM5->TM5_NUMFIC = TM0->TM0_NUMFIC"

bFiltraBrw := {|| FilBrowse("TM5",@aIndSTP,@cCondistp)}
Eval(bFiltraBrw)

nINDSTP := IndexOrd()

mBrowse( 6, 1,22,75,"TM5",,,,,,fNG120Cor() )
aEval(aIndSTP,{|x| Ferase(x[1]+OrdBagExt())})

dbSelectArea("TM5")
Set Filter To

acbrowse := cAcSalvo
aRotina := aCLONE(oldROTINA)
RestArea(aAreaTM0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ INEXA120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de ocorrencias da ficha                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ INEXA120(cAlias,nReg,nOpcx)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Alias da tabela onde serao gravados os dados          ³±±
±±³          ³ nReg - Numero do registro na tabela TM5 no qual sera utilizado ³±±
±±³          ³        para montar a enchoice                                  ³±±
±±³          ³ nOpcx - Opcao utilizada na enchoice                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function INEXA120(cAlias,nReg,nOpcx)

Local LVar01:=1,nLinhas:=0,cSaveMenuh, bCampo
Local GetList:={}, nOpcao:=3
Local lGravaOK := .T.
Local oDlg, oGet, i
Local nOldIndex := Indexord()
Local nSizeCli := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
Local nSizeLoj := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
Local lCLICK   := (TYPE("aSMENU")   == "A") .And. Len(aSMENU) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a integridade dos dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private aTELA[0][0],aGETS[0],aHeader[0],Continua,nUsado:=0,oMenu
Private aSize := MsAdvSize(,.f.,430), aObjects := {}
Aadd(aObjects,{050,050,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo   := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

If lSigaMdtps
	If !MdtTemTOL(/*Cliente*/,/*Loja*/,/*Exame*/,.F.) //Valida se tem contrato
		MsgStop("Não poderá ser incluído exames, pois o cliente não possui contrato ativo.")//"Não poderá ser incluído exames, pois o cliente não possui contrato ativo."
		dbSelectArea("TM5")
		Return .f.
	Endif
Endif

dbSelectArea("TM5")

RegToMemory("TM5",INCLUI)


M->TM5_FILIAL := xFilial("TM5")

   
M->TM5_NOMFIC := trim( NgSeek("TM0",cNUMFIC,1,"TM0_NOMFIC") )
M->TM5_NUMFIC := cNUMFIC
M->TM5_DTPROG := dDataBase
aAreaTM5 := TM5->(GetArea())
dbSelectArea("TM0")
dbSetOrder(1)
dbSeek(xFilial("TM0")+M->TM5_NUMFIC)

dbSelectArea("SRA")
dbSetOrder(1)
If dbSeek(xFilial("SRA")+TM0->TM0_MAT) .AND. EMPTY(TM0->TM0_NUMDEP)
 		
	dbSelectArea("SRJ")
	dbSetOrder(1)
	dbSeek(xFilial("SRJ")+SRA->RA_CODFUNC)
	cCBO  := SRJ->RJ_CBO
	
	If !Empty(SRJ->RJ_CODCBO)
		cCBO := SRJ->RJ_CODCBO
	Endif
	
	M->TM5_FILFUN := TM0->TM0_FILFUN
	M->TM5_MAT    := SRA->RA_MAT
	M->TM5_CC     := SRA->RA_CC
	M->TM5_CODFUN := SRA->RA_CODFUNC
	M->TM5_CBO    := cCBO
	M->TM5_TNOTRA := SRA->RA_TNOTRAB
	If SRA->(FieldPos("RA_POSTO")) > 0 .AND. TM5->(FieldPos("TM5_CODPOS")) > 0
		M->TM5_CODPOS := SRA->RA_POSTO
	Endif
	
	If lSigaMdtps
		M->TM5_NOMSET := Posicione("CTT",1,xFilial("CTT")+SRA->RA_CC,"CTT_DESC01")	
		M->TM5_NOMFUN := SRJ->RJ_DESC
		M->TM5_NOMFOR := Space(40)
	Endif
	
Else
	dbSelectArea("SRJ")
	dbSetOrder(1)
	dbSeek(xFilial("SRJ")+TM0->TM0_CODFUN)
	cCBO  := SRJ->RJ_CBO
	If !Empty(SRJ->RJ_CODCBO)
		cCBO := SRJ->RJ_CODCBO
	Endif
	M->TM5_CC     := TM0->TM0_CC
	M->TM5_CODFUN := TM0->TM0_CODFUN
	M->TM5_CBO    := cCBO
Endif
If lSigaMdtps
	M->TM5_USUDIG := cUserName
Endif

lRefresh := .T.

dbSelectArea("TM5")

aPos1 := {  15,  1, 140,315 }
Continua := .F.
dbSelectArea( "TM5" )

nOpca := 0

DEFINE MSDIALOG oDlg TITLE Ccadastro From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd COLOR CLR_BLACK,CLR_WHITE PIXEL

oEnchoice := Msmget():New("TM5", nReg, nopcx,,,,,aPosObj[1],,3)

If lCLICK
	NGPOPUP(aSMenu,@oMenu)
	oDlg:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg)}
	oEnchoice:oBox:bRClicked := { |o,x,y| oMenu:Activate(x,y,oDlg)}
Endif

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(!obrigatorio(aGets,aTela),nOpca := 0,If(!CHCKGRAEX(),nOpca := 0,oDlg:End()))},{||oDlg:End()},;
                          AlignObject(oDlg,{oEnchoice:oBox},1))

If nOpcA == 1
	lGravaOk := CEXAGRAVA(cAlias,nOpcao)
	If !lGravaOk
		Help(" ",1,"A120NAOREG")
	Else
		//Processa Gatilhos
		EvalTrigger()
		If __lSX8
			ConfirmSX8()
		Endif
	EndIf
ElseIf __lSX8
	RollBackSX8()
Endif

//Ponto de entrada chamado na Inclusão de registro, passa o parametro nOpca, que deve ser verificado 
//na rotina do ponto de entrada através do paramixb, caso for == 1, entao a inclusao foi confirmada, 
//caso igual a 0, a inclusão foi cancelada.
If ExistBlock("MDTA120B")
	ExecBlock("MDTA120B",.F.,.F.,{nOpcA})
Endif
dbSelectArea("TM5")
#IFNDEF TOP
	dbSetOrder(nOldIndex)	
#ELSE
	dbSetOrder(1)
#ENDIF
lREFRESH := .T.

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CHCKGRAEX    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia antes de gravar exame.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CHCKGRAEX()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ INEXA120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function  CHCKGRAEX()

Local nIND := IndexOrd()
Local lRet := .T.

If !obrigatorio( aGets, aTela )
   lRet := .F.
Else
	dbSelectArea( "TM5" )
	dbSetOrder( 8 )
	If !ExistChav( "TM5", M->TM5_NUMFIC + DTOS(M->TM5_DTPROG) + M->TM5_HRPROG + M->TM5_EXAME, 8)
		dbSetOrder( nIND )
		lRet := .F.
	Endif
Endif 

If !EMPTY(M->TM5_FORNEC)
	If !CARRELOJA()
		Return .f.
	Endif
Endif           

dbSetOrder( nIND )

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CEXAGRAVA    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o registro                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CEXAGRAVA(cAlias,nOpcao)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nOpcao -                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ INEXA120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function CEXAGRAVA(cAlias,nOpcao)

Local ny
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava no arquivo de Ocorrencias   - TM5                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea( "TM5" )
RecLock("TM5",.T.)

For ny := 1 To TM5->(FCOUNT())
    nx := "m->" + FieldName(ny)
    FieldPut(ny, &nx.)
Next ny
MSUNLOCK("TM5")

If lSigaMdtps
	//Grava TOU relacionado
	MDT120GTOU()  
Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VIEXA120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza Ocorrencias da ficha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VIEXA120(cAlias,nReg,nOpcx)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function VIEXA120(cAlias,nReg,nOpcx)
 
aAreaTM5 := TM5->(GetArea())
nRet :=  NGCAD01("TM5", nReg, 2)
RestArea(aAreaTM5)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALEXA120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera de ocorrencias da ficha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALEXA120(cAlias,nReg,nOpcx)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function ALEXA120(cAlias,nReg,nOpcx)
Local lConsulta := IsInCallStack("MDTC990")

aAreaTM5 := TM5->(GetArea())

If FindFunction("MDTRESTRI") .AND. NGCADICBASE("TMK_USUARI","A","TMK",.F.) .AND. !Empty(TM5->TM5_DTRESU) .AND. !MDTRESTUS(MDTDATALO("TM5->TM5_USERGA",.F.))
	RestArea(aAreaTM5)
	Return 0
Endif

If !lConsulta
	bNGGRAVA := {|| CARRELOJA() }
EndIf
nRet :=  NGCAD01("TM5", nReg, nOpcx)
If !lConsulta
	bNGGRAVA := {}
EndIf

If lSigaMdtps .AND. !lConsulta
	//Grava TOU relacionado
	MDT120GTOU()  
Endif

If ExistBlock("MDTA120AL") .AND. !lConsulta
	ExecBlock("MDTA120AL",.F.,.F.)
Endif


RestArea(aAreaTM5)

Return nRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EXEXA120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao de ocorrencias da ficha                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EXEXA120(cAlias,nReg,nOpcx)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function EXEXA120(cAlias,nReg,nOpcx)

If FindFunction("MDTRESTUS") .AND. NGCADICBASE("TMK_USUARI","A","TMK",.F.)  .AND. !Empty(TM5->TM5_DTRESU) .AND. !MDTRESTUS(MDTDATALO("TM5->TM5_USERGA",.F.))
	Return .F.
Endif

If nOpcx == 5 .AND. FindFunction("MDTEXCSBI") .AND. NGCADICBASE("TMK_USUARI","A","TMK",.F.)  .AND. !Empty(TM5->TM5_DTRESU) .AND. !MDTEXCSBI(MDTDATALO("TM5->TM5_USERGI"))
	Return .F.
Endif

bNGGRAVA := {|| CHKTA120() }

nRet := NGCAD01("TM5", nReg, 5)
cNUMFIC  := TM5->TM5_NUMFIC
dDTPROG  := TM5->TM5_DTPROG
cHRPROG  := TM5->TM5_HRPROG
cEXAME   := TM5->TM5_EXAME
aAreaTM5 := TM5->(GetArea())

If nRet = 1

   dbSelectArea( "TM6" )
   dbSetOrder( 2 )
   dbSeek( xFilial("TM6") + cNUMFIC + DTOS(dDTPROG) + cHRPROG + cEXAME )

   While !Eof()								.AND.; 
   		 xFilial("TM6") == TM6->TM6_FILIAL  .AND.;
   		 TM6->TM6_NUMFIC == cNUMFIC		    .AND.;
   		 TM6->TM6_DTPROG == dDTPROG         .AND.;
      	 TM6->TM6_HRPROG == cHRPROG			.AND.;
         TM6->TM6_EXAME  == cEXAME

        RecLock("TM6",.F.)
        dbDelete()
        MSUNLOCK("TM6")
        dbSkip()
   End

   dbSelectArea( "TM9" )
   dbSetOrder( 3 )
   dbSeek( xFilial("TM9") + cNUMFIC + DTOS(dDTPROG) + cHRPROG + cEXAME )

   While !Eof()								.AND.; 
   		 xFilial("TM9") == TM9->TM9_FILIAL	.AND.; 
   		 TM9->TM9_NUMFIC == cNUMFIC			.AND.; 
		 TM9->TM9_DTPROG == dDTPROG  	    .AND.; 
		 TM9->TM9_HRPROG == cHRPROG			.AND.; 
		 TM9->TM9_EXAME  == cEXAME

        RecLock("TM9",.F.)
        dbdelete()
        MSUNLOCK("TM9")
        dbSkip()
   End

   dbSelectArea( "TN4" )
   dbSetOrder( 3 )
   dbSeek( xFilial("TN4") + cNUMFIC + DTOS(dDTPROG) + cHRPROG + cEXAME )
   While !Eof()						  		.AND.; 
   		 xFilial("TN4") == TN4->TN4_FILIAL  .AND.; 
   		 TN4->TN4_NUMFIC == cNUMFIC			.AND.; 
   		 TN4->TN4_DTPROG == dDTPROG   	    .AND.; 
   		 TN4->TN4_HRPROG == cHRPROG			.AND.; 
   		 TN4->TN4_EXAME  == cEXAME

        RecLock("TN4",.F.)
        dbdelete()
        MSUNLOCK("TN4")
        dbSkip()
   End
   
Endif

dbSelectArea(cAlias)
RestArea(aAreaTM5)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CHKTA120     ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CHKTA120()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ EXEXA120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function CHKTA120()

Local lRet := .T.

If VAL(TM5->TM5_NUMASO) <> 0
   Help(" ",1,"MSG_EXCEXE")
   lRet := .F.
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  FONREXA     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia fornecedor exame                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FORNEXA()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function FORNEXA()

Local lRet := .T.

dbSelectArea("TMD")
dbSetOrder(1)
If !dbSeek(xFilial("TMD")+M->TM5_FORNEC+M->TM5_LOJA+M->TM5_EXAME)
   Help(" ",1,"MSG_NEXAME")
   lRet := .F.
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CARRELOJA    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega o codigo do loja                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CARRELOJA()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±³          ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function CARRELOJA()

Local dDtExa := If( !Empty(M->TM5_DTRESU) , M->TM5_DTRESU , M->TM5_DTPROG )
Local lTemFornec := .F.
Local aArea := GetArea()
Local lRet := .T.

If !EMPTY(M->TM5_FORNEC)
	DbselectArea("SA2")
	DbsetOrder(1)
	M->TM5_LOJA := PadR(M->TM5_LOJA,Len(SA2->A2_LOJA))
	If !Empty(M->TM5_LOJA)
		If Dbseek(xfilial("SA2")+M->TM5_FORNEC+M->TM5_LOJA)
		   lRefresh := .t.
		Endif
	Else
		If Dbseek(xfilial("SA2")+M->TM5_FORNEC)
		   M->TM5_LOJA := SA2->A2_LOJA
		   lRefresh := .t.
		Endif	
	Endif                                                        
	
	If !lSigaMdtps
		dbSelectArea("TMD")
		dbSetOrder(1)
		dbSeek(xFilial("TMD")+M->TM5_FORNEC+M->TM5_LOJA+M->TM5_EXAME)
		While !eof() .and. xFilial("TMD")+M->TM5_FORNEC+M->TM5_LOJA+M->TM5_EXAME == TMD->(TMD_FILIAL+TMD_FORNEC+TMD_LOJA+TMD_EXAME)
		   If TMD->(FieldPos("TMD_DTFIM")) > 0
				If dDtExa >= TMD->TMD_DTINIC .AND. (dDtExa <= TMD->TMD_DTFIM .OR. Empty(TMD->TMD_DTFIM))
					lTemFornec := .T.
					Exit
				Endif
			Else
				If dDtExa >= TMD->TMD_DTINIC
					lTemFornec := .t.
					Exit
				Endif
			Endif
			DbSelectArea("TMD")
			dbSkip()
		End
		
		If !lTemFornec
			MsgStop(STR0118+Trim(NGSEEK("TM4",M->TM5_EXAME,1,"TM4_NOMEXA"))+"O período de fornecimento do exame se esgotou. Verifique o periodo no cadatro de Fornecedor de Exames.")//"O período de fornecimento do exame '"##"' se esgotou. Verifique o periodo no cadatro de Fornecedor de Exames."
			M->TM5_LOJA := Space(Len(M->TM5_LOJA))
			lRet := .F.
		Endif
	Endif
Else
	lTemFornec := .T.
Endif	

RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NUMPCMSO     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³22/01/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Procura o proximo n£mero do PCMSO ou altera indicador exame    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NUMPCMSO()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NUMPCMSO()

Local lRet := .T.
Private lNGMDTPS  := .F.

If SuperGetMv("MV_NGMDTPS",.F.,"N") == "S"
	lNGMDTPS := .T.
Endif

If M->TM5_ORIGEX = "2"

   lPCMSO := .F.
   dbSelectArea("TMW")
   dbSetOrder(1)
   Dbgobottom()
   Do While !BOF()
      If TMW->TMW_FILIAL != xFilial("TMW")		   	
      	dbSkip(-1)
      	Loop
      Endif 
      If lNGMDTPS .or. lSigaMdtPS
      	If M->TM5_CC < TMW->TMW_CCDE .OR. M->TM5_CC > TMW->TMW_CCATE
      		dbSelectArea("TMW")
      		dbSkip(-1)
	      	Loop
	    EndIf	
      EndIf	      	

      If M->TM5_DTPROG >= TMW->TMW_DTINIC .AND. M->TM5_DTPROG <= TMW->TMW_DTFIM
          If Empty(M->TM5_PCMSO)
	          M->TM5_PCMSO := TMW->TMW_PCMSO
		  Endif	
          lRefresh := .T.
          lPCMSO := .T.
          Exit
      Endif
      dbSkip(-1)
   EndDo

   If !lPCMSO
      Help(" ",1,"MSG_PCMSO")
      lRet := .F.
   Endif

Else

   M->TM5_PCMSO  := SPACE(06)
   M->TM5_NATEXA := SPACE(01)
   lRefresh := .T.

Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ REXAME120    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Resultado do exame                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REXAME120()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ EXAME120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
User Function REXAME120()
Local nOpc			:= 4
Local aNGBEGINPRM := {} 

//msgalert("resultadosd")


If !IsInCallStack("U_MD_120")//Se nao foi chamado pelo MDTA120
	aNGBEGINPRM := NGBEGINPRM(_nVERSAO,"MDTA120",,.f.)
	lSigaMdtps  := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Endif

If IsIncallStack("MDTC990")
	aRotSetOpc( "TM5" , TM5->( Recno() ) , 2 )
	nOpc := 2
EndIf

If nOpc <> 2 .AND. FindFunction("MDTRESTUS") .AND. NGCADICBASE("TMK_USUARI","A","TMK",.F.)  .AND. !Empty(TM5->TM5_DTRESU) .AND. !MDTRESTUS(MDTDATALO("TM5->TM5_USERGA",.F.))
	NGRETURNPRM(aNGBEGINPRM)
	Return .F.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oldROTINA := aCLONE(aROTINA)
cCad      := cCadastro
cNUMFIC   := TM5->TM5_NUMFIC
dDTPROG   := TM5->TM5_DTPROG
cHRPROG   := TM5->TM5_HRPROG
cEXAME    := TM5->TM5_EXAME

Private aAreaTM5 := TM5->(GetArea())

dbSelectArea("TM4")
dbSetOrder(1)
If dbSeek(xFilial("TM4")+TM5->TM5_EXAME)

   If TM4->TM4_INDRES = "1"

       cCadastro := STR0013 //"Exames Normal"

       If ALEXA120("TM5",RECNO(),nOpc) == 1 .AND. nOpc <> 2
	       ALTDTRES(.F., ,)
       Endif

   ElseIf TM4->TM4_INDRES = "2"

       cCadastro := STR0014 //"Exames Por Agente"

       INAGA120()

   ElseIf TM4->TM4_INDRES = "3"

       cCadastro := "Itens do Exames" //"Itens do Exames"
       INQUA120()

   Else

       cCadastro := "Exames Audiometria" //"Exames Audiometria"
       cArqu := "TM9"
       If ExistBlock("VAUDIO120")
			U_VAUDIO120()
       Else
	       	AUDIO120( , , nOpc )
       Endif

   Endif

Endif

RestArea(aAreaTM5)
NGRETURNPRM(aNGBEGINPRM)
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ INAGA120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de Resultados por Agente                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ INAGA120                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function INAGA120()

Local LVar01:=1,nLinhas:=0,cSaveMenuh, bCampo
Local GetList:={}, nOpcao:=3
Local lGravaOK := .T.
Local oDlg, oGet, i, oMenu
Local lConsulta := IsInCallStack("MDTC990")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a integridade dos dados                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRELAC	:=	{ { "TN4_NUMFIC" , "TM5->TM5_NUMFIC"},;
			  { "TN4_DTPROG" , "TM5->TM5_DTPROG"},;
			  { "TN4_HRPROG" , "TM5->TM5_HRPROG"},;
              { "TN4_EXAME"  , "TM5->TM5_EXAME"} }

INCLUI := .T.

dbSelectArea( "TN4" )
dbSetOrder( 3 )

If !dbSeek( xFilial("TN4") + cNUMFIC + DTOS(dDTPROG) + cHRPROG + cEXAME )
   cCadastro := cCadastro + STR0017 //" - Incluir"

   Private aTELA[0][0],aGETS[0],aHeader[0],nUsado:=0

   dbSelectArea("TN4")

   bCampo    := { |nCPO| Field(nCPO) }

   For i := 1 To FCount()
       M->&(EVAL(bCampo,i)) := FieldGet(i)

       If Inclui
          If ValType(M->&(EVAL(bCampo,i))) == "C"
                     M->&(EVAL(bCampo,i)) := SPACE(LEN(M->&(EVAL(bCampo,i))))

           ELSEIF ValType(M->&(EVAL(bCampo,i))) == "N"
                  M->&(EVAL(bCampo,i)) := 0

           ELSEIF ValType(M->&(EVAL(bCampo,i))) == "D"
                     M->&(EVAL(bCampo,i)) := cTod("  /  /  ")

           ELSEIF ValType(M->&(EVAL(bCampo,i))) == "L"
                  M->&(EVAL(bCampo,i)) := .F.
           ENDIF
        Else
            M->&(EVAL(bCampo,i)) := TN4->&(EVAL(bCampo,i))
        Endif
   Next i

   M->TN4_NUMFIC := TM5->TM5_NUMFIC
   M->TN4_DTPROG := TM5->TM5_DTPROG
   M->TN4_HRPROG := TM5->TM5_HRPROG
   M->TN4_EXAME  := TM5->TM5_EXAME

   dbSelectArea("TN4")

   aPos1 := {  15,  1, 140, 315 }
   Continua := .F.
   dbSelectArea( "TN4" )

   nRet := 0
   nOpcx := 3

   DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From 9,0 To 28,80 OF oMainWnd

   EnChoice( "TN4", recno(), nOpcx, , , , ,aPOS1, , 3)
   
   NgPopUp(asMenu,@oMenu)                                 
   oDlg:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg)} 
   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nRet:=1,If(!obrigatorio(aGets,aTela),nRet := 0,oDlg:End())},{||oDlg:End()})

   If nRet == 1
      lGravaOk := AGENGRAVA(cAlias,nOpcao)
      If !lGravaOk
         Help(" ",1,"A120NAOREG")
      Else
       //Processa Gatilhos
          EvalTrigger()
          If __lSX8
              ConfirmSX8()
          Endif
      EndIf

   ElseIf __lSX8
          RollBackSX8()
   Endif

Else
	If lConsulta
		cCadastro := cCadastro + " - " + STR0005
		aRotSetOpc( "TN4" , Recno() , 2 )
		nRet := NGCAD01( "TN4" , RECNO() , 2 )	
	Else
		cCadastro := cCadastro + STR0018 //" - Alterar"
		INCLUI := .F.
		nRet := NGCAD01("TN4",RECNO(),4)
	EndIf
Endif

If nRet = 1 .AND. !lConsulta                            
   RestArea(aAreaTM5)

   //Altera data do Resultado
   ALTDTRES(.F., ,)
   
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AGENGRAVA    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o registro do arquivo de Ocorrencias - TN4               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AGENGRAVA(cAlias,nOpcao)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nOpcao -                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ INAGA120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function AGENGRAVA(cAlias,nOpcao)

Local ny

dbSelectArea( "TN4" )
RecLock("TN4",.T.)

For ny := 1 To TN4->(FCOUNT())
    nx := "m->" + FieldName(ny)
    FieldPut(ny, &nx.)
Next ny
TN4->TN4_FILIAL := xFilial("TN4")

MSUNLOCK("TN4")

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ INQUQ120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de Resultados Quantitativo dos Itens do Exame         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ INQUA120(cAlias,nReg,nOpcx)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function INQUA120(cAlias,nReg,nOpcx)

LOCAL nx
LOCAL i,oMenu3
LOCAL nCnt := 0

   dbSelectArea("TM4")
   dbSetOrder(1)
   dbSeek(xFilial("TM4")+cEXAME)
   cNEXAME := TM4->TM4_NOMEXA

// MODELO DE GETDADOS COM USO DE VARIAS ARQUIVOS

   LEITEM   := .F.
   LENOMITE := .F.
   LELIMMIN := .F.
   LELIMMAX := .F.

	If IsInCallStack("MDTC990")
	   nOpcx:=2	
	Else
	   nOpcx:=4
	EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Montando aHeader                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SX3")
   dbSetOrder(2)
   nUsado:=0
   aHeader:={}
/*
	aAdd(aNoFields, 'TAJ_CODASP')
	cQuery := "SELECT * FROM "+RetSqlName("TAJ")+" TAJ WHERE TAJ.TAJ_FILIAL = '"+xFilial("TAJ")+"' AND TAJ.TAJ_CODASP = '"+M->TA4_CODASP+"' AND TAJ.D_E_L_E_T_ = ' '"
	FillGetDados( nOpcx, "TAJ", 1, xFilial("TAJ")+M->TA4_CODASP, {|| "TAJ->TAJ_FILIAL + TAJ->TAJ_CODASP"}, {|| .T.},aNoFields,,,cQuery)

	If Empty(aCols) .Or. nOpcx == 3
		aCols := BlankGetd(aHeader)
	EndIf
*/
   dbSeek("TM8_ITEM")
   nUsado:=nUsado+1
   AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when} )

   dbSeek("TM8_NOMITE")
   nUsado:=nUsado+1
   AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,X3_VALID,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when} )

   dbSeek("TM8_LIMMIN")
   nUsado:=nUsado+1
   AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when} )

   dbSeek("TM8_LIMMAX")
   nUsado:=nUsado+1
   AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when} )

   dbSeek("TM6_QTDITE")
   nUsado:=nUsado+1
   AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )

   dbSeek("TM6_DESRES")
   nUsado:=nUsado+1
   AADD(aHeader,{ TRIM(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )

   nITEM   := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TM8_ITEM" })
   nNOMITE := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TM8_NOMITE" })
   nLIMMIN := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TM8_LIMMIN" })
   nLIMMAX := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TM8_LIMMAX" })
   nQTDITE := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TM6_QTDITE" })
   nDESRES := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TM6_DESRES" })

   dbSetOrder(1)

   dbSelectArea("TM8")
   dbSetOrder(1)
   dbSeek(xFilial("TM8")+cEXAME)

   nCnt   := 0
   nItens := 0
   While !EOF()                             .AND.;
         TM8->TM8_FILIAL == xFilial("TM8")  .AND.;
         TM8->TM8_EXAME == cEXAME
         nCnt := nCnt + 1
         dbSkip()
   End

   If nCnt > 0

	   dbSelectArea("SX3")
	   dbSetOrder(1)
	   dbSeek( "TM6" )
	   While !EOF() .And. (x3_arquivo == "TM6")
	           IF X3USO(x3_usado) .And. cNivel >= x3_nivel .And.;
	              Trim(x3_campo) != "TM6_NUMFIC" 		   .And.; 
	              Trim(x3_campo) != "TM6_DTPROG" 		   .And.; 
	              Trim(x3_campo) != "TM6_HRPROG" 		   .And.; 
	              Trim(x3_campo) != "TM6_EXAME" 		   .And.; 
	              Trim(x3_campo) != "TM6_NOMEXA"		   .And.; 
	              Trim(x3_campo) != "TM6_ITEM"			   .And.; 
	              Trim(x3_campo) != "TM6_NOMITE"           .And.; 
	              Trim(x3_campo) != "TM6_QTDITE"		   .And.; 
	              Trim(x3_campo) != "TM6_DESRES"                   
	     
	              nUsado++
	              AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
	                    x3_tamanho, x3_decimal, x3_valid,;
	                    " ", x3_tipo, x3_arquivo, x3_context } )
	           Endif
	           dbSkip()
	   End
	
	   //Inclui coluna de registro atraves de funcao generica
	   ADHeadRec("SC7",aHeader)
	   //Posicao do registro
	   nPosRec := Len(aHeader)      
      
      aCols:=Array(nCnt,nUsado+3)

      dbSelectArea("TM8")
      dbSetOrder(1)
      dbSeek(xFilial("TM8")+cEXAME)

      nCnt := 0
      While !EOF()					 			.AND.;
      	    TM8->TM8_FILIAL == xFilial("TM8")   .AND.;
      	    TM8->TM8_EXAME == cEXAME

         nCnt := nCnt + 1

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Montando aCols                                               ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

         aCOLS[nCnt][nITEM]   := TM8->TM8_ITEM
         aCOLS[nCnt][nNOMITE] := TM8->TM8_NOMITE
         aCOLS[nCnt][nLIMMIN] := TM8->TM8_LIMMIN
         aCOLS[nCnt][nLIMMAX] := TM8->TM8_LIMMAX
         aCOLS[nCnt][nQTDITE] := 0.00
         aCOLS[nCnt][nDESRES] := space(40)
         
         aCols[nCnt][nUsado+1] := "TM8"
		 aCols[nCnt][nUsado+2] := TM8->(Recno())
         aCols[nCnt][nUsado+3] := .F.
         
	     dbSelectArea("SX3")
	     dbSetOrder(1)
	     dbSeek( "TM6" )
	     nUsado := 6
	
	     While !EOF() .And. (x3_arquivo == "TM6")
	           IF X3USO(x3_usado) .And. cNivel >= x3_nivel .And.;
   		           Trim(x3_campo) != "TM6_NUMFIC" 		   .And.; 
	               Trim(x3_campo) != "TM6_DTPROG" 		   .And.; 
	               Trim(x3_campo) != "TM6_HRPROG" 		   .And.; 
	               Trim(x3_campo) != "TM6_EXAME" 		   .And.; 
	               Trim(x3_campo) != "TM6_NOMEXA"		   .And.; 
	               Trim(x3_campo) != "TM6_ITEM"			   .And.; 
	               Trim(x3_campo) != "TM6_NOMITE"          .And.; 
	               Trim(x3_campo) != "TM6_QTDITE"		   .And.; 
	               Trim(x3_campo) != "TM6_DESRES"                 
	
	              nUsado++
	                     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	                     //³ Monta Array de 1 elemento ³
	                     //³ vazio. Se inclus†o.       ³
	                     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                     IF x3_tipo == "C"
	                             aCOLS[nCnt][nUsado] := SPACE(x3_tamanho)
	                     ELSEIF x3_tipo == "N"
	                             aCOLS[nCnt][nUsado] := 0
	                     ELSEIF x3_tipo == "D"
	                             aCOLS[nCnt][nUsado] := dDataBase
	                     ELSEIF x3_tipo == "M"
	                             aCOLS[nCnt][nUsado] := ""
	                     ELSE
	                             aCOLS[nCnt][nUsado] := .F.
	                     Endif
			   Endif
	     	   dbSkip()
	     End         

         dbSelectArea("TM6")
         dbSetOrder( 2 )
         If dbSeek( xFilial("TM6") + cNUMFIC + DTOS(dDTPROG) + cHRPROG + cEXAME + TM8->TM8_ITEM )
         	aCOLS[nCnt][nQTDITE] := TM6->TM6_QTDITE
            aCOLS[nCnt][nDESRES] := TM6->TM6_DESRES
			While !Eof() .And. (xFilial("TM6")+cNUMFIC+DTOS(dDTPROG)+cHRPROG+cEXAME+TM8->TM8_ITEM) == TM6->(TM6_FILIAL+TM6_NUMFIC+DTOS(TM6_DTPROG)+TM6_HRPROG+TM6_EXAME+TM6_ITEM)
		
					nUsado := 6
					dbSelectArea("SX3")
					dbSetOrder(1)
					dbSeek( "TM6" )
					
					While !EOF() .And. x3_arquivo == "TM6"
						IF X3USO(x3_usado) .AND. cNivel >= x3_nivel .And.;
	    		           Trim(x3_campo) != "TM6_NUMFIC" 		   .And.; 
			               Trim(x3_campo) != "TM6_DTPROG" 		   .And.; 
			               Trim(x3_campo) != "TM6_HRPROG" 		   .And.; 
			               Trim(x3_campo) != "TM6_EXAME" 		   .And.; 
			               Trim(x3_campo) != "TM6_NOMEXA"		   .And.; 
			               Trim(x3_campo) != "TM6_ITEM"			   .And.; 
			               Trim(x3_campo) != "TM6_NOMITE"           .And.; 
			               Trim(x3_campo) != "TM6_QTDITE"		   .And.; 
			               Trim(x3_campo) != "TM6_DESRES"                  
		                    
							nUsado++
							If x3_context # "V"
								aCOLS[nCnt][nUsado] := &("TM6" + "->" + x3_campo)
							ElseIf x3_context == "V"
								aCOLS[nCnt][nUsado] := CriaVar(Alltrim(x3_campo))
							Endif
		
						Endif
						dbSelectArea("SX3")
						dbSkip()
					End
		
					dbSelectArea("TM6")
					dbSkip()
			End	            
	   	 Endif         

         nItens := nItens + 1
         lRefresh := .t.
         dbSelectArea( "TM8" )
         dbSkip()

      End

   Else
      Help(" ",1,"NGSSITENSE") //"Nao existe itens para este Exame"
      Return .T.
   Endif

   cTudoOk  :="NGC0TUDOK()"
   cLinhaOk :="NGC0LINHOK()"

   nOPCA := 0
	DEFINE MSDIALOG oDlg3 TITLE OemToAnsi(cCadastro) From 9,0 To 35,90 OF oMainWnd

		oPnlSup := TPanel():New(0,0,,oDlg3,,,,,,0,40,.F.,.F.)
			oPnlSup:Align := CONTROL_ALIGN_TOP

			@ 08,05   SAY OemToAnsi(STR0020) Of oPnlSup Pixel //"Exame"
			@ 07,26   MSGET cEXAME Of oPnlSup When .F. Pixel
			@ 24,05   SAY OemToAnsi(STR0021) Of oPnlSup Pixel //"Nome"
			@ 23,26  MSGET cNEXAME Of oPnlSup When .F. Pixel

		oGet := MSGetDados():New(40,1,145,315,nOpcx,"NGC0LINHOK","NGC0TUDOK","",.F.,,,,nItens)
			oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
   
	NgPopUp(asMenu,@oMenu3,oDlg3)                                 
	oDlg3:bRClicked:= { |o,x,y| oMenu3:Activate(x,y,oDlg3)} 
	ACTIVATE MSDIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{||nOpca:=1,if(oGet:TudoOk(),oDlg3:End(),nOpca := 0)},{||oDlg3:End(),nOpca := 0}) CENTERED

   If nOPCA == 1 .And. nOpcx <> 2

      nPassa := "1"
      For nx := 1 To nItens

          dbSelectArea("TM6")
          dbSetOrder( 2 ) //TM6_FILIAL+TM6_NUMFIC+DTOS(TM6_DTPROG)+TM6_HRPROG+TM6_EXAME+TM6_ITEM
          If dbSeek( xFilial("TM6") +cNUMFIC +DTOS(dDTPROG) +cHRPROG +cEXAME +aCols[nx][nITEM] )
             RecLock("TM6",.F.)
             dbdelete()
             MSUNLOCK("TM6")
          End

          RecLock("TM6",.T.)
	      TM6->TM6_FILIAL := xfilial("TM6")
          TM6->TM6_NUMFIC := cNUMFIC
          TM6->TM6_DTPROG := dDTPROG
          TM6->TM6_HRPROG := cHRPROG
          TM6->TM6_EXAME  := cEXAME
          TM6->TM6_ITEM   := aCols[nx][nITEM]
          TM6->TM6_QTDITE := aCols[nx][nQTDITE]
          TM6->TM6_DESRES := aCols[nx][nDESRES]
	          
	       FOR i := 1 TO FCount()
		  	   	If FieldName(i) == "TM6_FILIAL" .OR. FieldName(i) == "TM6_NUMFIC" .OR. FieldName(i) == "TM6_DTPROG" .OR.;
	              FieldName(i) == "TM6_HRPROG" .OR. FieldName(i) == "TM6_EXAME" .OR. FieldName(i) == "TM6_NOMEXA" .OR.; 
	              FieldName(i) == "TM6_ITEM" .OR. FieldName(i) == "TM6_NOMITE" .OR. FieldName(i) == "TM6_QTDITE" .OR.; 
	              FieldName(i) == "TM6_DESRES" 		              
		              Loop
	           	EndIf
				If (aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == FieldName(i)})) > 0
			       x   := "m->" + FieldName(i)
			       &x. := aCols[nx][aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == FieldName(i) })]         
			       y   := "TM6->" + FieldName(i)
			       &y := &x
				Endif
		   Next i           
          
          MSUNLOCK("TM6")
          
          dbSelectArea("TM8")
          dbSetOrder(1)
          dbSeek(xFilial("TM8")+ TM6->TM6_EXAME+TM6->TM6_ITEM)
          
          If TM6->TM6_QTDITE < TM8->TM8_LIMMIN .OR. TM6->TM6_QTDITE > TM8->TM8_LIMMAX
          		nPassa := "2"
          EndIf
          			
      Next
      RestArea(aAreaTM5)

      //Altera data de Resultado
      ALTDTRES(.F., ,nPassa)

   Endif

dbSelectArea("TN4")

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGC0LINHOK   ³ Autor ³ Inacio Luiz Kolling   ³ Data ³24/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia da linha                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NGC0LINHOK()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ INQUA120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NGC0LINHOK

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGC0TUDOK    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³24/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia final                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NGC0TUDOK()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ INQUA120/AUDIO120                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NGC0TUDOK

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AUDIO120     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizar,Incluir,Alterar exames audiometria                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AUDIO120(cAlias,nReg,nOpcx)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function AUDIO120(cAlias,nReg,nOpcx)   

dbSelectArea("TM9")

//Verifica se os campos novos da versão 10 release 1.2 existem. Caso afirmativo o programa irá se comportar conforme especificação dessa release

If	TM9->(FieldPos("TM9_ODMA25")) > 0 .AND.;
   	TM9->(FieldPos("TM9_ODMA50")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMA10")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMA20")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMA30")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMA40")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMA60")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMA80")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA25")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA50")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA10")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA20")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA30")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA40")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA60")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMA80")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMED5")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODMED3")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMED5")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEMED3")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODCLIN")) > 0 .AND.;
	TM9->(FieldPos("TM9_ODINSS")) > 0 .AND.;
	TM9->(FieldPos("TM9_OECLIN")) > 0 .AND.;
	TM9->(FieldPos("TM9_OEINSS")) > 0
	
	If TM9->(FieldPos("TM9_ODAS25")) > 0
		fMod3Audio( cAlias , nReg , nOpcx )
	Else
		_MDT120AUDIO( cAlias , nReg , nOpcx )
	Endif
Else

	MDT120AUDIO( cAlias , nReg , nOpcx )

Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RESULT120    ³ Autor ³Denis Hyroshi de Souza ³ Data ³14/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o resultado do exame conforme as frequencias           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RESULT120()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .F.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function RESULT120()                                                     

Local nMaior, nMenor  
Local lRight := .F., lLeft := .F.
aSeqOD := {}  
aSeqOE := {}
aViaOt := {}
aViaOE := {}
aViaOD := {}

If Substr(M->TM9_ODREFE,1,1) == "2" .OR.;
   Substr(M->TM9_OEREFE,1,1) == "2"
	nRecno := Recno()
	NG120AUDIO()    //Recolhe informacoes do exame referencial
	dbSelectArea("TM9")
	dbSetOrder(1)
	Dbgoto(nRecno)
Endif

If lTipoPer .and. Substr(M->TM9_INDVIA,1,1) $ "1/2"
	NG120VIAOT( If(Substr(M->TM9_INDVIA,1,1)=="1","2","1") ) //Recolhe informacoes do exame em outra via
	
	//ORELHA DIREITA
	If Len(aViaOD) > 0
		//Verifica se audicao normal
		If Val(M->TM9_OD05KH) <= 25 .and. Val(M->TM9_OD1KHZ) <= 25 .and. Val(M->TM9_OD2KHZ) <= 25 .and. ;
			Val(M->TM9_OD3KHZ) <= 25 .and. Val(M->TM9_OD4KHZ) <= 25 .and. Val(M->TM9_OD6KHZ) <= 25 .and. ;
			aViaOD[2] <= 25 .and. aViaOD[3] <= 25 .and. aViaOD[4] <= 25 .and. ;
			aViaOD[5] <= 25 .and. aViaOD[6] <= 25 .and. aViaOD[7] <= 25

			M->TM9_ODTIPE := aTipoPerda[5]
		Endif
		//Verifica se perda condutiva
		If Substr(M->TM9_INDVIA,1,1) == "1"
			If Val(M->TM9_OD05KH) > 25 .and. Val(M->TM9_OD1KHZ) > 25 .and. Val(M->TM9_OD2KHZ) > 25 .and. ;
				Val(M->TM9_OD3KHZ) > 25 .and. Val(M->TM9_OD4KHZ) > 25 .and. Val(M->TM9_OD6KHZ) > 25 .and. ;
				aViaOD[2] <= 25 .and. aViaOD[3] <= 25 .and. aViaOD[4] <= 25 .and. ;
				aViaOD[5] <= 25 .and. aViaOD[6] <= 25 .and. aViaOD[7] <= 25 .and. ;
				(Val(M->TM9_OD05KH) - aViaOD[2]) >= 10 .and. (Val(M->TM9_OD1KHZ) - aViaOD[3]) >= 10 .and. ;
				(Val(M->TM9_OD2KHZ) - aViaOD[4]) >= 10 .and. (Val(M->TM9_OD3KHZ) - aViaOD[5]) >= 10 .and. ;
				(Val(M->TM9_OD4KHZ) - aViaOD[6]) >= 10

				M->TM9_ODTIPE := aTipoPerda[1]
			Endif
		Else
			If Val(M->TM9_OD05KH) <= 25 .and. Val(M->TM9_OD1KHZ) <= 25 .and. Val(M->TM9_OD2KHZ) <= 25 .and. ;
				Val(M->TM9_OD3KHZ) <= 25 .and. Val(M->TM9_OD4KHZ) <= 25 .and. Val(M->TM9_OD6KHZ) <= 25 .and. ;
				aViaOD[2] > 25 .and. aViaOD[3] > 25 .and. aViaOD[4] > 25 .and. ;
				aViaOD[5] > 25 .and. aViaOD[6] > 25 .and. aViaOD[7] > 25 .and. ;
				(aViaOD[2] - Val(M->TM9_OD05KH)) >= 10 .and. (aViaOD[3] - Val(M->TM9_OD1KHZ)) >= 10 .and. ;
				(aViaOD[4] - Val(M->TM9_OD2KHZ)) >= 10 .and. (aViaOD[5] - Val(M->TM9_OD3KHZ)) >= 10 .and. ;
				(aViaOD[6] - Val(M->TM9_OD4KHZ)) >= 10
	
				M->TM9_ODTIPE := aTipoPerda[1]
			Endif
		Endif
		//Verifica se perda sensorioneural
		If Substr(M->TM9_INDVIA,1,1) == "1"
			If Val(M->TM9_OD05KH) > 25 .and. Val(M->TM9_OD1KHZ) > 25 .and. Val(M->TM9_OD2KHZ) > 25 .and. ;
				Val(M->TM9_OD3KHZ) > 25 .and. Val(M->TM9_OD4KHZ) > 25 .and. Val(M->TM9_OD6KHZ) > 25 .and. ;
				aViaOD[2] > 25 .and. aViaOD[3] > 25 .and. aViaOD[4] > 25 .and. ;
				aViaOD[5] > 25 .and. aViaOD[6] > 25 .and. ;
				!TemGAP(Val(M->TM9_OD05KH),aViaOD[2] , 5) .and. !TemGAP(Val(M->TM9_OD1KHZ),aViaOD[3] , 5) .and. ;
				!TemGAP(Val(M->TM9_OD2KHZ),aViaOD[4] , 5) .and. !TemGAP(Val(M->TM9_OD3KHZ),aViaOD[5] , 5) .and. ;
				!TemGAP(Val(M->TM9_OD4KHZ),aViaOD[6] , 5)

				M->TM9_ODTIPE := aTipoPerda[2]
			Endif
		Else
			If Val(M->TM9_OD05KH) > 25 .and. Val(M->TM9_OD1KHZ) > 25 .and. Val(M->TM9_OD2KHZ) > 25 .and. ;
				Val(M->TM9_OD3KHZ) > 25 .and. Val(M->TM9_OD4KHZ) > 25 .and. ;
				aViaOD[2] > 25 .and. aViaOD[3] > 25 .and. aViaOD[4] > 25 .and. ;
				aViaOD[5] > 25 .and. aViaOD[6] > 25 .and. aViaOD[7] > 25 .and. ;
				!TemGAP(Val(M->TM9_OD05KH),aViaOD[2] , 5) .and. !TemGAP(Val(M->TM9_OD1KHZ),aViaOD[3] , 5) .and. ;
				!TemGAP(Val(M->TM9_OD2KHZ),aViaOD[4] , 5) .and. !TemGAP(Val(M->TM9_OD3KHZ),aViaOD[5] , 5) .and. ;
				!TemGAP(Val(M->TM9_OD4KHZ),aViaOD[6] , 5)
	
				M->TM9_ODTIPE := aTipoPerda[2]
			Endif
		Endif
		//Verifica se perda mista
		If Substr(M->TM9_INDVIA,1,1) == "1"
			If Val(M->TM9_OD05KH) > 25 .and. Val(M->TM9_OD1KHZ) > 25 .and. Val(M->TM9_OD2KHZ) > 25 .and. ;
				Val(M->TM9_OD3KHZ) > 25 .and. Val(M->TM9_OD4KHZ) > 25 .and. Val(M->TM9_OD6KHZ) > 25 .and. ;
				aViaOD[2] > 25 .and. aViaOD[3] > 25 .and. aViaOD[4] > 25 .and. ;
				aViaOD[5] > 25 .and. aViaOD[6] > 25 .and. ;
				TemGAP(Val(M->TM9_OD05KH),aViaOD[2] , 09) .and. TemGAP(Val(M->TM9_OD1KHZ),aViaOD[3] , 09) .and. ;
				TemGAP(Val(M->TM9_OD2KHZ),aViaOD[4] , 09) .and. TemGAP(Val(M->TM9_OD3KHZ),aViaOD[5] , 09) .and. ;
				TemGAP(Val(M->TM9_OD4KHZ),aViaOD[6] , 09)

				M->TM9_ODTIPE := aTipoPerda[3]
			Endif
		Else
			If Val(M->TM9_OD05KH) > 25 .and. Val(M->TM9_OD1KHZ) > 25 .and. Val(M->TM9_OD2KHZ) > 25 .and. ;
				Val(M->TM9_OD3KHZ) > 25 .and. Val(M->TM9_OD4KHZ) > 25 .and. ;
				aViaOD[2] > 25 .and. aViaOD[3] > 25 .and. aViaOD[4] > 25 .and. ;
				aViaOD[5] > 25 .and. aViaOD[6] > 25 .and. aViaOD[7] > 25 .and. ;
				TemGAP(Val(M->TM9_OD05KH),aViaOD[2] , 09) .and. TemGAP(Val(M->TM9_OD1KHZ),aViaOD[3] , 09) .and. ;
				TemGAP(Val(M->TM9_OD2KHZ),aViaOD[4] , 09) .and. TemGAP(Val(M->TM9_OD3KHZ),aViaOD[5] , 09) .and. ;
				TemGAP(Val(M->TM9_OD4KHZ),aViaOD[6] , 09)
	
				M->TM9_ODTIPE := aTipoPerda[3]
			Endif
		Endif
	Endif

	//ORELHA ESQUERDA
	
	If Len(aViaOE) > 0
		//Verifica se audicao normal
		If Val(M->TM9_OE05KH) <= 25 .and. Val(M->TM9_OE1KHZ) <= 25 .and. Val(M->TM9_OE2KHZ) <= 25 .and. ;
			Val(M->TM9_OE3KHZ) <= 25 .and. Val(M->TM9_OE4KHZ) <= 25 .and. Val(M->TM9_OE6KHZ) <= 25 .and. ;
			aViaOE[2] <= 25 .and. aViaOE[3] <= 25 .and. aViaOE[4] <= 25 .and. ;
			aViaOE[5] <= 25 .and. aViaOE[6] <= 25 .and. aViaOE[7] <= 25

			M->TM9_OETIPE := aTipoPerda[5]
		Endif
		//Verifica se perda condutiva
		If Substr(M->TM9_INDVIA,1,1) == "1"
			If Val(M->TM9_OE05KH) > 25 .and. Val(M->TM9_OE1KHZ) > 25 .and. Val(M->TM9_OE2KHZ) > 25 .and. ;
				Val(M->TM9_OE3KHZ) > 25 .and. Val(M->TM9_OE4KHZ) > 25 .and. Val(M->TM9_OE6KHZ) > 25 .and. ;
				aViaOE[2] <= 25 .and. aViaOE[3] <= 25 .and. aViaOE[4] <= 25 .and. ;
				aViaOE[5] <= 25 .and. aViaOE[6] <= 25 .and. aViaOE[7] <= 25 .and. ;
				(Val(M->TM9_OE05KH) - aViaOE[2]) >= 10 .and. (Val(M->TM9_OE1KHZ) - aViaOE[3]) >= 10 .and. ;
				(Val(M->TM9_OE2KHZ) - aViaOE[4]) >= 10 .and. (Val(M->TM9_OE3KHZ) - aViaOE[5]) >= 10 .and. ;
				(Val(M->TM9_OE4KHZ) - aViaOE[6]) >= 10

				M->TM9_OETIPE := aTipoPerda[1]
			Endif
		Else
			If Val(M->TM9_OE05KH) <= 25 .and. Val(M->TM9_OE1KHZ) <= 25 .and. Val(M->TM9_OE2KHZ) <= 25 .and. ;
				Val(M->TM9_OE3KHZ) <= 25 .and. Val(M->TM9_OE4KHZ) <= 25 .and. Val(M->TM9_OE6KHZ) <= 25 .and. ;
				aViaOE[2] > 25 .and. aViaOE[3] > 25 .and. aViaOE[4] > 25 .and. ;
				aViaOE[5] > 25 .and. aViaOE[6] > 25 .and. aViaOE[7] > 25 .and. ;
				(aViaOE[2] - Val(M->TM9_OE05KH)) >= 10 .and. (aViaOE[3] - Val(M->TM9_OE1KHZ)) >= 10 .and. ;
				(aViaOE[4] - Val(M->TM9_OE2KHZ)) >= 10 .and. (aViaOE[5] - Val(M->TM9_OE3KHZ)) >= 10 .and. ;
				(aViaOE[6] - Val(M->TM9_OE4KHZ)) >= 10
	
				M->TM9_OETIPE := aTipoPerda[1]
			Endif
		Endif
		//Verifica se perda sensorioneural
		If Substr(M->TM9_INDVIA,1,1) == "1"
			If Val(M->TM9_OE05KH) > 25 .and. Val(M->TM9_OE1KHZ) > 25 .and. Val(M->TM9_OE2KHZ) > 25 .and. ;
				Val(M->TM9_OE3KHZ) > 25 .and. Val(M->TM9_OE4KHZ) > 25 .and. Val(M->TM9_OE6KHZ) > 25 .and. ;
				aViaOE[2] > 25 .and. aViaOE[3] > 25 .and. aViaOE[4] > 25 .and. ;
				aViaOE[5] > 25 .and. aViaOE[6] > 25 .and. ;
				!TemGAP(Val(M->TM9_OE05KH),aViaOE[2] , 5) .and. !TemGAP(Val(M->TM9_OE1KHZ),aViaOE[3] , 5) .and. ;
				!TemGAP(Val(M->TM9_OE2KHZ),aViaOE[4] , 5) .and. !TemGAP(Val(M->TM9_OE3KHZ),aViaOE[5] , 5) .and. ;
				!TemGAP(Val(M->TM9_OE4KHZ),aViaOE[6] , 5)

				M->TM9_OETIPE := aTipoPerda[2]
			Endif
		Else
			If Val(M->TM9_OE05KH) > 25 .and. Val(M->TM9_OE1KHZ) > 25 .and. Val(M->TM9_OE2KHZ) > 25 .and. ;
				Val(M->TM9_OE3KHZ) > 25 .and. Val(M->TM9_OE4KHZ) > 25 .and. ;
				aViaOE[2] > 25 .and. aViaOE[3] > 25 .and. aViaOE[4] > 25 .and. ;
				aViaOE[5] > 25 .and. aViaOE[6] > 25 .and. aViaOE[7] > 25 .and. ;
				!TemGAP(Val(M->TM9_OE05KH),aViaOE[2] , 5) .and. !TemGAP(Val(M->TM9_OE1KHZ),aViaOE[3] , 5) .and. ;
				!TemGAP(Val(M->TM9_OE2KHZ),aViaOE[4] , 5) .and. !TemGAP(Val(M->TM9_OE3KHZ),aViaOE[5] , 5) .and. ;
				!TemGAP(Val(M->TM9_OE4KHZ),aViaOE[6] , 5)
	
				M->TM9_OETIPE := aTipoPerda[2]
			Endif
		Endif
		//Verifica se perda mista
		If Substr(M->TM9_INDVIA,1,1) == "1"
			If Val(M->TM9_OE05KH) > 25 .and. Val(M->TM9_OE1KHZ) > 25 .and. Val(M->TM9_OE2KHZ) > 25 .and. ;
				Val(M->TM9_OE3KHZ) > 25 .and. Val(M->TM9_OE4KHZ) > 25 .and. Val(M->TM9_OE6KHZ) > 25 .and. ;
				aViaOE[2] > 25 .and. aViaOE[3] > 25 .and. aViaOE[4] > 25 .and. ;
				aViaOE[5] > 25 .and. aViaOE[6] > 25 .and. ;
				TemGAP(Val(M->TM9_OE05KH),aViaOE[2] , 09) .and. TemGAP(Val(M->TM9_OE1KHZ),aViaOE[3] , 09) .and. ;
				TemGAP(Val(M->TM9_OE2KHZ),aViaOE[4] , 09) .and. TemGAP(Val(M->TM9_OE3KHZ),aViaOE[5] , 09) .and. ;
				TemGAP(Val(M->TM9_OE4KHZ),aViaOE[6] , 09)

				M->TM9_OETIPE := aTipoPerda[3]
			Endif
		Else
			If Val(M->TM9_OE05KH) > 25 .and. Val(M->TM9_OE1KHZ) > 25 .and. Val(M->TM9_OE2KHZ) > 25 .and. ;
				Val(M->TM9_OE3KHZ) > 25 .and. Val(M->TM9_OE4KHZ) > 25 .and. ;
				aViaOE[2] > 25 .and. aViaOE[3] > 25 .and. aViaOE[4] > 25 .and. ;
				aViaOE[5] > 25 .and. aViaOE[6] > 25 .and. aViaOE[7] > 25 .and. ;
				TemGAP(Val(M->TM9_OE05KH),aViaOE[2] , 09) .and. TemGAP(Val(M->TM9_OE1KHZ),aViaOE[3] , 09) .and. ;
				TemGAP(Val(M->TM9_OE2KHZ),aViaOE[4] , 09) .and. TemGAP(Val(M->TM9_OE3KHZ),aViaOE[5] , 09) .and. ;
				TemGAP(Val(M->TM9_OE4KHZ),aViaOE[6] , 09)
	
				M->TM9_OETIPE := aTipoPerda[3]
			Endif
		Endif
	Endif

Endif

If Substr(M->TM9_ODREFE,1,1) == "2" //Orelha Direita - Sequencial  
	If Len(aSeqOD) > 0
		//SUGESSTIVO DE DESENCADEAMENTO  
		If (aSeqOD[1][1] <= 25) .AND. (aSeqOD[1][2] <= 25) .AND. (aSeqOD[1][3] <= 25) .AND. (aSeqOD[1][4] <= 25) .AND.;
		 (aSeqOD[1][5] <= 25) .AND. (aSeqOD[1][6] <= 25) .AND. (aSeqOD[1][7] <= 25) .AND. (aSeqOD[1][8] <= 25)
			If ((Val(M->TM9_OD3KHZ)+Val(M->TM9_OD4KHZ)+Val(M->TM9_OD6KHZ))/3) >= (((aSeqOD[1][5]+aSeqOD[1][6]+aSeqOD[1][7])/3)+10)
				M->TM9_ODRESU := aResul[4]
				lRight := .T.
			Elseif (Val(M->TM9_OD3KHZ) >= aSeqOD[1][5]+15) .OR. (Val(M->TM9_OD4KHZ) >= aSeqOD[1][6]+15) .OR.;
				(Val(M->TM9_OD6KHZ) >= aSeqOD[1][7]+15)
			
				M->TM9_ODRESU := aResul[4]
				lRight := .T.
		 	Endif                  		 	
		//SUGESSTIVO DE AGRAVAMENTO
		Elseif (aSeqOD[1][5] > 25) .OR. (aSeqOD[1][6] > 25) .OR. (aSeqOD[1][7] > 25)
			nMaior := VALMAXMIN({aSeqOD[1][5],aSeqOD[1][6],aSeqOD[1][7]}) 
			nMenor := VALMAXMIN({aSeqOD[1][1],aSeqOD[1][2],aSeqOD[1][3],aSeqOD[1][4],aSeqOD[1][8]})
			If nMaior > nMenor
				If ((Val(M->TM9_OD3KHZ)+Val(M->TM9_OD4KHZ)+Val(M->TM9_OD6KHZ))/3) >= (((aSeqOD[1][5]+aSeqOD[1][6]+aSeqOD[1][7])/3)+15) .OR. ;
				   ((Val(M->TM9_OD05KH)+Val(M->TM9_OD1KHZ)+Val(M->TM9_OD2KHZ))/3) >= (((aSeqOD[1][2]+aSeqOD[1][3]+aSeqOD[1][4])/3)+15)
				   
					M->TM9_ODRESU := aResul[5]
					lRight := .T.
				Elseif (Val(M->TM9_OD025K) >= aSeqOD[1][1]+15) .OR. (Val(M->TM9_OD05KH) >= aSeqOD[1][2]+15) .OR.;
						(Val(M->TM9_OD1KHZ) >= aSeqOD[1][3]+15) .OR. (Val(M->TM9_OD2KHZ) >= aSeqOD[1][4]+15) .OR.;
						(Val(M->TM9_OD3KHZ) >= aSeqOD[1][5]+15) .OR. (Val(M->TM9_OD4KHZ) >= aSeqOD[1][6]+15) .OR.;
						(Val(M->TM9_OD6KHZ) >= aSeqOD[1][7]+15) .OR. (Val(M->TM9_OD8KHZ) >= aSeqOD[1][8]+15)
	
					M->TM9_ODRESU := aResul[5]
					lRight := .T.
			 	Endif      
			Endif	
		Endif	
	Endif	
Endif

If Substr(M->TM9_OEREFE,1,1) == "2" //Orelha Esquerda - Sequencial  
	If Len(aSeqOE) > 0
		//SUGESSTIVO DE DESENCADEAMENTO  
		If (aSeqOE[1][1] <= 25) .AND. (aSeqOE[1][2] <= 25) .AND. (aSeqOE[1][3] <= 25) .AND. (aSeqOE[1][4] <= 25) .AND.;
		 (aSeqOE[1][5] <= 25) .AND. (aSeqOE[1][6] <= 25) .AND. (aSeqOE[1][7] <= 25) .AND. (aSeqOE[1][8] <= 25)
			If ((Val(M->TM9_OE3KHZ)+Val(M->TM9_OE4KHZ)+Val(M->TM9_OE6KHZ))/3) >= (((aSeqOE[1][5]+aSeqOE[1][6]+aSeqOE[1][7])/3)+10)
				M->TM9_OERESU := aResul[4]
				lLeft := .T.
			Elseif (Val(M->TM9_OE3KHZ) >= aSeqOE[1][5]+15) .OR. (Val(M->TM9_OE4KHZ) >= aSeqOE[1][6]+15) .OR.;
				(Val(M->TM9_OE6KHZ) >= aSeqOE[1][7]+15)
			
				M->TM9_OERESU := aResul[4]
				lLeft := .T.
		 	Endif                  		 	
		//SUGESSTIVO DE AGRAVAMENTO
		Elseif (aSeqOE[1][5] > 25) .OR. (aSeqOE[1][6] > 25) .OR. (aSeqOE[1][7] > 25)
			nMaior := VALMAXMIN({aSeqOE[1][5],aSeqOE[1][6],aSeqOE[1][7]}) 
			nMenor := VALMAXMIN({aSeqOE[1][1],aSeqOE[1][2],aSeqOE[1][3],aSeqOE[1][4],aSeqOE[1][8]})
			If nMaior > nMenor
				If ((Val(M->TM9_OE3KHZ)+Val(M->TM9_OE4KHZ)+Val(M->TM9_OE6KHZ))/3) >= (((aSeqOE[1][5]+aSeqOE[1][6]+aSeqOE[1][7])/3)+15) .OR. ;
				   ((Val(M->TM9_OE05KH)+Val(M->TM9_OE1KHZ)+Val(M->TM9_OE2KHZ))/3) >= (((aSeqOE[1][2]+aSeqOE[1][3]+aSeqOE[1][4])/3)+15)
				   
					M->TM9_OERESU := aResul[5]
					lLeft := .T.
				Elseif (Val(M->TM9_OE025K) >= aSeqOE[1][1]+15) .OR. (Val(M->TM9_OE05KH) >= aSeqOE[1][2]+15) .OR.;
						(Val(M->TM9_OE1KHZ) >= aSeqOE[1][3]+15) .OR. (Val(M->TM9_OE2KHZ) >= aSeqOE[1][4]+15) .OR.;
						(Val(M->TM9_OE3KHZ) >= aSeqOE[1][5]+15) .OR. (Val(M->TM9_OE4KHZ) >= aSeqOE[1][6]+15) .OR.;
						(Val(M->TM9_OE6KHZ) >= aSeqOE[1][7]+15) .OR. (Val(M->TM9_OE8KHZ) >= aSeqOE[1][8]+15)
	
					M->TM9_OERESU := aResul[5]
					lLeft := .T.
			 	Endif      
			Endif	
		Endif	
	Endif	
Endif

If !lRight //Orelha Direita - Referencia
	M->TM9_ODRESU := aResul[3]
	
	If (Val(M->TM9_OD025K) <= 25) .AND. (Val(M->TM9_OD05KH) <= 25) .AND. (Val(M->TM9_OD1KHZ) <= 25) .AND.;
		(Val(M->TM9_OD2KHZ) <= 25) .AND. (Val(M->TM9_OD3KHZ) <= 25) .AND. (Val(M->TM9_OD4KHZ) <= 25) .AND.;	
		(Val(M->TM9_OD6KHZ) <= 25) .AND. (Val(M->TM9_OD8KHZ) <= 25)
		
		M->TM9_ODRESU := aResul[1]	
	Elseif (Val(M->TM9_OD3KHZ) > 25) .OR. (Val(M->TM9_OD4KHZ) > 25) .OR. (Val(M->TM9_OD6KHZ) > 25)
		nMaior := VALMAXMIN({Val(M->TM9_OD3KHZ),Val(M->TM9_OD4KHZ),Val(M->TM9_OD6KHZ)}) 
		nMenor := VALMAXMIN({Val(M->TM9_OD025K),Val(M->TM9_OD05KH),Val(M->TM9_OD1KHZ),Val(M->TM9_OD2KHZ),Val(M->TM9_OD8KHZ)})
		If nMaior > nMenor
			M->TM9_ODRESU := aResul[2]
		Endif
    Endif
Endif
If !lLeft //Orelha Esquerda - Referencia
	M->TM9_OERESU := aResul[3]
	
	If (Val(M->TM9_OE025K) <= 25) .AND. (Val(M->TM9_OE05KH) <= 25) .AND. (Val(M->TM9_OE1KHZ) <= 25) .AND.;
		(Val(M->TM9_OE2KHZ) <= 25) .AND. (Val(M->TM9_OE3KHZ) <= 25) .AND. (Val(M->TM9_OE4KHZ) <= 25) .AND.;	
		(Val(M->TM9_OE6KHZ) <= 25) .AND. (Val(M->TM9_OE8KHZ) <= 25)
		
		M->TM9_OERESU := aResul[1]	
	Elseif (Val(M->TM9_OE3KHZ) > 25) .OR. (Val(M->TM9_OE4KHZ) > 25) .OR. (Val(M->TM9_OE6KHZ) > 25)
		nMaior := VALMAXMIN({Val(M->TM9_OE3KHZ),Val(M->TM9_OE4KHZ),Val(M->TM9_OE6KHZ)}) 
		nMenor := VALMAXMIN({Val(M->TM9_OE025K),Val(M->TM9_OE05KH),Val(M->TM9_OE1KHZ),Val(M->TM9_OE2KHZ),Val(M->TM9_OE8KHZ)})
		If nMaior > nMenor
			M->TM9_OERESU := aResul[2]
		Endif
    Endif
Endif

lRefresh := .T.
Return .F.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VALMAXMIN    ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ VERIFICA O MAIOR OU MENOR MUMERO DE UMA ARRAY                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VALMAXMIN(aValores,nOp)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aValores -                                                     ³±±
±±³          ³ nOp -                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nVal                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RESULT120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function VALMAXMIN(aValores,nOp)

Local nVal := 0
Local lFirst := .T.
Local x
Default nOp  := 1   
	
For x := 1 To Len(aValores)
	If lFirst
		nVal := aValores[x]
		lFirst := .F.
	Else                     
		If nOp == 1
			If aValores[x] > nVal
				nVal := aValores[x]
			Endif
		Else 
			If aValores[x] < nVal
				nVal := aValores[x]
			Endif
		Endif	
	Endif
Next x

Return nVal
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NG120AUDIO   ³ Autor ³Denis Hyroshi de Souza ³ Data ³04/11/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os exames de audimetria do funcionario                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NG120AUDIO()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RESULT120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NG120AUDIO()

Local x
lTRUE := .T.
lODS := .F.
lOES := .F. 
                          
dbSelectArea("TM9")    
dbSetOrder(3)  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
Dbgobottom()      
While !BoF() .AND. lTRUE   
  
  If xFilial("TM9") == TM9->TM9_FILIAL .AND. TM9->TM9_NUMFIC == cNUMFIC .and. TM9->TM9_INDVIA == "1"
	
	If TM9->TM9_DTPROG > dDTPROG 	
		dbSkip(-1)
		Loop
	Endif
                       
	If TM9->TM9_ODREFE == "1"
    	dbSelectArea( "TM5" )
    	dbSetOrder( 8 )
    	If dbSeek( xFilial("TM5") + cNUMFIC + DtoS(TM9->TM9_DTPROG) + TM9->TM9_HRPROG + TM9->TM9_EXAME )
	    	If !lODS
   				AADD(aSeqOD,{TM9->TM9_OD025K,TM9->TM9_OD05KH,TM9->TM9_OD1KHZ,TM9->TM9_OD2KHZ,;
							TM9->TM9_OD3KHZ,TM9->TM9_OD4KHZ,TM9->TM9_OD6KHZ,TM9->TM9_OD8KHZ})
		    	lODS := .T.
		    	For x := 1 To Len(aSeqOD[1])
		    		If aSeqOD[1][x] == -1     //Valor vazio
			    		aSeqOD[1][x] := 0
		    		Elseif aSeqOD[1][x] == -2   //Ausente
			    		aSeqOD[1][x] := 115
		    		Endif
				Next x
		    Endif 
    	Endif     		    
    Endif	
    
    If TM9->TM9_OEREFE == "1"        
    	dbSelectArea( "TM5" )
    	dbSetOrder( 8 )
    	If dbSeek( xFilial("TM5") + cNUMFIC + DtoS(TM9->TM9_DTPROG) + TM9->TM9_HRPROG + TM9->TM9_EXAME )
	    	If !lOES                         
   				AADD(aSeqOE,{TM9->TM9_OE025K,TM9->TM9_OE05KH,TM9->TM9_OE1KHZ,TM9->TM9_OE2KHZ,;
							TM9->TM9_OE3KHZ,TM9->TM9_OE4KHZ,TM9->TM9_OE6KHZ,TM9->TM9_OE8KHZ})
		    	lOES := .T.
		    	For x := 1 To Len(aSeqOE[1])
		    		If aSeqOE[1][x] == -1    //Valor vazio
			    		aSeqOE[1][x] := 0
		    		Elseif aSeqOE[1][x] == -2   //Ausente
			    		aSeqOE[1][x] := 115
		    		Endif
				Next x
		    Endif 
    	Endif     		    
    Endif
    
  Endif	            
  
  dbSelectArea("TM9")
  dbSkip(-1)   
  
  If lODS .AND. lOES 	
 	lTRUE := .F.
  Endif

End

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VERNOEQTO    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra o nome do equipamento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VERNOEQTO()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function VERNOEQTO

Local aArea := GetArea()

dbSelectArea("TM7")
dbSetOrder(1)
dbSeek(xFilial("TM7")+M->TM9_EQPTO)
M->TM9_NOEQTO := TM7->TM7_NOEQTO   
M->TM9_DTCALI := TM7->TM7_DTCALI
M->TM9_DTAFER := TM7->TM7_DTAFER   

dbSelectArea( "TM9" )
dbSetOrder( 3 )
If !dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME )  
	M->TM9_DTCALI := TM7->TM7_DTCALI
	M->TM9_DTAFER := TM7->TM7_DTAFER 
Else
	If M->TM9_EQPTO != TM9->TM9_EQPTO
		M->TM9_DTCALI := TM7->TM7_DTCALI
	  	M->TM9_DTAFER := TM7->TM7_DTAFER 
	Else      
	  	M->TM9_DTCALI := TM9->TM9_DTCALI
	  	M->TM9_DTAFER := TM9->TM9_DTAFER 
		If Empty(TM9->TM9_DTCALI) .AND. Empty(TM9->TM9_DTAFER)
	 		M->TM9_DTCALI := TM7->TM7_DTCALI
	      	M->TM9_DTAFER := TM7->TM7_DTAFER 
	    Endif  
	Endif
Endif

RestArea( aArea )

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VERNOUSUA    ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra o nome do Usuario                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VERNOUSUA()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function VERNOUSUA

dbSelectArea("TMK")
dbSetOrder(1)
dbSeek(xFilial("TMK")+M->TM9_USURES)
M->TM9_NOMUSU := TMK->TMK_NOMUSU

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALTDTRES     ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera a data e o tipo de resultado do exame ( TM5 )           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALTDTRES(lAudio,lTemOrig,nPassa)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lAudio -                                                       ³±±
±±³          ³ lTemOrig -                                                     ³±±
±±³          ³ nPassa -                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120/INAGA120/INQUA120/AUDIO120                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function ALTDTRES(lAudio,lTemOrig,nPassa)

Local nResul := If(nPassa == Nil,"1",nPassa)
Local lCpoTM5 := .F.
Local oDlg1,oScr,oCbx, oMenu1
Local aCodRes := {"1-"+"Normal","2-"+"Alterado"," "}//"Normal"##"Alterado"
Local aExaRef := {"1-"+"Sim","2-"+"Nao"," "} //"1-Sim"###"2-Nao"
Local aIndAgr := {"1-"+"Sim","2-"+"Nao"," "} //"1-Sim"###"2-Nao"
Local aOriAgr := {"1-"+"Ocupacional","2-"+"Nao Ocupacional"," "}//"Ocupacional"##"Nao Ocupacional"
Local nSizeCli := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
Local nSizeLoj := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))

Local aCodFat := {"1-"+"Sim","2-"+"Nao","3-"+"Externo"," "}//SIM##NAO##"Externo"
Local lContratoOK := .f.
Local oMenu

Private M->TM5_DTRESU := TM5->TM5_DTRESU
Private M->TM5_CODRES := TM5->TM5_CODRES
Private M->TM5_INDRES := aCodRes[VAL(If(Empty(TM5->TM5_INDRES),nResul,TM5->TM5_INDRES))]
Private asMenu

If asMenu == NIL
     asMenu := NGRIGHTCLICK("MD_120")
EndIf

If lSigaMdtps
	Private M->TM5_VALFAT := TM5->TM5_VALFAT
	Private M->TM5_INDFAT := aCodFat[VAL(If(Empty(TM5->TM5_INDFAT),"2",TM5->TM5_INDFAT))]
	Private M->TM5_DTFAT  := TM5->TM5_DTFAT
	
	lContratoOK := MdtTemTOL(/*Cliente*/,/*Loja*/,TM5->TM5_EXAME,.F.)
	If lContratoOK //Valida se tem contrato
		M->TM5_VALFAT := TOM->TOM_VALOR
	Endif
Endif


dbSelectArea("TM5")
If lAudio
	If TM5->(!eof()) .AND. TM5->(!bof())
		cEXAREF := TM9->TM9_ODREFE
		cINDAGR := If(TM9->TM9_ODRESU == "5","1","2")
		cORIAGR := If(lTemOrig,TM9->TM9_ODORIG," ")
		cRESULT := If(TM9->TM9_ODRESU=="1","1","2")
		If TM9->TM9_OERESU > TM9->TM9_ODRESU
			cEXAREF := TM9->TM9_OEREFE
			cINDAGR := If(TM9->TM9_OERESU == "5","1","2")
			cORIAGR := If(lTemOrig,TM9->TM9_OEORIG," ")
			cRESULT := If(TM9->TM9_OERESU=="1","1","2")
		Endif
	    RecLock("TM5",.F.)
		TM5->TM5_EXAREF := cEXAREF
		TM5->TM5_INDAGR := cINDAGR
		TM5->TM5_ORIAGR := cORIAGR
		TM5->TM5_INDRES := aCodRes[VAL(cRESULT)]
	    MSUNLOCK("TM5")
	    M->TM5_INDRES := aCodRes[VAL(cRESULT)]
	 Endif
Else
	lCpoTM5 := .T.
	M->TM5_EXAREF := aExaRef[VAL(If(Empty(TM5->TM5_EXAREF),"2",TM5->TM5_EXAREF))]
	M->TM5_INDAGR := aIndAgr[VAL(If(Empty(TM5->TM5_INDAGR),"3",TM5->TM5_INDAGR))]
	M->TM5_ORIAGR := aOriAgr[VAL(If(Empty(TM5->TM5_ORIAGR),"3",TM5->TM5_ORIAGR))]
Endif

opcao := 0

DEFINE MSDIALOG oDlg1 TITLE OemToAnsi(STR0125) from 10,15 To 27,70 of oMainwnd//"Informações do Resultado Exame"

	@ 5,5 SCROLLBOX oScr SIZE 106,205 VERTICAL OF oDlg1 BORDER 
	
	@ 1.0,2  SAY OemToAnsi(STR0126) OF oScr//"Dt. Resultado Exame ?"
	@ 1.0,13 MSGET M->TM5_DTRESU PICTURE "99/99/9999" VALID NaoVazio(M->TM5_DTRESU) WHEN .T. SIZE 45,08 OF oScr HasButton
	  
	@ 2.1,2  SAY OemToAnsi("Codigo Resultado ?") OF oScr//"Codigo Resultado ?"
	@ 2.1,13 MSGET M->TM5_CODRES PICTURE "@!" VALID (If(Empty(M->TM5_CODRES),.T.,ExistCpo("TMU",M->TM5_CODRES))) F3 "TMU" WHEN .T. SIZE 40,08 OF oScr HasButton
	
	@ 3.2,2  SAY OemToAnsi(STR0128) OF oScr//"Indicador Resultado ?"
	@ 3.2,13 COMBOBOX oCbx VAR M->TM5_INDRES VALID NG120VLEX(lCpoTM5) ITEMS aCodRes SIZE 80,40 OF oScr

	If lSigaMdtps

		If lCpoTM5
			@ 4.3,2  SAY OemToAnsi("Exame Referencial ?") OF oScr//"Exame Referencial ?"
			@ 4.3,13 COMBOBOX oCbx VAR M->TM5_EXAREF VALID NG120VLEX() ITEMS aExaRef SIZE 80,40 OF oScr
	
			@ 5.4,2  SAY OemToAnsi(STR0130) OF oScr//"Agravamento ?"
			@ 5.4,13 COMBOBOX oCbx VAR M->TM5_INDAGR VALID NG120VLAG() ITEMS aIndAgr When NG120WNAG() SIZE 80,40 OF oScr
			            
			@ 6.5,2  SAY OemToAnsi(STR0131) OF oScr//"Origem Agravamento ?"
			@ 6.5,13 COMBOBOX oCbx VAR M->TM5_ORIAGR ITEMS aOriAgr When (Substr(M->TM5_INDAGR,1,1)=="1") SIZE 80,40 OF oScr

			@ 7.6,2  SAY OemToAnsi(STR0132) OF oScr//"Valor Exame ?"
			@ 7.6,13 MSGET M->TM5_VALFAT PICTURE "@E 999,999,999.99" VALID Positivo(M->TM5_VALFAT) WHEN !lContratoOK SIZE 55,08 OF oScr
			
			@ 8.6,2  SAY OemToAnsi("Indicador Faturamento ?") OF oScr//"Indicador Faturamento ?"
	   		@ 8.6,13 COMBOBOX oCbx VAR M->TM5_INDFAT ITEMS aCodFat SIZE 80,40 OF oScr
	   		
	   		@ 9.7,2  SAY OemToAnsi("Data Faturamento ?") OF oScr//"Data Faturamento ?"
			@ 9.7,13 MSGET M->TM5_DTFAT PICTURE "99/99/9999" WHEN .t. SIZE 45,08 OF oScr HasButton
			
			
			DEFINE SBUTTON FROM 112,128 TYPE 1 ENABLE OF oDlg1 ACTION EVAL({|| opcao := 1,oDlg1:End()})
			DEFINE SBUTTON FROM 112,158 TYPE 2 ENABLE OF oDlg1 ACTION oDlg1:END()
		Else
			@ 4.3,2  SAY OemToAnsi(STR0132) OF oScr//"Valor Exame ?"
			@ 4.3,13 MSGET M->TM5_VALFAT PICTURE "@E 999,999,999.99" VALID Positivo(M->TM5_VALFAT) WHEN !lContratoOK SIZE 55,08 OF oScr
		
			@ 5.4,2  SAY OemToAnsi("Indicador Faturamento ?") OF oScr//"Indicador Faturamento ?"
	   		@ 5.4,13 COMBOBOX oCbx VAR M->TM5_INDFAT ITEMS aCodFat SIZE 80,40 OF oScr
	   		
	   		@ 6.6,2  SAY OemToAnsi("Data Faturamento ?") OF oScr//"Data Faturamento ?"
			@ 6.6,13 MSGET M->TM5_DTFAT PICTURE "99/99/9999" WHEN .t. SIZE 45,08 OF oScr HasButton
		
			DEFINE SBUTTON FROM 110,128 TYPE 1 ENABLE OF oDlg1 ACTION EVAL({|| opcao := 1,oDlg1:End()})
			DEFINE SBUTTON FROM 110,158 TYPE 2 ENABLE OF oDlg1 ACTION oDlg1:END()		
		Endif

	Else
	
		If lCpoTM5
			@ 4.3,2  SAY OemToAnsi(STR0129) OF oScr//"Exame Referencial ?"
			@ 4.3,13 COMBOBOX oCbx VAR M->TM5_EXAREF VALID NG120VLEX() ITEMS aExaRef SIZE 80,40 OF oScr
	
			@ 5.4,2  SAY OemToAnsi(STR0130) OF oScr//"Agravamento ?"
			@ 5.4,13 COMBOBOX oCbx VAR M->TM5_INDAGR VALID NG120VLAG() ITEMS aIndAgr When NG120WNAG() SIZE 80,40 OF oScr
			            
			@ 6.5,2  SAY OemToAnsi(STR0131) OF oScr//"Origem Agravamento ?"
			@ 6.5,13 COMBOBOX oCbx VAR M->TM5_ORIAGR ITEMS aOriAgr When (Substr(M->TM5_INDAGR,1,1)=="1") SIZE 80,40 OF oScr
		Endif
		
		DEFINE SBUTTON FROM 115,132 TYPE 1 ENABLE OF oDlg1 ACTION EVAL({|| opcao := 1,oDlg1:End()})
		DEFINE SBUTTON FROM 115,162 TYPE 2 ENABLE OF oDlg1 ACTION oDlg1:END()		
	
	Endif
		
    NgPopUp(asMenu,@oMenu1)                                 
	oDlg1:bRClicked:= { |o,x,y| oMenu1:Activate(x,y,oDlg1)} 
ACTIVATE MSDIALOG oDlg1 CENTERED

If opcao == 1 //pergunte("MDT120",.T.)
    RestArea(aAreaTM5)
    RecLock("TM5",.F.)
    TM5->TM5_DTRESU := M->TM5_DTRESU
    TM5->TM5_CODRES := M->TM5_CODRES
    TM5->TM5_INDRES := M->TM5_INDRES
	If lCpoTM5
		TM5->TM5_EXAREF := M->TM5_EXAREF
		TM5->TM5_INDAGR := M->TM5_INDAGR
		TM5->TM5_ORIAGR := M->TM5_ORIAGR
	Endif
	If lSigaMdtps
		TM5->TM5_VALFAT := M->TM5_VALFAT
		TM5->TM5_INDFAT := M->TM5_INDFAT
	    TM5->TM5_DTFAT  := M->TM5_DTFAT
		If Empty(TM5->TM5_DTINCL) .or. Empty(TM5->TM5_HRINCL)
			TM5->TM5_DTINCL := dDatabase
			TM5->TM5_HRINCL := Time()
			TM5->TM5_USUDIG := cUserName
		Endif
	Endif			
    MSUNLOCK("TM5")
Endif

If lAudio
	IF msgYESNO(STR0104)
		MDTREXA()
	ENDIF
Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChkDecib     ³ Autor ³ Denis H. de Souza     ³ Data ³18/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor relacionado com a posicao da indice da vetor   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChkDecib(nOdecib)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOdecib -                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .F.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function ChkDecib(nOdecib)

Local nMaxOssea := 70
Local nParam := 0

If Substr(M->TM9_INDVIA,1,1) == "2"
	
	If Empty(nOdecib)
		return .T.
	Endif
	If (nPos1 := AT("--",nOdecib)) > 0
		return .F.
	Endif
	If (nPos1 := AT("-",nOdecib)) > 0 .AND. (nPos2 := RAT("-",nOdecib)) > 0
		If nPos1 != nPos2
			return .F.
		Endif
	Endif
	If (nPos1 := AT("-",nOdecib)) > 0
		If Substr(Alltrim(nOdecib),1,1) != "-"
			return .F.
		Endif
		If !LetterOrNum(Substr(nOdecib,1,1)) .AND. !LetterOrNum(Substr(nOdecib,2,1)) .AND. ;
			!LetterOrNum(Substr(nOdecib,3,1))
			return .F.
		Endif
	Endif
		
	If Val(nOdecib) >= -10 .AND. Val(nOdecib) <= 130 .AND. ((Val(nOdecib) % 5) = 0)
		nParam := GETMV("MV_MDTOSSE")
		If nParam > 0
			nMaxOssea := nParam
		Endif   		
		If Val(nOdecib) > nMaxOssea
			msginfo(STR0103 + AllTrim(STR(nMaxOssea)) + ".")  //"O valor máximo para a via óssea é "
			Return .F.
		Endif	
        return .T.
	Else
	    msginfo(STR0042+chr(13)+chr(13)+"-10, -5, 0, 5, 10, 15, 20, 25, 30,"+chr(13); //"Valores Aceitos:"
	                                          +"35, 40, 45, 50, 55, 60, 65, 70, 75,"+chr(13);
	                                          +"80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130.","Valor Nao Aceito") //"Valor Nao Aceito"
	Endif 	

Else	

	If Empty(nOdecib)
		return .T.
	Endif
	If (nPos1 := AT("--",nOdecib)) > 0
		return .F.
	Endif
	If (nPos1 := AT("-",nOdecib)) > 0 .AND. (nPos2 := RAT("-",nOdecib)) > 0
		If nPos1 != nPos2
			return .F.
		Endif
	Endif
	If (nPos1 := AT("-",nOdecib)) > 0
		If Substr(Alltrim(nOdecib),1,1) != "-"
			return .F.
		Endif
		If !LetterOrNum(Substr(nOdecib,1,1)) .AND. !LetterOrNum(Substr(nOdecib,2,1)) .AND. ;
			!LetterOrNum(Substr(nOdecib,3,1))
			return .F.
		Endif
	Endif
	If Val(nOdecib) >= -10 .AND. Val(nOdecib) <= 130 .AND. ((Val(nOdecib) % 5) = 0)
	       return .T.
	Else
	       msginfo(STR0042+chr(13)+chr(13)+"-10, -5, 0, 5, 10, 15, 20, 25, 30,"+chr(13); //"Valores Aceitos:"
	                                                   +"35, 40, 45, 50, 55, 60, 65, 70, 75,"+chr(13);
	                                                   +"80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130.","Valor Nao Aceito") //"Valor Nao Aceito"
	Endif 

Endif
 
return .F.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGALTSX1     ³ Autor ³ Elisangela Costa      ³ Data ³24/09/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica e Altera os parametros do SX1                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NGALTSX1(dDTRESU,cCODRES,cINDRES)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDTRESU                                                        ³±±
±±³          ³ cCODRES                                                        ³±±
±±³          ³ cINDRES                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAMDT                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/   
Static Function NGALTSX1(dDTRESU,cCODRES,cINDRES)
       
dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek("MDT12001")
	RecLock("SX1",.F.)
	SX1->X1_CNT01 := DTOC(dDTRESU)
	MSUNLOCK("SX1")
Endif
If dbSeek("MDT12002")
	RecLock("SX1",.F.)
	SX1->X1_PRESEL  := If(cINDRES!="2",2,1)
	SX1->X1_CNT01   := If(cINDRES!="2","2","1")
	MSUNLOCK("SX1")
Endif
If dbSeek("MDT12003")
	RecLock("SX1",.F.)
	SX1->X1_CNT01  := cCODRES 
	MSUNLOCK("SX1")
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ StrA120      ³ Autor ³Denis Hyroshi de Souza ³ Data ³02/07/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Inteiro p/ String com validacoes                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ StrA120(nDecibes)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nDecibes -                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cDecibes                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/   
Static Function StrA120(nDecibes)

Local cDecibes := Space(3)
Local cAux     := Space(3)

If nDecibes == -2
	cDecibes := "A  "
Elseif nDecibes != -1 .and. nDecibes != -3
	cAux := Alltrim(Str(nDecibes,3))
	If Len(cAux) == 3
		cDecibes := cAux
	Elseif Len(cAux) < 3
		cDecibes := cAux+Space(3-Len(cAux))
	Else
		cDecibes := Substr(cAux,1,3)
	Endif
Endif

Return cDecibes
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NG120WNAG    ³ Autor ³Denis Hyroshi de Souza ³ Data ³17/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que verifica se o campo TM5_INDAGR devera ser usado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NG120WNAG()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ If(M->TM5_INDRES != "2" .OR. M->TM5_EXAREF != "2",.F.,.T.)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALTDTRES                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NG120WNAG()

Return If(M->TM5_INDRES != "2" .OR. M->TM5_EXAREF != "2",.F.,.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NG120VLEX    ³ Autor ³Denis Hyroshi de Souza ³ Data ³17/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que valida o campo TM5_EXAREF                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NG120VLEX(lCpoTM5)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lCpoTM5                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALTDTRES                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NG120VLEX(lCpoTM5)

If !lCpoTM5 .AND. lCpoTM5 != nil
	Return .T.
Endif
If M->TM5_INDRES != "2" .OR. M->TM5_EXAREF != "2"
	M->TM5_INDAGR := " "
	M->TM5_ORIAGR := " "
Endif
lRefresh := .T.

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NG120VLAG    ³ Autor ³Denis Hyroshi de Souza ³ Data ³17/12/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que valida o campo TM5_INDAGR                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ NG120VLAG()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALTDTRES                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function NG120VLAG()

If M->TM5_INDAGR != "1"
	M->TM5_ORIAGR := " "
Endif
lRefresh := .T.

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT120AG     ³ Autor ³Andre E. Perez Alvarez ³ Data ³14/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que valida o campo TN4_AGENTE                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT120AG()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function MDT120AG()

Return (; 
  EXISTCPO( "TMB", M->TN4_AGENTE + M->TN4_EXAME ) .AND.; 
  EXISTCHAV( "TN4",M->TN4_NUMFIC+DTOS(M->TN4_DTPROG)+M->TN4_HRPROG+M->TN4_EXAME+M->TN4_AGENTE );
		)                   
		
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT120PK     ³ Autor ³Andre E. Perez Alvarez ³ Data ³14/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que valida o campo TM5_HRPROG                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT120PK()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function MDT120PK()

Local lRet := .T.

If !ExistChav( "TM5", M->TM5_NUMFIC + DTOS(M->TM5_DTPROG) + M->TM5_HRPROG + M->TM5_EXAME, 8 )
	lRet := .F.
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Rafael Diogo Richter  ³ Data ³11/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaSGA                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

//Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Local aRotina
						 
	aRotina :=  { { "Pesquisar", "AxPesqui", 0, 1},;  //"Pesquisar"
	              { "Visualizar", "NGCAD01" , 0, 2},;  //"Visualizar"
	              { "Exames", "U_EXAME120()", 0, 4},;  //"Exames"
	              { "Legenda", "GpLegend",  0,  6, 0, .F.} } 	//"Legenda" 

Return aRotina



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³NG120VIAOT³ Autor ³Denis Hyroshi de Souza ³ Data ³ 26/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Busca informacoes do exame realizado em outra via          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function NG120VIAOT(cViaCond)
Local x
Local aAreaXXX := GetArea()
Local aAreaEXA := TM9->(GetArea())
Local aAreaTM9 := {}

dbSelectArea("TM9")
dbSetOrder(1)
dbSeek( xFilial("TM9") + cNUMFIC  )
While !eof() .and. xFilial("TM9") == TM9->TM9_FILIAL .and. TM9->TM9_NUMFIC == cNUMFIC

	If TM9->TM9_INDVIA == cViaCond
		dbSelectArea("TM5")
		dbSetOrder(8)
		If dbSeek( xFilial("TM5") + TM9->TM9_NUMFIC + DtoS(TM9->TM9_DTPROG) + TM9->TM9_HRPROG + TM9->TM9_EXAME )
			If TM9->TM9_DTPROG == dDTPROG
				aAreaTM9 := TM9->(GetArea())
				Exit
			ElseIf TM9->TM9_DTPROG >= dDTPROG-30 .and. TM9->TM9_DTPROG <= dDTPROG+30
				aAreaTM9 := TM9->(GetArea())
			Endif
		Endif
	Endif

	dbSelectArea("TM9")
	dbSkip()
End

If Len(aAreaTM9) > 0
	RestArea(aAreaTM9)
	If !Eof()
		aViaOD := {TM9->TM9_OD025K,TM9->TM9_OD05KH,TM9->TM9_OD1KHZ,TM9->TM9_OD2KHZ,;
					TM9->TM9_OD3KHZ,TM9->TM9_OD4KHZ,TM9->TM9_OD6KHZ,TM9->TM9_OD8KHZ}
		For x := 1 To Len(aViaOD)
			If aViaOD[x] == -1
				aViaOD[x] := 0
			Endif
		Next x
		aViaOE := {TM9->TM9_OE025K,TM9->TM9_OE05KH,TM9->TM9_OE1KHZ,TM9->TM9_OE2KHZ,;
					TM9->TM9_OE3KHZ,TM9->TM9_OE4KHZ,TM9->TM9_OE6KHZ,TM9->TM9_OE8KHZ}
		For x := 1 To Len(aViaOE)
			If aViaOE[x] == -1
				aViaOE[x] := 0
			Endif
		Next x
	Endif
Endif

RestArea(aAreaEXA)
RestArea(aAreaXXX)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³  TemGAP  ³ Autor ³Denis Hyroshi de Souza ³ Data ³ 26/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Busca informacoes do exame realizado em outra via          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function TemGAP( nValor01 , nValor02 , nDiff )
Local lRet := .f.

If nValor01 > nValor02
	If (nValor01 - nValor02) > nDiff
		lRet := .t.
	Endif
ElseIf nValor01 < nValor02
	If (nValor02 - nValor01) > nDiff
		lRet := .t.
	Endif
Endif

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ _MDT120AUDIO ³ Autor ³ André E. Perez Álvarez³ Data ³03/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizar,Incluir,Alterar exames audiometria                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ _MDT120AUDIO(cAlias,nReg,nOpcx)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function _MDT120AUDIO(cAlias,nReg,nOpcx) 

Local nX
Local lPCA := .F.	//Denota se a pergunta "Deseja ir à tela de Programa de Saúde?" sera' feita

Local nLi
Local nLi2
Local nCol
Local nCol2
Local nCol3
Local nCol4
Local nBase := 135

Local aPages := {}, aTitles := {}, aVar := {}
Local nControl := 0
Local oFont 
Local oMemo, oMenu
Local lAerea := .F.
Local lResul := .F.
Local cUsdNor := ""
Local oDlg
Local oPanelF1, oPanelF2
Local oPanelF3, oPanelF4

Private aButtons := {}
Aadd(aButtons,{"HISTORIC" ,{||RESANT120()},STR0105,STR0106})//"Resultados Anteriores", "Resultados"
Private cFilTM9 := xFilial("TM9")
Private cFilTMK := xFilial("TMK")
Private cFilTM7 := xfilial("TM7")

Private oCbx,oCalcResult

//"1-Requer Interpretação"//"Normal"//"Surdez Leve"//"Surdez Moderada"//"Surdez Severa"//"Surdez Profunda"//"Surdez total"
//aClinico := {"1-"+STR0070,"2-"+STR0047,"3-"+STR0055,"4-"+STR0056,"5-"+STR0057,"6-"+STR0058,"7-"+STR0071} 
//msgalert("aqui")

aClinico := {"1-Limiares por Via Area Normais","2-Limiares por Via Areas Exceto 6 e 8 KHZ","3-Limiares por Via Areas Exceto 6 KHZ","4-Limiares por Via Areas Exceto 8 KHZ","5-Perda Auditiva Conditiva","6-Perda Auditiva Mista","7-Perda Auditiva Neurosensorial Leve","8-Perda Auditiva Neurosensorial Moderada","9-Perda Auditiva Neurosensorial Severa","10-Perda Auditiva Neurosensorial Profunda","11-Perda Auditiva Neurosensorial Leve a Moderada","12-Perda Auditiva Neurosensorial Leve a Severa","13-Perda Auditiva Neurosensorial Leve a Profunda","14-Perda Auditiva Neurosensorial Moderada Severa","15-Perda Auditiva Neurosensorial Moderada Profunda","16-Perda Auditiva Neurosensorial Severa Profunda","18-Anacusia"}

//"1-Requer Interpretação"//"Normal"//"3-Redução em Grau Mínimo"//"4-Redução em Grau Médio"//"5-Redução em Grau Máximo"//"6-Perda de Audição"
aINSS := {"1-Requer Interpretação","2-Normal","3-Redução em Grau Mínimo","4-Redução em Grau Médio","5-Redução em Grau Máximo","6-Perda de Audição"}
aResul := {"1-Requer Interpretação","2-Limiares Aceitáveis","3-Sugestivo do PAIR","4-Não Sugestivo do PAIR","5-Sugestivo de Desencadeamento","6-Sugestivo de Agravamento","7-Perda de audição"}

aOrAnormal := MDTCbox("TM9_ODORIG"," ",1) //Carrega opcoes do combo TM9_ODORIG

aRefer := {"1-Sim","2-Nao"} 

aCodRes := {"1-Normal","2-Alterado"} //{"1-Normal","2-Alterado"," "}


For nX := 6 to Len(aResul)
	aResul[nX] := Substr(aResul[nX],1,1)+"-"+Substr(aResul[nX],3)
Next nX

Private aSeqOE := {}
Private aSeqOD := {}

aDcibs := {"-10-"+"Decibeis","-05-"+"Decibeis","0-"+"Decibeis","05-"+"Decibeis","10-"+"Decibeis","15-"+"Decibeis","20-"+"Decibeis","25-"+"Decibeis",;
           "30-"+"Decibeis","35-"+"Decibeis","40-"+"Decibeis","45-"+"Decibeis","50-"+"Decibeis",;
           "55-"+"Decibeis","60-"+"Decibeis","65-"+"Decibeis","70-"+"Decibeis","75-"+"Decibeis",;
           "80-"+"Decibeis","85-"+"Decibeis","90-"+"Decibeis","95-"+"Decibeis","100-"+"Decibeis",;
           "105-"+"Decibeis","110-"+"Decibeis","115-"+"Decibeis","120-"+"Decibeis","125-"+"Decibeis","130-"+"Decibeis"} //"Decibeis"

aDICBS := {-10,-5,0,5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,;
          80,85,90,95,100,105,110,115,120,125,130}
          
//--<><><><><><>-- Verifica se o campo 0,25 é usado

Private l025od := .T.
Private l025oe := .T.

DBSELECTAREA("SX3")
DBSETORDER(2)

dbSeek("TNC_HRACID")
cUsdNor := SX3->X3_USADO

dbSeek("TM9_OD025K")
l025od := (SX3->X3_USADO == cUsdNor)
dbSeek("TM9_OE025K")
l025oe := (SX3->X3_USADO == cUsdNor)

//--<><><><><><>--

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Outras Informações    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(TM5->TM5_DTRESU)
	M->TM5_DTRESU := dDataBase 
Else
	M->TM5_DTRESU := TM5->TM5_DTRESU 
Endif
M->TM5_CODRES := TM5->TM5_CODRES
If Empty(TM5->TM5_INDRES)
	M->TM5_INDRES := aCodRes[1]
Else
	M->TM5_INDRES := aCodRes[Val(TM5->TM5_INDRES)]
Endif
M->TM5_RESULT := Space(20)
NOCODIGO() //M->TM5_RESULT
If Empty(TM5->TM5_DESRES)
	M->TM5_DESRES := Space(80)
Else
	M->TM5_DESRES := TM5->TM5_DESRES
Endif
M->TM5_OBSERV := Space(80)
If !Empty(TM5->TM5_OBSERV)
	M->TM5_OBSERV := TM5->TM5_OBSERV
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para armazenar o Resultado da Via Aerea³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->TM9_EQPTO  := SPACE(LEN(TM9->TM9_EQPTO))
M->TM9_NOEQTO := SPACE(30)
M->TM9_ODMEAT := SPACE(LEN(TM9->TM9_ODMEAT))
M->TM9_OEMEAT := SPACE(LEN(TM9->TM9_OEMEAT))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos UPDMDT87                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lUpdMdt87 := NGCADICBASE("TM9_ODLMIN","A","TM9",.F.)
Private lUpdLimMk := fLimMask()
M->TM9_ODLMIN := Space(3)
M->TM9_ODLMAX := Space(3)
M->TM9_OELMIN := Space(3)
M->TM9_OELMAX := Space(3)
M2_ODLMIN     := Space(3)
M2_ODLMAX     := Space(3)
M2_OELMIN     := Space(3)
M2_OELMAX     := Space(3)
M->TM9_ODMSRT := 0
M->TM9_ODSDT  := 0
M->TM9_ODMIRF := 0
M->TM9_OEMSRT := 0
M->TM9_OESDT  := 0
M->TM9_OEMIRF := 0

//Limiares
M->TM9_OD025K := SPACE(3)
M->TM9_OD05KH := SPACE(3)
M->TM9_OD1KHZ := SPACE(3)
M->TM9_OD2KHZ := SPACE(3)
M->TM9_OD3KHZ := SPACE(3)
M->TM9_OD4KHZ := SPACE(3)
M->TM9_OD6KHZ := SPACE(3)
M->TM9_OD8KHZ := SPACE(3)
//Mascaramento
M->TM9_ODMA25 := SPACE(3)
M->TM9_ODMA50 := SPACE(3)
M->TM9_ODMA10 := SPACE(3)
M->TM9_ODMA20 := SPACE(3)
M->TM9_ODMA30 := SPACE(3)
M->TM9_ODMA40 := SPACE(3)
M->TM9_ODMA60 := SPACE(3)
M->TM9_ODMA80 := SPACE(3)

//Limiares
M->TM9_OE05KH := SPACE(3)
M->TM9_OE025K := SPACE(3)
M->TM9_OE1KHZ := SPACE(3)
M->TM9_OE2KHZ := SPACE(3)
M->TM9_OE3KHZ := SPACE(3)
M->TM9_OE4KHZ := SPACE(3)
M->TM9_OE6KHZ := SPACE(3)
M->TM9_OE8KHZ := SPACE(3)
//Mascaramento
M->TM9_OEMA25 := SPACE(3)
M->TM9_OEMA50 := SPACE(3)
M->TM9_OEMA10 := SPACE(3)
M->TM9_OEMA20 := SPACE(3)
M->TM9_OEMA30 := SPACE(3)
M->TM9_OEMA40 := SPACE(3)
M->TM9_OEMA60 := SPACE(3)
M->TM9_OEMA80 := SPACE(3)

M->TM9_REPOUS := 0
M->TM9_USURES := If(!MDTWHNSBI(),MDTUSRLOG(1),Space(12))
M->TM9_NOMUSU := Space(20)
M->TM9_ODRECF := 0
M->TM9_ODREMO := 0
M->TM9_ODREDI := 0
M->TM9_OERECF := 0
M->TM9_OEREMO := 0
M->TM9_OEREDI := 0
M->TM9_DTCALI := cTod("  /  /    ")
M->TM9_DTAFER := cTod("  /  /    ")
M->TM9_ODORIG := aOrAnormal[1]
M->TM9_OEORIG := aOrAnormal[1]

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("TM9_ODORIG")
If AllTrim(SX3->X3_RELACAO) == "1" .or. AllTrim(SX3->X3_RELACAO) == "2" .or.;
	AllTrim(SX3->X3_RELACAO) == "3"
	M->TM9_ODORIG := aOrAnormal[ Val(AllTrim(SX3->X3_RELACAO)) ]
Endif
dbSeek("TM9_OEORIG")
If AllTrim(SX3->X3_RELACAO) == "1" .or. AllTrim(SX3->X3_RELACAO) == "2"
	M->TM9_OEORIG := aOrAnormal[ Val(AllTrim(SX3->X3_RELACAO)) ]
Endif

//Metodos
M->TM9_ODCLIN := aClinico[1]
M->TM9_OECLIN := aClinico[1]

M->TM9_ODINSS := aINSS[1]
M->TM9_OEINSS := aINSS[1]
//Metodos - Portaria 19
M->TM9_ODREFE := aRefer[2]
M->TM9_OEREFE := aRefer[2]
M->TM9_ODRESU := aResul[1]
M->TM9_OERESU := aResul[1]

//Medias
M->TM9_ODMED5 := Space(6)
M->TM9_ODMED3 := Space(6)
M->TM9_OEMED5 := Space(6)
M->TM9_OEMED3 := Space(6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o Resultado da Via Aerea ja existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TM9" )
dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
If dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )	  //Via Aerea
	
	lAerea := .T.
	
	//----- Outras Informacoes -----------//
	//Meatoscopia
	M->TM9_ODMEAT := TM9->TM9_ODMEAT
	M->TM9_OEMEAT := TM9->TM9_OEMEAT
	//Logoaudiometria
	M->TM9_ODRECF := TM9->TM9_ODRECF
	M->TM9_ODREMO := TM9->TM9_ODREMO
	M->TM9_ODREDI := TM9->TM9_ODREDI
	M->TM9_OERECF := TM9->TM9_OERECF
	M->TM9_OEREMO := TM9->TM9_OEREMO
	M->TM9_OEREDI := TM9->TM9_OEREDI		
	If lUpdMdt87
		M->TM9_ODLMIN := TM9->TM9_ODLMIN
		M->TM9_ODLMAX := TM9->TM9_ODLMAX
		M->TM9_OELMIN := TM9->TM9_OELMIN
		M->TM9_OELMAX := TM9->TM9_OELMAX
		M->TM9_ODMSRT := TM9->TM9_ODMSRT
		M->TM9_ODSDT  := TM9->TM9_ODSDT
		M->TM9_ODMIRF := TM9->TM9_ODMIRF
		M->TM9_OEMSRT := TM9->TM9_OEMSRT
		M->TM9_OESDT  := TM9->TM9_OESDT
		M->TM9_OEMIRF := TM9->TM9_OEMIRF
	Endif
	//Hrs Repouso
	M->TM9_REPOUS := TM9->TM9_REPOUS	
	//Equipamento
	M->TM9_EQPTO  := TM9->TM9_EQPTO
	M->TM9_DTAFER := TM9->TM9_DTAFER
	M->TM9_DTCALI := TM9->TM9_DTCALI	
	M->TM9_USURES := TM9->TM9_USURES	
	//----------------------------------//    

	//Limiares
	M->TM9_OD025K := StrA120(TM9->TM9_OD025K)
	M->TM9_OD05KH := StrA120(TM9->TM9_OD05KH)
	M->TM9_OD1KHZ := StrA120(TM9->TM9_OD1KHZ)
	M->TM9_OD2KHZ := StrA120(TM9->TM9_OD2KHZ)
	M->TM9_OD3KHZ := StrA120(TM9->TM9_OD3KHZ)
	M->TM9_OD4KHZ := StrA120(TM9->TM9_OD4KHZ)
	M->TM9_OD6KHZ := StrA120(TM9->TM9_OD6KHZ)
	M->TM9_OD8KHZ := StrA120(TM9->TM9_OD8KHZ)
	//Mascaramento
	M->TM9_ODMA25 := StrA120(TM9->TM9_ODMA25)
	M->TM9_ODMA50 := StrA120(TM9->TM9_ODMA50)
	M->TM9_ODMA10 := StrA120(TM9->TM9_ODMA10)
	M->TM9_ODMA20 := StrA120(TM9->TM9_ODMA20)
	M->TM9_ODMA30 := StrA120(TM9->TM9_ODMA30)
	M->TM9_ODMA40 := StrA120(TM9->TM9_ODMA40)
	M->TM9_ODMA60 := StrA120(TM9->TM9_ODMA60)
	M->TM9_ODMA80 := StrA120(TM9->TM9_ODMA80)

	//Limiares
	M->TM9_OE025K := StrA120(TM9->TM9_OE025K)
	M->TM9_OE05KH := StrA120(TM9->TM9_OE05KH)
	M->TM9_OE1KHZ := StrA120(TM9->TM9_OE1KHZ)
	M->TM9_OE2KHZ := StrA120(TM9->TM9_OE2KHZ)
	M->TM9_OE3KHZ := StrA120(TM9->TM9_OE3KHZ)
	M->TM9_OE4KHZ := StrA120(TM9->TM9_OE4KHZ)
	M->TM9_OE6KHZ := StrA120(TM9->TM9_OE6KHZ)
	M->TM9_OE8KHZ := StrA120(TM9->TM9_OE8KHZ)
	//Mascaramento
	M->TM9_OEMA25 := StrA120(TM9->TM9_OEMA25)
	M->TM9_OEMA50 := StrA120(TM9->TM9_OEMA50)
	M->TM9_OEMA10 := StrA120(TM9->TM9_OEMA10)
	M->TM9_OEMA20 := StrA120(TM9->TM9_OEMA20)
	M->TM9_OEMA30 := StrA120(TM9->TM9_OEMA30)
	M->TM9_OEMA40 := StrA120(TM9->TM9_OEMA40)
	M->TM9_OEMA60 := StrA120(TM9->TM9_OEMA60)
	M->TM9_OEMA80 := StrA120(TM9->TM9_OEMA80)

	//Medias	
	If TM9->TM9_ODMED5 != 999.99   
		M->TM9_ODMED5 := STRMED120(TM9->TM9_ODMED5)
	Endif
	If TM9->TM9_ODMED3 != 999.99
		M->TM9_ODMED3 := STRMED120(TM9->TM9_ODMED3)
	Endif
	If TM9->TM9_OEMED5 != 999.99 
		M->TM9_OEMED5 := STRMED120(TM9->TM9_OEMED5)
	Endif
	If TM9->TM9_OEMED3 != 999.99
		M->TM9_OEMED3 := STRMED120(TM9->TM9_OEMED3)
	Endif  
	
	//Resultados
	If !Empty(TM9->TM9_ODCLIN)                                                 
		M->TM9_ODCLIN := aClinico[VAL(TM9->TM9_ODCLIN)]			 
	Endif
	If !Empty(TM9->TM9_OECLIN)
		M->TM9_OECLIN := aClinico[VAL(TM9->TM9_OECLIN)]
	Endif

	If !Empty(TM9->TM9_ODINSS)
		M->TM9_ODINSS := aINSS[VAL(TM9->TM9_ODINSS)]
	Endif
	If !Empty(TM9->TM9_OEINSS)
		M->TM9_OEINSS := aINSS[VAL(TM9->TM9_OEINSS)]		 	 			  			  			 
	Endif             

	//Portaria 19
	M->TM9_ODREFE := aRefer[VAL(TM9->TM9_ODREFE)]
	M->TM9_OEREFE := aRefer[VAL(TM9->TM9_OEREFE)]
	M->TM9_ODRESU := aResul[VAL(TM9->TM9_ODRESU)]
	M->TM9_OERESU := aResul[VAL(TM9->TM9_OERESU)]

	//Origem Anormalidade
	cIndArray := If(Empty(TM9->TM9_ODORIG),"1",TM9->TM9_ODORIG)
	M->TM9_ODORIG := aOrAnormal[VAL(cIndArray)]
	cIndArray := If(Empty(TM9->TM9_OEORIG),"1",TM9->TM9_OEORIG)
	M->TM9_OEORIG := aOrAnormal[VAL(cIndArray)]
				
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para armazenar o Resultado da Via Ossea³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Limiares
M2_OD05KH := SPACE(3)
M2_OD1KHZ := SPACE(3)
M2_OD2KHZ := SPACE(3)
M2_OD3KHZ := SPACE(3)
M2_OD4KHZ := SPACE(3)
//Mascaramento
M2_ODMA50 := SPACE(3)
M2_ODMA10 := SPACE(3)
M2_ODMA20 := SPACE(3)
M2_ODMA30 := SPACE(3)
M2_ODMA40 := SPACE(3)
//Limiares
M2_OE05KH := SPACE(3)
M2_OE1KHZ := SPACE(3)
M2_OE2KHZ := SPACE(3)
M2_OE3KHZ := SPACE(3)
M2_OE4KHZ := SPACE(3)
//Mascaramento
M2_OEMA50 := SPACE(3)
M2_OEMA10 := SPACE(3)
M2_OEMA20 := SPACE(3)
M2_OEMA30 := SPACE(3)
M2_OEMA40 := SPACE(3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o Resultado da Via Ossea ja existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TM9" )
dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
If dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "2" )	  //Via Ossea

	If !lAerea  //Se foi gravado apenas o Resultado da Via Ossea
		//----- Outras Informacoes ----------//
		//Meatoscopia
		M->TM9_ODMEAT := TM9->TM9_ODMEAT
		M->TM9_OEMEAT := TM9->TM9_OEMEAT
		//Logoaudiometria
		M->TM9_ODRECF := TM9->TM9_ODRECF
		M->TM9_ODREMO := TM9->TM9_ODREMO
		M->TM9_ODREDI := TM9->TM9_ODREDI
		M->TM9_OERECF := TM9->TM9_OERECF
		M->TM9_OEREMO := TM9->TM9_OEREMO
		M->TM9_OEREDI := TM9->TM9_OEREDI		
		If lUpdMdt87
			M->TM9_ODMSRT := TM9->TM9_ODMSRT
			M->TM9_ODSDT  := TM9->TM9_ODSDT
			M->TM9_ODMIRF := TM9->TM9_ODMIRF
			M->TM9_OEMSRT := TM9->TM9_OEMSRT
			M->TM9_OESDT  := TM9->TM9_OESDT
			M->TM9_OEMIRF := TM9->TM9_OEMIRF
		Endif
		//Hrs Repouso
		M->TM9_REPOUS := TM9->TM9_REPOUS	
		//Equipamento
		M->TM9_EQPTO  := TM9->TM9_EQPTO
		M->TM9_DTAFER := TM9->TM9_DTAFER
		M->TM9_DTCALI := TM9->TM9_DTCALI	
		M->TM9_USURES := TM9->TM9_USURES	
		//----------------------------------//    			
	Endif

	If lUpdMdt87
		M2_ODLMIN := TM9->TM9_ODLMIN
		M2_ODLMAX := TM9->TM9_ODLMAX
		M2_OELMIN := TM9->TM9_OELMIN
		M2_OELMAX := TM9->TM9_OELMAX
	Endif

	//Limiares
	M2_OD05KH := StrA120(TM9->TM9_OD05KH)
	M2_OD1KHZ := StrA120(TM9->TM9_OD1KHZ)
	M2_OD2KHZ := StrA120(TM9->TM9_OD2KHZ)
	M2_OD3KHZ := StrA120(TM9->TM9_OD3KHZ)
	M2_OD4KHZ := StrA120(TM9->TM9_OD4KHZ)
	//Mascaramento
	M2_ODMA50 := StrA120(TM9->TM9_ODMA50)
	M2_ODMA10 := StrA120(TM9->TM9_ODMA10)
	M2_ODMA20 := StrA120(TM9->TM9_ODMA20)
	M2_ODMA30 := StrA120(TM9->TM9_ODMA30)
	M2_ODMA40 := StrA120(TM9->TM9_ODMA40)

	//Lineares
	M2_OE05KH := StrA120(TM9->TM9_OE05KH)
	M2_OE1KHZ := StrA120(TM9->TM9_OE1KHZ)
	M2_OE2KHZ := StrA120(TM9->TM9_OE2KHZ)
	M2_OE3KHZ := StrA120(TM9->TM9_OE3KHZ)
	M2_OE4KHZ := StrA120(TM9->TM9_OE4KHZ)
	//Mascaramento
	M2_OEMA50 := StrA120(TM9->TM9_OEMA50)
	M2_OEMA10 := StrA120(TM9->TM9_OEMA10)
	M2_OEMA20 := StrA120(TM9->TM9_OEMA20)
	M2_OEMA30 := StrA120(TM9->TM9_OEMA30)
	M2_OEMA40 := StrA120(TM9->TM9_OEMA40)

Endif                 

NOEQUIP1()

VNomeUsu(M->TM9_USURES)

nOPCA := 0

**********************************************************************************
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
**********************************************************************************

//Aadd(aTitles,OemToAnsi(STR0076)) //"Via &Aérea"
Aadd(aTitles,OemToAnsi("Via Aerea")) //"Via &Aérea"
Aadd(aPages,"Header 1")
nControl++
//Aadd(aTitles,OemToAnsi(STR0077)) //"Via Ó&ssea"
Aadd(aTitles,OemToAnsi("Via Ossea")) //"Via Ó&ssea"
Aadd(aPages,"Header 2")
nControl++                            
//Aadd(aTitles,OemToAnsi(STR0089)) //"Logoaudiometria"
Aadd(aTitles,OemToAnsi("Logoaudiometria")) //"Logoaudiometria"
Aadd(aPages,"Header 3")
nControl++
//Aadd(aTitles,OemToAnsi(STR0078)) //"&Outras Informações"
Aadd(aTitles,OemToAnsi("Outras Informações")) //"&Outras Informações"
Aadd(aPages,"Header 4")
nControl++
           
DEFINE FONT oFont NAME "Arial" SIZE 0,-11

Define MsDialog oDlg Title STR0090 From 0,0 To 36,115.5 Of oMainWnd COLOR CLR_BLACK,CLR_WHITE //"Resultado - Exame Audiométrico"
oDlg:lEscClose := .F.

oFolder := TFolder():New(1,0,aTitles,aPages,oDlg,,,,.f.,.f.,482.7,335,)
oFolder:aDialogs[1]:oFont := oDlg:oFont
oFolder:aDialogs[2]:oFont := oDlg:oFont
oFolder:aDialogs[3]:oFont := oDlg:oFont
oFolder:aDialogs[4]:oFont := oDlg:oFont

//Cria paineis de adequacao
oPanelF1 := TPanel():New(0,0,,oFolder:aDialogs[1],,,,,,0,0,.F.,.F.)
	oPanelF1:Align := CONTROL_ALIGN_ALLCLIENT
oPanelF2 := TPanel():New(0,0,,oFolder:aDialogs[2],,,,,,0,0,.F.,.F.)
	oPanelF2:Align := CONTROL_ALIGN_ALLCLIENT
oPanelF3 := TPanel():New(0,0,,oFolder:aDialogs[3],,,,,,0,0,.F.,.F.)
	oPanelF3:Align := CONTROL_ALIGN_ALLCLIENT
oPanelF4 := TPanel():New(0,0,,oFolder:aDialogs[4],,,,,,0,0,.F.,.F.)
	oPanelF4:Align := CONTROL_ALIGN_ALLCLIENT

***********************************************************************************************
***********************************************************************************************
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 01                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"ORELHA DIREITA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

nLi := 0.6

@ nLi,1 TO If(lUpdMdt87 .and. lUpdLimMk,16.3,15.4),27.9 LABEL "Orelha Direita" OF oPanelF1 Color CLR_HRED  //"Orelha Direita"

//ÚÄÄÄÄÄÄ¿
//³Limiar³
//ÀÄÄÄÄÄÄÙ
nLi += 1	//nLi = 3.7
@ nLi+0.1,2.3 SAY OemToAnsi(STR0080) OF oPanelF1  //"Limiar de audibilidade"

nLi += 0.8	//nLi = 4.7
nLi2 := nLi + 0.7   //nLi2 = 5.4

If l025od
	@ nLi,3.2 SAY OemToAnsi("0,25") OF oPanelF1
	@ nLi2,2.6   MSGET M->TM9_OD025K SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD025K) OF oPanelF1 
Endif

@ nLi,6.2 SAY OemToAnsi("0,50") OF oPanelF1
@ nLi2,5.6   MSGET M->TM9_OD05KH SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD05KH) OF oPanelF1 

@ nLi,9.2   SAY OemToAnsi("1,00") OF oPanelF1
@ nLi2,8.6   MSGET M->TM9_OD1KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD1KHZ) OF oPanelF1 
      
@ nLi,12.2  SAY OemToAnsi("2,00") OF oPanelF1
@ nLi2,11.6  MSGET M->TM9_OD2KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD2KHZ) OF oPanelF1 

@ nLi,15.2  SAY OemToAnsi("3,00") OF oPanelF1
@ nLi2,14.6  MSGET M->TM9_OD3KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD3KHZ) OF oPanelF1 

@ nLi,18.2  SAY OemToAnsi("4,00") OF oPanelF1
@ nLi2,17.6  MSGET M->TM9_OD4KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD4KHZ) OF oPanelF1 

@ nLi,21.2  SAY OemToAnsi("6,00") OF oPanelF1
@ nLi2,20.6  MSGET M->TM9_OD6KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD6KHZ) OF oPanelF1 

@ nLi,24.2  SAY OemToAnsi("8,00") OF oPanelF1
@ nLi2,23.6  MSGET M->TM9_OD8KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OD8KHZ) OF oPanelF1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi := nLi2 + 1.2  //6.4
@ nLi+0.3,2.3 SAY OemToAnsi(STR0081) OF oPanelF1  //"Limiar de audibilidade com mascaramento"

nLi += 1	//nLi = 7.6
nLi2 := nLi + 0.7   //nLi2 = 8.3

@ nLi,3.2 SAY OemToAnsi("0,25") OF oPanelF1
@ nLi2,2.6   MSGET M->TM9_ODMA25 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA25) OF oPanelF1 

@ nLi,6.2 SAY OemToAnsi("0,50") OF oPanelF1
@ nLi2,5.6   MSGET M->TM9_ODMA50 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA50) OF oPanelF1 

@ nLi,9.2   SAY OemToAnsi("1,00") OF oPanelF1
@ nLi2,8.6   MSGET M->TM9_ODMA10 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA10) OF oPanelF1 
      
@ nLi,12.2  SAY OemToAnsi("2,00") OF oPanelF1
@ nLi2,11.6  MSGET M->TM9_ODMA20 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA20) OF oPanelF1 

@ nLi,15.2  SAY OemToAnsi("3,00") OF oPanelF1
@ nLi2,14.6  MSGET M->TM9_ODMA30 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA30) OF oPanelF1 

@ nLi,18.2  SAY OemToAnsi("4,00") OF oPanelF1
@ nLi2,17.6  MSGET M->TM9_ODMA40 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA40) OF oPanelF1 

@ nLi,21.2  SAY OemToAnsi("6,00") OF oPanelF1
@ nLi2,20.6  MSGET M->TM9_ODMA60 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA60) OF oPanelF1 

@ nLi,24.2  SAY OemToAnsi("8,00") OF oPanelF1
@ nLi2,23.6  MSGET M->TM9_ODMA80 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODMA80) OF oPanelF1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limites de Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdMdt87 .and. lUpdLimMk
	nLi := nLi2 + 1.2
	@ nLi+0.3,2.3 SAY OemToAnsi("Valores de Mascaramento") OF oPanelF1 //"Valores de Mascaramento"
	@ nLi+1.2,2.6  SAY OemToAnsi("Mínimo") OF oPanelF1 //"Mínimo"
	@ nLi+1.2,5.6  MSGET M->TM9_ODLMIN SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODLMIN) OF oPanelF1 
	@ nLi+1.2,8.8  SAY OemToAnsi("Máximo") OF oPanelF1 //"Máximo"
	@ nLi+1.2,11.8 MSGET M->TM9_ODLMAX SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_ODLMAX) OF oPanelF1 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Referencial    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLi+2.9,2.6  SAY OemToAnsi(STR0079) Of oPanelF1  //"Referencial"
@ nLi+2.8,6.6  COMBOBOX oCbx VAR M->TM9_ODREFE ITEMS aRefer SIZE 30,46 Of oPanelF1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Médias - Limiar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 2.9  //10.6

@ nLi-1.2,12.5 TO nLi-1.2+1.6,26.8 LABEL STR0082 OF oPanelF1  //"Médias"

@ nLi,13  SAY OemToAnsi("[.5,1,2]") OF oPanelF1 
@ nLi,15.5  MSGET M->TM9_ODMED5 SIZE 30,10 Valid CheckDB(M->TM9_ODMED5) When .F. OF oPanelF1 //Picture "@E 999.99"

@ nLi,20.1  SAY OemToAnsi("[3,4,6]") OF oPanelF1
@ nLi,22.6  MSGET M->TM9_ODMED3 SIZE 30,10 Valid CheckDB(M->TM9_ODMED3) When .F. OF oPanelF1 //Picture "@E 999.99"

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RESULTADO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 0.3  
nCol := 4.0
nCol2 := nCol + 3.6

@ nLi+0.4,3.5 TO nLi+If(lUpdMdt87 .and. lUpdLimMk,5.2,5.6),25.0 LABEL STR0011 OF oPanelF1  //"Resultado"

nLi += 2.3	//nLi = 15.2
@ nLi,nCol SAY OemToAnsi(STR0084) OF oPanelF1 //"Clínico"
@ nLi-0.17,nCol2   COMBOBOX oCbx VAR M->TM9_ODCLIN WHEN MDTA120WHEN(1) ITEMS aClinico SIZE nBase,60 OF oPanelF1 FONT oFont 

nLi += 1.5
@ nLi,nCol SAY OemToAnsi("INSS") OF oPanelF1 //"INSS"
@ nLi-0.17,nCol2   COMBOBOX oCbx VAR M->TM9_ODINSS WHEN MDTA120WHEN(2) ITEMS aINSS SIZE nBase,60 OF oPanelF1 FONT oFont 

nLi += 1.5
@ nLi,nCol   SAY OemToAnsi(STR0088) OF oPanelF1 //"Portaria 19"

@ nLi-0.17,nCol2   COMBOBOX oCbx VAR M->TM9_ODRESU WHEN MDTA120WHEN(3) Valid MDT120VRES(M->TM9_ODRESU,M->TM9_OERESU) ITEMS aResul SIZE nBase,60 OF oPanelF1 FONT oFont 

//"ORELHA ESQUERDA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

nLi := 0.6
@ nLi,29 TO If(lUpdMdt87 .and. lUpdLimMk,16.3,15.4),55.9 LABEL "Orelha Esquerda" OF oPanelF1 Color CLR_HBLUE //"Orelha Esquerda"

//ÚÄÄÄÄÄÄ¿
//³Limiar³
//ÀÄÄÄÄÄÄÙ
nLi += 1	//nLi = 3.7
@ nLi+0.1,30.3 SAY OemToAnsi(STR0080) OF oPanelF1  //"Limiar de audibilidade"

nLi += 0.8	//nLi = 4.7
nLi2 := nLi + 0.7   //nLi2 = 5.4

If l025oe
	@ nLi,31.2 SAY OemToAnsi("0,25") OF oPanelF1
	@ nLi2,30.6   MSGET M->TM9_OE025K SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE025K) OF oPanelF1
Endif

@ nLi,34.2 SAY OemToAnsi("0,50") OF oPanelF1
@ nLi2,33.6   MSGET M->TM9_OE05KH SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE05KH) OF oPanelF1 

@ nLi,37.2   SAY OemToAnsi("1,00") OF oPanelF1
@ nLi2,36.6   MSGET M->TM9_OE1KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE1KHZ) OF oPanelF1 
      
@ nLi,40.2  SAY OemToAnsi("2,00") OF oPanelF1
@ nLi2,39.6  MSGET M->TM9_OE2KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE2KHZ) OF oPanelF1 

@ nLi,43.2  SAY OemToAnsi("3,00") OF oPanelF1
@ nLi2,42.6  MSGET M->TM9_OE3KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE3KHZ) OF oPanelF1 

@ nLi,46.2  SAY OemToAnsi("4,00") OF oPanelF1
@ nLi2,45.6  MSGET M->TM9_OE4KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE4KHZ) OF oPanelF1 

@ nLi,49.2  SAY OemToAnsi("6,00") OF oPanelF1
@ nLi2,48.6  MSGET M->TM9_OE6KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE6KHZ) OF oPanelF1 

@ nLi,52.2  SAY OemToAnsi("8,00") OF oPanelF1
@ nLi2,51.6  MSGET M->TM9_OE8KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OE8KHZ) OF oPanelF1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi := nLi2 + 1.2  //6.4
@ nLi+0.3,30.3 SAY OemToAnsi(STR0081) OF oPanelF1  //"Limiar de audibilidade com mascaramento"

nLi += 1	//nLi = 7.6
nLi2 := nLi + 0.7   //nLi2 = 8.3

@ nLi,31.2 SAY OemToAnsi("0,25") OF oPanelF1
@ nLi2,30.6   MSGET M->TM9_OEMA25 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA25) OF oPanelF1 

@ nLi,34.2 SAY OemToAnsi("0,50") OF oPanelF1
@ nLi2,33.6   MSGET M->TM9_OEMA50 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA50) OF oPanelF1 

@ nLi,37.2   SAY OemToAnsi("1,00") OF oPanelF1
@ nLi2,36.6   MSGET M->TM9_OEMA10 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA10) OF oPanelF1 
      
@ nLi,40.2  SAY OemToAnsi("2,00") OF oPanelF1
@ nLi2,39.6  MSGET M->TM9_OEMA20 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA20) OF oPanelF1 

@ nLi,43.2  SAY OemToAnsi("3,00") OF oPanelF1
@ nLi2,42.6  MSGET M->TM9_OEMA30 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA30) OF oPanelF1 

@ nLi,46.2  SAY OemToAnsi("4,00") OF oPanelF1
@ nLi2,45.6  MSGET M->TM9_OEMA40 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA40) OF oPanelF1 

@ nLi,49.2  SAY OemToAnsi("6,00") OF oPanelF1
@ nLi2,48.6  MSGET M->TM9_OEMA60 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA60) OF oPanelF1 

@ nLi,52.2  SAY OemToAnsi("8,00") OF oPanelF1
@ nLi2,51.6  MSGET M->TM9_OEMA80 SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OEMA80) OF oPanelF1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limites de Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdMdt87 .and. lUpdLimMk
	nLi := nLi2 + 1.2
	@ nLi+0.3,30.3 SAY OemToAnsi("Valores de Mascaramento") OF oPanelF1 //"Valores de Mascaramento"
	@ nLi+1.2,30.6  SAY OemToAnsi("Mínimo") OF oPanelF1 //"Mínimo"
	@ nLi+1.2,33.6  MSGET M->TM9_OELMIN SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OELMIN) OF oPanelF1 
	@ nLi+1.2,36.8  SAY OemToAnsi("Máximo") OF oPanelF1 //"Máximo"
	@ nLi+1.2,39.8 MSGET M->TM9_OELMAX SIZE 0,10 Picture "@!" Valid CheckDB(M->TM9_OELMAX) OF oPanelF1 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Referencial    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLi+2.9,30.6  SAY OemToAnsi(STR0079) Of oPanelF1  //"Referencial"
@ nLi+2.8,34.6  COMBOBOX oCbx VAR M->TM9_OEREFE ITEMS aRefer SIZE 30,46 Of oPanelF1 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Médias - Limiar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 2.9  //10.6

@ nLi-1.2,40.5 TO nLi-1.2+1.6,54.8 LABEL STR0082 OF oPanelF1  //"Médias"

@ nLi,41  SAY OemToAnsi("[.5,1,2]") OF oPanelF1 
@ nLi,43.5  MSGET M->TM9_OEMED5 SIZE 30,10 Valid CheckDB(M->TM9_OEMED5) When .F. OF oPanelF1 //Picture "@E 999.99"

@ nLi,48.1  SAY OemToAnsi("[3,4,6]") OF oPanelF1
@ nLi,50.6  MSGET M->TM9_OEMED3 SIZE 30,10 Valid CheckDB(M->TM9_OEMED3) When .F. OF oPanelF1 //Picture "@E 999.99"

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RESULTADO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 0.3
nCol := 32
nCol2 := nCol + 3.6
           
@ nLi+0.2,31.5 TO nLi+If(lUpdMdt87 .and. lUpdLimMk,5.2,5.6),53 LABEL STR0011 OF oPanelF1  //"Resultado"

nLi += 2.3	//nLi = 15.2
@ nLi,nCol SAY OemToAnsi(STR0084) OF oPanelF1 //"Clínico"
@ nLi-0.17,nCol2   COMBOBOX oCbx VAR M->TM9_OECLIN WHEN MDTA120WHEN(4) ITEMS aClinico SIZE nBase,60 OF oPanelF1 FONT oFont 

nLi += 1.5
@ nLi,nCol SAY OemToAnsi("INSS") OF oPanelF1 //"INSS"
@ nLi-0.17,nCol2   COMBOBOX oCbx VAR M->TM9_OEINSS WHEN MDTA120WHEN(5) ITEMS aINSS SIZE nBase,60 OF oPanelF1 FONT oFont 

nLi += 1.5
@ nLi,nCol   SAY OemToAnsi(STR0088) OF oPanelF1 //"Portaria 19"
@ nLi-0.17,nCol2   COMBOBOX oCbx VAR M->TM9_OERESU Valid MDT120VRES(M->TM9_ODRESU,M->TM9_OERESU) WHEN MDTA120WHEN(6) ITEMS aResul SIZE nBase,60 OF oPanelF1 FONT oFont 

//"&Calcular Resultados"
//@ nLi+215,197 BUTTON oCalcResult Prompt "Calcular Resultados" SIZE 60,12 PIXEL ACTION _RESULT120() OF oPanelF1 


***********************************************************************************************
***********************************************************************************************
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 02                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"ORELHA DIREITA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

nLi := 0.6

@ nLi,1 TO nLi+If(lUpdMdt87 .and. lUpdLimMk,8.3,6.8),27.9 LABEL "Orelha Direita" OF oPanelF2 Color CLR_HRED  //"Orelha Direita"

//ÚÄÄÄÄÄÄ¿
//³Limiar³
//ÀÄÄÄÄÄÄÙ
nLi += 1	//nLi = 3.7
@ nLi+0.1,2.3 SAY OemToAnsi(STR0080) OF oPanelF2  //"Limiar de audibilidade"

nLi += 0.8	//nLi = 4.7
nLi2 := nLi + 0.7   //nLi2 = 5.4

@ nLi,6.2 SAY OemToAnsi("0,50") OF oPanelF2
@ nLi2,5.6   MSGET M2_OD05KH SIZE 0,10 Picture "@!" Valid CheckDB(M2_OD05KH,.T.) OF oPanelF2 

@ nLi,9.2   SAY OemToAnsi("1,00") OF oPanelF2
@ nLi2,8.6   MSGET M2_OD1KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OD1KHZ,.T.) OF oPanelF2 
      
@ nLi,12.2  SAY OemToAnsi("2,00") OF oPanelF2
@ nLi2,11.6  MSGET M2_OD2KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OD2KHZ,.T.) OF oPanelF2 

@ nLi,15.2  SAY OemToAnsi("3,00") OF oPanelF2
@ nLi2,14.6  MSGET M2_OD3KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OD3KHZ,.T.) OF oPanelF2 

@ nLi,18.2  SAY OemToAnsi("4,00") OF oPanelF2
@ nLi2,17.6  MSGET M2_OD4KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OD4KHZ,.T.) OF oPanelF2 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi := nLi2 + 1.2  //6.4
@ nLi+0.3,2.3 SAY OemToAnsi(STR0081) OF oPanelF2  //"Limiar de audibilidade com mascaramento"

nLi += 1	//nLi = 7.6
nLi2 := nLi + 0.7   //nLi2 = 8.3

@ nLi,6.2 SAY OemToAnsi("0,50") OF oPanelF2
@ nLi2,5.6   MSGET M2_ODMA50 SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODMA50,.T.) OF oPanelF2 

@ nLi,9.2   SAY OemToAnsi("1,00") OF oPanelF2
@ nLi2,8.6   MSGET M2_ODMA10 SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODMA10,.T.) OF oPanelF2 
      
@ nLi,12.2  SAY OemToAnsi("2,00") OF oPanelF2
@ nLi2,11.6  MSGET M2_ODMA20 SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODMA20,.T.) OF oPanelF2 

@ nLi,15.2  SAY OemToAnsi("3,00") OF oPanelF2
@ nLi2,14.6  MSGET M2_ODMA30 SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODMA30,.T.) OF oPanelF2 

@ nLi,18.2  SAY OemToAnsi("4,00") OF oPanelF2
@ nLi2,17.6  MSGET M2_ODMA40 SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODMA40,.T.) OF oPanelF2 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limites de Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdMdt87 .and. lUpdLimMk
	nLi := nLi2 + 1.2
	@ nLi+0.3,2.3  SAY OemToAnsi("Valores de Mascaramento") OF oPanelF2 //"Valores de Mascaramento"
	@ nLi+1.2,5.6  SAY OemToAnsi("Mínimo") OF oPanelF2 //"Mínimo"
	@ nLi+1.2,8.6  MSGET M2_ODLMIN SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODLMIN) OF oPanelF2 
	@ nLi+1.2,11.8 SAY OemToAnsi("Máximo") OF oPanelF2 //"Máximo"
	@ nLi+1.2,14.8 MSGET M2_ODLMAX SIZE 0,10 Picture "@!" Valid CheckDB(M2_ODLMAX) OF oPanelF2 
Endif

//"ORELHA ESQUERDA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

nLi := 0.6
@ nLi,29 TO nLi+If(lUpdMdt87 .and. lUpdLimMk,8.3,6.8),55.9 LABEL "Orelha Esquerda" OF oPanelF2 Color CLR_HBLUE //"Orelha Esquerda"

//ÚÄÄÄÄÄÄ¿
//³Limiar³
//ÀÄÄÄÄÄÄÙ
nLi += 1	//nLi = 3.7
@ nLi+0.1,30.3 SAY OemToAnsi(STR0080) OF oPanelF2  //"Limiar de audibilidade"

nLi += 0.8	//nLi = 4.7
nLi2 := nLi + 0.7   //nLi2 = 5.4

@ nLi,34.2 SAY OemToAnsi("0,50") OF oPanelF2
@ nLi2,33.6   MSGET M2_OE05KH SIZE 0,10 Picture "@!" Valid CheckDB(M2_OE05KH,.T.) OF oPanelF2 

@ nLi,37.2   SAY OemToAnsi("1,00") OF oPanelF2
@ nLi2,36.6   MSGET M2_OE1KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OE1KHZ,.T.) OF oPanelF2 
      
@ nLi,40.2  SAY OemToAnsi("2,00") OF oPanelF2
@ nLi2,39.6  MSGET M2_OE2KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OE2KHZ,.T.) OF oPanelF2 

@ nLi,43.2  SAY OemToAnsi("3,00") OF oPanelF2
@ nLi2,42.6  MSGET M2_OE3KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OE3KHZ,.T.) OF oPanelF2 

@ nLi,46.2  SAY OemToAnsi("4,00") OF oPanelF2
@ nLi2,45.6  MSGET M2_OE4KHZ SIZE 0,10 Picture "@!" Valid CheckDB(M2_OE4KHZ,.T.) OF oPanelF2 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi := nLi2 + 1.2  //6.4
@ nLi+0.3,30.3 SAY OemToAnsi(STR0081) OF oPanelF2  //"Limiar de audibilidade com mascaramento"

nLi += 1	//nLi = 7.6
nLi2 := nLi + 0.7   //nLi2 = 8.3

@ nLi,34.2 SAY OemToAnsi("0,50") OF oPanelF2
@ nLi2,33.6   MSGET M2_OEMA50 SIZE 0,10 Picture "@!" Valid CheckDB(M2_OEMA50,.T.) OF oPanelF2 

@ nLi,37.2   SAY OemToAnsi("1,00") OF oPanelF2
@ nLi2,36.6   MSGET M2_OEMA10 SIZE 0,10 Picture "@!" Valid CheckDB(M2_OEMA10,.T.) OF oPanelF2 
      
@ nLi,40.2  SAY OemToAnsi("2,00") OF oPanelF2
@ nLi2,39.6  MSGET M2_OEMA20 SIZE 0,10 Picture "@!" Valid CheckDB(M2_OEMA20,.T.) OF oPanelF2 

@ nLi,43.2  SAY OemToAnsi("3,00") OF oPanelF2
@ nLi2,42.6  MSGET M2_OEMA30 SIZE 0,10 Picture "@!" Valid CheckDB(M2_OEMA30,.T.) OF oPanelF2 

@ nLi,46.2  SAY OemToAnsi("4,00") OF oPanelF2
@ nLi2,45.6  MSGET M2_OEMA40 SIZE 0,10 Picture "@!" Valid CheckDB(M2_OEMA40,.T.) OF oPanelF2 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limites de Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdMdt87 .and. lUpdLimMk
	nLi := nLi2 + 1.2
	@ nLi+0.3,30.3 SAY OemToAnsi("Valores de Mascaramento") OF oPanelF2 //"Valores de Mascaramento"
	@ nLi+1.2,33.6 SAY OemToAnsi("Mínimo") OF oPanelF2 //"Mínimo"
	@ nLi+1.2,36.6 MSGET M2_OELMIN SIZE 0,10 Picture "@!" Valid CheckDB(M2_OELMIN) OF oPanelF2 
	@ nLi+1.2,39.8 SAY OemToAnsi("Máximo") OF oPanelF2 //"Máximo"
	@ nLi+1.2,42.8 MSGET M2_OELMAX SIZE 0,10 Picture "@!" Valid CheckDB(M2_OELMAX) OF oPanelF2 
Endif

***********************************************************************************************
***********************************************************************************************

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 03                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"ORELHA DIREITA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
nLi := 0.6
@ nLi,1 TO nLi+If(lUpdMdt87,9.2,8),27.9 LABEL "Orelha Direita" OF oPanelF3 Color CLR_HRED  //"Orelha Direita"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Meatoscopia    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 1.1
@ nLi,2.3   SAY OemToAnsi(STR0036) Of oPanelF3  //"Meatoscopia"
@ nLi,8.8   MSGET M->TM9_ODMEAT picture "@!" SIZE 78,10 Of oPanelF3 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Logoaudiometria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 1.5
@ nLi,2.3  SAY OemToAnsi("S.R.T.") OF oPanelF3
@ nLi,8.8  MSGET M->TM9_ODRECF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODRECF") OF oPanelF3  

If lUpdMdt87
	@ nLi,12.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 //"Vl. Masc."
	@ nLi,16 MSGET M->TM9_ODMSRT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODMSRT") OF oPanelF3
	nLi += 1.5
	@ nLi,2.3 SAY OemToAnsi("S.D.T.") OF oPanelF3
	@ nLi,8.8  MSGET M->TM9_ODSDT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODSDT") OF oPanelF3
Endif
 
nLi += 1.5
@ nLi+0.5,2.3 SAY OemToAnsi("I.R.F.") OF oPanelF3

@ nLi,5.3 SAY OemToAnsi(STR0039) OF oPanelF3 //"Qt Monos"
@ nLi,8.8  MSGET M->TM9_ODREMO SIZE 20,10 picture "999" Valid CheckSX3("TM9_ODREMO") OF oPanelF3  

nLi += 1
@ nLi,5.3  SAY OemToAnsi(STR0040) OF oPanelF3 //"Qt Dissil"
@ nLi,8.8  MSGET M->TM9_ODREDI SIZE 20,10 picture "999" Valid CheckSX3("TM9_ODREDI") OF oPanelF3

If lUpdMdt87
	@ nLi-0.5,12.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 //"Vl. Masc."
	@ nLi-0.5,16 MSGET M->TM9_ODMIRF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODMIRF") OF oPanelF3
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Origem Anormalidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 1.5
@ nLi+0.1,2.3  SAY OemToAnsi(STR0064) OF oPanelF3  //"Orig. Anormalidade"
@ nLi,8.8  COMBOBOX oCbx VAR M->TM9_ODORIG ITEMS aOrAnormal SIZE 78,55 OF oPanelF3 FONT oFont  

//"ORELHA ESQUERDA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
nLi := 0.6
@ nLi,29 TO nLi+If(lUpdMdt87,9.2,8),55.9 LABEL "Orelha Esquerda" OF oPanelF3 Color CLR_HBLUE //"Orelha Esquerda"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Meatoscopia    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 1.1    //nLi = 1.5
@ nLi,30.3   SAY OemToAnsi(STR0036) Of oPanelF3  //"Meatoscopia"
@ nLi,36.6   MSGET M->TM9_OEMEAT picture "@!" SIZE 78,10 Of oPanelF3 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Logoaudiometria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 1.5

@ nLi,30.3  SAY OemToAnsi("S.R.T.") OF oPanelF3
@ nLi,36.6  MSGET M->TM9_OERECF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OERECF") OF oPanelF3  

If lUpdMdt87
	@ nLi,40.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 //"Vl. Masc."
	@ nLi,43.8 MSGET M->TM9_OEMSRT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OEMSRT") OF oPanelF3
	nLi += 1.5
	@ nLi,30.3 SAY OemToAnsi("S.D.T.") OF oPanelF3
	@ nLi,36.6  MSGET M->TM9_OESDT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OESDT") OF oPanelF3
Endif

nLi += 1.5	//nLi = 6.7
@ nLi+0.5,30.3 SAY OemToAnsi("I.R.F.") OF oPanelF3

@ nLi,33.3 SAY OemToAnsi(STR0039) OF oPanelF3 //"Qt Monos"
@ nLi,36.6  MSGET M->TM9_OEREMO SIZE 20,10 picture "999" Valid CheckSX3("TM9_OEREMO") OF oPanelF3  

nLi += 1	//nLi = 7.7
@ nLi,33.3  SAY OemToAnsi(STR0040) OF oPanelF3 //"Qt Dissil"
@ nLi,36.6  MSGET M->TM9_OEREDI SIZE 20,10 picture "999" Valid CheckSX3("TM9_OEREDI") OF oPanelF3  

If lUpdMdt87
	@ nLi-0.5,40.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 //"Vl. Masc."
	@ nLi-0.5,43.8 MSGET M->TM9_OEMIRF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OEMIRF") OF oPanelF3
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Origem Anormalidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLi += 1.5
@ nLi+0.1,30.3  SAY OemToAnsi(STR0064) OF oPanelF3  //"Orig. Anormalidade"
@ nLi,36.6  COMBOBOX oCbx VAR M->TM9_OEORIG ITEMS aOrAnormal SIZE 78,55 OF oPanelF3 FONT oFont  

***********************************************************************************************
***********************************************************************************************

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 04                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nLi := 0.5
nCol := 2
nCol2 := nCol+5.5
nCol3 := 18.7
nCol4 := 23
  	
//Informacoes do Resultado
//-------------------------------------------------------------------------------------//
@ nLi,nCol   SAY OemToAnsi(STR0092) Of oPanelF4 Color CLR_HBLUE  //"Dt. Resultado"
@ nLi,nCol2   MSGET M->TM5_DTRESU picture "99/99/99" SIZE 45,08 Of oPanelF4 Valid NaoVazio(M->TM5_DTRESU) HasButton
@ nLi,nCol3  SAY OemToAnsi("Hrs Repouso") Of oPanelF4 //"Hrs Repouso"
@ nLi,nCol4  MSGET M->TM9_REPOUS  SIZE 20,10 Picture "99" Of oPanelF4  
nLi += 1
@ nLi,nCol Say OemToAnsi(STR0093) Of oPanelF4   //"Cód. Resultado"
@ nLi,nCol2 MsGet M->TM5_CODRES Size 30,10 Picture "@!" Of oPanelF4 F3 "TMU"; 
					Valid If(Empty(M->TM5_CODRES),.T.,EXISTCPO("TMU",M->TM5_CODRES)) .AND. NOCODIGO() HasButton
@ nLi,nCol3 Say OemToAnsi(STR0011) Of oPanelF4 //"Resultado"
@ nLi,nCol4 MsGet M->TM5_RESULT Picture "@!" SIZE 138,10 Of oPanelF4 When .f.
nLi += 1                
@ nLi,nCol  SAY OemToAnsi("Ind. Resultado") Of oPanelF4  //"Ind. Resultado"
@ nLi,nCol2 COMBOBOX oCbx VAR M->TM5_INDRES ITEMS aCodRes SIZE 80,40 Of oPanelF4
nLi += 1.1
@ nLi,nCol  SAY OemToAnsi("Det. Resultado") Of oPanelF4 //"Det. Resultado"
@ nLi,nCol2  GET oMemo Var M->TM5_DESRES MEMO SIZE 261,20 MEMO Of oPanelF4  
nLi += 1.8
@ nLi,nCol  SAY OemToAnsi(STR0095) Of oPanelF4 //"Obs. Resultado"
@ nLi,nCol2  MSGET M->TM5_OBSERV  SIZE 263,10 Picture "@!" Of oPanelF4  
//-------------------------------------------------------------------------------------//

// Equipamento
//-------------------------------------------------------------------------------------//
nLi += 1.9
@ nLi-1.2,2 TO 10.0,41.0 LABEL STR0031 OF oPanelF4   //"Equipamento"  
nLi += 0.2
@ nLi,2.5   Say OemToAnsi(STR0031) Of oPanelF4 Color CLR_HBLUE //"Equipamento"
@ nLi,nCol2 MsGet M->TM9_EQPTO Size 30,10 Picture "@!" Of oPanelF4 F3 "TM7" Valid If(NaoVazio(M->TM9_EQPTO),ExistCpo("TM7",M->TM9_EQPTO) .AND. NOEQUIP1(),.F.) HasButton
@ nLi,nCol3 Say OemToAnsi(STR0097) Of oPanelF4 //"Nome Equip."
@ nLi,nCol4 MsGet M->TM9_NOEQTO Picture "@!" SIZE 140,10 Of oPanelF4 When .f.
nLi += 1    
@ nLi,2.5 SAY OemToAnsi("Aferição") Of oPanelF4 Color CLR_HBLUE  //"Aferição"
@ nLi,nCol2 MSGET M->TM9_DTAFER picture "99/99/99" SIZE 45,08 Of oPanelF4  Valid NaoVazio(M->TM9_DTAFER) HasButton
@ nLi,nCol3   SAY OemToAnsi("Calibração") Of oPanelF4 //"Calibração"
@ nLi,nCol4 MSGET M->TM9_DTCALI picture "99/99/99" SIZE 45,08 Of oPanelF4 HasButton
nLi += 1    
@ nLi,2.5   SAY OemToAnsi("Responsável") Of oPanelF4 Color CLR_HBLUE //"Responsável"
@ nLi,nCol2 MSGET M->TM9_USURES SIZE 50,10 Picture "@!" Of oPanelF4 F3 "TMK"; 
				Valid If(NaoVazio(M->TM9_USURES),ExistCpo("TMK",M->TM9_USURES) .AND. VNomeUsu(M->TM9_USURES),.F.) HasButton
@ nLi,nCol3 SAY OemToAnsi(STR0098) Of oPanelF4 //"Nome Resp."
@ nLi,nCol4 MSGET M->TM9_NOMUSU picture "@!" SIZE 140,10 When .f. Of oPanelF4
//-------------------------------------------------------------------------------------//
                    
If Type("asMenu") == "U"
	asMenu := NGRIGHTCLICK("MD_120")  
Endif

NgPopUp(asMenu,@oMenu)                                 
oDlg:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg)} 

If nOpcx == 2
	oPanelF1:Disable()
	oPanelF2:Disable()
	oPanelF3:Disable()
	oPanelF4:Disable()
EndIf 
***********************************************************************************************

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOPCA:=1,If(!AUDITUDOK(lUpdMdt87 .and. lUpdLimMk),nOPCAO := 0,oDlg:End())},{||oDlg:End()},,aButtons) Centered


**************************************************************************************


If nOPCA == 1 .AND. nOpcx <> 2
    
	*************************************************
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o resultado da Via Aerea³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Verifica se alguma informacao está preenchida	
	If 	!Empty(M->TM9_OD025K) .OR.;
	   	!Empty(M->TM9_OD05KH) .OR.; 
		!Empty(M->TM9_OD1KHZ) .OR.;
		!Empty(M->TM9_OD2KHZ) .OR.;
		!Empty(M->TM9_OD3KHZ) .OR.;
		!Empty(M->TM9_OD4KHZ) .OR.;
		!Empty(M->TM9_OD6KHZ) .OR.;
		!Empty(M->TM9_OD8KHZ) .OR.;
		!Empty(M->TM9_ODMA25) .OR.;
		!Empty(M->TM9_ODMA50) .OR.;
		!Empty(M->TM9_ODMA10) .OR.;
		!Empty(M->TM9_ODMA20) .OR.;
		!Empty(M->TM9_ODMA30) .OR.;
		!Empty(M->TM9_ODMA40) .OR.;
		!Empty(M->TM9_ODMA60) .OR.;
		!Empty(M->TM9_ODMA80) .OR.;
		!Empty(M->TM9_OE025K) .OR.;
		!Empty(M->TM9_OE05KH) .OR.;
		!Empty(M->TM9_OE1KHZ) .OR.;
		!Empty(M->TM9_OE2KHZ) .OR.;
		!Empty(M->TM9_OE3KHZ) .OR.;
		!Empty(M->TM9_OE4KHZ) .OR.;
		!Empty(M->TM9_OE6KHZ) .OR.;
		!Empty(M->TM9_OE8KHZ) .OR.;
		!Empty(M->TM9_OEMA25) .OR.;
		!Empty(M->TM9_OEMA50) .OR.;
		!Empty(M->TM9_OEMA10) .OR.;
		!Empty(M->TM9_OEMA20) .OR.;
		!Empty(M->TM9_OEMA30) .OR.;
		!Empty(M->TM9_OEMA40) .OR.;
		!Empty(M->TM9_OEMA60) .OR.;
		!Empty(M->TM9_OEMA80)

			lResul := .T.
			
			DbSelectArea("TM9")
			dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
			If !dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )  
				RecLock("TM9",.T.)
				TM9->TM9_FILIAL := cFilTM9
				TM9->TM9_NUMFIC := cNUMFIC
				TM9->TM9_DTPROG := dDTPROG
				TM9->TM9_HRPROG := cHRPROG
				TM9->TM9_EXAME  := cEXAME
			Else
				RecLock("TM9",.F.) // altera
			Endif
		   
			TM9->TM9_INDVIA := "1"
			
			//------- Outras Informacoes  --------//
			TM9->TM9_REPOUS := M->TM9_REPOUS
			//Equipamento
			TM9->TM9_EQPTO  := M->TM9_EQPTO  
			TM9->TM9_DTAFER := M->TM9_DTAFER
			TM9->TM9_DTCALI := M->TM9_DTCALI	
			TM9->TM9_USURES := M->TM9_USURES	 			
			//Meatoscopia
			TM9->TM9_ODMEAT := M->TM9_ODMEAT
			TM9->TM9_OEMEAT := M->TM9_OEMEAT
			//Logoaudiometria
			TM9->TM9_ODRECF := M->TM9_ODRECF
			TM9->TM9_ODREMO := M->TM9_ODREMO
			TM9->TM9_ODREDI := M->TM9_ODREDI
			TM9->TM9_OERECF := M->TM9_OERECF
			TM9->TM9_OEREMO := M->TM9_OEREMO
			TM9->TM9_OEREDI := M->TM9_OEREDI		
			
			If lUpdMdt87
				TM9->TM9_ODLMIN := M->TM9_ODLMIN
				TM9->TM9_ODLMAX := M->TM9_ODLMAX
				TM9->TM9_OELMIN := M->TM9_OELMIN
				TM9->TM9_OELMAX := M->TM9_OELMAX
				TM9->TM9_ODMSRT := M->TM9_ODMSRT
				TM9->TM9_ODSDT  := M->TM9_ODSDT
				TM9->TM9_ODMIRF := M->TM9_ODMIRF
				TM9->TM9_OEMSRT := M->TM9_OEMSRT
				TM9->TM9_OESDT  := M->TM9_OESDT
				TM9->TM9_OEMIRF := M->TM9_OEMIRF
			Endif
			
			//----------------------------------//			
		
			//Limiar - OD
			TM9->TM9_OD025K := LimiarDB(M->TM9_OD025K)
			TM9->TM9_OD05KH := LimiarDB(M->TM9_OD05KH)
			TM9->TM9_OD1KHZ := LimiarDB(M->TM9_OD1KHZ)
			TM9->TM9_OD2KHZ := LimiarDB(M->TM9_OD2KHZ)
			TM9->TM9_OD3KHZ := LimiarDB(M->TM9_OD3KHZ)
			TM9->TM9_OD4KHZ := LimiarDB(M->TM9_OD4KHZ)
			TM9->TM9_OD6KHZ := LimiarDB(M->TM9_OD6KHZ)
			TM9->TM9_OD8KHZ := LimiarDB(M->TM9_OD8KHZ)
			//Limiar - OE
			TM9->TM9_OE025K := LimiarDB(M->TM9_OE025K)
			TM9->TM9_OE05KH := LimiarDB(M->TM9_OE05KH)
			TM9->TM9_OE1KHZ := LimiarDB(M->TM9_OE1KHZ)
			TM9->TM9_OE2KHZ := LimiarDB(M->TM9_OE2KHZ)
			TM9->TM9_OE3KHZ := LimiarDB(M->TM9_OE3KHZ)
			TM9->TM9_OE4KHZ := LimiarDB(M->TM9_OE4KHZ)
			TM9->TM9_OE6KHZ := LimiarDB(M->TM9_OE6KHZ)
			TM9->TM9_OE8KHZ := LimiarDB(M->TM9_OE8KHZ)
		   
			//Mascaramento - OD
			TM9->TM9_ODMA25 := LimiarDB(M->TM9_ODMA25)
			TM9->TM9_ODMA50 := LimiarDB(M->TM9_ODMA50)
			TM9->TM9_ODMA10 := LimiarDB(M->TM9_ODMA10)
			TM9->TM9_ODMA20 := LimiarDB(M->TM9_ODMA20)
			TM9->TM9_ODMA30 := LimiarDB(M->TM9_ODMA30)
			TM9->TM9_ODMA40 := LimiarDB(M->TM9_ODMA40)
			TM9->TM9_ODMA60 := LimiarDB(M->TM9_ODMA60)
			TM9->TM9_ODMA80 := LimiarDB(M->TM9_ODMA80)
			//Mascaramento - OE
			TM9->TM9_OEMA25 := LimiarDB(M->TM9_OEMA25)
			TM9->TM9_OEMA50 := LimiarDB(M->TM9_OEMA50)
			TM9->TM9_OEMA10 := LimiarDB(M->TM9_OEMA10)
			TM9->TM9_OEMA20 := LimiarDB(M->TM9_OEMA20)
			TM9->TM9_OEMA30 := LimiarDB(M->TM9_OEMA30)
			TM9->TM9_OEMA40 := LimiarDB(M->TM9_OEMA40)
			TM9->TM9_OEMA60 := LimiarDB(M->TM9_OEMA60)
			TM9->TM9_OEMA80 := LimiarDB(M->TM9_OEMA80)
		
			//Origem Anormalidade
			TM9->TM9_ODORIG := M->TM9_ODORIG
			TM9->TM9_OEORIG := M->TM9_OEORIG
		
			//Resultados
			TM9->TM9_ODCLIN := M->TM9_ODCLIN	
			TM9->TM9_OECLIN := M->TM9_OECLIN
		
			TM9->TM9_ODINSS := M->TM9_ODINSS
			TM9->TM9_OEINSS := M->TM9_OEINSS   
		
			//Referencial
			TM9->TM9_ODREFE := M->TM9_ODREFE
			TM9->TM9_OEREFE := M->TM9_OEREFE
			//Portaria 19					
			TM9->TM9_ODRESU := M->TM9_ODRESU
			TM9->TM9_OERESU := M->TM9_OERESU   
		
			//Medias
			TM9->TM9_ODMED5 := If( Empty(M->TM9_ODMED5), 999.99, STRPONTO(M->TM9_ODMED5) ) 
			TM9->TM9_ODMED3 := If( Empty(M->TM9_ODMED3), 999.99, STRPONTO(M->TM9_ODMED3) )
			TM9->TM9_OEMED5 := If( Empty(M->TM9_OEMED5), 999.99, STRPONTO(M->TM9_OEMED5) )
			TM9->TM9_OEMED3 := If( Empty(M->TM9_OEMED3), 999.99, STRPONTO(M->TM9_OEMED3) )
			
			MSUNLOCK("TM9")
	Endif
	

	*************************************************
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o resultado da Via Ossea³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Verifica se alguma informacao está preenchida	
	If 	!Empty(M2_OD05KH) .OR.; 
		!Empty(M2_OD1KHZ) .OR.;
		!Empty(M2_OD2KHZ) .OR.;
		!Empty(M2_OD3KHZ) .OR.;
		!Empty(M2_OD4KHZ) .OR.;
		!Empty(M2_ODMA50) .OR.;
		!Empty(M2_ODMA10) .OR.;
		!Empty(M2_ODMA20) .OR.;
		!Empty(M2_ODMA30) .OR.;
		!Empty(M2_ODMA40) .OR.;
		!Empty(M2_OE05KH) .OR.;
		!Empty(M2_OE1KHZ) .OR.;
		!Empty(M2_OE2KHZ) .OR.;
		!Empty(M2_OE3KHZ) .OR.;
		!Empty(M2_OE4KHZ) .OR.;
		!Empty(M2_OEMA50) .OR.;
		!Empty(M2_OEMA10) .OR.;
		!Empty(M2_OEMA20) .OR.;
		!Empty(M2_OEMA30) .OR.;
		!Empty(M2_OEMA40)
		
			lResul := .T.
		
			DbSelectArea("TM9")
			dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
			If !dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "2" )  
				RecLock("TM9",.T.)
				TM9->TM9_FILIAL := cFilTM9
				TM9->TM9_NUMFIC := cNUMFIC
				TM9->TM9_DTPROG := dDTPROG
				TM9->TM9_HRPROG := cHRPROG
				TM9->TM9_EXAME  := cEXAME
			Else
				RecLock("TM9",.F.) //altera
			Endif
			
			TM9->TM9_INDVIA := "2"
			
			//------- Outras Informacoes  --------//
			TM9->TM9_REPOUS := M->TM9_REPOUS
			//Equipamento
			TM9->TM9_EQPTO  := M->TM9_EQPTO  
			TM9->TM9_DTAFER := M->TM9_DTAFER
			TM9->TM9_DTCALI := M->TM9_DTCALI	
			TM9->TM9_USURES := M->TM9_USURES				
			//Meatoscopia
			TM9->TM9_ODMEAT := M->TM9_ODMEAT
			TM9->TM9_OEMEAT := M->TM9_OEMEAT			
			//Logoaudiometria
			TM9->TM9_ODRECF := M->TM9_ODRECF
			TM9->TM9_ODREMO := M->TM9_ODREMO
			TM9->TM9_ODREDI := M->TM9_ODREDI
			TM9->TM9_OERECF := M->TM9_OERECF
			TM9->TM9_OEREMO := M->TM9_OEREMO
			TM9->TM9_OEREDI := M->TM9_OEREDI		
			If lUpdMdt87
				TM9->TM9_ODLMIN := M2_ODLMIN
				TM9->TM9_ODLMAX := M2_ODLMAX
				TM9->TM9_OELMIN := M2_OELMIN
				TM9->TM9_OELMAX := M2_OELMAX
				TM9->TM9_ODMSRT := M->TM9_ODMSRT
				TM9->TM9_ODSDT  := M->TM9_ODSDT
				TM9->TM9_ODMIRF := M->TM9_ODMIRF
				TM9->TM9_OEMSRT := M->TM9_OEMSRT
				TM9->TM9_OESDT  := M->TM9_OESDT
				TM9->TM9_OEMIRF := M->TM9_OEMIRF
			Endif
			//--------------------------------//    
		
			//Limiar - OD
			TM9->TM9_OD025K := -1
			TM9->TM9_OD05KH := LimiarDB(M2_OD05KH)
			TM9->TM9_OD1KHZ := LimiarDB(M2_OD1KHZ)
			TM9->TM9_OD2KHZ := LimiarDB(M2_OD2KHZ)
			TM9->TM9_OD3KHZ := LimiarDB(M2_OD3KHZ)
			TM9->TM9_OD4KHZ := LimiarDB(M2_OD4KHZ)
			TM9->TM9_OD6KHZ := -1
			TM9->TM9_OD8KHZ := -1
			//Limiar - OE
			TM9->TM9_OE025K := -1
			TM9->TM9_OE05KH := LimiarDB(M2_OE05KH)
			TM9->TM9_OE1KHZ := LimiarDB(M2_OE1KHZ)
			TM9->TM9_OE2KHZ := LimiarDB(M2_OE2KHZ)
			TM9->TM9_OE3KHZ := LimiarDB(M2_OE3KHZ)
			TM9->TM9_OE4KHZ := LimiarDB(M2_OE4KHZ)
			TM9->TM9_OE6KHZ := -1
			TM9->TM9_OE8KHZ := -1
		   
			//Mascaramento - OD
			TM9->TM9_ODMA25 := -1
			TM9->TM9_ODMA50 := LimiarDB(M2_ODMA50)
			TM9->TM9_ODMA10 := LimiarDB(M2_ODMA10)
			TM9->TM9_ODMA20 := LimiarDB(M2_ODMA20)
			TM9->TM9_ODMA30 := LimiarDB(M2_ODMA30)
			TM9->TM9_ODMA40 := LimiarDB(M2_ODMA40)
			TM9->TM9_ODMA60 := -1
			TM9->TM9_ODMA80 := -1
			//Mascaramento - OE
			TM9->TM9_OEMA25 := -1
			TM9->TM9_OEMA50 := LimiarDB(M2_OEMA50)
			TM9->TM9_OEMA10 := LimiarDB(M2_OEMA10)
			TM9->TM9_OEMA20 := LimiarDB(M2_OEMA20)
			TM9->TM9_OEMA30 := LimiarDB(M2_OEMA30)
			TM9->TM9_OEMA40 := LimiarDB(M2_OEMA40)
			TM9->TM9_OEMA60 := -1
			TM9->TM9_OEMA80 := -1
		
			//Origem Anormalidade
			TM9->TM9_ODORIG := M->TM9_ODORIG
			TM9->TM9_OEORIG := M->TM9_OEORIG
		
			//Resultados
			TM9->TM9_ODCLIN := M->TM9_ODCLIN	
			TM9->TM9_OECLIN := M->TM9_OECLIN
		
			TM9->TM9_ODINSS := M->TM9_ODINSS
			TM9->TM9_OEINSS := M->TM9_OEINSS   
			//Referencial
			TM9->TM9_ODREFE := M->TM9_ODREFE
			TM9->TM9_OEREFE := M->TM9_OEREFE		
			//Portaria 19
			TM9->TM9_ODRESU := M->TM9_ODRESU
			TM9->TM9_OERESU := M->TM9_OERESU 
		
			//Medias
			TM9->TM9_ODMED5 := If( Empty(M->TM9_ODMED5), 999.99, STRPONTO(M->TM9_ODMED5) )
			TM9->TM9_ODMED3 := If( Empty(M->TM9_ODMED3), 999.99, STRPONTO(M->TM9_ODMED3) )
			TM9->TM9_OEMED5 := If( Empty(M->TM9_OEMED5), 999.99, STRPONTO(M->TM9_OEMED5) )
			TM9->TM9_OEMED3 := If( Empty(M->TM9_OEMED3), 999.99, STRPONTO(M->TM9_OEMED3) )  
		
			MSUNLOCK("TM9")					
	Endif   
	
	If !lResul  //Se nenhuma informacao da Via Aerea ou Ossea foi prenchida
		If 	!Empty(M->TM9_ODMEAT) .OR.;
			!Empty(M->TM9_OEMEAT) .OR.;
			!Empty(M->TM9_ODRECF) .OR.;
			!Empty(M->TM9_ODREMO) .OR.;
			!Empty(M->TM9_ODREDI) .OR.;
			!Empty(M->TM9_OERECF) .OR.;
			!Empty(M->TM9_OEREMO) .OR.;
			!Empty(M->TM9_OEREDI)	

				lResul := .t.
				
				DbSelectArea("TM9")
				dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
				If !dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )  
					RecLock("TM9",.T.)
					TM9->TM9_FILIAL := cFilTM9
					TM9->TM9_NUMFIC := cNUMFIC
					TM9->TM9_DTPROG := dDTPROG
					TM9->TM9_HRPROG := cHRPROG
					TM9->TM9_EXAME  := cEXAME
				Else
					RecLock("TM9",.F.) // altera
				Endif
			   
				TM9->TM9_INDVIA := "1"
				
				//------- Outras Informacoes  --------//
				TM9->TM9_REPOUS := M->TM9_REPOUS
				//Equipamento
				TM9->TM9_EQPTO  := M->TM9_EQPTO  
				TM9->TM9_DTAFER := M->TM9_DTAFER
				TM9->TM9_DTCALI := M->TM9_DTCALI	
				TM9->TM9_USURES := M->TM9_USURES	 			
				//Meatoscopia
				TM9->TM9_ODMEAT := M->TM9_ODMEAT
				TM9->TM9_OEMEAT := M->TM9_OEMEAT
				//Logoaudiometria
				TM9->TM9_ODRECF := M->TM9_ODRECF
				TM9->TM9_ODREMO := M->TM9_ODREMO
				TM9->TM9_ODREDI := M->TM9_ODREDI
				TM9->TM9_OERECF := M->TM9_OERECF
				TM9->TM9_OEREMO := M->TM9_OEREMO
				TM9->TM9_OEREDI := M->TM9_OEREDI		
				If lUpdMdt87
					TM9->TM9_ODLMIN := M->TM9_ODLMIN
					TM9->TM9_ODLMAX := M->TM9_ODLMAX
					TM9->TM9_OELMIN := M->TM9_OELMIN
					TM9->TM9_OELMAX := M->TM9_OELMAX
					TM9->TM9_ODMSRT := M->TM9_ODMSRT
					TM9->TM9_ODSDT  := M->TM9_ODSDT
					TM9->TM9_ODMIRF := M->TM9_ODMIRF
					TM9->TM9_OEMSRT := M->TM9_OEMSRT
					TM9->TM9_OESDT  := M->TM9_OESDT
					TM9->TM9_OEMIRF := M->TM9_OEMIRF
				Endif
				//----------------------------------//			
			
				//Limiar - OD
				TM9->TM9_OD025K := LimiarDB(M->TM9_OD025K)
				TM9->TM9_OD05KH := LimiarDB(M->TM9_OD05KH)
				TM9->TM9_OD1KHZ := LimiarDB(M->TM9_OD1KHZ)
				TM9->TM9_OD2KHZ := LimiarDB(M->TM9_OD2KHZ)
				TM9->TM9_OD3KHZ := LimiarDB(M->TM9_OD3KHZ)
				TM9->TM9_OD4KHZ := LimiarDB(M->TM9_OD4KHZ)
				TM9->TM9_OD6KHZ := LimiarDB(M->TM9_OD6KHZ)
				TM9->TM9_OD8KHZ := LimiarDB(M->TM9_OD8KHZ)
				//Limiar - OE
				TM9->TM9_OE025K := LimiarDB(M->TM9_OE025K)
				TM9->TM9_OE05KH := LimiarDB(M->TM9_OE05KH)
				TM9->TM9_OE1KHZ := LimiarDB(M->TM9_OE1KHZ)
				TM9->TM9_OE2KHZ := LimiarDB(M->TM9_OE2KHZ)
				TM9->TM9_OE3KHZ := LimiarDB(M->TM9_OE3KHZ)
				TM9->TM9_OE4KHZ := LimiarDB(M->TM9_OE4KHZ)
				TM9->TM9_OE6KHZ := LimiarDB(M->TM9_OE6KHZ)
				TM9->TM9_OE8KHZ := LimiarDB(M->TM9_OE8KHZ)
			   
				//Mascaramento - OD
				TM9->TM9_ODMA25 := LimiarDB(M->TM9_ODMA25)
				TM9->TM9_ODMA50 := LimiarDB(M->TM9_ODMA50)
				TM9->TM9_ODMA10 := LimiarDB(M->TM9_ODMA10)
				TM9->TM9_ODMA20 := LimiarDB(M->TM9_ODMA20)
				TM9->TM9_ODMA30 := LimiarDB(M->TM9_ODMA30)
				TM9->TM9_ODMA40 := LimiarDB(M->TM9_ODMA40)
				TM9->TM9_ODMA60 := LimiarDB(M->TM9_ODMA60)
				TM9->TM9_ODMA80 := LimiarDB(M->TM9_ODMA80)
				//Mascaramento - OE
				TM9->TM9_OEMA25 := LimiarDB(M->TM9_OEMA25)
				TM9->TM9_OEMA50 := LimiarDB(M->TM9_OEMA50)
				TM9->TM9_OEMA10 := LimiarDB(M->TM9_OEMA10)
				TM9->TM9_OEMA20 := LimiarDB(M->TM9_OEMA20)
				TM9->TM9_OEMA30 := LimiarDB(M->TM9_OEMA30)
				TM9->TM9_OEMA40 := LimiarDB(M->TM9_OEMA40)
				TM9->TM9_OEMA60 := LimiarDB(M->TM9_OEMA60)
				TM9->TM9_OEMA80 := LimiarDB(M->TM9_OEMA80)
			
				//Origem Anormalidade
				TM9->TM9_ODORIG := M->TM9_ODORIG
				TM9->TM9_OEORIG := M->TM9_OEORIG
			
				//Resultados
				TM9->TM9_ODCLIN := M->TM9_ODCLIN	
				TM9->TM9_OECLIN := M->TM9_OECLIN
			
				TM9->TM9_ODINSS := M->TM9_ODINSS
				TM9->TM9_OEINSS := M->TM9_OEINSS   
				//Referencial
				TM9->TM9_ODREFE := M->TM9_ODREFE
				TM9->TM9_OEREFE := M->TM9_OEREFE
				//Portaria 19					
				TM9->TM9_ODRESU := M->TM9_ODRESU
				TM9->TM9_OERESU := M->TM9_OERESU   
			
				//Medias
				TM9->TM9_ODMED5 := If( Empty(M->TM9_ODMED5), 999.99, STRPONTO(M->TM9_ODMED5) ) 
				TM9->TM9_ODMED3 := If( Empty(M->TM9_ODMED3), 999.99, STRPONTO(M->TM9_ODMED3) )
				TM9->TM9_OEMED5 := If( Empty(M->TM9_OEMED5), 999.99, STRPONTO(M->TM9_OEMED5) )
				TM9->TM9_OEMED3 := If( Empty(M->TM9_OEMED3), 999.99, STRPONTO(M->TM9_OEMED3) )
				
				MSUNLOCK("TM9")
							
		Endif
	Endif
	
	If lResul
	
		//Altera data de Resultado
		RestArea(aAreaTM5)

		_ALTDTRES(.T.)

		Do Case
			Case Substr(M->TM9_ODREFE,1,1) == "2" 
				If Substr(M->TM9_ODRESU,1,1) == "2"   .OR.;
				   Substr(M->TM9_ODRESU,1,1) == "4"   .OR.;
				   Substr(M->TM9_ODRESU,1,1) == "5"
						lPCA := .T.						    
				EndIf
	   		Case Substr(M->TM9_OEREFE,1,1) == "2"
	     		If Substr(M->TM9_OERESU,1,1) == "2"   .OR.;
				   Substr(M->TM9_OERESU,1,1) == "4"   .OR.;
				   Substr(M->TM9_OERESU,1,1) == "5"
						lPCA := .T.						    
	   			EndIf		
		EndCase

		If lPCA
			If MsgYesNo(STR0068) //"Deseja ir à tela de Programa de Saúde?"
				cPrograma := "MDTA110"
				PROGSAUDE()
				cPrograma := "MDTA120"
			EndIf
		EndIf   
		
	Endif

Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT120AUDIO  ³ Autor ³ Inacio Luiz Kolling   ³ Data ³02/02/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizar,Incluir,Alterar exames audiometria                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT120AUDIO(cAlias,nReg,nOpcx)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function MDT120AUDIO(cAlias,nReg,nOpcx)

Local nli    := 0,nnx
Local nsize  := 0
Local nsize1 := 0
Local nLinhehe
Local lPCA := .F.	//Denota se a pergunta "Deseja ir à tela de Programa de Saúde?" sera' feita
Local oMenu3
Local cUsdNor := ""
Local oMenu
Local oPnl

Private aButtons := {}
Aadd(aButtons,{"HISTORIC" ,{||RESANT120()},STR0105,STR0106})//"Resultados Anteriores", "Resultados"
Private lTipoPer := .f.
Private lTemCali := .F.
Private lTemAfer := .F.
Private lTemOrig := .F.
Private oCbx,oCbx1,oCbx2
Private oCheck01,oCheck02,oCheck03,oCheck04,oCheck05,oCheck06,oCheck07,oCheck08
Private oCheck11,oCheck12,oCheck13,oCheck14,oCheck15,oCheck16,oCheck17,oCheck18
Private asMenu, oCalcResult

If asMenu == NIL
     asMenu := NGRIGHTCLICK("MD_120")
EndIf

aTipoPerda := {"1-"+STR0137,"2-"+STR0138,"3-"+STR0139,"4-"+STR0140," "}//"Condutiva"##"Sensorioneural"##"Mista"##"Central"

aOrAnormal := MDTCbox("TM9_ODORIG"," ",1) //Carrega opcoes do combo TM9_ODORIG

aRefer := {"1-Sim","2-Nao"} //"1-Sim"###"2-Nao"

aVia   := {"1-Via Aerea","2-Via Ossea"} //"1-Via Aerea"###"2-Via Ossea"

Private aResul := MDTCbox("TM9_ODRESU"," ",1)
//aResul[1] := STR0026 //"1-Limiares Aceitaveis"
//aResul[2] := STR0027 //"2-Sugestivo do PAIR"
//aResul[3] := STR0028 //"3-Nao Sugestivo do PAIR"
//aResul[4] := STR0029 //"4-Sugestivo de Desencadeamento"
//aResul[5] := STR0030 //"5-Sugestivo de Agravamento"

For nNX := 1 To Len(aResul)
	aResul[nNX] := Substr(aResul[nNX],1,1)+"-"+Substr(aResul[nNX],3)
Next nNX

Private aSeqOE := {}
Private aSeqOD := {}
Private aViaOE := {}
Private aViaOD := {}

aDcibs := {"-10-"+"Decibeis","-05-"+"Decibeis","0-"+"Decibeis","05-"+"Decibeis","10-"+"Decibeis","15-"+"Decibeis","20-"+"Decibeis","25-"+"Decibeis",;
           "30-"+"Decibeis","35-"+"Decibeis","40-"+"Decibeis","45-"+"Decibeis","50-"+"Decibeis",;
           "55-"+"Decibeis","60-"+"Decibeis","65-"+"Decibeis","70-"+"Decibeis","75-"+"Decibeis",;
           "80-"+"Decibeis","85-"+"Decibeis","90-"+"Decibeis","95-"+"Decibeis","100-"+"Decibeis",;
           "105-"+"Decibeis","110-"+"Decibeis","115-"+"Decibeis","120-"+"Decibeis","125-"+"Decibeis","130-"+"Decibeis"}


aDICBS := {-10,-5,0,5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,;
          80,85,90,95,100,105,110,115,120,125,130}

//--<><><><><><>-- Verifica se o campo 0,25 é usado

Private l025od := .T.
Private l025oe := .T.

DBSELECTAREA("SX3")
DBSETORDER(2)

dbSeek("TNC_HRACID")
cUsdNor := SX3->X3_USADO

dbSeek("TM9_OD025K")
l025od := (SX3->X3_USADO == cUsdNor)
dbSeek("TM9_OE025K")
l025oe := (SX3->X3_USADO == cUsdNor)

//--<><><><><><>--

// Merluzzi   1=Grau 0;2=Grau 1;3=Grau 2;4=Grau 3;5=Grau 4;6=Grau 5;7=Grau 6;8=Grau 7
// Davis      1=Normal;2=Leve;3=Moderada;4=Severa;5=Profunda
// Davis Adp. 1=Normal;2=Leve;3=Moderada;4=Acentuada;5=Severa;6=Profunda
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TM9_ODMERL")
	IF X3USO(x3_usado)
		If dbSeek("TM9_OEMERL")
			IF X3USO(x3_usado)
				nli += 1.2
				nsize += 1.8
				nsize1 += 15.9
				lMerluzz := .t.
			Endif
		Endif
	Endif
Endif

If dbSeek("TM9_ODTIPE")
	IF X3USO(x3_usado)
		If dbSeek("TM9_OETIPE")
			IF X3USO(x3_usado)
				nli += 1.2
				nsize += 1.8
				nsize1 += 15.9
				lTipoPer := .t.
			Endif
		Endif
	Endif
Endif

lTemAfer := .t.
lTemCali := .t.
lTemOrig := .t.
nli += 1
nsize += 2
nsize1 += 11.9

M->TM9_EQPTO  := SPACE(LEN(TM9->TM9_EQPTO))
M->TM9_NOEQTO := SPACE(30)
M->TM9_ODREFE := aRefer[2]
M->TM9_ODMEAT := SPACE(LEN(TM9->TM9_ODMEAT))
M->TM9_OD025K := SPACE(3)
M->TM9_OD05KH := SPACE(3)
M->TM9_OD1KHZ := SPACE(3)
M->TM9_OD2KHZ := SPACE(3)
M->TM9_OD3KHZ := SPACE(3)
M->TM9_OD4KHZ := SPACE(3)
M->TM9_OD6KHZ := SPACE(3)
M->TM9_OD8KHZ := SPACE(3)
M->TM9_ODRESU := aResul[1]
M->TM9_OEREFE := aRefer[2]
M->TM9_OEMEAT := SPACE(LEN(TM9->TM9_OEMEAT))
M->TM9_OE05KH := SPACE(3)
M->TM9_OE025K := SPACE(3)
M->TM9_OE1KHZ := SPACE(3)
M->TM9_OE2KHZ := SPACE(3)
M->TM9_OE3KHZ := SPACE(3)
M->TM9_OE4KHZ := SPACE(3)
M->TM9_OE6KHZ := SPACE(3)
M->TM9_OE8KHZ := SPACE(3)
M->TM9_OERESU := aResul[1]
M->TM9_REPOUS := 0
M->TM9_USURES := If(!MDTWHNSBI(),MDTUSRLOG(1),Space(12))
M->TM9_NOMUSU := Space(20)
M->TM9_ODRECF := 0
M->TM9_ODREMO := 0
M->TM9_ODREDI := 0
M->TM9_OERECF := 0
M->TM9_OEREMO := 0
M->TM9_OEREDI := 0
M->TM9_INDVIA := aVia[1]  
M->TM9_DTCALI := cTod("  /  /    ")
M->TM9_DTAFER := cTod("  /  /    ")
M->TM9_ODORIG := aOrAnormal[1]
M->TM9_OEORIG := aOrAnormal[1]
M->TM9_ODTIPE := aTipoPerda[5]
M->TM9_OETIPE := aTipoPerda[5]

M->TM9_AOD025 := .f.
M->TM9_AOD050 := .f.
M->TM9_AOD100 := .f.
M->TM9_AOD200 := .f.
M->TM9_AOD300 := .f.
M->TM9_AOD400 := .f.
M->TM9_AOD600 := .f.
M->TM9_AOD800 := .f.

M->TM9_AOE025 := .f.
M->TM9_AOE050 := .f.
M->TM9_AOE100 := .f.
M->TM9_AOE200 := .f.
M->TM9_AOE300 := .f.
M->TM9_AOE400 := .f.
M->TM9_AOE600 := .f.
M->TM9_AOE800 := .f.  

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("TM9_ODORIG")
If AllTrim(SX3->X3_RELACAO) == "1" .or. AllTrim(SX3->X3_RELACAO) == "2" .or.;
	AllTrim(SX3->X3_RELACAO) == "3"
	M->TM9_ODORIG := aOrAnormal[ Val(AllTrim(SX3->X3_RELACAO)) ]
Endif
dbSeek("TM9_OEORIG")
If AllTrim(SX3->X3_RELACAO) == "1" .or. AllTrim(SX3->X3_RELACAO) == "2"
	M->TM9_OEORIG := aOrAnormal[ Val(AllTrim(SX3->X3_RELACAO)) ]
Endif

dbSelectArea( "TM9" )
dbSetOrder( 3 )
If dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME )
     
		M->TM9_AOD025 := If(TM9->TM9_AOD025=="1",.T.,.F.)
		M->TM9_AOD050 := If(TM9->TM9_AOD050=="1",.T.,.F.)
		M->TM9_AOD100 := If(TM9->TM9_AOD100=="1",.T.,.F.)
		M->TM9_AOD200 := If(TM9->TM9_AOD200=="1",.T.,.F.)
		M->TM9_AOD300 := If(TM9->TM9_AOD300=="1",.T.,.F.)
		M->TM9_AOD400 := If(TM9->TM9_AOD400=="1",.T.,.F.)
		M->TM9_AOD600 := If(TM9->TM9_AOD600=="1",.T.,.F.)
		M->TM9_AOD800 := If(TM9->TM9_AOD800=="1",.T.,.F.)
		
		M->TM9_AOE025 := If(TM9->TM9_AOE025=="1",.T.,.F.)
		M->TM9_AOE050 := If(TM9->TM9_AOE050=="1",.T.,.F.)
		M->TM9_AOE100 := If(TM9->TM9_AOE100=="1",.T.,.F.)
		M->TM9_AOE200 := If(TM9->TM9_AOE200=="1",.T.,.F.)
		M->TM9_AOE300 := If(TM9->TM9_AOE300=="1",.T.,.F.)
		M->TM9_AOE400 := If(TM9->TM9_AOE400=="1",.T.,.F.)
		M->TM9_AOE600 := If(TM9->TM9_AOE600=="1",.T.,.F.)
		M->TM9_AOE800 := If(TM9->TM9_AOE800=="1",.T.,.F.)     
     
     M->TM9_EQPTO  := TM9->TM9_EQPTO
     M->TM9_ODMEAT := TM9->TM9_ODMEAT
     M->TM9_ODREFE := aRefer[VAL(TM9->TM9_ODREFE)]
     M->TM9_OD025K := StrA120(TM9->TM9_OD025K)
     M->TM9_OD05KH := StrA120(TM9->TM9_OD05KH)
     M->TM9_OD1KHZ := StrA120(TM9->TM9_OD1KHZ)
     M->TM9_OD2KHZ := StrA120(TM9->TM9_OD2KHZ)
     M->TM9_OD3KHZ := StrA120(TM9->TM9_OD3KHZ)
     M->TM9_OD4KHZ := StrA120(TM9->TM9_OD4KHZ)
     M->TM9_OD6KHZ := StrA120(TM9->TM9_OD6KHZ)
     M->TM9_OD8KHZ := StrA120(TM9->TM9_OD8KHZ)
     M->TM9_ODRESU := aResul[VAL(TM9->TM9_ODRESU)]
     M->TM9_OEMEAT := TM9->TM9_OEMEAT
     M->TM9_OEREFE := aRefer[VAL(TM9->TM9_OEREFE)]
     M->TM9_OE025K := StrA120(TM9->TM9_OE025K)
     M->TM9_OE05KH := StrA120(TM9->TM9_OE05KH)
     M->TM9_OE1KHZ := StrA120(TM9->TM9_OE1KHZ)
     M->TM9_OE2KHZ := StrA120(TM9->TM9_OE2KHZ)
     M->TM9_OE3KHZ := StrA120(TM9->TM9_OE3KHZ)
     M->TM9_OE4KHZ := StrA120(TM9->TM9_OE4KHZ)
     M->TM9_OE6KHZ := StrA120(TM9->TM9_OE6KHZ)
     M->TM9_OE8KHZ := StrA120(TM9->TM9_OE8KHZ)
     M->TM9_OERESU := aResul[VAL(TM9->TM9_OERESU)]
     M->TM9_REPOUS := TM9->TM9_REPOUS
     M->TM9_USURES := TM9->TM9_USURES
     M->TM9_ODRECF := TM9->TM9_ODRECF
     M->TM9_ODREMO := TM9->TM9_ODREMO
     M->TM9_ODREDI := TM9->TM9_ODREDI
     M->TM9_OERECF := TM9->TM9_OERECF
     M->TM9_OEREMO := TM9->TM9_OEREMO
     M->TM9_OEREDI := TM9->TM9_OEREDI
     M->TM9_INDVIA := aVia[VAL(TM9->TM9_INDVIA)]  
	 If lTipoPer
		If !Empty(TM9->TM9_ODTIPE)
			M->TM9_ODTIPE := aTipoPerda[VAL(TM9->TM9_ODTIPE)]
		Endif
		If !Empty(TM9->TM9_OETIPE)
			M->TM9_OETIPE := aTipoPerda[VAL(TM9->TM9_OETIPE)]
		Endif
	 Endif
     M->TM9_DTAFER := TM9->TM9_DTAFER
     M->TM9_DTCALI := TM9->TM9_DTCALI
    cIndArray := If( Empty(TM9->TM9_ODORIG), "1", TM9->TM9_ODORIG )
 	M->TM9_ODORIG := aOrAnormal[VAL(cIndArray)]
    cIndArray := If( Empty(TM9->TM9_OEORIG), "1", TM9->TM9_OEORIG )
 	M->TM9_OEORIG := aOrAnormal[VAL(cIndArray)]
Else

	//Inclusao
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("TM9_ODORIG") .and. !Empty(SX3->X3_RELACAO)
		lIncTmp   := Inclui
		Inclui    := .t.
		cIndRelac := InitPad(SX3->X3_RELACAO)
		Inclui    := lIncTmp
		If Valtype(cIndRelac) == "C"
			nIndRelac := Val(cIndRelac)
			If nIndRelac == 1 .or. nIndRelac == 2
				M->TM9_ODORIG := aOrAnormal[nIndRelac]
			Endif
		Endif
	Endif
	If dbSeek("TM9_OEORIG") .and. !Empty(SX3->X3_RELACAO)
		lIncTmp   := Inclui
		Inclui    := .t.
		cIndRelac := InitPad(SX3->X3_RELACAO)
		Inclui    := lIncTmp
		If Valtype(cIndRelac) == "C"
			nIndRelac := Val(cIndRelac)
			If nIndRelac == 1 .or. nIndRelac == 2
				M->TM9_OEORIG := aOrAnormal[nIndRelac]
			Endif
		Endif
	Endif
		
Endif

VERNOEQTO()
VERNOUSUA()
nOPCA := 0

DEFINE MSDIALOG oDlg3 TITLE OemToAnsi(cCadastro) From 6.5,0 To 34+nsize,97 OF oMainWnd

oPnl := TPanel():New( , , , oDlg3 , , , , , , , , .F. , .F. )
	oPnl:Align := CONTROL_ALIGN_ALLCLIENT
	
@ 0.3,0.5  SAY OemToAnsi(STR0031) Of oPnl//"Equipamento"

@ 0.3,5    MSGET M->TM9_EQPTO  SIZE 30,10 Picture "@!"  Valid ExistCpo("TM7",M->TM9_EQPTO);
          .AND. VERNOEQTO() F3 "TM7" HasButton Of oPnl

@ 0.3,10   SAY OemToAnsi(STR0021)  Of oPnl//"Nome"
@ 0.3,12.5   MSGET M->TM9_NOEQTO picture "@!" SIZE 120,10 When .f. Of oPnl

@ 0.3,28.5   SAY OemToAnsi("Calibracao") Of oPnl //"Calibracao"
@ 0.3,33     MSGET M->TM9_DTCALI picture "99/99/99" SIZE 45,08 When .t. HasButton Of oPnl

@ 0.3,38.5   SAY OemToAnsi("Afericao")  Of oPnl//"Afericao"
@ 0.3,42   MSGET M->TM9_DTAFER picture "99/99/99" SIZE 45,08 When .t. HasButton Of oPnl

@ 1.3,0.5  SAY OemToAnsi("Responsavel")  Of oPnl//"Responsavel"
@ 1.3,5    MSGET M->TM9_USURES SIZE 30,10 Picture "@!"  Valid ExistCpo("TMK",M->TM9_USURES) ;
          .AND. VERNOUSUA() F3 "TMK" HasButton Of oPnl

@ 1.3,10   SAY OemToAnsi("Nome") Of oPnl //"Nome"
@ 1.3,12.5 MSGET M->TM9_NOMUSU picture "@!" SIZE 120,10 When .f. Of oPnl

@ 1.3,28.5 SAY OemToAnsi("Hrs Repouso") Of oPnl //"Hrs Repouso"
@ 1.3,33   MSGET M->TM9_REPOUS  SIZE 20,10 Picture "99" Of oPnl

@ 1.3,37   SAY OemToAnsi("Via Conducao") Of oPnl //"Via Conducao"
@ 1.3,42   COMBOBOX oCbx VAR M->TM9_INDVIA ITEMS aVia SIZE 45,40 OF oPnl

@ 2.1,0 TO nli+12,23 LABEL Capital("ORELHA DIREITA") OF oPnl Color CLR_HRED //"ORELHA DIREITA"

@ 2.8,1   SAY OemToAnsi(STR0036) OF oPnl //"Meatoscopia"
@ 2.8,5   MSGET M->TM9_ODMEAT picture "@!" Valid CheckSX3("TM9_ODMEAT") ;
          SIZE 65,10 OF oPnl

@ 2.8,15  SAY OemToAnsi("Referencia") OF oPnl //"Referencia"
@ 2.8,19  COMBOBOX oCbx VAR M->TM9_ODREFE ITEMS aRefer SIZE 30,40 OF oPnl

If l025od
	@ 3.8,1.7 SAY OemToAnsi("250") OF oPnl
	@ 3.8,5   MSGET M->TM9_OD025K SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD025K) OF oPnl 
Endif

@ 4.8,1.7 SAY OemToAnsi("500") OF oPnl
@ 4.8,5   MSGET M->TM9_OD05KH SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD05KH) OF oPnl 

@ 5.8,1   SAY OemToAnsi("1.000") OF oPnl
@ 5.8,5   MSGET M->TM9_OD1KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD1KHZ)  OF oPnl

@ 06.8,1  SAY OemToAnsi("2.000") OF oPnl
@ 06.8,5  MSGET M->TM9_OD2KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD2KHZ)  OF oPnl

@ 07.8,1  SAY OemToAnsi("3.000") OF oPnl
@ 07.8,5  MSGET M->TM9_OD3KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD3KHZ)  OF oPnl

@ 08.8,1  SAY OemToAnsi("4.000") OF oPnl
@ 08.8,5  MSGET M->TM9_OD4KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD4KHZ)  OF oPnl

@ 09.8,1  SAY OemToAnsi("6.000") OF oPnl
@ 09.8,5  MSGET M->TM9_OD6KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD6KHZ)  OF oPnl

@ 10.8,1  SAY OemToAnsi("8.000") OF oPnl
@ 10.8,5  MSGET M->TM9_OD8KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OD8KHZ)  OF oPnl

@ 12.4,1  SAY OemToAnsi(STR0011)  OF oPnl//"Resultado"
@ 12.9,1  SAY OemToAnsi(STR0088)  OF oPnl //"Portaria 19"
@ 12.5,5  COMBOBOX oCbx VAR M->TM9_ODRESU ITEMS aResul SIZE 110,40 OF oPnl // PIXEL

If lTemOrig
	@ 13.9,0.8  SAY OemToAnsi(STR0065) OF oPnl //"Origem"
	@ 14.4,0.8  SAY OemToAnsi(STR0066) OF oPnl //"Anormalidade"
	@ 14,5  COMBOBOX oCbx1 VAR M->TM9_ODORIG ITEMS aOrAnormal SIZE 60,40 OF oPnl
Endif

If l025od
	@049,72 Checkbox oCheck01 Var M->TM9_AOD025 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
Endif
@062,72 Checkbox oCheck02 Var M->TM9_AOD050 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@075,72 Checkbox oCheck03 Var M->TM9_AOD100 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@088,72 Checkbox oCheck04 Var M->TM9_AOD200 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@101,72 Checkbox oCheck05 Var M->TM9_AOD300 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@114,72 Checkbox oCheck06 Var M->TM9_AOD400 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@127,72 Checkbox oCheck07 Var M->TM9_AOD600 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@140,72 Checkbox oCheck08 Var M->TM9_AOD800 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"

@ 4.8,15.8  SAY OemToAnsi(STR0038) OF oPnl //"Rec Fala"
@ 4.8,19  MSGET M->TM9_ODRECF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODRECF") OF oPnl

@ 5.8,15.5 SAY OemToAnsi(STR0039) OF oPnl //"Qt Monos"
@ 5.8,19  MSGET M->TM9_ODREMO SIZE 20,10 picture "999" Valid CheckSX3("TM9_ODREMO") OF oPnl

@ 6.8,15.5  SAY OemToAnsi(STR0040) OF oPnl //"Qt Dissil"
@ 6.8,19  MSGET M->TM9_ODREDI SIZE 20,10 picture "999" Valid CheckSX3("TM9_ODREDI") OF oPnl

//"ORELHA ESQUERDA" @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@ 2.1,24 TO nli+12,47 LABEL Capital("ORELHA ESQUERDA") OF oPnl Color CLR_HBLUE //"ORELHA ESQUERDA"

@ 2.8,25   SAY OemToAnsi(STR0036) OF oPnl //"Meatoscopia"
@ 2.8,29   MSGET M->TM9_OEMEAT picture "@!" Valid CheckSX3("TM9_OEMEAT") ;
           SIZE 65,10 OF oPnl

@ 2.8,39   SAY OemToAnsi("Referencia") OF oPnl //"Referencia"
@ 2.8,43   COMBOBOX oCbx VAR M->TM9_OEREFE ITEMS aRefer SIZE 30,40 OF oPnl

If l025oe
	@ 3.8,25.7 SAY OemToAnsi("250") OF oPnl
	@ 3.8,29   MSGET M->TM9_OE025K SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE025K) OF oPnl 
Endif

@ 4.8,25.7 SAY OemToAnsi("500") OF oPnl
@ 4.8,29   MSGEt M->TM9_OE05KH SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE05KH) OF oPnl 

@ 5.8,25   SAY OemToAnsi("1.000") OF oPnl
@ 5.8,29   MSGET M->TM9_OE1KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE1KHZ) OF oPnl 

@ 6.8,25   SAY OemToAnsi("2.000") OF oPnl
@ 6.8,29   MSGET M->TM9_OE2KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE2KHZ) OF oPnl 

@ 07.8,25  SAY OemToAnsi("3.000") OF oPnl
@ 07.8,29  MSGET M->TM9_OE3KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE3KHZ)  OF oPnl

@ 08.8,25  SAY OemToAnsi("4.000") OF oPnl
@ 08.8,29  MSGET M->TM9_OE4KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE4KHZ)  OF oPnl

@ 09.8,25  SAY OemToAnsi("6.000") OF oPnl
@ 09.8,29  MSGET M->TM9_OE6KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE6KHZ)  OF oPnl

@ 10.8,25  SAY OemToAnsi("8.000") OF oPnl
@ 10.8,29  MSGET M->TM9_OE8KHZ SIZE 30,10 Picture "999" Valid ChkDecib(M->TM9_OE8KHZ) OF oPnl 


@ 12.4,25  SAY OemToAnsi(STR0011) OF oPnl //"Resultado"
@ 12.9,25  SAY OemToAnsi(STR0088) OF oPnl //"Portaria 19"
@ 12.5,29  COMBOBOX oCbx VAR M->TM9_OERESU ITEMS aResul SIZE 110,40 OF oPnl  

If lTemOrig
	@ 13.9,24.8  SAY OemToAnsi(STR0065)OF oPnl //"Origem"
	@ 14.4,24.8  SAY OemToAnsi(STR0066)OF oPnl //"Anormalidade"
	@ 14,29  COMBOBOX oCbx2 VAR M->TM9_OEORIG ITEMS aOrAnormal SIZE 60,40 OF oPnl
Endif

If l025oe
	@049,264 Checkbox oCheck11 Var M->TM9_AOE025 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
Endif
@062,264 Checkbox oCheck12 Var M->TM9_AOE050 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@075,264 Checkbox oCheck13 Var M->TM9_AOE100 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@088,264 Checkbox oCheck14 Var M->TM9_AOE200 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@101,264 Checkbox oCheck15 Var M->TM9_AOE300 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@114,264 Checkbox oCheck16 Var M->TM9_AOE400 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@127,264 Checkbox oCheck17 Var M->TM9_AOE600 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"
@140,264 Checkbox oCheck18 Var M->TM9_AOE800 Prompt OemToAnsi(STR0141) Size 60,7 OF oPnl//"Ausente"

@ 3.8,39.8   SAY OemToAnsi(STR0038) OF oPnl //"Rec Fala"
@ 3.8,43   MSGET M->TM9_OERECF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OERECF") OF oPnl

@ 4.8,39.5 SAY OemToAnsi(STR0039) OF oPnl //"Qt Monos"
@ 4.8,43   MSGET M->TM9_OEREMO SIZE 20,10 picture "999" Valid CheckSX3("TM9_OEREMO") OF oPnl

@ 5.8,39.5 SAY OemToAnsi(STR0040) OF oPnl //"Qt Dissil"
@ 5.8,43   MSGET M->TM9_OEREDI SIZE 20,10 picture "999" Valid CheckSX3("TM9_OEREDI") OF oPnl

//@ 178+nsize1,155 BUTTON oCalcResult Prompt "&Calcular Resultados" SIZE 60,12 PIXEL ACTION RESULT120() OF oPnl //"&Calcular Resultados"

NgPopUp(asMenu,@oMenu3)                                 
oPnl:bRClicked:= { |o,x,y| oMenu3:Activate(x,y,oPnl)}

If nOpcx == 2
	oPnl:Disable() 
EndIf

ACTIVATE MSDIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{||nopca:=1,If(!NGC0TUDOK(),nOPCAO := 0,oDlg3:End())},{||oDlg3:End()},,aButtons) CENTERED

If nOPCA == 1 .AND. nOpcx <> 2

	If ExistBlock("VMDT120P")
		ExecBlock("VMDT120P",.F.,.F.)
	Endif

   dbSelectArea( "TM9" )
   dbSetOrder( 3 )
   If !dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME )
      RecLock("TM9",.T.)
      TM9->TM9_FILIAL := xFilial("TM9")
      TM9->TM9_NUMFIC := cNUMFIC
      TM9->TM9_DTPROG := dDTPROG
      TM9->TM9_HRPROG := cHRPROG
      TM9->TM9_EXAME  := cEXAME
   Else
      RecLock("TM9",.F.) // altera
   Endif

   TM9->TM9_EQPTO  := M->TM9_EQPTO
   TM9->TM9_ODMEAT := M->TM9_ODMEAT
   TM9->TM9_ODREFE := M->TM9_ODREFE
   TM9->TM9_OD025K := If(Empty(M->TM9_OD025K),-1,Val(M->TM9_OD025K))
   TM9->TM9_OD05KH := If(Empty(M->TM9_OD05KH),-1,Val(M->TM9_OD05KH))
   TM9->TM9_OD1KHZ := If(Empty(M->TM9_OD1KHZ),-1,Val(M->TM9_OD1KHZ))
   TM9->TM9_OD2KHZ := If(Empty(M->TM9_OD2KHZ),-1,Val(M->TM9_OD2KHZ))
   TM9->TM9_OD3KHZ := If(Empty(M->TM9_OD3KHZ),-1,Val(M->TM9_OD3KHZ))
   TM9->TM9_OD4KHZ := If(Empty(M->TM9_OD4KHZ),-1,Val(M->TM9_OD4KHZ))
   TM9->TM9_OD6KHZ := If(Empty(M->TM9_OD6KHZ),-1,Val(M->TM9_OD6KHZ))
   TM9->TM9_OD8KHZ := If(Empty(M->TM9_OD8KHZ),-1,Val(M->TM9_OD8KHZ))
   TM9->TM9_ODRESU := M->TM9_ODRESU
   TM9->TM9_OEMEAT := M->TM9_OEMEAT
   TM9->TM9_OEREFE := M->TM9_OEREFE
   TM9->TM9_OE025K := If(Empty(M->TM9_OE025K),-1,Val(M->TM9_OE025K))
   TM9->TM9_OE05KH := If(Empty(M->TM9_OE05KH),-1,Val(M->TM9_OE05KH))
   TM9->TM9_OE1KHZ := If(Empty(M->TM9_OE1KHZ),-1,Val(M->TM9_OE1KHZ))
   TM9->TM9_OE2KHZ := If(Empty(M->TM9_OE2KHZ),-1,Val(M->TM9_OE2KHZ))
   TM9->TM9_OE3KHZ := If(Empty(M->TM9_OE3KHZ),-1,Val(M->TM9_OE3KHZ))
   TM9->TM9_OE4KHZ := If(Empty(M->TM9_OE4KHZ),-1,Val(M->TM9_OE4KHZ))
   TM9->TM9_OE6KHZ := If(Empty(M->TM9_OE6KHZ),-1,Val(M->TM9_OE6KHZ))
   TM9->TM9_OE8KHZ := If(Empty(M->TM9_OE8KHZ),-1,Val(M->TM9_OE8KHZ))
   TM9->TM9_OERESU := M->TM9_OERESU
   TM9->TM9_REPOUS := M->TM9_REPOUS
   TM9->TM9_USURES := M->TM9_USURES
   TM9->TM9_ODRECF := M->TM9_ODRECF
   TM9->TM9_ODREMO := M->TM9_ODREMO
   TM9->TM9_ODREDI := M->TM9_ODREDI
   TM9->TM9_OERECF := M->TM9_OERECF
   TM9->TM9_OEREMO := M->TM9_OEREMO
   TM9->TM9_OEREDI := M->TM9_OEREDI
   TM9->TM9_INDVIA := M->TM9_INDVIA      
   TM9->TM9_DTAFER := M->TM9_DTAFER
   TM9->TM9_DTCALI := M->TM9_DTCALI
 	TM9->TM9_ODORIG := M->TM9_ODORIG
 	TM9->TM9_OEORIG := M->TM9_OEORIG
   If lTipoPer
		TM9->TM9_ODTIPE := M->TM9_ODTIPE
		TM9->TM9_OETIPE := M->TM9_OETIPE
   Endif

	TM9->TM9_AOD025 := If(M->TM9_AOD025,"1","2")
	TM9->TM9_AOD050 := If(M->TM9_AOD050,"1","2")
	TM9->TM9_AOD100 := If(M->TM9_AOD100,"1","2")
	TM9->TM9_AOD200 := If(M->TM9_AOD200,"1","2")
	TM9->TM9_AOD300 := If(M->TM9_AOD300,"1","2")
	TM9->TM9_AOD400 := If(M->TM9_AOD400,"1","2")
	TM9->TM9_AOD600 := If(M->TM9_AOD600,"1","2")
	TM9->TM9_AOD800 := If(M->TM9_AOD800,"1","2")
	
	TM9->TM9_AOE025 := If(M->TM9_AOE025,"1","2")
	TM9->TM9_AOE050 := If(M->TM9_AOE050,"1","2")
	TM9->TM9_AOE100 := If(M->TM9_AOE100,"1","2")
	TM9->TM9_AOE200 := If(M->TM9_AOE200,"1","2")
	TM9->TM9_AOE300 := If(M->TM9_AOE300,"1","2")
	TM9->TM9_AOE400 := If(M->TM9_AOE400,"1","2")
	TM9->TM9_AOE600 := If(M->TM9_AOE600,"1","2")
	TM9->TM9_AOE800 := If(M->TM9_AOE800,"1","2")

   MSUNLOCK("TM9")
   RestArea(aAreaTM5)

   //Altera data de Resultado
   ALTDTRES(.T.,lTemOrig)
   
   Do Case
   		Case Substr(M->TM9_ODREFE,1,1) == "2" 
   			If Substr(M->TM9_ODRESU,1,1) == "2"   .OR.;
			   Substr(M->TM9_ODRESU,1,1) == "4"   .OR.;
			   Substr(M->TM9_ODRESU,1,1) == "5"
					lPCA := .T.						    
   			EndIf
   		Case Substr(M->TM9_OEREFE,1,1) == "2"
     		If Substr(M->TM9_OERESU,1,1) == "2"   .OR.;
			   Substr(M->TM9_OERESU,1,1) == "4"   .OR.;
			   Substr(M->TM9_OERESU,1,1) == "5"
					lPCA := .T.						    
   			EndIf		
   EndCase

	If lPCA
		If MsgYesNo(STR0068) //"Deseja ir à tela de Programa de Saúde?"
			cPrograma := "MDTA110"
			PROGSAUDE()
			cPrograma := "MDTA120"
		EndIf
	EndIf   

Endif

Return .T.           
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RESULT120    ³ Autor ³Denis Hyroshi de Souza ³ Data ³14/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o resultado do exame conforme as frequencias           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ _RESULT120()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .F.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function _RESULT120()                                                     

Local nMaior, nMenor  
Local lRight := .f., lLeft := .f.

//Caso o limiar seja Ausente, ajusta o valor para calcular corretamente
Local t_OD025K := If("A" $ M->TM9_OD025K, "130", M->TM9_OD025K) 
Local t_OD05KH := If("A" $ M->TM9_OD05KH, "130", M->TM9_OD05KH) 
Local t_OD1KHZ := If("A" $ M->TM9_OD1KHZ, "130", M->TM9_OD1KHZ)
Local t_OD2KHZ := If("A" $ M->TM9_OD2KHZ, "130", M->TM9_OD2KHZ)
Local t_OD3KHZ := If("A" $ M->TM9_OD3KHZ, "130", M->TM9_OD3KHZ)
Local t_OD4KHZ := If("A" $ M->TM9_OD4KHZ, "130", M->TM9_OD4KHZ)
Local t_OD6KHZ := If("A" $ M->TM9_OD6KHZ, "130", M->TM9_OD6KHZ)
Local t_OD8KHZ := If("A" $ M->TM9_OD8KHZ, "130", M->TM9_OD8KHZ)

Local t_OE05KH := If("A" $ M->TM9_OE05KH, "130", M->TM9_OE05KH)
Local t_OE025K := If("A" $ M->TM9_OE025K, "130", M->TM9_OE025K)
Local t_OE1KHZ := If("A" $ M->TM9_OE1KHZ, "130", M->TM9_OE1KHZ)
Local t_OE2KHZ := If("A" $ M->TM9_OE2KHZ, "130", M->TM9_OE2KHZ)
Local t_OE3KHZ := If("A" $ M->TM9_OE3KHZ, "130", M->TM9_OE3KHZ)
Local t_OE4KHZ := If("A" $ M->TM9_OE4KHZ, "130", M->TM9_OE4KHZ)
Local t_OE6KHZ := If("A" $ M->TM9_OE6KHZ, "130", M->TM9_OE6KHZ)
Local t_OE8KHZ := If("A" $ M->TM9_OE8KHZ, "130", M->TM9_OE8KHZ)

aSeqOD := {}  
aSeqOE := {}

//msgalert("entrei")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo CLINICO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
//aClinico := {"1-Requer Interpretação","2-Normal","3-Surdez Leve","4-Surdez Moderada","5-Surdez Severa","6-Surdez Profunda","7-Surdez Total"}
//Orelha Direita	

nMedia := (Val(t_OD05KH)+Val(t_OD1KHZ)+Val(t_OD2KHZ)) / 3

If nMedia <= 25
	M->TM9_ODCLIN := aClinico[2]
ElseIf nMedia <= 40
	M->TM9_ODCLIN := aClinico[3]
ElseIf nMedia <= 55
	M->TM9_ODCLIN := aClinico[4]
ElseIf nMedia <= 70
	M->TM9_ODCLIN := aClinico[5]
ElseIf nMedia <= 90
	M->TM9_ODCLIN := aClinico[6]
Else
	M->TM9_ODCLIN := aClinico[7]
Endif

//Orelha Esquerda	
nMedia := (Val(t_OE05KH)+Val(t_OE1KHZ)+Val(t_OE2KHZ)) / 3
If nMedia <= 25
	M->TM9_OECLIN := aClinico[2]
ElseIf nMedia <= 40
	M->TM9_OECLIN := aClinico[3]
ElseIf nMedia <= 55
	M->TM9_OECLIN := aClinico[4]
ElseIf nMedia <= 70
	M->TM9_OECLIN := aClinico[5]
ElseIf nMedia <= 90
	M->TM9_OECLIN := aClinico[6]
Else
	M->TM9_OECLIN := aClinico[7]
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo INSS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
//aINSS := {"1-Requer Interpretação","2-Normal","3-Redução em Grau Mínimo","4-Redução em Grau Médio","5-Redução em Grau Máximo","6-Perda de Audição"}
//Orelha Direita
nMedia := (Val(t_OD05KH)+Val(t_OD1KHZ)+Val(t_OD2KHZ)) / 3
If nMedia <= 30
	M->TM9_ODINSS := aINSS[2] //Normal
Elseif nMedia <= 50
	M->TM9_ODINSS := aINSS[3] //Reducao em Grau Minimo
Elseif nMedia <= 70
	M->TM9_ODINSS := aINSS[4] //Reudcao em Grau Medio
Elseif nMedia <= 90
	M->TM9_ODINSS := aINSS[5] //Reducao em Grau Maximo
Else
	M->TM9_ODINSS := aINSS[6] //Perda da audicao
Endif 

//Orelha Esquerda
nMedia := (Val(t_OE05KH)+Val(t_OE1KHZ)+Val(t_OE2KHZ)) / 3
If nMedia <= 30
	M->TM9_OEINSS := aINSS[2] //Normal
Elseif nMedia <= 50
	M->TM9_OEINSS := aINSS[3] //Reducao em Grau Minimo
Elseif nMedia <= 70
	M->TM9_OEINSS := aINSS[4] //Reudcao em Grau Medio
Elseif nMedia <= 90
	M->TM9_OEINSS := aINSS[5] //Reducao em Grau Maximo
Else
	M->TM9_OEINSS := aINSS[6] //Perda da audicao
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³Portaria 19³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ

If Substr(M->TM9_ODREFE,1,1) == "2" .or.;
   Substr(M->TM9_OEREFE,1,1) == "2"
	nRecno := Recno()
	NG120AUDIO()    //Recolhe informacoes do exame referencial
	Dbselectarea("TM9")
	Dbsetorder(1)
	Dbgoto(nRecno)
Endif

If Substr(M->TM9_ODREFE,1,1) == "2" //Orelha Direita - Sequencial  
	If Len(aSeqOD) > 0
		//SUGESSTIVO DE DESENCADEAMENTO  
		If (aSeqOD[1][1] <= 25) .and. (aSeqOD[1][2] <= 25) .and. (aSeqOD[1][3] <= 25) .and. (aSeqOD[1][4] <= 25) .and.;
		 (aSeqOD[1][5] <= 25) .and. (aSeqOD[1][6] <= 25) .and. (aSeqOD[1][7] <= 25) .and. (aSeqOD[1][8] <= 25)
			If ((Val(t_OD3KHZ)+Val(t_OD4KHZ)+Val(t_OD6KHZ))/3) >= (((aSeqOD[1][5]+aSeqOD[1][6]+aSeqOD[1][7])/3)+10)
				M->TM9_ODRESU := aResul[5]
				lRight := .t.
			Elseif (Val(t_OD3KHZ) >= aSeqOD[1][5]+15) .or. (Val(t_OD4KHZ) >= aSeqOD[1][6]+15) .or.;
				(Val(t_OD6KHZ) >= aSeqOD[1][7]+15)
			
				M->TM9_ODRESU := aResul[5]
				lRight := .t.
		 	Endif                  		 	
		//SUGESSTIVO DE AGRAVAMENTO
		Elseif (aSeqOD[1][5] > 25) .or. (aSeqOD[1][6] > 25) .or. (aSeqOD[1][7] > 25)
			nMaior := VALMAXMIN({aSeqOD[1][5],aSeqOD[1][6],aSeqOD[1][7]}) 
			nMenor := VALMAXMIN({aSeqOD[1][1],aSeqOD[1][2],aSeqOD[1][3],aSeqOD[1][4],aSeqOD[1][8]})
			If nMaior > nMenor
				If ((Val(t_OD3KHZ)+Val(t_OD4KHZ)+Val(t_OD6KHZ))/3) >= (((aSeqOD[1][5]+aSeqOD[1][6]+aSeqOD[1][7])/3)+15) .or. ;
				   ((Val(t_OD05KH)+Val(t_OD1KHZ)+Val(t_OD2KHZ))/3) >= (((aSeqOD[1][2]+aSeqOD[1][3]+aSeqOD[1][4])/3)+15)
				   
					M->TM9_ODRESU := aResul[6]
					lRight := .t.
				Elseif (Val(t_OD025K) >= aSeqOD[1][1]+15) .or. (Val(t_OD05KH) >= aSeqOD[1][2]+15) .or.;
						(Val(t_OD1KHZ) >= aSeqOD[1][3]+15) .or. (Val(t_OD2KHZ) >= aSeqOD[1][4]+15) .or.;
						(Val(t_OD3KHZ) >= aSeqOD[1][5]+15) .or. (Val(t_OD4KHZ) >= aSeqOD[1][6]+15) .or.;
						(Val(t_OD6KHZ) >= aSeqOD[1][7]+15) .or. (Val(t_OD8KHZ) >= aSeqOD[1][8]+15)
	
					M->TM9_ODRESU := aResul[6]
					lRight := .t.
			 	Endif      
			Endif	
		Endif	
	Endif	
Endif

If Substr(M->TM9_OEREFE,1,1) == "2" //Orelha Esquerda - Sequencial  
	If Len(aSeqOE) > 0
		//SUGESSTIVO DE DESENCADEAMENTO  
		If (aSeqOE[1][1] <= 25) .and. (aSeqOE[1][2] <= 25) .and. (aSeqOE[1][3] <= 25) .and. (aSeqOE[1][4] <= 25) .and.;
		 (aSeqOE[1][5] <= 25) .and. (aSeqOE[1][6] <= 25) .and. (aSeqOE[1][7] <= 25) .and. (aSeqOE[1][8] <= 25)
			If ((Val(t_OE3KHZ)+Val(t_OE4KHZ)+Val(t_OE6KHZ))/3) >= (((aSeqOE[1][5]+aSeqOE[1][6]+aSeqOE[1][7])/3)+10)
				M->TM9_OERESU := aResul[5]
				lLeft := .t.
			Elseif (Val(t_OE3KHZ) >= aSeqOE[1][5]+15) .or. (Val(t_OE4KHZ) >= aSeqOE[1][6]+15) .or.;
				(Val(t_OE6KHZ) >= aSeqOE[1][7]+15)
			
				M->TM9_OERESU := aResul[5]
				lLeft := .t.
		 	Endif                  		 	
		//SUGESSTIVO DE AGRAVAMENTO
		Elseif (aSeqOE[1][5] > 25) .or. (aSeqOE[1][6] > 25) .or. (aSeqOE[1][7] > 25)
			nMaior := VALMAXMIN({aSeqOE[1][5],aSeqOE[1][6],aSeqOE[1][7]}) 
			nMenor := VALMAXMIN({aSeqOE[1][1],aSeqOE[1][2],aSeqOE[1][3],aSeqOE[1][4],aSeqOE[1][8]})
			If nMaior > nMenor
				If ((Val(t_OE3KHZ)+Val(t_OE4KHZ)+Val(t_OE6KHZ))/3) >= (((aSeqOE[1][5]+aSeqOE[1][6]+aSeqOE[1][7])/3)+15) .or. ;
				   ((Val(t_OE05KH)+Val(t_OE1KHZ)+Val(t_OE2KHZ))/3) >= (((aSeqOE[1][2]+aSeqOE[1][3]+aSeqOE[1][4])/3)+15)
				   
					M->TM9_OERESU := aResul[6]
					lLeft := .t.
				Elseif (Val(t_OE025K) >= aSeqOE[1][1]+15) .or. (Val(t_OE05KH) >= aSeqOE[1][2]+15) .or.;
						(Val(t_OE1KHZ) >= aSeqOE[1][3]+15) .or. (Val(t_OE2KHZ) >= aSeqOE[1][4]+15) .or.;
						(Val(t_OE3KHZ) >= aSeqOE[1][5]+15) .or. (Val(t_OE4KHZ) >= aSeqOE[1][6]+15) .or.;
						(Val(t_OE6KHZ) >= aSeqOE[1][7]+15) .or. (Val(t_OE8KHZ) >= aSeqOE[1][8]+15)
	
					M->TM9_OERESU := aResul[6]
					lLeft := .t.
			 	Endif      
			Endif	
		Endif	
	Endif	
Endif

If !lRight //Orelha Direita - Referencia
	M->TM9_ODRESU := aResul[4]
	
	If (Val(t_OD025K) <= 25) .and. (Val(t_OD05KH) <= 25) .and. (Val(t_OD1KHZ) <= 25) .and.;
		(Val(t_OD2KHZ) <= 25) .and. (Val(t_OD3KHZ) <= 25) .and. (Val(t_OD4KHZ) <= 25) .and.;	
		(Val(t_OD6KHZ) <= 25) .and. (Val(t_OD8KHZ) <= 25)
		
		M->TM9_ODRESU := aResul[2]	
	Elseif (Val(t_OD3KHZ) > 25) .or. (Val(t_OD4KHZ) > 25) .or. (Val(t_OD6KHZ) > 25)
		nMaior := VALMAXMIN({Val(t_OD3KHZ),Val(t_OD4KHZ),Val(t_OD6KHZ)}) 
		nMenor := VALMAXMIN({Val(t_OD025K),Val(t_OD05KH),Val(t_OD1KHZ),Val(t_OD2KHZ),Val(t_OD8KHZ)})
		If nMaior > nMenor
			M->TM9_ODRESU := aResul[3]
		Endif
    Endif
Endif
If !lLeft //Orelha Esquerda - Referencia
	M->TM9_OERESU := aResul[4]
	
	If (Val(t_OE025K) <= 25) .and. (Val(t_OE05KH) <= 25) .and. (Val(t_OE1KHZ) <= 25) .and.;
		(Val(t_OE2KHZ) <= 25) .and. (Val(t_OE3KHZ) <= 25) .and. (Val(t_OE4KHZ) <= 25) .and.;	
		(Val(t_OE6KHZ) <= 25) .and. (Val(t_OE8KHZ) <= 25)
		
		M->TM9_OERESU := aResul[2]	
	Elseif (Val(t_OE3KHZ) > 25) .or. (Val(t_OE4KHZ) > 25) .or. (Val(t_OE6KHZ) > 25)
		nMaior := VALMAXMIN({Val(t_OE3KHZ),Val(t_OE4KHZ),Val(t_OE6KHZ)}) 
		nMenor := VALMAXMIN({Val(t_OE025K),Val(t_OE05KH),Val(t_OE1KHZ),Val(t_OE2KHZ),Val(t_OE8KHZ)})
		If nMaior > nMenor
			M->TM9_OERESU := aResul[3]
		Endif
    Endif
Endif                             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula as Medias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fAvgCalc()

MDT120VRES(M->TM9_ODRESU,M->TM9_OERESU) //Atualiza campo M->TM5_INDRES

lRefresh := .t.
Return .f.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CheckDB  ³ Autor ³ Denis H. de Souza     ³ Data ³18/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o valor relacionado com a posicao da indice da vetor³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CheckDB(nOdecib,lOssea)

Local nMaxOssea := 70
Local nParam := 0
Default lOssea := .F.

If lOssea

	If Empty(nOdecib)
		return .t.
	Endif	
	If "A  " == nOdecib
		Return .T.	
	Endif
	
	nParam := GETMV("MV_MDTOSSE")
	If nParam > 0
		nMaxOssea := nParam
	Endif
	
	If aSCAN( aDICBS, { |x| AllTrim(Str(x)) == AllTrim(nOdecib) }) > 0
		If Val(nOdecib) > nMaxOssea
			msginfo(STR0103 + AllTrim(STR(nMaxOssea)) + ".")  //"O valor máximo para a via óssea é "
			Return .F.
		Endif
		Return .T.
	Else
		msginfo(STR0042+chr(13)+chr(13)+"-10, -5, 0, 5, 10, 15, 20, 25, 30,"+chr(13); //"Valores aceitos:"
	                                   +"35, 40, 45, 50, 55, 60, 65, 70, 75,"+chr(13);
	                                   +"80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130."+chr(13)+chr(13);
	                                   +"Digite a letra A caso a audibilidade seja ausente.","Valor incorreto") //"Digite a letra A caso a audibilidade seja ausente."//"Valor incorreto"
		Return .F.
	Endif		

Else

	If Empty(nOdecib)
		return .t.
	Endif	
	If "A  " == nOdecib
		Return .T.	
	Endif
	If aSCAN( aDICBS, { |x| AllTrim(Str(x)) == AllTrim(nOdecib) }) > 0
		Return .T.
	Else
		msginfo(STR0042+chr(13)+chr(13)+"-10, -5, 0, 5, 10, 15, 20, 25, 30,"+chr(13); //"Valores aceitos:"
	                                   +"35, 40, 45, 50, 55, 60, 65, 70, 75,"+chr(13);
	                                   +"80, 85, 90, 95, 100, 105, 110, 115, 120, 125, 130."+chr(13)+chr(13);
	                                   +"Digite a letra A caso a audibilidade seja ausente.","Valor incorreto") //"Digite a letra A caso a audibilidade seja ausente."//"Valor incorreto"
		Return .F.
	Endif

Endif

Return .F.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AUDITUDOK    ³ Autor ³ Andre Perez Alvarez   ³ Data ³26/05/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia final                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AUDITUDOK()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function AUDITUDOK(lUpdMdt87)
Local lRet
Default lUpdMdt87 := .F.

If Empty(M->TM5_DTRESU) .OR. Empty(M->TM9_EQPTO) .OR. Empty(M->TM9_DTAFER) .OR.; 
   Empty(M->TM9_USURES)
		HELP(" ",1,"OBRIGAT")
		Return .F.
Endif

If lUpdMdt87
	cTxtOre := ""
	If Val(M->TM9_ODLMIN) > Val(M->TM9_ODLMAX)
		cTxtOre := "Via Aerea" + " - " + "Orelha Direita"
	ElseIf Val(M->TM9_OELMIN) > Val(M->TM9_OELMAX)
		cTxtOre := "Via Aerea" + " - " + "Orelha Esquerda"
	ElseIf Val(M2_ODLMIN) > Val(M2_ODLMAX)
		cTxtOre := "Via Óssea" + " - " + "Orelha Direita"
	ElseIf Val(M2_OELMIN) > Val(M2_OELMAX)
		cTxtOre := "Via Óssea" + " - " + "Orelha Esquerda"
	Endif
	If !Empty(cTxtOre)
		Msginfo("O Limite Máximo não pode ser menor que o Limite Mínimo.",cTxtOre) //"O Limite Máximo não pode ser menor que o Limite Mínimo."
		Return .F.
	Endif
Endif

/*Verifica se o Resultado foi Calculado*/
//lRet := MDT120EXCL()
lRet := .t.

Return lRet 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VNomeUsu  ³ Autor ³ Andre Perez Alvarez   ³ Data ³12/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra o nome do Usuario                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function VNomeUsu(cCod)

DbSelectArea("TMK")
DbSetOrder(1)
DbSeek(cFilTMK+cCod)
M->TM9_NOMUSU := TMK->TMK_NOMUSU
	
Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NOEQUIP   ³ Autor ³ Andre Perez Alvarez   ³ Data ³13/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra o nome do equipamento                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function NOEQUIP1()

Local nRecno := RECNO()
Local cAlias := ALIAS()
Local nIndex := INDEXORD()

DbSelectArea("TM7")
DbSetOrder(1)
DbSeek(cFilTM7+M->TM9_EQPTO)
M->TM9_NOEQTO := TM7->TM7_NOEQTO   
M->TM9_DTCALI := TM7->TM7_DTCALI
M->TM9_DTAFER := TM7->TM7_DTAFER   

DbSelectArea("TM9")
DbSetOrder(3)  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
If !DbSeek(cFilTM9+cNUMFIC+dtos(dDTPROG)+cHRPROG+cEXAME+"1")
	M->TM9_DTCALI := TM7->TM7_DTCALI
	M->TM9_DTAFER := TM7->TM7_DTAFER 
Else
	If M->TM9_EQPTO != TM9->TM9_EQPTO
		M->TM9_DTCALI := TM7->TM7_DTCALI
		M->TM9_DTAFER := TM7->TM7_DTAFER 
	Else      
		M->TM9_DTCALI := TM9->TM9_DTCALI
		M->TM9_DTAFER := TM9->TM9_DTAFER 
		If Empty(TM9->TM9_DTCALI) .and. Empty(TM9->TM9_DTAFER)
			M->TM9_DTCALI := TM7->TM7_DTCALI
			M->TM9_DTAFER := TM7->TM7_DTAFER 
		Endif  
	Endif
Endif

Dbselectarea(cAlias)
Dbsetorder(nIndex)
Dbgoto(nRecno)

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NOCODIGO  ³ Autor ³ Andre Perez Alvarez   ³ Data ³13/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra o nome do equipamento                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function NOCODIGO()

Local nRecno := RECNO()
Local cAlias := ALIAS()
Local nIndex := INDEXORD()

DbSelectArea("TMU")
DbSetOrder(1)  
If dbSeek(xFilial("TMU")+M->TM5_CODRES)
	M->TM5_RESULT := TMU->TMU_RESULT
Endif

Dbselectarea(cAlias)
Dbsetorder(nIndex)
Dbgoto(nRecno)

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³STRMED120 ³ Autor ³ Andre Perez Alvarez   ³ Data ³10/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os valores dos limiares de forma correta             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LimiarDB(cCampo)

Local nDecib := 0

If Empty(cCampo)
	nDecib := -1
Elseif "A" $ cCampo
	nDecib := -2
Else	
	nDecib := Val(cCampo)
Endif

Return nDecib
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³STRMED120 ³ Autor ³ Andre Perez Alvarez   ³ Data ³10/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function STRPONTO(cCampo)

Local cTexto := AllTrim(cCampo)
Local nLen := Len(cTexto)

If nLen == 6
	cTexto := Transform(cTexto,Trim("999.99"))
Elseif nLen == 5
	cTexto := Transform(cTexto,Trim("99.99"))
Elseif nLen == 4
	cTexto := Transform(cTexto,Trim("9.99"))
Elseif !Empty(cTexto)
	cTexto := Transform(cTexto,Trim("999.99"))
Endif

Return Val(cTexto)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT120VRES   ³ Autor ³ Denis                 ³ Data ³23/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera o Ind. Resultado a partir do resultado Portaria 19      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function MDT120VRES(cTM9_ODRESU,cTM9_OERESU)

If Substr(cTM9_ODRESU,1,1) >= Substr(cTM9_OERESU,1,1)
	M->TM5_INDRES := If( Substr(cTM9_ODRESU,1,1) $ "1/2" , aCodRes[1] , aCodRes[2] )
Else
	M->TM5_INDRES := If( Substr(cTM9_OERESU,1,1) $ "1/2" , aCodRes[1] , aCodRes[2] )
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ _ALTDTRES    ³ Autor ³ Andre E. Perez Alvarez³ Data ³03/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera a data e o tipo de resultado do exame ( TM5 )           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ _ALTDTRES()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120/INAGA120/INQUA120/AUDIO120                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function _ALTDTRES(lImpRel)
Local aCodFat := {"1-Sim","2-Nao","3-Externo"," "}//SIM##NAO##"Externo"
Local lContratoOK := .f.
//Local nSizeCli := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))

Default lImpRel := .t.

If lSigaMdtps
	Private M->TM5_VALFAT := TM5->TM5_VALFAT
	Private M->TM5_INDFAT := aCodFat[VAL(If(Empty(TM5->TM5_INDFAT),"2",TM5->TM5_INDFAT))]
	Private M->TM5_DTFAT  := TM5->TM5_DTFAT

	lContratoOK := MdtTemTOL(/*Cliente*/,/*Loja*/,TM5->TM5_EXAME,.F.)
	If lContratoOK //Valida se tem contrato
		M->TM5_VALFAT := TOM->TOM_VALOR
	Endif
Endif

dbSelectArea("TM5")
If TM5->(!eof()) .AND. TM5->(!bof())
	cEXAREF := TM9->TM9_ODREFE
	cINDAGR := If(TM9->TM9_ODRESU == "6" .or. TM9->TM9_ODRESU == "7","1","2") //Sugestivo de Agravamento ou Perda de Audicao -> (Agravamento = Sim)
	cORIAGR := TM9->TM9_ODORIG
	cRESULT := If(TM9->TM9_ODRESU $ "1/2" ,"1","2")
	If TM9->TM9_OERESU > TM9->TM9_ODRESU
		cEXAREF := TM9->TM9_OEREFE
		cINDAGR := If(TM9->TM9_OERESU == "6" .or. TM9->TM9_OERESU == "7","1","2") //Sugestivo de Agravamento ou Perda de Audicao -> (Agravamento = Sim)
		cORIAGR := TM9->TM9_OEORIG
		cRESULT := If(TM9->TM9_OERESU $ "1/2" ,"1","2")
	Endif
    RecLock("TM5",.F.)			
	TM5->TM5_DTRESU := M->TM5_DTRESU
	TM5->TM5_CODRES	:= M->TM5_CODRES 
	TM5->TM5_DESRES	:= M->TM5_DESRES 
	TM5->TM5_OBSERV	:= M->TM5_OBSERV
	TM5->TM5_EXAREF := cEXAREF
	TM5->TM5_INDAGR := cINDAGR
	TM5->TM5_ORIAGR := cORIAGR
	TM5->TM5_INDRES := M->TM5_INDRES
	If lSigaMdtps
		If Empty(TM5->TM5_DTINCL) .or. Empty(TM5->TM5_HRINCL)
			TM5->TM5_DTINCL := dDatabase
			TM5->TM5_HRINCL := Time()
			TM5->TM5_USUDIG := cUserName
		Endif
	Endif
	MSUNLOCK("TM5")
Endif

If lImpRel
	If msgYESNO(STR0104) //"Imprimir Relatório de Exame Auditivo? "
		MDTREXA()
	Endif
Endif

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³STRMED120 ³ Autor ³ Andre Perez Alvarez   ³ Data ³10/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra os valores dos limiares de forma correta            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function STRMED120(cCampo)

Local cTexto 
Local nLen 

If ValType(cCampo) == "N"
	cTexto := AllTrim(Str(cCampo))
Else
	cTexto := cCampo	
Endif

nLen := Len(cTexto)

If nLen == 6
	cTexto := Transform(cCampo,Trim("@E 999.99"))
Elseif nLen == 5
	cTexto := Transform(cCampo,Trim("@E 99.99"))
Elseif nLen == 4
	cTexto := Transform(cCampo,Trim("@E 9.99"))
Elseif !Empty(cTexto)
	cTexto := Transform(cCampo,Trim("@E 999.99"))
Endif

Return cTexto
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDT120Leg ³ Autor ³ Denis Hyroshi de Souza³ Data ³05/04/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Cria uma janela contendo a legenda da mBrowse               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDT120Leg                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDT120Leg()
IF Type( "cCadastro" ) == "U"
	Private cCadastro := STR0142//"Legenda"
EndIF
BrwLegenda(	OemToAnsi(cCadastro)						,;
			OemToAnsi( STR0142 )						,;//"Legenda"
			{;
				{"BR_VERDE"		,OemToAnsi(STR0143)}	,;//"Não Realizado - A vencer"
				{"BR_VERMELHO"	,OemToAnsi(STR0144)}	,;//"Não Realizado - Vencido"
				{"BR_AZUL"		,OemToAnsi(STR0145)}})//"Realizado"
Return(.T.)
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³fNG120Cor ³ Autor ³ Denis Hyroshi de Souza³ Data ³05/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Retorna matriz com as condicoes para a legenda              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ fNG120Cor                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fNG120Cor()
Local aCores	:=	{ { "!Empty(TM5->TM5_DTRESU)"		, "BR_AZUL"		},;
					  { "TM5->TM5_DTPROG <  dDataBase"	, "BR_VERMELHO"	},;
					  { "TM5->TM5_DTPROG >= dDataBase"	, "BR_VERDE"	}}
Return(aCores)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT120GTOU³ Autor ³Elisangela Costa       ³ Data ³30/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava TOU relacionado                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDT120GTOU()  
Local aArea := GetArea()
Local cCLIENTE, cLOJACLI

cCLIENTE := TM0->TM0_CLIENT
cLOJACLI := TM0->TM0_LOJA
 
If !Empty(TM5->TM5_FORNEC)
   DbSelectArea("TOU")
   DbSetOrder(01)
   If !DbSeek(xFilial("TOU")+TM5->TM5_FORNEC+TM5->TM5_LOJA+cCLIENTE+cLOJACLI)
      RecLock("TOU",.T.)
      TOU->TOU_FILIAL := xFilial("TOU")
      TOU->TOU_FORNEC := TM5->TM5_FORNEC
      TOU->TOU_LOJAF  := TM5->TM5_LOJA
      TOU->TOU_CLIENT := cCLIENTE
      TOU->TOU_LOJAC  := cLOJACLI  
      MSUNLOCK("TOU")
   EndIf
EndIf    
RestArea(aArea)  
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³RESANT120  ºAutor  Roger Rodrigues     º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca informações dos exames realizados anteriormente      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                  
Static Function RESANT120()
Local aArea := GetArea()      
Local oDlgF,oFont
Local lAusente3 := .F., lAusente5 := .F.
Private lSigaMdtRl11 := If( NGCADICBASE("TQW_FILIAL","A","TQW",.F.), .f., .t.)

If lSigaMdtRl11
	
	aDBF := {}
	AADD(aDBF,{ "DTRESU" , "D" ,10, 0 })
	AADD(aDBF,{ "ODRESU" , "C" ,40, 0 })
	AADD(aDBF,{ "ODMED5" , "N" ,07, 2 })
	AADD(aDBF,{ "ODMED3" , "N" ,07, 2 })
	AADD(aDBF,{ "ODREFE" , "C" ,08, 0 })
	AADD(aDBF,{ "OERESU" , "C" ,40, 0 })
	AADD(aDBF,{ "OEMED5" , "N" ,07, 2 })
	AADD(aDBF,{ "OEMED3" , "N" ,07, 2 })
	AADD(aDBF,{ "OEREFE" , "C" ,08, 0 })
	AADD(aDBF,{ "INDVIA" , "C" ,20, 0 })

	cAliasTRB := GetNextAlias()
	cArqTrab := CriaTrab(aDBF,.t.)
	Use (cArqTrab) NEW Exclusive Alias (cAliasTRB)
	INDEX ON DtoS(DTRESU)+INDVIA TO (cArqTrab)
	
	Dbselectarea("TM9")
	Dbsetorder(1)
	Dbseek(xFilial("TM9"))
	While !eof() .and. TM9->TM9_FILIAL == xFilial("TM9")
			IF TM9->TM9_NUMFIC != cNUMFIC
				DbSelectArea("TM9")
				Dbskip()
				Loop
			ENDIF
			
			(cAliasTRB)->(DbAppend())
			dbSelectArea("TM5")
			dbSetOrder(1)
			dbSeek(xFilial("TM5") + TM9->TM9_NUMFIC + DTOS(TM9->TM9_DTPROG) + TM9->TM9_EXAME)
			Replace (cAliasTRB)->DTRESU with TM5->TM5_DTRESU
	  	  	
	  	  	If TM9->TM9_ODRESU == "1"                
	  			Replace (cAliasTRB)->ODRESU with "Limiares Aceitaveis"//"Limiares Aceitaveis"
			ENDIF
			If TM9->TM9_ODRESU == "2"
	  			Replace (cAliasTRB)->ODRESU with "Sugestivo do PAIR"//"Sugestivo do PAIR"
			ENDIF
	        If TM9->TM9_ODRESU == "3"
	  			Replace (cAliasTRB)->ODRESU with "Nao Sugestivo do PAIR"//"Nao Sugestivo do PAIR"
			ENDIF
	       	If TM9->TM9_ODRESU == "4"
	  			Replace (cAliasTRB)->ODRESU with STR0029//"Sugestivo de Desencadeamento"
			ENDIF
	       	If TM9->TM9_ODRESU == "5"
	  			Replace (cAliasTRB)->ODRESU with STR0030//"Sugestivo de Agravamento"
			ENDIF

			t_OD05KH := IF(TM9->TM9_OD05KH == -1 .or. TM9->TM9_OD05KH == -2, lAusente5 := .T., TM9->TM9_OD05KH) 
			t_OD1KHZ := IF(TM9->TM9_OD1KHZ == -1 .or. TM9->TM9_OD1KHZ == -2, lAusente5 := .T., TM9->TM9_OD1KHZ) 
			t_OD2KHZ := IF(TM9->TM9_OD2KHZ == -1 .or. TM9->TM9_OD2KHZ == -2, lAusente5 := .T., TM9->TM9_OD2KHZ) 
			t_OD3KHZ := IF(TM9->TM9_OD3KHZ == -1 .or. TM9->TM9_OD3KHZ == -2, lAusente3 := .T., TM9->TM9_OD3KHZ) 
		    t_OD4KHZ := IF(TM9->TM9_OD4KHZ == -1 .or. TM9->TM9_OD4KHZ == -2, lAusente3 := .T., TM9->TM9_OD4KHZ) 
		    t_OD6KHZ := IF(TM9->TM9_OD6KHZ == -1 .or. TM9->TM9_OD6KHZ == -2, lAusente3 := .T., TM9->TM9_OD6KHZ) 
	
			If lAusente5 .OR. TM9->TM9_AOD050 == "1" .OR. TM9->TM9_AOD100 == "1" .OR. TM9->TM9_AOD200 == "1"
			 	Replace (cAliasTRB)->ODMED5 with 0
			Else
		 		Replace (cAliasTRB)->ODMED5 with (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
		    Endif	    
			If lAusente3 .OR. TM9->TM9_AOD300 == "1" .OR. TM9->TM9_AOD400 == "1" .OR. TM9->TM9_AOD600 == "1"
			 	Replace (cAliasTRB)->ODMED3 with 0
			Else
		 		Replace (cAliasTRB)->ODMED3 with (t_OD3KHZ+t_OD4KHZ+t_OD6KHZ)/3
		    Endif
		    lAusente3 := .F.
		    lAusente5 := .F.
			If TM9->TM9_ODREFE == "1"
				Replace (cAliasTRB)->ODREFE with "Sim"// "Sim"
			Else
				Replace (cAliasTRB)->ODREFE with "Não"// "Não"
			EndIf
			
			If TM9->TM9_OERESU == "1"
	  			Replace (cAliasTRB)->OERESU with "2-Limiares Aceitaveis"//"2-Limiares Aceitaveis"
			ENDIF
			If TM9->TM9_OERESU == "2"
	  			Replace (cAliasTRB)->OERESU with "3-Sugestivo do PAIR"//"3-Sugestivo do PAIR"
			ENDIF
	        If TM9->TM9_OERESU == "3"
	  			Replace (cAliasTRB)->OERESU with "4-Nao Sugestivo do PAIR"//"4-Nao Sugestivo do PAIR"
			ENDIF
	       	If TM9->TM9_OERESU == "4"
	  			Replace (cAliasTRB)->OERESU with "5-Sugestivo de Desencadeamento"//"5-Sugestivo de Desencadeamento"
			ENDIF
	       	If TM9->TM9_OERESU == "5"
	  			Replace (cAliasTRB)->OERESU with "6-Sugestivo de Agravamento"//"6-Sugestivo de Agravamento"
			ENDIF
			
	
			t_OE05KH := IF(TM9->TM9_OE05KH == -1 .or. TM9->TM9_OE05KH == -2, lAusente5 := .T., TM9->TM9_OE05KH) 
			t_OE1KHZ := IF(TM9->TM9_OE1KHZ == -1 .or. TM9->TM9_OE1KHZ == -2, lAusente5 := .T., TM9->TM9_OE1KHZ) 
			t_OE2KHZ := IF(TM9->TM9_OE2KHZ == -1 .or. TM9->TM9_OE2KHZ == -2, lAusente5 := .T., TM9->TM9_OE2KHZ) 
			t_OE3KHZ := IF(TM9->TM9_OE3KHZ == -1 .or. TM9->TM9_OE3KHZ == -2, lAusente3 := .T., TM9->TM9_OE3KHZ) 
		    t_OE4KHZ := IF(TM9->TM9_OE4KHZ == -1 .or. TM9->TM9_OE4KHZ == -2, lAusente3 := .T., TM9->TM9_OE4KHZ) 
		    t_OE6KHZ := IF(TM9->TM9_OE6KHZ == -1 .or. TM9->TM9_OE6KHZ == -2, lAusente3 := .T., TM9->TM9_OE6KHZ) 
		    
			If lAusente5 .OR. TM9->TM9_AOE050 == "1" .OR. TM9->TM9_AOE100 == "1" .OR. TM9->TM9_AOE200 == "1"
		 		Replace (cAliasTRB)->OEMED5 with 0
			Else
		 		Replace (cAliasTRB)->OEMED5 with (t_OE05KH+t_OE1KHZ+t_OE2KHZ)/3
		    Endif
			If lAusente3 .OR. TM9->TM9_AOE300 == "1" .OR. TM9->TM9_AOE400 == "1" .OR. TM9->TM9_AOE600 == "1"
		 		Replace (cAliasTRB)->OEMED3 with 0
			Else
		 		Replace (cAliasTRB)->OEMED3 with (t_OE3KHZ+t_OE4KHZ+t_OE6KHZ)/3
		    Endif
			lAusente3 := .F.
			lAusente5 := .F.		
			If TM9->TM9_OEREFE == "1"
				Replace (cAliasTRB)->OEREFE with "Sim"// "Sim"
			Else
				Replace (cAliasTRB)->OEREFE with "Não"// "Não"
			EndIf
			
			If TM9->TM9_INDVIA == "1"
				Replace (cAliasTRB)->INDVIA with STR0024//  "1-Via Aerea"
			Else
				Replace (cAliasTRB)->INDVIA with STR0025//  "2- Via Ossea"
			EndIf
		Dbselectarea("TM9")
		Dbskip()
	End
	
	Dbselectarea(cAliasTRB)
	Dbsetorder(1)
	Dbgotop()
	If (cAliasTRB)->(Reccount()) <= 0
		dbSelectArea(cAliasTRB)
		Use
		RestArea(aArea)
		lRefresh := .t.
		Msgstop(STR0107,STR0108)//"Não existem exames audiométricos realizados anteriormente.", "Atenção"
		Return .t.
	Endif
		
	DEFINE FONT oFont NAME "Arial" SIZE 0,-12
	DEFINE MSDIALOG oDlgF TITLE OemToAnsi(STR0105) From 11,10 To 32,94.5 OF oMainWnd  //"Resultados Anteriores"
	
	DbselectArea((cAliasTRB))
	Dbgotop()
	  @ 0.9,0.1 LISTBOX FIELDS   Transform(DTRESU,"99/99/9999"),;
			                     ODRESU,;
								 Transform(ODMED5,"999.99"),;
			                     Transform(ODMED3,"999.99"),;
			                     ODREFE,;
	  							 OERESU,;
	  							 Transform(OEMED5,"999.99"),;
			                     Transform(OEMED3,"999.99"),;
			                     OEREFE,;
	  							 INDVIA,;
	  						   	 FieldSizes 11,40,08,08,20,40,08,08,20,20;
	                   			 Size 335,149;
	  							 HEADERS "Data Resultado",;// "Data Resultado"
	  							 "ORELHA DIREITA",;//  "ORELHA DIREITA"
	  							 "Média Or. D. .5 ",;//"Média Or. D. .5 "
	  							 "Média Or. D. 3 ",;//"Média Or. D. 3 "
	  							 "Or. Direita Referencial?",;//"Or. Direita Referencial?"
	                             "ORELHA ESQUERDA",;//  "ORELHA ESQUERDA"
	                             "Média Or. E. .5 ",;//"Média Or. E. .5 "
	                             "Média Or. E. 3 ",;//"Média Or. E. 3 "
	                             "Or. Esquerda Referencial?",;//"Or. Esquerda Referencial?"
	                             "Via Conducao"//  "Via Conducao"
	ACTIVATE MSDIALOG oDlgF ON INIT EnchoiceBar(oDlgF,{|| nOpca1 := 1,oDlgf:End()},{|| nOpca1 := 2,oDlgf:End()})
	dbSelectArea((cAliasTRB))
	Use
	RestArea(aArea)
  
Else
	
	dbSelectArea("TM9")
	
	aDBF := {}
	AADD(aDBF,{ "DTRESU" , "D" ,10, 0 })
	AADD(aDBF,{ "ODRESU" , "C" ,40, 0 })
	AADD(aDBF,{ "ODMED5" , "N" ,07, 2 })
	AADD(aDBF,{ "ODMED3" , "N" ,07, 2 })
	AADD(aDBF,{ "ODREFE" , "C" ,08, 0 })
	AADD(aDBF,{ "OERESU" , "C" ,40, 0 })
	AADD(aDBF,{ "OEMED5" , "N" ,07, 2 })
	AADD(aDBF,{ "OEMED3" , "N" ,07, 2 })
	AADD(aDBF,{ "OEREFE" , "C" ,08, 0 })
	AADD(aDBF,{ "INDVIA" , "C" ,20, 0 })

	cAliasTRB := GetNextAlias()
	cArqTrab := CriaTrab(aDBF,.t.)
	Use (cArqTrab) NEW Exclusive Alias (cAliasTRB)
	INDEX ON DtoS(DTRESU)+INDVIA TO (cArqTrab)
	
	Dbselectarea("TM9")
	Dbsetorder(1)
	Dbseek(xFilial("TM9"))
	While !eof() .and. TM9->TM9_FILIAL == xFilial("TM9")
			IF TM9->TM9_NUMFIC != cNUMFIC
				DbSelectArea("TM9")
				Dbskip()
				Loop
			ENDIF
			
			(cAliasTRB)->(DbAppend())
			dbSelectArea("TM5")
			dbSetOrder(1)                            
			
			dbSeek(xFilial("TM5") + TM9->TM9_NUMFIC + DTOS(TM9->TM9_DTPROG) + TM9->TM9_EXAME)
			Replace (cAliasTRB)->DTRESU with TM5->TM5_DTRESU
	  	  	
	  	  	If TM9->TM9_ODRESU == "1"
	  			Replace (cAliasTRB)->ODRESU with "1-Requer Interpretação"//"1-Requer Interpretação"
			ENDIF	
	  		If TM9->TM9_ODRESU == "2"
	  			Replace (cAliasTRB)->ODRESU with "2-Limiares Aceitaveis"//"2-Limiares Aceitaveis"
			ENDIF
			If TM9->TM9_ODRESU == "3"
	  			Replace (cAliasTRB)->ODRESU with "3-Sugestivo do PAIR"//"3-Sugestivo do PAIR"
			ENDIF
	        If TM9->TM9_ODRESU == "4"
	  			Replace (cAliasTRB)->ODRESU with "4-Nao Sugestivo do PAIR"//"4-Nao Sugestivo do PAIR"
			ENDIF
	       	If TM9->TM9_ODRESU == "5"
	  			Replace (cAliasTRB)->ODRESU with "5-Sugestivo de Desencadeamento"//"5-Sugestivo de Desencadeamento"
			ENDIF
	       	If TM9->TM9_ODRESU == "6"
	  			Replace (cAliasTRB)->ODRESU with "6-Sugestivo de Agravamento"//"6-Sugestivo de Agravamento"
			ENDIF
			If TM9->TM9_ODRESU == "7"
	  			Replace (cAliasTRB)->ODRESU with "7-Perda de Audição"//"7-Perda de Audição"
			ENDIF
			
			If TM9->TM9_INDVIA == "1"				
				If TM9->TM9_ODMED5 = 999.99
					Replace (cAliasTRB)->ODMED5 with 0
				Else 
					Replace (cAliasTRB)->ODMED5 with TM9->TM9_ODMED5
				Endif
				If TM9->TM9_ODMED3 = 999.99
					Replace (cAliasTRB)->ODMED3 with 0
				Else 
					Replace (cAliasTRB)->ODMED3 with TM9->TM9_ODMED3
				Endif
			Else
				t_OD05KH := IF(TM9->TM9_OD05KH == -1 .or. TM9->TM9_OD05KH == -2, lAusente5 := .T., TM9->TM9_OD05KH) 
				t_OD1KHZ := IF(TM9->TM9_OD1KHZ == -1 .or. TM9->TM9_OD1KHZ == -2, lAusente5 := .T., TM9->TM9_OD1KHZ) 
				t_OD2KHZ := IF(TM9->TM9_OD2KHZ == -1 .or. TM9->TM9_OD2KHZ == -2, lAusente5 := .T., TM9->TM9_OD2KHZ) 
				t_OD3KHZ := IF(TM9->TM9_OD3KHZ == -1 .or. TM9->TM9_OD3KHZ == -2, lAusente3 := .T., TM9->TM9_OD3KHZ) 
			    t_OD4KHZ := IF(TM9->TM9_OD4KHZ == -1 .or. TM9->TM9_OD4KHZ == -2, lAusente3 := .T., TM9->TM9_OD4KHZ) 
			    
				If lAusente5
				 	Replace (cAliasTRB)->ODMED5 with 0
				Else
			 		Replace (cAliasTRB)->ODMED5 with (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
			    Endif
				If lAusente3
				 	Replace (cAliasTRB)->ODMED3 with 0
				Else
			 		Replace (cAliasTRB)->ODMED3 with (t_OD3KHZ+t_OD4KHZ)/2
			    Endif		
			Endif
			lAusente3 := .F.
			lAusente5 := .F.		
			If TM9->TM9_ODREFE == "1"
				Replace (cAliasTRB)->ODREFE with "Sim"// "Sim"
			Else
				Replace (cAliasTRB)->ODREFE with "Não"// "Não"
			EndIf
			
			If TM9->TM9_OERESU == "1"
	  			Replace (cAliasTRB)->OERESU with "1-Requer Interpretação"//"1-Requer Interpretação"
			ENDIF	
	  		If TM9->TM9_OERESU == "2"
	  			Replace (cAliasTRB)->OERESU with "2-Limiares Aceitaveis"//"2-Limiares Aceitaveis"
			ENDIF
			If TM9->TM9_OERESU == "3"
	  			Replace (cAliasTRB)->OERESU with "3-Sugestivo do PAIR"//"3-Sugestivo do PAIR"
			ENDIF
	        If TM9->TM9_OERESU == "4"
	  			Replace (cAliasTRB)->OERESU with "4-Nao Sugestivo do PAIR"//"4-Nao Sugestivo do PAIR"
			ENDIF
	       	If TM9->TM9_OERESU == "5"
	  			Replace (cAliasTRB)->OERESU with "5-Sugestivo de Desencadeamento"//"5-Sugestivo de Desencadeamento"
			ENDIF
	       	If TM9->TM9_OERESU == "6"
	  			Replace (cAliasTRB)->OERESU with "6-Sugestivo de Agravamento"//"6-Sugestivo de Agravamento"
			ENDIF
			If TM9->TM9_OERESU == "7"
	  			Replace (cAliasTRB)->OERESU with "7-Perda de Audição"//"7-Perda de Audição"
			ENDIF
			
			If TM9->TM9_INDVIA == "1"				
				If TM9->TM9_OEMED5 = 999.99
					Replace (cAliasTRB)->OEMED5 with 0
				Else 
					Replace (cAliasTRB)->OEMED5 with TM9->TM9_OEMED5
				Endif
				If TM9->TM9_OEMED3 = 999.99
					Replace (cAliasTRB)->OEMED3 with 0
				Else 
					Replace (cAliasTRB)->OEMED3 with TM9->TM9_OEMED3
				Endif
			Else
				t_OE05KH := IF(TM9->TM9_OE05KH == -1 .or. TM9->TM9_OE05KH == -2, lAusente5 := .T., TM9->TM9_OE05KH) 
				t_OE1KHZ := IF(TM9->TM9_OE1KHZ == -1 .or. TM9->TM9_OE1KHZ == -2, lAusente5 := .T., TM9->TM9_OE1KHZ) 
				t_OE2KHZ := IF(TM9->TM9_OE2KHZ == -1 .or. TM9->TM9_OE2KHZ == -2, lAusente5 := .T., TM9->TM9_OE2KHZ) 
				t_OE3KHZ := IF(TM9->TM9_OE3KHZ == -1 .or. TM9->TM9_OE3KHZ == -2, lAusente3 := .T., TM9->TM9_OE3KHZ) 
			    t_OE4KHZ := IF(TM9->TM9_OE4KHZ == -1 .or. TM9->TM9_OE4KHZ == -2, lAusente3 := .T., TM9->TM9_OE4KHZ) 
			    
				If lAusente5
				 	Replace (cAliasTRB)->OEMED5 with 0
				Else
			 		Replace (cAliasTRB)->OEMED5 with (t_OE05KH+t_OE1KHZ+t_OE2KHZ)/3
			    Endif
				If lAusente3
				 	Replace (cAliasTRB)->OEMED3 with 0
				Else                                               
			 		Replace (cAliasTRB)->OEMED3 with (t_OE3KHZ+t_OE4KHZ)/2
			    Endif		
			Endif
			lAusente3 := .F.
			lAusente5 := .F.		
			If TM9->TM9_OEREFE == "1"
				Replace (cAliasTRB)->OEREFE with "Sim"// "Sim"
			Else
				Replace (cAliasTRB)->OEREFE with "Não"// "Não"
			EndIf
			
			If TM9->TM9_INDVIA == "1"
				Replace (cAliasTRB)->INDVIA with "1-Via Aerea"//  "1-Via Aerea"
			Else
				Replace (cAliasTRB)->INDVIA with "2- Via Ossea"//  "2- Via Ossea"
			EndIf
		Dbselectarea("TM9")
		Dbskip()
	End
	
	Dbselectarea((cAliasTRB))
	Dbsetorder(1)
	Dbgotop()
	If (cAliasTRB)->(Reccount()) <= 0
		dbSelectArea(cAliasTRB)
		Use
		RestArea(aArea)
		lRefresh := .t.
		Msgstop("Não existem exames audiométricos realizados anteriormente.", "Atenção")//"Não existem exames audiométricos realizados anteriormente.", "Atenção"
		Return .t.
	Endif
	
	DEFINE FONT oFont NAME "Arial" SIZE 0,-12
	DEFINE MSDIALOG oDlgF TITLE OemToAnsi("Resultados Anteriores") From 11,10 To 32,94.5 OF oMainWnd  //"Resultados Anteriores"
	
	DbselectArea((cAliasTRB))
	Dbgotop()
	  @ 0.9,0.1 LISTBOX FIELDS   Transform(DTRESU,"99/99/9999"),;
			                     ODRESU,;
			                     Transform(ODMED5,"999.99"),;
			                     Transform(ODMED3,"999.99"),;
			                     ODREFE,;
	  							 OERESU,;
	  							 Transform(OEMED5,"999.99"),;
			                     Transform(OEMED3,"999.99"),;
			                     OEREFE,;
	  							 INDVIA,;
	  						   	 FieldSizes 11,40,08,08,20,40,08,08,20,20;
	                   			 Size 335,149;
	  							 HEADERS "Data Resultado",;// "Data Resultado"
	  							 "ORELHA DIREITA",;//  "ORELHA DIREITA"
	  							 "Média Or. D. .5 ",;//"Média Or. D. .5 "
	  							 "Média Or. E. 3 ",;//"Média Or. E. 3 "
	  							 "Or. Direita Referencial?",;//"Or. Direita Referencial?"
	                             "ORELHA ESQUERDA",;//  "ORELHA ESQUERDA"
	                             "Média Or. E. .5 ",;//"Média Or. E. .5 "
	                             "Média Or. E. 3 ",;//"Média Or. E. 3 "
	                             "Or. Esquerda Referencial?",;//"Or. Esquerda Referencial?"
	                             "Via Conducao"//  "Via Conducao"
	ACTIVATE MSDIALOG oDlgF ON INIT EnchoiceBar(oDlgF,{|| nOpca1 := 1,oDlgf:End()},{|| nOpca1 := 2,oDlgf:End()})
	dbSelectArea((cAliasTRB))
	Use
	RestArea(aArea)
Endif
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  fMod3Audio  ³ Autor ³ Denis                 ³ Data ³10/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizar,Incluir,Alterar exames audiometria                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³   fMod3Audio(cAlias,nReg,nOpcx)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias -                                                       ³±±
±±³          ³ nReg -                                                         ³±±
±±³          ³ nOpcx -                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REXAME120                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function fMod3Audio(cAlias,nReg,nOpcx) 

Local nX
Local aScrRes   := GetScreenRes()
Local lFlatMode := If( aScrRes[2] <= 768 , If(FindFunction("FLATMODE"),FlatMode(),SetMDIChild()) , .F. )

Local nLi
Local nLi2
Local nCol
Local nCol2
Local nCol3
Local nCol4
Local nBase := 135

Local aPages := {}, aTitles := {}, aVar := {}
Local nControl := 0
Local oFont 
Local oMemo, oMenu
Local lAerea := .F.
Local cUsdNor := ""
Local oDlg
Local oFont12  := TFont():New("Arial",,-12,.T.,.T.)
Local lMV_NG2UTM9 := If( SuperGetMv("MV_NG2UTM9",.F.,"N") == "S", .t. , .f. )
Local cLastEqu := Space(Len(TM9->TM9_EQPTO))
Local dLastAfe := StoD("")
Local dLastCal := StoD("")
Local cLastRes := Space(12)
Local cLastDes := Space(30)
Local cLastNom := Space(20)

If lMV_NG2UTM9 //Busca ultimo equipamento e responsavel utilizado
	aRetFun  := fLastTM9()
	cLastEqu := If(aRetFun[1]<>nil,aRetFun[1],cLastEqu)
	//dLastAfe := If(aRetFun[2]<>nil,aRetFun[2],dLastAfe)
	//dLastCal := If(aRetFun[3]<>nil,aRetFun[3],dLastCal)
	cLastRes := If(aRetFun[2]<>nil,aRetFun[2],cLastRes)
Endif

Private nParFocus := 1 //Indica a mudança de foco
Private cPerg120  := PadR( "MDT120F", Len(SX1->X1_GRUPO) )

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek(cPerg120+"01")
	Reclock('SX1',.T.)
	SX1->X1_GRUPO   := cPerg120
	SX1->X1_ORDEM   := "01"
	SX1->X1_VARIAVL := "mv_ch1"
	SX1->X1_PERGUNT := STR0164 //"Após V.Aerea O.D., mudar foco"
	SX1->X1_TIPO    := "N"
	SX1->X1_TAMANHO := 1
	SX1->X1_DECIMAL := 0
	SX1->X1_GSC     := "C"
	SX1->X1_VAR01   := "mv_par01"
	SX1->X1_DEF01   := STR0165 //"P/ V.Ossea O.D."
	SX1->X1_DEF02   := "P/ V.Aerea O.E." //"P/ V.Aerea O.E."
	SX1->X1_HELP    := "MDTA120F_1"
	SX1->(MsUnLock())
	NgHelp("MDTA120F_1","Após digitar as informações da Via Aerea Orelha Direita, mudar o foco para:" +;
						Chr(13)+Chr(10)+;
						"Via Ossea Orelha Direita ou Via Aerea Orelha Esquerda.")
EndIf

Pergunte(cPerg120,.f.)
nParFocus := mv_par01

//Checkbox - Via Aerea do Exame
Private oM_VA_OD := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lM_VA_OD := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
Private oM_VA_OE := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lM_VA_OE := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
Private oA_VA_OD := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lA_VA_OD := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
Private oA_VA_OE := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lA_VA_OE := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}

//Checkbox - Via Ossea do Exame
Private oM_VO_OD := {nil,nil,nil,nil,nil}
Private lM_VO_OD := {.F.,.F.,.F.,.F.,.F.}
Private oM_VO_OE := {nil,nil,nil,nil,nil}
Private lM_VO_OE := {.F.,.F.,.F.,.F.,.F.}
Private oA_VO_OD := {nil,nil,nil,nil,nil}
Private lA_VO_OD := {.F.,.F.,.F.,.F.,.F.}
Private oA_VO_OE := {nil,nil,nil,nil,nil}
Private lA_VO_OE := {.F.,.F.,.F.,.F.,.F.}

//Checkbox - Via Aerea do Historico
Private oM_HA_OD := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lM_HA_OD := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
Private oM_HA_OE := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lM_HA_OE := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
Private oA_HA_OD := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lA_HA_OD := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
Private oA_HA_OE := {nil,nil,nil,nil,nil,nil,nil,nil}
Private lA_HA_OE := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}

//Checkbox - Via Ossea do Historico
Private oM_HO_OD := {nil,nil,nil,nil,nil}
Private lM_HO_OD := {.F.,.F.,.F.,.F.,.F.}
Private oM_HO_OE := {nil,nil,nil,nil,nil}
Private lM_HO_OE := {.F.,.F.,.F.,.F.,.F.}
Private oA_HO_OD := {nil,nil,nil,nil,nil}
Private lA_HO_OD := {.F.,.F.,.F.,.F.,.F.}
Private oA_HO_OE := {nil,nil,nil,nil,nil}
Private lA_HO_OE := {.F.,.F.,.F.,.F.,.F.}
Private lAusente3 := .F., lAusente5 := .F.

Private aButtons := {}

Private cFilTM9 := xFilial("TM9")
Private cFilTMK := xFilial("TMK")
Private cFilTM7 := xfilial("TM7")

Private oCbx,oCbxEx,oLeft05,oRight05,oAeDir25,oAeDir50,oCalcResult

If nOpcx <> 2
	Aadd(aButtons,{"HISTORIC" ,{|| fImpRelat( cNUMFIC , dDTPROG , cHRPROG , cEXAME ) },STR0146,STR0147}) //"Imprimir Exame"###"Imprimir"
	Aadd(aButtons,{"PARAMETROS" ,{|| If(Pergunte(cPerg120,.t.),nParFocus := mv_par01,nil) },STR0169,STR0169}) //"Parâmetro"###"Parâmetro"
EndIf

//"1-Requer Interpretação"//"Normal"//"Surdez Leve"//"Surdez Moderada"//"Surdez Severa"//"Surdez Profunda"//"Surdez total"
//aClinico := {"1-"+STR0070,"2-"+STR0047,"3-"+STR0055,"4-"+STR0056,"5-"+STR0057,"6-"+STR0058,"7-"+STR0071} 

//msgalert("aqui2")

aClinico := {"1-Limiares por Via Area Normais",;
             "2-Limiares por Via Areas Exceto 6 e 8 KHZ",;
             "3-Limiares por Via Areas Exceto 6 KHZ",;
             "4-Limiares por Via Areas Exceto 8 KHZ",;
             "5-Perda Auditiva Conditiva",;
             "6-Perda Auditiva Mista",;
             "7-Perda Auditiva Neurosensorial Leve",;
             "8-Perda Auditiva Neurosensorial Moderada",;
             "9-Perda Auditiva Neurosensorial Severa",;
             "10-Perda Auditiva Neurosensorial Profunda",;
             "11-Perda Auditiva Neurosensorial Leve a Moderada",; 
             "12-Perda Auditiva Neurosensorial Leve a Severa",;
             "13-Perda Auditiva Neurosensorial Leve a Profunda",;
             "14-Perda Auditiva Neurosensorial Moderada Severa",;
             "15-Perda Auditiva Neurosensorial Moderada Profunda",;
             "16-Perda Auditiva Neurosensorial Severa Profunda"}



//"1-Requer Interpretação"//"Normal"//"3-Redução em Grau Mínimo"//"4-Redução em Grau Médio"//"5-Redução em Grau Máximo"//"6-Perda de Audição"
aINSS := {"1-Requer Interpretação","2-Normal","3-Redução em Grau Mínimo","4-Redução em Grau Médio","5-Redução em Grau Máximo","6-Perda de Audição"}
//aINSS := {"1-oi","2-oi de novo","3-Redução em Grau Mínimo","4-Redução em Grau Médio","5-Redução em Grau Máximo","6-Perda de Audição"}
aResul := {"1-Requer Interpretação","2-Limiares Aceitáveis","3-Sugestivo do PAIR","4-Não Sugestivo do PAIR","5-Sugestivo de Desencadeamento","6-Sugestivo de Agravamento","7-Perda de audição"}

aOrAnormal := MDTCbox("TM9_ODORIG"," ",1) //Carrega opcoes do combo TM9_ODORIG

aRefer := {"1-Sim","2-Nao"} //"1-Sim"###"2-Nao"

aCodRes := {"1-Normal","2-Alterado"} //{"1-Normal","2-Alterado"," "}

For nX := 6 to Len(aResul)
	aResul[nX] := Substr(aResul[nX],1,1)+"-"+Substr(aResul[nX],3)
Next nX

Private aSeqOE := {}
Private aSeqOD := {}

aDcibs := {"-10-"+"Decibeis","-05-"+"Decibeis","0-"+"Decibeis","05-"+"Decibeis","10-"+"Decibeis","15-"+"Decibeis","20-"+"Decibeis","25-"+"Decibeis",;
           "30-"+"Decibeis","35-"+"Decibeis","40-"+"Decibeis","45-"+"Decibeis","50-"+"Decibeis",;
           "55-"+"Decibeis","60-"+"Decibeis","65-"+"Decibeis","70-"+"Decibeis","75-"+"Decibeis",;
           "80-"+"Decibeis","85-"+"Decibeis","90-"+"Decibeis","95-"+"Decibeis","100-"+"Decibeis",;
           "105-"+"Decibeis","110-"+"Decibeis","115-"+"Decibeis","120-"+"Decibeis","125-"+"Decibeis","130-"+"Decibeis"} //"Decibeis"

aDICBS := {-10,-5,0,5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,;
          80,85,90,95,100,105,110,115,120,125,130}
          
//--<><><><><><>-- Verifica se o campo 0,25 é usado

Private l025od := .T.
Private l025oe := .T.

DBSELECTAREA("SX3")
DBSETORDER(2)

dbSeek("TNC_HRACID")
cUsdNor := SX3->X3_USADO

dbSeek("TM9_OD025K")
l025od := (SX3->X3_USADO == cUsdNor)
dbSeek("TM9_OE025K")
l025oe := (SX3->X3_USADO == cUsdNor)

//--<><><><><><>--

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Outras Informações    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If ExistIni("TM5_DTRESU",.T.)
//	M->TM5_DTRESU := InitPad(SX3->X3_RELACAO)
//Endif
//M->TM5_DTRESU := TM5->TM5_DTRESU
//M->TM5_CODRES := TM5->TM5_CODRES
//M->TM5_INDRES := aCodRes[1]
//M->TM5_RESULT := Space(20)
//M->TM5_DESRES := TM5->TM5_DESRES
//M->TM5_OBSERV := Space(80)
RegToMemory("TM5",.F.)
If !Empty(M->TM5_INDRES)
	If Val(M->TM5_INDRES) > 0 .and. Val(M->TM5_INDRES) <= Len(aCodRes)
		M->TM5_INDRES := aCodRes[Val(M->TM5_INDRES)]
	Endif
Endif
RegToMemory("TM9",.T.)
If !Empty(cLastRes)
	M->TM9_USURES := cLastRes
ElseIf !MDTWHNSBI()
	M->TM9_USURES := MDTUSRLOG(1)
Endif
M->TM9_NOMUSU := cLastNom
If !Empty(cLastEqu)
	M->TM9_EQPTO  := cLastEqu
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para armazenar o Resultado da Via Aerea³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
M->TM9_EQPTO  := cLastEqu
M->TM9_NOEQTO := cLastDes
M->TM9_ODMEAT := SPACE(LEN(TM9->TM9_ODMEAT))
M->TM9_OEMEAT := SPACE(LEN(TM9->TM9_OEMEAT))
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos UPDMDT87                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lUpdMdt87 := NGCADICBASE("TM9_ODLMIN","A","TM9",.F.)
Private lUpdLimMk := fLimMask()
M->TM9_ODLMIN := Space(3)
M->TM9_ODLMAX := Space(3)
M->TM9_OELMIN := Space(3)
M->TM9_OELMAX := Space(3)
M2_ODLMIN     := Space(3)
M2_ODLMAX     := Space(3)
M2_OELMIN     := Space(3)
M2_OELMAX     := Space(3)
M->TM9_ODMSRT := 0
M->TM9_ODSDT  := 0
M->TM9_ODMIRF := 0
M->TM9_OEMSRT := 0
M->TM9_OESDT  := 0
M->TM9_OEMIRF := 0

//Limiares
M->TM9_OD025K := SPACE(3)
M->TM9_OD05KH := SPACE(3)
M->TM9_OD1KHZ := SPACE(3)
M->TM9_OD2KHZ := SPACE(3)
M->TM9_OD3KHZ := SPACE(3)
M->TM9_OD4KHZ := SPACE(3)
M->TM9_OD6KHZ := SPACE(3)
M->TM9_OD8KHZ := SPACE(3)
//Mascaramento
M->TM9_ODMA25 := SPACE(3)
M->TM9_ODMA50 := SPACE(3)
M->TM9_ODMA10 := SPACE(3)
M->TM9_ODMA20 := SPACE(3)
M->TM9_ODMA30 := SPACE(3)
M->TM9_ODMA40 := SPACE(3)
M->TM9_ODMA60 := SPACE(3)
M->TM9_ODMA80 := SPACE(3)

//Limiares
M->TM9_OE05KH := SPACE(3)
M->TM9_OE025K := SPACE(3)
M->TM9_OE1KHZ := SPACE(3)
M->TM9_OE2KHZ := SPACE(3)
M->TM9_OE3KHZ := SPACE(3)
M->TM9_OE4KHZ := SPACE(3)
M->TM9_OE6KHZ := SPACE(3)
M->TM9_OE8KHZ := SPACE(3)
//Mascaramento
M->TM9_OEMA25 := SPACE(3)
M->TM9_OEMA50 := SPACE(3)
M->TM9_OEMA10 := SPACE(3)
M->TM9_OEMA20 := SPACE(3)
M->TM9_OEMA30 := SPACE(3)
M->TM9_OEMA40 := SPACE(3)
M->TM9_OEMA60 := SPACE(3)
M->TM9_OEMA80 := SPACE(3)

/*
M->TM9_REPOUS := 0
M->TM9_USURES := cLastRes
M->TM9_NOMUSU := cLastNom
M->TM9_ODRECF := 0
M->TM9_ODREMO := 0
M->TM9_ODREDI := 0
M->TM9_OERECF := 0
M->TM9_OEREMO := 0
M->TM9_OEREDI := 0
M->TM9_DTCALI := dLastCal
M->TM9_DTAFER := dLastAfe
M->TM9_ODORIG := aOrAnormal[1]
M->TM9_OEORIG := aOrAnormal[1]

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("TM9_ODORIG")
If AllTrim(SX3->X3_RELACAO) == "1" .or. AllTrim(SX3->X3_RELACAO) == "2" .or.;
	AllTrim(SX3->X3_RELACAO) == "3"
	M->TM9_ODORIG := aOrAnormal[ Val(AllTrim(SX3->X3_RELACAO)) ]
Endif
dbSeek("TM9_OEORIG")
If AllTrim(SX3->X3_RELACAO) == "1" .or. AllTrim(SX3->X3_RELACAO) == "2"
	M->TM9_OEORIG := aOrAnormal[ Val(AllTrim(SX3->X3_RELACAO)) ]
Endif
*/

//Metodos
M->TM9_ODCLIN := aClinico[1]
M->TM9_OECLIN := aClinico[1]
M->TM9_ODINSS := aINSS[1]
M->TM9_OEINSS := aINSS[1]
M->TM9_ODRESU := aResul[1]
M->TM9_OERESU := aResul[1]

//Metodos - Portaria 19
If Val(M->TM9_ODREFE) > 0 .and. Val(M->TM9_ODREFE) <= Len(aRefer)
	M->TM9_ODREFE := aRefer[VAL(M->TM9_ODREFE)]
Else
	If TM5->TM5_NATEXA == "1"
		M->TM9_ODREFE := aRefer[1]
	Else
		M->TM9_ODREFE := aRefer[2]
	Endif
Endif
If Val(M->TM9_OEREFE) > 0 .and. Val(M->TM9_OEREFE) <= Len(aRefer)
	M->TM9_OEREFE := aRefer[VAL(M->TM9_OEREFE)]
Else
	If TM5->TM5_NATEXA == "1"
		M->TM9_OEREFE := aRefer[1]
	Else
		M->TM9_OEREFE := aRefer[2]
	Endif
Endif

//Medias
M->TM9_ODMED5 := Space(6)
M->TM9_ODMED3 := Space(6)
M->TM9_OEMED5 := Space(6)
M->TM9_OEMED3 := Space(6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o Resultado da Via Aerea ja existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TM9" )
dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
If dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )	  //Via Aerea
	
	lAerea := .T.
	
	//----- Outras Informacoes -----------//
	//Meatoscopia
	M->TM9_ODMEAT := TM9->TM9_ODMEAT
	M->TM9_OEMEAT := TM9->TM9_OEMEAT
	//Logoaudiometria
	M->TM9_ODRECF := TM9->TM9_ODRECF
	M->TM9_ODREMO := TM9->TM9_ODREMO
	M->TM9_ODREDI := TM9->TM9_ODREDI
	M->TM9_OERECF := TM9->TM9_OERECF
	M->TM9_OEREMO := TM9->TM9_OEREMO
	M->TM9_OEREDI := TM9->TM9_OEREDI		
	If lUpdMdt87
		M->TM9_ODLMIN := TM9->TM9_ODLMIN
		M->TM9_ODLMAX := TM9->TM9_ODLMAX
		M->TM9_OELMIN := TM9->TM9_OELMIN
		M->TM9_OELMAX := TM9->TM9_OELMAX
		M->TM9_ODMSRT := TM9->TM9_ODMSRT
		M->TM9_ODSDT  := TM9->TM9_ODSDT
		M->TM9_ODMIRF := TM9->TM9_ODMIRF
		M->TM9_OEMSRT := TM9->TM9_OEMSRT
		M->TM9_OESDT  := TM9->TM9_OESDT
		M->TM9_OEMIRF := TM9->TM9_OEMIRF
	Endif
	//Hrs Repouso
	M->TM9_REPOUS := TM9->TM9_REPOUS	
	//Equipamento
	M->TM9_EQPTO  := TM9->TM9_EQPTO
	M->TM9_DTAFER := TM9->TM9_DTAFER
	M->TM9_DTCALI := TM9->TM9_DTCALI	
	M->TM9_USURES := TM9->TM9_USURES	
	//----------------------------------//    

	//Limiares
	M->TM9_OD025K := NG120DtoC(TM9->TM9_OD025K, @lA_VA_OD[1] , TM9->TM9_ODAS25 )
	M->TM9_OD05KH := NG120DtoC(TM9->TM9_OD05KH, @lA_VA_OD[2] , TM9->TM9_ODAS50 )
	M->TM9_OD1KHZ := NG120DtoC(TM9->TM9_OD1KHZ, @lA_VA_OD[3] , TM9->TM9_ODAS10 )
	M->TM9_OD2KHZ := NG120DtoC(TM9->TM9_OD2KHZ, @lA_VA_OD[4] , TM9->TM9_ODAS20 )
	M->TM9_OD3KHZ := NG120DtoC(TM9->TM9_OD3KHZ, @lA_VA_OD[5] , TM9->TM9_ODAS30 )
	M->TM9_OD4KHZ := NG120DtoC(TM9->TM9_OD4KHZ, @lA_VA_OD[6] , TM9->TM9_ODAS40 )
	M->TM9_OD6KHZ := NG120DtoC(TM9->TM9_OD6KHZ, @lA_VA_OD[7] , TM9->TM9_ODAS60 )
	M->TM9_OD8KHZ := NG120DtoC(TM9->TM9_OD8KHZ, @lA_VA_OD[8] , TM9->TM9_ODAS80 )
	//Mascaramento
	M->TM9_ODMA25 := fMkToChar(TM9->TM9_ODMA25, @lM_VA_OD[1] , lA_VA_OD[1] )
	M->TM9_ODMA50 := fMkToChar(TM9->TM9_ODMA50, @lM_VA_OD[2] , lA_VA_OD[2] )
	M->TM9_ODMA10 := fMkToChar(TM9->TM9_ODMA10, @lM_VA_OD[3] , lA_VA_OD[3] )
	M->TM9_ODMA20 := fMkToChar(TM9->TM9_ODMA20, @lM_VA_OD[4] , lA_VA_OD[4] )
	M->TM9_ODMA30 := fMkToChar(TM9->TM9_ODMA30, @lM_VA_OD[5] , lA_VA_OD[5] )
	M->TM9_ODMA40 := fMkToChar(TM9->TM9_ODMA40, @lM_VA_OD[6] , lA_VA_OD[6] )
	M->TM9_ODMA60 := fMkToChar(TM9->TM9_ODMA60, @lM_VA_OD[7] , lA_VA_OD[7] )
	M->TM9_ODMA80 := fMkToChar(TM9->TM9_ODMA80, @lM_VA_OD[8] , lA_VA_OD[8] )

	//Limiares
	M->TM9_OE025K := NG120DtoC(TM9->TM9_OE025K, @lA_VA_OE[1] , TM9->TM9_OEAS25 )
	M->TM9_OE05KH := NG120DtoC(TM9->TM9_OE05KH, @lA_VA_OE[2] , TM9->TM9_OEAS50 )
	M->TM9_OE1KHZ := NG120DtoC(TM9->TM9_OE1KHZ, @lA_VA_OE[3] , TM9->TM9_OEAS10 )
	M->TM9_OE2KHZ := NG120DtoC(TM9->TM9_OE2KHZ, @lA_VA_OE[4] , TM9->TM9_OEAS20 )
	M->TM9_OE3KHZ := NG120DtoC(TM9->TM9_OE3KHZ, @lA_VA_OE[5] , TM9->TM9_OEAS30 )
	M->TM9_OE4KHZ := NG120DtoC(TM9->TM9_OE4KHZ, @lA_VA_OE[6] , TM9->TM9_OEAS40 )
	M->TM9_OE6KHZ := NG120DtoC(TM9->TM9_OE6KHZ, @lA_VA_OE[7] , TM9->TM9_OEAS60 )
	M->TM9_OE8KHZ := NG120DtoC(TM9->TM9_OE8KHZ, @lA_VA_OE[8] , TM9->TM9_OEAS80 )
	//Mascaramento
	M->TM9_OEMA25 := fMkToChar(TM9->TM9_OEMA25, @lM_VA_OE[1] , lA_VA_OE[1] )
	M->TM9_OEMA50 := fMkToChar(TM9->TM9_OEMA50, @lM_VA_OE[2] , lA_VA_OE[2] )
	M->TM9_OEMA10 := fMkToChar(TM9->TM9_OEMA10, @lM_VA_OE[3] , lA_VA_OE[3] )
	M->TM9_OEMA20 := fMkToChar(TM9->TM9_OEMA20, @lM_VA_OE[4] , lA_VA_OE[4] )
	M->TM9_OEMA30 := fMkToChar(TM9->TM9_OEMA30, @lM_VA_OE[5] , lA_VA_OE[5] )
	M->TM9_OEMA40 := fMkToChar(TM9->TM9_OEMA40, @lM_VA_OE[6] , lA_VA_OE[6] )
	M->TM9_OEMA60 := fMkToChar(TM9->TM9_OEMA60, @lM_VA_OE[7] , lA_VA_OE[7] )
	M->TM9_OEMA80 := fMkToChar(TM9->TM9_OEMA80, @lM_VA_OE[8] , lA_VA_OE[8] )

	//Medias	
	If TM9->TM9_ODMED5 != 999.99   
		M->TM9_ODMED5 := STRMED120(TM9->TM9_ODMED5)
	Endif
	If TM9->TM9_ODMED3 != 999.99
		M->TM9_ODMED3 := STRMED120(TM9->TM9_ODMED3)
	Endif
	If TM9->TM9_OEMED5 != 999.99 
		M->TM9_OEMED5 := STRMED120(TM9->TM9_OEMED5)
	Endif
	If TM9->TM9_OEMED3 != 999.99
		M->TM9_OEMED3 := STRMED120(TM9->TM9_OEMED3)
	Endif  
	
	//Resultados
	If !Empty(TM9->TM9_ODCLIN)                                                 
		M->TM9_ODCLIN := aClinico[VAL(TM9->TM9_ODCLIN)]			 
	Endif
	If !Empty(TM9->TM9_OECLIN)
		M->TM9_OECLIN := aClinico[VAL(TM9->TM9_OECLIN)]
	Endif

	If !Empty(TM9->TM9_ODINSS)
		M->TM9_ODINSS := aINSS[VAL(TM9->TM9_ODINSS)]
	Endif
	If !Empty(TM9->TM9_OEINSS)
		M->TM9_OEINSS := aINSS[VAL(TM9->TM9_OEINSS)]		 	 			  			  			 
	Endif             

	//Portaria 19
	M->TM9_ODREFE := aRefer[VAL(TM9->TM9_ODREFE)]
	M->TM9_OEREFE := aRefer[VAL(TM9->TM9_OEREFE)]
	M->TM9_ODRESU := aResul[VAL(TM9->TM9_ODRESU)]
	M->TM9_OERESU := aResul[VAL(TM9->TM9_OERESU)]

	//Origem Anormalidade
	cIndArray := If(Empty(TM9->TM9_ODORIG),"1",TM9->TM9_ODORIG)
	M->TM9_ODORIG := cIndArray
	cIndArray := If(Empty(TM9->TM9_OEORIG),"1",TM9->TM9_OEORIG)
	M->TM9_OEORIG := cIndArray
				
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para armazenar o Resultado da Via Ossea³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Limiares
M2_OD05KH := SPACE(3)
M2_OD1KHZ := SPACE(3)
M2_OD2KHZ := SPACE(3)
M2_OD3KHZ := SPACE(3)
M2_OD4KHZ := SPACE(3)
//Mascaramento
M2_ODMA50 := SPACE(3)
M2_ODMA10 := SPACE(3)
M2_ODMA20 := SPACE(3)
M2_ODMA30 := SPACE(3)
M2_ODMA40 := SPACE(3)
//Limiares Ausentes
M2_ODAS50 := SPACE(3)
M2_ODAS10 := SPACE(3)
M2_ODAS20 := SPACE(3)
M2_ODAS30 := SPACE(3)
M2_ODAS40 := SPACE(3)
//Limiares
M2_OE05KH := SPACE(3)
M2_OE1KHZ := SPACE(3)
M2_OE2KHZ := SPACE(3)
M2_OE3KHZ := SPACE(3)
M2_OE4KHZ := SPACE(3)
//Mascaramento
M2_OEMA50 := SPACE(3)
M2_OEMA10 := SPACE(3)
M2_OEMA20 := SPACE(3)
M2_OEMA30 := SPACE(3)
M2_OEMA40 := SPACE(3)
//Mascaramento
M2_OEAS50 := SPACE(3)
M2_OEAS10 := SPACE(3)
M2_OEAS20 := SPACE(3)
M2_OEAS30 := SPACE(3)
M2_OEAS40 := SPACE(3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o Resultado da Via Ossea ja existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "TM9" )
dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
If dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "2" )	  //Via Ossea

	If !lAerea  //Se foi gravado apenas o Resultado da Via Ossea
		//----- Outras Informacoes ----------//
		//Meatoscopia
		M->TM9_ODMEAT := TM9->TM9_ODMEAT
		M->TM9_OEMEAT := TM9->TM9_OEMEAT
		//Logoaudiometria
		M->TM9_ODRECF := TM9->TM9_ODRECF
		M->TM9_ODREMO := TM9->TM9_ODREMO
		M->TM9_ODREDI := TM9->TM9_ODREDI
		M->TM9_OERECF := TM9->TM9_OERECF
		M->TM9_OEREMO := TM9->TM9_OEREMO
		M->TM9_OEREDI := TM9->TM9_OEREDI		
		If lUpdMdt87
			M->TM9_ODMSRT := TM9->TM9_ODMSRT
			M->TM9_ODSDT  := TM9->TM9_ODSDT
			M->TM9_ODMIRF := TM9->TM9_ODMIRF
			M->TM9_OEMSRT := TM9->TM9_OEMSRT
			M->TM9_OESDT  := TM9->TM9_OESDT
			M->TM9_OEMIRF := TM9->TM9_OEMIRF
		Endif
		//Hrs Repouso
		M->TM9_REPOUS := TM9->TM9_REPOUS	
		//Equipamento
		M->TM9_EQPTO  := TM9->TM9_EQPTO
		M->TM9_DTAFER := TM9->TM9_DTAFER
		M->TM9_DTCALI := TM9->TM9_DTCALI	
		M->TM9_USURES := TM9->TM9_USURES	
		//----------------------------------//    			
	Endif

	If lUpdMdt87
		M2_ODLMIN := TM9->TM9_ODLMIN
		M2_ODLMAX := TM9->TM9_ODLMAX
		M2_OELMIN := TM9->TM9_OELMIN
		M2_OELMAX := TM9->TM9_OELMAX
	Endif
	
	//Limiares
	M2_OD05KH := NG120DtoC(TM9->TM9_OD05KH, @lA_VO_OD[1] , TM9->TM9_ODAS50 )
	M2_OD1KHZ := NG120DtoC(TM9->TM9_OD1KHZ, @lA_VO_OD[2] , TM9->TM9_ODAS10 )
	M2_OD2KHZ := NG120DtoC(TM9->TM9_OD2KHZ, @lA_VO_OD[3] , TM9->TM9_ODAS20 )
	M2_OD3KHZ := NG120DtoC(TM9->TM9_OD3KHZ, @lA_VO_OD[4] , TM9->TM9_ODAS30 )
	M2_OD4KHZ := NG120DtoC(TM9->TM9_OD4KHZ, @lA_VO_OD[5] , TM9->TM9_ODAS40 )
	//Mascaramento
	M2_ODMA50 := fMkToChar(TM9->TM9_ODMA50, @lM_VO_OD[1] , lA_VO_OD[1] )
	M2_ODMA10 := fMkToChar(TM9->TM9_ODMA10, @lM_VO_OD[2] , lA_VO_OD[2] )
	M2_ODMA20 := fMkToChar(TM9->TM9_ODMA20, @lM_VO_OD[3] , lA_VO_OD[3] )
	M2_ODMA30 := fMkToChar(TM9->TM9_ODMA30, @lM_VO_OD[4] , lA_VO_OD[4] )
	M2_ODMA40 := fMkToChar(TM9->TM9_ODMA40, @lM_VO_OD[5] , lA_VO_OD[5] )

	//Lineares
	M2_OE05KH := NG120DtoC(TM9->TM9_OE05KH, @lA_VO_OE[1] , TM9->TM9_OEAS50 )
	M2_OE1KHZ := NG120DtoC(TM9->TM9_OE1KHZ, @lA_VO_OE[2] , TM9->TM9_OEAS10 )
	M2_OE2KHZ := NG120DtoC(TM9->TM9_OE2KHZ, @lA_VO_OE[3] , TM9->TM9_OEAS20 )
	M2_OE3KHZ := NG120DtoC(TM9->TM9_OE3KHZ, @lA_VO_OE[4] , TM9->TM9_OEAS30 )
	M2_OE4KHZ := NG120DtoC(TM9->TM9_OE4KHZ, @lA_VO_OE[5] , TM9->TM9_OEAS40 )
	//Mascaramento
	M2_OEMA50 := fMkToChar(TM9->TM9_OEMA50, @lM_VO_OE[1] , lM_VO_OE[1] )
	M2_OEMA10 := fMkToChar(TM9->TM9_OEMA10, @lM_VO_OE[2] , lM_VO_OE[2] )
	M2_OEMA20 := fMkToChar(TM9->TM9_OEMA20, @lM_VO_OE[3] , lM_VO_OE[3] )
	M2_OEMA30 := fMkToChar(TM9->TM9_OEMA30, @lM_VO_OE[4] , lM_VO_OE[4] )
	M2_OEMA40 := fMkToChar(TM9->TM9_OEMA40, @lM_VO_OE[5] , lM_VO_OE[5] )

Endif                 

NOEQUIP1()

VNomeUsu(M->TM9_USURES)

nOPCA := 0
nCorAzul := 16742173

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Array dos Resultados Anteriores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetHis   := fResulAnt() //Carrega resultados anteriores
aDadosHis := aRetHis[1]
aHead_His := aRetHis[2]
aHistorTM9:= aRetHis[3]
aBoxDtEx  := aRetHis[4]
cBoxDtEx  := aBoxDtEx[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aTitles,OemToAnsi("Resultado Atual x Referência")) //"Resultado Atual x Referência"
Aadd(aPages,"Header 1")
nControl++
Aadd(aTitles,OemToAnsi(STR0149)) //"Parecer Clínico"
Aadd(aPages,"Header 2")
nControl++
Aadd(aTitles,OemToAnsi(STR0089)) //"Logoaudiometria"
Aadd(aPages,"Header 3")
nControl++
Aadd(aTitles,OemToAnsi("&Outras Informações")) //"&Outras Informações"
Aadd(aPages,"Header 4")
nControl++                            
           
DEFINE FONT oFont NAME "Arial" SIZE 0,-11

_nPosTela := If(lFlatMode,36,36)+If(lUpdMdt87 .and. lUpdLimMk,2,0)
Define MsDialog oDlg Title STR0090 From 0,0 To _nPosTela,118 Of oMainWnd COLOR CLR_BLACK,CLR_WHITE //"Resultado - Exame Audiométrico"
oPanelDlg:= tPanel():New(01,01,,oDlg,,,,,,0,0)
oPanelDlg:Align := CONTROL_ALIGN_ALLCLIENT

oPanel:= tPanel():New(01,01,,oPanelDlg,,,,CLR_BLACK,14211288,10,10)
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

@ 0.3,0.6 Say   STR0150  Of oPanel //"Ficha Médica"
@ 0.2,006 MsGet TM0->TM0_NUMFIC Size 30,10 Of oPanel When .F.
@ 0.2,011 MsGet TM0->TM0_NOMFIC Size 120,10 Of oPanel When .F.

oFolder := TFolder():New(2,0,aTitles,aPages,oPanelDlg,,,,.f.,.f.,482.7,230+If(lUpdMdt87 .and. lUpdLimMk,20,0),)
oFolder:aDialogs[1]:oFont := oDlg:oFont
oFolder:aDialogs[2]:oFont := oDlg:oFont
oFolder:aDialogs[3]:oFont := oDlg:oFont
oFolder:aDialogs[4]:oFont := oDlg:oFont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 01                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanelF1:=TPanel():New(0,0,,oFolder:aDialogs[1],,,,,CLR_WHITE,10,10,.F.,.F.)
oPanelF1:Align := CONTROL_ALIGN_ALLCLIENT
//-------------------------------------------------------------------------------------//
//VIA AEREA - ORELHA DIREITA  
//-------------------------------------------------------------------------------------//
@ 0.2,0.2 TO 3.7+If(lUpdMdt87 .and. lUpdLimMk,1.2,0),28.9 LABEL STR0151 OF oPanelF1 Color CLR_HRED //"Via Aérea"

	//-------------------------------------------------------------------------------------//
	//Limiares - Direita e Esquerda
	//-------------------------------------------------------------------------------------//
	If l025od
		@ 0.9,1.3 SAY OemToAnsi("0,25") OF oPanelF1 Color CLR_HRED
		@ 1.5,0.6 MSGET M->TM9_OD025K SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD025K) OF oPanelF1
	Endif
	@ 0.9,5.35 SAY OemToAnsi("0,5") OF oPanelF1 Color CLR_HRED
	@ 1.5,4.1  MSGET M->TM9_OD05KH SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD05KH) .and. fAvgCalc() OF oPanelF1
	@ 0.9,9.1  SAY OemToAnsi("1") OF oPanelF1 Color CLR_HRED
	@ 1.5,7.6  MSGET M->TM9_OD1KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD1KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,12.6 SAY OemToAnsi("2") OF oPanelF1 Color CLR_HRED
	@ 1.5,11.1 MSGET M->TM9_OD2KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD2KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,16.1 SAY OemToAnsi("3") OF oPanelF1 Color CLR_HRED
	@ 1.5,14.6 MSGET M->TM9_OD3KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD3KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,19.6 SAY OemToAnsi("4") OF oPanelF1 Color CLR_HRED
	@ 1.5,18.1 MSGET M->TM9_OD4KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD4KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,23.1 SAY OemToAnsi("6") OF oPanelF1 Color CLR_HRED
	@ 1.5,21.6 MSGET M->TM9_OD6KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD6KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,26.6 SAY OemToAnsi("8") OF oPanelF1 Color CLR_HRED
	@ 1.5,25.1 MSGET M->TM9_OD8KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OD8KHZ) .and. fAltFocus(1) OF oPanelF1

	If l025oe
		@ 0.9,30.3  SAY OemToAnsi("0,25") OF oPanelF1 Color nCorAzul
		@ 1.5,29.6 MSGET oAeDir25 Var M->TM9_OE025K SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE025K) OF oPanelF1
	Endif
	@ 0.9,34.35 SAY OemToAnsi("0,5") OF oPanelF1 Color nCorAzul
	@ 1.5,33.1 MSGET oAeDir50 Var M->TM9_OE05KH SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE05KH) .and. fAvgCalc() OF oPanelF1
	@ 0.9,38.1  SAY OemToAnsi("1") OF oPanelF1 Color nCorAzul
	@ 1.5,36.6 MSGET M->TM9_OE1KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE1KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,41.6  SAY OemToAnsi("2") OF oPanelF1 Color nCorAzul
	@ 1.5,40.1 MSGET M->TM9_OE2KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE2KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,45.1  SAY OemToAnsi("3") OF oPanelF1 Color nCorAzul
	@ 1.5,43.6 MSGET M->TM9_OE3KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE3KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,48.6  SAY OemToAnsi("4") OF oPanelF1 Color nCorAzul
	@ 1.5,47.1 MSGET M->TM9_OE4KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE4KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,52.1  SAY OemToAnsi("6") OF oPanelF1 Color nCorAzul
	@ 1.5,50.6 MSGET M->TM9_OE6KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE6KHZ) .and. fAvgCalc() OF oPanelF1
	@ 0.9,55.6  SAY OemToAnsi("8") OF oPanelF1 Color nCorAzul
	@ 1.5,54.1 MSGET M->TM9_OE8KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OE8KHZ) .and. fAltFocus(2) OF oPanelF1

If l025od
	@ 2.3,1.6 SAY "M" OF oPanelF1 Color CLR_HRED
	@ 2.3,3.2 SAY "A" OF oPanelF1 Color CLR_HRED
	@ 28,04   Checkbox oM_VA_OD[1] Var lM_VA_OD[1] On Change ValChkMas( lM_VA_OD[1] , oA_VA_OD[1] , "M->TM9_ODMA25" ) Prompt " " Size 30,7 OF oPanelF1
	@ 28,17   Checkbox oA_VA_OD[1] Var lA_VA_OD[1] On Change ValChkAus( lA_VA_OD[1] , oA_VA_OD[2] , "M->TM9_ODMA25" , "M->TM9_OD025K" , @lM_VA_OD[1] ) Prompt " " Size 30,7 OF oPanelF1
Endif
@ 2.3,5.1  SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,6.7  SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,32    Checkbox oM_VA_OD[2] Var lM_VA_OD[2] On Change ValChkMas( lM_VA_OD[2] , oA_VA_OD[2] , "M->TM9_ODMA50" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,45    Checkbox oA_VA_OD[2] Var lA_VA_OD[2] On Change ValChkAus( lA_VA_OD[2] , oA_VA_OD[3] , "M->TM9_ODMA50" , "M->TM9_OD05KH" , @lM_VA_OD[2] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,8.6  SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,10.2 SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,60    Checkbox oM_VA_OD[3] Var lM_VA_OD[3] On Change ValChkMas( lM_VA_OD[3] , oA_VA_OD[3] , "M->TM9_ODMA10" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,73    Checkbox oA_VA_OD[3] Var lA_VA_OD[3] On Change ValChkAus( lA_VA_OD[3] , oA_VA_OD[4] , "M->TM9_ODMA10" , "M->TM9_OD1KHZ" , @lM_VA_OD[3] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,12.1 SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,13.7 SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,88    Checkbox oM_VA_OD[4] Var lM_VA_OD[4] On Change ValChkMas( lM_VA_OD[4] , oA_VA_OD[4] , "M->TM9_ODMA20" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,101   Checkbox oA_VA_OD[4] Var lA_VA_OD[4] On Change ValChkAus( lA_VA_OD[4] , oA_VA_OD[5] , "M->TM9_ODMA20" , "M->TM9_OD2KHZ" , @lM_VA_OD[4] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,15.6 SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,17.2 SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,116   Checkbox oM_VA_OD[5] Var lM_VA_OD[5] On Change ValChkMas( lM_VA_OD[5] , oA_VA_OD[5] , "M->TM9_ODMA30" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,129   Checkbox oA_VA_OD[5] Var lA_VA_OD[5] On Change ValChkAus( lA_VA_OD[5] , oA_VA_OD[6] , "M->TM9_ODMA30" , "M->TM9_OD3KHZ" , @lM_VA_OD[5] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,19.1 SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,20.7 SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,144   Checkbox oM_VA_OD[6] Var lM_VA_OD[6] On Change ValChkMas( lM_VA_OD[6] , oA_VA_OD[6] , "M->TM9_ODMA40" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,157   Checkbox oA_VA_OD[6] Var lA_VA_OD[6] On Change ValChkAus( lA_VA_OD[6] , oA_VA_OD[7] , "M->TM9_ODMA40" , "M->TM9_OD4KHZ" , @lM_VA_OD[6] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,22.6 SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,24.2 SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,172   Checkbox oM_VA_OD[7] Var lM_VA_OD[7] On Change ValChkMas( lM_VA_OD[7] , oA_VA_OD[7] , "M->TM9_ODMA60" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,185   Checkbox oA_VA_OD[7] Var lA_VA_OD[7] On Change ValChkAus( lA_VA_OD[7] , oA_VA_OD[8] , "M->TM9_ODMA60" , "M->TM9_OD6KHZ" , @lM_VA_OD[7] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,26.1 SAY "M" OF oPanelF1 Color CLR_HRED
@ 2.3,27.7 SAY "A" OF oPanelF1 Color CLR_HRED
@ 28,200   Checkbox oM_VA_OD[8] Var lM_VA_OD[8] On Change ValChkMas( lM_VA_OD[8] , oA_VA_OD[8] , "M->TM9_ODMA80" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,213   Checkbox oA_VA_OD[8] Var lA_VA_OD[8] On Change ValChkAus( lA_VA_OD[8] , oA_VA_OD[7] , "M->TM9_ODMA80" , "M->TM9_OD8KHZ" , @lM_VA_OD[8] ) Prompt " " Size 30,7 OF oPanelF1

//-------------------------------------------------------------------------------------//
//VIA AEREA - ORELHA ESQUERDA
//-------------------------------------------------------------------------------------//
@ 0.2,29.2 TO 3.7+If(lUpdMdt87 .and. lUpdLimMk,1.2,0),57.9 LABEL STR0151 OF oPanelF1 Color nCorAzul //"Via Aérea"

If l025od
	@ 2.3,30.6 SAY "M" OF oPanelF1 Color nCorAzul
	@ 2.3,32.2 SAY "A" OF oPanelF1 Color nCorAzul
	@ 28,236   Checkbox oM_VA_OE[1] Var lM_VA_OE[1] On Change ValChkMas( lM_VA_OE[1] , oA_VA_OE[1] , "M->TM9_OEMA25" ) Prompt " " Size 30,7 OF oPanelF1
	@ 28,249   Checkbox oA_VA_OE[1] Var lA_VA_OE[1] On Change ValChkAus( lA_VA_OE[1] , oA_VA_OE[2] , "M->TM9_OEMA25" , "M->TM9_OE025K" , @lM_VA_OE[1] ) Prompt " " Size 30,7 OF oPanelF1
Endif
@ 2.3,34.1 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,35.7 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,264   Checkbox oM_VA_OE[2] Var lM_VA_OE[2] On Change ValChkMas( lM_VA_OE[2] , oA_VA_OE[2] , "M->TM9_OEMA50" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,277   Checkbox oA_VA_OE[2] Var lA_VA_OE[2] On Change ValChkAus( lA_VA_OE[2] , oA_VA_OE[3] , "M->TM9_OEMA50" , "M->TM9_OE05KH" , @lM_VA_OE[2] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,37.6 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,39.2 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,292   Checkbox oM_VA_OE[3] Var lM_VA_OE[3] On Change ValChkMas( lM_VA_OE[3] , oA_VA_OE[3] , "M->TM9_OEMA10" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,305   Checkbox oA_VA_OE[3] Var lA_VA_OE[3] On Change ValChkAus( lA_VA_OE[3] , oA_VA_OE[4] , "M->TM9_OEMA10" , "M->TM9_OE1KHZ" , @lM_VA_OE[3] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,41.1 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,42.7 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,320   Checkbox oM_VA_OE[4] Var lM_VA_OE[4] On Change ValChkMas( lM_VA_OE[4] , oA_VA_OE[4] , "M->TM9_OEMA20" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,333   Checkbox oA_VA_OE[4] Var lA_VA_OE[4] On Change ValChkAus( lA_VA_OE[4] , oA_VA_OE[5] , "M->TM9_OEMA20" , "M->TM9_OE2KHZ" , @lM_VA_OE[4] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,44.6 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,46.2 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,348   Checkbox oM_VA_OE[5] Var lM_VA_OE[5] On Change ValChkMas( lM_VA_OE[5] , oA_VA_OE[5] , "M->TM9_OEMA30" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,361   Checkbox oA_VA_OE[5] Var lA_VA_OE[5] On Change ValChkAus( lA_VA_OE[5] , oA_VA_OE[6] , "M->TM9_OEMA30" , "M->TM9_OE3KHZ" , @lM_VA_OE[5] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,48.1 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,49.7 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,376   Checkbox oM_VA_OE[6] Var lM_VA_OE[6] On Change ValChkMas( lM_VA_OE[6] , oA_VA_OE[6] , "M->TM9_OEMA40" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,389   Checkbox oA_VA_OE[6] Var lA_VA_OE[6] On Change ValChkAus( lA_VA_OE[6] , oA_VA_OE[7] , "M->TM9_OEMA40" , "M->TM9_OE4KHZ" , @lM_VA_OE[6] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,51.6 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,53.2 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,404   Checkbox oM_VA_OE[7] Var lM_VA_OE[7] On Change ValChkMas( lM_VA_OE[7] , oA_VA_OE[7] , "M->TM9_OEMA60" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,417   Checkbox oA_VA_OE[7] Var lA_VA_OE[7] On Change ValChkAus( lA_VA_OE[7] , oA_VA_OE[8] , "M->TM9_OEMA60" , "M->TM9_OE6KHZ" , @lM_VA_OE[7] ) Prompt " " Size 30,7 OF oPanelF1
@ 2.3,55.1 SAY "M" OF oPanelF1 Color nCorAzul
@ 2.3,56.7 SAY "A" OF oPanelF1 Color nCorAzul
@ 28,432   Checkbox oM_VA_OE[8] Var lM_VA_OE[8] On Change ValChkMas( lM_VA_OE[8] , oA_VA_OE[8] , "M->TM9_OEMA80" ) Prompt " " Size 30,7 OF oPanelF1
@ 28,445   Checkbox oA_VA_OE[8] Var lA_VA_OE[8] On Change ValChkAus( lA_VA_OE[8] , oA_VA_OE[7] , "M->TM9_OEMA80" , "M->TM9_OE8KHZ" , @lM_VA_OE[8] ) Prompt " " Size 30,7 OF oPanelF1

//-------------------------------------------------------------------------------------//
//Via Aerea (Mascaramento) - Orelha Direita
//-------------------------------------------------------------------------------------//
@ 2.9,0.6  MSGET M->TM9_ODMA25 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA25) OF oPanelF1 When (lM_VA_OD[1])
@ 2.9,4.1  MSGET M->TM9_ODMA50 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA50) OF oPanelF1 When (lM_VA_OD[2])
@ 2.9,7.6  MSGET M->TM9_ODMA10 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA10) OF oPanelF1 When (lM_VA_OD[3])
@ 2.9,11.1 MSGET M->TM9_ODMA20 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA20) OF oPanelF1 When (lM_VA_OD[4])
@ 2.9,14.6 MSGET M->TM9_ODMA30 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA30) OF oPanelF1 When (lM_VA_OD[5])
@ 2.9,18.1 MSGET M->TM9_ODMA40 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA40) OF oPanelF1 When (lM_VA_OD[6])
@ 2.9,21.6 MSGET M->TM9_ODMA60 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA60) OF oPanelF1 When (lM_VA_OD[7])
@ 2.9,25.1 MSGET M->TM9_ODMA80 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_ODMA80) OF oPanelF1 When (lM_VA_OD[8])

//-------------------------------------------------------------------------------------//
//Via Aerea (Mascaramento) - Orelha Esquerda
//-------------------------------------------------------------------------------------//
@ 2.9,29.6 MSGET M->TM9_OEMA25 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA25) OF oPanelF1 When (lM_VA_OE[1])
@ 2.9,33.1 MSGET M->TM9_OEMA50 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA50) OF oPanelF1 When (lM_VA_OE[2])
@ 2.9,36.6 MSGET M->TM9_OEMA10 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA10) OF oPanelF1 When (lM_VA_OE[3])
@ 2.9,40.1 MSGET M->TM9_OEMA20 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA20) OF oPanelF1 When (lM_VA_OE[4])
@ 2.9,43.6 MSGET M->TM9_OEMA30 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA30) OF oPanelF1 When (lM_VA_OE[5])
@ 2.9,47.1 MSGET M->TM9_OEMA40 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA40) OF oPanelF1 When (lM_VA_OE[6])
@ 2.9,50.6 MSGET M->TM9_OEMA60 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA60) OF oPanelF1 When (lM_VA_OE[7])
@ 2.9,54.1 MSGET M->TM9_OEMA80 SIZE 26,10 Picture "@!" Valid CheckDB(M->TM9_OEMA80) OF oPanelF1 When (lM_VA_OE[8])

nLinA := 2.9
nLinB := 77
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limites de Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdMdt87 .and. lUpdLimMk
	@ nLinA+0.9,0.6  SAY OemToAnsi("Valores de") OF oPanelF1 Color CLR_HRED //"Valores de"
	@ nLinA+1.4,0.6  SAY OemToAnsi("Mascaramento:") OF oPanelF1 Color CLR_HRED //"Mascaramento:"
	@ nLinA+1.1,6.6  SAY OemToAnsi("Mínimo") OF oPanelF1 Color CLR_HRED //"Mínimo"
	@ nLinA+1.0,9.1  MSGET M->TM9_ODLMIN SIZE 10,10 Picture "@!" Valid CheckDB(M->TM9_ODLMIN) OF oPanelF1
	@ nLinA+1.1,12.3 SAY OemToAnsi("Máximo") OF oPanelF1 Color CLR_HRED //"Máximo"
	@ nLinA+1.0,15.1 MSGET M->TM9_ODLMAX SIZE 10,10 Picture "@!" Valid CheckDB(M->TM9_ODLMAX) OF oPanelF1

	@ nLinA+0.9,29.6 SAY OemToAnsi("Valores de") OF oPanelF1 Color nCorAzul //"Valores de"
	@ nLinA+1.4,29.6 SAY OemToAnsi("Mascaramento:") OF oPanelF1 Color nCorAzul //"Mascaramento:"
	@ nLinA+1.1,35.6 SAY OemToAnsi("Mínimo") OF oPanelF1 Color nCorAzul //"Mínimo"
	@ nLinA+1.0,38.1 MSGET M->TM9_OELMIN SIZE 10,10 Picture "@!" Valid CheckDB(M->TM9_OELMIN) OF oPanelF1
	@ nLinA+1.1,41.3 SAY OemToAnsi("Máximo") OF oPanelF1 Color nCorAzul //"Máximo"
	@ nLinA+1.0,44.1 MSGET M->TM9_OELMAX SIZE 10,10 Picture "@!" Valid CheckDB(M->TM9_OELMAX) OF oPanelF1

	nLinA += 1.2
	nLinB += 16
Endif

//-------------------------------------------------------------------------------------//
//Via Ossea
//-------------------------------------------------------------------------------------//

@ nLinA+0.9,0.2 TO nLinA+4.3+If(lUpdMdt87 .and. lUpdLimMk,1.2,0),18.2 LABEL STR0152 OF oPanelF1 Color CLR_HRED //"Via Óssea"
@ nLinA+1.8,1.3  SAY OemToAnsi("0,5") OF oPanelF1 Color CLR_HRED
@ nLinA+2.4,0.6  MSGET oLeft05 Var M2_OD05KH SIZE 26,10 Picture "@!" Valid CheckDB(M2_OD05KH,.T.) OF oPanelF1
@ nLinA+1.8,5.35 SAY OemToAnsi("1") OF oPanelF1 Color CLR_HRED
@ nLinA+2.4,4.1  MSGET M2_OD1KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OD1KHZ,.T.) OF oPanelF1
@ nLinA+1.8,9.1  SAY OemToAnsi("2") OF oPanelF1 Color CLR_HRED
@ nLinA+2.4,7.6  MSGET M2_OD2KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OD2KHZ,.T.) OF oPanelF1
@ nLinA+1.8,12.6 SAY OemToAnsi("3") OF oPanelF1 Color CLR_HRED
@ nLinA+2.4,11.1 MSGET M2_OD3KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OD3KHZ,.T.) OF oPanelF1
@ nLinA+1.8,16.1 SAY OemToAnsi("4") OF oPanelF1 Color CLR_HRED
@ nLinA+2.4,14.6 MSGET M2_OD4KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OD4KHZ,.T.) .and. fAltFocus(If(l025oe,3,4)) OF oPanelF1

@ nLinA+1.8,30.3 SAY OemToAnsi("0,5") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,29.6 MSGET oRight05 Var M2_OE05KH SIZE 26,10 Picture "@!" Valid CheckDB(M2_OE05KH,.T.) OF oPanelF1
@ nLinA+1.8,34.6 SAY OemToAnsi("1") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,33.1 MSGET M2_OE1KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OE1KHZ,.T.) OF oPanelF1
@ nLinA+1.8,38.1 SAY OemToAnsi("2") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,36.6 MSGET M2_OE2KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OE2KHZ,.T.) OF oPanelF1
@ nLinA+1.8,41.6 SAY OemToAnsi("3") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,40.1 MSGET M2_OE3KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OE3KHZ,.T.) OF oPanelF1
@ nLinA+1.8,45.1 SAY OemToAnsi("4") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,43.6 MSGET M2_OE4KHZ SIZE 26,10 Picture "@!" Valid CheckDB(M2_OE4KHZ,.T.) OF oPanelF1

@ nLinA+3.2,1.6  SAY "M" OF oPanelF1 Color CLR_HRED
@ nLinA+3.2,3.2  SAY "A" OF oPanelF1 Color CLR_HRED
@ nLinB,04  Checkbox oM_VO_OD[1] Var lM_VO_OD[1] On Change ValChkMas( lM_VO_OD[1] , oA_VO_OD[1] , "M2_ODMA50" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,17  Checkbox oA_VO_OD[1] Var lA_VO_OD[1] On Change ValChkAus( lA_VO_OD[1] , oA_VO_OD[2] , "M2_ODMA50" , "M2_OD05KH" , @lM_VO_OD[1] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,5.1  SAY "M" OF oPanelF1 Color CLR_HRED
@ nLinA+3.2,6.7  SAY "A" OF oPanelF1 Color CLR_HRED
@ nLinB,32  Checkbox oM_VO_OD[2] Var lM_VO_OD[2] On Change ValChkMas( lM_VO_OD[2] , oA_VO_OD[2] , "M2_ODMA10" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,45  Checkbox oA_VO_OD[2] Var lA_VO_OD[2] On Change ValChkAus( lA_VO_OD[2] , oA_VO_OD[3] , "M2_ODMA10" , "M2_OD1KHZ" , @lM_VO_OD[2] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,8.6  SAY "M" OF oPanelF1 Color CLR_HRED
@ nLinA+3.2,10.2 SAY "A" OF oPanelF1 Color CLR_HRED
@ nLinB,60  Checkbox oM_VO_OD[3] Var lM_VO_OD[3] On Change ValChkMas( lM_VO_OD[3] , oA_VO_OD[3] , "M2_ODMA20" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,73  Checkbox oA_VO_OD[3] Var lA_VO_OD[3] On Change ValChkAus( lA_VO_OD[3] , oA_VO_OD[4] , "M2_ODMA20" , "M2_OD2KHZ" , @lM_VO_OD[3] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,12.1 SAY "M" OF oPanelF1 Color CLR_HRED
@ nLinA+3.2,13.7 SAY "A" OF oPanelF1 Color CLR_HRED
@ nLinB,88  Checkbox oM_VO_OD[4] Var lM_VO_OD[4] On Change ValChkMas( lM_VO_OD[4] , oA_VO_OD[4] , "M2_ODMA30" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,101 Checkbox oA_VO_OD[4] Var lA_VO_OD[4] On Change ValChkAus( lA_VO_OD[4] , oA_VO_OD[5] , "M2_ODMA30" , "M2_OD3KHZ" , @lM_VO_OD[4] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,15.6 SAY "M" OF oPanelF1 Color CLR_HRED
@ nLinA+3.2,17.2 SAY "A" OF oPanelF1 Color CLR_HRED
@ nLinB,116 Checkbox oM_VO_OD[5] Var lM_VO_OD[5] On Change ValChkMas( lM_VO_OD[5] , oA_VO_OD[5] , "M2_ODMA40" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,129 Checkbox oA_VO_OD[5] Var lA_VO_OD[5] On Change ValChkAus( lA_VO_OD[5] , oA_VO_OD[4] , "M2_ODMA40" , "M2_OD4KHZ" , @lM_VO_OD[5] ) Prompt " " Size 30,7 OF oPanelF1

@ nLinA+0.9,29.2 TO nLinA+4.3+If(lUpdMdt87 .and. lUpdLimMk,1.2,0),47.2 LABEL STR0152 OF oPanelF1 Color nCorAzul //"Via Óssea"

@ nLinA+3.2,30.6 SAY "M" OF oPanelF1 Color nCorAzul
@ nLinA+3.2,32.2 SAY "A" OF oPanelF1 Color nCorAzul
@ nLinB,236 Checkbox oM_VO_OE[1] Var lM_VO_OE[1] On Change ValChkMas( lM_VO_OE[1] , oA_VO_OE[1] , "M2_OEMA50" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,249 Checkbox oA_VO_OE[1] Var lA_VO_OE[1] On Change ValChkAus( lA_VO_OE[1] , oA_VO_OE[2] , "M2_OEMA50" , "M2_OE05KH" , @lM_VO_OE[1] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,34.1 SAY "M" OF oPanelF1 Color nCorAzul
@ nLinA+3.2,35.7 SAY "A" OF oPanelF1 Color nCorAzul
@ nLinB,264 Checkbox oM_VO_OE[2] Var lM_VO_OE[2] On Change ValChkMas( lM_VO_OE[2] , oA_VO_OE[2] , "M2_OEMA10" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,277 Checkbox oA_VO_OE[2] Var lA_VO_OE[2] On Change ValChkAus( lA_VO_OE[2] , oA_VO_OE[3] , "M2_OEMA10" , "M2_OE1KHZ" , @lM_VO_OE[2] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,37.6 SAY "M" OF oPanelF1 Color nCorAzul
@ nLinA+3.2,39.2 SAY "A" OF oPanelF1 Color nCorAzul
@ nLinB,292 Checkbox oM_VO_OE[3] Var lM_VO_OE[3] On Change ValChkMas( lM_VO_OE[3] , oA_VO_OE[3] , "M2_OEMA20" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,305 Checkbox oA_VO_OE[3] Var lA_VO_OE[3] On Change ValChkAus( lA_VO_OE[3] , oA_VO_OE[4] , "M2_OEMA20" , "M2_OE2KHZ" , @lM_VO_OE[3] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,41.1 SAY "M" OF oPanelF1 Color nCorAzul
@ nLinA+3.2,42.7 SAY "A" OF oPanelF1 Color nCorAzul
@ nLinB,320 Checkbox oM_VO_OE[4] Var lM_VO_OE[4] On Change ValChkMas( lM_VO_OE[4] , oA_VO_OE[4] , "M2_OEMA30" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,333 Checkbox oA_VO_OE[4] Var lA_VO_OE[4] On Change ValChkAus( lA_VO_OE[4] , oA_VO_OE[5] , "M2_OEMA30" , "M2_OE3KHZ" , @lM_VO_OE[4] ) Prompt " " Size 30,7 OF oPanelF1
@ nLinA+3.2,44.6 SAY "M" OF oPanelF1 Color nCorAzul
@ nLinA+3.2,46.2 SAY "A" OF oPanelF1 Color nCorAzul
@ nLinB,348 Checkbox oM_VO_OE[5] Var lM_VO_OE[5] On Change ValChkMas( lM_VO_OE[5] , oA_VO_OE[5] , "M2_OEMA40" ) Prompt " " Size 30,7 OF oPanelF1
@ nLinB,361 Checkbox oA_VO_OE[5] Var lA_VO_OE[5] On Change ValChkAus( lA_VO_OE[5] , oA_VO_OE[4] , "M2_OEMA40" , "M2_OE4KHZ" , @lM_VO_OE[5] ) Prompt " " Size 30,7 OF oPanelF1

//-------------------------------------------------------------------------------------//
//Via Ossea (Mascaramento) - Orelha Direita
//-------------------------------------------------------------------------------------//
@ nLinA+3.8,0.6  MSGET M2_ODMA50 SIZE 26,10 Picture "@!" Valid CheckDB(M2_ODMA50,.T.) OF oPanelF1 When (lM_VO_OD[1])
@ nLinA+3.8,4.1  MSGET M2_ODMA10 SIZE 26,10 Picture "@!" Valid CheckDB(M2_ODMA10,.T.) OF oPanelF1 When (lM_VO_OD[2])
@ nLinA+3.8,7.6  MSGET M2_ODMA20 SIZE 26,10 Picture "@!" Valid CheckDB(M2_ODMA20,.T.) OF oPanelF1 When (lM_VO_OD[3])
@ nLinA+3.8,11.1 MSGET M2_ODMA30 SIZE 26,10 Picture "@!" Valid CheckDB(M2_ODMA30,.T.) OF oPanelF1 When (lM_VO_OD[4])
@ nLinA+3.8,14.6 MSGET M2_ODMA40 SIZE 26,10 Picture "@!" Valid CheckDB(M2_ODMA40,.T.) OF oPanelF1 When (lM_VO_OD[5])

//-------------------------------------------------------------------------------------//
//Via Ossea (Mascaramento) - Orelha Esquerda
//-------------------------------------------------------------------------------------//
@ nLinA+3.8,29.6 MSGET M2_OEMA50 SIZE 26,10 Picture "@!" Valid CheckDB(M2_OEMA50,.T.) OF oPanelF1 When (lM_VO_OE[1])
@ nLinA+3.8,33.1 MSGET M2_OEMA10 SIZE 26,10 Picture "@!" Valid CheckDB(M2_OEMA10,.T.) OF oPanelF1 When (lM_VO_OE[2])
@ nLinA+3.8,36.6 MSGET M2_OEMA20 SIZE 26,10 Picture "@!" Valid CheckDB(M2_OEMA20,.T.) OF oPanelF1 When (lM_VO_OE[3])
@ nLinA+3.8,40.1 MSGET M2_OEMA30 SIZE 26,10 Picture "@!" Valid CheckDB(M2_OEMA30,.T.) OF oPanelF1 When (lM_VO_OE[4])
@ nLinA+3.8,43.6 MSGET M2_OEMA40 SIZE 26,10 Picture "@!" Valid CheckDB(M2_OEMA40,.T.) OF oPanelF1 When (lM_VO_OE[5])

//-------------------------------------------------------------------------------------//
//Via Aerea (Médias) - Orelha Direita
//-------------------------------------------------------------------------------------//
@ nLinA+0.9,18.4 TO nLinA+3.1,28.9 LABEL STR0082 OF oPanelF1 Color CLR_HRED //"Médias"
@ nLinA+1.8,20.1 SAY OemToAnsi("[.5,1,2]") OF oPanelF1  Color CLR_HRED
@ nLinA+2.4,19.3 MSGET M->TM9_ODMED5 SIZE 30,10 When .F. OF oPanelF1
@ nLinA+1.8,24.9 SAY OemToAnsi("[3,4,6]") OF oPanelF1 Color CLR_HRED
@ nLinA+2.4,24.1 MSGET M->TM9_ODMED3 SIZE 30,10 When .F. OF oPanelF1

//-------------------------------------------------------------------------------------//
//Via Aerea (Médias) - Orelha Esquerda
//-------------------------------------------------------------------------------------//
@ nLinA+0.9,47.4 TO nLinA+3.1,57.9 LABEL STR0082 OF oPanelF1 Color nCorAzul //"Médias"
@ nLinA+1.8,49.1 SAY OemToAnsi("[.5,1,2]") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,48.3 MSGET M->TM9_OEMED5 SIZE 30,10 When .F. OF oPanelF1
@ nLinA+1.8,53.9 SAY OemToAnsi("[3,4,6]") OF oPanelF1 Color nCorAzul
@ nLinA+2.4,53.1 MSGET M->TM9_OEMED3 SIZE 30,10 When .F. OF oPanelF1

//-------------------------------------------------------------------------------------//
//Via Aerea (Ind. Referencial) - Orelha Direita
//-------------------------------------------------------------------------------------//
@ nLinA+3.9,20.9 SAY OemToAnsi(STR0079) Of oPanelF1 Color CLR_HRED //"Referencial"
@ nLinA+3.8,25.1 COMBOBOX oCbx VAR M->TM9_ODREFE ITEMS aRefer SIZE 30,46 Of oPanelF1 

//-------------------------------------------------------------------------------------//
//Via Aerea (Ind. Referencial) - Orelha Esquerda
//-------------------------------------------------------------------------------------//
@ nLinA+3.9,49.9 SAY OemToAnsi(STR0079) Of oPanelF1 Color nCorAzul //"Referencial"
@ nLinA+3.8,54.1 COMBOBOX oCbx VAR M->TM9_OEREFE ITEMS aRefer SIZE 30,46 Of oPanelF1

nLinA += 3.8
nLinB += 28
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limites de Mascaramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUpdMdt87 .and. lUpdLimMk
	@ nLinA+0.9,0.6  SAY OemToAnsi("Valores de") OF oPanelF1 Color CLR_HRED //"Valores de"
	@ nLinA+1.4,0.6  SAY OemToAnsi("Mascaramento:") OF oPanelF1 Color CLR_HRED //"Mascaramento:"
	@ nLinA+1.1,6.6  SAY OemToAnsi("Mínimo") OF oPanelF1 Color CLR_HRED //"Mínimo"
	@ nLinA+1.0,9.1  MSGET M2_ODLMIN SIZE 10,10 Picture "@!" Valid CheckDB(M2_ODLMIN) OF oPanelF1
	@ nLinA+1.1,12.3 SAY OemToAnsi("Máximo") OF oPanelF1 Color CLR_HRED //"Máximo"
	@ nLinA+1.0,15.1 MSGET M2_ODLMAX SIZE 10,10 Picture "@!" Valid CheckDB(M2_ODLMAX) OF oPanelF1

	@ nLinA+0.9,29.6  SAY OemToAnsi("Valores de") OF oPanelF1 Color nCorAzul //"Valores de"
	@ nLinA+1.4,29.6  SAY OemToAnsi("Mascaramento:") OF oPanelF1 Color nCorAzul //"Mascaramento:"
	@ nLinA+1.1,35.6  SAY OemToAnsi("Mínimo") OF oPanelF1 Color nCorAzul //"Mínimo"
	@ nLinA+1.0,38.1  MSGET M2_OELMIN SIZE 10,10 Picture "@!" Valid CheckDB(M2_OELMIN) OF oPanelF1
	@ nLinA+1.1,41.3 SAY OemToAnsi("Máximo") OF oPanelF1 Color nCorAzul //"Máximo"
	@ nLinA+1.0,44.1 MSGET M2_OELMAX SIZE 10,10 Picture "@!" Valid CheckDB(M2_OELMAX) OF oPanelF1

	nLinA += 1.2
	nLinB += 18
Endif

//-------------------------------------------------------------------------------------//
//Panel Divisor
//-------------------------------------------------------------------------------------//
	oPanelDiv:=TPanel():New(nLinB,00,,oPanelF1,,,,,RGB(56,56,56),490,5,.F.,.F.)

//-------------------------------------------------------------------------------------//
//HISTORICO
//-------------------------------------------------------------------------------------//
	cOdMed3  := Space(6)
	cOdMed5  := Space(6)
	cOeMed3  := Space(6)
	cOeMed5  := Space(6)
	cIndODre := aRefer[2]
	cIndOEre := aRefer[2]
	cBoxDtEx := aBoxDtEx[Len(aBoxDtEx)]
	cH_VA_OD := {Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3)}
	cH_VA_OE := {Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3)}
	cH_VO_OD := {Space(3),Space(3),Space(3),Space(3),Space(3)}
	cH_VO_OE := {Space(3),Space(3),Space(3),Space(3),Space(3)}

	oPanelHis:=TPanel():New(nLinB+3,00,,oPanelF1,,,,,RGB(235,235,235),490,300,.F.,.F.)

	@ 0.3,0.2 SAY OemToAnsi(STR0153) Of oPanelHis //"Data do Exame"
	@ 0.2,5.4 COMBOBOX oCbxEx VAR cBoxDtEx ITEMS aBoxDtEx On Change MudaExame(oCbxEx) SIZE 67,46 Of oPanelHis 
	oCbxEx:nAT := Len(aBoxDtEx)

	//-------------------------------------------------------------------------------------//
	//Via Aerea (Ind. Referencial) - Orelha Direita
	//-------------------------------------------------------------------------------------//
	@ 0.3,20.9 SAY OemToAnsi(STR0079) Of oPanelHis Color CLR_HRED //"Referencial"
	@ 0.2,25.1 COMBOBOX oCbxOD1 VAR cIndODre ITEMS aRefer SIZE 30,46 Of oPanelHis When .F.

	//-------------------------------------------------------------------------------------//
	//Via Aerea (Ind. Referencial) - Orelha Esquerda
	//-------------------------------------------------------------------------------------//
	@ 0.3,49.9 SAY OemToAnsi(STR0079) Of oPanelHis Color nCorAzul //"Referencial"
	@ 0.2,54.1 COMBOBOX oCbxOE1 VAR cIndOEre ITEMS aRefer SIZE 30,46 Of oPanelHis When .F.

	//-------------------------------------------------------------------------------------//
	//VIA AEREA - ORELHA DIREITA  
	//-------------------------------------------------------------------------------------//
	@ 1.2,0.2 TO 3.8,28.9 LABEL STR0151 OF oPanelHis Color CLR_HRED //"Via Aérea"
	If l025od
		@ 1.9,1.3 SAY OemToAnsi("0,25") OF oPanelHis Color CLR_HRED
		@ 2.5,0.6 MSGET cH_VA_OD[1] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	Endif
	@ 1.9,5.35 SAY OemToAnsi("0,5") OF oPanelHis Color CLR_HRED
	@ 2.5,4.1  MSGET cH_VA_OD[2] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,9.1  SAY OemToAnsi("1") OF oPanelHis Color CLR_HRED
	@ 2.5,7.6  MSGET cH_VA_OD[3] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,12.6 SAY OemToAnsi("2") OF oPanelHis Color CLR_HRED
	@ 2.5,11.1 MSGET cH_VA_OD[4] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,16.1 SAY OemToAnsi("3") OF oPanelHis Color CLR_HRED
	@ 2.5,14.6 MSGET cH_VA_OD[5] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,19.6 SAY OemToAnsi("4") OF oPanelHis Color CLR_HRED
	@ 2.5,18.1 MSGET cH_VA_OD[6] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,23.1 SAY OemToAnsi("6") OF oPanelHis Color CLR_HRED
	@ 2.5,21.6 MSGET cH_VA_OD[7] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,26.6 SAY OemToAnsi("8") OF oPanelHis Color CLR_HRED
	@ 2.5,25.1 MSGET cH_VA_OD[8] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	
	If l025od
		@ 3.3,1.6 SAY "M" OF oPanelHis Color CLR_HRED
		@ 3.3,3.2 SAY "A" OF oPanelHis Color CLR_HRED
		@ 41,04   Checkbox oM_HA_OD[1] Var lM_HA_OD[1] Prompt " " Size 30,7 OF oPanelHis When .F.
		@ 41,17   Checkbox oA_HA_OD[1] Var lA_HA_OD[1] Prompt " " Size 30,7 OF oPanelHis When .F.
	Endif
	@ 3.3,5.1  SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,6.7  SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,32    Checkbox oM_HA_OD[2] Var lM_HA_OD[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,45    Checkbox oA_HA_OD[2] Var lA_HA_OD[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,8.6  SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,10.2 SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,60    Checkbox oM_HA_OD[3] Var lM_HA_OD[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,73    Checkbox oA_HA_OD[3] Var lA_HA_OD[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,12.1 SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,13.7 SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,88    Checkbox oM_HA_OD[4] Var lM_HA_OD[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,101   Checkbox oA_HA_OD[4] Var lA_HA_OD[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,15.6 SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,17.2 SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,116   Checkbox oM_HA_OD[5] Var lM_HA_OD[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,129   Checkbox oA_HA_OD[5] Var lA_HA_OD[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,19.1 SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,20.7 SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,144   Checkbox oM_HA_OD[6] Var lM_HA_OD[6] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,157   Checkbox oA_HA_OD[6] Var lA_HA_OD[6] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,22.6 SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,24.2 SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,172   Checkbox oM_HA_OD[7] Var lM_HA_OD[7] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,185   Checkbox oA_HA_OD[7] Var lA_HA_OD[7] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,26.1 SAY "M" OF oPanelHis Color CLR_HRED
	@ 3.3,27.7 SAY "A" OF oPanelHis Color CLR_HRED
	@ 41,200   Checkbox oM_HA_OD[8] Var lM_HA_OD[8] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,213   Checkbox oA_HA_OD[8] Var lA_HA_OD[8] Prompt " " Size 30,7 OF oPanelHis When .F.

	//-------------------------------------------------------------------------------------//
	//VIA AEREA - ORELHA ESQUERDA
	//-------------------------------------------------------------------------------------//
	@ 1.2,29.2 TO 3.8,57.9 LABEL STR0151 OF oPanelHis Color nCorAzul //"Via Aérea"
	If l025oe
		@ 1.9,30.3  SAY OemToAnsi("0,25") OF oPanelHis Color nCorAzul
		@ 2.5,29.6 MSGET cH_VA_OE[1] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	Endif
	@ 1.9,34.35 SAY OemToAnsi("0,5") OF oPanelHis Color nCorAzul
	@ 2.5,33.1 MSGET cH_VA_OE[2] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,38.1  SAY OemToAnsi("1") OF oPanelHis Color nCorAzul
	@ 2.5,36.6 MSGET cH_VA_OE[3] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,41.6  SAY OemToAnsi("2") OF oPanelHis Color nCorAzul
	@ 2.5,40.1 MSGET cH_VA_OE[4] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,45.1  SAY OemToAnsi("3") OF oPanelHis Color nCorAzul
	@ 2.5,43.6 MSGET cH_VA_OE[5] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,48.6  SAY OemToAnsi("4") OF oPanelHis Color nCorAzul
	@ 2.5,47.1 MSGET cH_VA_OE[6] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,52.1  SAY OemToAnsi("6") OF oPanelHis Color nCorAzul
	@ 2.5,50.6 MSGET cH_VA_OE[7] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 1.9,55.6  SAY OemToAnsi("8") OF oPanelHis Color nCorAzul
	@ 2.5,54.1 MSGET cH_VA_OE[8] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	
	If l025od
		@ 3.3,30.6 SAY "M" OF oPanelHis Color nCorAzul
		@ 3.3,32.2 SAY "A" OF oPanelHis Color nCorAzul
		@ 41,236   Checkbox oM_HA_OE[1] Var lM_HA_OE[1] Prompt " " Size 30,7 OF oPanelHis When .F.
		@ 41,249   Checkbox oA_HA_OE[1] Var lA_HA_OE[1] Prompt " " Size 30,7 OF oPanelHis When .F.
	Endif
	@ 3.3,34.1 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,35.7 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,264   Checkbox oM_HA_OE[2] Var lM_HA_OE[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,277   Checkbox oA_HA_OE[2] Var lA_HA_OE[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,37.6 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,39.2 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,292   Checkbox oM_HA_OE[3] Var lM_HA_OE[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,305   Checkbox oA_HA_OE[3] Var lA_HA_OE[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,41.1 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,42.7 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,320   Checkbox oM_HA_OE[4] Var lM_HA_OE[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,333   Checkbox oA_HA_OE[4] Var lA_HA_OE[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,44.6 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,46.2 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,348   Checkbox oM_HA_OE[5] Var lM_HA_OE[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,361   Checkbox oA_HA_OE[5] Var lA_HA_OE[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,48.1 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,49.7 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,376   Checkbox oM_HA_OE[6] Var lM_HA_OE[6] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,389   Checkbox oA_HA_OE[6] Var lA_HA_OE[6] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,51.6 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,53.2 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,404   Checkbox oM_HA_OE[7] Var lM_HA_OE[7] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,417   Checkbox oA_HA_OE[7] Var lA_HA_OE[7] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 3.3,55.1 SAY "M" OF oPanelHis Color nCorAzul
	@ 3.3,56.7 SAY "A" OF oPanelHis Color nCorAzul
	@ 41,432   Checkbox oM_HA_OE[8] Var lM_HA_OE[8] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 41,445   Checkbox oA_HA_OE[8] Var lA_HA_OE[8] Prompt " " Size 30,7 OF oPanelHis When .F.

	//-------------------------------------------------------------------------------------//
	//Via Ossea - Orelha Direita
	//-------------------------------------------------------------------------------------//
	@ 3.9,0.2 TO 6.6,18.2 LABEL STR0152 OF oPanelHis Color CLR_HRED //"Via Óssea"
	@ 4.8,1.3  SAY OemToAnsi("0,5") OF oPanelHis Color CLR_HRED
	@ 5.4,0.6  MSGET cH_VO_OD[1] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,5.35 SAY OemToAnsi("1") OF oPanelHis Color CLR_HRED
	@ 5.4,4.1  MSGET cH_VO_OD[2] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,9.1  SAY OemToAnsi("2") OF oPanelHis Color CLR_HRED
	@ 5.4,7.6  MSGET cH_VO_OD[3] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,12.6 SAY OemToAnsi("3") OF oPanelHis Color CLR_HRED
	@ 5.4,11.1 MSGET cH_VO_OD[4] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,16.1 SAY OemToAnsi("4") OF oPanelHis Color CLR_HRED
	@ 5.4,14.6 MSGET cH_VO_OD[5] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	
	@ 6.2,1.6  SAY "M" OF oPanelHis Color CLR_HRED
	@ 6.2,3.2  SAY "A" OF oPanelHis Color CLR_HRED
	@ 78.6,04  Checkbox oM_HO_OD[1] Var lM_HO_OD[1] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,17  Checkbox oA_HO_OD[1] Var lA_HO_OD[1] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,5.1  SAY "M" OF oPanelHis Color CLR_HRED
	@ 6.2,6.7  SAY "A" OF oPanelHis Color CLR_HRED
	@ 78.6,32  Checkbox oM_HO_OD[2] Var lM_HO_OD[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,45  Checkbox oA_HO_OD[2] Var lA_HO_OD[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,8.6  SAY "M" OF oPanelHis Color CLR_HRED
	@ 6.2,10.2 SAY "A" OF oPanelHis Color CLR_HRED
	@ 78.6,60  Checkbox oM_HO_OD[3] Var lM_HO_OD[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,73  Checkbox oA_HO_OD[3] Var lA_HO_OD[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,12.1 SAY "M" OF oPanelHis Color CLR_HRED
	@ 6.2,13.7 SAY "A" OF oPanelHis Color CLR_HRED
	@ 78.6,88  Checkbox oM_HO_OD[4] Var lM_HO_OD[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,101 Checkbox oA_HO_OD[4] Var lA_HO_OD[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,15.6 SAY "M" OF oPanelHis Color CLR_HRED
	@ 6.2,17.2 SAY "A" OF oPanelHis Color CLR_HRED
	@ 78.6,116 Checkbox oM_HO_OD[5] Var lM_HO_OD[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,129 Checkbox oA_HO_OD[5] Var lA_HO_OD[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	
	//-------------------------------------------------------------------------------------//
	//Via Ossea - Orelha Esquerda
	//-------------------------------------------------------------------------------------//
	@ 3.9,29.2 TO 6.6,47.2 LABEL STR0152 OF oPanelHis Color nCorAzul //"Via Óssea"
	@ 4.8,30.3 SAY OemToAnsi("0,5") OF oPanelHis Color nCorAzul
	@ 5.4,29.6 MSGET cH_VO_OE[1] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,34.6 SAY OemToAnsi("1") OF oPanelHis Color nCorAzul
	@ 5.4,33.1 MSGET cH_VO_OE[2] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,38.1 SAY OemToAnsi("2") OF oPanelHis Color nCorAzul
	@ 5.4,36.6 MSGET cH_VO_OE[3] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,41.6 SAY OemToAnsi("3") OF oPanelHis Color nCorAzul
	@ 5.4,40.1 MSGET cH_VO_OE[4] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	@ 4.8,45.1 SAY OemToAnsi("4") OF oPanelHis Color nCorAzul
	@ 5.4,43.6 MSGET cH_VO_OE[5] SIZE 26,10 Picture "@!" OF oPanelHis When .F.
	
	@ 6.2,30.6 SAY "M" OF oPanelHis Color nCorAzul
	@ 6.2,32.2 SAY "A" OF oPanelHis Color nCorAzul
	@ 78.6,236 Checkbox oM_HO_OE[1] Var lM_HO_OE[1] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,249 Checkbox oA_HO_OE[1] Var lA_HO_OE[1] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,34.1 SAY "M" OF oPanelHis Color nCorAzul
	@ 6.2,35.7 SAY "A" OF oPanelHis Color nCorAzul
	@ 78.6,264 Checkbox oM_HO_OE[2] Var lM_HO_OE[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,277 Checkbox oA_HO_OE[2] Var lA_HO_OE[2] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,37.6 SAY "M" OF oPanelHis Color nCorAzul
	@ 6.2,39.2 SAY "A" OF oPanelHis Color nCorAzul
	@ 78.6,292 Checkbox oM_HO_OE[3] Var lM_HO_OE[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,305 Checkbox oA_HO_OE[3] Var lA_HO_OE[3] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,41.1 SAY "M" OF oPanelHis Color nCorAzul
	@ 6.2,42.7 SAY "A" OF oPanelHis Color nCorAzul
	@ 78.6,320 Checkbox oM_HO_OE[4] Var lM_HO_OE[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,333 Checkbox oA_HO_OE[4] Var lA_HO_OE[4] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 6.2,44.6 SAY "M" OF oPanelHis Color nCorAzul
	@ 6.2,46.2 SAY "A" OF oPanelHis Color nCorAzul
	@ 78.6,348 Checkbox oM_HO_OE[5] Var lM_HO_OE[5] Prompt " " Size 30,7 OF oPanelHis When .F.
	@ 78.6,361 Checkbox oA_HO_OE[5] Var lA_HO_OE[5] Prompt " " Size 30,7 OF oPanelHis When .F.

	//-------------------------------------------------------------------------------------//
	//Via Aerea (Médias) - Orelha Direita
	//-------------------------------------------------------------------------------------//
	@ 3.9,18.4 TO 6.0,28.9 LABEL STR0082 OF oPanelHis Color CLR_HRED //"Médias"
	@ 4.8,20.1 SAY OemToAnsi("[.5,1,2]") OF oPanelHis Color CLR_HRED
	@ 5.4,19.3 MSGET cOdMed5 SIZE 30,10 When .F. OF oPanelHis
	@ 4.8,24.9 SAY OemToAnsi("[3,4,6]") OF oPanelHis Color CLR_HRED
	@ 5.4,24.1 MSGET cOdMed3 SIZE 30,10 When .F. OF oPanelHis
	
	//-------------------------------------------------------------------------------------//
	//Via Aerea (Médias) - Orelha Esquerda
	//-------------------------------------------------------------------------------------//
	@ 3.9,47.4 TO 6.0,57.9 LABEL STR0082 OF oPanelHis Color nCorAzul //"Médias"
	@ 4.8,49.1 SAY OemToAnsi("[.5,1,2]") OF oPanelHis Color nCorAzul
	@ 5.4,48.3 MSGET cOeMed5 SIZE 30,10 When .F. OF oPanelHis
	@ 4.8,53.9 SAY OemToAnsi("[3,4,6]") OF oPanelHis Color nCorAzul
	@ 5.4,53.1 MSGET cOeMed3 SIZE 30,10 When .F. OF oPanelHis

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 02                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanelF2:=TPanel():New(0,0,,oFolder:aDialogs[2],,,,,CLR_WHITE,10,10,.F.,.F.)
oPanelF2:Align := CONTROL_ALIGN_ALLCLIENT
//-------------------------------------------------------------------------------------//
//Resultado - Orelha Direita
//-------------------------------------------------------------------------------------//
@ 0.2,3.5 TO 4.3,27.4 LABEL STR0011 OF oPanelF2 Color CLR_HRED //"Resultado"
@ 1.2,4.0 SAY OemToAnsi(STR0084) OF oPanelF2 Color CLR_HRED //"Clínico"
@ 1.1,8.5 COMBOBOX oCbx VAR M->TM9_ODCLIN WHEN MDTA120WHEN(1) ITEMS aClinico SIZE nBase,60 OF oPanelF2 FONT oFont
@ 2.3,4.0 SAY OemToAnsi("INSS") OF oPanelF2 Color CLR_HRED //"INSS"
@ 2.2,8.5 COMBOBOX oCbx VAR M->TM9_ODINSS WHEN MDTA120WHEN(2) ITEMS aINSS SIZE nBase,60 OF oPanelF2 FONT oFont
@ 3.4,4.0 SAY OemToAnsi(STR0088) OF oPanelF2 Color CLR_HRED //"Portaria 19"
@ 3.3,8.5 COMBOBOX oCbx VAR M->TM9_ODRESU WHEN MDTA120WHEN(3) Valid MDT120VRES(M->TM9_ODRESU,M->TM9_OERESU) ITEMS aResul SIZE nBase,60 OF oPanelF2 FONT oFont 

//-------------------------------------------------------------------------------------//
//Resultado - Orelha Esquerda
//-------------------------------------------------------------------------------------//
@ 0.2,30.7 TO 4.3,54.6 LABEL STR0011 OF oPanelF2 Color nCorAzul //"Resultado"
@ 1.2,31.2 SAY OemToAnsi(STR0084) OF oPanelF2 Color nCorAzul //"Clínico"
@ 1.1,35.7 COMBOBOX oCbx VAR M->TM9_OECLIN WHEN MDTA120WHEN(4) ITEMS aClinico SIZE nBase,60 OF oPanelF2 FONT oFont 
@ 2.3,31.2 SAY OemToAnsi("INSS") OF oPanelF2 Color nCorAzul //"INSS"
@ 2.2,35.7 COMBOBOX oCbx VAR M->TM9_OEINSS WHEN MDTA120WHEN(5) ITEMS aINSS SIZE nBase,60 OF oPanelF2 FONT oFont 
@ 3.4,31.2 SAY OemToAnsi(STR0088) OF oPanelF2 Color nCorAzul //"Portaria 19"
@ 3.3,35.7 COMBOBOX oCbx VAR M->TM9_OERESU WHEN MDTA120WHEN(6) Valid MDT120VRES(M->TM9_ODRESU,M->TM9_OERESU) ITEMS aResul SIZE nBase,60 OF oPanelF2 FONT oFont 

//-------------------------------------------------------------------------------------//
//Resultado (Botão Calcular)
//-------------------------------------------------------------------------------------//
//@ 65,202 BUTTON oCalcResult Prompt "&Calcular Resultados" SIZE 60,12 PIXEL ACTION _RESULT120() OF oPanelF2 //"&Calcular Resultados"

//-------------------------------------------------------------------------------------//
//Resultados Anteriores
//-------------------------------------------------------------------------------------//
oPanelTit:=TPanel():New(80,4,,oPanelF2,,,,,RGB(56,56,56),459,8,.F.,.F.)
@ 0.05,24.6 SAY STR0105 Of oPanelTit Color CLR_WHITE Font oFont12 //"Resultados Anteriores"

_nPosFim := If(lFlatMode,182,200)
_nPosBut := If(lFlatMode,185,203)

oBrowHis := MsNewGetDados():New(88,4,_nPosFim,463,0,,,,,,9999,,,,oPanelF2,aHead_His,aDadosHis)
oBrowHis:oBrowse:Refresh()
oBrowHis:oBrowse:lUseDefaultColors := .f.
oBrowHis:oBrowse:aColumns[1]:bClrFore := {|| If(aDadosHis[oBrowHis:oBrowse:nAt,15]=="1",CLR_HRED,If(aDadosHis[oBrowHis:oBrowse:nAt,15]=="2",nCorAzul,CLR_WHITE)) }
@ _nPosBut,420 BUTTON STR0147 SIZE 40,12 PIXEL ACTION fMDTR489() OF oPanelF2 //"Imprimir"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 03                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanelF3:=TPanel():New(0,0,,oFolder:aDialogs[3],,,,,CLR_WHITE,10,10,.F.,.F.)
oPanelF3:Align := CONTROL_ALIGN_ALLCLIENT

//-------------------------------------------------------------------------------------//
//ORELHA DIREITA
//-------------------------------------------------------------------------------------//
nLi := 0.2
@ nLi,0.2 TO nLi+If(lUpdMdt87,9.2,8),28.9 LABEL "Orelha Direita" OF oPanelF3 Color CLR_HRED //"Orelha Direita"
nLi += 1.1
@ nLi,2.3   SAY OemToAnsi(STR0036) Of oPanelF3 Color CLR_HRED //"Meatoscopia"
@ nLi,8.8   MSGET M->TM9_ODMEAT picture "@!" SIZE 78,10 Of oPanelF3
nLi += 1.5
@ nLi,2.3  SAY OemToAnsi("S.R.T.") OF oPanelF3 Color CLR_HRED
@ nLi,8.8  MSGET M->TM9_ODRECF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODRECF") OF oPanelF3  
If lUpdMdt87
	@ nLi,12.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 Color CLR_HRED //"Vl. Masc."
	@ nLi,16 MSGET M->TM9_ODMSRT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODMSRT") OF oPanelF3
	nLi += 1.5
	@ nLi,2.3 SAY OemToAnsi("S.D.T.") OF oPanelF3 Color CLR_HRED
	@ nLi,8.8  MSGET M->TM9_ODSDT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODSDT") OF oPanelF3
Endif
nLi += 1.5
@ nLi+0.5,2.3 SAY OemToAnsi("I.R.F.") OF oPanelF3 Color CLR_HRED
@ nLi,5.3 SAY OemToAnsi(STR0039) OF oPanelF3 Color CLR_HRED //"Qt Monos"
@ nLi,8.8  MSGET M->TM9_ODREMO SIZE 20,10 picture "999" Valid CheckSX3("TM9_ODREMO") OF oPanelF3  
nLi += 1
@ nLi,5.3  SAY OemToAnsi(STR0040) OF oPanelF3 Color CLR_HRED //"Qt Dissil"
@ nLi,8.8  MSGET M->TM9_ODREDI SIZE 20,10 picture "999" Valid CheckSX3("TM9_ODREDI") OF oPanelF3
If lUpdMdt87
	@ nLi-0.5,12.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 Color CLR_HRED //"Vl. Masc."
	@ nLi-0.5,16 MSGET M->TM9_ODMIRF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_ODMIRF") OF oPanelF3
Endif
nLi += 1.5
@ nLi+0.1,2.3  SAY OemToAnsi(STR0064) OF oPanelF3 Color CLR_HRED //"Orig. Anormalidade"
@ nLi,8.8  COMBOBOX oCbx VAR M->TM9_ODORIG ITEMS aOrAnormal SIZE 78,55 OF oPanelF3 FONT oFont  

//-------------------------------------------------------------------------------------//
//ORELHA ESQUERDA
//-------------------------------------------------------------------------------------//
nLi := 0.2
@ nLi,29.2 TO nLi+If(lUpdMdt87,9.2,8),57.9 LABEL "Orelha Esquerda" OF oPanelF3 Color nCorAzul //"Orelha Esquerda"
nLi += 1.1    //nLi = 1.5
@ nLi,30.3   SAY OemToAnsi(STR0036) Of oPanelF3 Color nCorAzul //"Meatoscopia"
@ nLi,36.6   MSGET M->TM9_OEMEAT picture "@!" SIZE 78,10 Of oPanelF3 
nLi += 1.5
@ nLi,30.3  SAY OemToAnsi("S.R.T.") OF oPanelF3 Color nCorAzul
@ nLi,36.6  MSGET M->TM9_OERECF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OERECF") OF oPanelF3  
If lUpdMdt87
	@ nLi,40.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 Color nCorAzul //"Vl. Masc."
	@ nLi,43.8 MSGET M->TM9_OEMSRT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OEMSRT") OF oPanelF3
	nLi += 1.5
	@ nLi,30.3 SAY OemToAnsi("S.D.T.") OF oPanelF3 Color nCorAzul
	@ nLi,36.6  MSGET M->TM9_OESDT SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OESDT") OF oPanelF3
Endif
nLi += 1.5	//nLi = 6.7
@ nLi+0.5,30.3 SAY OemToAnsi("I.R.F.") OF oPanelF3 Color nCorAzul
@ nLi,33.3 SAY OemToAnsi(STR0039) OF oPanelF3 Color nCorAzul //"Qt Monos"
@ nLi,36.6  MSGET M->TM9_OEREMO SIZE 20,10 picture "999" Valid CheckSX3("TM9_OEREMO") OF oPanelF3  
nLi += 1	//nLi = 7.7
@ nLi,33.3  SAY OemToAnsi(STR0040) OF oPanelF3 Color nCorAzul //"Qt Dissil"
@ nLi,36.6  MSGET M->TM9_OEREDI SIZE 20,10 picture "999" Valid CheckSX3("TM9_OEREDI") OF oPanelF3  
If lUpdMdt87
	@ nLi-0.5,40.7 SAY OemToAnsi("Vl. Masc.") OF oPanelF3 Color nCorAzul //"Vl. Masc."
	@ nLi-0.5,43.8 MSGET M->TM9_OEMIRF SIZE 20,10 picture "9999" Valid CheckSX3("TM9_OEMIRF") OF oPanelF3
Endif
nLi += 1.5
@ nLi+0.1,30.3  SAY OemToAnsi(STR0064) OF oPanelF3 Color nCorAzul //"Orig. Anormalidade"
@ nLi,36.6  COMBOBOX oCbx VAR M->TM9_OEORIG ITEMS aOrAnormal SIZE 78,55 OF oPanelF3 FONT oFont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 04                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanelF4:=TPanel():New(0,0,,oFolder:aDialogs[4],,,,,CLR_WHITE,10,10,.F.,.F.)
oPanelF4:Align := CONTROL_ALIGN_ALLCLIENT

nLi := 0.3
nCol := 2
nCol2 := nCol+5.5
nCol3 := 18.7
nCol4 := 23
//-------------------------------------------------------------------------------------//
//Informacoes do Resultado
//-------------------------------------------------------------------------------------//
@ nLi,nCol  SAY OemToAnsi(STR0092) Of oPanelF4 Color CLR_HBLUE  //"Dt. Resultado"
@ nLi,nCol2 MSGET M->TM5_DTRESU picture "99/99/99" SIZE 45,08 Of oPanelF4 Valid NaoVazio(M->TM5_DTRESU) HasButton
@ nLi,nCol3 SAY OemToAnsi("Hrs Repouso") Of oPanelF4 //"Hrs Repouso"
@ nLi,nCol4 MSGET M->TM9_REPOUS  SIZE 20,10 Picture "99" Of oPanelF4  
nLi += 1
@ nLi,nCol  Say OemToAnsi(STR0093) Of oPanelF4   //"Cód. Resultado"
@ nLi,nCol2 MsGet M->TM5_CODRES Size 30,10 Picture "@!" Of oPanelF4 F3 "TMU"; 
					Valid If(Empty(M->TM5_CODRES),.T.,EXISTCPO("TMU",M->TM5_CODRES)) .AND. NOCODIGO() HasButton
@ nLi,nCol3 Say OemToAnsi(STR0011) Of oPanelF4 //"Resultado"
@ nLi,nCol4 MsGet M->TM5_RESULT Picture "@!" SIZE 138,10 Of oPanelF4 When .f.
nLi += 1                
@ nLi,nCol  SAY OemToAnsi("Ind. Resultado") Of oPanelF4  //"Ind. Resultado"
@ nLi,nCol2 COMBOBOX oCbx VAR M->TM5_INDRES ITEMS aCodRes SIZE 80,40 Of oPanelF4
nLi += 1.1
@ nLi,nCol  SAY OemToAnsi("Det. Resultado") Of oPanelF4 //"Det. Resultado"
@ nLi,nCol2 GET oMemo Var M->TM5_DESRES MEMO SIZE 261,20 MEMO Of oPanelF4  
nLi += 1.8
@ nLi,nCol  SAY OemToAnsi(STR0095) Of oPanelF4 //"Obs. Resultado"
@ nLi,nCol2 MSGET M->TM5_OBSERV  SIZE 263,10 Picture "@!" Of oPanelF4  
//-------------------------------------------------------------------------------------//
// Equipamento
//-------------------------------------------------------------------------------------//
nLi += 1.6
@ nLi-1.2,2 TO 9.1,41.0 LABEL STR0031 OF oPanelF4   //"Equipamento"  
@ nLi,2.5   Say OemToAnsi(STR0031) Of oPanelF4 Color CLR_HBLUE //"Equipamento"
@ nLi,nCol2 MsGet M->TM9_EQPTO Size 30,10 Picture "@!" Of oPanelF4 F3 "TM7" Valid If(NaoVazio(M->TM9_EQPTO),ExistCpo("TM7",M->TM9_EQPTO) .AND. NOEQUIP1(),.F.) HasButton
@ nLi,nCol3 Say OemToAnsi(STR0097) Of oPanelF4 //"Nome Equip."
@ nLi,nCol4 MsGet M->TM9_NOEQTO Picture "@!" SIZE 140,10 Of oPanelF4 When .f.
nLi += 1    
@ nLi,2.5   SAY OemToAnsi("Aferição") Of oPanelF4 Color CLR_HBLUE  //"Aferição"
@ nLi,nCol2 MSGET M->TM9_DTAFER picture "99/99/99" SIZE 45,08 Of oPanelF4  Valid NaoVazio(M->TM9_DTAFER) HasButton
@ nLi,nCol3 SAY OemToAnsi("Calibração") Of oPanelF4 //"Calibração"
@ nLi,nCol4 MSGET M->TM9_DTCALI picture "99/99/99" SIZE 45,08 Of oPanelF4 HasButton
nLi += 1    
@ nLi,2.5   SAY OemToAnsi("Responsável") Of oPanelF4 Color CLR_HBLUE //"Responsável"
@ nLi,nCol2 MSGET M->TM9_USURES SIZE 50,10 Picture "@!" Of oPanelF4 F3 "TMK"; 
				Valid If(NaoVazio(M->TM9_USURES),ExistCpo("TMK",M->TM9_USURES) .AND. VNomeUsu(M->TM9_USURES),.F.) HasButton
@ nLi,nCol3 SAY OemToAnsi("Nome Resp.") Of oPanelF4 //"Nome Resp."
@ nLi,nCol4 MSGET M->TM9_NOMUSU picture "@!" SIZE 140,10 When .f. Of oPanelF4
nLi += 0.2

If Type("asMenu") == "U"
	asMenu := NGRIGHTCLICK("MD_120")
Endif

//-------------------------------------------------------------------------------------//
//Click da direita      
//-------------------------------------------------------------------------------------//
NgPopUp(asMenu,@oMenu)
oDlg:bRClicked             := { |o,x,y| oMenu:Activate(x,y,oDlg)}
oPanelDlg:bRClicked        := { |o,x,y| oMenu:Activate(x,y,oPanelDlg)}
oPanel:bRClicked           := { |o,x,y| oMenu:Activate(x,y,oPanel)}
oPanelHis:bRClicked        := { |o,x,y| oMenu:Activate(x,y,oPanelHis)}
oPanelTit:bRClicked        := { |o,x,y| oMenu:Activate(x,y,oPanelTit)}
oPanelF1:bRClicked         := { |o,x,y| oMenu:Activate(x,y,oPanelF1)}
oPanelF2:bRClicked         := { |o,x,y| oMenu:Activate(x,y,oPanelF2)}
oPanelF3:bRClicked         := { |o,x,y| oMenu:Activate(x,y,oPanelF3)}
oPanelF4:bRClicked         := { |o,x,y| oMenu:Activate(x,y,oPanelF4)}
oBrowHis:oBrowse:bRClicked := { |o,x,y| oMenu:Activate(x,y,oBrowHis:oBrowse)}

If oCbxEx:nAT > 1
	MudaExame(oCbxEx)
Endif

If nOpcx == 2
	oPanelF1:Disable()
	oPanelF2:Disable()
	oPanelF3:Disable()
	oPanelF4:Disable()
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOPCA:=1,If(!AUDITUDOK(lUpdMdt87 .and. lUpdLimMk),nOPCAO := 0,oDlg:End())},{||oDlg:End()},,aButtons) Centered

If nOPCA == 1 .AND. nOpcx <> 2
	fGravaMod3(.T.)
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³fGravaMod3 ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava informacoes do exame                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGravaMod3(lMsg)
Local lPCA := .F.	//Denota se a pergunta "Deseja ir à tela de Programa de Saúde?" sera' feita
Local lResul := .F.

//Verifica se alguma informacao está preenchida	
If 	!Empty(M->TM9_OD025K) .OR.;
   	!Empty(M->TM9_OD05KH) .OR.; 
	!Empty(M->TM9_OD1KHZ) .OR.;
	!Empty(M->TM9_OD2KHZ) .OR.;
	!Empty(M->TM9_OD3KHZ) .OR.;
	!Empty(M->TM9_OD4KHZ) .OR.;
	!Empty(M->TM9_OD6KHZ) .OR.;
	!Empty(M->TM9_OD8KHZ) .OR.;
	!Empty(M->TM9_ODMA25) .OR.;
	!Empty(M->TM9_ODMA50) .OR.;
	!Empty(M->TM9_ODMA10) .OR.;
	!Empty(M->TM9_ODMA20) .OR.;
	!Empty(M->TM9_ODMA30) .OR.;
	!Empty(M->TM9_ODMA40) .OR.;
	!Empty(M->TM9_ODMA60) .OR.;
	!Empty(M->TM9_ODMA80) .OR.;
	!Empty(M->TM9_OE025K) .OR.;
	!Empty(M->TM9_OE05KH) .OR.;
	!Empty(M->TM9_OE1KHZ) .OR.;
	!Empty(M->TM9_OE2KHZ) .OR.;
	!Empty(M->TM9_OE3KHZ) .OR.;
	!Empty(M->TM9_OE4KHZ) .OR.;
	!Empty(M->TM9_OE6KHZ) .OR.;
	!Empty(M->TM9_OE8KHZ) .OR.;
	!Empty(M->TM9_OEMA25) .OR.;
	!Empty(M->TM9_OEMA50) .OR.;
	!Empty(M->TM9_OEMA10) .OR.;
	!Empty(M->TM9_OEMA20) .OR.;
	!Empty(M->TM9_OEMA30) .OR.;
	!Empty(M->TM9_OEMA40) .OR.;
	!Empty(M->TM9_OEMA60) .OR.;
	!Empty(M->TM9_OEMA80)

	lResul := .T.
	DbSelectArea("TM9")
	dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
	If !dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )  
		RecLock("TM9",.T.)
		TM9->TM9_FILIAL := cFilTM9
		TM9->TM9_NUMFIC := cNUMFIC
		TM9->TM9_DTPROG := dDTPROG
		TM9->TM9_HRPROG := cHRPROG
		TM9->TM9_EXAME  := cEXAME
	Else
		RecLock("TM9",.F.) // altera
	Endif
	TM9->TM9_INDVIA := "1"
	//------- Outras Informacoes  --------//
	TM9->TM9_REPOUS := M->TM9_REPOUS
	//Equipamento
	TM9->TM9_EQPTO  := M->TM9_EQPTO  
	TM9->TM9_DTAFER := M->TM9_DTAFER
	TM9->TM9_DTCALI := M->TM9_DTCALI	
	TM9->TM9_USURES := M->TM9_USURES	 			
	//Meatoscopia
	TM9->TM9_ODMEAT := M->TM9_ODMEAT
	TM9->TM9_OEMEAT := M->TM9_OEMEAT
	//Logoaudiometria
	TM9->TM9_ODRECF := M->TM9_ODRECF
	TM9->TM9_ODREMO := M->TM9_ODREMO
	TM9->TM9_ODREDI := M->TM9_ODREDI
	TM9->TM9_OERECF := M->TM9_OERECF
	TM9->TM9_OEREMO := M->TM9_OEREMO
	TM9->TM9_OEREDI := M->TM9_OEREDI		
	If lUpdMdt87
		TM9->TM9_ODLMIN := M->TM9_ODLMIN
		TM9->TM9_ODLMAX := M->TM9_ODLMAX
		TM9->TM9_OELMIN := M->TM9_OELMIN
		TM9->TM9_OELMAX := M->TM9_OELMAX
		TM9->TM9_ODMSRT := M->TM9_ODMSRT
		TM9->TM9_ODSDT  := M->TM9_ODSDT
		TM9->TM9_ODMIRF := M->TM9_ODMIRF
		TM9->TM9_OEMSRT := M->TM9_OEMSRT
		TM9->TM9_OESDT  := M->TM9_OESDT
		TM9->TM9_OEMIRF := M->TM9_OEMIRF
	Endif

	//----------------------------------//
	//Limiar - OD
	TM9->TM9_OD025K := fCharToDb(M->TM9_OD025K, lA_VA_OD[1] , "TM9->TM9_ODAS25" , M->TM9_ODMA25 )
	TM9->TM9_OD05KH := fCharToDb(M->TM9_OD05KH, lA_VA_OD[2] , "TM9->TM9_ODAS50" , M->TM9_ODMA50 )
	TM9->TM9_OD1KHZ := fCharToDb(M->TM9_OD1KHZ, lA_VA_OD[3] , "TM9->TM9_ODAS10" , M->TM9_ODMA10 )
	TM9->TM9_OD2KHZ := fCharToDb(M->TM9_OD2KHZ, lA_VA_OD[4] , "TM9->TM9_ODAS20" , M->TM9_ODMA20 )
	TM9->TM9_OD3KHZ := fCharToDb(M->TM9_OD3KHZ, lA_VA_OD[5] , "TM9->TM9_ODAS30" , M->TM9_ODMA30 )
	TM9->TM9_OD4KHZ := fCharToDb(M->TM9_OD4KHZ, lA_VA_OD[6] , "TM9->TM9_ODAS40" , M->TM9_ODMA40 )
	TM9->TM9_OD6KHZ := fCharToDb(M->TM9_OD6KHZ, lA_VA_OD[7] , "TM9->TM9_ODAS60" , M->TM9_ODMA60 )
	TM9->TM9_OD8KHZ := fCharToDb(M->TM9_OD8KHZ, lA_VA_OD[8] , "TM9->TM9_ODAS80" , M->TM9_ODMA80 )
	//Limiar - OE
	TM9->TM9_OE025K := fCharToDb(M->TM9_OE025K, lA_VA_OE[1] , "TM9->TM9_OEAS25" , M->TM9_OEMA25 )
	TM9->TM9_OE05KH := fCharToDb(M->TM9_OE05KH, lA_VA_OE[2] , "TM9->TM9_OEAS50" , M->TM9_OEMA50 )
	TM9->TM9_OE1KHZ := fCharToDb(M->TM9_OE1KHZ, lA_VA_OE[3] , "TM9->TM9_OEAS10" , M->TM9_OEMA10 )
	TM9->TM9_OE2KHZ := fCharToDb(M->TM9_OE2KHZ, lA_VA_OE[4] , "TM9->TM9_OEAS20" , M->TM9_OEMA20 )
	TM9->TM9_OE3KHZ := fCharToDb(M->TM9_OE3KHZ, lA_VA_OE[5] , "TM9->TM9_OEAS30" , M->TM9_OEMA30 )
	TM9->TM9_OE4KHZ := fCharToDb(M->TM9_OE4KHZ, lA_VA_OE[6] , "TM9->TM9_OEAS40" , M->TM9_OEMA40 )
	TM9->TM9_OE6KHZ := fCharToDb(M->TM9_OE6KHZ, lA_VA_OE[7] , "TM9->TM9_OEAS60" , M->TM9_OEMA60 )
	TM9->TM9_OE8KHZ := fCharToDb(M->TM9_OE8KHZ, lA_VA_OE[8] , "TM9->TM9_OEAS80" , M->TM9_OEMA80 )
	//Mascaramento - OD
	TM9->TM9_ODMA25 := fCharToMk(M->TM9_ODMA25, lA_VA_OD[1], lM_VA_OD[1], M->TM9_OD025K)
	TM9->TM9_ODMA50 := fCharToMk(M->TM9_ODMA50, lA_VA_OD[2], lM_VA_OD[2], M->TM9_OD05KH)
	TM9->TM9_ODMA10 := fCharToMk(M->TM9_ODMA10, lA_VA_OD[3], lM_VA_OD[3], M->TM9_OD1KHZ)
	TM9->TM9_ODMA20 := fCharToMk(M->TM9_ODMA20, lA_VA_OD[4], lM_VA_OD[4], M->TM9_OD2KHZ)
	TM9->TM9_ODMA30 := fCharToMk(M->TM9_ODMA30, lA_VA_OD[5], lM_VA_OD[5], M->TM9_OD3KHZ)
	TM9->TM9_ODMA40 := fCharToMk(M->TM9_ODMA40, lA_VA_OD[6], lM_VA_OD[6], M->TM9_OD4KHZ)
	TM9->TM9_ODMA60 := fCharToMk(M->TM9_ODMA60, lA_VA_OD[7], lM_VA_OD[7], M->TM9_OD6KHZ)
	TM9->TM9_ODMA80 := fCharToMk(M->TM9_ODMA80, lA_VA_OD[8], lM_VA_OD[8], M->TM9_OD8KHZ)
	//Mascaramento - OE
	TM9->TM9_OEMA25 := fCharToMk(M->TM9_OEMA25, lA_VA_OE[1], lM_VA_OE[1], M->TM9_OE025K)
	TM9->TM9_OEMA50 := fCharToMk(M->TM9_OEMA50, lA_VA_OE[2], lM_VA_OE[2], M->TM9_OE05KH)
	TM9->TM9_OEMA10 := fCharToMk(M->TM9_OEMA10, lA_VA_OE[3], lM_VA_OE[3], M->TM9_OE1KHZ)
	TM9->TM9_OEMA20 := fCharToMk(M->TM9_OEMA20, lA_VA_OE[4], lM_VA_OE[4], M->TM9_OE2KHZ)
	TM9->TM9_OEMA30 := fCharToMk(M->TM9_OEMA30, lA_VA_OE[5], lM_VA_OE[5], M->TM9_OE3KHZ)
	TM9->TM9_OEMA40 := fCharToMk(M->TM9_OEMA40, lA_VA_OE[6], lM_VA_OE[6], M->TM9_OE4KHZ)
	TM9->TM9_OEMA60 := fCharToMk(M->TM9_OEMA60, lA_VA_OE[7], lM_VA_OE[7], M->TM9_OE6KHZ)
	TM9->TM9_OEMA80 := fCharToMk(M->TM9_OEMA80, lA_VA_OE[8], lM_VA_OE[8], M->TM9_OE8KHZ)
	//Origem Anormalidade
	TM9->TM9_ODORIG := M->TM9_ODORIG
	TM9->TM9_OEORIG := M->TM9_OEORIG
	//Resultados
	TM9->TM9_ODCLIN := M->TM9_ODCLIN	
	TM9->TM9_OECLIN := M->TM9_OECLIN
	TM9->TM9_ODINSS := M->TM9_ODINSS
	TM9->TM9_OEINSS := M->TM9_OEINSS
	//Referencial
	TM9->TM9_ODREFE := M->TM9_ODREFE
	TM9->TM9_OEREFE := M->TM9_OEREFE
	//Portaria 19					
	TM9->TM9_ODRESU := M->TM9_ODRESU
	TM9->TM9_OERESU := M->TM9_OERESU
	//Medias
	TM9->TM9_ODMED5 := If( Empty(M->TM9_ODMED5), 999.99, STRPONTO(M->TM9_ODMED5) ) 
	TM9->TM9_ODMED3 := If( Empty(M->TM9_ODMED3), 999.99, STRPONTO(M->TM9_ODMED3) )
	TM9->TM9_OEMED5 := If( Empty(M->TM9_OEMED5), 999.99, STRPONTO(M->TM9_OEMED5) )
	TM9->TM9_OEMED3 := If( Empty(M->TM9_OEMED3), 999.99, STRPONTO(M->TM9_OEMED3) )
	MSUNLOCK("TM9")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o resultado da Via Ossea³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Verifica se alguma informacao está preenchida	
If 	!Empty(M2_OD05KH) .OR.; 
	!Empty(M2_OD1KHZ) .OR.;
	!Empty(M2_OD2KHZ) .OR.;
	!Empty(M2_OD3KHZ) .OR.;
	!Empty(M2_OD4KHZ) .OR.;
	!Empty(M2_ODMA50) .OR.;
	!Empty(M2_ODMA10) .OR.;
	!Empty(M2_ODMA20) .OR.;
	!Empty(M2_ODMA30) .OR.;
	!Empty(M2_ODMA40) .OR.;
	!Empty(M2_OE05KH) .OR.;
	!Empty(M2_OE1KHZ) .OR.;
	!Empty(M2_OE2KHZ) .OR.;
	!Empty(M2_OE3KHZ) .OR.;
	!Empty(M2_OE4KHZ) .OR.;
	!Empty(M2_OEMA50) .OR.;
	!Empty(M2_OEMA10) .OR.;
	!Empty(M2_OEMA20) .OR.;
	!Empty(M2_OEMA30) .OR.;
	!Empty(M2_OEMA40)
	
	lResul := .T.
	DbSelectArea("TM9")
	dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
	If !dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "2" )  
		RecLock("TM9",.T.)
		TM9->TM9_FILIAL := cFilTM9
		TM9->TM9_NUMFIC := cNUMFIC
		TM9->TM9_DTPROG := dDTPROG
		TM9->TM9_HRPROG := cHRPROG
		TM9->TM9_EXAME  := cEXAME
	Else
		RecLock("TM9",.F.) //altera
	Endif
	TM9->TM9_INDVIA := "2"
	//------- Outras Informacoes  --------//
	TM9->TM9_REPOUS := M->TM9_REPOUS
	//Equipamento
	TM9->TM9_EQPTO  := M->TM9_EQPTO  
	TM9->TM9_DTAFER := M->TM9_DTAFER
	TM9->TM9_DTCALI := M->TM9_DTCALI	
	TM9->TM9_USURES := M->TM9_USURES				
	//Meatoscopia
	TM9->TM9_ODMEAT := M->TM9_ODMEAT
	TM9->TM9_OEMEAT := M->TM9_OEMEAT			
	//Logoaudiometria
	TM9->TM9_ODRECF := M->TM9_ODRECF
	TM9->TM9_ODREMO := M->TM9_ODREMO
	TM9->TM9_ODREDI := M->TM9_ODREDI
	TM9->TM9_OERECF := M->TM9_OERECF
	TM9->TM9_OEREMO := M->TM9_OEREMO
	TM9->TM9_OEREDI := M->TM9_OEREDI		
	If lUpdMdt87
		TM9->TM9_ODLMIN := M2_ODLMIN
		TM9->TM9_ODLMAX := M2_ODLMAX
		TM9->TM9_OELMIN := M2_OELMIN
		TM9->TM9_OELMAX := M2_OELMAX
		TM9->TM9_ODMSRT := M->TM9_ODMSRT
		TM9->TM9_ODSDT  := M->TM9_ODSDT
		TM9->TM9_ODMIRF := M->TM9_ODMIRF
		TM9->TM9_OEMSRT := M->TM9_OEMSRT
		TM9->TM9_OESDT  := M->TM9_OESDT
		TM9->TM9_OEMIRF := M->TM9_OEMIRF
	Endif
	//--------------------------------//
	//Limiar - OD
	TM9->TM9_OD025K := -1
	TM9->TM9_OD05KH := fCharToDb(M2_OD05KH, lA_VO_OD[1] , "TM9->TM9_ODAS50" , M2_ODMA50 )
	TM9->TM9_OD1KHZ := fCharToDb(M2_OD1KHZ, lA_VO_OD[2] , "TM9->TM9_ODAS10" , M2_ODMA10 )
	TM9->TM9_OD2KHZ := fCharToDb(M2_OD2KHZ, lA_VO_OD[3] , "TM9->TM9_ODAS20" , M2_ODMA20 )
	TM9->TM9_OD3KHZ := fCharToDb(M2_OD3KHZ, lA_VO_OD[4] , "TM9->TM9_ODAS30" , M2_ODMA30 )
	TM9->TM9_OD4KHZ := fCharToDb(M2_OD4KHZ, lA_VO_OD[5] , "TM9->TM9_ODAS40" , M2_ODMA40 )
	TM9->TM9_OD6KHZ := -1
	TM9->TM9_OD8KHZ := -1
	//Limiar - OE
	TM9->TM9_OE025K := -1
	TM9->TM9_OE05KH := fCharToDb(M2_OE05KH, lA_VO_OE[1] , "TM9->TM9_OEAS50" , M2_OEMA50 )
	TM9->TM9_OE1KHZ := fCharToDb(M2_OE1KHZ, lA_VO_OE[2] , "TM9->TM9_OEAS10" , M2_OEMA10 )
	TM9->TM9_OE2KHZ := fCharToDb(M2_OE2KHZ, lA_VO_OE[3] , "TM9->TM9_OEAS20" , M2_OEMA20 )
	TM9->TM9_OE3KHZ := fCharToDb(M2_OE3KHZ, lA_VO_OE[4] , "TM9->TM9_OEAS30" , M2_OEMA30 )
	TM9->TM9_OE4KHZ := fCharToDb(M2_OE4KHZ, lA_VO_OE[5] , "TM9->TM9_OEAS40" , M2_OEMA40 )
	TM9->TM9_OE6KHZ := -1
	TM9->TM9_OE8KHZ := -1
	//Mascaramento - OD
	TM9->TM9_ODMA25 := -1
	TM9->TM9_ODMA50 := fCharToMk(M2_ODMA50, lA_VO_OD[1], lM_VO_OD[1], M2_OD05KH)
	TM9->TM9_ODMA10 := fCharToMk(M2_ODMA10, lA_VO_OD[2], lM_VO_OD[2], M2_OD1KHZ)
	TM9->TM9_ODMA20 := fCharToMk(M2_ODMA20, lA_VO_OD[3], lM_VO_OD[3], M2_OD2KHZ)
	TM9->TM9_ODMA30 := fCharToMk(M2_ODMA30, lA_VO_OD[4], lM_VO_OD[4], M2_OD3KHZ)
	TM9->TM9_ODMA40 := fCharToMk(M2_ODMA40, lA_VO_OD[5], lM_VO_OD[5], M2_OD4KHZ)
	TM9->TM9_ODMA60 := -1
	TM9->TM9_ODMA80 := -1
	//Mascaramento - OE
	TM9->TM9_OEMA25 := -1
	TM9->TM9_OEMA50 := fCharToMk(M2_OEMA50, lA_VO_OE[1], lM_VO_OE[1], M2_OE05KH)
	TM9->TM9_OEMA10 := fCharToMk(M2_OEMA10, lA_VO_OE[2], lM_VO_OE[2], M2_OE1KHZ)
	TM9->TM9_OEMA20 := fCharToMk(M2_OEMA20, lA_VO_OE[3], lM_VO_OE[3], M2_OE2KHZ)
	TM9->TM9_OEMA30 := fCharToMk(M2_OEMA30, lA_VO_OE[4], lM_VO_OE[4], M2_OE3KHZ)
	TM9->TM9_OEMA40 := fCharToMk(M2_OEMA40, lA_VO_OE[5], lM_VO_OE[5], M2_OE4KHZ)
	TM9->TM9_OEMA60 := -1
	TM9->TM9_OEMA80 := -1
	//Origem Anormalidade
	TM9->TM9_ODORIG := M->TM9_ODORIG
	TM9->TM9_OEORIG := M->TM9_OEORIG
	//Resultados
	TM9->TM9_ODCLIN := M->TM9_ODCLIN	
	TM9->TM9_OECLIN := M->TM9_OECLIN
	TM9->TM9_ODINSS := M->TM9_ODINSS
	TM9->TM9_OEINSS := M->TM9_OEINSS   
	//Referencial
	TM9->TM9_ODREFE := M->TM9_ODREFE
	TM9->TM9_OEREFE := M->TM9_OEREFE		
	//Portaria 19
	TM9->TM9_ODRESU := M->TM9_ODRESU
	TM9->TM9_OERESU := M->TM9_OERESU
	//Medias
	TM9->TM9_ODMED5 := If( Empty(M->TM9_ODMED5), 999.99, STRPONTO(M->TM9_ODMED5) )
	TM9->TM9_ODMED3 := If( Empty(M->TM9_ODMED3), 999.99, STRPONTO(M->TM9_ODMED3) )
	TM9->TM9_OEMED5 := If( Empty(M->TM9_OEMED5), 999.99, STRPONTO(M->TM9_OEMED5) )
	TM9->TM9_OEMED3 := If( Empty(M->TM9_OEMED3), 999.99, STRPONTO(M->TM9_OEMED3) )
	MSUNLOCK("TM9")
Endif   

If !lResul  //Se nenhuma informacao da Via Aerea ou Ossea foi prenchida
	If 	!Empty(M->TM9_ODMEAT) .OR.;
		!Empty(M->TM9_OEMEAT) .OR.;
		!Empty(M->TM9_ODRECF) .OR.;
		!Empty(M->TM9_ODREMO) .OR.;
		!Empty(M->TM9_ODREDI) .OR.;
		!Empty(M->TM9_OERECF) .OR.;
		!Empty(M->TM9_OEREMO) .OR.;
		!Empty(M->TM9_OEREDI)	

		lResul := .t.
		DbSelectArea("TM9")
		dbSetOrder( 3 )  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
		If !dbSeek( cFilTM9 + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )  
			RecLock("TM9",.T.)
			TM9->TM9_FILIAL := cFilTM9
			TM9->TM9_NUMFIC := cNUMFIC
			TM9->TM9_DTPROG := dDTPROG
			TM9->TM9_HRPROG := cHRPROG
			TM9->TM9_EXAME  := cEXAME
		Else
			RecLock("TM9",.F.) // altera
		Endif
		TM9->TM9_INDVIA := "1"
		//------- Outras Informacoes  --------//
		TM9->TM9_REPOUS := M->TM9_REPOUS
		//Equipamento
		TM9->TM9_EQPTO  := M->TM9_EQPTO  
		TM9->TM9_DTAFER := M->TM9_DTAFER
		TM9->TM9_DTCALI := M->TM9_DTCALI	
		TM9->TM9_USURES := M->TM9_USURES	 			
		//Meatoscopia
		TM9->TM9_ODMEAT := M->TM9_ODMEAT
		TM9->TM9_OEMEAT := M->TM9_OEMEAT
		//Logoaudiometria
		TM9->TM9_ODRECF := M->TM9_ODRECF
		TM9->TM9_ODREMO := M->TM9_ODREMO
		TM9->TM9_ODREDI := M->TM9_ODREDI
		TM9->TM9_OERECF := M->TM9_OERECF
		TM9->TM9_OEREMO := M->TM9_OEREMO
		TM9->TM9_OEREDI := M->TM9_OEREDI
		If lUpdMdt87
			TM9->TM9_ODLMIN := M->TM9_ODLMIN
			TM9->TM9_ODLMAX := M->TM9_ODLMAX
			TM9->TM9_OELMIN := M->TM9_OELMIN
			TM9->TM9_OELMAX := M->TM9_OELMAX
			TM9->TM9_ODMSRT := M->TM9_ODMSRT
			TM9->TM9_ODSDT  := M->TM9_ODSDT
			TM9->TM9_ODMIRF := M->TM9_ODMIRF
			TM9->TM9_OEMSRT := M->TM9_OEMSRT
			TM9->TM9_OESDT  := M->TM9_OESDT
			TM9->TM9_OEMIRF := M->TM9_OEMIRF
		Endif
		//----------------------------------//
		//Limiar - OD
		TM9->TM9_OD025K := -1
		TM9->TM9_OD05KH := -1
		TM9->TM9_OD1KHZ := -1
		TM9->TM9_OD2KHZ := -1
		TM9->TM9_OD3KHZ := -1
		TM9->TM9_OD4KHZ := -1
		TM9->TM9_OD6KHZ := -1
		TM9->TM9_OD8KHZ := -1
		//Limiar - OE
		TM9->TM9_OE025K := -1
		TM9->TM9_OE05KH := -1
		TM9->TM9_OE1KHZ := -1
		TM9->TM9_OE2KHZ := -1
		TM9->TM9_OE3KHZ := -1
		TM9->TM9_OE4KHZ := -1
		TM9->TM9_OE6KHZ := -1
		TM9->TM9_OE8KHZ := -1
		//Limiares Ausentes - OE
		TM9->TM9_ODAS25 := " "
		TM9->TM9_ODAS50 := " "
		TM9->TM9_ODAS10 := " "
		TM9->TM9_ODAS20 := " "
		TM9->TM9_ODAS30 := " "
		TM9->TM9_ODAS40 := " "
		TM9->TM9_ODAS60 := " "
		TM9->TM9_ODAS80 := " "
		//Mascaramento - OD
		TM9->TM9_ODMA25 := -1
		TM9->TM9_ODMA50 := -1
		TM9->TM9_ODMA10 := -1
		TM9->TM9_ODMA20 := -1
		TM9->TM9_ODMA30 := -1
		TM9->TM9_ODMA40 := -1
		TM9->TM9_ODMA60 := -1
		TM9->TM9_ODMA80 := -1
		//Mascaramento - OE
		TM9->TM9_OEMA25 := -1
		TM9->TM9_OEMA50 := -1
		TM9->TM9_OEMA10 := -1
		TM9->TM9_OEMA20 := -1
		TM9->TM9_OEMA30 := -1
		TM9->TM9_OEMA40 := -1
		TM9->TM9_OEMA60 := -1
		TM9->TM9_OEMA80 := -1
		//Limiares Ausentes - OE
		TM9->TM9_OEAS25 := " "
		TM9->TM9_OEAS50 := " "
		TM9->TM9_OEAS10 := " "
		TM9->TM9_OEAS20 := " "
		TM9->TM9_OEAS30 := " "
		TM9->TM9_OEAS40 := " "
		TM9->TM9_OEAS60 := " "
		TM9->TM9_OEAS80 := " "
		//Origem Anormalidade
		TM9->TM9_ODORIG := M->TM9_ODORIG
		TM9->TM9_OEORIG := M->TM9_OEORIG
		//Resultados
		TM9->TM9_ODCLIN := M->TM9_ODCLIN	
		TM9->TM9_OECLIN := M->TM9_OECLIN
		TM9->TM9_ODINSS := M->TM9_ODINSS
		TM9->TM9_OEINSS := M->TM9_OEINSS   
		//Referencial
		TM9->TM9_ODREFE := M->TM9_ODREFE
		TM9->TM9_OEREFE := M->TM9_OEREFE
		//Portaria 19					
		TM9->TM9_ODRESU := M->TM9_ODRESU
		TM9->TM9_OERESU := M->TM9_OERESU
		//Medias
		TM9->TM9_ODMED5 := If( Empty(M->TM9_ODMED5), 999.99, STRPONTO(M->TM9_ODMED5) ) 
		TM9->TM9_ODMED3 := If( Empty(M->TM9_ODMED3), 999.99, STRPONTO(M->TM9_ODMED3) )
		TM9->TM9_OEMED5 := If( Empty(M->TM9_OEMED5), 999.99, STRPONTO(M->TM9_OEMED5) )
		TM9->TM9_OEMED3 := If( Empty(M->TM9_OEMED3), 999.99, STRPONTO(M->TM9_OEMED3) )
		MSUNLOCK("TM9")						
	Endif
Endif

If lResul
	//Altera data de Resultado
	RestArea(aAreaTM5)
	_ALTDTRES(.F.)
	If Substr(M->TM9_ODRESU,1,1) != "1" .AND. Substr(M->TM9_ODRESU,1,1) != "2"
		lPCA := .T.
	EndIf
	If Substr(M->TM9_OERESU,1,1) != "1" .AND. Substr(M->TM9_OERESU,1,1) != "2"
		lPCA := .T.
	EndIf
	If lPCA .and. lMsg
		If MsgYesNo(STR0068) //"Deseja ir à tela de Programa de Saúde?"
			cPrograma := "MDTA110"
			PROGSAUDE()
			cPrograma := "MD_120"
		EndIf
	EndIf
Endif
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ValChkMas  ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ao marcar o checkbox M                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValChkMas( lTemp , oTemp , cCpoTemp )
If !lTemp
	&(cCpoTemp) := Space( Len( &(cCpoTemp) ) )
Endif
oTemp:SetFocus()
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ValChkAus  ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ao marcar o checkbox A                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValChkAus( lTemp , oTemp , cCpo1Tmp , cCpo2Tmp , lCpo3Tmp )
//If lTemp
//	&(cCpo1Tmp) := Space( Len( &(cCpo1Tmp) ) )
//	&(cCpo2Tmp) := Space( Len( &(cCpo2Tmp) ) )
//	lCpo3Tmp    := .F.
//Endif
//oTemp:SetFocus()
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NG120DtoC    ³ Autor ³Denis Hyroshi de Souza ³ Data ³02/07/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Inteiro p/ String com validacoes                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/   
Static Function NG120DtoC(nDecibes, lCpoAusente, cCpoAus , lMostraA )

Local cDecibes := Space(3)
Local cAux     := Space(3)

Default lMostraA := .f.

If nDecibes == -2 .or. nDecibes == -4 
	lCpoAusente := .t.
	If !Empty(cCpoAus)
		cDecibes := PadR(cCpoAus,3)
	ElseIf lMostraA
		cDecibes := "A  "
	Endif
Elseif nDecibes != -1
	cAux := Alltrim(Str(nDecibes,3))
	cDecibes := PadR(cAux,3)
Endif

Return cDecibes

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMkToChar    ³ Autor ³Denis Hyroshi de Souza ³ Data ³02/07/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Inteiro p/ String com validacoes                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AUDIO120                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/   
Static Function fMkToChar(nDecibes, lCpoMascara, lTempAus)

Local cDecibes := Space(3)
Local cAux     := Space(3)

If nDecibes != -1 .and. nDecibes != -2
	lCpoMascara := .t.
	If nDecibes != -3
		cAux := Alltrim(Str(nDecibes,3))
		cDecibes := PadR(cAux,3)
	Endif
ElseIf nDecibes == -2 .and. lTempAus
	lCpoMascara := .t.
Endif

Return cDecibes

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCharToDb ³ Autor ³ Andre Perez Alvarez   ³ Data ³10/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os valores dos limiares de forma correta             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fCharToDb(cCampo, lAusente, cCpoLAus, cMasc)

Local nDecib := 0

If lAusente
	nDecib := -2
	If !Empty(cMasc)
		nDecib := -4
	Endif
	If Empty(cCampo)
		&(cCpoLAus) := " "
	Else
		&(cCpoLAus) := Padr(Alltrim(cCampo),3)
	Endif
Else
	If Empty(cCampo)
		nDecib := -1
	Else
		nDecib := Val(cCampo)
	Endif
Endif

Return nDecib

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCharToMk ³ Autor ³ Andre Perez Alvarez   ³ Data ³10/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava os valores dos limiares de forma correta             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fCharToMk(cCampo, lAusente, lMascara, cCampo2)

Local nDecib := 0

If lMascara
	If !Empty(cCampo)
		nDecib := Val(cCampo)
	ElseIf !Empty(cCampo2)
		nDecib := -3
	Else
		nDecib := -1
	Endif
Else
	nDecib := -1
Endif

Return nDecib

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³fResulAnt  ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca informações dos exames realizados anteriormente      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fResulAnt()
Local aRet := {}
Local aHea := {}
Local aBox := {}
Local aHis := {}
Local nPos

dbSelectArea("SX3")
dbSetOrder(02)
dbSeek("TM5_DTRESU")
aAdd(aHea,{STR0154	, "xDTRESU", X3_PICTURE, X3_TAMANHO, X3_DECIMAL,X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT }) //"Data Resultado"
dbSeek("TM9_ODREFE")
aAdd(aHea,{STR0155	, "xODREFE", " ", 3, X3_DECIMAL,X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT }) //"Referencial?"
dbSeek("TM9_INDVIA")
aAdd(aHea,{STR0156			, "xINDVIA", " ", 10, X3_DECIMAL,X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT }) //"Via"
dbSeek("TM9_OD2KHZ")
aAdd(aHea,{"0,25"			, "xOD025K", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"0,5"			, "xOD05KH", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"1"				, "xOD1KHZ", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"2"				, "xOD2KHZ", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"3"				, "xOD3KHZ", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"4"				, "xOD4KHZ", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"6"				, "xOD6KHZ", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{"8"				, "xOD8KHZ", " ", 3, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT })
aAdd(aHea,{STR0157	, "xOE1KHZ", " ", 10, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT }) //"Média .5,1,2"
aAdd(aHea,{STR0158	, "xOE2KHZ", " ", 10, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT }) //"Média 3,4,6"
dbSeek("TMY_INDPAR")
aAdd(aHea,{STR0149, "xINDPAR", " ", 40, 0,X3_VALID, X3_USADO, "C", X3_ARQUIVO, X3_CONTEXT }) //"Parecer Clínico"

dbSelectArea("TM9")
dbSetOrder(1)
dbSeek(xFilial("TM9")+cNUMFIC)
While !eof() .and. TM9->TM9_FILIAL == xFilial("TM9") .and. TM9->TM9_NUMFIC == cNUMFIC

	//Descarta se o exame for o exame apresentado na tela.
	If TM9->TM9_NUMFIC == cNUMFIC .and. TM9->TM9_DTPROG == dDTPROG .and. TM9->TM9_HRPROG == cHRPROG .and. TM9->TM9_EXAME == cEXAME
		dbSelectArea("TM9")
		dbSkip()
		Loop
	Endif

	dbSelectArea("TM5")
	dbSetOrder(8)
	If !dbSeek( xFilial("TM5") + TM9->TM9_NUMFIC + DtoS(TM9->TM9_DTPROG) + TM9->TM9_HRPROG + TM9->TM9_EXAME )
		dbSelectArea("TM9")
		dbSkip()
		Loop
	Endif

    nMEDIA3d := 0
    nMEDIA5d := 0
	lFalso := .f.
	x_OD025K := NG120DtoC(TM9->TM9_OD025K, @lFalso , TM9->TM9_ODAS25 , .t. )
	x_OD05KH := NG120DtoC(TM9->TM9_OD05KH, @lFalso , TM9->TM9_ODAS50 , .t. )
	x_OD1KHZ := NG120DtoC(TM9->TM9_OD1KHZ, @lFalso , TM9->TM9_ODAS10 , .t. )
	x_OD2KHZ := NG120DtoC(TM9->TM9_OD2KHZ, @lFalso , TM9->TM9_ODAS20 , .t. )
	x_OD3KHZ := NG120DtoC(TM9->TM9_OD3KHZ, @lFalso , TM9->TM9_ODAS30 , .t. )
	x_OD4KHZ := NG120DtoC(TM9->TM9_OD4KHZ, @lFalso , TM9->TM9_ODAS40 , .t. )
	x_OD6KHZ := NG120DtoC(TM9->TM9_OD6KHZ, @lFalso , TM9->TM9_ODAS60 , .t. )
	x_OD8KHZ := NG120DtoC(TM9->TM9_OD8KHZ, @lFalso , TM9->TM9_ODAS80 , .t. )

	If  !Empty(x_OD025K) .or. !Empty(x_OD05KH) .or.;
		!Empty(x_OD1KHZ) .or. !Empty(x_OD2KHZ) .or.;
		!Empty(x_OD3KHZ) .or. !Empty(x_OD4KHZ) .or.;
		!Empty(x_OD6KHZ) .or. !Empty(x_OD8KHZ)

		lAusente3 := .F.
		lAusente5 := .F.
	    cPARECER  := " "
		If Len(aResul) >= VAL(TM9->TM9_ODRESU)
			cPARECER := Substr(aResul[VAL(TM9->TM9_ODRESU)],3)
		Endif
		If TM9->TM9_INDVIA == "1"
			t_OD05KH  := IF(Empty(x_OD05KH) .or. Alltrim(x_OD05KH) == "A", lAusente5 := .T., Val(x_OD05KH))
			t_OD1KHZ  := IF(Empty(x_OD1KHZ) .or. Alltrim(x_OD1KHZ) == "A", lAusente5 := .T., Val(x_OD1KHZ))
			t_OD2KHZ  := IF(Empty(x_OD2KHZ) .or. Alltrim(x_OD2KHZ) == "A", lAusente5 := .T., Val(x_OD2KHZ))
			t_OD3KHZ  := IF(Empty(x_OD3KHZ) .or. Alltrim(x_OD3KHZ) == "A", lAusente3 := .T., Val(x_OD3KHZ))
		    t_OD4KHZ  := IF(Empty(x_OD4KHZ) .or. Alltrim(x_OD4KHZ) == "A", lAusente3 := .T., Val(x_OD4KHZ))
		    t_OD6KHZ  := IF(Empty(x_OD6KHZ) .or. Alltrim(x_OD6KHZ) == "A", lAusente3 := .T., Val(x_OD6KHZ))
			If !lAusente5
				nMEDIA5d := (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
			Endif
			If !lAusente3
				nMEDIA3d := (t_OD3KHZ+t_OD4KHZ+t_OD6KHZ)/3
			Endif
		Else
			t_OD05KH  := IF(Empty(x_OD05KH) .or. Alltrim(x_OD05KH) == "A", lAusente5 := .T., Val(x_OD05KH))
			t_OD1KHZ  := IF(Empty(x_OD1KHZ) .or. Alltrim(x_OD1KHZ) == "A", lAusente5 := .T., Val(x_OD1KHZ))
			t_OD2KHZ  := IF(Empty(x_OD2KHZ) .or. Alltrim(x_OD2KHZ) == "A", lAusente5 := .T., Val(x_OD2KHZ))
			t_OD3KHZ  := IF(Empty(x_OD3KHZ) .or. Alltrim(x_OD3KHZ) == "A", lAusente3 := .T., Val(x_OD3KHZ))
		    t_OD4KHZ  := IF(Empty(x_OD4KHZ) .or. Alltrim(x_OD4KHZ) == "A", lAusente3 := .T., Val(x_OD4KHZ))
			If !lAusente5
				nMEDIA5d := (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
			Endif
			If !lAusente3
				nMEDIA3d := (t_OD3KHZ+t_OD4KHZ)/2
			Endif
		Endif

		
		aAdd( aRet , {	TM5->TM5_DTRESU,;
						If(TM9->TM9_ODREFE == "1",STR0022,STR0159),; //"Sim"###"Não"
						If(TM9->TM9_INDVIA == "1",STR0160,STR0161),; //"Aérea"###"Óssea"
						x_OD025K,;
						x_OD05KH,;
						x_OD1KHZ,;
						x_OD2KHZ,;
						x_OD3KHZ,;
						x_OD4KHZ,;
						x_OD6KHZ,;
						x_OD8KHZ,;
						If(!lAusente5,Transform(nMEDIA5d,"@E 9,999.99"),""),;
						If(!lAusente3,Transform(nMEDIA3d,"@E 9,999.99"),""),;
						cPARECER,;
						"1",;
						TM9->TM9_DTPROG,;
						.F.})
	Endif

    nMEDIA3d := 0
    nMEDIA5d := 0
	lFalso := .f.
	x_OE025K := NG120DtoC(TM9->TM9_OE025K, @lFalso , TM9->TM9_OEAS25 , .t. )
	x_OE05KH := NG120DtoC(TM9->TM9_OE05KH, @lFalso , TM9->TM9_OEAS50 , .t. )
	x_OE1KHZ := NG120DtoC(TM9->TM9_OE1KHZ, @lFalso , TM9->TM9_OEAS10 , .t. )
	x_OE2KHZ := NG120DtoC(TM9->TM9_OE2KHZ, @lFalso , TM9->TM9_OEAS20 , .t. )
	x_OE3KHZ := NG120DtoC(TM9->TM9_OE3KHZ, @lFalso , TM9->TM9_OEAS30 , .t. )
	x_OE4KHZ := NG120DtoC(TM9->TM9_OE4KHZ, @lFalso , TM9->TM9_OEAS40 , .t. )
	x_OE6KHZ := NG120DtoC(TM9->TM9_OE6KHZ, @lFalso , TM9->TM9_OEAS60 , .t. )
	x_OE8KHZ := NG120DtoC(TM9->TM9_OE8KHZ, @lFalso , TM9->TM9_OEAS80 , .t. )

	If  !Empty(x_OE025K) .or. !Empty(x_OE05KH) .or.;
		!Empty(x_OE1KHZ) .or. !Empty(x_OE2KHZ) .or.;
		!Empty(x_OE3KHZ) .or. !Empty(x_OE4KHZ) .or.;
		!Empty(x_OE6KHZ) .or. !Empty(x_OE8KHZ)

		lAusente3 := .F.
		lAusente5 := .F.
	    cPARECER  := " "
		If Len(aResul) >= VAL(TM9->TM9_OERESU)
			cPARECER := Substr(aResul[VAL(TM9->TM9_OERESU)],3)
		Endif
		If TM9->TM9_INDVIA == "1"
			t_OE05KH  := IF(Empty(x_OE05KH) .or. Alltrim(x_OE05KH) == "A", lAusente5 := .T., Val(x_OE05KH))
			t_OE1KHZ  := IF(Empty(x_OE1KHZ) .or. Alltrim(x_OE1KHZ) == "A", lAusente5 := .T., Val(x_OE1KHZ))
			t_OE2KHZ  := IF(Empty(x_OE2KHZ) .or. Alltrim(x_OE2KHZ) == "A", lAusente5 := .T., Val(x_OE2KHZ))
			t_OE3KHZ  := IF(Empty(x_OE3KHZ) .or. Alltrim(x_OE3KHZ) == "A", lAusente3 := .T., Val(x_OE3KHZ))
		    t_OE4KHZ  := IF(Empty(x_OE4KHZ) .or. Alltrim(x_OE4KHZ) == "A", lAusente3 := .T., Val(x_OE4KHZ))
		    t_OE6KHZ  := IF(Empty(x_OE6KHZ) .or. Alltrim(x_OE6KHZ) == "A", lAusente3 := .T., Val(x_OE6KHZ))
			If !lAusente5
				nMEDIA5d := (t_OE05KH+t_OE1KHZ+t_OE2KHZ)/3
			Endif
			If !lAusente3
				nMEDIA3d := (t_OE3KHZ+t_OE4KHZ+t_OE6KHZ)/3
			Endif
		Else
			t_OE05KH  := IF(Empty(x_OE05KH) .or. Alltrim(x_OE05KH) == "A", lAusente5 := .T., Val(x_OE05KH))
			t_OE1KHZ  := IF(Empty(x_OE1KHZ) .or. Alltrim(x_OE1KHZ) == "A", lAusente5 := .T., Val(x_OE1KHZ))
			t_OE2KHZ  := IF(Empty(x_OE2KHZ) .or. Alltrim(x_OE2KHZ) == "A", lAusente5 := .T., Val(x_OE2KHZ))
			t_OE3KHZ  := IF(Empty(x_OE3KHZ) .or. Alltrim(x_OE3KHZ) == "A", lAusente3 := .T., Val(x_OE3KHZ))
		    t_OE4KHZ  := IF(Empty(x_OE4KHZ) .or. Alltrim(x_OE4KHZ) == "A", lAusente3 := .T., Val(x_OE4KHZ))
			If !lAusente5
				nMEDIA5d := (t_OE05KH+t_OE1KHZ+t_OE2KHZ)/3
			Endif
			If !lAusente3
				nMEDIA3d := (t_OE3KHZ+t_OE4KHZ)/2
			Endif
		Endif

		
		aAdd( aRet , {	TM5->TM5_DTRESU,;
						If(TM9->TM9_OEREFE == "1",STR0022,STR0159),; //"Sim"###"Não"
						If(TM9->TM9_INDVIA == "1",STR0160,STR0161),; //"Aérea"###"Óssea"
						x_OE025K,;
						x_OE05KH,;
						x_OE1KHZ,;
						x_OE2KHZ,;
						x_OE3KHZ,;
						x_OE4KHZ,;
						x_OE6KHZ,;
						x_OE8KHZ,;
						If(!lAusente5,Transform(nMEDIA5d,"@E 9,999.99"),""),;
						If(!lAusente3,Transform(nMEDIA3d,"@E 9,999.99"),""),;
						cPARECER,;
						"2",;
						TM9->TM9_DTPROG,;
						.F.})
	Endif

	nPos := aSCAN(aHis, {|x| x[1] == TM9->TM9_DTPROG .and. x[2] == TM9->TM9_HRPROG })
	If nPos == 0
		aAdd( aHis , { TM9->TM9_DTPROG , TM9->TM9_HRPROG , TM5->TM5_DTRESU , 0 , 0 , "2" } )
		nPos := Len(aHis)
	Endif
	If TM9->TM9_INDVIA == "2"
		aHis[nPos,5] := TM9->(Recno())
	Else
		aHis[nPos,4] := TM9->(Recno())
		aHis[nPos,6] := If( TM9->TM9_ODREFE == "1" .or. TM9->TM9_OEREFE == "1" , "1" , "2" )
	Endif

	dbSelectArea("TM9")
	dbSkip()
End

aSORT(aRet,,,{|x,y| DtoS(x[1])+DtoS(x[16])+x[3]+x[15] < DtoS(y[1])+DtoS(y[16])+y[3]+y[15] })
aSORT(aHis,,,{|x,y| DtoS(x[3])+DtoS(x[1])+x[2] < DtoS(y[3])+DtoS(y[1])+y[2] })

aAdd( aBox , Space(10) )
For nPos := 1 To Len(aHis)
	If aHis[nPos,6] == "1"
		aAdd( aBox , DtoC(aHis[nPos,3]) + " ("+STR0079+")" ) //"Referencial"
	Else
		aAdd( aBox , DtoC(aHis[nPos,3]) )
	Endif
Next nPos

If Len(aRet) == 0
	aAdd( aRet , {	Stod("")," "," "," "," "," "," "," "," "," "," "," "," "," "," ",Stod(""),.F.})
Endif

Return {aRet,aHea,aHis,aBox}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³MudaExame  ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Altera exame na tela de historico                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MudaExame(oCbxEx)
Local nPosBox
Local lAusente3 := .F.
Local lAusente5 := .F.
Local nMEDIA5d  := 0
Local nMEDIA3d  := 0
Local lAerea    := .f.
cOdMed3  := Space(6)
cOdMed5  := Space(6)
cOeMed3  := Space(6)
cOeMed5  := Space(6)
cIndODre := aRefer[2]
cIndOEre := aRefer[2]
cH_VA_OD := {Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3)}
cH_VA_OE := {Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3),Space(3)}
cH_VO_OD := {Space(3),Space(3),Space(3),Space(3),Space(3)}
cH_VO_OE := {Space(3),Space(3),Space(3),Space(3),Space(3)}
lM_HA_OD := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
lM_HA_OE := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
lA_HA_OD := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
lA_HA_OE := {.F.,.F.,.F.,.F.,.F.,.F.,.F.,.F.}
lM_HO_OD := {.F.,.F.,.F.,.F.,.F.}
lM_HO_OE := {.F.,.F.,.F.,.F.,.F.}
lA_HO_OD := {.F.,.F.,.F.,.F.,.F.}
lA_HO_OE := {.F.,.F.,.F.,.F.,.F.}

If oCbxEx:nAT > 1
	nPosBox := oCbxEx:nAT - 1

	If nPosBox <= Len(aHistorTM9) .and. aHistorTM9[nPosBox,4] > 0
		lAerea := .t.
		dbSelectArea("TM9")
		dbGoTo(aHistorTM9[nPosBox,4])
		If !Eof() .and. !Bof()
			cH_VA_OD[1] := NG120DtoC(TM9->TM9_OD025K, @lA_HA_OD[1] , TM9->TM9_ODAS25 )
			cH_VA_OD[2] := NG120DtoC(TM9->TM9_OD05KH, @lA_HA_OD[2] , TM9->TM9_ODAS50 )
			cH_VA_OD[3] := NG120DtoC(TM9->TM9_OD1KHZ, @lA_HA_OD[3] , TM9->TM9_ODAS10 )
			cH_VA_OD[4] := NG120DtoC(TM9->TM9_OD2KHZ, @lA_HA_OD[4] , TM9->TM9_ODAS20 )
			cH_VA_OD[5] := NG120DtoC(TM9->TM9_OD3KHZ, @lA_HA_OD[5] , TM9->TM9_ODAS30 )
			cH_VA_OD[6] := NG120DtoC(TM9->TM9_OD4KHZ, @lA_HA_OD[6] , TM9->TM9_ODAS40 )
			cH_VA_OD[7] := NG120DtoC(TM9->TM9_OD6KHZ, @lA_HA_OD[7] , TM9->TM9_ODAS60 )
			cH_VA_OD[8] := NG120DtoC(TM9->TM9_OD8KHZ, @lA_HA_OD[8] , TM9->TM9_ODAS80 )
			//Mascaramento
			fMkToChar(TM9->TM9_ODMA25, @lM_HA_OD[1] , lA_HA_OD[1] )
			fMkToChar(TM9->TM9_ODMA50, @lM_HA_OD[2] , lA_HA_OD[2] )
			fMkToChar(TM9->TM9_ODMA10, @lM_HA_OD[3] , lA_HA_OD[3] )
			fMkToChar(TM9->TM9_ODMA20, @lM_HA_OD[4] , lA_HA_OD[4] )
			fMkToChar(TM9->TM9_ODMA30, @lM_HA_OD[5] , lA_HA_OD[5] )
			fMkToChar(TM9->TM9_ODMA40, @lM_HA_OD[6] , lA_HA_OD[6] )
			fMkToChar(TM9->TM9_ODMA60, @lM_HA_OD[7] , lA_HA_OD[7] )
			fMkToChar(TM9->TM9_ODMA80, @lM_HA_OD[8] , lA_HA_OD[8] )

			If VAL(TM9->TM9_ODREFE) > 0 .and. VAL(TM9->TM9_ODREFE) <= Len(aRefer)
				cIndODre := aRefer[VAL(TM9->TM9_ODREFE)]
			Endif
			If VAL(TM9->TM9_OEREFE) > 0 .and. VAL(TM9->TM9_OEREFE) <= Len(aRefer)
				cIndOEre := aRefer[VAL(TM9->TM9_OEREFE)]
			Endif
			nMEDIA5d := 0
			nMEDIA3d := 0
			If  !Empty(cH_VA_OD[1]) .or. !Empty(cH_VA_OD[2]) .or.;
				!Empty(cH_VA_OD[3]) .or. !Empty(cH_VA_OD[4]) .or.;
				!Empty(cH_VA_OD[5]) .or. !Empty(cH_VA_OD[6]) .or.;
				!Empty(cH_VA_OD[7]) .or. !Empty(cH_VA_OD[8])
		
				lAusente3 := .F.
				lAusente5 := .F.
				t_OD05KH  := IF(Empty(cH_VA_OD[2]), lAusente5 := .T., Val(cH_VA_OD[2]))
				t_OD1KHZ  := IF(Empty(cH_VA_OD[3]), lAusente5 := .T., Val(cH_VA_OD[3]))
				t_OD2KHZ  := IF(Empty(cH_VA_OD[4]), lAusente5 := .T., Val(cH_VA_OD[4]))
				t_OD3KHZ  := IF(Empty(cH_VA_OD[5]), lAusente3 := .T., Val(cH_VA_OD[5]))
			    t_OD4KHZ  := IF(Empty(cH_VA_OD[6]), lAusente3 := .T., Val(cH_VA_OD[6]))
			    t_OD6KHZ  := IF(Empty(cH_VA_OD[7]), lAusente3 := .T., Val(cH_VA_OD[7]))
				If !lAusente5
					nMEDIA5d := (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
					cOdMed5  := Transform(nMEDIA5d,"@E 9,999.99")
				Endif
				If !lAusente3
					nMEDIA3d := (t_OD3KHZ+t_OD4KHZ+t_OD6KHZ)/3
					cOdMed3  := Transform(nMEDIA3d,"@E 9,999.99")
				Endif
			Endif

			cH_VA_OE[1] := NG120DtoC(TM9->TM9_OE025K, @lA_HA_OE[1] , TM9->TM9_OEAS25 )
			cH_VA_OE[2] := NG120DtoC(TM9->TM9_OE05KH, @lA_HA_OE[2] , TM9->TM9_OEAS50 )
			cH_VA_OE[3] := NG120DtoC(TM9->TM9_OE1KHZ, @lA_HA_OE[3] , TM9->TM9_OEAS10 )
			cH_VA_OE[4] := NG120DtoC(TM9->TM9_OE2KHZ, @lA_HA_OE[4] , TM9->TM9_OEAS20 )
			cH_VA_OE[5] := NG120DtoC(TM9->TM9_OE3KHZ, @lA_HA_OE[5] , TM9->TM9_OEAS30 )
			cH_VA_OE[6] := NG120DtoC(TM9->TM9_OE4KHZ, @lA_HA_OE[6] , TM9->TM9_OEAS40 )
			cH_VA_OE[7] := NG120DtoC(TM9->TM9_OE6KHZ, @lA_HA_OE[7] , TM9->TM9_OEAS60 )
			cH_VA_OE[8] := NG120DtoC(TM9->TM9_OE8KHZ, @lA_HA_OE[8] , TM9->TM9_OEAS80 )
			//Mascaramento
			fMkToChar(TM9->TM9_OEMA25, @lM_HA_OE[1] , lA_HA_OE[1] )
			fMkToChar(TM9->TM9_OEMA50, @lM_HA_OE[2] , lA_HA_OE[2] )
			fMkToChar(TM9->TM9_OEMA10, @lM_HA_OE[3] , lA_HA_OE[3] )
			fMkToChar(TM9->TM9_OEMA20, @lM_HA_OE[4] , lA_HA_OE[4] )
			fMkToChar(TM9->TM9_OEMA30, @lM_HA_OE[5] , lA_HA_OE[5] )
			fMkToChar(TM9->TM9_OEMA40, @lM_HA_OE[6] , lA_HA_OE[6] )
			fMkToChar(TM9->TM9_OEMA60, @lM_HA_OE[7] , lA_HA_OE[7] )
			fMkToChar(TM9->TM9_OEMA80, @lM_HA_OE[8] , lA_HA_OE[8] )

			nMEDIA5d := 0
			nMEDIA3d := 0
			If  !Empty(cH_VA_OE[1]) .or. !Empty(cH_VA_OE[2]) .or.;
				!Empty(cH_VA_OE[3]) .or. !Empty(cH_VA_OE[4]) .or.;
				!Empty(cH_VA_OE[5]) .or. !Empty(cH_VA_OE[6]) .or.;
				!Empty(cH_VA_OE[7]) .or. !Empty(cH_VA_OE[8])
		
				lAusente3 := .F.
				lAusente5 := .F.
				t_OD05KH  := IF(Empty(cH_VA_OE[2]), lAusente5 := .T., Val(cH_VA_OE[2]))
				t_OD1KHZ  := IF(Empty(cH_VA_OE[3]), lAusente5 := .T., Val(cH_VA_OE[3]))
				t_OD2KHZ  := IF(Empty(cH_VA_OE[4]), lAusente5 := .T., Val(cH_VA_OE[4]))
				t_OD3KHZ  := IF(Empty(cH_VA_OE[5]), lAusente3 := .T., Val(cH_VA_OE[5]))
			    t_OD4KHZ  := IF(Empty(cH_VA_OE[6]), lAusente3 := .T., Val(cH_VA_OE[6]))
			    t_OD6KHZ  := IF(Empty(cH_VA_OE[7]), lAusente3 := .T., Val(cH_VA_OE[7]))
				If !lAusente5
					nMEDIA5d := (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
					cOEMed5  := Transform(nMEDIA5d,"@E 9,999.99")
				Endif
				If !lAusente3
					nMEDIA3d := (t_OD3KHZ+t_OD4KHZ+t_OD6KHZ)/3
					cOEMed3  := Transform(nMEDIA3d,"@E 9,999.99")
				Endif
			Endif
		Endif
	Endif

	If nPosBox <= Len(aHistorTM9) .and. aHistorTM9[nPosBox,5] > 0
		dbSelectArea("TM9")
		dbGoTo(aHistorTM9[nPosBox,5])
		If !Eof() .and. !Bof()

			lFalso := .f.
			cH_VO_OD[1] := NG120DtoC(TM9->TM9_OD05KH, @lA_HO_OD[1] , TM9->TM9_ODAS50 )
			cH_VO_OD[2] := NG120DtoC(TM9->TM9_OD1KHZ, @lA_HO_OD[2] , TM9->TM9_ODAS10 )
			cH_VO_OD[3] := NG120DtoC(TM9->TM9_OD2KHZ, @lA_HO_OD[3] , TM9->TM9_ODAS20 )
			cH_VO_OD[4] := NG120DtoC(TM9->TM9_OD3KHZ, @lA_HO_OD[4] , TM9->TM9_ODAS30 )
			cH_VO_OD[5] := NG120DtoC(TM9->TM9_OD4KHZ, @lA_HO_OD[5] , TM9->TM9_ODAS40 )
			//Mascaramento
			fMkToChar(TM9->TM9_ODMA50, @lM_HO_OD[1] , lA_HO_OD[1] )
			fMkToChar(TM9->TM9_ODMA10, @lM_HO_OD[2] , lA_HO_OD[2] )
			fMkToChar(TM9->TM9_ODMA20, @lM_HO_OD[3] , lA_HO_OD[3] )
			fMkToChar(TM9->TM9_ODMA30, @lM_HO_OD[4] , lA_HO_OD[4] )
			fMkToChar(TM9->TM9_ODMA40, @lM_HO_OD[5] , lA_HO_OD[5] )

			If !lAerea
				If VAL(TM9->TM9_ODREFE) > 0 .and. VAL(TM9->TM9_ODREFE) <= Len(aRefer)
					cIndODre := aRefer[VAL(TM9->TM9_ODREFE)]
				Endif
				If VAL(TM9->TM9_OEREFE) > 0 .and. VAL(TM9->TM9_OEREFE) <= Len(aRefer)
					cIndOEre := aRefer[VAL(TM9->TM9_OEREFE)]
				Endif
			Endif

			nMEDIA5d := 0
			nMEDIA3d := 0
			If  !Empty(cH_VA_OD[1]) .or. !Empty(cH_VA_OD[2]) .or.;
				!Empty(cH_VA_OD[3]) .or. !Empty(cH_VA_OD[4]) .or.;
				!Empty(cH_VA_OD[5]) .or. !Empty(cH_VA_OD[6]) .or.;
				!Empty(cH_VA_OD[7]) .or. !Empty(cH_VA_OD[8])
		
				lAusente3 := .F.
				lAusente5 := .F.
				t_OD05KH  := IF(Empty(cH_VA_OD[2]), lAusente5 := .T., Val(cH_VA_OD[2]))
				t_OD1KHZ  := IF(Empty(cH_VA_OD[3]), lAusente5 := .T., Val(cH_VA_OD[3]))
				t_OD2KHZ  := IF(Empty(cH_VA_OD[4]), lAusente5 := .T., Val(cH_VA_OD[4]))
				t_OD3KHZ  := IF(Empty(cH_VA_OD[5]), lAusente3 := .T., Val(cH_VA_OD[5]))
			    t_OD4KHZ  := IF(Empty(cH_VA_OD[6]), lAusente3 := .T., Val(cH_VA_OD[6]))
				If !lAusente5
					nMEDIA5d := (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
					cOdMed5  := Transform(nMEDIA5d,"@E 9,999.99")
				Endif
				If !lAusente3
					nMEDIA3d := (t_OD3KHZ+t_OD4KHZ)/2
					cOdMed3  := Transform(nMEDIA3d,"@E 9,999.99")
				Endif
			Endif

			cH_VO_OE[1] := NG120DtoC(TM9->TM9_OE05KH, @lA_HO_OE[1] , TM9->TM9_OEAS50 )
			cH_VO_OE[2] := NG120DtoC(TM9->TM9_OE1KHZ, @lA_HO_OE[2] , TM9->TM9_OEAS10 )
			cH_VO_OE[3] := NG120DtoC(TM9->TM9_OE2KHZ, @lA_HO_OE[3] , TM9->TM9_OEAS20 )
			cH_VO_OE[4] := NG120DtoC(TM9->TM9_OE3KHZ, @lA_HO_OE[4] , TM9->TM9_OEAS30 )
			cH_VO_OE[5] := NG120DtoC(TM9->TM9_OE3KHZ, @lA_HO_OE[5] , TM9->TM9_OEAS40 )
			//Mascaramento
			fMkToChar(TM9->TM9_OEMA50, @lM_HO_OE[1] , lM_HO_OE[1] )
			fMkToChar(TM9->TM9_OEMA10, @lM_HO_OE[2] , lM_HO_OE[2] )
			fMkToChar(TM9->TM9_OEMA20, @lM_HO_OE[3] , lM_HO_OE[3] )
			fMkToChar(TM9->TM9_OEMA30, @lM_HO_OE[4] , lM_HO_OE[4] )
			fMkToChar(TM9->TM9_OEMA40, @lM_HO_OE[5] , lM_HO_OE[5] )

			nMEDIA5d := 0
			nMEDIA3d := 0
			If  !Empty(cH_VA_OE[1]) .or. !Empty(cH_VA_OE[2]) .or.;
				!Empty(cH_VA_OE[3]) .or. !Empty(cH_VA_OE[4]) .or.;
				!Empty(cH_VA_OE[5]) .or. !Empty(cH_VA_OE[6]) .or.;
				!Empty(cH_VA_OE[7]) .or. !Empty(cH_VA_OE[8])
		
				lAusente3 := .F.
				lAusente5 := .F.
				t_OD05KH  := IF(Empty(cH_VA_OE[2]), lAusente5 := .T., Val(cH_VA_OE[2]))
				t_OD1KHZ  := IF(Empty(cH_VA_OE[3]), lAusente5 := .T., Val(cH_VA_OE[3]))
				t_OD2KHZ  := IF(Empty(cH_VA_OE[4]), lAusente5 := .T., Val(cH_VA_OE[4]))
				t_OD3KHZ  := IF(Empty(cH_VA_OE[5]), lAusente3 := .T., Val(cH_VA_OE[5]))
			    t_OD4KHZ  := IF(Empty(cH_VA_OE[6]), lAusente3 := .T., Val(cH_VA_OE[6]))
				If !lAusente5
					nMEDIA5d := (t_OD05KH+t_OD1KHZ+t_OD2KHZ)/3
					cOEMed5  := Transform(nMEDIA5d,"@E 9,999.99")
				Endif
				If !lAusente3
					nMEDIA3d := (t_OD3KHZ+t_OD4KHZ)/2
					cOEMed3  := Transform(nMEDIA3d,"@E 9,999.99")
				Endif
			Endif

		Endif
	Endif
Endif

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ fMDTR489  ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimi relatorio de historico de exames                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDTR489()
Local aAreaXXX := GetArea()
Local aAreaTM0 := TM0->(GetArea())
Local aAreaSRA := SRA->(GetArea())

MDTR489( "MD_120" , cNUMFIC , cEXAME )

RestArea(aAreaTM0)
RestArea(aAreaSRA)
RestArea(aAreaXXX)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³fImpRelat ºAutor  ³Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimi resultado do exame                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AUDIO120                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fImpRelat( cNUMFIC , dDTPROG , cHRPROG , cEXAME )
Local aAreaXXX := GetArea()
Local aAreaTM0 := TM0->(GetArea())
Local aAreaSRA := SRA->(GetArea())
Local lTem     := .f.
Local nTamExa	:= If(TAMSX3("TM4_EXAME")[1] < 1, 6, TAMSX3("TM4_EXAME")[1])

dbSelectArea("TM9")
aDBF := {}
AADD(aDBF,{ "TM9_OK"     , "C" ,02, 0 })
AADD(aDBF,{ "TM9_NUMFIC" , "C" ,09, 0 })
AADD(aDBF,{ "TM9_EXAME"  , "C" ,nTamExa, 0 })
AADD(aDBF,{ "TM9_DTPROG" , "D" ,08, 0 })
AADD(aDBF,{ "TM9_HRPROG" , "C" ,05, 0 })
AADD(aDBF,{ "TM9_EQPTO"  , "C" ,06, 0 })
AADD(aDBF,{ "TM9_INDVIA" , "C" ,01, 0 })
AADD(aDBF,{ "TM9_DESVIA" , "C" ,11, 0 })
AADD(aDBF,{ "TM9_ODREFE" , "C" ,03, 0 })
AADD(aDBF,{ "TM9_ODRESU" , "C" ,28, 0 })
cArqTrab := CriaTrab(aDBF)
Use (cArqTrab) NEW Exclusive Alias TRB9

INDEX ON TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA TO (cArqTrab)

dbSelectArea("TM9")
dbSetOrder(3)
If dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )	  //Via Aerea
	lTem := .t.
Else
	If dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "2" )	  //Via Ossea
		lTem := .t.
	Endif
Endif

If !lTem
	lTem := .f.
	If MsgYesNo(STR0162) //"Este exame ainda não foi gravado. Deseja gravar e imprimir o resultado do exame?"
		If AUDITUDOK(lUpdMdt87 .and. lUpdLimMk)
			fGravaMod3(.F.)
			lTem := .t.
		Endif
	Endif
Else
	lTem := .f.
	If AUDITUDOK(lUpdMdt87 .and. lUpdLimMk)
		fGravaMod3(.F.)
		lTem := .t.
	Endif
Endif

If lTem
	lTem := .f.
	dbSelectArea("TM9")
	dbSetOrder(3)
	If dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "1" )	  //Via Aerea
		lTem := .t.
		dbSelectArea("TRB9")
		TRB9->(dbAppend())
		TRB9->TM9_OK     := "XX"
		TRB9->TM9_NUMFIC := TM9->TM9_NUMFIC
		TRB9->TM9_EXAME  := TM9->TM9_EXAME
		TRB9->TM9_DTPROG := TM9->TM9_DTPROG
		TRB9->TM9_HRPROG := TM9->TM9_HRPROG
		TRB9->TM9_EQPTO  := TM9->TM9_EQPTO
		TRB9->TM9_INDVIA := TM9->TM9_INDVIA
		TRB9->TM9_ODREFE := TM9->TM9_ODREFE
		TRB9->TM9_ODRESU := TM9->TM9_ODRESU
	Endif
	dbSelectArea("TM9")
	dbSetOrder(3)
	If dbSeek( xFilial("TM9") + cNUMFIC + DtoS(dDTPROG) + cHRPROG + cEXAME + "2" )	  //Via Ossea
		lTem := .t.
		dbSelectArea("TRB9")
		TRB9->(dbAppend())
		TRB9->TM9_OK     := "XX"
		TRB9->TM9_NUMFIC := TM9->TM9_NUMFIC
		TRB9->TM9_EXAME  := TM9->TM9_EXAME
		TRB9->TM9_DTPROG := TM9->TM9_DTPROG
		TRB9->TM9_HRPROG := TM9->TM9_HRPROG
		TRB9->TM9_EQPTO  := TM9->TM9_EQPTO
		TRB9->TM9_INDVIA := TM9->TM9_INDVIA
		TRB9->TM9_ODREFE := TM9->TM9_ODREFE
		TRB9->TM9_ODRESU := TM9->TM9_ODRESU
	Endif
	If lTem
		dbSelectArea("TRB9")
		dbGoTop()
		MDTR488IMP()
	Else
		MsgInfo("O Resultado do Exame ainda não foi gravado.") //"O Resultado do Exame ainda não foi gravado."
	Endif
Endif

dbSelectArea("TRB9")
dbCloseArea()

RestArea(aAreaTM0)
RestArea(aAreaSRA)
RestArea(aAreaXXX)
Return

Static Function fAvgCalc()
Local nMedD512
Local nMedE512
Local nMedD346
Local nMedE346

//Media [.5,1,2]
If Empty(M->TM9_OD05KH) .or. Empty(M->TM9_OD1KHZ) .or. Empty(M->TM9_OD2KHZ) .or.;
   ("A" $ M->TM9_OD05KH) .or. ("A" $ M->TM9_OD1KHZ) .or. ("A" $ M->TM9_OD2KHZ)
    nMedD512 := ""
Else
	nMedD512 := (Val(M->TM9_OD05KH)+Val(M->TM9_OD1KHZ)+Val(M->TM9_OD2KHZ)) / 3
Endif
If Empty(M->TM9_OE05KH) .or. Empty(M->TM9_OE1KHZ) .or. Empty(M->TM9_OE2KHZ) .or.;
   ("A" $ M->TM9_OE05KH) .or. ("A" $ M->TM9_OE1KHZ) .or. ("A" $ M->TM9_OE2KHZ)
	nMedE512 := ""
Else
	nMedE512 := (Val(M->TM9_OE05KH)+Val(M->TM9_OE1KHZ)+Val(M->TM9_OE2KHZ)) / 3
Endif

//Media [3,4,6]
If Empty(M->TM9_OD3KHZ) .or. Empty(M->TM9_OD4KHZ) .or. Empty(M->TM9_OD6KHZ) .or.;
   ("A" $ M->TM9_OD3KHZ) .or. ("A" $ M->TM9_OD4KHZ) .or. ("A" $ M->TM9_OD6KHZ)
	nMedD346 := ""
Else
	nMedD346 := (Val(M->TM9_OD3KHZ)+Val(M->TM9_OD4KHZ)+Val(M->TM9_OD6KHZ)) / 3
Endif
If Empty(M->TM9_OE3KHZ) .or. Empty(M->TM9_OE4KHZ) .or. Empty(M->TM9_OE6KHZ) .or.;
   ("A" $ M->TM9_OE3KHZ) .or. ("A" $ M->TM9_OE4KHZ) .or. ("A" $ M->TM9_OE6KHZ)
	nMedE346 := ""
Else
	nMedE346 := (Val(M->TM9_OE3KHZ)+Val(M->TM9_OE4KHZ)+Val(M->TM9_OE6KHZ)) / 3
Endif

M->TM9_ODMED5 := STRMED120(nMedD512)
M->TM9_OEMED5 := STRMED120(nMedE512)
M->TM9_ODMED3 := STRMED120(nMedD346)
M->TM9_OEMED3 := STRMED120(nMedE346)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ fAltFocus ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alterada o foco ao digitar o limiar 8k da via aerea        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MDTA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fAltFocus(nTipo)
If nTipo == 1
	If nParFocus == 1
		oLeft05:SetFocus()
	Else
		If l025oe
			oAeDir25:SetFocus()
		Else
			oAeDir50:SetFocus()
		Endif
	Endif
ElseIf nTipo == 2
	If nParFocus == 1
		oRight05:SetFocus()
	Else
		oLeft05:SetFocus()
	Endif
ElseIf nTipo == 3
	If nParFocus == 1
		oAeDir25:SetFocus()
	Else
		oRight05:SetFocus()
	Endif
ElseIf nTipo == 4
	If nParFocus == 1
		oAeDir50:SetFocus()
	Else
		oRight05:SetFocus()
	Endif
Endif
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³ fLastTM9  ºAutor  Denis               º Data ³  26/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca ultimo equipamento e responsavel utilizado           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MDTA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLastTM9()
Local aRet := {nil,nil}

#IFNDEF TOP
	dbSelectArea("TM9")
	dbSetOrder(1)
	dbGoBottom()
	While !Eof() .and. !Bof()
		If TM9->TM9_FILIAL = xFilial("TM9")
			If !Empty(TM9->TM9_EQPTO) .and. aRet[1] == nil
				aRet[1] := TM9->TM9_EQPTO
			Endif
			If !Empty(TM9->TM9_USURES) .and. aRet[2] == nil
				aRet[2] := TM9->TM9_USURES
			Endif
			If aRet[1] <> nil .and. aRet[2] <> nil
				Exit
			Endif
		Endif
		dbSkip(-1)
	End
#ELSE
	cQuery := "SELECT TM9_EQPTO,TM9_USURES FROM "+RetSQLName("TM9")
	cQuery += " WHERE (TM9_EQPTO <> '' OR "
	cQuery += " TM9_USURES <> '') AND D_E_L_E_T_ = '' AND TM9_FILIAL = '"+xFilial("TM9")+"'"
	cQuery += " ORDER BY R_E_C_N_O_ DESC"
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TM9TMP", .F., .T.)
	dbSelectArea("TM9TMP")
	dbGoTop()
	While !Eof() .and. !Bof()
		If !Empty(TM9TMP->TM9_EQPTO) .and. aRet[1] == nil
			aRet[1] := TM9TMP->TM9_EQPTO
		Endif
		If !Empty(TM9TMP->TM9_USURES) .and. aRet[2] == nil
			aRet[2] := TM9TMP->TM9_USURES
		Endif
		If aRet[1] <> nil .and. aRet[2] <> nil
			Exit
		Endif
		dbSkip()
	End
	dbSelectArea("TM9TMP")
	dbCloseArea()
#ENDIF

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³MDT120EXCLºAutor  |Hugo Rizzo Pereira  º Data ³  12/01/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste confirmacao de Cálculo do Resultado               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MDTA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDT120EXCL

If SubStr(M->TM9_OERESU,1,1) == "1" .Or. ;
	SubStr(M->TM9_ODRESU,1,1) == "1"
	If MsgYesNo(STR0170 + CHR(13) + ; //"Este exame não teve seus resultados calculados."
					STR0171) //"Deseja calcular os resultados?"
		
		If TM9->(FieldPos("TM9_ODAS25")) > 0
			oFolder:nOption := 2
			oCalcResult:SetFocus()
		Else
			oFolder:nOption := 1
			oCalcResult:SetFocus()
		Endif
		
		Return .F.
	Endif	
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³fLimMask    ºAutor  | Denis            º Data ³  04/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se esta habilitado campos de limite mascaramento  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MDTA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLimMask()
Local lRet := .F.
Local aArea := SX3->(GetArea())

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("TM9_ODLMIN")
	If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
		lRet := .T.
	Endif
Endif
	
RestArea(aArea)
Return lRet
            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunção    ³MDTA120WHENºAutor |Rodrigo Soledade    º Data ³  16/08/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste em habilitar ou desabilitar campos.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MDTA120                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDTA120WHEN(lParam)
Local lRet:= .F.
   
dbSelectArea("SX3")
dbSetOrder(2)
If lParam == 1
	If dbSeek ("TM9_ODCLIN")
		If ALLTRIM(SX3->X3_VISUAL) <> "V" 
			lRet := .T.
		Endif
	Endif   
ElseIf lParam == 2  
	If dbSeek ("TM9_ODINSS")
		If ALLTRIM(SX3->X3_VISUAL) <> "V" 
			lRet := .T.
		Endif
	Endif   
ElseIf lParam == 3	
	If dbSeek ("TM9_ODRESU")
		If ALLTRIM(SX3->X3_VISUAL) <> "V" 
			lRet := .T.
		Endif
	Endif   
ElseIf lParam == 4	
	If dbSeek ("TM9_ODCLIN")
		If ALLTRIM(SX3->X3_VISUAL) <> "V" 
			lRet := .T.
		Endif
	Endif   
ElseIf lParam == 5 
	If dbSeek ("TM9_OEINSS")
		If ALLTRIM(SX3->X3_VISUAL) <> "V" 
			lRet := .T.
		Endif
	Endif   
ElseIf lParam == 6	      
	If dbSeek ("TM9_OERESU")
		If ALLTRIM(SX3->X3_VISUAL) <> "V" 
			lRet := .T.
		Endif
	Endif   
EndIf
	
Return lRet 
//---------------------------------------------------------------------
/*/{Protheus.doc} MDT120HIMP
Verifica os registros a serem impressos
Uso Genérico

@return

@sample
MDT120HIMP()

@author Jackson Machado
@since 21/08/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MDT120HIMP(aRecnos)
	Local nInd
	Local cFilExa := "", cNumFic := "", cDtProg := "", cHrProg := "", cExame := "", cUsuLog := ""
	Local cAliExa := ""
	Local aArea   := GetArea()
	Local aRecCon := {}
	
	aRecnos := {{"TM5",{TM5->(RECNO())}}}
	
	dbSelectArea("TM4")
	dbSetOrder(1)
	If dbSeek(xFilial("TM4")+TM5->TM5_EXAME) .AND. TM4->TM4_INDRES $ "2/3/4"
		If TM4->TM4_INDRES = "2"//"IBMP" -- TN4
	   		nInd    := 3
	   		cAliExa := "TN4"
	   		cFilExa	:= "TN4_FILIAL"
	   		cNumFic := "TN4_NUMFIC"
	   		cDtProg := "TN4_DTPROG"
	   		cHrProg := "TN4_HRPROG"
	   		cExame  := "TN4_EXAME"
	   		cUsuLog := "TN4_USERGI"
		ElseIf TM4->TM4_INDRES = "3"//"Itens do Exame" -- TM6
       		nInd    := 2
       		cAliExa := "TM6"
       		cFilExa	:= "TM6_FILIAL"
	   		cNumFic := "TM6_NUMFIC"
	   		cDtProg := "TM6_DTPROG"
	   		cHrProg := "TM6_HRPROG"
	   		cExame  := "TM6_EXAME"
	   		cUsuLog := "TM6_USERGI"
		ElseIf TM4->TM4_INDRES = "4"//"Audiometria" -- TM9
        	nInd    := 3
        	cAliExa := "TM9"
        	cFilExa	:= "TM9_FILIAL"
	   		cNumFic := "TM9_NUMFIC"
	   		cDtProg := "TM9_DTPROG"
	   		cHrProg := "TM9_HRPROG"
	   		cExame  := "TM9_EXAME"
	   		cUsuLog := "TM9_USERGI"
		Endif
		
		dbSelectArea(cAliExa)
		dbSetOrder(nInd)
		If dbSeek(xFilial(cAliExa)+TM5->TM5_NUMFIC+DTOS(TM5->TM5_DTPROG)+TM5->TM5_HRPROG+TM5->TM5_EXAME)
			While (cAliExa)->( !Eof() ) .AND. ;
				xFilial(cAliExa) == &(cAliExa+"->"+cFilExa)  		.AND.;
				&(cAliExa+"->"+cNumFic) == TM5->TM5_NUMFIC			.AND.;
				&(cAliExa+"->"+cDtProg) == TM5->TM5_DTPROG   	    .AND.;
				&(cAliExa+"->"+cHrProg) == TM5->TM5_HRPROG			.AND.;
				&(cAliExa+"->"+cExame)  == TM5->TM5_EXAME
				
				aAdd(aRecCon,(cAliExa)->(Recno()))
				If (nPos := aScan(aRecnos,{|x| x[1] == cAliExa })) > 0
	   		    	aAdd(aRecnos[nPos][2],(cAliExa)->(Recno()))
	   		    Else
	   		    	aAdd(aRecnos,{cAliExa,{(cAliExa)->(Recno())}})
	   		    EndIf
				(cAliExa)->(dbSkip())
			End
		EndIf	
		MDTBUSCADEL(@aRecnos,cAliExa,;
 			{xFilial(cAliExa),TM5->TM5_NUMFIC,DTOS(TM5->TM5_DTPROG),TM5->TM5_HRPROG,TM5->TM5_EXAME},;
 			{cFilExa,cNumFic,cDtProg,cHrProg,cExame},aRecCon)
	Endif
	
	RestArea(aArea)	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³_R488Imp  ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 04/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o Relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR488                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function _R488Imp()       

Local cArquivo,lImpress,cArqSaida,cType
Local cPathDot := Alltrim(GetMv("MV_DIRACA"))	// Path do arquivo modelo do Word
Local cPathEst := Alltrim(GetMv("MV_DIREST"))	// PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHOZ
Local cRootPath
Local aAreaTM5 := {}
Local lMascVa := .F.  //Denota se o mascaramento foi realizado para a Via Área
Local lMascVo := .F.  //Denota se o mascaramento foi realizado para a Via Óssea
Local lPrimeiro := .T.
Local nX
Local cDESRES := ""
Local nLinhasMemo 
Local LinhaCorrente 
Local i
Local cBarraRem := "\"
Local cBarraSrv := "\"
Local cWordExt  := ".dot"
Local cArqDot //Nome do arquivo modelo do Word (Tem que ser .DOT)
   
msgalert("aqui")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica versão do Word                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07 == 2 .Or. mv_par07 == 3
	cWordExt := ".dotm"
Endif
cArqDot  := "AUDIOMETRIA-V10R2"+cWordExt // Nome do arquivo modelo do Word (Tem que ser .DOT)

Private lMdtUnix := If( GetRemoteType() == 2 .or. isSRVunix() , .T. , .F. ) //Verifica se servidor ou estacao é Linux

//-----------------------//   
//Preparacao do documento//
//-----------------------//
*******************************************************************************

If GetRemoteType() == 2  //estacao com sistema operacional linux   
	cBarraRem := "/"
Endif
If isSRVunix()  //servidor eh da familia Unix (linux, solaris, free-bsd, hp-ux, etc.)
	cBarraSrv := "/"
Endif

cPathDot += If(Substr(cPathDot,len(cPathDot),1) != cBarraSrv,cBarraSrv,"") + cArqDot
cPathEst += If(Substr(cPathEst,len(cPathEst),1) != cBarraRem,cBarraRem,"")

//Cria diretorio se nao existir
MontaDir(cPathEst)

//Se existir .dot na estacao, apaga!
If File( cPathEst + cArqDot )
	Ferase( cPathEst + cArqDot )
EndIf
If !File(cPathDot)
	//"O arquivo AUDIOMETRIA-V10R2.dot não foi encontrado no servidor."//'Verifique o parâmetro "MV_DIRACA".'//"ATENÇÃO"
	//"O arquivo AUDIOMETRIA-V10R2.dotm não foi encontrado no servidor."
//	MsgStop(If(cWordExt==".dotm",STR0097,STR0089)+chr(10)+STR0063,STR0041)
	Return
EndIf
CpyS2T(cPathDot,cPathEst,.T.) 	// Copia do Server para o Remote, eh necessario
// para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

// Seleciona Arquivo Modelo 
lImpress	:= If(mv_par01 == 1,.t.,.f.)	// Verifica se a saida sera em Tela ou Impressora
cArqSaida	:= Upper(If(Empty(mv_par02),"Documento1",AllTrim(mv_par02)))	// Nome do arquivo de saida	
If cWordExt == ".dotm"
	If !(".DOCX" $ cArqSaida)
		cArqSaida := StrTran( cArqSaida, ".DOC", ".DOCX" )
	Endif
Else
	cArqSaida := StrTran( cArqSaida, ".DOCX", ".DOC" )
Endif

oWord := OLE_CreateLink('TMsOleWord97')// Cria link como Word  
If lImpress
	OLE_SetProperty(oWord,oleWdVisible,  .F.)
	OLE_SetProperty(oWord,oleWdPrintBack,.T.)
Else
	OLE_SetProperty(oWord,oleWdVisible,  .F.)
	OLE_SetProperty(oWord,oleWdPrintBack,.F.)
EndIf	
cType := "AUDIOMETRIA-V10R2| *"+cWordExt

OLE_NewFile(oWord,cPathEst + cArqDot) //Abrindo o arquivo modelo automaticamente

cRootPath := GetPvProfString( GetEnvServer(), "RootPath", "ERROR", GetADV97() )
cRootPath := IF( RIGHT(cRootPath,1) == cBarraSrv,SubStr(cRootPath,1,Len(cRootPath)-1), cRootPath)
*******************************************************************************

PRIVATE aPosDB := {200,207,214,221,228,235,242,249,256,263,270,277,284,291,;
					299,306,313,320,327,334,341,348,355,362,369,376,383,390,397}
//PRIVATE aPosHz := {107,165,194,209,224,239,254,270,370,399,428,457,472,487,502,517}
PRIVATE aPosHz := {107,136,165,194,209,224,239,254,370,399,428,457,472,487,502,517}
PRIVATE aDICBS := {-10,-5,0,5,10,15,20,25,30,35,40,45,50,55,60,65,70,75,;
                   80,85,90,95,100,105,110,115,120,125,130}
PRIVATE nDBInicio := 0
PRIVATE nHZInicio := 0
PRIVATE nposDBfi := 0
PRIVATE nposHZfi := 0

PRIVATE fCCusto := "SRA->RA_CC"
PRIVATE fNome   := "SRA->RA_NOME"
PRIVATE fFuncao := "SRA->RA_CODFUNC"
PRIVATE fRG     := "SRA->RA_RG"
PRIVATE fNasc   := "SRA->RA_NASC"
PRIVATE lTm0 := .f.                    
       
cCondicao := 'cFilTM9+TRB9->TM9_NUMFIC+DTOS(TRB9->TM9_DTPROG)+TRB9->TM9_HRPROG+TRB9->TM9_EXAME+TRB9->TM9_INDVIA'
Dbselectarea("TRB9")

If nAerea > 0
	Dbgoto(RecAerea)
Elseif nOssea > 0
	Dbgoto(RecOssea)
Endif

ProcRegua(nAerea+nOssea)

//-----------------------------------------//
//Percorre as vias de conducao selecionadas//
//-----------------------------------------//
For nX := 1 To (nAerea+nOssea)
	
	dbSelectArea("TM9")
	dbSetOrder(03)  //TM9_FILIAL+TM9_NUMFIC+DTOS(TM9_DTPROG)+TM9_HRPROG+TM9_EXAME+TM9_INDVIA
	dbSeek(cFilTM9+TRB9->TM9_NUMFIC+DTOS(TRB9->TM9_DTPROG)+TRB9->TM9_HRPROG+TRB9->TM9_EXAME+TRB9->TM9_INDVIA)

	If lPrimeiro
	    lPrimeiro := .F.
	    //----------------------------------------------//
	    //Cabeçalho - Outras Informacoes  - Conclusao   //
	    //----------------------------------------------//
	    ****************************************************************************
	    dbSelectArea("TM5")
	    dbSetOrder(08) //TM5_FILIAL+TM5_NUMFIC+DTOS(TM5_DTPROG)+TM5_HRPROG+TM5_EXAME
	    dbSeek(xFilial("TM5")+TM9->TM9_NUMFIC+DTOS(TM9->TM9_DTPROG)+TM9->TM9_HRPROG+TM9->TM9_EXAME)
	    
	    // Verifica se o exame é assistencial, caso seja, não adiciona descricao 
	    // conforme natureza, mas sim, descricao assistencial
	    If TM5->TM5_ORIGEX == "1"
	    	cNatexa := STR0113//"Audiograma Assistencial"
	    Else
		    //-------------------//
		    // Natureza do exame //
		    //-------------------//
		   	cNatexa := "Audiograma Admissional"
		    If TM5->TM5_NATEXA == '2'
		    	cNatexa := "Audiograma Periódico"
		    ElseIf TM5->TM5_NATEXA == '3'
		    	cNatexa := "Audiograma para Mudança de Função"
		    ElseIf TM5->TM5_NATEXA == '4'
		    	cNatexa := "Audiograma para Retorno Trabalho"
		    ElseIf TM5->TM5_NATEXA == '5'
		    	cNatexa := "Audiograma Demissional"
		    EndIf
	    EndIf
	    
		OLE_SetDocumentVar(oWord,"cNatexa" ,cNatexa) 
		//------------------// 
	
	    dbSelectArea("TM0")
	    dbSetOrder(01)
	    dbSeek(xFilial("TM0")+TM9->TM9_NUMFIC)
	       
	    dbSelectArea("SRA")
	    dbSetOrder(01)
	    If dbSeek(xFilial("SRA",TM0->TM0_FILFUN)+TM0->TM0_MAT)
			fCCusto := "SRA->RA_CC"
			fNome   := "SRA->RA_NOME"
			fFuncao := "SRA->RA_CODFUNC"
			fRG     := "SRA->RA_RG"
			fNasc   := 	"SRA->RA_NASC"
	    Else	                      
		    lTm0 := .t.
	       	fNome := "TM0->TM0_NOMFIC"
	       	fRG   := "TM0->TM0_RG"
	       	fNasc := "TM0->TM0_DTNASC"
		    Dbselectarea("TM0")
	    	fCCusto := "TM0->TM0_CC"
	    	fFuncao := "TM0->TM0_CODFUN"
		Endif
	    
		If lSigaMdtps
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+TM0->(TM0_CLIENT+TM0_LOJA))
			OLE_SetDocumentVar(oWord,"cEmpresa",Substr(SA1->A1_NOME,1,35))
		Else
			OLE_SetDocumentVar(oWord,"cEmpresa",Substr(SM0->M0_NOMECOM,1,35))
		Endif
	
		OLE_SetDocumentVar(oWord,"dDtprog",TM9->TM9_DTPROG) //Data do Exame
		OLE_SetDocumentVar(oWord,"dtresu",TM5->TM5_DTRESU) //Data do Resultado
		OLE_SetDocumentVar(oWord,"cMat",If(lTM0,TM0->TM0_CANDID,TM0->TM0_MAT))//Matricula do Funcionario
		OLE_SetDocumentVar(oWord,"cNome",Substr(&fNome,1,40))//Nome do Funcionario
		OLE_SetDocumentVar(oWord,"cRG",&fRG)  //Rg  
	
	    dbSelectArea("SRJ")
	    dbSetOrder(01)
	    dbSeek(xFilial("SRJ",TM0->TM0_FILFUN)+&fFuncao) 
	    OLE_SetDocumentVar(oWord,"cFuncao",Substr(SRJ->RJ_DESC,1,40))//Funcao
		OLE_SetDocumentVar(oWord,"nIdade",R488IDADE(&fNasc))//Data de Nasc.
	
	    dbSelectArea("SI3")
	    dbSetOrder(01)
	    dbSeek(xFilial("SI3",TM0->TM0_FILFUN)+&fCCusto)
	    OLE_SetDocumentVar(oWord,"cCusto",Substr(SI3->I3_DESC,1,40))//Centro de Custo
		OLE_SetDocumentVar(oWord,"nHoras",TM9->TM9_REPOUS)//Repouso Auditivo
	
	    DbSelectArea("TM7")
	    DbSetOrder(1)
	    DbSeek(xFilial("TM7")+TM9->TM9_EQPTO)     
	    OLE_SetDocumentVar(oWord,"cNomeEqpto",Substr(TM7->TM7_NOEQTO,1,35))
		DbSelectArea("TM9")    
    	OLE_SetDocumentVar(oWord,"dAfer",TM9->TM9_DTAFER)//Data Afericao Eq.
	    OLE_SetDocumentVar(oWord,"dCali",TM9->TM9_DTCALI)//Data Calibracao Eq.
		OLE_SetDocumentVar(oWord,"cFabr",Substr(TM7->TM7_NOMFAB,1,35)) //Fabricante	
		
		****************************************************************************
		//------------------------//
		// Outras Informações     //
		//------------------------//  	                                              	
		****************************************************************************		
		//LOGOAUDIOMETRIA
		If TM9->TM9_ODRECF <> 0
			OLE_SetDocumentVar(oWord,"odLoInten",Alltrim(Str(TM9->TM9_ODRECF)) + " dB" ) //Intensidade Orelha Direita
		Else
			OLE_SetDocumentVar(oWord,"odLoInten",STR0096) //"Não Realizado"
		Endif
		If TM9->TM9_OERECF <> 0
			OLE_SetDocumentVar(oWord,"oeLoInten",Alltrim(Str(TM9->TM9_OERECF)) + " dB" ) //Intensidade Orelha Esquerda
		Else
			OLE_SetDocumentVar(oWord,"oeLoInten",STR0096) //"Não Realizado"
		Endif
		If TM9->TM9_ODREMO <> 0
			OLE_SetDocumentVar(oWord,"odLoMono",Alltrim(Str(TM9->TM9_ODREMO)) + " %" ) //Monossilaba Orelha Direita 
		Else
			OLE_SetDocumentVar(oWord,"odLoMono",STR0096) //"Não Realizado"
		Endif
		If TM9->TM9_OEREMO <> 0
			OLE_SetDocumentVar(oWord,"oeLoMono",Alltrim(Str(TM9->TM9_OEREMO)) + " %" ) //Monossilaba Orelha Esquerda 
		Else
			OLE_SetDocumentVar(oWord,"oeLoMono",STR0096) //"Não Realizado"
		Endif
		If TM9->TM9_ODREDI <> 0
			OLE_SetDocumentVar(oWord,"odLoDissi",Alltrim(Str(TM9->TM9_ODREDI)) + " %" ) //Dissilaba Orelha Direita 
		Else
			OLE_SetDocumentVar(oWord,"odLoDissi",STR0096) //"Não Realizado"
		Endif
		If TM9->TM9_OEREDI <> 0
			OLE_SetDocumentVar(oWord,"oeLoDissi",Alltrim(Str(TM9->TM9_OEREDI)) + " %" ) //Dissilaba Orelha Esquerda     
		Else
			OLE_SetDocumentVar(oWord,"oeLoDissi",STR0096) //"Não Realizado"
		Endif

		If TM9->TM9_ODSDT <> 0
			OLE_SetDocumentVar(oWord,"cTM9_ODSDT",Alltrim(Str(TM9->TM9_ODSDT)) + " dB" ) //SDT O.D.
		Else
			OLE_SetDocumentVar(oWord,"cTM9_ODSDT"," ")
		Endif
		If TM9->TM9_OESDT <> 0
			OLE_SetDocumentVar(oWord,"cTM9_OESDT",Alltrim(Str(TM9->TM9_OESDT)) + " dB" ) //SDT O.E.
		Else
			OLE_SetDocumentVar(oWord,"cTM9_OESDT"," ")
		Endif
		If TM9->TM9_ODMSRT <> 0
			OLE_SetDocumentVar(oWord,"cTM9_ODMSRT",Alltrim(Str(TM9->TM9_ODMSRT)) + " dB" ) //Masc. SRT O.D.
		Else
			OLE_SetDocumentVar(oWord,"cTM9_ODMSRT"," ")
		Endif
		If TM9->TM9_OEMSRT <> 0
			OLE_SetDocumentVar(oWord,"cTM9_OEMSRT",Alltrim(Str(TM9->TM9_OEMSRT)) + " dB" ) //Masc. SRT O.E.
		Else
			OLE_SetDocumentVar(oWord,"cTM9_OEMSRT"," ")
		Endif
		If TM9->TM9_ODMIRF <> 0
			OLE_SetDocumentVar(oWord,"cTM9_ODMIRF",Alltrim(Str(TM9->TM9_ODMIRF)) + " dB" ) //Masc. IRF O.D.
		Else
			OLE_SetDocumentVar(oWord,"cTM9_ODMIRF"," ")
		Endif
		If TM9->TM9_OEMIRF <> 0
			OLE_SetDocumentVar(oWord,"cTM9_OEMIRF",Alltrim(Str(TM9->TM9_OEMIRF)) + " dB" ) //Masc. IRF O.E.
		Else
			OLE_SetDocumentVar(oWord,"cTM9_OEMIRF"," ")
		Endif

		OLE_SetDocumentVar(oWord,"VA_ODLMIN"," ")
		OLE_SetDocumentVar(oWord,"VA_OELMIN"," ")
		OLE_SetDocumentVar(oWord,"VO_ODLMIN"," ")
		OLE_SetDocumentVar(oWord,"VO_OELMIN"," ")

		//MEATOSCOPIA
		OLE_SetDocumentVar(oWord,"cODMeat",TM9->TM9_ODMEAT)//Orelha Direita
		OLE_SetDocumentVar(oWord,"cOEMeat",TM9->TM9_OEMEAT)//Orelha Esquerda
		**************************************************************************** 
		//------------//
		// Conclusoes //
		//------------//
		****************************************************************************	
	    nLinhasMemo := MLCOUNT(TM5->TM5_DESRES,80)
	    For LinhaCorrente := 1 to nLinhasMemo
	        If !Empty( (MemoLine(TM5->TM5_DESRES,80,LinhaCorrente)))
				cDESRES += MemoLine(TM5->TM5_DESRES,80,LinhaCorrente)
	        Endif
	    Next LinhaCorrente
		
		OLE_SetDocumentVar(oWord,"cLaudo",If(Empty(cDESRES),TM5->TM5_OBSERV,TM5->TM5_DESRES)) //Laudo Conclusivo    
		
		//RESPONSAVEL / EXECUTANTE
		DbSelectArea("TMK")
	    DbSetOrder(1)
	    DbSeek(xFilial("TMK")+TM9->TM9_USURES)             
	    _Crm := If(Empty(TMK->TMK_ENTCLA),"CRM - ",Alltrim(TMK->TMK_ENTCLA)+" - ")
		OLE_SetDocumentVar(oWord,"cCrm",_Crm+Alltrim(TMK->TMK_NUMENT)+space(2))      //CRM do Medico
		OLE_SetDocumentVar(oWord,"cMedico",TMK->TMK_NOMUSU)//Nome do Medico Responsavel
		****************************************************************************
	Endif
	
	//---------//
	//Via Aerea//
	//---------//
	If TM9->TM9_INDVIA == "1"
		If !Empty(TM9->TM9_ODLMIN) .Or. !Empty(TM9->TM9_ODLMAX)
			cTxt := Alltrim(TM9->TM9_ODLMIN) + " / " + Alltrim(TM9->TM9_ODLMAX)
			OLE_SetDocumentVar(oWord,"VA_ODLMIN", cTxt + " dB" ) //Masc. limites O.D.
		Else
			OLE_SetDocumentVar(oWord,"VA_ODLMIN"," ")
		Endif
		If !Empty(TM9->TM9_OELMIN) .Or. !Empty(TM9->TM9_OELMAX)
			cTxt := Alltrim(TM9->TM9_OELMIN) + " / " + Alltrim(TM9->TM9_OELMAX)
			OLE_SetDocumentVar(oWord,"VA_OELMIN", cTxt + " dB" ) //Masc. limites O.E.
		Else
			OLE_SetDocumentVar(oWord,"VA_OELMIN"," ")
		Endif

	    //-----------------------------//
	    //Tabelas de Limiar - Via Aerea//
	    //-----------------------------//
	    //OD
	   	TAB488("ODA025",TM9->TM9_OD025K)
	   	TAB488("ODA050",TM9->TM9_OD05KH)
	   	TAB488("ODA1",TM9->TM9_OD1KHZ)
	   	TAB488("ODA2",TM9->TM9_OD2KHZ)
	   	TAB488("ODA3",TM9->TM9_OD3KHZ)
	   	TAB488("ODA4",TM9->TM9_OD4KHZ)
	   	TAB488("ODA6",TM9->TM9_OD6KHZ)
		TAB488("ODA8",TM9->TM9_OD8KHZ)
		//OE
	   	TAB488("OEA025",TM9->TM9_OE025K)
	   	TAB488("OEA050",TM9->TM9_OE05KH)
	   	TAB488("OEA1",TM9->TM9_OE1KHZ)
	   	TAB488("OEA2",TM9->TM9_OE2KHZ)
	   	TAB488("OEA3",TM9->TM9_OE3KHZ)
	   	TAB488("OEA4",TM9->TM9_OE4KHZ)
	   	TAB488("OEA6",TM9->TM9_OE6KHZ)
		TAB488("OEA8",TM9->TM9_OE8KHZ)
		
		//-----------------------------------//
		//Resultados e Medias da Via Aérea   //
		//-----------------------------------//
		Exame1() 			
						
		lMascVa := MascReal()  //Se realizou o Mascaramento
			
		If lMascVa
		    
			If mv_par04 == 2   //Imprime resultado Normal apenas se requisitado
				//-----------------//
				//Grafico do Limiar//
				//-----------------//
				Grafico1()
			Endif
		    
		    //-----------------------//
		    //Tabelas do Mascaramento//
		    //-----------------------//		    
		    //OD
		   	TAB488("ODA025ma",TM9->TM9_ODMA25,TM9->TM9_OD025K)
		   	TAB488("ODA050ma",TM9->TM9_ODMA50,TM9->TM9_OD05KH)
		   	TAB488("ODA1ma",TM9->TM9_ODMA10,TM9->TM9_OD1KHZ)
		   	TAB488("ODA2ma",TM9->TM9_ODMA20,TM9->TM9_OD2KHZ)
		   	TAB488("ODA3ma",TM9->TM9_ODMA30,TM9->TM9_OD3KHZ)
		   	TAB488("ODA4ma",TM9->TM9_ODMA40,TM9->TM9_OD4KHZ)
		   	TAB488("ODA6ma",TM9->TM9_ODMA60,TM9->TM9_OD6KHZ)
			TAB488("ODA8ma",TM9->TM9_ODMA80,,TM9->TM9_OD8KHZ)
			//OE
		   	TAB488("OEA025ma",TM9->TM9_OEMA25,TM9->TM9_OE025K)
		   	TAB488("OEA050ma",TM9->TM9_OEMA50,TM9->TM9_OE05KH)
		   	TAB488("OEA1ma",TM9->TM9_OEMA10,TM9->TM9_OE1KHZ)
		   	TAB488("OEA2ma",TM9->TM9_OEMA20,TM9->TM9_OE2KHZ)
		   	TAB488("OEA3ma",TM9->TM9_OEMA30,TM9->TM9_OE3KHZ)
		   	TAB488("OEA4ma",TM9->TM9_OEMA40,TM9->TM9_OE4KHZ)
		   	TAB488("OEA6ma",TM9->TM9_OEMA60,TM9->TM9_OE6KHZ)
			TAB488("OEA8ma",TM9->TM9_OEMA80,TM9->TM9_OE8KHZ)			
			//-----------------------//
			//Grafico do Mascaramento//
			//-----------------------//
			Grafico2()
	    Else
		    
			If nOssea > 0
				dbSelectArea("TRB9")
				Dbgoto(RecOssea)
								
				dbSelectArea("TM9")
				dbSeek(cFilTM9+TRB9->TM9_NUMFIC+DTOS(TRB9->TM9_DTPROG)+TRB9->TM9_HRPROG+TRB9->TM9_EXAME+TRB9->TM9_INDVIA)
				lMascVo := MascReal()  //Se realizou o Mascaramento
				
				dbSelectArea("TRB9")
				Dbgoto(RecAerea)
				          
				dbSelectArea("TM9")
				dbSeek(cFilTM9+TRB9->TM9_NUMFIC+DTOS(TRB9->TM9_DTPROG)+TRB9->TM9_HRPROG+TRB9->TM9_EXAME+TRB9->TM9_INDVIA)
			Endif			
			
			If lMascVo
				If mv_par04 == 2   //Imprime resultado Normal apenas se requisitado
					//-----------------//
					//Grafico do Limiar//
					//-----------------//
					Grafico1()
				Endif
			Else
				//-----------------//
				//Grafico do Limiar//
				//-----------------//
				Grafico1()			
			Endif		
		    
		    //-----------------------//
		    //Tabelas do Mascaramento//
		    //-----------------------//		    
		    //OD
		   	TAB488("ODA025ma",-1)
		   	TAB488("ODA050ma",-1)
		   	TAB488("ODA1ma",-1)
		   	TAB488("ODA2ma",-1)
		   	TAB488("ODA3ma",-1)
		   	TAB488("ODA4ma",-1)
		   	TAB488("ODA6ma",-1)
			TAB488("ODA8ma",-1)
			//OE
		   	TAB488("OEA025ma",-1)
		   	TAB488("OEA050ma",-1)
		   	TAB488("OEA1ma",-1)
		   	TAB488("OEA2ma",-1)
		   	TAB488("OEA3ma",-1)
		   	TAB488("OEA4ma",-1)
		   	TAB488("OEA6ma",-1)
			TAB488("OEA8ma",-1)
		Endif
	//---------//
	//Via Ossea//
	//---------//
	Else 

		If !Empty(TM9->TM9_ODLMIN) .Or. !Empty(TM9->TM9_ODLMAX)
			cTxt := Alltrim(TM9->TM9_ODLMIN) + " / " + Alltrim(TM9->TM9_ODLMAX)
			OLE_SetDocumentVar(oWord,"VO_ODLMIN", cTxt + " dB" ) //Masc. limites O.D.
		Else
			OLE_SetDocumentVar(oWord,"VO_ODLMIN"," ")
		Endif
		If !Empty(TM9->TM9_OELMIN) .Or. !Empty(TM9->TM9_OELMAX)
			cTxt := Alltrim(TM9->TM9_OELMIN) + " / " + Alltrim(TM9->TM9_OELMAX)
			OLE_SetDocumentVar(oWord,"VO_OELMIN", cTxt + " dB" ) //Masc. limites O.E.
		Else
			OLE_SetDocumentVar(oWord,"VO_OELMIN"," ")
		Endif

	    //-----------------------------//
	    //Tabelas de Limiar - Via Ossea//
	    //-----------------------------//	    
	    //OD
	   	TAB488("ODO050",TM9->TM9_OD05KH)
	   	TAB488("ODO1",TM9->TM9_OD1KHZ)
	   	TAB488("ODO2",TM9->TM9_OD2KHZ)
	   	TAB488("ODO3",TM9->TM9_OD3KHZ)
	   	TAB488("ODO4",TM9->TM9_OD4KHZ)
		//OE
	   	TAB488("OEO050",TM9->TM9_OE05KH)
	   	TAB488("OEO1",TM9->TM9_OE1KHZ)
	   	TAB488("OEO2",TM9->TM9_OE2KHZ)
	   	TAB488("OEO3",TM9->TM9_OE3KHZ)
	   	TAB488("OEO4",TM9->TM9_OE4KHZ)
	   			
		lMascVo := MascReal()  //Se realizou o Mascaramento
		If lMascVo
		    
   			If mv_par04 == 2   //Imprime resultado Normal apenas se requisitado
				//-----------------//
				//Grafico do Limiar//
				//-----------------//
				Grafico1()   			
   			Endif
   			
		    //-----------------------//
		    //Tabelas do Mascaramento//
		    //-----------------------//		    
		    //OD
		   	TAB488("ODO050ma",TM9->TM9_ODMA50,TM9->TM9_OD05KH)
		   	TAB488("ODO1ma",TM9->TM9_ODMA10,TM9->TM9_OD1KHZ)
		   	TAB488("ODO2ma",TM9->TM9_ODMA20,TM9->TM9_OD2KHZ)
		   	TAB488("ODO3ma",TM9->TM9_ODMA30,TM9->TM9_OD3KHZ)
		   	TAB488("ODO4ma",TM9->TM9_ODMA40,TM9->TM9_OD4KHZ)
			//OE
		   	TAB488("OEO050ma",TM9->TM9_OEMA50,TM9->TM9_OE05KH)
		   	TAB488("OEO1ma",TM9->TM9_OEMA10,TM9->TM9_OE1KHZ)
		   	TAB488("OEO2ma",TM9->TM9_OEMA20,TM9->TM9_OE2KHZ)
		   	TAB488("OEO3ma",TM9->TM9_OEMA30,TM9->TM9_OE3KHZ)
		   	TAB488("OEO4ma",TM9->TM9_OEMA40,TM9->TM9_OE4KHZ)
			//-----------------------//
			//Grafico do Mascaramento//
			//-----------------------//
			Grafico2()
		Else
			
			If lMascVa
	   			If mv_par04 == 2   //Imprime resultado Normal apenas se requisitado
					//-----------------//
					//Grafico do Limiar//
					//-----------------//
					Grafico1()   			
	   			Endif				
			Else
				//-----------------//
				//Grafico do Limiar//
				//-----------------//
				Grafico1()
			Endif
			
		    //-----------------------//
		    //Tabelas do Mascaramento//
		    //-----------------------//		    
		    //OD
		   	TAB488("ODO050ma",-1)
		   	TAB488("ODO1ma",-1)
		   	TAB488("ODO2ma",-1)
		   	TAB488("ODO3ma",-1)
		   	TAB488("ODO4ma",-1)
			//OE
		   	TAB488("OEO050ma",-1)
		   	TAB488("OEO1ma",-1)
		   	TAB488("OEO2ma",-1)
		   	TAB488("OEO3ma",-1)
		   	TAB488("OEO4ma",-1)
		Endif
	Endif 
		
	IncProc()
	If nOssea > 0
		dbSelectArea("TRB9")
		Dbgoto(RecOssea)
	Endif
Next nX

If nAerea == 0
    //-----------------------------//
    //Tabelas de Limiar - Via Aerea//
    //-----------------------------//
    //OD
   	TAB488("ODA025",-1)
   	TAB488("ODA050",-1)
   	TAB488("ODA1",-1)
   	TAB488("ODA2",-1)
   	TAB488("ODA3",-1)
   	TAB488("ODA4",-1)
   	TAB488("ODA6",-1)
	TAB488("ODA8",-1)
	//OE
   	TAB488("OEA025",-1)
   	TAB488("OEA050",-1)
   	TAB488("OEA1",-1)
   	TAB488("OEA2",-1)
   	TAB488("OEA3",-1)
   	TAB488("OEA4",-1)
   	TAB488("OEA6",-1)
	TAB488("OEA8",-1)
		
	//--------------------------------------------//
	//Resultados e Medias da Via Aérea (em branco)//
	//--------------------------------------------//
	Exame2()
	
    //-----------------------//
    //Tabelas do Mascaramento//
    //-----------------------//		    
    //OD
   	TAB488("ODA025ma",-1)
   	TAB488("ODA050ma",-1)
   	TAB488("ODA1ma",-1)
   	TAB488("ODA2ma",-1)
   	TAB488("ODA3ma",-1)
   	TAB488("ODA4ma",-1)
   	TAB488("ODA6ma",-1)
	TAB488("ODA8ma",-1)
	//OE
   	TAB488("OEA025ma",-1)
   	TAB488("OEA050ma",-1)
   	TAB488("OEA1ma",-1)
   	TAB488("OEA2ma",-1)
   	TAB488("OEA3ma",-1)
   	TAB488("OEA4ma",-1)
   	TAB488("OEA6ma",-1)
	TAB488("OEA8ma",-1)
Endif

If nOssea == 0
    //-----------------------------//
    //Tabelas de Limiar - Via Ossea//
    //-----------------------------//	    
    //OD
   	TAB488("ODO050",-1)
   	TAB488("ODO1",-1)
   	TAB488("ODO2",-1)
   	TAB488("ODO3",-1)
   	TAB488("ODO4",-1)
	//OE
   	TAB488("OEO050",-1)
   	TAB488("OEO1",-1)
   	TAB488("OEO2",-1)
   	TAB488("OEO3",-1)
   	TAB488("OEO4",-1)
   	
    //-----------------------//
    //Tabelas do Mascaramento//
    //-----------------------//		    
    //OD
   	TAB488("ODO050ma",-1)
   	TAB488("ODO1ma",-1)
   	TAB488("ODO2ma",-1)
   	TAB488("ODO3ma",-1)
   	TAB488("ODO4ma",-1)
	//OE
   	TAB488("OEO050ma",-1)
   	TAB488("OEO1ma",-1)
   	TAB488("OEO2ma",-1)
   	TAB488("OEO3ma",-1)
   	TAB488("OEO4ma",-1)	   		
Endif    
      	  	   			
//------------------//
//Atualiza documento//
//------------------//
OLE_ExecuteMacro(oWord,"Atualiza")
If Mv_par05 == 2 //Se nao imprime medias
	OLE_ExecuteMacro(oWord,"Deleta_tab9")
Endif
If Mv_par06 == 2 //Se nao imprime parecer
	OLE_ExecuteMacro(oWord,"Deleta_tab8")
Endif
If Mv_par08 == 2 //Se nao imprime legendas
	OLE_ExecuteMacro(oWord,"Deleta_tabs")
Endif

IF lImpress
	For i := 1 to MV_PAR03  //No. Copias
		OLE_SetProperty( oWord, '208', .F. ) 
		OLE_PrintFile( oWord, "ALL",,, 1 ) 
	Next i 
Else                                 
	OLE_SetProperty(oWord,oleWdVisible,.t.)
	OLE_ExecuteMacro(oWord,"Maximiza_Tela")   
	If !lMdtUnix //Se for windows
		If DIRR488(cRootPath+cBarraSrv+"RELATO"+cBarraSrv)
			OLE_SaveAsFile(oWord,cRootPath+cBarraSrv+"RELATO"+cBarraSrv+cArqSaida,,,.f.,oleWdFormatDocument)
		Else
			OLE_SaveAsFile(oWord,cPathEst+cArqSaida,,,.f.,oleWdFormatDocument)
		Endif
	Endif
	OLE_ExecuteMacro(oWord,"Atualiza")
	OLE_ExecuteMacro(oWord,"Posiciona_Cursor")		    	
	MsgInfo("Alterne para o programa do Ms-Word para visualizar o documento ou clique no botao para fechar.")
EndIF 
OLE_CloseLink(oWord) 
		
Return NIL
