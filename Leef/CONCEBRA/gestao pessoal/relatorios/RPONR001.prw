#INCLUDE "PROTHEUS.CH"
#INCLUDE "PONR040.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PONCALEN.CH"
#INCLUDE "topconn.ch"
#include "tbiconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±=FunáÑo    = RPONR001 = Autor = Diego Bueno           = Data = 25.05.18 =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±=DescriáÖo = Relatorio de Funcionarios Sem Marcacoes                    =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Sintaxe   = PONR001(void)                                              =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Parametros=                                                            =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±= Uso      = Generico                                                   =±±
±±vƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=         ATUALIZACOES SOFRIDAS DESDE A CONSTRUÄAO INICIAL.             =±±
±±vƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Programador = Data   = BOPS =  Motivo da Alteracao                     =±±
±±vƒƒƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=            =--------=------=por baseado em PONR040.           	      =±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
*/

#DEFINE FILIAL     	1
#DEFINE MATRICULA  	2
#DEFINE NOME		3
#DEFINE CODFUNCAO	4
#DEFINE DESCFUNCAO	5
#DEFINE CODCCUSTO	6
#DEFINE DESCCCUSTO	7
#DEFINE CODDEPTO	8
#DEFINE DESCDEPTO	9
#DEFINE CODTURNO	10
#DEFINE DESCTURNO	11
#DEFINE DATAAPON 	12
#DEFINE 1ENT 		13
#DEFINE 1SAI 		14
#DEFINE 2ENT 		15
#DEFINE 2SAI  		16
#DEFINE 3ENT 		17
#DEFINE 3SAI 		18
#DEFINE QUANT_HE	19
#DEFINE DATA_DET 1
#DEFINE 1ENT_DET 2   
#DEFINE 1SAI_DET 3
#DEFINE 2ENT_DET 4		
#DEFINE 2SAI_DET 5
#DEFINE 3ENT_DET 6
#DEFINE 3SAI_DET 7
#DEFINE HORASDIA 8

User Function RPONR001()
///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Define Variaveis Locais (Basicas)                            =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local cDesc1  := 'Funcionarios sem Marcacoes no Periodo'
Local cDesc2  := 'Sera impresso de acordo com os parametros solicitados pelo'
Local cDesc3  := 'usuario.'
Local cString := 'SRA' //-- Alias do arquivo principal (Base)

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Define Variaveis PRIVATE(Basicas)                            =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private dDataIni
Private dDataFim
Private aReturn    := { STR0008 , 1, STR0009 , 2, 2, 1, '',1 } // 'Zebrado'###'AdministraáÑo'
Private nomeprog   := 'RPONR001'
Private aLinha     := {}
Private nLastKey   := 0
Private cPerg      := 'RPNR001'
Private aTabPadrao := {}
///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Variaveis Utilizadas na funcao IMPR                          =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private Titulo   := OemToAnsi('Funcionarios sem Marcacoes no Periodo' ) // 'Divergencias nas Marcacoes'
Private cCabec   := ''
Private AT_PRG   := 'PONR001'
Private LI       := 0
Private nTamanho := 'M'
Private CcDe
Private CcAte

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Define Variaveis Private(Programa)                           =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private cEOL     := chr(13)+chr(10)

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Verifica as perguntas selecionadas                           =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

If !Pergunte('RPNR001',.T.)
	Return(.F.)
Endif

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Variaveis utilizadas para parametros                         =
//= MV_PAR01        //  Filial  De                               =
//= MV_PAR02        //  Filial  Ate                              =
//= MV_PAR03        //  Centro de Custo De                       =
//= MV_PAR04        //  Centro de Custo Ate                      =
//= MV_PAR05        //  Turno De                                 =
//= MV_PAR06        //  Turno Ate                                =
//= MV_PAR07        //  Matricula De                             =
//= MV_PAR08        //  Matricula Ate                            =
//= MV_PAR09        //  Nome De                                  =
//= MV_PAR10        //  Nome Ate                                 =
//= MV_PAR11        //  Situacao                                 =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

private cFilDe   := MV_PAR01
private cFilAte  := MV_PAR02
private CcDe     := MV_PAR03
private CcAte    := MV_PAR04
private TurDe    := MV_PAR05
private TurAte   := MV_PAR06
private MatDe    := MV_PAR07
private MatAte   := MV_PAR08
private NomDe    := MV_PAR09
private NomAte   := MV_PAR10
private cSit     := MV_PAR11
private dDataIni := MV_PAR12
private dDataFim := MV_PAR13

If	nLastKey == 27
	Return( NIL )
Endif

///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//= Define o periodo de ApuraáÑo, de acordo com MV_PAPONTA =
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dPerIni := dDataIni //CTOD('  /  /  ')
dPerFim := dDataFim //CTOD('  /  /  ')
//If !PerAponta(@dPerIni,@dPerFim)
//	Return( NIL )
//Endif

//-- Limita as datas iniciais e finais entre dPerIni e dPerFim
//dDataIni := //If(dDataIni<dPerIni,dPerIni,dDataIni)
//dDataFim := //If(dDataFim>dPerFim,dPerFim,dDataFim)

cCabec := 'Funcionarios sem Marcacoes no Periodo'

Titulo := OemToAnsi(cCabec)
RptStatus({|lEnd| PO040Imp(@lEnd,cString)},Titulo)

Return( NIL )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±=FunáÑo    = PO040Imp = Autor = R.H. - J. Ricardo     = Data = 10.04.96 =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±=DescriáÑo = Divergencia nas Marcacîes                                  =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Sintaxe e = PO040Imp(lEnd,wnRel,cString)                               =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Parametros= lEnd        - Aá?o do Codelock                             =±±
±±=          = wnRel       - T°tulo do relat¢rio                          =±±
±±=          = cString     - Mensagem                                     =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±= Uso      = GenÇrico                                                   =±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????*/
Static Function PO040Imp(lEnd,cString)

//-- Variaveis Locais
* Caracter
Local cKey       := ''
Local cDet       := ''
Local cFil       := ''
Local cTno       := ''
Local cSeqAnt    := '  '
Local cOrdem     := ''
Local cTraba     := ''
Local cAcessaSRA := &("{ || " + ChkRH("PONR040","SRA","2") + "}")
* Data
Local dDataOk    := CtoD('  /  /  ')
Local dData      := CtoD('  /  /  ')
Local dData1     := CtoD('  /  /  ')
Local dData2     := CtoD('  /  /  ')
Local dData3     := CtoD('  /  /  ')
Local dData4     := CtoD('  /  /  ')
Local dDataDiaAnterior :=  CtoD('  /  /  ')
* Array
Local aTabCalend := {}
Local aNewMarc	 := {}
Local aMarcacoes := {}
Local aDet       := { StoD('')/*data*/ ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, /*qtde. horas extras*/ 0}
Local aMotivo    := {}
Local aTurnos    := {}
Local aHENA      := {}
Local aTipoFalta := {}
Local aIntervalo := {}
Local aSiglaMarc := {}
Local aDadosPlan := {}
Local aAreaAtual := {}

* L¢gico
Local lCabec     := .F.
Local lCabecCC   := .F.
Local lIntMaior	 := .F.
Local lIntMenor  := .F.
* N£mÇrico
Local nX         := 0
Local nY         := 0
Local nZ         := 0
Local nQuant     := 0
Local nHrReal	 := 0
Local nIntProg   := 0
Local nIntReal   := 0
Local nPos1E     := 0
Local nW         := 0
Local nLenMarc	 := 0
Local nLenCalend := 0
Local nPosOrdem	 := 0
Local nTolIntMenor := 0
Local nTolIntMaior := 0
Local nTotHE     := 0
Local nHoras     := 0
Local nHorasNot  := 0
Local nHrSaidaDiaAnterior := 0

Private cFilAnte   := ''
Private cTnoAnt    := ''
Private cCcAnt     := ''
Private cSeq       := ''
Private cTurno 	   := ''

TabMarc('SPJ',@aSiglaMarc)

dbSelectArea('SRA')
dbGoTop()
SRA->(dbSetOrder(1))
SRA->(dbSeek(cFilDe + MatDe,.T.))
cInicio := 'SRA->RA_FILIAL + SRA->RA_MAT'
cFim    := cFilAte + MatAte

/* Diego - 21/08/2015 - tratado para exibir todos os tipos de horas extras */
aHENA := {}
aAreaAtual := GetArea()
cKey  := xFilial("SP4")
DbSelectArea("SP4")
SP4->(DbSetOrder(1))
SP4->(DbGoTop())
If SP4->(DbSeek(cKey))
	While !SP4->(Eof()) .And. SP4->P4_FILIAL  == cKey
		aAdd(aHENA, SP4->P4_CODNAUT) // Nao autorizada
		aAdd(aHENA, SP4->P4_CODAUT) // Autorizada
		SP4->(dbSkip())
	EndDo
EndIf

SetRegua(SRA->(RecCount()))

While SRA->(!Eof()) .And. &cInicio <= cFim
	IncRegua()
	
	//-- Cancela, caso pressionado ALT+A
	If lEnd
		Exit
	EndIF
	
	///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//= Consiste controle de acessos e filiais validas               =
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If SRA->( !(RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA) )
		SRA->(DbSkip())
		Loop
	EndIf


	IF SRA->RA_ADMISSA > dDataFim
		SRA->(DbSkip())
		Loop
	EndIf
	
	///ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//= Consiste Parametrizacao do Intervalo de Impressao            =
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If (SRA->RA_DEMISSA < dPerIni .And. !Empty(SRA->RA_DEMISSA)) .Or. ;
		(SRA->RA_TNOTRAB < TurDe) .Or. (SRA->RA_TNOTRAB > TurAte) .Or. ;
		(SRA->RA_NOME < NomDe) .Or. (SRA->RA_NOME > NomAte) .Or. ;
		(SRA->RA_MAT < MatDe) .Or. (SRA->RA_MAT > MatAte) .Or. ;
		(SRA->RA_CC < CcDe) .Or. (SRA->RA_CC > CCAte)
		
		SRA->(DbSkip())
		Loop
	Endif
	
	//-- Processa a Quebra de Filial
	If SRA->RA_FILIAL != cFilAnte
		//--Somente "Zera" as veriaveis se jah houve impressao anterior
		//-- Pois existe tratamento posterior em que eh verificado se algumas dessas
		//-- variaveis estao em branco para nao pular pagina se ainda nao foi nada impresso
		If !Empty(cTnoAnt)
			cTnoAnt := Replicate("?", GetSx3Cache("RA_TNOTRAB", "X3_TAMANHO"))
			cSeqAnt := Replicate("?", GetSx3Cache("RA_SEQTURN", "X3_TAMANHO"))
			cCcAnt  := Replicate("!", GetSx3Cache("RA_CC", "X3_TAMANHO"))
		Endif
	Endif
	
	//-- Processa a Quebra de Turno
	If cTnoAnt+cSeqAnt # SRA->RA_TNOTRAB+SRA->RA_SEQTURN
		If !Empty(cTnoAnt)
			cTnoAnt := Replicate("?", GetSx3Cache("RA_TNOTRAB", "X3_TAMANHO"))
		Endif
		
		cSeqAnt    := SRA->RA_SEQTURN
	Endif
	
	aMarcacoes := {}
	aTabCalend := {}
	aTurnos    := {}
	
	cTurno 	   := SRA->RA_TNOTRAB 	
	cSeq       := SRA->RA_SEQTURN
	
	IF SPF->( dbSeek( SRA->( RA_FILIAL + RA_MAT ) + Dtos( dPerIni) ) ) .and. !Empty(SPF->PF_SEQUEPA)
		cTurno	:= SPF->PF_TURNOPA
		cSeq	:= SPF->PF_SEQUEPA
	Else
		/*
		/ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		= Tenta Achar a Sequencia Inicial utilizando RetSeq()=
		¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
		IF !RetSeq(cSeq,@cTurno,dPerIni,dPerFim,dDataBase,aTabPadrao,@cSeq) .or. Empty( cSeq )
			/*
			/ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			=Tenta Achar a Sequencia Inicial utilizando fQualSeq()		  =
			¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
			cSeq := fQualSeq( NIL , aTabPadrao , dPerIni , @cTurno )
		EndIF
	EndIF
		
	dbug := ''

	// Executa a funcao GetMarcacoes para cada periodo solicitado
	aMarcacoes := ObtemMarcacoes(@aTabCalend,@aTabPadrao,@aTurnos)
	if ( Len(aMarcacoes) > 0 )
		SRA->(dbSkip())
		Loop
	endif

		cDescFuncao	:= ""
		cDescCCusto := ""
		cDescDepto  := ""
		cDescTurno  := ""
		
		DbSelectArea("SRJ")
		SRJ->(DbSetOrder(1))
		if SRJ->(DbSeek(xFilial("SRJ")+SRA->RA_CODFUNC))
			cDescFuncao := AllTrim(SRJ->RJ_DESC)
		endif
		
		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))
		if CTT->(DbSeek(xFilial("CTT")+SRA->RA_CC))
			cDescCCusto := AllTrim(CTT->CTT_DESC01)
		endif
		
		DbSelectArea("SQB")
		SQB->(DbSetOrder(1))
		if SQB->(DbSeek(xFilial("SQB")+SRA->RA_DEPTO))
			cDescDepto := AllTrim(SQB->QB_DESCRIC)
		endif
		
		DbSelectArea("SR6")
		SR6->(DbSetOrder(1))
		if SR6->(DbSeek(xFilial("SR6")+SRA->RA_TNOTRAB))
			cDescTurno := AllTrim(SR6->R6_DESC)
		endif


		aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
		SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno })

		SRA->(dbSkip())
		Loop
	
	//ALTERAÇÃO JERRY RAMOS - 25/05/18
	//RETURN
				
	aNewMarc := {}
	nLenMarc := Len( aMarcacoes )

	for nX := 1 To nLenMarc

		cOrdem := aMarcacoes[ nX , 03 ]
		if cOrdem == "ZZ"
			Loop
		endif

		aAdd( aNewMarc , {} )
		for nY := nX To nLenMarc

			if aMarcacoes[ nY , 03 ] == cOrdem .and. aMarcacoes[ nY , 03 ] != "ZZ"
				aAdd( aNewMarc[Len(aNewMarc)] , aClone( aMarcacoes[ nY ] ) )
				aMarcacoes[ nY , 03 ] := "ZZ"
			else
				Exit
			endif

		next nY

	next nX

/*********
	for nY := 1 To nLenMarc

		aadd(aNewMarc, {})
		aAdd( aNewMarc[ len(aNewMarc) ], aClone( aMarcacoes[nY] ) )
		aMarcacoes[ nY , 03 ] := "ZZ"

	next nY
**********/

	aMarcacoes := aClone( aNewMarc )
	
	aDet := { StoD('')/*data*/ ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, /*qtde. horas extras*/ 0}
	
	nLenMarc := Len(aMarcacoes)
	nLenCalend:=Len(aTabCalend)
	
	For nX := 1 to nLenMarc

		dData  := aMarcacoes[nX, 1, 1]
		cOrdem := aMarcacoes[nX, 1, 3]
		
		//-- Limita as Marcacoes ao Periodo Solicitado
		dDataOk := If( ( nPos1E := aScan(aTabCalend, { |x| x[2] == cOrdem .And. x[4] == '1E' }) ) > 0, aTabCalend[nPos1E,1], dData)
		If Abs(dData - dDataOk) > 2  .OR. ;
			(Abs(dData - dDataOk) <= 2 .And. dDataOk < dDataIni) .Or. ;
			(Abs(dData - dDataOk) <= 2 .And. dDataOk > dDataFim)
			Loop
		EndIf
		
		//--Se Existe Calendario para a Ordem Obtem Numero de Marcacoes Possiveis
		If nPos1E>0
			
			//-- Calcula a Quantidade de Marcacoes possiveis de acordo com o
			//--Calendario do Funcionario
			nTabMarc:=0
			For nPosOrdem:=nPos1E to nLenCalend
				If aTabCalend[nPosOrdem,2] <> cOrdem
					Exit
				Endif
				nTabMarc++
			Next nPosOrdem
		Endif
		
		//-- Procura por Excecoes na Data
		cTraba := ''
		nQuant := 0
		aIntervalo := {}
		If nPos1E > 0
			cTraba := aTabCalend[nPos1E, 6]
			//-- Corre Todas as Marcacoes realizadas de acordo com a Ordem
			For nW := nPos1E to nLenCalend
				If aTabCalend[nW,2] <> cOrdem
					Exit
				Endif
				nQuant ++
				//-- Se segundo a Tabela Padrao Existir Intervalo
				//-- Armazena-o para posterior verificacao
				If aTabCalend[nW,9] > 0
					aAdd(aIntervalo, { aTabCalend[nW,9],aTabCalend[nW,4] })
				Endif
			Next nW
		EndIf
		
		//-- Reinicializa Variaveis
		dDtAfas  := CtoD('  /  /  ')
		dDtRet   := CtoD('  /  /  ')
		cTipAfas := ''
		aMotivo  := {}
		nTotHE   := 0
		
		If nPos1E == 0 .and. .F.
			MsgInfo('** Nao existe Calendario para colaborador '+SRA->RA_MAT+' - '+AllTrim(SRA->RA_NOME) )
		EndIf
		
		If Len(aHENA) > 0
			For nY := 1 to Len(aHENA)
				If SPC->(dbSeek(fFilFunc('SPC')+SRA->RA_MAT+aHENA[nY]+DtoS(dData), .F.))
					nTotHE := SomaHoras(nTotHE ,SPC->PC_QUANTC)
					Exit
				EndIf
			Next nY
		EndIf
		
		aDet := { StoD('')/*data*/ ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, 0 /*qtde. horas extras*/ }
		aDet[1]  := dData
		//aDet[8] := StrZero(nTotHE, 5, 2)
				
		For nZ := 1 to Len(aMarcacoes[nX])
			if nZ+1 > 8
				MsgStop("Marcacao incoerente: "+ SRA->RA_FILIAL+SRA->RA_MAT)
				loop
			endif
			aDet[nZ+1]  := StrZero(aMarcacoes[nX, nZ, 2], 5, 2)
		Next nZ
		     
				// Chamado Qualitor 17633 - alterar de qtd. de horas extras para quantidade de horas reais trabalhadas
		aDet[HORASDIA] := cValtoChar( SomaHoras (     																;
									cValtoChar( SomaHoras ( u_fGetHoras( aDet[1ENT_DET] , aDet[1SAI_DET] ) ,		;
															u_fGetHoras( aDet[2ENT_DET] , aDet[2SAI_DET] ) ) ) , 	;
									u_fGetHoras( aDet[3ENT_DET] , aDet[3SAI_DET] ) ) ) 		

		
		cDescFuncao	:= ""
		cDescCCusto := ""
		cDescDepto  := ""
		cDescTurno  := ""
		
		DbSelectArea("SRJ")
		SRJ->(DbSetOrder(1))
		if SRJ->(DbSeek(xFilial("SRJ")+SRA->RA_CODFUNC))
			cDescFuncao := AllTrim(SRJ->RJ_DESC)
		endif
		
		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))
		if CTT->(DbSeek(xFilial("CTT")+SRA->RA_CC))
			cDescCCusto := AllTrim(CTT->CTT_DESC01)
		endif
		
		DbSelectArea("SQB")
		SQB->(DbSetOrder(1))
		if SQB->(DbSeek(xFilial("SQB")+SRA->RA_DEPTO))
			cDescDepto := AllTrim(SQB->QB_DESCRIC)
		endif
		
		DbSelectArea("SR6")
		SR6->(DbSetOrder(1))
		if SR6->(DbSeek(xFilial("SR6")+SRA->RA_TNOTRAB))
			cDescTurno := AllTrim(SR6->R6_DESC)
		endif
		
		DbSelectArea("SRA")
		aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
		SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno, ;
		 	     aDet[1],  ;
		u_fFormataHoras(StrTran( aDet[2], '.',':' )),  ;
		u_fFormataHoras(StrTran( aDet[3], '.',':' )),  ;
		u_fFormataHoras(StrTran( aDet[4], '.',':' )),  ;
		u_fFormataHoras(StrTran( aDet[5], '.',':' )),  ;
		u_fFormataHoras(StrTran( aDet[6], '.',':' )),  ;
		u_fFormataHoras(StrTran( aDet[7], '.',':' )),  ;
		u_fFormataHoras(StrTran( aDet[8], '.',':' ))   })
		
	Next nX
	
	dbSelectArea( "SRA" )
	SRA->(dbSkip())
	
End

if Len(aDadosPlan) > 0
	PO040Excel(@aDadosPlan)
else
	MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")
endif

Return( NIL )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±/ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±=FunáÑo    = PO040Excel = Autor = Diego Bueno          = Data = 15.07.15=±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±=DescriáÑo = Gera Planilha Excel ref. as marcacoes                      =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Sintaxe e = PO040Excel()                                               =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±=Parametros=                                                            =±±
±±=          =                                                            =±±
±±=          =                                                            =±±
±±vƒƒƒƒƒƒƒƒƒƒ˜ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±= Uso      = RPONR040                                                   =±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
?????????????????????????????????????????????????????????????????????????????*/

Static Function PO040Excel(aDados)

Local oFWMSExcel := FWMSExcel():New()
Local oMsExcel
Local aCells
Local cType
Local cColumn
Local cFile
Local cFileTMP
Local cPicture
Local lTotal
Local nRow
Local nRows
Local nField
Local nFields
Local nAlign
Local nFormat
Local uCell
Local _aHeadXls :={}
Local _aColsXls :={}
Local cWorkSheet := "Espelho do Ponto em "+DtoC(Date())+" as "+Time()
Local cTable     := "Espelho do Ponto"
Local lTotalize  := .F.
Local lPicture   := .F.
Local nI 		 := 0
private cFile

Default aDados   := {}

_aHeadXls := {"Filial","Matricula","Nome","Cod. Funcao","Desc. Funcao","Cod. Centro de Custo","Desc. Centro de Custo","Cod. Departamento","Desc. Departamento", ;
"Turno","Desc. Turno"}

For nI := 1 to Len(aDados)
	aAdd(_aColsXls,{aDados[nI,FILIAL],aDados[nI,MATRICULA],aDados[nI,NOME],aDados[nI,CODFUNCAO],aDados[nI,DESCFUNCAO],aDados[nI,CODCCUSTO],;
	aDados[nI,DESCCCUSTO],aDados[nI,CODDEPTO],aDados[nI,DESCDEPTO],aDados[nI,CODTURNO],aDados[nI,DESCTURNO]})
Next

If Len(_aColsXls) > 0
	
	BEGIN SEQUENCE
	
	oFWMSExcel:AddworkSheet(cWorkSheet)
	oFWMSExcel:AddTable(cWorkSheet,cTable)
	
	nFields := Len( _aHeadXls )
	
	For nField := 1 To nFields
		
		cType   := "C"
		cType := ValType(_aColsXls[1][nField])
		nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
		nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
		cColumn := _aHeadXls[nField]
		lTotal  := .F. // ( lTotalize .and. cType == "N" )
		oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
	Next nField
	
	oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
	oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'
	
	aCells := Array(nFields)
	nRows  := Len( _aColsXls )
	
	For nRow := 1 To nRows
		
		IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+"]")
		
		For nField := 1 To nFields
			uCell := _aColsXls[nRow][nField]
			If Valtype(uCell) == "D" .AND. EMPTY(uCell)
				aCells[nField] := space(8)
			Else
				aCells[nField] := uCell
			Endif
		Next nField
		oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
	Next nRow
	oFWMSExcel:Activate()
	
	cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
	
	While File( cFile )
		cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
	End While
	
	oFWMSExcel:GetXMLFile( cFile )
	oFWMSExcel:DeActivate()
	
	IF .NOT.( File( cFile ) )
		cFile := ""
		BREAK
	EndIF
	
	cFileTMP := (GetTempPath()+cFile)
	
	IF .NOT.( __CopyFile( cFile , cFileTMP ) )
		fErase( cFile )
		cFile := ""
		BREAK
	EndIF
	
	fErase( cFile )
	cFile := cFileTMP
	IF .NOT.( File( cFile ) )
		cFile := ""
		BREAK
	EndIF
	
	IF .NOT.( ApOleClient("MsExcel") )
		MsgInfo("Nao encontrado aplicativo para abrir a planilha extensao .XLS"+cEOL+cEOL+ ;
		"O arquivo gerado foi salvo em "+cFile,"APLICATIVO NAO INSTALADO")
		BREAK
	EndIF
	
	oMsExcel:= MsExcel():New()
	oMsExcel:WorkBooks:Open( cFile )
	oMsExcel:SetVisible( .T. )
	oMsExcel:= oMsExcel:Destroy()
	oFWMSExcel := FreeObj( oFWMSExcel )
	
	END SEQUENCE
else
	MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")
endif

Return( cFile )
               
Static Function ObtemMarcacoes(aTabCalend,aTabPadrao,aTurnos)
Local aArea		    := GetArea()
Local lTemMarcacoes := .F.
Local aMarcAtual    := {}    
Local aTodasMarc    := {}
Local cPonMes	 	:= AllTrim(GetMV("MV_PONMES",,''))
Local dInicioPer  	:= .F.
Local dFimPer	

if Len(cPonMes) == 17                            
	dInicioPer  := StoD(SubStr(cPonMes,1,8))
	dFimPer		:= StoD(SubStr(cPonMes,10,8))
endif

DbSelectArea("SPO") 
SPO->(DbSetOrder(2))
IF SPO->(DbSeek(xFilial("SPO")+DtoS(dDataIni),.T.)) // Se nao encontrar, posiciona no proximo maior

	_debug := ''

	While !SPO->(EOF()) .And. SPO->PO_DATAINI < dDataFim

		//-- Carrega as Marcacoes do Periodo
		aMarcAtual    		:= {}
		lImpAcum		    := ( SPO->PO_DATAINI < dInicioPer )	// Se o Periodo estiver fechado
						

	    /*
		/ÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉ¯
		= Carrega Arrays com as Marca·Óes do Periodo (aMarcacoes), com=
		=o Calendario de Marca·Óes do Periodo (aTabCalend) e com    as=	
		=Trocas de Turno do Funcionario (aTurnos)					  =	
		øÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉü*/
		( aMarcAtual := {} , aTabCalend := {} , aTurnos := {} )
	    /*
		/ÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉ¯
		= Importante: 												  =
		= O periodo fornecido abaixo para recuperar as marcacoes   cor=
		= respondente ao periodo de apontamentoo Calendario de 	 Marca=	
		= ·Óes do Periodo ( aTabCalend ) e com  as Trocas de Turno  do=	
		= Funcionario ( aTurnos ) integral afim de criar o  calendario=	
		= com as ordens correspondentes as gravadas nas marcacoes	  =	
		øÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉü*/

		lTemMarcacoes 		:= u_gwMarcacoes( ;
		    @aMarcAtual		,;	//01 -> Marcacoes dos Funcionarios
			@aTabCalend		,;	//02 -> Calendario de Marcacoes
			@aTabPadrao		,;	//03 -> Tabela Padrao
			@aTurnos		,;	//04 -> Turnos de Trabalho  
			SPO->PO_DATAINI ,;	//05 -> Periodo Inicial
			SPO->PO_DATAFIM ,;	//06 -> Periodo Final
			SRA->RA_FILIAL	,;	//07 -> Filial
			SRA->RA_MAT		,;	//08 -> Matricula 
			cTurno 	  		,;	//09 -> Turno
			cSeq  			,;	//10 -> Sequencia de Turno
			SRA->RA_CC		,;	//11 -> Centro de Custo
			IF(lImpAcum,"SPG","SP8")	,;	//12 -> Alias para Carga das Marcacoes
			NIL    			,;	//13 -> Se carrega Recno em aMarcacoes
			.T.      		,;	//14 -> Se considera Apenas Ordenadas
			.T. 			,;	//15 -> Verifica as Folgas Automaticas
			.F.    			,;	//16 -> Se Grava Evento de Folga Mes Anterior
		  	NIL				,;	//17 -> Se Carrega as Marcacoes Automaticas
		  	NIL				,;	//18 -> Registros de Marcacoes Automaticas que deverao ser Deletados
		  	NIL				,;	//19 -> Bloco para avaliar as Marcacoes Automaticas que deverao ser Desprezadas
		  	.F.				,;	//20 -> Se Considera o Periodo de Apontamento das Marcacoes
		  	NIL				,;	//21 -> Se Efetua o Sincronismo dos Horarios na Criacao do Calendario
		  	.F.				,;  //Se considera data de apontamento
		  	.T.				;	//Se considera data inicial
			)   
			
		if lTemMarcacoes
			For nI := 1 to Len(aMarcAtual)		
				aAdd(aTodasMarc,aMarcAtual[nI] )
			Next		
		endif
	
		SPO->(DbSkip())

	End	

ELSE
		//-- Carrega as Marcacoes do Periodo
		aMarcAtual    		:= {}
		lImpAcum		    := .F.	// Se o Periodo estiver fechado
						

	    /*
		/ÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉ¯
		= Carrega Arrays com as Marca·Óes do Periodo (aMarcacoes), com=
		=o Calendario de Marca·Óes do Periodo (aTabCalend) e com    as=	
		=Trocas de Turno do Funcionario (aTurnos)					  =	
		øÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉü*/
		( aMarcAtual := {} , aTabCalend := {} , aTurnos := {} )
	    /*
		/ÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉ¯
		= Importante: 												  =
		= O periodo fornecido abaixo para recuperar as marcacoes   cor=
		= respondente ao periodo de apontamentoo Calendario de 	 Marca=	
		= ·Óes do Periodo ( aTabCalend ) e com  as Trocas de Turno  do=	
		= Funcionario ( aTurnos ) integral afim de criar o  calendario=	
		= com as ordens correspondentes as gravadas nas marcacoes	  =	
		øÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉÉü*/

		lTemMarcacoes 		:= u_gwMarcacoes( ;
		    @aMarcAtual		,;	//01 -> Marcacoes dos Funcionarios
			@aTabCalend		,;	//02 -> Calendario de Marcacoes
			@aTabPadrao		,;	//03 -> Tabela Padrao
			@aTurnos		,;	//04 -> Turnos de Trabalho  
			dDataIni ,;	//05 -> Periodo Inicial
			dDataFIM ,;	//06 -> Periodo Final
			SRA->RA_FILIAL	,;	//07 -> Filial
			SRA->RA_MAT		,;	//08 -> Matricula 
			cTurno 	  		,;	//09 -> Turno
			cSeq  			,;	//10 -> Sequencia de Turno
			SRA->RA_CC		,;	//11 -> Centro de Custo
			IF(lImpAcum,"SPG","SP8")	,;	//12 -> Alias para Carga das Marcacoes
			NIL    			,;	//13 -> Se carrega Recno em aMarcacoes
			.T.      		,;	//14 -> Se considera Apenas Ordenadas
			.T. 			,;	//15 -> Verifica as Folgas Automaticas
			.F.    			,;	//16 -> Se Grava Evento de Folga Mes Anterior
		  	NIL				,;	//17 -> Se Carrega as Marcacoes Automaticas
		  	NIL				,;	//18 -> Registros de Marcacoes Automaticas que deverao ser Deletados
		  	NIL				,;	//19 -> Bloco para avaliar as Marcacoes Automaticas que deverao ser Desprezadas
		  	.F.				,;	//20 -> Se Considera o Periodo de Apontamento das Marcacoes
		  	NIL				,;	//21 -> Se Efetua o Sincronismo dos Horarios na Criacao do Calendario
		  	.F.				,;  //Se considera data de apontamento
		  	.T.				;	//Se considera data inicial
			)   
			
		if lTemMarcacoes
			For nI := 1 to Len(aMarcAtual)		
				aAdd(aTodasMarc,aMarcAtual[nI] )
			Next		
		endif
ENDIF

RestArea(aArea)
Return ( aTodasMarc )

