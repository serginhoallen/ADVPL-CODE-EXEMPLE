#Include "PROTHEUS.CH"
#INCLUDE "GPER040.CH"
Static lPrimeira	:= .T.
  
/*/{Protheus.doc} Gp040
Folha de Pagamento   
@author Stadtbus
@since 06/03/13
@version 1.0
/*/User Function Gp040()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Define Variaveis Locais (Basicas)                            ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local cDesc1 	:= STR0001		//"Folha de Pagamento"
Local cDesc2 	:= STR0002		//"Ser† impresso de acordo com os parametros solicitados pelo usuario."
Local cDesc3 	:= STR0003		//"Obs. Dever† ser impressa uma Folha/Resumo para cada Tipo de Contrato."
Local cString	:= "SRA"        				// alias do arquivo principal (Base)
Local aOrd      := {STR0004,STR0005,STR0006,STR0007,STR0008}		//"C.Custo do Cadastro"###"Matricula"###"Nome"###"C.Custo do Movto."###"C.Custo + Nome"###"C.Custo + Item + Classe"###"C.Custo do Movimento + Nome"
Local cMesAnoRef

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Define Variaveis Private(Basicas)                            ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private aReturn := { STR0009, 1,STR0010, 2, 2, 1,"",1 }	//"Zebrado"###"AdministraáÑo"
Private nomeprog:= "GPER040"
Private aLinha  := {},nLastKey := 0
Private cPerg   := "GPR040"

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Variaveis Utilizadas na funcao IMPR                          ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private Titulo	:= STR0011		//"IMPRESSéO DA FOLHA DE PAGAMENTO"
Private AT_PRG  := "GPER040"
Private wCabec0 := 1
Private wCabec1 := ""
Private CONTFL  := 1
Private LI      := 0
Private nTamanho:= "M"
Private cCabec
Private nOrdem
Private aInfo   := {}
Private cTipCC, cRefOco, cVerbaLiq
Private dRefMoeda

Private lItemClVl 	:= SuperGetMv( "MV_ITMCLVL", .F., "2" ) == "1"	// Determina se utiliza Item Contabil e Classe de Valores
If lItemClVl
	aAdd( aOrd, STR0072 ) // "C.Custo + Item + Classe"
EndIf

If cPaisLoc == "URU"
	DbSelectArea("SRA")
	IF !( SRA->( FieldPos( "RA_TIPTKAL" ) ) > 0 )  //Verificar se o campo existe, caso n„o exista n„o foi executado o update
		Aviso("Verificar se o campo existe, caso n„o exista n„o foi executado o update e os novos perguntes n„o foram criados.")
		Return
	Endif
Endif

AjustaSx1()

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica as perguntas selecionadas                           ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Pergunte("GPR040",.F.)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Envia controle para a funcao SETPRINT                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
wnrel:="GPER040"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

If nLastKey = 27
	Return
Endif

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica existencia da nova tabela de Dissidio Acumulado (RHH) SE a	Fo-	≥
//≥ lha for de Dissidio. Se NAO existir a tabela sera apresentada a mensagem≥
//≥ informando a necessidade da execucao do update 150 para a criacao e im-	≥
//≥ pede a impressao da Folha de dissidio ate que o update seja executado.	≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If mv_par02 == 5 .and. ! Sx2ChkTable( "RHH" )
	Aviso("Atencao Execute a opÁ„o do compatibilizador referente ‡ criaÁ„o da nova tabela de DissÌdio Acumulado. Para maiores informaÁıes verifique respectivo Boletim TÈcnico")
	Return
Endif

SetDefault( aReturn, cString )

If nLastKey = 27
	Return
Endif

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Variaveis utilizadas para parametros                         ≥
//≥ mv_par01	// Data de Referencia para a impressao      	 ≥
//≥ mv_par02	// Adto / Folha / 1¶ Parc. / 2¶ Parc. / Dissidio ≥
//≥ mv_par03	// Numero da Semana                         	 ≥
//≥ mv_par04	// Filial  De                               	 ≥
//≥ mv_par05	// Filial  Ate                              	 ≥
//≥ mv_par06	// Centro de Custo De                       	 ≥
//≥ mv_par07	// Centro de Custo Ate                      	 ≥
//≥ mv_par08	// Matricula De                             	 ≥
//≥ mv_par09	// Matricula Ate                            	 ≥
//≥ mv_par10	// Nome De                                  	 ≥
//≥ mv_par11	// Nome Ate                                 	 ≥
//≥ mv_par12	// Situacao                                 	 ≥
//≥ mv_par13	// Categoria                                	 ≥
//≥ mv_par14	// Imprime C.C em outra Pagina              	 ≥
//≥ mv_par15	// Folha Sintetica ou Analitica             	 ≥
//≥ mv_par16	// Imprime Total Filial                     	 ≥
//≥ mv_par17	// Imprime Total Empresa                    	 ≥
//≥ mv_par18	// Imprime Niveis C.Custo                   	 ≥
//≥ mv_par19	// Imprime Unico Nivel                      	 ≥
//≥ mv_par20	// Imprime Apenas Totais Filial/Empresa     	 ≥
//≥ mv_par21	// Imprime Codigo ou Descricao C.Custo      	 ≥
//≥ mv_par22	// Imprime Referencia ou Ocorrencias        	 ≥
//≥ mv_par23	// Tp Contrato                              	 ≥
//≥ mv_par24        //  Imprime LÌquido em Dolar - URUGUAI       ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Carregando variaveis mv_par?? para Variaveis do Sistema.     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
nOrdem   := aReturn[8]
dDataRef := mv_par01
dDtaComp := mv_par01
nRelat   := mv_par02
Semana   := mv_par03
cFilDe   := mv_par04
cFilAte  := mv_par05
cCcDe    := mv_par06
cCcAte   := mv_par07
cMatDe   := mv_par08
cMatAte  := mv_par09
cNomDe   := mv_par10
cNomAte  := mv_par11
cSit     := mv_par12
cCat     := mv_par13
lSalta   := If(mv_par14 == 1,.T.,.F.)
cSinAna  := If(mv_par15 == 1,"A","S")
lImpFil  := If(mv_par16 == 1,.T.,.F.)
lImpEmp  := If(mv_par17 == 1,.T.,.F.)
lImpNiv  := If(mv_par18 == 1,.T.,.F.)
lUnicNV  := If(mv_par19 == 1,.T.,.F.)
lImpTot  := If(mv_par20 == 1,.T.,.F.)
cTipCC   := mv_par21
cRefOco  := mv_par22
nTpContr := mv_par23

If cPaisLoc == "URU"
	dRefMoeda := mv_par25
	lImpDolar := If(mv_par24 == 1 .And. !empty(mv_par25),.T.,.F.)
EndIf
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Ponto de Entrada para checar as perguntas de calculo.        |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If ExistBlock("GPCHKPER")
	If !ExecBlock("GPCHKPER",.F.,.F.)
		Return
	EndIf
Endif

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥  Pega descricao da semana                                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
cDesOrdem:=If(nOrdem == 1,STR0012,If(nOrdem==2,STR0013,If(nOrdem==3,STR0014,If(nOrdem==4,STR0015,If(nOrdem==5,STR0016,Iif(nOrdem ==6,"xxxx","yyyy"))))))

If Semana # Space(2) .And. Semana # "99"
	cCabec := fRetPer( Semana,dDataRef )
Else
	cCabec := " / "+Upper(MesExtenso(Month(dDataRef)))+STR0017+STR(YEAR(dDataRef),4) + cDesOrdem	//" DE "
Endif

Titulo := STR0018 + If( nRelat == 1, STR0019 ,;									// "FOLHA "###"DO ADIANTAMENTO "
						 Iif( nRelat == 2, STR0020, If( nRelat == 3, STR0021,;		// "DE PAGAMENTO "###"DA 1a. PARCELA 13o SAL. "
							  Iif( nRelat == 4, "DA 2a. PARCELA 13o SAL.","DE DISSÕDIO" )))) + cCabec	// "DA 2a. PARCELA 13o SAL."###"DE DISSÕDIO"

NewHead    := Nil

cMesAnoRef := StrZero(Month(dDataRef),2) + StrZero(Year(dDataRef),4) 

cRelFil := aReturn[7]

RptStatus({|lEnd| GR040Imp(@lEnd,wnRel,cString,cMesAnoRef,nTpContr,.F.)},Capital(Titulo))

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ GPR040Imp≥ Autor ≥ R.H. - Ze Maria       ≥ Data ≥ 03.03.95 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Folha de Pagamanto                                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe e ≥ GPR040Imp(lEnd,wnRel,cString)                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ lEnd        - Aáao do Codelock                             ≥±±
±±≥          ≥ wnRel       - T°tulo do relat¢rio                          ≥±±
±±≥          ≥ cString     - Mensagem                                     ≥±±
±±≥          ≥ lGeraLanc   - Indica se deve gerar o INSS (SRZ)            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Esta funcao tambem e utilizada a partir da impressao da GPS≥±±
±±≥          ≥ e Contabilizacao(para gerar lancamentos), queira,ao altera-≥±±
±±≥          ≥ la, testar ambas as rotinas.                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GR040Imp(lEnd,WnRel,cString,cMesAnoRef,nTpContr,lGeraLanc,lExecProc)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Define Variaveis Locais (Basicas)                            ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local cMapa       := 0
Local nLaco       := 0
Local nByte := 0
Local aOrdBag     := {}
Local cArqMov     := ""
Local cMesArqRef  
Local dChkDtRef   := CTOD("01/"+Left(cMesAnoRef,2)+"/"+Right(cMesAnoRef,4),"DDMMYY")
Local nQ
Local nNumCasas := 1
Local cArqSRC
Private lSPGP110		:= .F.

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Define Variaveis Private			                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private cMascCus  := GetMv("MV_MASCCUS")
Private cCalcInf  := GetMv("MV_CALCINF")
Private cEncInss  := GetMv("MV_ENCINSS",,"N")
Private cQuebFun  := GetMv("MV_QUEBFUN",,"S") //quando for igual a nao, imprime funcionario sem quebrar pagina
Private cIRefSem  := GetMv("MV_IREFSEM",,"S")
Private aNiveis   := {}
Private nDed      := 0.00   // Deducoes Inss
Private aCodFol   := {}
Private	cTpC      := ""
Private	cTpC1     := ""
Private aInssEmp[24][2]
Private aEmpP     := {}  // Empresa
Private aEmpD     := {}
Private aEmpB     := {}
Private aFilP     := {}  // Filial
Private aFilD     := {}
Private aFilB     := {}
Private aCcP      := {}  // Centro de Custo
Private aCcD      := {}
Private aCcB      := {}
Private lCorpManage	:= fIsCorpManage( FWGrpCompany() )	// Verifica se o cliente possui Gest„o Corporativa no Grupo Logado
Private lUniNeg	  := !Empty(FWSM0Layout(cEmpAnt, 2)) // Verifica se possui tratamento para unidade de Negocios
Private lEmpFil	  := !Empty(FWSM0Layout(cEmpAnt, 1)) // Verifica se possui tratamento para Empresa
If lCorpManage
	Private aUnNegP	  := {}	 // Unidade de Negocios
	Private aUnNegD	  := {}
	Private aUnNegB	  := {}
	Private aEmpFilP  := {}	 // Empresa da Gestao Corporativa - Junto com a Filial
	Private aEmpFilD  := {}
	Private aEmpFilB  := {}
	Private cLayoutGC := FWSM0Layout(cEmpAnt)
	Private nEmpLength:= Len(FWSM0Layout(cEmpAnt, 1))
	Private nUnNLength:= Len(FWSM0Layout(cEmpAnt, 2))
EndIf


Private cContribuicao := cContrProAuto := ""
Private cAnoMesRef    := Right(cMesAnoRef,4) + Left(cMesAnoRef,2)
Private cAliasMov     := ""
Private	cItAnt        := ""
Private	cClAnt		  := ""
Private	cItCt         := ""
Private	cClVl		  := ""
Private nLi           := If (cPaisLoc == "BRA", SuperGetMv("MV_QBIMPFO",,58), 58 )

//O valor minimo para saltar de pagina e 58 linhas
nLi:=  If(nLi > 58, nLi, 58 ) 

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//| Verifica se deve gerar lancamentos ou imprimir folha.        |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private lGeraSRZ	:= lGeraLanc
Private lGerouSRZ	:= .T. 

If cPaisLoc == "URU"
	Private cCCCuota
Endif

If Type("aErrProc") == "U"
	Private aErrProc := Array(3,0)
EndIf

//definicao para identificar item e classe na gravaÁ„o do SRZ
If Type("lItemClVl") == "U"
	Private lItemClVl := SuperGetMv( "MV_ITMCLVL", .F., "2" ) == "1"
EndIf

lSPGP110 := SuperGetMv("MV_SPGP110",,.F.)

AjustaHlp() // Inclusao de help

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//| Verifica Paramentro Calculo INSS com Existencia campo SR->RZ_MAT |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If nRelat # 5
	dbSelectArea( "SRZ" )
	If cEncInss == "S" .and. Type("SRZ->RZ_MAT") == "U"
		AVISO("Aviso","Quando o parametro MV_ENCINSS estiver com 'S' e necessario a criacao do campo RZ_MAT no arquivo SRZ",{"Enter"} ) 
	   return
	Endif
Endif

If cPaisLoc $ "URU|ARG|PAR"
	If nRelat == 3
		cMesArqRef := "13" + Right(cMesAnoRef,4)	
	ElseIf nRelat == 4
		cMesArqRef := "23" + Right(cMesAnoRef,4)		
	Else
		cMesArqRef := cMesAnoRef
	Endif		
Else
	If nRelat == 4  
		cMesArqRef := "13" + Right(cMesAnoRef,4)
	Else
		cMesArqRef := cMesAnoRef
	Endif	              
Endif			

/*
⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
≥Criacao de semaforo para acesso exclusivo ao alias SRZ        ≥
¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
If nRelat # 5 .and. lGeraSRZ
	If !( lGerouSRZ := WhileNoLock( "SRZ" , NIL , { "SRZ" + cEmpAnt } , 1 , 1 , .T. , NIL , NIL , NIL , .F. ) )
		dbSelectArea("SRA")
		DbClearFilter()
		dbSetOrder(1)
		Help( " ",1,"NOPENSRZ", )		// Nao conseguiu exclusividade do arquivo
		aAdd( aErrProc[3], STR0084 )	// "Execute novamente a rotina apÛs a liberaÁ„o de acesso ao arquivo SRZ."
		Return ( lGerouSRZ )
	EndIf
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//| Verifica se existe o arquivo de fechamento do mes informado  |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If nRelat # 5 .and. ! OpenSrc( cMesArqRef, @cAliasMov, @aOrdBag, @cArqMov, dChkDtRef, lGeraSRZ )
	Return .f.
Endif

#IFDEF TOP
	If !Empty(cAliasMov)
		cArqSRC := cArqMov
	Else
		If nRelat == 4  
			cArqSRC := RetSqlName("SRI")
		ElseIf nRelat # 5
			cArqSRC := RetSqlName("SRC")
		Else
			cArqSRC := RetSqlName( "RHH" )
		Endif
	Endif
#ELSE
	lSPGP110	:= .F.		// So utiliza procedure em ambiente TOPCONNECT
#ENDIF

If nRelat # 5 .and. lGeraSRZ .And. ( TcGetDb() $ "MSSQL7_ORACLE_INFORMIX_DB2" ) .AND. lSPGP110 
	If cPaisLoc == "URU" .And.nTpContr == 3
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Imprime folha ou gera SRZ para ambos tipos de contrato       ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		cTpC  := " *12"
		cTpC1 := " *12"
	Else
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Imprime folha ou gera SRZ para tipo de contrato INDETERMINADO≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	 	If nTpContr == 1 .Or. nTpContr == 3 
			cTpC  := "1"
			cTpC1 := " *1"
		EndIf
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Imprime folha ou gera SRZ para tipo de contrato DETERMINADO  ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If nTpContr == 2 .Or. nTpContr == 3 
			cTpC  := "2"
			cTpC1 := "2"
		EndIf
	Endif
	bBlkProc := { || lExecProc := fProcGravaSrz(nRelat, cEncInss,cMesAnoRefProc, @lGerouSRZ, cArqSRC, @nTpContr) }  // Gera Arquivo SRZ via procedure	
	MsAguarde( bBlkProc,, STR0077 ) 
Else    
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ aNiveis -  Armazena as chaves de quebra.                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If lImpNiv
		
		aNiveis:= MontaMasc(cMascCus)
		
		//--Criar os Arrays com os Niveis de Quebras
		For nQ = 1 to Len(aNiveis)
			If nQ > 9
				nNumCasas := 2
			EndIf
			cQ := STR(NQ,nNumCasas)
			Private aCcP&cQ := {}    // Centro de Custo
			Private aCcD&cQ := {}
			Private aCcB&cQ := {}
			cCcAnt&cQ       := ""    //Variaveis c.custo dos niveis de quebra
			//--Totais dos Funcionarios dos Niveis de quebra
			nCnor&cQ := nCafa&cQ := nCdem&cQ := nCfer&cQ := 0
			nCexc&cQ := nCadm&cQ := nCtot&cQ := 0
		Next nQ
	Endif
	
	If cPaisLoc == "URU" .And.nTpContr == 3
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Imprime folha ou gera SRZ para ambos tipos de contrato       ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		cTpC  := " *12"
		cTpC1 := " *12"
		fImpGerFol(lEnd,cAnoMesRef,cArqSRC)
	Else
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Imprime folha ou gera SRZ para tipo de contrato INDETERMINADO≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If nTpContr == 1 .Or. nTpContr == 3
			cTpC  := "1"
			cTpC1 := " *1"
			fImpGerFol(lEnd,cAnoMesRef,cArqSRC)
		EndIf
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Imprime folha ou gera SRZ para tipo de contrato DETERMINADO  ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If nTpContr == 2 .Or. nTpContr == 3
			cTpC  := "2"
			cTpC1 := "2"
			fImpGerFol(lEnd,cAnoMesRef,cArqSRC)
		EndIf
	Endif
Endif
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Seleciona arq. defaut do Siga caso Imp. Mov. Anteriores      ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If ! Empty( cAliasMov )
	fFimArqMov( cAliasMov , aOrdBag , cArqMov )
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Retorna ordem 1 dos arquivos processados                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbSelectArea("SRC")
dbSetOrder(1)

dbSelectArea("SRI")
dbSetOrder(1)

dbSelectArea("SRA")
DbClearFilter()
dbSetOrder(1)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Termino do relatorio                                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If ! lGeraSRZ
	//--Gerar Rodape no final da Impress„o
	Li := nLi
	Impr("","F")
	Set Device To Screen
	If aReturn[5] = 1
		Set Printer To
		Commit
		ourspool(wnrel)
	Endif
	MS_FLUSH()
EndIf

Return ( lGerouSRZ )

*-----------------------------------------------------------*
Static Function fSoma(aMatriz,cArq,cCod,nValor,lResidente)
*-----------------------------------------------------------*
// 1- Matriz onde os dados estao sendo armazenados
// 2- Tipo de Arquivo "C" ou "I"
// 3- Prov/Desc/Base a ser gravado

Local nRet
Local nVal1 := nVal2 := nVal3 := 0

DEFAULT lResidente := .F.
If Type("lImpDolar") == "U"
	lImpDolar  := .F.
Endif

If nRelat # 5 .and. cCod == Nil     	// Caso o Codigo nao seja passado
	If	cArq == "C"               		// o tratamento e feito de acordo
		cCod := ( cSRCTmp )->RC_PD		// com o cArq (Arquivo usado).
	Elseif cArq == "I"
		cCod := ( cSRITmp )->RI_PD
	Endif
ElseIf nRelat == 5 .and. cCod == Nil
	cCod := ( cRHHTmp )->RHH_VERBA
Endif

If lResidente .and. ! ( cCod $ cContribuicao )
	Return NIL
Endif

If nRelat # 5 .and. nValor == Nil
	If	cArq == "C"               				// o tratamento e feito de acordo
		nValor := ( cSRCTmp )->RC_VALOR        // com o cArq (Arquivo usado).
	Elseif cArq == "I"
		nValor := ( cSRITmp )->RI_VALOR
	Endif
ElseIf nRelat == 5 .and. nValor == Nil
	nValor := ( cRHHTmp )->RHH_VALOR
Endif

If nRelat # 5 .and. cArq == "C"
	nVal1 := If(( cSRCTmp )->RC_QTDSEM > 0 .And. cIRefSem == "S", ( cSRCTmp )->RC_QTDSEM, ( cSRCTmp )->RC_HORAS)
	nVal2 := nValor
	nVal3 := ( cSRCTmp )->RC_PARCELA
Elseif nRelat # 5 .and. cArq == "I"         // Carregando nVars de acordo
	nVal1 := If(( cSRITmp )->RI_QTDSEM > 0, ( cSRITmp )->RI_QTDSEM, ( cSRITmp )->RI_HORAS)
	nVal2 := nValor
	nVal3 := 0
ElseIf nRelat == 5
	nVal1 := If(( cRHHTmp )->RHH_QTDSEM > 0, ( cRHHTmp )->RHH_QTDSEM, ( cRHHTmp )->RHH_HORAS)
	nVal2 := nValor
	nVal3 := 0
Endif

nRet := Ascan( aMatriz,{|X| x[1] == cCod } )				// Testa se ja existe
If	nRet == 0
	Aadd (aMatriz,{cCod,nVal1,nVal2,nVal3,1,cItCt,cClVl})	// se nao cria elemento
Else
	aMatriz[nRet,2] += nVal1								// se ja so adiciona
	aMatriz[nRet,3] += nVal2
	aMatriz[nRet,4] += nVal3
	aMatriz[nRet,5] ++
Endif

If cPaisLoc == "URU" .And. lImpDolar
	cVerbaLiq := GPR040VerbaLiq()
	
	If cVerbaLiq == cCod
		nRet := Ascan( aMatriz,{|X| x[1] == "Z"+cCod } )   // Testa se ja existe
		If nRet == 0
			Aadd (aMatriz,{ "Z"+cCod,nVal1,nVal2,nVal3,1,cItCt,cClVl})  // se nao cria elemento
		Else
			aMatriz[nRet,2] += nVal1                   // se ja so adiciona
			aMatriz[nRet,3] += nVal2
			aMatriz[nRet,4] += nVal3
			aMatriz[nRet,5] ++
		Endif
	Endif
Endif
Return Nil

*---------------------------*
Static Function fTestaTotal()      // Executa Quebras
*---------------------------*
Local cCusto
Local cItem
Local cClasse
Local cFilCond
Local nQ
Local nNumCasas := 1

cFilAnterior := ( cSRATmp )->RA_FILIAL

If nOrdem == 4  .Or. nOrdem == 6 .OR. nOrdem == 7		// neste ponto nao importa se nOrdem = 6 ou 7, calculo exatamente igual
	dbSelectArea( cMainTmp )
	cCcAnt := cCcto
	cItAnt := cItCt
	cClAnt := cClVl
Else
	cCcAnt := ( cMainTmp )->RA_CC
	If lItemClVl
		cItAnt := ( cMainTmp )->RA_ITEM
		cClAnt := ( cMainTmp )->RA_CLVL
	Else
		cItAnt := ""
		cClAnt := ""
	EndIf
	
	dbSelectArea( cMainTmp )
	dbSkip()
Endif

If lImpNiv .And. Len(aNiveis) > 0
	For nQ = 1 TO Len(aNiveis)
		If nQ > 9
			nNumCasas := 2
		EndIf
		cQ        := Str(nQ,nNumCasas)
		cCcAnt&cQ := Subs(cCcAnt,1,aNiveis[nQ])
	Next nQ
Endif

cFilCond := If( nOrdem == 4 .or. nOrdem == 6 .or. nOrdem == 7, if( nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR", nRelat == 3, .F. ),;
			  ( cMainTmp )->RI_FILIAL, if( nRelat # 5, ( cMainTmp )->RC_FILIAL, ( cMainTmp )->RHH_FILIAL) ), ( cMainTmp )->RA_FILIAL )

If Eof() .Or. If( lExeQry, .F., &cInicio > cFim )
	cCusto := Quebra( nOrdem, nRelat, 'CC' )
	cItem  := Quebra( nOrdem, nRelat, 'IT' )
	cClasse:= Quebra( nOrdem, nRelat, 'CL' )
	fImpCc()
	If nOrdem # 7
		fImpNiv(cCcAnt,.T.,cItAnt,cClAnt)
	EndIf
	If lCorpManage
		If lEmpFil
			cEmpFil := ""
		EndIf
		If lUniNeg
			cUniNeg := ""
		EndIf
	EndIf
	fImpFil()
	fImpEmp()

Elseif cFilAnterior # cFilCond
	fImpCc()
	If nOrdem # 7 // Nao imprime niveis de c.custo na ordem de item + classe
		fImpNiv(cCcAnt,.T.,cItAnt,cClAnt)
	EndIf
	
	If lCorpManage
		If lEmpFil
			cEmpFil := Substr(cFilCond,At("E",cLayoutGC),nEmpLength)
		EndIf
		If lUniNeg
			cUniNeg := Substr(cFilCond,At("U",cLayoutGC),nUnNLength)
		EndIf
	EndIf
	fImpFil()

Elseif nOrdem == 7 .And. ! Eof() .And. cCcAnt+cItAnt+cClAnt # ;
	Quebra( nOrdem, nRelat, 'CC' ) + Quebra( nOrdem, nRelat, 'IT' ) + Quebra( nOrdem, nRelat, 'CL' )
	cCusto := Quebra( nOrdem, nRelat, 'CC' )  
	cItem  := Quebra( nOrdem, nRelat, 'IT' )
	cClasse:= Quebra( nOrdem, nRelat, 'CL' )
	fImpCc()

Elseif ! Eof() .And. cCcAnt # Quebra( nOrdem, nRelat, 'CC' ) 
	cCusto := Quebra( nOrdem, nRelat, 'CC' )  
	cItem  := Quebra( nOrdem, nRelat, 'IT' )
	cClasse:= Quebra( nOrdem, nRelat, 'CL' )
	fImpCc()
	If nOrdem # 7 // Nao imprime niveis de c.custo na ordem de item + classe
		fImpNiv(cCusto,.F.,cItem,cClasse)
	EndIf
Endif

dbSelectArea( cMainTmp )

Return Nil

*---------------------------------------*
Static Function fImpFun(aFunP,aFunD,aFunB)            // Imprime um Funcionario
*---------------------------------------*

If	Len(aFunP) == 0 .And. Len(aFunD) == 0 .And. Len(aFunB) == 0
	Return Nil
Endif

//-- Calculo % Acid. Trab. por Funcionario

If nRelat # 5 .and. cEncInss == "N" .And. cPaisLoc == "BRA"
	fCalcAci(aFunB,aFunP,SRA->RA_FILIAL)
End

If ! lGeraSRZ .And. ! lImpTot
	If cSinAna == "A"
		fImprime(aFunP,aFunD,aFunB,1)
	Endif
EndIf

If nRelat # 5 .and. lGeraSRZ .and. cEncInss == "S"
	fGrava(aFunP,aFunD,aFunB,1,SRA->RA_MAT)           // Gera Arquivo SRZ
Endif

aFunP := {}
aFunD := {}
aFunB := {}

Return Nil

*------------------------*
Static Function fImpCc()             // Imprime Centro de Custo
*------------------------*
Local nValBas := 0.00
Local nValAut := 0.00
Local nValPro := 0.00
Local nNumCasas := 1
Local nQ

If (Len(aCcP) == 0 .And. Len(aCcD) == 0 .And. Len(aCcB) == 0)
	
	// Zera variaveis do c.c. anterior
	aCcP := {}
	aCcD := {}
	aCcB := {}
	aMatExt	:= {} // bases para funcion·rios expatriados
	aMatProlab	:= {} // bases para pro-labore
	nCnor := nCafa := nCdem := nCfer := nCexc := nCtot := nCinss := cCadm := 0
	
	Return Nil
Endif

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Resgata os valores utilizados na GPS         ≥
//≥que foram informados no parametro 15.        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If nRelat # 5 .and. cPaisLoc == "BRA"
	fCalcCompl("2",cCcAnt,.F.,nOrdem)
Endif

if nRelat # 5 .and. cEncInss == "N" .And. cPaisLoc == "BRA"
	If nOrdem == 1 .Or. nOrdem == 4 .Or. nOrdem == 5 .OR. nOrdem == 6 .OR. nOrdem == 7
		fCalcInss("2",cFilAnterior,cCcAnt)
	Endif
Endif

//--SomaToria para os Niveis de Quebra
If lImpNiv .And. Len(aNiveis) > 0
	For nQ:=1 To Len(aNiveis)
		If nQ > 9
			nNumCasas := 2
		EndIf	
		cQ := Str(nQ,nNumCasas)
		aEval(aCcP , { |X| fSomaNiv(aCcP&cQ,x[1],x[2],x[3],x[4],x[5]) } )
		aEval(aCcD , { |X| fSomaNiv(aCcD&cQ,x[1],x[2],x[3],x[4],x[5]) } )
		aEval(aCcB , { |X| fSomaNiv(aCcB&cQ,x[1],x[2],x[3],x[4],x[5]) } )
		nCnor&cQ  += nCnor
		nCafa&cQ  += nCafa
		nCdem&cQ  += nCdem
		nCfer&cQ  += nCfer
		nCexc&cQ  += nCexc
		nCtot&cQ  += nCtot
		nCadm&cQ  += nCadm
	Next nQ
Endif

If nRelat # 5 .and. cPaisLoc == "URU"       
	//So calcular se teve lanzada verba de salario mensal ou horista (se trabalhou) 
	//ou se esteve de ferias
	If aScan(aCcP,{|x| x[1] $ aCodFol[31,1]+"*"+aCodFol[32,1]+"*"+aCodFol[72,1]+"*"+aCodFol[22,1]+"*"+aCodFol[24,1]}) > 0
		LocBSEUru(@aCcB)
	Endif
Endif

If nRelat # 5 .and. lGeraSRZ
	fGrava(aCcP,aCcD,aCcB,2,"zzzzzz")           // Gera Arquivo SRZ
Else
	If !lUnicNV .And. !lImpTot
		If nOrdem == 1 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .OR. nOrdem == 7
			fImprime(aCcP,aCcD,aCcB,2) // Imprime
		Endif
	Endif
EndIf

aCcP := {}
aCcD := {}
aCcB := {}
aMatExt	:= {} // bases para funcion·rios expatriados
aMatProLab:= {} // bases para pro-labore
nCnor := nCafa := nCdem := nCfer := nCexc := nCtot := nCinss := nCadm := 0

Return Nil

*------------------------------------------------*
Static Function fImpNiv(cCusto,lGeral,cItem,cClasse)     // Imprime Centro de Custo
*------------------------------------------------*
Local nNumCasas := 2
Local nQ

//-- Verifica se houve quebra dos Niveis de C.Custo
If nOrdem == 1 .Or. nOrdem == 4 .Or. nOrdem == 5 .Or. nOrdem == 6 .OR. nOrdem == 7
	If !lGeraSRZ .And. lImpNiv .And. Len(aNiveis) > 0
		For nQ := Len(aNiveis) to 1 Step -1
			If nQ < 10
				nNumCasas := 1
			EndIf
			cQ := Str(nQ,nNumCasas)
			//-- Verifica se houve quebra dos Niveis de C.Custo
			If Subs(cCusto,1,aNiveis[nQ]) # cCcAnt&cQ .Or. lGeral
				If (Len(aCcP&cQ) # 0 .Or. Len(aCcD&cQ) # 0 .Or. Len(aCcB&cQ) # 0)
					fImprime(aCcP&cQ,aCcD&cQ,aCcB&cQ,5,cCcAnt&cQ,cQ,cItAnt,cClAnt)
					aCcP&cQ   := {}
					aCcD&cQ   := {}
					aCcB&cQ   := {}
					nCnor&cQ  := 0
					nCafa&cQ  := 0
					nCdem&cQ  := 0
					nCfer&cQ  := 0
					nCexc&cQ  := 0
					nCtot&cQ  := 0
					nCadm&cQ  := 0
				Endif
			Endif
		Next nQ
	Endif
Endif

Return Nil

*-----------------------*
Static Function fImpFil()            // Imprime Filial
*-----------------------*
If	Len(aFilP) == 0 .And. Len(aFilD) == 0 .And. Len(aFilB) == 0
	Return Nil
Endif

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Resgata os valores utilizados na GPS         ≥
//≥que foram informados no parametro 15.        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If nRelat # 5 .and. cPaisLoc == "BRA"
	fCalcCompl("1","",.T.,nOrdem)
Endif

if nRelat # 5 .and. cEncInss == "N" .And. cPaisLoc == "BRA"
	If nOrdem # 1 .And. nOrdem # 4 .And. nOrdem # 5 .And. nOrdem # 6 .And. nOrdem # 7
		fCalcInss("1",cFilAnterior)
	Endif
Endif

If nRelat # 5 .and. cPaisLoc == "URU"
	LocCMcUru("1")
Endif

If nRelat # 5 .and. lGeraSRZ
	fGrava(aFilP,aFilD,aFilB,3,"zzzzzz")
Else
	If lImpFil
		//Totaliza os registros de ID 973 nos arrays de verbas de base quando Brasil e relatoria da Folha
		If cPaisLoc == "BRA" .And. nRelat == 2
			fTotIdFat()		
		Endif
		fImprime(aFilP,aFilD,aFilB,3)
		
		If lCorpManage
			If lUniNeg
				If Substr(cFilAnterior,At("U",cLayoutGC),nUnNLength) # cUniNeg
					fImprime(aUnNegP,aUnNegD,aUnNegB,6)
					aUnNegP	  := {}	 // Unidade de Negocios
					aUnNegD	  := {}
					aUnNegB	  := {}
				EndIf
			EndIf
			If lEmpFil
				If Substr(cFilAnterior,At("E",cLayoutGC),nEmpLength) # cEmpFil
					fImprime(aEmpFilP,aEmpFilD,aEmpFilB,7)
					aEmpFilP  := {}	 // Empresa da Gestao Corporativa - Junto com a Filial
					aEmpFilD  := {}
					aEmpFilB  := {}
				EndIf
			EndIf
		EndIf
	Endif
EndIf
aFilP := {}
aFilD := {}
aFilB := {}
nFnor := nFafa := nFdem := nFfer := nFexc := nFtot := nFinss := nFAdm := 0

Return Nil

*------------------------*
Static Function fImpEmp()            // Imprime Empresa
*------------------------*
If Len(aEmpP) == 0 .And. Len(aEmpD) == 0 .And. Len(aEmpB) == 0
	Return Nil
Endif

If nRelat # 5 .and. cPaisLoc == "URU"
	LocCMcUru("1")
Endif

If nRelat # 5 .and. lGeraSRZ
	fGrava(aEmpP,aEmpD,aEmpB,4,"zzzzzz")
Else
	If lImpEmp
		fImprime(aEmpP,aEmpD,aEmpB,4)
	Endif
EndIf

aEmpP := {}
aEmpD := {}
aEmpB := {}
nEnor := nEafa := nEdem := nEfer := nEexc := nEtot := nEinss := 0
nFuncs := 0

Return Nil

*-----------------------------------------------------------*
Static Function fImprime(aProv,aDesc,aBase,nTipo,cCt,cN,cIt,cCl)
*-----------------------------------------------------------*
// nTipo: 1- Funcionario
//        2- Centro de Custo
//        3- Filial
//        4- Empresa

Local nMaximo
Local nConta,nCon
Local nTVP := nTVD := nLIQ := 0   // Totais dos Valores
Local nTHP := nTHD := 0 		    // Referencias
Local cFil,cCc,cPd,nHrs,nVal,nOco
Local cCodFunc	:= ""
Local cDescFunc	:= ""
Local nRefOco   := 1
Local nBasDes   := 0
Local nLinAtu      := 0
Local nTotalLinhas := 0

Private cNv := cN

aProv := ASort (aProv,,,{|x,y| x[1] < y[1] }) // Sorteando Arrays
aDesc := ASort (aDesc,,,{|x,y| x[1] < y[1] })
aBase := ASort (aBase,,,{|x,y| x[1] < y[1] })

nMaximo:= MAX(MAX(Len(aProv),Len(aDesc)),Len(aBase))
If	nTipo == 1
	If cQuebFun == "S"
		If Li + nMaximo + 6 >= nLi  // Testa somente quando e funcionario
			Impr("","P")            // Salta Pagina caso nao caiba
		EndIf
	Endif
Elseif nTipo == 2
	If lSalta
		Impr("","P")
	Endif
Else
	Impr("","P")
Endif

If cPaisLoc == "URU"
	WCabec1 := STR0023+aInfo[3]+" "+If(nTipo#4,STR0027+cFilAnterior+" - "+aInfo[1],Space(26))+Space(18-FwGetTamFilial)	//"Empresa: "
Else
	WCabec1 := STR0023+aInfo[3]+" "+If(nTipo#4.AND.ntipo#6.and.nTipo#7,STR0027+cFilAnterior+" - "+aInfo[1],Space(26))+STR0024+If(cTpC$' *1',STR0025,STR0026)	//"Empresa: "###" Contrato do Tipo : "###"Indeterminado"###"Determinado"
Endif

If nTipo == 1
	
	/*⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	≥ Carrega Funcao do Funcion. de acordo com a Dt Referencia     ≥
	¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
	fBuscaFuncRel(dDataRef,@cCodFunc, @cDescFunc )
	
	DET:= ALLTRIM(STR0028)		 //" C.CUSTO: "
	If cTipCC == 1              //-- Codigo
		Det:= Det + If (nOrdem # 4 .and. nOrdem # 6 .and. nOrdem # 7,Subs(( cSRATmp )->RA_CC+Space(20),1,20),Subs(cCcto+Space(20),1,20))
	ElseIf cTipCC == 2          //-- Descricao
		Det:= Det + DescCc(If(nOrdem # 4 .and. nOrdem # 6 .and. nOrdem # 7,( cSRATmp )->RA_CC,cCcto),cFilAnterior,18)
	ElseIf cTipCC == 3          //-- Ambos
		Det:= Det + AllTrim(Subs(If(nOrdem # 4 .and. nOrdem # 6 .and. nOrdem # 7,( cSRATmp )->RA_CC,cCcto)+Space(20),1,20))+" - "+DescCc(If(nOrdem # 4 .and. nOrdem # 6,( cSRATmp )->RA_CC,cCcto),cFilAnterior,20)
	ElseIf cTipCC == 4          //-- Dados Tomador
	    If(Alltrim(POSICIONE("CTT",1,xFilial("CTT")+( cSRATmp )->RA_CC ,"CTT->CTT_NOME")) != "") .and. ;
			( ( CTT->(FieldPos('CTT_RECFAT')) == 0 ) .or. ( Alltrim(POSICIONE("CTT",1,xFilial("CTT")+( cSRATmp )->RA_CC ,"CTT->CTT_RECFAT")) != "S" ) )
			Det:= Det + If (nOrdem # 4 .and. nOrdem # 6.and. nOrdem # 7,Subs(( cSRATmp )->RA_CC+Space(20),1,20),Subs(cCcto+Space(20),1,20));
			+STR0073+POSICIONE("CTT",1,xFilial("CTT")+( cSRATmp )->RA_CC ,"CTT->CTT_NOME");
			+STR0074+POSICIONE("CTT",1,xFilial("CTT")+( cSRATmp )->RA_CC ,"CTT->CTT_CEI")
			IMPR(DET,"C")
			Det := ""
		Else
			Det:= Det + If (nOrdem # 4 .and. nOrdem # 6.and. nOrdem # 7,Subs(( cSRATmp )->RA_CC+Space(20),1,20),Subs(cCcto+Space(20),1,20))
		EndIf
	Endif

	Det:= Det+STR0029+( cSRATmp )->RA_MAT+STR0030+Subs(( cSRATmp )->RA_NOME,1,30)+;									//" MAT.: "###" NOME: "
	STR0031 + cCodFunc + " " + cDescFunc															 //" FUNCAO: "
	
	If ExistBlock("GP040Det")
		cDetAux	:= ExecBlock( "GP040Det" , .F. , .F. , { "1", DET } , .F. )
		If !empty(cDetAux) .and. valtype(cDetAux) == "C"
			DET      := cDetAux
		ElseIf !empty(cDetAux) .and. valtype(cDetAux) == "A"
			nTotalLinhas := Len(cDetAux)
			For nLinAtu := 1 To nTotalLinhas
				DET := cDetAux[nLinAtu]
				If nLinAtu < nTotalLinhas
					IMPR(DET,"C")
				EndIf
			Next nLinAtu
		Endif
	EndIf
	
Elseif nTipo == 2
	DET:= STR0032+cFilAnterior+STR0035+cCcAnt+" - "+AllTrim(DescCc(cCcAnt,cFilAnterior))//"Filial: "###" C.CUSTO: "
	//--Descricao Item e Classe
	If nOrdem==7
		cDescIt := AllTrim(fDesc( "CTD", cItAnt , "CTD_DESC01" ))
		cDescCl := AllTrim(fDesc( "CTH", cClAnt , "CTH_DESC01" ))
        DET += " - "+ STR0080 + AllTrim(cItAnt)+" - "+cDescIt+" - "+STR0081 +Alltrim(cClAnt)+" - "+cDescCl //"ITEM: "##"CLASSE: " 
	EndIf
Elseif nTipo == 3
	DET:= STR0033+cFilAnterior+" - "+aInfo[1]		//"Filial: "
Elseif nTipo == 6
	DET:= STR0085+" "+aInfo[3] 		//"Unidade de Negocios: "
Elseif nTipo == 7
	DET:= STR0034+" "+aInfo[3] 		//"Empresa: "
Elseif nTipo == 4
	If !lCorpManage
		DET:= STR0034+aInfo[3]		//"Empresa: "
	Else
		DET:= STR0086+aInfo[2]		//"Grupo de Empresas: "
	EndIf
Elseif nTipo == 5
	If cCt # Nil
		DET:= STR0033+cFilAnterior+STR0035+AllTrim(cCt)+" - "+AllTrim(DescCc(cCt,cFilAnterior))+If(nOrdem==7," - "+cIt+" - "+ccCl,'')//"Filial: "###" C.CUSTO: "
	Else
		DET:= STR0033+cFilAnterior+STR0035+AllTrim(cCcAnt)+" - "+AllTrim(DescCc(cCcAnt,cFilAnterior))+If(nOrdem==7," - "+cItAnt+" - "+cClAnt,'')	//"Filial: "###" C.CUSTO: "
	Endif
Endif

IMPR(DET,"C")

If	nTipo == 1
	//--vERIFICA SE EXISTEW O CAMPO PARA IMPRESSAO
	If Type("SRA->RA_NOMECOM") # "U" .And. ! Empty(( cSRATmp )->RA_NOMECOM)
		Det := 	STR0067+" "+( cSRATmp )->RA_NOMECOM
		IMPR(DET,"C")
	Endif
	DET:= STR0036+Dtoc(( cSRATmp )->RA_ADMISSA)+STR0037+fDesc("SX5","28"+( cSRATmp )->RA_CATFUNC,"X5DESCRI()",12,( cSRATmp )->RA_FILIAL)+" "
	If !Empty( cAliasMov )
		nValSal := 0
		nValSal := fBuscaSal(dDataRef,,,.f.,cSRATmp)
		If nValSal ==0
			nValSal := ( cSRATmp )->RA_SALARIO
		EndIf
	Else
		nValSal := ( cSRATmp )->RA_SALARIO
	EndIf
	DET+= STR0043+TRANSFORM(nValSal,"@E 999,999,999.99")+STR0044		//"SAL.: "###"  DEP.I.R.: "
	DET+= ( cSRATmp )->RA_DEPIR+STR0045+( cSRATmp )->RA_DEPSF+Iif(nRelat#4,STR0046+StrZero(( cSRATmp )->RA_PERCADT,3) + " %","")+" HR.MES: "	//"  DEP.SAL.FAM.: "###"  PERC.ADTO: "
	DET+= STR(( cSRATmp )->RA_HRSMES,6,2)
	
	If ExistBlock("GP040Det")
		cDetAux	:= ExecBlock( "GP040Det" , .F. , .F. , { "2", DET } , .F. )
		If !empty(cDetAux) .and. valtype(cDetAux) == "C"
			DET      := cDetAux
		ElseIf !empty(cDetAux) .and. valtype(cDetAux) == "A"
			nTotalLinhas := Len(cDetAux)
			For nLinAtu := 1 To nTotalLinhas
				DET := cDetAux[nLinAtu]
				If nLinAtu < nTotalLinhas
					IMPR(DET,"C")
				EndIf
			Next nLinAtu
		Endif
	EndIf
Else
	Det:=" "
Endif

IMPR(DET,"C")
DET:= SPACE(15)+STR0047+SPACE(30)+STR0048+SPACE(30)+STR0049	//"P R O V E N T O S"###"D E S C O N T O S"###"B A S E S"
IMPR(DET,"C")

If cRefOco == 2 .And. cSinAna == "S"   //-- Ocorrencia
	Det := STR0050					//"COD DESCRICAO         OCOR.          VALOR PC|"
	Det += space(1)+STR0050		//"COD DESCRICAO         OCOR.          VALOR PC|"
	Det += space(1)+STR0051		//"COD DESCRICAO              VALOR OCOR."
Else
	Det := STR0052				//"COD DESCRICAO          REF.          VALOR PC|"
	Det += space(1)+STR0052		//"COD DESCRICAO          REF.          VALOR PC|"
	Det += space(1)+STR0053		//"COD DESCRICAO                VALOR"
Endif

IMPR(DET,"C")

If cPaisLoc $ "PAR|CHI" //Impressao especifica para moedas de valores altos
	If cRefOco == 2 .And. cSinAna == "S"   //-- Ocorrencia
		For nConta :=1 TO nMaximo
			Det:= If (nConta > Len(aProv),Space(45),aProv[nConta,1]+" "+Left(DescPd(aProv[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aProv[nConta,5],'99999999')+" "+Transform(aProv[nConta,3],'@E 99999999999.99')+" "+StrZero(aProv[nConta,4],2))+"| "
			Det +=If (nConta > Len(aDesc),Space(45),aDesc[nConta,1]+" "+Left(DescPd(aDesc[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aDesc[nConta,5],'99999999')+" "+Transform(aDesc[nConta,3],'@E 99999999999.99')+" "+StrZero(aDesc[nConta,4],2))+"| "
			Det +=If (nConta > Len(aBase),Space(36),aBase[nConta,1]+" "+Left(DescPd(aBase[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aBase[nConta,3],'@E 9999999999.99')+" "+Transform(aBase[nConta,5],'@E 99999'))
			Impr(Det,"C")
		Next nConta
	Else
		For nConta :=1 TO nMaximo
			Det:= If (nConta > Len(aProv),Space(46),aProv[nConta,1]+" "+Left(DescPd(aProv[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aProv[nConta,2],'999999.99')+" "+Transform(aProv[nConta,3],'@E 99999999999.99')+" "+StrZero(aProv[nConta,4],2))+"| "
			Det +=If (nConta > Len(aDesc),Space(46),aDesc[nConta,1]+" "+Left(DescPd(aDesc[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aDesc[nConta,2],'999999.99')+" "+Transform(aDesc[nConta,3],'@E 99999999999.99')+" "+StrZero(aDesc[nConta,4],2))+"| "
			Det +=If (nConta > Len(aBase),Space(37),aBase[nConta,1]+" "+Left(DescPd(aBase[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+"  "+;
			Transform(aBase[nConta,3],'@E 99999999999.99'))
			Impr(Det,"C")
		Next nConta
	Endif
Else
	If cRefOco == 2 .And. cSinAna == "S"   //-- Ocorrencia
		For nConta :=1 TO nMaximo
			Det:= If (nConta > Len(aProv),Space(45),aProv[nConta,1]+" "+Left(DescPd(aProv[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aProv[nConta,5],'99999999')+" "+Transform(aProv[nConta,3],'@E 999,999,999.99')+" "+StrZero(aProv[nConta,4],2))+"| "
			Det +=If (nConta > Len(aDesc),Space(45),aDesc[nConta,1]+" "+Left(DescPd(aDesc[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aDesc[nConta,5],'99999999')+" "+Transform(aDesc[nConta,3],'@E 999,999,999.99')+" "+StrZero(aDesc[nConta,4],2))+"| "
			If cPaisLoc == "URU" .And. nConta <= Len(aBase)
				If Substr(aBase[nConta,1],1,1) == "Z"
					Det += Substr(aBase[nConta,1],2)+" "+Left("US$ "+DescPd(Substr(aBase[nConta,1],2),If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
					Transform(xMoeda(aBase[nConta,3],2,1,dRefMoeda),'@E 99,999,999.99'+" "+Transform(aBase[nConta,5],'@E 99999'))
				Else
					Det +=If (nConta > Len(aBase),Space(36),aBase[nConta,1]+" "+Left(DescPd(aBase[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
					Transform(aBase[nConta,3],'@E 99,999,999.99')+" "+Transform(aBase[nConta,5],'@E 99999'))
				Endif
			Else
				Det +=If (nConta > Len(aBase),Space(36),aBase[nConta,1]+" "+Left(DescPd(aBase[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
				Transform(aBase[nConta,3],'@E 99,999,999.99')+" "+Transform(aBase[nConta,5],'@E 99999'))
			Endif
			Impr(Det,"C")
		Next nConta
	Else
		For nConta :=1 TO nMaximo
			Det:= If (nConta > Len(aProv),Space(46),aProv[nConta,1]+" "+Left(DescPd(aProv[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aProv[nConta,2],'999999.99')+" "+Transform(aProv[nConta,3],'@E 999,999,999.99')+" "+StrZero(aProv[nConta,4],2))+"| "
			Det +=If (nConta > Len(aDesc),Space(46),aDesc[nConta,1]+" "+Left(DescPd(aDesc[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+" "+;
			Transform(aDesc[nConta,2],'999999.99')+" "+Transform(aDesc[nConta,3],'@E 999,999,999.99')+" "+StrZero(aDesc[nConta,4],2))+"| "
			If cPaisLoc == "URU" .And. nConta <= Len(aBase)
				If Substr(aBase[nConta,1],1,1) == "Z"
					Det += Substr(aBase[nConta,1],2)+" "+Left("US$ "+DescPd(Substr(aBase[nConta,1],2),If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+"  "+;
					Transform(xMoeda(aBase[nConta,3],2,1,dRefMoeda),'@E 999,999,999.99')
				Else
					Det +=If (nConta > Len(aBase),Space(37),aBase[nConta,1]+" "+Left(DescPd(aBase[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+"  "+;
					Transform(aBase[nConta,3],'@E 999,999,999.99'))
				Endif
			Else
				Det +=If (nConta > Len(aBase),Space(37),aBase[nConta,1]+" "+Left(DescPd(aBase[nConta,1],If(nTipo = 1,( cSRATmp )->RA_FILIAL,cFilAnterior)),14)+"  "+;
				Transform(aBase[nConta,3],'@E 999,999,999.99'))
			Endif
			Impr(Det,"C")
		Next nConta
	Endif

EndIf

AeVal(aProv,{ |X| nTHP += X[2]})	// Acumula Referencias
AeVal(aDesc,{ |X| nTHD += X[2]})
AeVal(aProv,{ |X| nTVP += X[3]})	// Acumula Valores
AeVal(aDesc,{ |X| nTVD += X[3]})

nLIQ := nTVP - nTVD
DET  := REPLICATE("-",132)
IMPR(DET,"C")

nRefOco := If(cRefOco==2 .And. cSinAna=="S",0,1)	//Determinar o espaco do valor no Provento
nBasDes := If(nRefOco==0,2,0)	//Determinar o espaco do valor na Base

If cPaisLoc $ "PAR|CHI" //Impressao especifica para moedas de valores altos
	DET := STR0054 + If(cSinAna=="A" .Or. cRefOco==1,SPACE(6),SPACE(5)) + TRANSFORM(nTHP,"999999999.99") + " " + TRANSFORM(nTVP,"@E 999999999999.99")+;
	SPACE(20 + nRefOco) + TRANSFORM(nTHD,"999999999.99") + " " + TRANSFORM(nTVD,"@E 999,999,999.99")+;
	SPACE(5) + STR0062 + SPACE(4-nBasDes) + TRANSFORM(nLIQ,"@E 999,999,999,999.99")				//"SALARIO LIQ."
	IMPR(DET,"C")
Else
	DET := STR0054 + If(cSinAna=="A" .Or. cRefOco==1,SPACE(7),SPACE(6)) + TRANSFORM(nTHP,"999999999.99") + " " + TRANSFORM(nTVP,"@E 999,999,999.99")+;
	SPACE(20 + nRefOco) + TRANSFORM(nTHD,"999999999.99") + " " + TRANSFORM(nTVD,"@E 999,999,999.99")+;
	SPACE(9) + STR0062 + SPACE(4-nBasDes) + TRANSFORM(nLIQ,"@E 999,999,999.99")					//"SALARIO LIQ."
	IMPR(DET,"C")
EndIf

DET:=REPLICATE("-",132)
IMPR(DET,"C")

If nTipo # 1
	Det:=STR0055+Strzero(If(nTipo==2,nCnor,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFnor,If (nTipo==4,nEnor,nCnor&cNv))),7)		//"Sit.Normal: "
	Det+=STR0068+Strzero(If(nTipo==2,nCadm,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFadm,If (nTipo==4,nEadm,nCadm&cNv))),7)		//" Admitidos: "
	Det+=STR0056+Strzero(If(nTipo==2,nCafa,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFafa,If (nTipo==4,nEafa,nCafa&cNv))),7)		//" Afastados: "
	Det+=STR0057+Strzero(If(nTipo==2,nCdem,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFdem,If (nTipo==4,nEdem,nCdem&cNv))),7)		//" Demitidos:"
	Det+=STR0058+Strzero(If(nTipo==2,nCfer,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFfer,If (nTipo==4,nEfer,nCfer&cNv))),7)		//" Ferias:"
	Det+=STR0060+Strzero(If(nTipo==2,nCexc,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFexc,If (nTipo==4,nEexc,nCexc&cNv))),7)		//" Outros C.Custo:"
	Det+=STR0061+Strzero(If(nTipo==2,nCtot,If(nTipo==3.or.nTipo==6.or.nTipo==7,nFtot,If (nTipo==4,nEtot,nCtot&cNv))),8)		//" Total:"
	
	Impr (Det,"C")
	IMPR(REPL("=",132),"C")   // Salta Pagina apos Quebra Cc/Filial/Empresa
	If nTipo # 2 .Or. (nTipo == 2 .And. lSalta)
		Impr("","P")
	Else
		Impr("","C")
	Endif
Endif

Return Nil

*-----------------------------------------------*
Static Function  fBuscaFuncRel(dDataDe,cCodFunc, cDescFunc, nTamFunc, cCatFunc, cDescCateg, nTamCateg, lDataRef )
*-----------------------------------------------*

Local aRecno	:= {}
Local nPos 		:= 0
Local lCateg	:= .F.

DEFAULT lDataRef 	:= .T.

DEFAULT nTamFunc	:= 20
DEFAULT nTamCateg   := 25

//-- Verifica se foi passado o codigo da categoria para buscar a sua descricao
lCateg				:= (cCatFunc <> NIL)
DEFAULT cCatFunc	:= ""
DEFAULT cDescCateg	:= SPACE(nTamCateg)

If SR7->( dbSeek( ( cSRATmp )->RA_FILIAL+( cSRATmp )->RA_MAT )  )
	While SR7->(!EOF()) .and. If(lDataRef, (MesAno(SR7->R7_DATA)	<= MesAno(dDataDe) ), ( SR7->R7_DATA	<= dDataDe) ) .AND.;
		SR7->R7_FILIAL 	== ( cSRATmp )->RA_FILIAL .AND. ;
		SR7->R7_MAT   	== ( cSRATmp )->RA_MAT
		AADD(aRecno, {DTOS(SR7->R7_DATA), strzero(SR7->(Recno()),10) , SR7->R7_FUNCAO, SR7->R7_DESCFUN, SR7->R7_CATFUNC })
		SR7->(dbSkip())
	EndDo
	If Len(aRecno) > 0
		aSort( aRecno,,,{ |x,y| x[1] + x[2] < y[1] + y[2]  } )
		nPos 		:= Len( aRecno )
		cCodFunc 	:=	aRecno[nPos,3]+ space(1)
		cDescFunc 	:= 	aRecno[nPos,4]									//-- 20 Bytes
		cCatFunc	:= 	aRecno[nPos,5]
	Endif
Endif

//-- Se nao encontrou a funcao na data solicitada, assume a do Cadastro de Funcionarios
If  Empty( Len(aRecno) )
	cCodFunc 	:=	( cSRATmp )->RA_CODFUNC + space(1)
	cDescFunc	:=  LEFT(fDesc("SRJ",( cSRATmp )->RA_CODFUNC,"RJ_DESC",,( cSRATmp )->RA_FILIAL),nTamFunc)
	cCatFunc	:=  ( cSRATmp )->RA_CATFUNC
Endif

//-- Se foi passado o Codigo de Categoria, busca a descricao
cDescCateg	:=   If( lCateg , DescCateg(cCatFunc, nTamCateg, cSRATmp), cDescCateg )						//-- 25 Bytes

Return
*------------------------------------*
Static Function fGrava(aProv,aDesc,aBase,nTipo,cMat) // Grava Guia de Inss
*------------------------------------*
Local  nMaximo
Local  nConta,nCon

Local lItemClVl 	:= SuperGetMv( "MV_ITMCLVL", .F., "2" ) == "1"
Private aArray		:={aProv,aDesc,aBase}     // Controlador de Arrays
Private nTpGravSRZ	:= nTipo				  // Informa qual tipo de registro esta sendo gravado no SRZ
// 1=Funcionario  2=C.Custo   3=Filial   4=Empresa

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//| Ponto de Entrada para alterar o conteudo do array aArray antes |
//| da gravacao das verbas do funcionario no SRZ.                  |
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If ExistBlock("GP040SRZ")
	EXECBLOCK("GP040SRZ",.F.,.F.)
EndIf

nMaximo:= MAX(MAX(Len(aArray[1]),Len(aArray[2])),Len(aArray[3]))

FOR nConta :=1 TO nMaximo
	dbSelectArea( "SRZ" )
	
	If nTipo == 1
		M->RZ_FILIAL := cFilAnterior
		M->RZ_CC     := cCcto
		If lItemClVl
			M->RZ_ITEM   := cItCt
			M->RZ_CLVL   := cClVl
		EndIf
	Elseif nTipo == 2
		M->RZ_FILIAL := cFilAnterior
		M->RZ_CC     := cCcAnt
		If lItemClVl
			M->RZ_ITEM   := cItAnt
			M->RZ_CLVL   := cClAnt
		EndIf
	Elseif nTipo == 3
		M->RZ_FILIAL := cFilAnterior
		M->RZ_CC     := Replicate("z", GetSx3Cache("RA_CC", "X3_TAMANHO"))
		If lItemClVl
			M->RZ_ITEM   := "zzzzzzzzz"
			M->RZ_CLVL   := "zzzzzzzzz"
		EndIf
	Elseif nTipo == 4
		M->RZ_FILIAL := Replicate("z", FWGETTAMFILIAL)
		M->RZ_CC     := Replicate("z", GetSx3Cache("RA_CC", "X3_TAMANHO"))
		If lItemClVl
			M->RZ_ITEM   := "zzzzzzzzz"
			M->RZ_CLVL   := "zzzzzzzzz"
		EndIf
	Endif
	
	For nCon := 1 To 3
		If nConta <= Len(aArray[nCon])
			If nTipo == 4
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//| Testa chave para os casos onde SRV for compartilhado e existir |
				//| cod.de verba iguais para eventos diferentes.                   |
				//| Teste somente necessario no total por Empresa                  |
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				If ! dbSeek(M->RZ_FILIAL + M->RZ_CC + aArray[nCon,nConta,1] + cTpC )
					RecLock("SRZ",.T.,.T.)
				Else
					RecLock("SRZ",.F.,.T.)
				Endif
			Else
				RecLock("SRZ",.T.)
			Endif
			SRZ->RZ_FILIAL  := M->RZ_FILIAL
			If cPaisLoc == "URU" .And. aArray[nCon,nConta,1]== aCodFol[312,1]
				SRZ->RZ_CC		:= cCCCuota
			Else
				SRZ->RZ_CC      := M->RZ_CC
			Endif
			SRZ->RZ_PD      := aArray[nCon,nConta,1] // usa o Controlador
			SRZ->RZ_HRS     := aArray[nCon,nConta,2]
			SRZ->RZ_VAL     := aArray[nCon,nConta,3]
			SRZ->RZ_OCORREN := aArray[nCon,nConta,5]
			SRZ->RZ_TPC     := cTpC
			SRZ->RZ_TIPO    := If(nRelat==4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.),"13","FL")
			If Type("SRZ->RZ_MAT") # "U"
				SRZ->RZ_MAT     := cMat
			Endif
			If cPaisLoc == "DOM"
				SRZ->RZ_SEMANA := cSemana
			Endif
			If lItemClVl
				SRZ->RZ_ITEM	:= aArray[nCon,nConta,6]
				SRZ->RZ_CLVL	:= aArray[nCon,nConta,7]
			Endif
			
			MsUnlock()
		Endif
	Next nCon
Next nConta

If nTipo <> 1
	RecLock("SRZ",.T.)
	If nTipo == 2
		SRZ->RZ_FILIAL  := cFilAnterior
		SRZ->RZ_CC      := cCcAnt
		SRZ->RZ_OCORREN := nCinss
		If lItemClVl
			SRZ->RZ_ITEM   := cItAnt
			SRZ->RZ_CLVL   := cClAnt
		EndIf
	Elseif nTipo == 3
		SRZ->RZ_FILIAL  := cFilAnterior
		SRZ->RZ_CC      := Replicate("z", GetSx3Cache("RA_CC", "X3_TAMANHO"))
		SRZ->RZ_OCORREN := nFinss
		If lItemClVl
			SRZ->RZ_ITEM   := "zzzzzzzzz"
			SRZ->RZ_CLVL   := "zzzzzzzzz"
		EndIf
	Elseif nTipo == 4
		SRZ->RZ_FILIAL  := Replicate("z", FWGETTAMFILIAL)
		SRZ->RZ_CC      := Replicate("z", GetSx3Cache("RA_CC", "X3_TAMANHO"))
		SRZ->RZ_OCORREN := nEinss
		If lItemClVl
			SRZ->RZ_ITEM   := "zzzzzzzzz"
			SRZ->RZ_CLVL   := "zzzzzzzzz"
		EndIf
	Endif
	SRZ->RZ_PD   := "zzz"
	SRZ->RZ_TPC  := cTpC					  // grava tipo de contrato
	SRZ->RZ_TIPO := If(nRelat==4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.),"13","FL") // grava tipo de lacto contabil
	If TYPE("SRZ->RZ_MAT") # "U"
		SRZ->RZ_MAT  := cMat
	Endif
	If cPaisLoc == "DOM"
		SRZ->RZ_SEMANA := cSemana
	Endif
	MsUnlock()
Endif
dbSelectArea( "SRA" )
Return Nil

*------------------------------------------*
Static Function fCalcInss(cTipo,cFil,cCusto,aTercCat15,nDedResEx, nDedProLab)
*------------------------------------------*
Local nValBas  	:= 0.00
Local nValAut  	:= 0.00
Local nValPro  	:= 0.00
Local nValCus  	:= 0.00
Local nPercPro 	:= 0.00
Local nPercAut 	:= 0.00
Local lCct     	:= If (cCusto # Nil,.T.,.F.)
Local nPercFPAS	:=0
Local nBasePis 	:= 0.00
Local nValPis  	:= 0.00
Local nPerc
Local nx		:= 0
Local nBaseEmp	:= 0
Local nBasePro	:= 0
Local nValTerc15:= 0.00
Local lTercCat15:= .F.

DEFAULT nDedResEx := 0.00
DEFAULT nDedProLab:= 0
DEFAULT aTercCat15	:= {}

If !Empty( aTercCat15 )
	lTercCat15 := aTercCat15[1]
	nValTerc15 := aTercCat15[2]
EndIf

// Verifica o % de Acidente do C.Custo
If lCct
	dbSelectArea("SI3")
	If ( cFil # Nil .And. cFilial == Space(FWGETTAMFILIAL) ) .Or. cFil == Nil
		cFil := cFilial
	Endif
	nPercFPAS := 0
	If dbSeek( cFil + cCusto )
		nPercFPAS    := SI3->I3_PERFPAS / 100
	Endif
	
	If nPercFPAS > 0
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Deducao do percentual pago por convenios                    ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		nDed := 0
		For nPerc = 9 TO 19
			nDed += aInssEmp[nPerc,Val(cTpc)]
		Next nPerc
		
		nDed += aInssEmp[22,Val(cTpc)]
		nDed += aInssEmp[23,Val(cTpc)]
		nDed += fP15Terc(cCusto,aGPSPer,"*") //Deduzir o % de terceiros do parametro 15
		
		nPercFPAS -= nDed
	Endif
	
Endif
//-- Montar a Base Total de Inss
If cTipo == "1"
	aEval(aFilB,{ |x| nValBas += If ( X[1]$ cContribuicao ,x[3],0.00) })
Else
	aEval(aCcB,{ |x| nValBas += If ( X[1]$ cContribuicao ,x[3],0.00) })
EndIf

//-- Deduz da base de INSS o valor referente a Pro-labore
IF  nDedProLab > 0.00                             
   	nValBas -=  nDedProLab
Endif

nBaseEmp := nValBas

If len( aMatExt ) >0
	For nX := 1 to len( aMatExt )
		nValBas -=  aMatExt[nX,3]
	Next
EndIf

//-- Deduz da base de INSS o valor referente a Residentes no Exterior
IF  nDedResEx > 0.00
	nValBas -=  nDedResEx
Endif
//--Inss s/Prolabore e Autonomo
If aCodfol[221,1] # Space(3)
	If cTipo == "1"
		aEval(aFilB,{ |x| nValPro += If ( X[1]$ aCodFol[221,1] ,x[3],0.00) })
		aEval(aFilB,{ |x| nBasePro += If ( X[1]$ aCodFol[217,1]+'.'+aCodFol[352,1] ,x[3],0.00) })
	else
		aEval(aCcB,{ |x| nValPro += If ( X[1]$ aCodFol[221,1] ,x[3],0.00) })
		aEval(aCcB,{ |x| nBasePro += If ( X[1]$ aCodFol[217,1]+'.'+aCodFol[352,1] ,x[3],0.00) })
	EndIf
	nPercPro := PosSrv( aCodFol[221,1],cFilAnterior,"RV_PERC",,.F.) / 100
	If nPercPro = 1.00 .Or. (nPercPro = 0.00 .And. aInssemp[1,Val(cTpc)] > 0.00)
		nPercPro := 0.20
	Endif
	nValPro := Round(nValPro * nPercPro,2)
	nValBas -=  nBasePro
Endif
If aCodFol[225,1] # Space(3)
	If cTipo == "1"
		aEval(aFilB,{ |x| nValAut += If ( X[1]$ aCodfol[225,1] ,x[3],0.00) })
	else
		aEval(aCcB,{ |x| nValAut += If ( X[1]$ aCodfol[225,1] ,x[3],0.00) })
	EndIf
	nPercAut	 := PosSrv( aCodFol[225,1],cFilAnterior,"RV_PERC",,.F.) / 100
	If nPercAut = 1.00 .Or. (nPercAut = 0.00 .And. aInssemp[1,Val(cTpc)] > 0.00)
		nPercAut := 0.20
	Endif
	nValAut := Round(nValAut * nPercAut,2)
Endif
//--Gravar Inss Empresa Sobre Pro-Labore/Autonomo
If nValAut+nValPro > 0
	fSomaInss(cTipo,aCodFol[148,1],nValAut+nValPro )  // Inss Emp.
Endif

//-- Montar Base de Calculo do Pis Empresa
If aCodFol[229,1] # Space(3)
	aEval(aCcP,{ |x| nBasePis += If ( PosSrv(X[1],cFilAnterior,"RV_PIS",,.F.)=="S",x[3],0.00) })
	aEval(aCcB,{ |x| nBasePis += If ( PosSrv(X[1],cFilAnterior,"RV_PIS",,.F.)=="S" .and. PosSrv(X[1],cFilAnterior,"RV_TIPOCOD",,.F.)=="3",x[3],0.00) } )
	aEval(aCcD,{ |x| nBasePis -= If ( PosSrv(X[1],cFilAnterior,"RV_PIS",,.F.)=="S",x[3],0.00) })
	If nOrdem == 2 .or. nOrdem == 3  //Ordem de Matricula e Nome
		aEval(aFilP,{ |x| nBasePis += If ( PosSrv(X[1],cFilAnterior,"RV_PIS",,.F.)=="S",x[3],0.00) })
		aEval(aFilB,{ |x| nBasePis += If ( PosSrv(X[1],cFilAnterior,"RV_PIS",,.F.)=="S" .and. PosSrv(X[1],cFilAnterior,"RV_TIPOCOD",,.F.)=="3",x[3],0.00) } )
		aEval(aFilD,{ |x| nBasePis -= If ( PosSrv(X[1],cFilAnterior,"RV_PIS",,.F.)=="S",x[3],0.00) })
	EndIf	
	If nBasePis > 0
		nPercPis  := PosSrv( aCodFol[229,1],cFilAnterior,"RV_PERC",,.F.) / 100
		nValPis   := nBasePis * nPercPis
	Endif
	//--Gerar Base e Valor Pis Empresa
	If nValPis > 0
		fSomaInss(cTipo,aCodFol[223,1],nBasePis)
		If aCodFol[229,1] # Space(3)
			fSomaInss(cTipo,aCodFol[229,1],nValPis)
		Endif
	Endif
Endif

//-- Calcular Inss Empresa
If nValBas > 0.00 .or. nBaseEmp > 0.00
	fSomaInss(cTipo,aCodFol[148,1],Round(nBaseEmp * aInssemp[1,Val(cTpc)], MsDecimais(1)) )  // Inss Emp.
	fSomaInss(cTipo,aCodFol[149,1],Round(nValBas * If (nPercFPAS > 0, nPercFPAS ,aInssemp[2,Val(cTpc)]),2)  )  // Terceiros
	//	fSomaInss(cTipo,aCodFol[150,1],Round(nValBas * If (lCct,aInssEmp[21,Val(cTpc)],aInssEmp[3,Val(cTpc)]),2) )  // Ac.Trab.
	fSomaInss(cTipo,aCodFol[204,1],Round(nValBas * (aInssemp[09,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[204,1])),2)  ) // Sal.Educ.
	fSomaInss(cTipo,aCodFol[184,1],Round(nValBas * (aInssemp[10,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[184,1])),2) )  // Incra
	fSomaInss(cTipo,aCodFol[185,1],Round(nValBas * (aInssemp[11,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[185,1])),2) )  // Senai
	fSomaInss(cTipo,aCodFol[186,1],Round(nValBas * (aInssemp[12,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[186,1])),2) )  // Sesi
	fSomaInss(cTipo,aCodFol[187,1],Round(nValBas * (aInssemp[13,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[187,1])),2) )  // Senac
	fSomaInss(cTipo,aCodFol[188,1],Round(nValBas * (aInssemp[14,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[188,1])),2) )  // Sesc
	fSomaInss(cTipo,aCodFol[189,1],Round(nValBas * (aInssemp[15,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[189,1])),2) )  // Sebrae
	fSomaInss(cTipo,aCodFol[190,1],Round(nValBas * (aInssemp[16,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[190,1])),2) )  // Dpc
	fSomaInss(cTipo,aCodFol[191,1],Round(nValBas * (aInssemp[17,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[191,1])),2) )  // Faer
	fSomaInss(cTipo,aCodFol[192,1],Round(nValBas * (aInssemp[18,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[192,1])),2) )  // Senab
	fSomaInss(cTipo,aCodFol[193,1],Round(nValBas * (aInssemp[19,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[193,1])),2) )  // Seconc
	fSomaInss(cTipo,aCodFol[200,1],Round(nValBas * (aInssemp[22,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[200,1])),2) )  // Sest
	fSomaInss(cTipo,aCodFol[201,1],Round(nValBas * (aInssemp[23,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[201,1])),2) )  // Senat
	fSomaInss(cTipo,aCodFol[782,1],Round(nValBas * (aInssemp[26,Val(cTpc)]+fP15Terc(cCusto,aGPSPer,aCodFol[782,1])),2) )  // Sescoop
ElseIf lTercCat15
	fSomaInss(cTipo,aCodFol[149,1],nValTerc15)  // Terceiros
Endif

// Montar Base Para Provisao Simplificada Ferias /  13o / Rescisao
aEval(aCcP,{ |x| nValCus += If ( PosSrv( x[1],cFilAnterior,"RV_CUSTO",,.F.)='S',x[3],0.00) })
aEval(aCcD,{ |x| nValCus -= If ( PosSrv( x[1],cFilAnterior,"RV_CUSTO",,.F.)='S',x[3],0.00) })
aEval(aCcB,{ |x| nValCus += If ( PosSrv( x[1],cFilAnterior,"RV_CUSTO",,.F.)='S',x[3],0.00) })

// Calcular Provisao Simplificada
If nValCus > 0.00
	fSomaInss(cTipo,aCodFol[194,1],nValCus * aInssemp[6,Val(cTpc)] )  // Prov. Ferias
	fSomaInss(cTipo,aCodFol[195,1],nValCus * aInssemp[5,Val(cTpc)] )  // Prov. 13o.
	fSomaInss(cTipo,aCodFol[196,1],nValCus * aInssemp[20,Val(cTpc)] )  // Prov. Rescisao
Endif
Return

*-----------------------------------------*
Static Function fSomaInss(cTipo,cCod,nVal2)
*-----------------------------------------*
If cCod # Space(3) .And. nVal2 # 0
	If cTipo = "2"
		// Array Centro de Custo
		nRet := aScan( aCcB,{|X| x[1] == cCod } )   // Testa se ja existe
		If nRet == 0
			Aadd(aCcB,{cCod,0.00,nVal2,0.00,1,If(lItemClVl,cItAnt,""),If(lItemClVl,cClAnt,"")})      // se nao cria elemento
		Else
			aCcB[nRet,3] += nVal2
			aCcB[nRet,5] ++
		Endif
	Endif
	If cTipo = "2" .Or. cTipo = "1"
		//-- Array Filial
		nRet := aScan( aFilB,{|X| x[1] == cCod } )   // Testa se ja existe
		If nRet == 0
			Aadd(aFilB,{cCod,0.00,nVal2,0.00,1,If(lItemClVl,cItAnt,""),If(lItemClVl,cClAnt,"")})      // se nao cria elemento
			
			// Tratamento para Gestao Corporativa
			If lCorpManage
				If lEmpFil
					Aadd(aEmpFilB,{cCod,0.00,nVal2,0.00,1,If(lItemClVl,cItAnt,""),If(lItemClVl,cClAnt,"")})      // se nao cria elemento
				EndIf
				If lUniNeg
					Aadd(aUnNegB,{cCod,0.00,nVal2,0.00,1,If(lItemClVl,cItAnt,""),If(lItemClVl,cClAnt,"")})      // se nao cria elemento
				EndIf
			EndIf
			
		Else
			aFilB[nRet,3] += nVal2
			aFilB[nRet,5] ++
			
			// Tratamento para Gestao Corporativa
			If lCorpManage
				If lEmpFil
					aEmpFilB[nRet,3] += nVal2
					aEmpFilB[nRet,5] ++
				EndIf
				If lUniNeg
					aUnNegB[nRet,3] += nVal2
					aUnNegB[nRet,5] ++
				EndIf
			EndIf
		Endif
		//-- Array Empresa
		nRet := aScan( aEmpB,{|X| x[1] == cCod } )   // Testa se ja existe
		If nRet == 0
			Aadd(aEmpB,{cCod,0.00,nVal2,0.00,1,If(lItemClVl,cItAnt,""),If(lItemClVl,cClAnt,"")})      // se nao cria elemento
		Else
			aEmpB[nRet,3] += nVal2
			aEmpB[nRet,5] ++
		Endif
	Endif
Endif
Return

*--------------------------------------*
Static Function fSomaNiv(aMatriz,cVerba,nHorCc,nValCc,nParCc,nQtdCc)
*--------------------------------------*
// 1- Matriz onde os dados estao sendo armazenados
// 2- elemrnto a ser somado

Local nRet
nRet := Ascan( aMatriz,{|X| x[1] == cVerba } )   // Testa se ja existe
If	nRet == 0
	Aadd (aMatriz,{cVerba,nHorCc,nValCc,nParCc,nQtdCc})  // se nao cria elemento
Else
	aMatriz[nRet,2] += nHorCc                   // se ja so adiciona
	aMatriz[nRet,3] += nValCc
	aMatriz[nRet,4] += nParCc
	aMatriz[nRet,5] += nQtdCc
Endif
Return Nil

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Funcao para Escolher o Arquivo Mensal                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
*--------------------------------*
Static Function fArquivoRC()
*--------------------------------*
Local MvRet,ni
Local nOpcao := 0, nOk := 2
Local oDlg, oWnd, oListbox
Local cVarq
Local nPosLis := 1
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aButtons		:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }

nLin1   := .5
nCol1   := 2
cFiltro := "RC*" + GetDBExtension()          //Filtro na procura do arquivo no Windows
cPesq   := "SRC"              //Arquivo de pesquisa no SX2
cPath   := ""
#IFDEF TOP
	Private aTables := {}
	Private oOk   := LoadBitmap( GetResources(), "LBOK" )  //Botao OK
	Private oNo   := LoadBitmap( GetResources(), "LBNO" )  //Botao CANCEL
#ELSE
	cAlias := Alias()
	dbSelectArea( "SX2" )
	dbSeek(cPesq)
	cPath := TRIM(Sx2->X2_PATH)
#ENDIF

MvRet:=Alltrim(ReadVar())      // Carrega Nome da Variavel do Get em Questao

#IFDEF TOP
	USE TOP_FILES ALIAS "TOP" VIA "TOPCONN" SHARED NEW
	nTables := 0
	While !Eof()
		If SubS(FNAMF1,1,4) # "TOP_" .AND. SubS(FNAMF1,1,2) == "RC"
			nTables++
			If nTables < 4096
				AADD(aTables,FNAMF1)
			Else
				Alert("Too many tables.","Attention")
				Exit
			Endif
		Endif
		dbSkip()
	EndDo
	dbCloseArea()
	ASORT(aTables,,, { |x, y| x > y })
	If Len(aTables) # 0
		/*
		⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		≥ Monta as Dimensoes dos Objetos         					   ≥
		¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
		aAdvSize		:= MsAdvSize()
		aAdvSize[5]	:=	(aAdvSize[5]/100) * 62	//horizontal
		aAdvSize[6]	:=  (aAdvSize[6]/100) * 52	//Vertical
		aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
		aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
		aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
		aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*60), (((aObjSize[1,4])/100)*50) }	//1,3 Vertical /1,4 Horizontal
		
		DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0065 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
		
		@ nLin1,nCol1 LISTBOX oListBox VAR cVarQ Fields HEADER STR0064 SIZE aAdvSize[6]-20, aAdvSize[5]-20; //102,60 ;
		ON DBLCLICK (nOk := 1,oDlg:End()) ENABLE OF oDlg
		oListBox:SetArray(aTables)
		oListBox:bLine := { ||{aTables[oListBox:nAt]}}
		
		bSet15		:= { || (nOk := 1,nPosLis:=oListBox:nAt,oDlg:End()) }
		bSet24		:= { || oDlg:End() }
		
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , NIL , aButtons )
		
		If nOk == 1
			&MvRet := aTables[nPosLis]
		Else
			&MvRet := SPACE(30)  // Devolve Resultados
		EndIf
		DeleteObject(oOk)
		DeleteObject(oNo)
	Else
		Help(" " , 1 , "GPSARQM" )
		&MvRet := SPACE(30)  // Devolve Resultado
		Return .T.
	EndIf
#ELSE
	If cFiltro == Nil
		oWnd := GetWndDefault()
	Endif
	cFile := cGetFile(cFiltro,OemToAnsi(STR0065) ) //"Selecione o Arquivo"
	If Empty(cFile)
		Return(.F.)
	Elseif Len(Alltrim(cFile)) > 30
		Help(" " , 1 , "GP140TAMAN" )
	Endif
	&MvRet := cFile+SPACE(30-LEN(cFile))
	If oWnd != Nil
		GetdRefresh()
	Endif
#ENDIF

Return .T.

**************************************
Static Function fCalcAci(aFunB,aFunP,cFil)
**************************************
Local nBasAci  := 0
Local nValAci  := 0
Local lPercSRA := .F.
Local lProlab  := .F.

//-- Calculo do % Acid. de Trabalho Por Funcionario / C.Custo ou Filial
nPercAci := aInssEmp[3,Val(cTpc)]  //-- Ac.Trab.
If Type("SRA->RA_PERCSAT") # "U" .And. ( cSRATmp )->RA_PERCSAT > 0
	nPercAci := ( cSRATmp )->RA_PERCSAT / 100
	lPercSRA := .T.
Else
	//-- Verifica o % de Acidente do C.Custo
	dbSelectArea("SI3")
	If ( cFil # Nil .And. cFilial == Space(FWGETTAMFILIAL) ) .Or. cFil == Nil
		cFil := cFilial
	Endif
	If dbSeek( cFil + cCCto ) .And. SI3->I3_PercAci > 0
		nPercAci := SI3->I3_PercAci / 100
	Endif
Endif

//--Montar a Base Total de Inss
If ( cSRATmp )->RA_CATFUNC $ "P*A" .And. lPercSRA
	aEval(aFunP,{ |x| nBasAci += If ( X[1]$ cContrProAuto ,x[3],0.00) })
Else
    //-- Para Pro-labore sem % de Acidente no SRA
    //-- Retira a base de dif de dissidio para nao calcular o %Acidente
	lProlab := (  ( cSRATmp )->RA_CATFUNC $ "P" .And. !lPercSRA )
	aEval(aFunB,{ |x| nBasAci += If ( X[1]$ cContribuicao .and. ( If( X[1]$+aCodFol[338,1]+"."+aCodFol[399,1], !lProLab,.T. ) ) ,x[3],0.00) })
EndIf
nValAci := Round(nBasAci * nPercAci,2)

If nValAci # 0
	fSoma(@aFunB,"C",aCodFol[150,1],nValAci)
	fSoma(@aCcB ,"C",aCodFol[150,1],nValAci)
	fSoma(@aFilB,"C",aCodFol[150,1],nValAci)
	fSoma(@aEmpB,"C",aCodFol[150,1],nValAci)
	
	// Tratamento para Gestao Corporativa
	If lCorpManage
		If lEmpFil
			fSoma(@aEmpFilB,"C",aCodFol[150,1],nValAci)
		EndIf
		If lUniNeg
			fSoma(@aUnNegB,"C",aCodFol[150,1],nValAci)
		EndIf
	EndIf
Endif

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fBuscaSlr ≥ Autor ≥ R.H. - Marina         ≥ Data ≥ 14.01.00 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Verifica se houve aumento salarial em Movimentos Anteriores≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ fBuscaSlr(Filial,Matricula,Data)                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fBuscaSlr(nValSal,cAnoMesRef)
Local cAlias := Alias()

dbSelectArea("SR3")
If dbSeek(SRA->RA_FILIAL + SRA->RA_MAT)
	While !Eof() .And. SR3->R3_FILIAL+SR3->R3_MAT == SRA->RA_FILIAL+SRA->RA_MAT .And.;
		MesAno(SR3->R3_DATA) <= cAnoMesRef
		nValSal := SR3->R3_VALOR
		dbSkip()
	Enddo
EndIf
dbSelectArea(cAlias)
Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fImpGerFol≥ Autor ≥ R.H.                  ≥ Data ≥ 14.01.00 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Imprime a folha ou gera o arquivo SRZ.                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ 	fImpGerFol(lEnd,cAnoMesRef)                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fImpGerFol(lEnd,cAnoMesRef,cArqSRC)
Local lInssFun    := .F.
Local aFunP       := {}
Local aFunD   	  := {}
Local aFunB   	  := {}
Local aCodBenef   := {}
Local cBuscaSRA   := ""
Local cBuscaSRI   := ""
Local cAcessaSRA  := &("{ || " + ChkRH("GPER040","SRA","2") + "}")
Local cAcessaSRC  := &("{ || " + ChkRH("GPER040","SRC","2") + "}")
Local cAcessaSRI  := &("{ || " + ChkRH("GPER040","SRI","2") + "}")

Local cAcessaRHH  := IIF( nRelat == 5, &("{ || " + ChkRH("GPER040","RHH","2") + "}"), "" )

Local cTipAfas    := " "
Local dDtAfas
Local dDtRet
Local dDtPesqAf
Local lCotFun	  := .F.
Local lFuncAtivo  := .F.
Local nx		  := 0
Local nCpoQry	  := 0
Local lTodosSRA  := .F.
Local nPosItem
Local nPosClvl
Local nPosM		  := 0
Local cAcessaArq  := ChkRH("GPER040","SRA","2")
Local lTodosCpos  := !(cAcessaArq==".T.")
Local lGetSRG	  := .F.

// Blocos para identificar tipo da verba (1-Provento,2-Desconto,3-Base) dos lancamentos do SRC
Local bSRC1		:= &('{ || If( lExeQry, ( cSRCTmp )->RV_TIPOCOD == "1", SRV->RV_TIPOCOD == "1" ) }')
Local bSRC2		:= &('{ || If( lExeQry, ( cSRCTmp )->RV_TIPOCOD == "2", SRV->RV_TIPOCOD == "2" ) }')
Local bSRC3		:= &('{ || If( lExeQry, ( cSRCTmp )->RV_TIPOCOD == "3", SRV->RV_TIPOCOD == "3" ) }')
Local bSRC4		:= &('{ || If( lExeQry, ( cSRCTmp )->RV_ADIANTA == "S", SRV->RV_ADIANTA == "S" ) }')

// Blocos para identificar tipo da verba (1-Provento,2-Desconto,3-Base) dos lancamentos do SRI
Local bSRI1		:= &('{ || If( lExeQry, ( cSRITmp )->RV_TIPOCOD == "1", SRV->RV_TIPOCOD == "1" ) }')
Local bSRI2		:= &('{ || If( lExeQry, ( cSRITmp )->RV_TIPOCOD == "2", SRV->RV_TIPOCOD == "2" ) }')
Local bSRI3		:= &('{ || If( lExeQry, ( cSRITmp )->RV_TIPOCOD == "3", SRV->RV_TIPOCOD == "3" ) }')

// Blocos para identificar tipo da verba (1-Provento,2-Desconto,3-Base) de dissidio da RHH
Local bRHH1		:= &( '{ || If( lExeQry, ( cRHHTmp )->RV_TIPOCOD == "1", SRV->RV_TIPOCOD == "1" ) }' )
Local bRHH2		:= &( '{ || If( lExeQry, ( cRHHTmp )->RV_TIPOCOD == "2", SRV->RV_TIPOCOD == "2" ) }' )
Local bRHH3		:= &( '{ || If( lExeQry, ( cRHHTmp )->RV_TIPOCOD == "3", SRV->RV_TIPOCOD == "3" ) }' )

#IFDEF TOP
	Local cMainCpos	:= ""
	Local cSRACpos	:= ""
	Local cSRCCpos	:= ""
	Local cSRICpos	:= ""
	Local cRHHCpos	:= ""
	Local cQuery	:= ""
	local cSelSRA	:= ""
	Local cWhere	:= ""
	Local cAcess	:= ""
	Local cMainOrd	:= ""
	Local cSeekFil	:= ""
	Local cSeekMat	:= ""
	Local cTpcQry	:= ""
	Local nUltDia	:= ""
	Local aSRAStru	:= {}
	Local aSRCStru	:= {}
	Local aSRIStru	:= {}
	Local aRHHStru	:= {}
	Local dDtLim	:= Ctod("//")
	Local dDtIni	:= Ctod("//")
#ENDIF

Private lResExt		:= .F.
Private lProLab		:= .F.
Private aGPSVal := {}
Private aGPSPer := {} // Carrega os percentuais de terceiros do parametro 15
Private aMatExt		:= {} // bases para funcion·rios expatriados
Private aMatProLab	:= {} // bases para Pro-labore
Private lExeQry		:= .F.
Private cMainTmp	:= ""
Private cSRATmp		:= "SRA"
Private cSRCTmp		:= "SRC"
Private cSRITmp		:= "SRI"
Private cRHHTmp		:= "RHH"

#IFDEF TOP
	lExeQry		:= 	!ExeInAs400()
	
	dbSelectArea( "SRA" )
	dbSelectArea( "SRC" )
	dbSelectArea( "SRI" )
	
	aSRAStru	:= SRA->( dbStruct() ) // Monta estrutura do SRA
	aSRCStru	:= SRC->( dbStruct() ) // Monta estrutura do SRC
	aSRIStru	:= SRI->( dbStruct() ) // Monta estrutura do SRI
	
	nFilSRA		:= aScan( aSRAStru, { |x| x[1] == "RA_FILIAL" } )
	nCcSRA		:= aScan( aSRAStru, { |x| x[1] == "RA_CC" } )
	nMatSRA		:= aScan( aSRAStru, { |x| x[1] == "RA_MAT" } )
	nNomeSRA	:= aScan( aSRAStru, { |x| x[1] == "RA_NOME" } )
	
	nFilSRC		:= aScan( aSRCStru, { |x| x[1] == "RC_FILIAL" } )
	nMatSRC		:= aScan( aSRCStru, { |x| x[1] == "RC_MAT" } )
	nPdSRC		:= aScan( aSRCStru, { |x| x[1] == "RC_PD" } )
	nCcSRC		:= aScan( aSRCStru, { |x| x[1] == "RC_CC" } )
	nSemSRC		:= aScan( aSRCStru, { |x| x[1] == "RC_SEMANA" } )
	nSeqSRC		:= aScan( aSRCStru, { |x| x[1] == "RC_SEQ" } )
	
	nFilSRI		:= aScan( aSRIStru, { |x| x[1] == "RI_FILIAL" } )
	nMatSRI		:= aScan( aSRIStru, { |x| x[1] == "RI_MAT" } )
	nPdSRI		:= aScan( aSRIStru, { |x| x[1] == "RI_PD" } )
	nCcSRI		:= aScan( aSRIStru, { |x| x[1] == "RI_CC" } )

	If nRelat == 5
		dbSelectArea( "RHH" )
		aRHHStru	:= RHH->( dbStruct() )	// Monta estrutura do RHH
		nFilRHH		:= aScan( aRHHStru, { |x| x[1] == "RHH_FILIAL"	} )
		nMatRHH		:= aScan( aRHHStru, { |x| x[1] == "RHH_MAT"	} )
		nPdRHH		:= aScan( aRHHStru, { |x| x[1] == "RHH_VERBA"	} )
		nCcRHH		:= aScan( aRHHStru, { |x| x[1] == "RHH_CC"		} )
	EndIf
#ENDIF

If Type( "cRelFil" ) == "U"
	cRelFil := ""
EndIf

If (!Empty( cRelFil ) .or. lTodosCpos) .and. !lGeraSRZ
	lTodosSRA  := .T.
Endif

dbSelectArea( "SRA" )
dbGoTop()

If nOrdem == 1  //Centro Custo
	dbSetOrder( 2 )
	dbSeek(cFilDe + cCcDe + cMatDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT"
	cFim     := cFilAte + cCcAte + cMatAte
	If lExeQry
		If lTodosSRA
			cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nCcSRA))+","+AllTrim(Str(nMatSRA))
		Else
			cMainOrd := "1,2,3"
		EndIf
	EndIf
ElseIf nOrdem == 2   // Matricula
	dbSetOrder( 1 )
	dbSeek(cFilDe + cMatDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_MAT"
	cFim     := cFilAte + cMatAte
	If lExeQry
		If lTodosSRA
			cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nMatSRA))
		Else
			cMainOrd := "1,3"
		EndIf
	EndIf
ElseIf nOrdem == 3 //Nome
	dbSetOrder( 3 )
	dbSeek(cFilDe + cNomDe + cMatDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_NOME + SRA->RA_MAT"
	cFim     := cFilAte + cNomAte + cMatAte
	If lExeQry
		If lTodosSRA
			cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nNomeSRA))+","+AllTrim(Str(nMatSRA))
		Else
			cMainOrd := "1,4,3"
		EndIf
	EndIf
ElseIf nOrdem == 4 .or. nOrdem == 6 // C.Custo Movimento
	If (nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.))
		dbSelectarea("SRI")
		dbSetOrder(2)
		dbSeek(cFilDe + cCcDe + cMatDe,.T.)
		cInicio := "SRI->RI_FILIAL + SRI->RI_CC+ SRI->RI_MAT"
		cFim    := cFilAte + cCcAte + cMatAte
		If lExeQry
			// Independente da ordem dos campos nas tabelas de acordo com os parametros do relatorio, o ORDER BY
			// para C.C. Movto sempre sera 1, 2, 3, pois a montagem da QUERY  e UNION foi feita de maneira FIXA
			// para nao correr riscos na ordem dos campos das tabelas que podem ser modificadas pelo usuario.
			cMainOrd := "1,2,3"
		EndIf
	ElseIf nRelat # 5
		If nOrdem == 4
			dbSelectArea("SRC")
			dbSetOrder( 2 )
			dbSeek(cFilDe + cCcDe + cMatDe,.T.)
			cInicio  := "SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_MAT"
			cFim     := cFilAte + cCcAte + cMatAte
			If lExeQry
				cMainOrd := "1,2,4"	
			EndIf
		Else
			dbSelectArea("SRC")
			dbSetOrder( 2 )
			dbSeek(cFilDe + cCcDe,.T.)
			cInicio  := "SRC->RC_FILIAL + SRC->RC_CC"
			cFim     := cFilAte + cCcAte //+ cMatAte
			If lExeQry
				cMainOrd := "1,2,3"
			EndIf
		EndIf
	Else
		If nOrdem == 4
			dbSelectArea( "RHH" )
			dbSetOrder( 4 )			// RHH_FILIAL + RHH_MESANO + RHH_CC + RHH_MAT + RHH_DATA + RHH_VB + RHH_ITEM + RHH_CLVL
			dbSeek( cFilDe + cAnoMesRef + cCcDe + cMatDe, .T. )
			cInicio  := "RHH->RHH_FILIAL + RHH->RHH_MESANO + RHH->RHH_CC + RHH->RHH_MAT"
			cFim     := cFilAte + cAnoMesRef + cCcAte + cMatAte

			// Independente da ordem dos campos nas tabelas de acordo com os parametros do relatorio, o ORDER BY
			// para C.C. Movto sempre sera 1, 2, 3, pois a montagem da QUERY  e UNION foi feita de maneira FIXA
			// para nao correr riscos na ordem dos campos das tabelas que podem ser modificadas pelo usuario.
			If lExeQry
				cMainOrd := "1,2,3"
			EndIf
		Else
			dbSelectArea( "RHH" )
			dbSetOrder( 4 )
			dbSeek( cFilDe + cAnoMesRef + cCcDe, .T. )
			cInicio  := "RHH->RHH_FILIAL + RHH->RHH_MESANO + RHH->RHH_CC"
			cFim     := cFilAte + cAnoMesRef + cCcAte
			If lExeQry
				cMainOrd := "1,2,3"
			EndIf
		EndIf
	EndIf
ElseIf nOrdem == 5  //Centro Custo + Nome
	dbSetOrder( 8 )
	dbSeek(cFilDe + cCcDe + cNomDe,.T.)
	cInicio  := "SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_NOME"
	cFim     := cFilAte + cCcAte + cNomAte
	If lExeQry
		If lTodosSRA
			cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nCcSRA))+","+AllTrim(Str(nNomeSRA))
		Else
			cMainOrd := "1,2,4"
		EndIf
	EndIf
ElseIf nOrdem == 7 //Centro Custo + item + classe
	
	nPosItem :=  aScan( aSRAStru, { |x| x[1] == "RA_ITEM" } )
	nPosClvl :=  aScan( aSRAStru, { |x| x[1] == "RA_CLVL" } )
                                  
	If nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
		dbSelectarea("SRI")
		dbOrderNickName("SRIITCL1  ")
		dbSeek(cFilDe + cCcDe + Space( TamSX3('RI_ITEM')[1] ) + Space( TamSX3('RI_CLVL')[1] ) + cMatDe,.T.)
		cInicio := "SRI->RI_FILIAL + SRI->RI_CC + SRI->RI_ITEM + SRI->RI_CLVL + SRI->RI_MAT"
		cFim    := cFilAte + cCcAte + Replicate('Z', TamSX3('RI_ITEM')[1] ) + Replicate('Z', TamSX3('RI_CLVL')[1] )  + cMatAte
		If lExeQry
			If lTodosSRA
				cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nCcSRA))+","+ AllTrim(str(nPosItem ) ) + "," + AllTrim(str(nPosclvl ) ) +","+AllTrim(Str(nMatSRA)) //Filial, Centro Custo, Item, Classe, Matricula
			Else
				cMainOrd := "1,2,20,21,3"
			EndIf
		EndIf
	ElseIf nRelat # 5
		dbSelectArea("SRC")
		dbOrderNickName("SRCITCL1  ")
		dbSeek(cFilDe + cCcDe + Space( TamSX3('RC_ITEM')[1] ) + Space( TamSX3('RC_CLVL')[1] ) + cMatDe, .T.)
		cInicio  := "SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_ITEM +  SRC->RC_CLVL + SRC->RC_MAT"
		cFim     := cFilAte + cCcAte + Replicate('Z', TamSX3('RC_ITEM')[1] ) + Replicate('Z', TamSX3('RC_CLVL')[1] ) + cMatAte
		If lExeQry
			If lTodosSRA
				cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nCcSRA))+","+ AllTrim(str(nPosItem ) ) + "," + AllTrim(str(nPosclvl ) ) +","+AllTrim(Str(nMatSRA)) //Filial, Centro Custo, Item, Classe, Matricula
			Else
				cMainOrd := "1,2,21,22,3"
			EndIf
		EndIf
	Else
		dbSelectarea( "RHH" )
		dbSetOrder( 4 )			// RHH_FILIAL + RHH_MESANO + RHH_CC + RHH_ITEM + RHH_CLVL +RHH_MAT + RHH_DATA + RHH_VB
		dbSeek( cFilDe + cAnoMesRef + cCcDe + Space( TamSX3('RI_ITEM')[1] ) + Space( TamSX3('RI_CLVL')[1] ) + cMatDe, .T. )
		cInicio	:= "RHH->RHH_FILIAL + RHH->RHH_MESANO + RHH->RHH_CC + RHH->RHH_ITEM + RHH->RHH_CLVL +RHH->RHH_MAT"
		cFim	:= cFilAte +  cAnoMesRef + cCcAte + Replicate('Z', TamSX3('RHH_ITEM')[1] ) + Replicate('Z', TamSX3('RHH_CLVL')[1] ) + cMatAte
		If lExeQry
			If lTodosSRA
				cMainOrd := AllTrim( Str(nFilSRA))+","+AllTrim(Str(nCcSRA))+","+ AllTrim(str(nPosItem ) ) + "," + AllTrim(str(nPosclvl ) ) +","+AllTrim(Str(nMatSRA)) //Filial, Centro Custo, Item, Classe, Matricula 
			Else	
				cMainOrd := "1,2,20,21,3"
			EndIf	
		EndIf
	EndIf
Endif

dbSelectArea( "SRA" )

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Carrega Regua Processamento	                                 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
#IFDEF TOP
	cAliasTMP := "QNRO"
	BeginSql alias cAliasTMP
		SELECT COUNT(*) as NROREG
		FROM %table:SRA% SRA
		WHERE      SRA.RA_FILIAL BETWEEN %exp:cFilDe% AND %exp:cFilAte%
		AND SRA.RA_MAT    BETWEEN %exp:cMatDe% AND %exp:cMatAte%
		AND SRA.RA_CC     BETWEEN %exp:cCCDe%  AND %exp:cCCAte%
		AND SRA.%notDel%
	EndSql
	
	nRegProc := (cAliasTMP)->(NROREG)
	( cAliasTMP )->( dbCloseArea() )
	If nRelat # 5 .and. lGeraSRZ
		ProcRegua(nRegProc)
	Else
		SetRegua(nRegProc)
	Endif
#ELSE
	If nRelat # 5 .and. lGeraSRZ
		ProcRegua(SRA->(RecCount()))
	Else
		SetRegua(SRA->(RecCount()))
	EndIf
#ENDIF

cFilAnterior := Space(FWGETTAMFILIAL)
cCcAnt  	 := Space(09)

nEnor := nEafa := nEdem := nEfer := nEexc := nEtot := nEadm := 0	// Totalizadores Empresa
nFnor := nFafa := nFdem := nFfer := nFexc := nFtot := nFadm := 0	//               Filial
nCnor := nCafa := nCdem := nCfer := nCexc := nCtot := nCadm := 0	//               Centro Custo
nCinss := nFinss := nEinss := 0										// Totalizador dos func. con ret. Inss
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Estas variaveis nao devem, se declaradas, pois devem ser     ≥
//≥ declaradas na funcao chamadora.(pode ser externa).           ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
nFuncs 		:= 0
aFuncsBSE	:=	{}

If lExeQry
	If lTodosSRA  //Caso utilize filtro, excluir do select os campos tipo MEMO ("M")
		For nx:= 1 to len(aSRAStru)
			If aSRAStru[nx,2] # "M"
				If nx == 1
					cSRACpos += aSRAStru[nx,1]
				else
					cSRACpos += "," + aSRAStru[nx,1]
				EndIf
				
			EndIf
		Next nx
	EndIf
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Preparacao das duas sub-queries (SRC ou SRI).                ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If nRelat == 1 .Or. nRelat == 2 .Or. If(!(cPaisLoc $ "URU|ARG|PAR"),nRelat == 3,.F.)
		
		dbselectArea("SRC")
		
		aEval( aSRCStru, { |x| cSRCCpos	+= x[1] + ", " } ) // Inclui campos do SRI
		cSRCCpos += "RV_TIPOCOD, RV_ADIANTA "
		
	Elseif nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
		
		dbselectArea("SRI")
		
		aEval( aSRIStru, { |x| cSRICpos	+= x[1] + ", " } ) // Inclui campos do SRI
		cSRICpos += "RV_TIPOCOD "
	
	Elseif nRelat == 5

		dbselectArea( "RHH" )

		aEval( aRHHStru, { |x| cRHHCpos += x[1] + ", " } ) // Inclui campos do RHH
		cRHHCpos += "RV_TIPOCOD "
	EndIf
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Preparacao e execucao da query do alias principal            ≥
	//≥ (SRA + (SRC ou SRI ou RHH))                                  ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	For nx := 1 to Len(cTPC1)
		If Substr(cTPC1,nx,1) <> "*"
			If nx > 1
				cTpcQry	  += " OR "
			Endif
			cTpcQry	  += " SRA.RA_TPCONTR = '" + Substr(cTPC1,nx,1) +"'"
		Endif
	Next nx
	
	nUltDia	:= f_UltDia( CTOD( "01/" + Right( cAnoMesRef, 2 ) + "/" + Left( cAnoMesRef, 4 ), "DDMMYY" ) )
	dDtLim	:= Ctod( StrZero( nUltDia, 2 ) + "/" + Right( cAnoMesRef, 2 ) + "/" + Left( cAnoMesRef, 4 ), "DDMMYY" )
	dDtIni	:= Ctod( "01/" + Right( cAnoMesRef, 2 ) + "/" + Left( cAnoMesRef, 4 ), "DDMMYY" )
	
	cMainTmp	:= GetNextAlias()
	cSRATmp		:= cMainTmp
	
	If nOrdem # 4 .And. nOrdem # 6 .And. nOrdem # 7
		If lTodosSRA
			cSelSRA := " SELECT " + cSRACpos
		Else
			cSelSRA := " SELECT RA_FILIAL, RA_CC,RA_MAT, RA_NOME, RA_ADMISSA, RA_CATFUNC, RA_SALARIO, RA_DEPIR, "
			cSelSRA += "RA_DEPSF, RA_PERCADT, RA_HRSMES, RA_DEMISSA,RA_TPCONTR, "
			cSelSRA += If( Type("SRA->RA_NOMECOM") # "U", "RA_NOMECOM", "' ' AS RA_NOMECOM" ) + ", RA_CODFUNC"
			cSelSRA += ", RA_PERCSAT"
			
			If SRA->( FieldPos( "RA_RESEXT" )) # 0
				cSelSRA += ", "
				cSelSRA += Iif( Type("SRA->RA_RESEXT") # "U", "RA_RESEXT", "' ' AS RA_RESEXT" )
			EndIf
		endif
		
		If lItemClVl .and. !lTodosSRA
			cSelSRA += ", RA_ITEM, RA_CLVL "
		Endif
		
		cQuery := cSelSRA
		cQuery += " FROM " + RetSqlName("SRA") + " SRA "
		cQuery += "WHERE	SRA.RA_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte	+ "' AND "
		cQuery += "			SRA.RA_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte	+ "' AND "
		cQuery += "			SRA.RA_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte	+ "' AND "
		
		If nRelat == 4 .Or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
			cQuery += "       EXISTS( SELECT RI_MAT FROM " + cArqSRC + " SRI "
			cQuery += "               WHERE SRI.RI_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "                     SRI.RI_MAT = SRA.RA_MAT AND SRI.D_E_L_E_T_ = ' ' ) AND "
   		ElseIf nRelat # 5
			cQuery += "       EXISTS( SELECT RC_MAT FROM " + cArqSRC + " SRC "
			cQuery += "               WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "                     SRC.RC_MAT = SRA.RA_MAT AND SRC.D_E_L_E_T_ = ' ' ) AND "
   		ElseIf nRelat == 5
			cQuery += "       EXISTS( SELECT RHH_MAT FROM " + cArqSRC + " RHH "
    	    cQuery += "                WHERE RHH.RHH_FILIAL = SRA.RA_FILIAL "
        	cQuery += "                  AND RHH.RHH_MAT = SRA.RA_MAT "
        	cQuery += "                  AND RHH.D_E_L_E_T_ = ' ' ) AND "
		Endif
		
		cQuery += " SRA.D_E_L_E_T_ = ' ' AND "
		cQuery += "( " + cTpcQry + " ) "
		
		cQuery += " UNION "
		cQuery += cSelSRA
		cQuery += " FROM " +  RetSqlName("SR8") + " SR8, " + RetSqlName("SRA") + " SRA "
		cQuery += "WHERE SR8.R8_FILIAL = SRA.RA_FILIAL AND "
		cQuery += "SR8.R8_MAT = SRA.RA_MAT AND "
		cQuery += "SRA.RA_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte	+ "' AND "
		cQuery += "SRA.RA_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte	+ "' AND "
		cQuery += "SRA.RA_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte	+ "' AND "
		cQuery += "(R8_DATAINI <= '" + DtoS(dDtLim) + "' AND (R8_DATAFIM >= '" + DtoS(dDtIni) + "' OR R8_DATAFIM = '" + Space(Len(DtoS(SR8->R8_DATAINI))) + "') ) AND "
		
		cQuery += "SR8.D_E_L_E_T_ = ' ' AND "
		cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
		cQuery += "( " + cTpcQry + " ) "
		cQuery += "ORDER BY " + cMainOrd
	Else
		If nRelat # 4 .and. nRelat # 5 .And. If((cPaisLoc $ "URU|ARG|PAR"),nRelat # 3,.T.) 
			cQuery := " SELECT DISTINCT "
			If nOrdem == 4 .or. nOrdem == 7
				cQuery += "SRC.RC_FILIAL, SRC.RC_CC, SRC.RC_MAT, SRA.RA_NOME, "
			Elseif nOrdem == 6	// nova ordem MCE
				cQuery += "SRC.RC_FILIAL, SRC.RC_CC, SRA.RA_NOME,SRA.RA_MAT AS RC_MAT, "
			EndIf
			
			If lTodosSRA  //Todos campos SRA
				cQuery += cSRACpos
			Else
				cQuery += "SRA.RA_ADMISSA, SRA.RA_CATFUNC, SRA.RA_SALARIO, SRA.RA_DEPIR, "
				cQuery += "SRA.RA_DEPSF, SRA.RA_PERCADT, SRA.RA_HRSMES, SRA.RA_DEMISSA, SRA.RA_TPCONTR, "
				cQuery += If(Type("SRA->RA_NOMECOM") # "U" ,"SRA.RA_NOMECOM,","' ' AS RA_NOMECOM,") + " SRA.RA_CODFUNC"
				cQuery += ", SRA.RA_PERCSAT, SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT "
				
				If SRA->( FieldPos( "RA_RESEXT" )) # 0
					cQuery += ", "
					cQuery += If( Type("SRA->RA_RESEXT") # "U", "SRA.RA_RESEXT", "' ' AS RA_RESEXT" )
				EndIf
			EndIf
			
			If nOrdem == 7
				cQuery += ", SRC.RC_ITEM, SRC.RC_CLVL "
			Endif
			
			If lItemClVl .and. !lTodosSRA
				cQuery += ", SRA.RA_ITEM, SRA.RA_CLVL "
			Endif
			
			cQuery += " FROM " + cArqSRC + " SRC, " + RetSqlName("SRA") + " SRA "
			cQuery += "WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND SRC.RC_MAT = SRA.RA_MAT AND "
			cQuery += "SRC.RC_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte	+ "' AND "
			cQuery += "SRC.RC_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte	+ "' AND "
			cQuery += "SRC.RC_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte	+ "' AND "
			cQuery += "SRA.RA_CATFUNC IN ( " + fSqlIN( cCat, 1 ) + " ) AND "
			cQuery += "SRC.D_E_L_E_T_ = ' ' AND "
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
			
			cQuery += "EXISTS(	SELECT RC_MAT "
			cQuery += " FROM " +  cArqSRC + " SRC "
			cQuery += "WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "
			cQuery += "SRC.D_E_L_E_T_ = ' ' AND "
			cQuery += "( " + cTpcQry + " ) ) "
			
			cQuery += " UNION "
			
			//Query para buscar os afastados sem movimento para contagem de funcionarios
			If nOrdem == 4 .or. nOrdem == 7
				cQuery += "SELECT SRA.RA_FILIAL AS RC_FILIAL, SRA.RA_CC AS RC_CC, SRA.RA_MAT AS RC_MAT, SRA.RA_NOME, "
			Elseif nOrdem == 6	// nova ordem MCE
				cQuery += "SELECT SRA.RA_FILIAL AS RC_FILIAL, SRA.RA_CC AS RC_CC, SRA.RA_NOME,SRA.RA_MAT AS RC_MAT, "
			EndIf
			
			If lTodosSRA //todos os campos do SRA
				cQuery += cSRACpos
			Else
				cQuery += "SRA.RA_ADMISSA, SRA.RA_CATFUNC, SRA.RA_SALARIO, SRA.RA_DEPIR, "
				cQuery += "SRA.RA_DEPSF, SRA.RA_PERCADT, SRA.RA_HRSMES, SRA.RA_DEMISSA,SRA.RA_TPCONTR, "
				cQuery += If( Type("SRA->RA_NOMECOM") # "U", "SRA.RA_NOMECOM,", "' ' AS RA_NOMECOM," ) + " SRA.RA_CODFUNC"
				cQuery += ", SRA.RA_PERCSAT, SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT "
				
				If SRA->( FieldPos( "RA_RESEXT" )) # 0
					cQuery += ", "
					cQuery += If( Type("SRA->RA_RESEXT") # "U", "SRA.RA_RESEXT", "' ' AS RA_RESEXT" )
				EndIf
			EndIf
			
			If nOrdem == 7
				cQuery += ", SRA.RA_ITEM AS RC_ITEM, SRA.RA_CLVL AS RC_CLVL "
			Endif
			
			If lItemClVl .and. !lTodosSRA
				cQuery += ", SRA.RA_ITEM, SRA.RA_CLVL "
			Endif
			
			cQuery += " FROM " +  RetSqlName("SR8") + " SR8, " + RetSqlName("SRA") + " SRA "
			cQuery += "WHERE SR8.R8_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "SR8.R8_MAT = SRA.RA_MAT AND "
			cQuery += "SRA.RA_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' AND "
			cQuery += "SRA.RA_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte + "' AND "
			cQuery += "SRA.RA_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte  + "' AND "
			cQuery += "(R8_DATAINI <= '" + DtoS(dDtLim) + "' AND (R8_DATAFIM >= '" + DtoS(dDtIni) + "' OR R8_DATAFIM = '" + Space(Len(DtoS(SR8->R8_DATAINI))) + "') ) AND "
			cQuery += "SR8.D_E_L_E_T_ = ' ' AND "
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
			
			cQuery += "NOT EXISTS( SELECT RC_MAT "
			cQuery += " FROM " +  cArqSRC + " SRC "
			cQuery += "WHERE SRC.RC_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
			cQuery += "SRC.D_E_L_E_T_ = ' ' ) AND "
			
			
			cQuery += "( " + cTpcQry + " ) "
			cQuery += "ORDER BY " + cMainOrd
			
		ElseIf nRelat # 5
			
			cQuery := " SELECT DISTINCT "
			cQuery += "RI_FILIAL, RI_CC, RI_MAT, "
			
			If lTodosSRA //Todos campos SRA
				cQuery += cSRACpos
			Else
				cQuery += "SRA.RA_NOME, SRA.RA_ADMISSA, SRA.RA_CATFUNC, SRA.RA_SALARIO, SRA.RA_DEPIR,  "
				cQuery += "SRA.RA_DEPSF, SRA.RA_PERCADT, SRA.RA_HRSMES,SRA.RA_DEMISSA, SRA.RA_TPCONTR, "
				cQuery += If(Type("SRA->RA_NOMECOM") # "U" ,"SRA.RA_NOMECOM,","' ' AS RA_NOMECOM,")+ " SRA.RA_CODFUNC"
				cQuery += ",SRA.RA_PERCSAT, SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT "
			EndIf
			
			If nOrdem == 7
				cQuery += ", RI_ITEM, RI_CLVL "
			Endif
			
			If lItemClVl .and. !lTodosSRA
				cQuery += ", SRA.RA_ITEM, SRA.RA_CLVL "
			Endif
			
			cQuery += " FROM " + cArqSRC + " SRI, " + RetSqlName("SRA") + " SRA "
			cQuery += "WHERE SRI.RI_FILIAL = SRA.RA_FILIAL AND SRI.RI_MAT = SRA.RA_MAT AND "
			cQuery += "SRI.RI_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' AND "
			cQuery += "SRI.RI_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte + "' AND "
			cQuery += "SRI.RI_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte  + "' AND "
			cQuery += "SRI.D_E_L_E_T_ = ' ' AND "
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
			
			
			cQuery += "( " + cTpcQry + " ) "
			
			cQuery += " UNION "
			If lTodosSRA  //Todos campos do SRA
				cQuery += " SELECT SRA.RA_FILIAL AS RI_FILIAL, SRA.RA_CC AS RI_CC, SRA.RA_MAT AS RI_MAT, "
				cQuery += cSRACpos
			Else
				cQuery += " SELECT RA_FILIAL AS RI_FILIAL, RA_CC AS RI_CC, RA_MAT AS RI_MAT, "
				cQuery += "SRA.RA_NOME, SRA.RA_ADMISSA, SRA.RA_CATFUNC, SRA.RA_SALARIO, SRA.RA_DEPIR, "
				cQuery += "SRA.RA_DEPSF, SRA.RA_PERCADT, SRA.RA_HRSMES, SRA.RA_DEMISSA,SRA.RA_TPCONTR, "
				cQuery += If(Type("SRA->RA_NOMECOM") # "U" ,"SRA.RA_NOMECOM,","' ' AS RA_NOMECOM,")+ " SRA.RA_CODFUNC"
				cQuery += ", SRA.RA_PERCSAT, SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT "
			EndIf
			
			If nOrdem == 7
				cQuery += ", SRA.RA_ITEM AS RI_ITEM, SRA.RA_CLVL AS RI_CLVL "
			Endif
			
			If lItemClVl .and. !lTodosSRA
				cQuery += ", SRA.RA_ITEM, SRA.RA_CLVL "
			Endif
			
			cQuery += " FROM " +  RetSqlName("SR8") + " SR8, " + RetSqlName("SRA") + " SRA "
			cQuery += "WHERE SR8.R8_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "SR8.R8_MAT = SRA.RA_MAT AND "
			cQuery += "SRA.RA_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' AND "
			cQuery += "SRA.RA_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte + "' AND "
			cQuery += "SRA.RA_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte  + "' AND "
			cQuery += "(R8_DATAINI <= '" + DtoS(dDtLim) + "' AND (R8_DATAFIM >= '" + DtoS(dDtIni) + "' OR R8_DATAFIM = '" + Space(Len(DtoS(SR8->R8_DATAINI))) + "') ) AND "
			cQuery += "SR8.D_E_L_E_T_ = ' ' AND "
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
			
			cQuery += "NOT EXISTS( SELECT RI_MAT "
			cQuery += " FROM " +  cArqSRC + " SRI "
			cQuery += "WHERE SRI.RI_FILIAL = SRA.RA_FILIAL AND "
			cQuery += "SRI.RI_MAT = SRA.RA_MAT AND "
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "
			cQuery += "SRI.D_E_L_E_T_ = ' ' ) AND "
			
			
			cQuery += "( " + cTpcQry + " ) "
			cQuery += "ORDER BY " + cMainOrd

		Else
            // Query para impressao da Folha de Dissidio
	     	cQuery := " SELECT DISTINCT "
	       	cQuery += "RHH_FILIAL, RHH_CC, RHH_MAT, "

			If lTodosSRA	//Todos campos SRA
				cQuery += cSRACpos
        	Else
				cQuery += "SRA.RA_NOME, SRA.RA_ADMISSA, SRA.RA_CATFUNC, SRA.RA_SALARIO, SRA.RA_DEPIR,  "
				cQuery += "SRA.RA_DEPSF, SRA.RA_PERCADT, SRA.RA_HRSMES, SRA.RA_DEMISSA, SRA.RA_TPCONTR, "
				cQuery += If( Type("SRA->RA_NOMECOM") # "U", "SRA.RA_NOMECOM,","' ' AS RA_NOMECOM,")+ " SRA.RA_CODFUNC"
				cQuery += ", SRA.RA_PERCSAT, SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT "
            EndIf

			If nOrdem == 7
				cQuery += ", RHH_ITEM, RHH_CLVL "
			Endif

	       	If lTemItemRA .And. lTemClVlRA .and. !lTodosSRA
				cQuery += ", SRA.RA_ITEM, SRA.RA_CLVL "
			Endif

	       	cQuery += " FROM " + cArqSRC + " RHH, " + RetSqlName("SRA") + " SRA "
	        cQuery += "WHERE RHH.RHH_FILIAL = SRA.RA_FILIAL AND RHH.RHH_MAT = SRA.RA_MAT "
	        cQuery += "  AND RHH.RHH_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' "
	        cQuery += "  AND RHH.RHH_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte + "' "
	        cQuery += "  AND RHH.RHH_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte  + "' "
			cQuery += "  AND RHH.D_E_L_E_T_ = ' ' "
			cQuery += "  AND SRA.D_E_L_E_T_ = ' ' AND "

			cQuery += "( " + cTpcQry + " ) "

	        cQuery += " UNION "

	        If lTodosSRA  //Todos campos do SRA
				cQuery += " SELECT SRA.RA_FILIAL AS RHH_FILIAL, SRA.RA_CC AS RHH_CC, SRA.RA_MAT AS RHH_MAT, "
				cQuery += cSRACpos
	        Else
				cQuery += " SELECT RA_FILIAL AS RHH_FILIAL, RA_CC AS RHH_CC, RA_MAT AS RHH_MAT, "
				cQuery += "SRA.RA_NOME, SRA.RA_ADMISSA, SRA.RA_CATFUNC, SRA.RA_SALARIO, SRA.RA_DEPIR, "
				cQuery += "SRA.RA_DEPSF, SRA.RA_PERCADT, SRA.RA_HRSMES, SRA.RA_DEMISSA, SRA.RA_TPCONTR, "
				cQuery += If(Type("SRA->RA_NOMECOM") # "U" ,"SRA.RA_NOMECOM,","' ' AS RA_NOMECOM,")+ " SRA.RA_CODFUNC"
				cQuery += ", SRA.RA_PERCSAT, SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_MAT "
			EndIf	

			If nOrdem == 7
				cQuery += ", SRA.RA_ITEM AS RHH_ITEM, SRA.RA_CLVL AS RHH_CLVL "
			Endif

	       	If lTemItemRA .And. lTemClVlRA .and. !lTodosSRA
				cQuery += ", SRA.RA_ITEM, SRA.RA_CLVL "
			Endif

	   		cQuery += " FROM " +  RetSqlName("SR8") + " SR8, " + RetSqlName("SRA") + " SRA "
			cQuery += "WHERE SR8.R8_FILIAL = SRA.RA_FILIAL "
			cQuery += "  AND SR8.R8_MAT = SRA.RA_MAT "
		    cQuery += "  AND SRA.RA_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' "
	        cQuery += "  AND SRA.RA_MAT    BETWEEN '" + cMatDe + "' AND '" + cMatAte + "' "
	        cQuery += "  AND SRA.RA_CC     BETWEEN '" + cCcDe  + "' AND '" + cCcAte  + "' "
	   		cQuery += "  AND (R8_DATAINI <= '" + DtoS(dDtLim) + "' AND (R8_DATAFIM >= '" + DtoS(dDtIni) + "' OR R8_DATAFIM = '" + Space(Len(DtoS(SR8->R8_DATAINI))) + "') ) "
			cQuery += "  AND SR8.D_E_L_E_T_ = ' ' "
			cQuery += "  AND SRA.D_E_L_E_T_ = ' ' AND "

			cQuery += "NOT EXISTS( SELECT RHH_MAT "
			cQuery += "              FROM " +  cArqSRC + " RHH "
			cQuery += "             WHERE RHH.RHH_FILIAL = SRA.RA_FILIAL "
			cQuery += "               AND RHH.RHH_MAT = SRA.RA_MAT "
			cQuery += "               AND SRA.D_E_L_E_T_ = ' ' "
			cQuery += "               AND RHH.D_E_L_E_T_ = ' ' ) AND "

			cQuery += "( " + cTpcQry + " ) "
	        cQuery += "ORDER BY " + cMainOrd
		Endif
	Endif 

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cMainTmp, .F., .T.)
	
	For nX := 1 To Len(aSRAStru)
		If aSRAStru[nX][2]<>"C"
			TcSetField(cMainTmp,aSRAStru[nX][1],aSRAStru[nX][2],aSRAStru[nX][3],aSRAStru[nX][4])
		EndIf
	Next nX
EndIf

If !lExeQry
	If nOrdem # 4 .AND. nOrdem # 7 .And. nOrdem # 6
		cMainTmp := "SRA"
	Else // Encargos por  C.Custo
		If nRelat ==4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
			cMainTmp := "SRI"
		ElseIf nRelat # 5
			cMainTmp := "SRC"
		Else
			cMainTmp := "RHH"
		EndIf
	Endif
EndIf

dbSelectArea( cMainTmp )
While !( cMainTmp )->( Eof() ) .And. If( lExeQry, .T., &cInicio <= cFim )
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Movimenta Regua de Processamento                             ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If lGeraSRZ
		IncProc()
	Else
		IncRegua()
	EndIf
	
	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
	Endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Restauracao do alias principal nas ordens 4 ou 6             ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If lExeQry .And. ( nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 7 )
		cSRATmp := cMainTmp
	EndIf
	
	If nOrdem == 4 .OR. nOrdem == 6      // Encargos por C.Custo
		
		cItCt := " "
		cClVl := " "
		
		dbSelectArea( "SRA" )
		dbSetOrder( 1 )

		If nRelat == 4 .or. If( cPaisLoc $ "URU|ARG|PAR", nRelat == 3, .F. )
			dbSeek( ( cMainTmp )->RI_FILIAL + ( cMainTmp )->RI_MAT )
			cCcto :=  ( cMainTmp )->RI_CC
		ElseIf nRelat # 5
			dbSeek( ( cMainTmp )->RC_FILIAL + ( cMainTmp )->RC_MAT )
			cCcto :=  ( cMainTmp )->RC_CC
		Else
			dbSeek( ( cMainTmp )->RHH_FILIAL + ( cMainTmp )->RHH_MAT )
			cCcto :=  ( cMainTmp )->RHH_CC
		Endif
		
		If !lExeQry .And. Eof() // Nao encontrou funcionario para o lancamento que esta posicionado
			cCcto := " "
			dbSelectArea( cMainTmp )
			( cMainTmp )->( dbSkip() )
			
			fTestaTotal()
			Loop
		Endif
		
	ElseIf nOrdem == 7      // Encargos por C.Custo + Item + Classe
		
		dbSelectArea( "SRA" )
		dbSetOrder(1)

		If nRelat == 4 .or. If( cPaisLoc $ "URU|ARG|PAR", nRelat == 3, .F. )
			dbSeek( ( cMainTmp )->RI_FILIAL + ( cMainTmp )->RI_MAT )
			cCcto :=  ( cMainTmp )->RI_CC
			cItCt :=  ( cMainTmp )->RI_ITEM
			cClVl :=  ( cMainTmp )->RI_CLVL
		ElseIf nRelat # 5
			dbSeek( ( cMainTmp )->RC_FILIAL + ( cMainTmp )->RC_MAT )
			cCcto :=  ( cMainTmp )->RC_CC
			cItCt :=  ( cMainTmp )->RC_ITEM
			cClVl :=  ( cMainTmp )->RC_CLVL
		Else
			dbSeek( ( cMainTmp )->RHH_FILIAL + ( cMainTmp )->RHH_MAT )
			cCcto :=  ( cMainTmp )->RHH_CC
			cItCt :=  ( cMainTmp )->RHH_ITEM
			cClVl :=  ( cMainTmp )->RHH_CLVL
		Endif
		
		If !lExeQry .And. Eof() // Nao encontrou funcionario para o lancamento que esta posicionado
			cCcto := " "
			cItCt := " "
			cClVl := " "
			dbSelectArea( cMainTmp )
			( cMainTmp )->( dbSkip() )
			
			fTestaTotal()
			Loop
		Endif
	Else
		cCcto :=  ( cMainTmp )->RA_CC
		cItCt :=  ' '
		cClVl :=  ' '
	Endif
	
	If ( cSRATmp )->( FieldPos( "RA_RESEXT" )) # 0 
		lResExt := If(( cSRATmp )->RA_RESEXT == "1", .T., .F. )
	EndIf

	lProLab := If(( cSRATmp )->RA_CATFUNC == "P", .T., .F. )
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Verifica Quebra de Filial                                    ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If ( cSRATmp )->RA_FILIAL # cFilAnterior
		If cPaisloc == "BRA"
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Resgata Valores utilizados na GPS que estao armazenados no Parametro 15 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ	
			fGPSVal(( cSRATmp )->RA_FILIAL, If( nRelat == 4, Left(cAnoMesRef,4)+"13", cAnoMesRef ), @aGPSVal, cTpC )
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Resgata os percentuais de terceiros armazenados no parametro 15			≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			fGPSVal(( cSRATmp )->RA_FILIAL,"999999",@aGPSPer,cTpC)
		Endif

		If cFilAnterior # Space(FWGETTAMFILIAL) .And. ( nOrdem == 4 .or. nOrdem == 7 )
			If lCorpManage
				If lEmpFil
					cEmpFil := ""
				EndIf
				If lUniNeg
					cUniNeg := ""
				EndIf
			EndIf
			fImpFil()    // Totaliza Filial
		Endif
		If !FP_CODFOL(@aCodFol,( cSRATmp )->RA_FILIAL) .Or. !fInfo(@aInfo,( cSRATmp )->RA_FILIAL)
			Exit
		Endif
		If cFilAnterior # Space(FWGETTAMFILIAL) .And. ( nOrdem # 4 .AND. nOrdem # 7 )
			If lCorpManage
				If lEmpFil
					cEmpFil := ""
				EndIf
				If lUniNeg
					cUniNeg := ""
				EndIf
			EndIf
			fImpFil()    // Totaliza Filial
		Endif
		
		cFilAnterior := ( cSRATmp )->RA_FILIAL
		
   	    If cPaisLoc == "BRA" .And. ! fInssEmp( ( cSRATmp )->RA_FILIAL, @aInssEmp,, cAnoMesRef )
			Exit
		Endif
		
		cContribuicao := aCodFol[013,1]+"x"+aCodFol[014,1]+"x"+aCodFol[19,1]+"x"+aCodFol[20,1] //+"x"+aCodFol[338,1]+"x"+aCodFol[399,1]
		cContrProAuto := aCodFol[217,1]+"x"+aCodFol[218,1]+"x"+aCodFol[349,1]+"x"+aCodFol[352,1]
	Endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Consiste Parametrizacao do Intervalo de Impressao            ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If ( ( cSRATmp )->RA_NOME < cNomDe ) .Or. ( ( cSRATmp )->RA_NOME > cNomAte ) .Or. ;
	   ( ( cSRATmp )->RA_MAT < cMatDe )  .Or. ( ( cSRATmp )->RA_MAT > cMatAte )

		If nOrdem == 4 .or. nOrdem == 6  .or. nOrdem == 7 // Ordem do Arquivo Movimento "SRC"
			dbSelectArea( cMainTmp )
			( cMainTmp )->( dbSkip() )
		Endif

		fTestaTotal()
		Loop
	Endif

	If (( nOrdem  # 4 .AND. nOrdem  # 6 .AND. nOrdem  # 7 ) .And. ((( cMainTmp )->RA_CC < cCcDe) .Or. (( cMainTmp )->RA_CC > cCcAte))) .Or.;
	   (( nOrdem == 4 .OR.  nOrdem == 6 .OR.  nOrdem == 7 ) .And. nRelat  # 4 .And. nRelat  # 5 .And. ((( cMainTmp )->RC_CC < cCcDe) .Or. (( cMainTmp )->RC_CC > cCcAte))) .Or.;
	   (( nOrdem == 4 .OR.  nOrdem == 6 .OR.  nOrdem == 7 ) .And. nRelat == 4 .And. ((( cMainTmp )->RI_CC  < cCcDe) .Or. (( cMainTmp )->RI_CC  > cCcAte))) .or.;
	   (( nOrdem == 4 .OR.  nOrdem == 6 .OR.  nOrdem == 7 ) .And. nRelat == 5 .And. ((( cMainTmp )->RHH_CC < cCcDe) .Or. (( cMainTmp )->RHH_CC > cCcAte)))

		If nOrdem == 4 .or. nOrdem == 6 .OR. nOrdem == 7  // Ordem do Arquivo Movto.
			dbSelectArea( cMainTmp )
			( cMainTmp )->( dbSkip() )
		Endif

		fTestaTotal()
		Loop
	Endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Verifica o tipo de Afastamentono mes que esta sendo listado ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cTipAfas	:= " "
	dDtAfas		:= dDtRet := ctod("")
	dDtPesqAf	:= CTOD("01/" + Right(cAnoMesRef,2) + "/" + Left(cAnoMesRef,4),"DDMMYY")
	
    //-- Verifica se o funcionario eh ativo para a empresa+filial
    lFuncAtivo := fFuncAtivo(( cSRATmp )->RA_FILIAL,( cSRATmp )->RA_MAT  ,( cSRATmp )->(RA_ADMISSA), dDtPesqAf)

	fChkAfas(( cSRATmp )->RA_FILIAL, ( cSRATmp )->RA_MAT, dDtPesqAf, @dDtAfas, @dDtRet, @cTipAfas )

	If cTipAfas $"HIJKLMNSU234" .Or. ( !Empty(( cSRATmp )->RA_DEMISSA) .And. MesAno(( cSRATmp )->RA_DEMISSA) <= MesAno(dDtPesqAf))
		cTipAfas := "D"
	Elseif cTipAfas $"OPQRXYV8W1D"
		cTipAfas := "A"
	ElseIf cTipAfas == "F"
		cTipAfas := "F"
	Else
		cTipAfas := " "
	EndIf

	If MesAno(dDtAfas) > MesAno(dDtPesqAf)
		cTipAfas := " "
	EndIf
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Verifica Situacao e Categoria do Funcionario                 ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If	!(cTipAfas $ cSit) .Or. !(( cSRATmp )->RA_CATFUNC $ cCat) .Or. !(( cSRATmp )->RA_TPCONTR $ cTpC1 )
		If nOrdem == 4 .OR. nOrdem == 6 .OR. nOrdem == 7 // Ordem do Arquivo Movto.
			dbSelectArea( cMainTmp )
			( cMainTmp )->( dbSkip() )
		Endif

		fTestaTotal()
		Loop
	Endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ PE para desprezar funcionario, caso retorne .t.              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	IF ExistBlock("GPROXIMO")
		If Execblock("GPROXIMO",.F.,.F.,{ cSRATmp })
			If nOrdem == 4 .OR. nOrdem == 6 .OR. nOrdem == 7 // Ordem do Arquivo Movto.
				dbSelectArea( cMainTmp )
				( cMainTmp )->( dbSkip() )
			Endif
			fTestaTotal()
			Loop
		EndIf
	EndIF

	cAcessaSRA := GetCBSource( cAcessaSRA )
	cAcessaSRA	:= StrTran( cAcessaSRA, "SRA->","( cSRATmp )->")
	cAcessaSRA := 	bChkSRE := &( cAcessaSRA )
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Consiste controle de acessos e filiais validas				 |
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If !lGeraSRZ .and. ( !(( cSRATmp )->RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA) );
		.Or.;
		( !Empty( cRelFil ) .And. !(( cSRATmp )->&( cRelFil ) ) )
		
		If nOrdem == 4 .or. nOrdem == 6 .OR. nOrdem == 7   // Ordem do Arquivo Movto.
			dbSelectArea( cMainTmp )
			( cMainTmp )->( dbSkip() )
		Endif

		fTestaTotal()
		Loop
	EndIf
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Verifica se e Adiantamento e Folha                           ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If nRelat == 1 .Or. nRelat == 2 .Or. If(!(cPaisLoc $ "URU|ARG|PAR"),nRelat == 3,.F.)
		lInssFun := .F.
		lCotFun := .F.
		dbSelectArea( "SRC" )
		
		If !lExeQry .And. nOrdem # 4 .AND. nOrdem # 6 .AND. nOrdem # 7
			dbSeek( ( cSRATmp )->RA_FILIAL + ( cSRATmp )->RA_MAT )
		Endif
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Busca os codigos de pensao definidos no cadastro beneficiario≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If nRelat == 3
			fBusCadBenef( @aCodBenef, "131", {aCodfol[172,1]}, , ( cSRATmp )->RA_FILIAL, ( cSRATmp )->RA_MAT )
		EndIf
		
		If lExeQry
			cSRCTmp	:= GetNextAlias()
			
			cQuery := " SELECT " + cSRCCpos + " "
			cQuery += " FROM " + cArqSRC + " SRCQ, " + RetSQLName("SRV")		+ " SRVQ "
			cQuery += " WHERE	SRCQ.RC_FILIAL	= '" + ( cMainTmp )->RA_FILIAL					+ "' AND "
			cQuery += " 		SRCQ.RC_MAT		= '" + ( cMainTmp )->RA_MAT						+ "' AND "
			cQuery += "			SRVQ.RV_FILIAL	= '" + xFilial("SRV", ( cMainTmp )->RA_FILIAL)	+ "' AND "
			cQuery += "			SRVQ.RV_COD		=	SRCQ.RC_PD AND "
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Tratamento para rateio de verbas no movimento mensal         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If nOrdem == 4 .Or. nOrdem == 6 .or.  nOrdem == 7
				cQuery += " SRCQ.RC_CC 		= '" + ( cMainTmp )->RC_CC 	+ "' AND "
				
				If nOrdem == 7
					cQuery += " SRCQ.RC_ITEM 	= '" + ( cMainTmp )->RC_ITEM 	+ "' AND "
					cQuery += " SRCQ.RC_CLVL 	= '" + ( cMainTmp )->RC_CLVL 	+ "' AND "
				EndIf
			EndIf
			
			If !Empty( cWhere )
				cQuery += cWhere + " AND "
			EndIf
			
			If Semana # "99"
				cQuery += "			SRCQ.RC_SEMANA	= '"	+	Semana	+ "' AND "
			EndIf
			
			cQuery += " 		SRVQ.D_E_L_E_T_	= ' ' AND "
			cQuery += " 		SRCQ.D_E_L_E_T_	= ' ' "
			
			If nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 7
				cQuery += " ORDER BY " + Alltrim( Str( nFilSRC ) + "," + Str( nCCSRC ) + "," + Str( nMatSRC ) + "," + Str( nPdSRC ) + "," + Str( nSemSRC ) + "," + Str( nSeqSRC ) )
			Else
				cQuery += " ORDER BY " + Alltrim( Str( nFilSRC ) + "," + Str( nMatSRC ) + "," + Str( nPdSRC ) + "," + Str( nCcSRC ) + "," + Str( nSemSRC ) + "," + Str( nSeqSRC ) )
			EndIf
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cSRCTmp)
			
			//-- Ajusta a estrutura dos campos
			For nCpoQry := 1 To Len( aSRCStru )
				If ( aSRCStru[nCpoQry][2] <> "C" )
					TcSetField(cSRCTmp,aSRCStru[nCpoQry][1],aSRCStru[nCpoQry][2],aSRCStru[nCpoQry][3],aSRCStru[nCpoQry][4])
				EndIf
			Next nCpoQry
		EndIf
		
		While !(cSRCTmp)->(Eof()) .And. (nOrdem # 4 .and. nOrdem # 6 .and. nOrdem # 7 .And. (cSRCTmp)->(RC_FILIAL+RC_MAT) == ( cSRATmp )->(RA_FILIAL+RA_MAT)) .Or. ;
			((nOrdem = 4  .OR. nOrdem == 6 ) .And. (cSRCTmp)->(RC_FILIAL+RC_CC+RC_MAT) == ( cSRATmp )->(RA_FILIAL+cCCto+RA_MAT)) .Or.;
			((nOrdem = 7 ) .And. (cSRCTmp)->(RC_FILIAL+RC_CC+RC_ITEM+RC_CLVL+RC_MAT) == ( cSRATmp )->(RA_FILIAL+cCCto+cItCt+cClVl+RA_MAT))
			
			cAcessaSRC := GetCBSource( cAcessaSRC )
			cAcessaSRC	:= StrTran( cAcessaSRC, "SRC->","( cSRCTmp )->")
			cAcessaSRC := 	bChkSRE := &( cAcessaSRC )
			
			If !lGeraSRZ .and. !Eval(cAcessaSRC)
				dbSelectArea( cSRCTmp )
				( cSRCTmp )->( dbSkip() )
				Loop
			EndIf
			
			If !lExeQry
				If SRC->RC_SEMANA # Semana .And. Semana # "99"
					SRC->( dbSkip() )
					Loop
				Endif
				
				If !Eval(cAcessaSRC)
					SRC->( dbSkip() )
					Loop
				EndIf
				
				// Posiciona o SRV uma unica vez na verba selecionada, para otimizar tempo
				PosSrv( ( cSRCTmp )->RC_PD, ( cSRATmp )->RA_FILIAL )
			EndIf
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Desconto de Adto Gera um provento                            ≥
			//≥ Arredondamento do Adto gera um Provento                      ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If	(nRelat == 1) .And. (( cSRCTmp )->RC_PD == aCodFol[7,1] .Or. ( cSRCTmp )->RC_PD == aCodFol[8,1])
				cCodInv := If(( cSRCTmp )->RC_PD == aCodFol[7,1],aCodfol[6,1],aCodFol[8,1])
				fSoma(@aFunP,"C",cCodInv)
				fSoma(@aCcP ,"C",cCodInv)
				fSoma(@aFilP,"C",cCodInv)
				fSoma(@aEmpP,"C",cCodInv)
				
				// Tratamento para Gestao Corporativa
				If lCorpManage
					If lEmpFil
						fSoma(@aEmpFilP,"C",cCodInv)
					EndIf
					If lUniNeg
						fSoma(@aUnNegP,"C",cCodInv)
					EndIf
				EndIf
				
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ I.R. do Adto. Codigo de Base gera IR do Adto.                ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			ElseIf (nRelat == 1) .And. (( cSRCTmp )->RC_PD == aCodFol[12,1])
				cCodInv := aCodFol[9,1]
				fSoma(@aFunD,"C",cCodInv)
				fSoma(@aCcD ,"C",cCodInv)
				fSoma(@aFilD,"C",cCodInv)
				fSoma(@aEmpD,"C",cCodInv)
				
				// Tratamento para Gestao Corporativa
				If lCorpManage
					If lEmpFil
						fSoma(@aEmpFilD,"C",cCodInv)
					EndIf
					If lUniNeg
						fSoma(@aUnNegD,"C",cCodInv)
					EndIf
				EndIf
				
			ElseIf Eval( bSRC1 )
				If nRelat == 2 .Or. (nRelat == 1 .And. Eval( bSRC4 ) )
					fSoma(@aFunP,"C")
					fSoma(@aCcP ,"C")
					fSoma(@aFilP,"C")
					fSoma(@aEmpP,"C")
					
					// Tratamento para Gestao Corporativa
					If lCorpManage
						If lEmpFil
							fSoma(@aEmpFilP,"C")
						EndIf
						If lUniNeg
							fSoma(@aUnNegP,"C")
						EndIf
					EndIf
				Endif
				If (nRelat == 3) .And. (( cSRCTmp )->RC_PD == aCodFol[022,1])
					fSoma(@aFunP,"C")
					fSoma(@aCcP ,"C")
					fSoma(@aFilP,"C")
					fSoma(@aEmpP,"C")
					
					// Tratamento para Gestao Corporativa
					If lCorpManage
						If lEmpFil
							fSoma(@aEmpFilP,"C")
						EndIf
						If lUniNeg
							fSoma(@aUnNegP,"C")
						EndIf
					EndIf
					
				Endif
			ElseIf Eval( bSRC2 )
				If	nRelat == 2 .Or. (nRelat == 1 .And. Eval( bSRC4 ) )
					fSoma(@aFunD,"C")
					fSoma(@aCcD ,"C")
					fSoma(@aFilD,"C")
					fSoma(@aEmpD,"C")
					
					// Tratamento para Gestao Corporativa
					If lCorpManage
						If lEmpFil
							fSoma(@aEmpFilD,"C")
						EndIf
						If lUniNeg
							fSoma(@aUnNegD,"C")
						EndIf
					EndIf
					
					//--Verifica se Funcionario teve Retencao de Inss
					If ( cSRCTmp )->RC_PD $ aCodFol[064,1]+'*'+aCodFol[065,1]+'*'+;
						aCodFol[351,1]+'*'+aCodFol[354,1]
						lInssFun := .T.
					Endif
					If cPaisLoc == "URU" .And. ( cSRCTmp )->RC_PD $ aCodFol[309,1]
						lCotFun := .T.
					Endif
					If lResExt
						fSoma(@aMatExT,"C",,,.T.)
					EndIf
				Endif
				If	nRelat == 3 .And. Ascan(aCodBenef, { |x| x[1] == ( cSRCTmp )->RC_PD }) > 0
					fSoma(@aFunD,"C")
					fSoma(@aCcD ,"C")
					fSoma(@aFilD,"C")
					fSoma(@aEmpD,"C")
					
					// Tratamento para Gestao Corporativa
					If lCorpManage
						If lEmpFil
							fSoma(@aEmpFilD,"C")
						EndIf
						If lUniNeg
							fSoma(@aUnNegD,"C")
						EndIf
					EndIf
				Endif
			ElseIf Eval( bSRC3 )
				If	nRelat == 2 .Or. (nRelat == 1 .And. Eval( bSRC4 ) )
					fSoma(@aFunB,"C")
					fSoma(@aCcB ,"C")
					fSoma(@aFilB,"C")
					fSoma(@aEmpB,"C")
					
					// Tratamento para Gestao Corporativa
					If lCorpManage
						If lEmpFil
							fSoma(@aEmpFilB,"C")
						EndIf
						If lUniNeg
							fSoma(@aUnNegB,"C")
						EndIf
					EndIf
					
					If lResExt
						fSoma(@aMatExT,"C",,,.T.)
					EndIf
					If lProLab 
						fSoma(@aMatProLab,"C")
					EndIf
				Endif
				If	nRelat == 3 .And. ( ( cSRCTmp )->RC_PD == aCodFol[108,1] .Or. ( cSRCTmp )->RC_PD == aCodFol[109,1] .Or. ( cSRCTmp )->RC_PD == aCodFol[173,1] )
					fSoma(@aFunB,"C")
					fSoma(@aCcB ,"C")
					fSoma(@aFilB,"C")
					fSoma(@aEmpB,"C")
					
					// Tratamento para Gestao Corporativa
					If lCorpManage
						If lEmpFil
							fSoma(@aEmpFilB,"C")
						EndIf
						If lUniNeg
							fSoma(@aUnNegB,"C")
						EndIf
					EndIf
					
				Endif
			Endif
			
			( cSRCTmp )->( dbSkip() )
		Enddo
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ 2ß Parcela 13ß Salario                                       ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	Elseif nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
		lInssFun := .F.
		dbSelectArea( "SRI" )
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Se ordem for por CC do Movimento, imprimir baseado na chave  ≥
		//≥ de busca do SRI, caso contrario na chave de busca do SRA.    ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If nOrdem == 4 .or. nOrdem == 6 .or. nOrdem == 7
			cBuscaSRA := SRI->RI_FILIAL + SRI->RI_CC + SRI->RI_MAT
			cBuscaSRI := "SRI->RI_FILIAL + SRI->RI_CC + SRI->RI_MAT"
			
			If lExeQry
				cSeekFil  := ( cMainTmp )->RI_FILIAL
				cSeekMat  := ( cMainTmp )->RI_MAT
			EndIf
		Else
			cBuscaSRA := SRA->RA_FILIAL + SRA->RA_MAT
			cBuscaSRI := "SRI->RI_FILIAL + SRI->RI_MAT"
			
			If lExeQry
				cSeekFil  := ( cMainTmp )->RA_FILIAL
				cSeekMat  := ( cMainTmp )->RA_MAT
			Else
				dbSeek(cBuscaSRA)
			EndIf
		EndIf
		
		If lExeQry
			cSRITmp	:= GetNextAlias()
			
			cQuery := " SELECT " + cSRICpos + " "
			cQuery += " FROM " + cArqSRC	+ " SRIQ, "	+ RetSQLName("SRV") + " SRVQ "
			cQuery += " WHERE	SRIQ.RI_FILIAL	= '" + cSeekFil 		+ "' AND "
			cQuery += " 		SRIQ.RI_MAT		= '" + cSeekMat 		+ "' AND "
			cQuery += "			SRVQ.RV_FILIAL	= '" + xFilial("SRV", cSeekFil) + "' AND "
			cQuery += "			SRVQ.RV_COD		=	SRIQ.RI_PD AND "
			
			If !Empty( cWhere )
				cQuery += cWhere + " AND "
			EndIf
			
			cQuery += " 		SRVQ.D_E_L_E_T_	= ' ' AND "
			cQuery += " 		SRIQ.D_E_L_E_T_	= ' ' "
			
			If nOrdem == 4 .Or. nOrdem == 7
				cQuery += " ORDER BY " + Alltrim( Str( nFilSRI ) + "," + Str( nMatSRI ) + "," + Str( nPdSRI ) )
			Else
				cQuery += " ORDER BY " + Alltrim( Str( nFilSRI ) + "," + Str( nCcSRI ) + "," + Str( nMatSRI ) + "," + Str( nPdSRI ) )
			EndIf
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cSRITmp)
			
			//-- Ajusta a estrutura dos campos
			For nCpoQry := 1 To Len( aSRIStru )
				If ( aSRIStru[nCpoQry][2] <> "C" )
					TcSetField(cSRITmp,aSRIStru[nCpoQry][1],aSRIStru[nCpoQry][2],aSRIStru[nCpoQry][3],aSRIStru[nCpoQry][4])
				EndIf
			Next nCpoQry
		EndIf
		
		While !( cSRITmp )->( Eof() ) .And. If( lExeQry, .T., (&cBuscaSRI == cBuscaSRA) )
			
			cAcessaSRI := GetCBSource( cAcessaSRI )
			cAcessaSRI	:= StrTran( cAcessaSRI, "SRI->","( cSRITmp )->")
			cAcessaSRI := 	bChkSRE := &( cAcessaSRI )
			
			If !lGeraSRZ .and. !Eval(cAcessaSRI)
				dbSelectArea( cSRITmp )
				( cSRITmp )->( dbSkip() )
				Loop
			EndIf
			
			If !lExeQry
				If !Eval(cAcessaSRI)
					SRI->( dbSkip() )
					Loop
				EndIf
				
				// Posiciona o SRV uma unica vez na verba selecionada, para otimizar tempo
				PosSrv( ( cSRITmp )->RI_PD, SRA->RA_FILIAL )
			EndIf
			
			If Eval( bSRI1 )
				fSoma(@aFunP,"I")
				fSoma(@aCcP ,"I")
				fSoma(@aFilP,"I")
				fSoma(@aEmpP,"I")
				
				// Tratamento para Gestao Corporativa
				If lCorpManage
					If lEmpFil
						fSoma(@aEmpFilP,"I")
					EndIf
					If lUniNeg
						fSoma(@aUnNegP,"I")
					EndIf
				EndIf
				
			ElseIf Eval( bSRI2 )
				fSoma(@aFunD,"I")
				fSoma(@aCcD ,"I")
				fSoma(@aFilD,"I")
				fSoma(@aEmpD,"I")
				
				// Tratamento para Gestao Corporativa
				If lCorpManage
					If lEmpFil
						fSoma(@aEmpFilD,"I")
					EndIf
					If lUniNeg
						fSoma(@aUnNegD,"I")
					EndIf
				EndIf
				
				//--Verifica se Funcionario teve Retencao de Inss
				If ( cSRITmp )->RI_PD $ aCodFol[070,1]
					lInssFun := .T.
				Endif
			ElseIf Eval( bSRI3 )
				fSoma(@aFunB,"I")
				fSoma(@aCcB ,"I")
				fSoma(@aFilB,"I")
				fSoma(@aEmpB,"I")
				
				// Tratamento para Gestao Corporativa
				If lCorpManage
					If lEmpFil
						fSoma(@aEmpFilB,"I")
					EndIf
					If lUniNeg
						fSoma(@aUnNegB,"I")
					EndIf
				EndIf
				
			Endif
			
			( cSRITmp )->( dbSkip() )
		Enddo
	Else
		// Folha de Dissidio ( nRelat = 5 )
		lInssFun := .F.

		dbSelectArea( "RHH" )

		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Se ordem for por CC do Movimento, imprimir baseado na chave  ≥
		//≥ de busca do RHH, caso contrario na chave de busca do SRA.    ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If nOrdem == 4 .or. nOrdem == 6 .or. nOrdem == 7
			cBuscaSRA := RHH->RHH_FILIAL + RHH->RHH_CC + RHH->RHH_MAT
			cBuscaRHH := "RHH->RHH_FILIAL + RHH->RHH_CC + RHH->RHH_MAT"

    		If lExeQry
				cSeekFil  := ( cMainTmp )->RHH_FILIAL
				cSeekMat  := ( cMainTmp )->RHH_MAT
			EndIf
		Else
			cBuscaSRA := SRA->RA_FILIAL + SRA->RA_MAT
			cBuscaRHH := "RHH->RHH_FILIAL + RHH->RHH_MAT"

			If lExeQry
				cSeekFil  := ( cMainTmp )->RA_FILIAL
				cSeekMat  := ( cMainTmp )->RA_MAT
			Else
				dbSeek( cBuscaSRA )
			EndIf
		EndIf

		If lExeQry
			cRHHTmp	:= GetNextAlias()

			cQuery := " SELECT " + cRHHCpos + " "
			cQuery += " FROM " + cArqSRC	+ " RHHQ, "	+ RetSQLName("SRV") + " SRVQ "
			cQuery += " WHERE	RHHQ.RHH_FILIAL	= '" + cSeekFil 		+ "' AND "
			cQuery += " 		RHHQ.RHH_MAT	= '" + cSeekMat 		+ "' AND "
			cQuery += " 		RHHQ.RHH_DATA 	= '" + cAnoMesRef 		+ "' AND "
			cQuery += "			SRVQ.RV_FILIAL	= '" + xFilial("SRV", cSeekFil) + "' AND "
			cQuery += "			SRVQ.RV_COD		=	RHHQ.RHH_VERBA AND "

			If ! Empty( cWhere )
				cQuery += cWhere + " AND "
			EndIf

			cQuery += " 		SRVQ.D_E_L_E_T_	= ' ' AND "
			cQuery += " 		RHHQ.D_E_L_E_T_	= ' ' "

			If nOrdem == 4 .Or. nOrdem == 7
				cQuery += " ORDER BY " + Alltrim( Str( nFilRHH ) + "," + Str( nMatRHH ) + "," + Str( nPdRHH ) )
			Else
				cQuery += " ORDER BY " + Alltrim( Str( nFilRHH ) + "," + Str( nCcRHH ) + "," + Str( nMatRHH ) + "," + Str( nPdRHH ) )
			EndIf

			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cRHHTmp )

			//-- Ajusta a estrutura dos campos
			For nCpoQry := 1 To Len( aRHHStru )
				If ( aRHHStru[nCpoQry][2] <> "C" )
					TcSetField( cRHHTmp, aRHHStru[nCpoQry][1], aRHHStru[nCpoQry][2], aRHHStru[nCpoQry][3], aRHHStru[nCpoQry][4] )
				EndIf
			Next nCpoQry
		EndIf

		While !( cRHHTmp )->( Eof() ) .And. If( lExeQry, .T., (&cBuscaRHH == cBuscaSRA) )

			 cAcessaRHH := GetCBSource( cAcessaRHH )
			 cAcessaRHH	:= StrTran( cAcessaRHH, "RHH->","( cRHHTmp )->" )
			 cAcessaRHH := 	bChkSRE := &( cAcessaRHH )

			If ! lGeraSRZ .and. ! Eval( cAcessaRHH )
				dbSelectArea( cRHHTmp )
				( cRHHTmp )->( dbSkip() )
				Loop
			EndIf

			If ! lExeQry
				If ! Eval( cAcessaRHH )
					RHH->( dbSkip() )
					Loop
				EndIf

				// Posiciona o SRV uma unica vez na verba selecionada, para otimizar tempo
				PosSrv( ( cRHHTmp )->RHH_VERBA, SRA->RA_FILIAL )
			EndIf

			If Eval( bRHH1 )
				fSoma( @aFunP, "I" )
				fSoma( @aCcP , "I" )
				fSoma( @aFilP, "I" )
				fSoma( @aEmpP, "I" )

			ElseIf Eval( bRHH2 )
				fSoma( @aFunD, "I" )
				fSoma( @aCcD , "I" )
				fSoma( @aFilD, "I" )
				fSoma( @aEmpD, "I" )

				//--Verifica se Funcionario teve Retencao de Inss
				If ( cRHHTmp )->RHH_VERBA $ aCodFol[070,1]
					lInssFun := .T.
				Endif

			ElseIf Eval( bRHH3 )
				fSoma( @aFunB, "I" )
				fSoma( @aCcB , "I" )
				fSoma( @aFilB, "I" )
				fSoma( @aEmpB, "I" )
			Endif

			( cRHHTmp )->( dbSkip() )
		Enddo
	Endif

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Nas ordens 4 e 6 em ambiente TOP, como o o SRA eh unificado  ≥
	//≥ ao SRI/SRC, neste ponto efetuamos um skip no alias principal ≥
	//≥ para posicionar no proximo lancamento e utilizamos o SRA real≥
	//≥ posicionado para buscar os dados dos funcionarios.           ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If lExeQry .And. ( nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 7 )
		( cMainTmp )->( dbSkip() )
		cSRATmp := "SRA"
	EndIf
	
	lGetSRG := fLoadReciSRG( ( cSRATmp )->RA_FILIAL, ( cSRATmp )->RA_MAT, dDtPesqAf )

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Nao considera funcionarios admitidos apos o periodo do movimento ≥
	//≥ e nem os demitidos anterior ao periodo.						     ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If ( MesAno(( cSRATmp )->RA_ADMISSA) <= MesAno(dDtPesqAf) .and. (Empty(( cSRATmp )->RA_DEMISSA) ) .or. ;
	   ( MesAno(( cSRATmp )->RA_DEMISSA) >= MesAno(dDtPesqAf) .Or. lGetSRG ))
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Somente considera os acumulados de situacao de funcioario para:    ≥
		//≥ Funcionario considerado ativo para Empresa+Filial  ou              ≥
		//≥ Funcionario nao ativo mas que possue movimento                     ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		IF lFuncAtivo .OR. ( ! lFuncAtivo .and. !( Len(aFunP) == 0 .And. Len(aFunD) == 0 .And. Len(aFunB) == 0 ) )
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Somatorias de Situacoes dos Funcionarios                     ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If ( cSRATmp )->RA_CC = cCcto
				If lInssFun
					nEinss ++ ; nFinss++ ; nCinss ++  //-- Total de Func. Ret. Inss
				Endif
				If cPaisLoc == "URU"
					If lCotFun
						nFuncs++
					Endif
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥ Conta funcionarios por centro de custo                       ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					//So calcular se teve lanzada verba de salario mensal ou horista 13salario (se trabalhou)
					//If aScan(aFunP,{|x| x[1] $ aCodFol[31,1]+"*"+aCodFol[32,1]+"*"+aCodFol[72,1]+"*"+aCodFol[22,1]+"*"+aCodFol[24,1]}) > 0
					If nRelat <> 4 .or. nRelat <> 5
						If CTT->(FieldPos('CTT_POLIZA')) > 0
							CTT->(DbSetOrder(1))
							If CTT->(MsSeek(xFilial()+( cSRATmp )->RA_CC)) .And. !Empty(CTT->CTT_POLIZA)
								If (nPosBSE	:=	AScan(aFuncsBSE,{|x| x[1] == CTT->CTT_POLIZA})) == 0
									AAdd(aFuncsBSE,{CTT->CTT_POLIZA,1})
								Else
									aFuncsBSE[nPosBSE][2] ++
								Endif
							Endif
						Endif
					Endif
				Endif

				If mesano(( cSRATmp )->RA_ADMISSA) = MesAno(dDtPesqAf)
					nEadm ++ ; nFadm ++ ; nCadm ++  //-- Total Admitidos
					//	nEtot ++ ; nFtot ++ ; nCtot ++  //-- Total de Funcionarios
				Endif

				If cTipAfas == " "
					nEnor ++ ; nFnor ++ ; nCnor ++  //-- Total Situacao Normal
					nEtot ++ ; nFtot ++ ; nCtot ++  //-- Total de Funcionarios
				Elseif cTipAfas == "A"
					nEafa ++ ; nFafa ++ ; nCafa ++  //-- Total Afastados
					nEtot ++ ; nFtot ++ ; nCtot ++  //-- Total de Funcionarios
				Elseif cTipAfas == "D"
					If Len(aFunP) > 0 .Or. Len(aFunD) > 0 .Or. Len(aFunB) > 0
						nEdem ++ ; nFdem ++ ; nCdem ++  // Demitidos
						nEtot ++ ; nFtot ++ ; nCtot ++  // Total de Funcionarios
					Endif
				Elseif cTipAfas == "F"
					//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
					//≥ Procura No Arquivo de Ferias o Periodo a Ser Listado         ≥
					//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
					dbSelectArea( "SRH" )
					If dbSeek( ( cSRATmp )->RA_FILIAL + ( cSRATmp )->RA_MAT )
						While !Eof() .And. ( cSRATmp )->RA_FILIAL + ( cSRATmp )->RA_MAT == SRH->RH_FILIAL + SRH->RH_MAT
							dbSkip()
						Enddo
						dbSkip(-1)
						
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥ Verifica Se Esta Dentro Das Datas Selecionadas               ≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						If MesAno(SRH->RH_DATAINI) > cAnoMesRef
							nEnor ++ ; nFnor ++ ; nCnor ++  //-- Total Situacao Normal
						Else
							nEfer ++ ; nFfer ++ ; nCfer ++  //-- Ferias
						Endif
						nEtot ++ ; nFtot ++ ; nCtot ++  //-- Total de Funcionarios
					Endif
					dbSelectArea( "SRA" )
				Endif
			Else
				If lInssFun
					nCinss ++
				Endif
				nEexc ++ ; nFexc ++ ; nCexc ++  //-- Outro C.Custo
				nEtot ++ ; nFtot ++ ; nCtot ++  //-- Outro C.Custo
			Endif
		Endif
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Testa Verbas de Provento / Descontos / Base                  ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		If	Len(aFunP) == 0 .And. Len(aFunD) == 0 .And. Len(aFunB) == 0
			fTestaTotal()
			If lExeQry
				If nRelat == 1 .Or. nRelat == 2 .Or. If(!(cPaisLoc $ "URU|ARG|PAR"),nRelat == 3,.F.)
					( cSRCTmp )->( dbCloseArea() )
				Elseif nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
					( cSRITmp )->( dbCloseArea() )
				Elseif nRelat == 5
					( cRHHTmp )->( dbCloseArea() )
				EndIf
			EndIf
			Loop
		Endif
	EndIf
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Imprime Funcionarios                                         ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	fImpFun( @aFunP, @aFunD, @aFunB )
	fTestaTotal()
	If lExeQry
		If nRelat == 1 .Or. nRelat == 2 .Or. If(!(cPaisLoc $ "URU|ARG|PAR"),nRelat == 3,.F.)
			( cSRCTmp )->( dbCloseArea() )
		Elseif nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
			( cSRITmp )->( dbCloseArea() )
		Elseif nRelat == 5
			( cRHHTmp )->( dbCloseArea() )
		EndIf
		dbSelectArea( "SRA" )
	EndIf
Enddo

// Gera os lancamentos na SRZ da verba refente Id 973 (INSS Empresa s/ Faturamento) de acordo
// com os registros existentes na tabela auxiliar S033 para contabilizacao
// quando for Brasil e for ocntabilizacao da Folha
If cPaisLoc == "BRA" .And. IsInCallStack("GPEM110") .And. nRelat == 2 .And. cTpc == "1"
	fContIdFat()
EndIf

If lExeQry
	( cMainTmp )->( dbCloseArea() )
	dbSelectArea( "SRA" )
EndIf

Return Nil

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao    ≥fCalcCompl∫Autor  ≥Andreia dos Santos  ∫ Data ≥  07/03/02   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Calcula os Valores de Pro-Labore, Autonomo, Cooperativa e  ∫±±
±±∫          ≥ Vl. da Receita de acordo com as verbas cadastradas.        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥ cExp1 => Tipo 1 - Filial                                   ∫±±
±±∫          ≥          Tipo 2 - Centro de Custo                          ∫±±
±±∫          ≥ cExp2 => Centro de Custo                                   ∫±±
±±∫          ≥ cExp3 => Se .T. nao foi informado o CC no cadastro de      ∫±±
±±∫          ≥          parametros e o valor so sera considerado na Filial∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ SIGAGPE                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function fCalcCompl(cTipo,cCCusto,lFilial,nOrdem)
Local nX := 1
Local nValor
Local lSoma := .F.

For nX := 1 to len(aGpsVal)
	if lFilial
		If ( StrZero(nOrdem,1) $ "1/4/5/6/7" .And. empty(alltrim(aGpsVal[nX,1])) ) .Or.;
			StrZero(nOrdem,1) $ "2/3"
			lSoma := .T.
		Endif
	ElseIF StrZero(nOrdem,1) $ "1/4/5/6/7" .And. alltrim(aGpsVal[nX,1]) ==alltrim(cCCusto)
		lSoma := .T.
	Endif
	If lSoma
		nValor := If(aGpsVal[nx,5] <> 0,aGpsVal[nx,5],round(aGpsVal[nx,3]*aGpsVal[nx,4]/100,2))
		if nValor <> 0
			fSomaInss(cTipo,aGpsVal[nx,2],nValor)
		Endif
	EndIF
	lSoma := .F.
Next
return



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GPER040   ∫Autor  ≥Microsiga           ∫ Data ≥  11/30/06   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Retorna a quebra de c.custo + item + Classe                ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Quebra( nOrdem, nRelat, cTipo )

Local cRet := ''

If nOrdem == 4 .or. nOrdem == 6
	
	If cTipo = 'CC'
		If nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
			cRet := ( cMainTmp )->RI_CC
		ElseIf nRelat # 5
			cRet := ( cMainTmp )->RC_CC
		Else
			cRet := ( cMainTmp )->RHH_CC
		EndIf
	Else
		cRet := ' '
	EndIf

ElseIf nOrdem == 7
	
	If nRelat == 4 .or. If(cPaisLoc $ "URU|ARG|PAR",nRelat==3,.F.)
		cRet := IIf( cTipo == 'CC', ( cMainTmp )->RI_CC, IIf( cTipo == 'IT', ( cMainTmp )->RI_ITEM, IIf( cTipo == 'CL', ( cMainTmp )->RI_CLVL, ' ') ) )
	ElseIf nRelat # 5
		cRet := IIf( cTipo == 'CC', ( cMainTmp )->RC_CC, IIf( cTipo == 'IT', ( cMainTmp )->RC_ITEM, IIf( cTipo == 'CL', ( cMainTmp )->RC_CLVL, ' ') ) )
	Else
		cRet := IIf( cTipo == 'CC', ( cMainTmp )->RHH_CC, IIf( cTipo == 'IT', ( cMainTmp )->RHH_ITEM, IIf( cTipo == 'CL', ( cMainTmp )->RHH_CLVL, ' ') ) )
	EndIf
	
Else
	
	If cTipo = 'CC'
		cRet := ( cMainTmp )->RA_CC
	Else
		cRet := ' '
	EndIf
EndIf

Return cRet

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao	 ≥DescCc 	≥ Autor ≥ Marcelo Silveira      ≥ Data ≥ 15/09/08 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Retorna a Descricao do Centro de Custo					  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso		 ≥ AP                                                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ/*/
STATIC Function DescCc( cCodigo, cFil, nBytes )

Local cAlias := Alias()

If nBytes = Nil
	nBytes := 40
Endif

//msgalert(cfil)
cFil:=substr(cfil,1,2)+ SPACE(04)
//msgalert(cfil)

dbSelectArea( "CTT" ) //-->Prioriza a utilizacao da tabela CTT
If !EOF()
	If ( cFil # Nil .And. cFilial == Space(FWGETTAMFILIAL) ) .Or. cFil == Nil
		cFil := cFilial
	Endif
	If dbSeek( cFil + cCodigo )
		cRet := Left( CTT_DESC01 + Space( nBytes ), nBytes )
	Else
		cRet := Left( STR0011 + Space( nBytes ), nBytes )  //"** Nao Cadastrado **"
	Endif
Else
	dbSelectArea( "SI3" ) //-->Utiliza a tabela SI3 caso a tabela CTT esteja vazia
	If ( cFil # Nil .And. cFilial == Space(FWGETTAMFILIAL) ) .Or. cFil == Nil
		cFil := cFilial
	Endif
	If dbSeek( cFil + cCodigo )
		cRet := Left( I3_DESC + Space( nBytes ), nBytes )
	Else
		cRet := Left( STR0011 + Space( nBytes ), nBytes )  //"** Nao Cadastrado **"
	Endif
Endif

dbSelectArea( cAlias )

Return( cRet )
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao    ≥fProcGravaSRZ∫Autor  ≥Luciana Silveira    ∫ Data ≥  05/05/2008 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Grava registros na tabela SRZ   	 							 ∫±±
±±∫          ≥           													 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥ nRelat => Adto / Folha / 1¶ Parc. / 2¶ Parc.                  ∫±±
±±∫          ≥ cEncInss => S (Sim) / N(Nao)                                  ∫±±
±±∫          ≥ cMesAnoRefProc => mesAno Referencia                           ∫±±
±±∫          ≥ lGerouSRZ =>  True ou False Indica se a procedure foi criada  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPEM110                                                     	 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function fProcGravaSRZ(nRelat, cEncInss,cMesAnoRefProc,lGerouSRZ, cArqSRC, nTpContr)
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Define Variaveis utilizadas na Procedure                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Local cDeclare 		:= ""
Local cDelete  		:= ""
Local cDel			:= ""
Local cIni			:= ""
Local cFim			:= ""
Local cFlFun 		:= ""
Local c13Fun 		:= ""
Local cFlCc  		:= ""
Local c13Cc  		:= ""
Local cFlFil 		:= ""
Local c13Fil 		:= ""
Local cFlEmp		:= ""
Local c13Emp		:= ""
Local cFlFunCc 		:= ""
Local c13FunCc 		:= ""
Local cParam15		:= ""
Local cRetProc		:= ""
Local cQryTipo		:= ""
Local cQueryExec	:= ""
Local cAliasTMP		:= ""
Local cProcName		:= "SPGERASRZ"
Local cTableTmp 	:= "TBLRXTMP"
Local cString		:=""
Local cMesRef		:= Substr(cMesAnoRefProc,5,2) + Substr(cMesAnoRefProc,1,2)
Local cAnoMesProc	:= Substr(cMesAnoRefProc,3,4) + Substr(cMesAnoRefProc,1,2)
Local cAliasSRZ		:= InitSqlName( "SRZ" )
Local cAliasSRA		:= InitSqlName( "SRA" )
Local cRetSqlName 	:= InitSqlName( "SRZ" )
Local cAliasSRV		:= InitSqlName( "SRV" )
Local aCampos   	:= {}
Local aResult   	:= {}
Local aGPSVal   	:= {}
Local nx			:= 0
Local ny			:= 0
Local cParam        := ""
Local cTpFL			:= ""
Local cTp13			:= ""
Local cProcErr		:= ""
Local cDescErr		:= ""
Local nSbsErr		:= 0
Local nCnt			:= 0
Local nPos			:= 0
Local nMinRec		:= 0
Local nMaxRec		:= 0
Local nz			:= 0
Local nCont			:= 0
Local nTot			:= 0
Local aSvCdFl		:= aClone( aCodFol )
Local cTamSRVFil	:= Alltrim(Str(fnTamFil("SRV")))

//-- Tratamento para obtencao do Parametro 15 do SIGAGPE
Local aArea			:= GetArea()
Local aSR5Area		:= SR5->(GetArea())
Local nSR5PosFil   	:= 0
Local nSR5QtoFil    := 0
Local cSR5PosFil	:= ''
Local cSR5Fil		:= "% '"+RhTamFilial(xFilial("SR5"))+"' %"
Local lQueryOpened	:= .F.
Local lExInAs400
Local lSQL			:= ("MSSQL"$tcGetDB())
Local cSubstr		:= IF(lSQL, "SUBSTRING","SUBSTR")


Private cArqSRI		:= ""

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Busca o tamanho do campo Centro de Custo no SX3 para declaracao≥
//≥ da variavel que guardar· o Centro de Custo                     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Private nTamSx3		:= Alltrim(str(TamSx3( "RZ_CC     " )[1]))


If Type("SRZ->RZ_ITEM") # "U"   .And. Type("SRZ->RZ_CLVL") # "U"
	Private nTamRZItem	:= Alltrim(str(TamSx3( "RZ_ITEM     " )[1]))
	Private nTamRZClas	:= Alltrim(str(TamSx3( "RZ_CLVL     " )[1]))
Endif

cTPFL				:= "'FL" + " " + cMesAnoRefProc + "'"
cTp13				:= "'13" + " " + cMesAnoRefProc + "'"

If lFol13Sl
	If cAnoMesProc < getmv("MV_FOLMES")
		cArqSRI := "RI" + cEmpAnt + Right(cMesAnoRefProc,2) + "13"
	Else
		cArqSRI := RetSqlName("SRI")
	Endif
Endif

lExInAs400 := ExeInAs400()
If TcSrvType() == "AS/400"
	cRecno	:=  "RRN("+cRetSqlName+")"
	cDel	:=  "@DELETED@  = ' '"
Else
	cRecno	:= "R_E_C_N_O_"
	cDel	:= "D_E_L_E_T_ = ' '"
EndIf

//-- Carrega informacoes para carga do parametro 15 do SIGAGPE
If cPaisLoc == "BRA"
	#IFDEF TOP
		IF !lExInAs400
			cAliasTMP	:= GetNextAlias()
			BeginSql alias cAliasTMP
				SELECT R5_DE , R5_QUANTOS
				FROM %table:SR5% SR5
				WHERE   SR5.%notDel%
				AND SR5.R5_ARQUIVO='X15' AND SR5.R5_CAMPO='X15_EMPRE1' AND R5_FILIAL= %exp:cSR5Fil%
			EndSql
			nSR5PosFil:= (cAliasTMP)->R5_DE
			nSR5QtoFil:= (cAliasTMP)->R5_QUANTOS
			
			(cAliasTMP)->( dbCloseArea() )
			lQueryOpened	:= .T.
		Else
			lQueryOpened := .F.
		Endif
	#ENDIF
	
	IF !lQueryOpened
		//-- se nao abriu a query ou se nao for Top abre como CodeBase
		dbSelectArea("SR5")
		dbSeek(RhTamFilial(xFilial("SR5"))+"X15")
		
		While SR5->( !Eof() .and. R5_ARQUIVO = "X15")
			IF R5_CAMPO =='X15_EMPRE1'
				nSR5PosFil:= R5_DE
				nSR5QtoFil:= R5_QUANTOS
				Exit
			Endif
			SR5->(dbSkip())
		Enddo
	Endif
	RestArea(aSR5Area)
	RestArea(aArea)
EndIf

If nRelat==4
	cQryTipo:= "13"
Else
	cQryTipo:= "FL"
Endif

/*
⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
≥ Apaga os registros da SRZ 							         ≥
¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ*/
MsMinMaxRec( "SRZ" , @nMinRec , @nMaxRec  )

If nMaxrec == nMinRec .AND. nMaxRec # 0
	nTot	:= ( nMaxrec - nMinRec ) + 1
Else
	nTot	:= ( nMaxrec - nMinRec )
Endif

If nTot # 0
	If nTot < 1024
		cDelete := "Delete from " + RetSqlName("SRZ") +CRLF
		cDelete += "Where " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nMaxRec))
		cDelete += " AND RZ_TIPO = '" + cQryTipo+ "'"
		cDelete += " AND RZ_TPC = '" + cTPC + "'"
		TcSqlExec ( cDelete )
	Else
		nTot := Ceiling(nTot / 1024) //Arredonda para cima em caso de numero quebrado
		nCont := nMinRec + 1024
		For nz = 1 to nTot
			cDelete := "Delete from " + RetSqlName("SRZ") +CRLF
			cDelete += "Where " + cRecno + ">=" + allTrim(str(nMinRec)) + " AND " + cRecno + "<=" + allTrim(str(nCont))
			cDelete += " AND RZ_TIPO = '" + cQryTipo+ "'"
			cDelete += " AND RZ_TPC = '" + cTPC + "'"
			TcSqlExec ( cDelete )
			nMinRec := nCont
			nCont	:= nMinRec + 1024
		Next nz
		If nCont <= nMaxRec
			cDelete += "Delete from " + RetSqlName("SRZ") +CRLF
			cDelete += "Where " + cRecno + ">=" + allTrim(str(nCont)) + " AND " + cRecno + "<=" + allTrim(str(nMaxRec))
			cDelete += " AND RZ_TIPO = '" + cQryTipo+ "'"
			cDelete += " AND RZ_TPC = '" + cTPC + "'"
			TcSqlExec ( cDelete )
		Endif
	Endif
Endif


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Resgata valores do Parametro 15                              ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
If cPaisLoc == "BRA"
	cAliasTMP	:= GetNextAlias()
	cTam 		:= "%" + Alltrim(Str(FWGETTAMFILIAL)) + "%"
	cTamProx 	:= "%" + Alltrim(Str(nSR5QtoFil+1)) + "%"
	cSR5PosFil 	:= "%" + Alltrim(Str(nSR5PosFil)) + "%"
	
	If ("MSSQL"$tcGetDB())
		If lFolPgto
			BeginSql alias cAliasTMP
				SELECT DISTINCT SUBSTRING(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) AS cFil
				FROM %table:SRX% SRX
				WHERE   SRX.%notDel%
				AND SRX.RX_TIP="15"
				AND SUBSTRING(SRX.RX_COD,%exp:cTamProx%,4) =%exp:cMesRef%
				AND EXISTS (SELECT RC_FILIAL FROM %table:SRC% SRC WHERE RC_FILIAL = SUBSTRING(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) )
			EndSql
		ElseIF lFol13Sl
			BeginSql alias cAliasTMP
				SELECT DISTINCT SUBSTRING(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) AS cFil
				FROM %table:SRX% SRX
				WHERE   SRX.%notDel%
				AND SRX.RX_TIP="15"
				AND SUBSTRING(SRX.RX_COD,%exp:cTamProx%,4) =%exp:cMesRef%
				AND EXISTS (SELECT RI_FILIAL FROM %table:SRI% SRI WHERE RI_FILIAL = SUBSTRING(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) )
			EndSql
		Endif
	Else
		If lFolPgto
			BeginSql alias cAliasTMP
				SELECT DISTINCT SUBSTR(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) AS cFil
				FROM %table:SRX% SRX
				WHERE   SRX.%notDel%
				AND SRX.RX_TIP="15"
				AND SUBSTR(SRX.RX_COD,%exp:cTamProx%,4) =%exp:cMesRef%
				AND EXISTS (SELECT RC_FILIAL FROM %table:SRC% SRC WHERE RC_FILIAL = SUBSTR(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) )
			EndSql
		ElseIF lFol13Sl
			BeginSql alias cAliasTMP
				SELECT RX_COD AS NRORX, SUBSTR(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) AS cFil
				FROM %table:SRX% SRX
				WHERE   SRX.%notDel%
				AND SRX.RX_TIP="15"
				AND SUBSTR(SRX.RX_COD,%exp:cTamProx%,4) =%exp:cMesRef%
				AND EXISTS (SELECT RI_FILIAL FROM %table:SRI% SRI WHERE RI_FILIAL = SUBSTR(RX_COD, %exp:cSR5PosFil%,%exp:cTam%) )
			EndSql
		Endif
	Endif
	
	dbSelectArea(cAliasTMP)
	(cAliasTMP)->(dBGoTop())
	Do While (cAliasTMP)->(!EOF())
		aGPSItem	:= {}
		fGPSVal((cAliasTMP)->(cFil),If(nRelat == 4,Left(cAnoMesProc,4)+"13",cAnoMesProc),@aGPSItem,str(nTpContr))
		IF !Empty(aGPSItem)
			AADD(aGPSVal, { (cAliasTMP)->(cFil), aGPSItem } )
		Endif
		(cAliasTMP)->(DbSkip())
	End While
	
	( cAliasTMP )->( dbCloseArea())
	
	cString:= ""
	If len(aGPSVal) > 0
		If TCCanOpen(cTableTmp)
			TCDelFile(cTableTmp)
		EndIf
		
		AAdd( aCampos, { "TMPFILIAL"	, "C",       FWGETTAMFILIAL, 0 } )
		AAdd( aCampos, { "TMPCC"		, "C",val(nTamSx3), 0 } )
		AAdd( aCampos, { "TMPMAT"		, "C",	     06, 0 } )
		AAdd( aCampos, { "TMPPD" 		, "C",       03, 0 } )
		AAdd( aCampos, { "TMPHRS"		, "N",       17, 2 } )
		AAdd( aCampos, { "TMPBASE"		, "N",       17, 2 } )
		AAdd( aCampos, { "TMPPERC"		, "N",       17, 2 } )
		AAdd( aCampos, { "TMPVAL"		, "N",       17, 2 } )
		AAdd( aCampos, { "TMPOCORREN"	, "N",       17, 2 } )
		AAdd( aCampos, { "TMPTIPO"		, "C",       02, 0 } )
		AAdd( aCampos, { "TMPTPC"		, "C",       01, 0 } )
		MsCreate(cTableTmp,aCampos,"TOPCONN")
		
		MsOpenDbf( .T. , __cRdd , cTableTmp , "QTMP" , .F. )
		
		For nx := 1 to Len(aGPSVal)
			For ny := 1 to Len(aGPSVal[nX, 2])
				Reclock ("QTMP",.T.)
				TMPFILIAL	:= 	aGPSVal[nX, 1]
				TMPCC		:= 	aGPSVal[nX, 2, nY, 1]
				TMPMAT		:= 	"zzzzzz"
				TMPPD		:= 	aGPSVal[nX, 2, nY, 2]
				TMPHRS		:= 	0
				TMPBASE		:= 	aGPSVal[nX, 2, nY, 3]
				TMPPERC		:= 	aGPSVal[nX, 2, nY, 4]
				TMPVAL		:= 	If(aGpsVal[nX, 2, nY, 5] <> 0,aGpsVal[nX, 2, nY, 5],round(aGpsVal[nX, 2, nY, 3]*aGpsVal[nX, 2, nY, 4]/100,2))
				TMPOCORREN	:= 	1
				TMPTIPO     := 	cQryTipo
				TMPTPC		:= 	AllTrim(str(nTpContr))
				QTMP-> (msUnlock())
			Next nY
		Next nx
		
		//QTMP->( dbCloseArea() )
	Endif
Endif
cQuery	:= "SELECT COUNT(RA_TPCONTR) NLASTREC "
cQuery	+= "FROM " + RetSqlName("SRA") + " SRA "
cQuery	+= "WHERE RA_TPCONTR = ' '  AND  SRA." + cDel
cQuery	:= ChangeQuery( cQuery )
IF ( MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),"__QRYCOUNT",.T.,.T.) )
	nTpCtr := 	__QRYCOUNT->NLASTREC
	__QRYCOUNT->( dbCloseArea() )
Endif
If nTpCtr > 0
	cQuery := "UPDATE "+RetSqlName("SRA")+ " SET RA_TPCONTR = '1'  WHERE RA_TPCONTR = ' '" +CRLF
	TcSqlExec(cQuery)
Endif

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de variaveis da procedure                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
cDeclare := "Declare @RZ_FILIAL char(" + Alltrim(str(FWGETTAMFILIAL)) + ")" +CRLF
cDeclare += "Declare @RZ_CC char(" + nTamSx3 + ")"  +CRLF
cDeclare += "Declare @RZ_MAT char(6)"  +CRLF
cDeclare += "Declare @RZ_PD char(3)" +CRLF
cDeclare += "Declare @RZ_HRS float" +CRLF
cDeclare += "Declare @RZ_VAL float" +CRLF
cDeclare += "Declare @RZ_OCORREN float" +CRLF
cDeclare += "Declare @RZ_TIPO char(2)" +CRLF
cDeclare += "Declare @RZ_TPC char(1)" +CRLF
cDeclare += "Declare @MaxRecno integer "  +CRLF
cDeclare += "Declare @Desc15 varchar(100)"  +CRLF
cDeclare += "Declare @RxCod varchar(20)"  +CRLF
cDeclare += "Declare @vcCC char(" +  nTamSx3 + ")"  +CRLF
cDeclare += "Declare @vcFil char(" + Alltrim(str(FWGETTAMFILIAL)) + ")"  +CRLF
cDeclare += "Declare @vcPD char(3)"  +CRLF
cDeclare += "Declare @vcTPC char(1)"  +CRLF
cDeclare += "Declare @vvVal Float"  +CRLF
cDeclare += "Declare @vcPerc Float"  +CRLF
cDeclare += "Declare @vvValFim Float"  +CRLF
cDeclare += "Declare @Recno15 integer "  +CRLF
cDeclare += "Declare @Compr integer "  +CRLF
cDeclare += "Declare @iNroRegs integer "  +CRLF
cDeclare += "Declare @iTranCount Integer"+CRLF
If lItemClVl
	cDeclare += "Declare @lTemItemRC char(" + nTamRZItem + ")"  +CRLF
	cDeclare += "Declare @lTemClVlRC char(" + nTamRZClas + ")"  +CRLF
	cDeclare += "Declare @lTemItemRZ char(" + nTamRZItem + ")"  +CRLF
	cDeclare += "Declare @lTemClVlRZ char(" + nTamRZClas + ")"  +CRLF
Endif
cIni	:= "begin "  +CRLF
cDelete	:= "	SELECT @OUT_RESULTADO = '0'" +CRLF
cDelete	+= "	Select @iNroRegs = 0"+CRLF

//CURSOR PARA INSERIR TODOS OS FUNCIONARIOS
If cEncInss == "S"
	If lFolPgto
		cFlFun := "declare curFun insensitive cursor for"  +CRLF
		cFlFun += "select " +CRLF
		cFlFun += "RC_FILIAL , " +CRLF
		cFlFun += "RC_CC , " +CRLF
		cFlFun += "RC_MAT , " +CRLF
		cFlFun += "RC_PD , " +CRLF
		cFlFun += "SUM(RC_HORAS) as RC_HORAS, " +CRLF
		cFlFun += "SUM(RC_VALOR) as RC_VALOR, "  +CRLF
		cFlFun += "COUNT( RC_PD ) RZ_OCORREN," +CRLF
		cFlFun += "'FL' as RZ_TIPO, "  +CRLF
		cFlFun += "RA_TPCONTR "
		
		If lItemClVl
			cFlFun += ", RC_ITEM,RC_CLVL " +CRLF
		Endif
		
		cFlFun += "from " + cAliasSRA + " SRA," + cArqSRC + " SRC "  +CRLF
		cFlFun += "where " +CRLF
		cFlFun += "RC_FILIAL   >='"+ cFilDe +"'" + " and" +CRLF
		cFlFun += "RC_FILIAL   <='"+ cFilAte+"'" + " and" +CRLF
		cFlFun += "SRC." + cDel + " AND " +CRLF
		cFlFun += "SRA." + cDel + " AND "  +CRLF
		cFlFun += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
		cFlFun += "RC_FILIAL = RA_FILIAL and " +CRLF
		cFlFun += "RC_MAT = RA_MAT" +CRLF
		If lItemClVl
			cFlFun += "GROUP BY RC_FILIAL, RC_MAT, RC_CC, RC_PD,RA_TPCONTR,RC_ITEM,RC_CLVL" +CRLF
		Else
			cFlFun += "GROUP BY RC_FILIAL, RC_MAT, RC_CC, RC_PD,RA_TPCONTR" +CRLF
		Endif
		cFlFun += "ORDER BY 1, 2, 4, 9 " +CRLF
		cFlFun += "for read only"  +CRLF
		cFlFun += "open curFun"  +CRLF
		
		If lItemClVl
			cFlFun += "fetch curFun into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
		Else
			cFlFun += "fetch curFun into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
		Endif
		
		cFlFun += "while (@@fetch_Status = 0) begin "  +CRLF
		
		/* ------------- Tratamento para executar Commit a cada  registros --------------- */
		cFlFun += "      select @iNroRegs = @iNroRegs + 1"+CRLF
		cFlFun += "		If @iNroRegs = 1"+CRLF
		cFlFun += "			begin"+CRLF
		If !("MSSQL"$tcGetDB())
			cFlFun += "         Begin Transaction"+CRLF
		Endif
		cFlFun += "         	Select @iNroRegs = @iNroRegs"+CRLF
		cFlFun += "			End"+CRLF
		cFlFun += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
		cFlFun += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
		If lItemClVl
			cFlFun += "		insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
			cFlFun += "		values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ,@MaxRecno )" +CRLF
		Else
			cFlFun += "		insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
			cFlFun += "		values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
		Endif
		
		//Commit a cada 1024 linhas
		
		cFlFun += "			If @iNroRegs = 1024 "+CRLF
		cFlFun += "				begin"+CRLF
		If !("MSSQL"$tcGetDB())
			cFlFun += "         	Commit Transaction "+CRLF
		Endif
		cFlFun += "					Select @iNroRegs = 0"+CRLF
		
		cFlFun += "				End"+CRLF
		If lItemClVl
			cFlFun += "fetch curFun into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
		Else
			cFlFun += "fetch curFun into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
		Endif
		cFlFun += "end"  +CRLF
		cFlFun += "	If @iNroRegs > 0 "+CRLF
		cFlFun += "		begin"+CRLF
		cFlFun += "			select @iNroRegs = 0"+CRLF
		cFlFun += "			Select @iTranCount  = 0"+CRLF
		If !("MSSQL"$tcGetDB())
			cFlFun += "		Commit Transaction"+CRLF
		Endif
		cFlFun += "     End"+CRLF
		cFlFun += "close curFun"  +CRLF
		cFlFun += "deallocate curFun" +CRLF
	Endif
	
	If lFol13Sl
		c13Fun := "declare curFun13 insensitive cursor for"  +CRLF
		c13Fun += "select " +CRLF
		c13Fun += "RI_FILIAL , " +CRLF
		c13Fun += "RI_CC , " +CRLF
		c13Fun += "RI_MAT , " +CRLF
		c13Fun += "RI_PD , " +CRLF
		c13Fun += "SUM(RI_HORAS) as RI_HORAS, " +CRLF
		c13Fun += "SUM(RI_VALOR) as RI_VALOR, "  +CRLF
		c13Fun += "COUNT(RI_PD) RZ_OCORREN," +CRLF
		c13Fun += "'13' as RZ_TIPO, "  +CRLF
		c13Fun+= " RA_TPCONTR  "
		
		If lItemClVl
			c13Fun += ", RI_ITEM,RI_CLVL " +CRLF
		Endif
		
		c13Fun += "from " + cAliasSRA + " SRA," + cArqSRI + " SRI "  +CRLF
		c13Fun += "where " +CRLF
		c13Fun += "RI_FILIAL   >='"+ cFilDe +"'" + " and" +CRLF
		c13Fun += "RI_FILIAL   <='"+ cFilAte+"'" + " and" +CRLF
		c13Fun += "SRI." + cDel + " and " +CRLF
		c13Fun += "SRA." + cDel + " AND "  +CRLF
		c13Fun += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
		c13Fun += "RI_FILIAL = RA_FILIAL and " +CRLF
		c13Fun += "RI_MAT = RA_MAT" +CRLF
		If lItemClVl
			c13Fun += "group by RI_FILIAL, RI_MAT, RI_CC, RI_PD,RA_TPCONTR, RI_ITEM,RI_CLVL " +CRLF
		Else
			c13Fun += "group by RI_FILIAL, RI_MAT, RI_CC, RI_PD,RA_TPCONTR " +CRLF
		Endif
		c13Fun += "ORDER BY 1, 2, 4, 9 " +CRLF
		c13Fun += "for read only"  +CRLF
		c13Fun += "open curFun13"  +CRLF
		
		If lItemClVl
			c13Fun += "fetch curFun13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
		Else
			c13Fun += "fetch curFun13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
		Endif
		
		c13Fun += "while (@@fetch_Status = 0) begin "  +CRLF
		c13Fun += "      select @iNroRegs = @iNroRegs + 1"+CRLF
		c13Fun += "      If @iNroRegs = 1 begin"+CRLF
		
		If !("MSSQL"$tcGetDB())
			c13Fun += "         Begin Transaction"+CRLF
		Endif
		
		c13Fun += "         Select @iNroRegs = @iNroRegs"+CRLF
		c13Fun += "      End"+CRLF
		c13Fun += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
		c13Fun += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
		
		If lItemClVl
			c13Fun += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
			c13Fun += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,@lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
		Else
			c13Fun += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
			c13Fun += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
		Endif
		
		//Commit a cada 1024 linhas
		
		c13Fun += "      If @iNroRegs = 1024 begin"+CRLF
		If !("MSSQL"$tcGetDB())
			c13Fun += "      Commit Transaction"+CRLF
		Endif
		c13Fun += "      select @iNroRegs = 0"+CRLF
		c13Fun += "      End"+CRLF
		If lItemClVl
			c13Fun += "fetch curFun13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
		Else
			c13Fun += "fetch curFun13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
		Endif
		c13Fun += "end"  +CRLF
		c13Fun += "	If @iNroRegs > 0 begin"+CRLF
		c13Fun +=	"		select @iNroRegs = 0"+CRLF
		c13Fun += "       Select @iTranCount  = 0"+CRLF
		If !("MSSQL"$tcGetDB())
			c13Fun += "		Commit Transaction"+CRLF
		Endif
		c13Fun += "      End"+CRLF
		c13Fun += "close curFun13"  +CRLF
		c13Fun += "deallocate curFun13" +CRLF
	Endif
	
	cFim := "end "  +CRLF
Endif

//CURSOR PARA INSERIR QUEBRA POR FILIAL
cIni := "begin "  +CRLF
If lFolPgto
	cFlFil += "declare curFil insensitive cursor for"  +CRLF
	cFlFil += "select DISTINCT RC_FILIAL as RZ_FILIAL, "  +CRLF
	cFlFil += "'zzzzzzzzz' as RZ_CC, "  +CRLF
	cFlFil += "'zzzzzz' as RZ_MAT, "  +CRLF
	cFlFil += "RC_PD as RZ_PD, "  +CRLF
	cFlFil += "SUM(RC_HORAS) as RZ_HRS, "  +CRLF
	cFlFil += "ROUND(SUM(RC_VALOR),2) as RZ_VAL, "  +CRLF
	cFlFil += "COUNT( RC_PD ) RZ_OCORREN, "  +CRLF
	cFlFil += "'FL' as RZ_TIPO, " +CRLF
	cFlFil += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		cFlFil += ", RC_ITEM,RC_CLVL " +CRLF
	Endif
	cFlFil += "from " + cAliasSRA + " SRA," + cArqSRC + " SRC " +CRLF
	cFlFil += "where RC_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	cFlFil += "RC_FILIAL   <='"+ cFilAte +"'" + " AND"  +CRLF
	cFlFil += "SRC." + cDel + " AND "  +CRLF
	cFlFil += "SRA." + cDel + " AND "  +CRLF
	cFlFil += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	cFlFil += "RC_FILIAL = RA_FILIAL AND "  +CRLF
	cFlFil += "RC_MAT = RA_MAT "  +CRLF
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ No caso de encargos sintetcos (MV_ENCINSS = N), para os autonomos  ≥
	//≥ freteiros/carreteiros o INSS SEST/SENTAT (id. 437) tem seu valor   ≥
	//≥ replicado para a verba de %Terceiros (id. 149) e esta eh gerada no ≥
	//≥ SRC. Nesse ponto desprezamos esta verba pois seu totalizador sera  ≥
	//≥ gerado na procedure de encargos.                                   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If cEncInss == "N"
		cFlFil += "AND NOT EXISTS (	"  +CRLF
		cFlFil += "					SELECT 1 "
		cFlFil += "					FROM " + cAliasSRA + " SRA1," + cArqSRC + " SRC1," + cAliasSRV + " SRV1 " +CRLF
		cFlFil += "					WHERE	SRC1." + cDel + " AND "  +CRLF
		cFlFil += "							SRA1." + cDel + " AND "  +CRLF
		cFlFil += "							SRV1." + cDel + " AND "  +CRLF
		cFlFil += "							SRC1.RC_FILIAL = SRA1.RA_FILIAL AND "  +CRLF
		cFlFil += "							SRC1.RC_MAT = SRA1.RA_MAT AND "  +CRLF
		cFlFil += "							SRC1.RC_PD = SRV1.RV_COD AND "  +CRLF
		cFlFil += "							SRV1.RV_CODFOL = '149' AND "  +CRLF
		cFlFil += "							SRV1.RV_FILIAL = "+ cSUBSTR + "(SRA.RA_FILIAL,1," +cTamSRVFil+ ") AND "  +CRLF
		cFlFil += "							SRA1.RA_CATFUNC = 'A' AND "  +CRLF
		cFlFil += "							SRA1.RA_CATEG = '15' AND "  +CRLF
		cFlFil += "							SRA1.RA_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cFlFil += "							SRA1.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
		cFlFil += "							SRA1.RA_MAT = SRA.RA_MAT AND "  +CRLF
		cFlFil += "							SRC1.RC_PD = SRC.RC_PD "  +CRLF
		cFlFil += "					) "  +CRLF
	EndIf
	
	If lItemClVl
		cFlFil += "GROUP BY RC_FILIAL, RC_PD, RA_TPCONTR, RC_ITEM, RC_CLVL "  +CRLF
	Else
		cFlFil += "GROUP BY RC_FILIAL, RC_PD, RA_TPCONTR "  +CRLF
	Endif
	cFlFil += "ORDER BY 1, 2, 4, 9 " +CRLF
	cFlFil += "OPEN curFil"  +CRLF
	If lItemClVl
		cFlFil += "fetch curFil into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlFil += "fetch curFil into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlFil += "while (@@fetch_Status = 0) begin "  +CRLF
	cFlFil += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	cFlFil += "		If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlFil += "         Begin Transaction"+CRLF
	Endif
	cFlFil += "         Select @iNroRegs = @iNroRegs"+CRLF
	cFlFil += "		End"+CRLF
	cFlFil += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	cFlFil += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		cFlFil += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		cFlFil += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		cFlFil += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		cFlFil += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	
	//Commit a cada 1024 linhas
	
	cFlFil += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlFil += "         Commit Transaction "+CRLF
	Endif
	cFlFil += "         select @iNroRegs = 0"+CRLF
	cFlFil += "      End"+CRLF
	If lItemClVl
		cFlFil += "fetch curFil into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlFil += "fetch curFil into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlFil += "End"  +CRLF
	cFlFil += "   If @iNroRegs > 0  begin"+CRLF
	cFlFil +=	"		select @iNroRegs = 0"+CRLF
	cFlFil += "      Select @iTranCount  = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlFil += "      Commit Transaction"+CRLF
	Endif
	cFlFil += "   End"+CRLF
	cFlFil += "Close curFil"  +CRLF
	cFlFil += "Deallocate curFil"  +CRLF
Endif
If lFol13Sl
	c13Fil += "Declare curFil13 insensitive cursor for"  +CRLF
	c13Fil += "SELECT DISTINCT RI_FILIAL as RZ_FILIAL, "  +CRLF
	c13Fil += "'zzzzzzzzz' as RZ_CC, "  +CRLF
	c13Fil += "'zzzzzz' as RZ_MAT, "  +CRLF
	c13Fil += "RI_PD as RZ_PD, "  +CRLF
	c13Fil += "SUM(RI_HORAS) as RZ_HRS, "  +CRLF
	c13Fil += "ROUND(SUM(RI_VALOR),2) as RZ_VAL, "  +CRLF
	c13Fil += "COUNT(RI_PD) RZ_OCORREN, "  +CRLF
	c13Fil += "'13' as RZ_TIPO, " +CRLF
	c13Fil += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		c13Fil += ", RI_ITEM,RI_CLVL " +CRLF
	Endif
	c13Fil += "FROM " + cAliasSRA + " SRA," + cArqSRI + " SRI " +CRLF
	c13Fil += "WHERE RI_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	c13Fil += "RI_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	c13Fil += "SRI." + cDel + " AND "  +CRLF
	c13Fil += "SRA." + cDel + " AND "  +CRLF
	c13Fil += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	c13Fil += "RI_FILIAL = RA_FILIAL AND "  +CRLF
	c13Fil += "RI_MAT = RA_MAT "  +CRLF
	If lItemClVl
		c13Fil += "GROUP BY RI_FILIAL, RI_PD, RA_TPCONTR, RI_ITEM,RI_CLVL "  +CRLF
	Else
		c13Fil += "GROUP BY RI_FILIAL, RI_PD, RA_TPCONTR "  +CRLF
	Endif
	c13Fil += "ORDER BY 1, 2, 4, 9 " +CRLF
	c13Fil += "OPEN curFil13"  +CRLF
	If lItemClVl
		c13Fil += "fetch curFil13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13Fil += "fetch curFil13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13Fil += "while (@@fetch_Status = 0) begin "  +CRLF
	c13Fil += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	c13Fil += "      If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13Fil += "         Begin Transaction"+CRLF
	Endif
	c13Fil += "         Select @iNroRegs = @iNroRegs"+CRLF
	c13Fil += "      End"+CRLF
	c13Fil += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	c13Fil += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		c13Fil += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		c13Fil += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		c13Fil += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		c13Fil += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	c13Fil += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13Fil += "         Commit Transaction"+CRLF
	Endif
	c13Fil += "         select @iNroRegs = 0"+CRLF
	c13Fil += "      End"+CRLF
	If lItemClVl
		c13Fil += "fetch curFil13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13Fil += "fetch curFil13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13Fil += "End"  +CRLF
	c13Fil += "   If @iNroRegs > 0  begin"+CRLF
	c13Fil +=	"		select @iNroRegs = 0"+CRLF
	c13Fil += "      Select @iTranCount  = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		c13Fil += "      Commit Transaction "+CRLF
	Endif
	c13Fil += "   End"+CRLF
	c13Fil += "Close curFil13"  +CRLF
	c13Fil += "Deallocate curFil13"  +CRLF
Endif

cFim := "End "  +CRLF

//SOMATORIA POR CENTRO DE CUSTO
cIni := "Begin "  +CRLF

If lFolPgto
	cFlCc += "Declare curCC insensitive cursor for"  +CRLF
	cFlCc += "SELECT DISTINCT RC_FILIAL as RZ_FILIAL,"  +CRLF
	cFlCc += "RC_CC as RZ_CC,"  +CRLF
	cFlCc += "'zzzzzz' as RZ_MAT, "  +CRLF
	cFlCc += "RC_PD as RZ_PD, "  +CRLF
	cFlCc += "SUM(RC_HORAS) as RZ_HRS, "  +CRLF
	cFlCc += "ROUND(SUM(RC_VALOR),2) as RZ_VAL,"  +CRLF
	cFlCc += "COUNT( RC_PD ) RZ_OCORREN, "  +CRLF
	cFlCc += "'FL' as RZ_TIPO, " +CRLF
	cFlCc += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		cFlCc += ", RC_ITEM,RC_CLVL " +CRLF
	Endif
	cFlCc += "FROM " + cAliasSRA + " SRA," + cArqSRC + " SRC " +CRLF
	cFlCc += "WHERE RC_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	cFlCc += "RC_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	cFlCc += "SRC." + cDel + " AND "  +CRLF
	cFlCc += "SRA." + cDel + " AND "  +CRLF
	cFlCc += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	cFlCc += "RC_FILIAL = RA_FILIAL AND RC_MAT = RA_MAT "  +CRLF
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ No caso de encargos sintetcos (MV_ENCINSS = N), para os autonomos  ≥
	//≥ freteiros/carreteiros o INSS SEST/SENTAT (id. 437) tem seu valor   ≥
	//≥ replicado para a verba de %Terceiros (id. 149) e esta eh gerada no ≥
	//≥ SRC. Nesse ponto desprezamos esta verba pois seu totalizador sera  ≥
	//≥ gerado na procedure de encargos.                                   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If cEncInss == "N"
		cFlCc += "AND NOT EXISTS (	"  +CRLF
		cFlCc += "					SELECT 1 "
		cFlCc += "					from " + cAliasSRA + " SRA1," + cArqSRC + " SRC1," + cAliasSRV + " SRV1 " +CRLF
		cFlCc += "					where	SRC1." + cDel + " AND "  +CRLF
		cFlCc += "							SRA1." + cDel + " AND "  +CRLF
		cFlCc += "							SRV1." + cDel + " AND "  +CRLF
		cFlCc += "							SRC1.RC_FILIAL = SRA1.RA_FILIAL AND "  +CRLF
		cFlCc += "							SRC1.RC_MAT = SRA1.RA_MAT AND "  +CRLF
		cFlCc += "							SRC1.RC_PD = SRV1.RV_COD AND "  +CRLF
		cFlCc += "							SRV1.RV_CODFOL = '149' AND "  +CRLF
		cFlCc += "							SRV1.RV_FILIAL = "+ cSUBSTR + "(SRA.RA_FILIAL,1," +cTamSRVFil+ ") AND "  +CRLF
		cFlCc += "							SRA1.RA_CATFUNC = 'A' AND "  +CRLF
		cFlCc += "							SRA1.RA_CATEG = '15' AND "  +CRLF
		cFlCc += "							SRA1.RA_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cFlCc += "							SRA1.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
		cFlCc += "							SRA1.RA_MAT = SRA.RA_MAT AND "  +CRLF
		cFlCc += "							SRC1.RC_PD = SRC.RC_PD "  +CRLF
		cFlCc += "					) "  +CRLF
	EndIf
	
	If lItemClVl
		cFlCc += "GROUP BY RC_FILIAL, RC_CC, RC_PD, RA_TPCONTR, RC_ITEM,RC_CLVL"  +CRLF
	Else
		cFlCc += "GROUP BY RC_FILIAL, RC_CC, RC_PD, RA_TPCONTR"  +CRLF
	Endif
	cFlCc += "ORDER BY 1, 2, 4, 9 " +CRLF
	cFlCc += "OPEN curCC"  +CRLF
	If lItemClVl
		cFlCc += "fetch curCC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlCc += "fetch curCC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlCc += "while (@@fetch_Status = 0) begin "  +CRLF
	cFlCc += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	cFlCc += "      If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlCc += "         Begin Transaction"+CRLF
	Endif
	cFlCc += "         Select @iNroRegs = @iNroRegs"+CRLF
	cFlCc += "      End"+CRLF
	cFlCc += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	cFlCc += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		cFlCc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		cFlCc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		cFlCc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		cFlCc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	
	//Commit a cada 1024 linhas
	
	cFlCc += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlCc += "         Commit Transaction"+CRLF
	Endif
	cFlCc += "         select @iNroRegs = 0"+CRLF
	cFlCc += "      End"+CRLF
	If lItemClVl
		cFlCc += "fetch curCC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlCc += "fetch curCC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlCc += "End"  +CRLF
	cFlCc += "   If @iNroRegs > 0  begin"+CRLF
	cFlCc += "		select @iNroRegs = 0"+CRLF
	cFlCc += "      select @iTranCount = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlCc += "      Commit Transaction"+CRLF
	Endif
	cFlCc += "   End"+CRLF
	cFlCc += "Close curCC"  +CRLF
	cFlCc += "Deallocate curCC"  +CRLF
	
Endif

If lFol13Sl
	c13cc += "Declare curCC13 insensitive cursor for"  +CRLF
	c13cc += "SELECT DISTINCT RI_FILIAL as RZ_FILIAL,"  +CRLF
	c13cc += "RI_CC as RZ_CC,"  +CRLF
	c13cc += "'zzzzzz' as RZ_MAT, "  +CRLF
	c13cc += "RI_PD as RZ_PD, "  +CRLF
	c13cc += "SUM(RI_HORAS) as RZ_HRS, "  +CRLF
	c13cc += "ROUND(SUM(RI_VALOR),2) as RZ_VAL,"  +CRLF
	c13cc += "COUNT( RI_PD ) RZ_OCORREN, "  +CRLF
	c13cc += "'13' as RZ_TIPO, " +CRLF
	c13cc += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		c13cc += ", RI_ITEM,RI_CLVL " +CRLF
	Endif
	c13cc += "FROM " + cAliasSRA + " SRA," + cArqSRI + " SRI " +CRLF
	c13cc += "WHERE RI_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	c13cc += "RI_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	c13cc += "SRI." + cDel + " AND "  +CRLF
	c13cc += "SRA." + cDel + " AND "  +CRLF
	c13Cc += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	c13cc += "RI_FILIAL = RA_FILIAL AND RI_MAT = RA_MAT "  +CRLF
	If lItemClVl
		c13cc += "GROUP BY RI_FILIAL, RI_CC, RI_PD, RA_TPCONTR, RI_ITEM,RI_CLVL "  +CRLF
	Else
		c13cc += "GROUP BY RI_FILIAL, RI_CC, RI_PD, RA_TPCONTR"+CRLF
	Endif
	c13cc += "ORDER BY 1, 2, 4, 9 " +CRLF
	c13cc += "OPEN curCC13"  +CRLF
	If lItemClVl
		c13cc += "fetch curCC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13cc += "fetch curCC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13cc += "while (@@fetch_Status = 0) begin "  +CRLF
	c13cc += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	c13cc += "      If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13cc += "         Begin Transaction"+CRLF
	Endif
	c13cc += "         Select @iNroRegs = @iNroRegs"+CRLF
	c13cc += "      End"+CRLF
	c13cc += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	c13cc += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		c13cc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		c13cc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,  @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		c13cc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		c13cc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	
	//Commit a cada 1024 linhas
	
	c13cc += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13cc += "         Commit Transaction"+CRLF
	Endif
	c13cc += "         select @iNroRegs = 0"+CRLF
	c13cc += "      End"+CRLF
	If lItemClVl
		c13cc += "fetch curCC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13cc += "fetch curCC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13cc += "End"  +CRLF
	c13cc += "   If @iNroRegs > 0  begin"+CRLF
	c13cc += "		select @iNroRegs = 0"+CRLF
	c13cc += "      select @iTranCount = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		c13cc += "      Commit Transaction"+CRLF
	Endif
	c13cc += "   End"+CRLF
	c13cc += "Close curCC13"  +CRLF
	c13cc += "Deallocate curCC13"  +CRLF
Endif

cFim := "End "  +CRLF

//SOMATORIO POR EMPRESA
cIni := "Begin "  +CRLF

If lFolPgto
	cFlEmp := "Declare curEmp insensitive cursor for"  +CRLF
	cFlEmp += "SELECT DISTINCT "  +CRLF
	cFlEmp += "'" + Replicate("z", FWGETTAMFILIAL) + "' as RZ_FILIAL,"  +CRLF
	cFlEmp += "'zzzzzzzzz' as RZ_CC,"  +CRLF
	cFlEmp += "'zzzzzz' as RZ_MAT, "  +CRLF
	cFlEmp += "RC_PD as RZ_PD, "  +CRLF
	cFlEmp += "SUM(RC_HORAS) as RZ_HRS, "  +CRLF
	cFlEmp += "ROUND(SUM(RC_VALOR),2) as RZ_VAL, "  +CRLF
	cFlEmp += "COUNT( RC_PD ) RZ_OCORREN, "  +CRLF
	cFlEmp += "'FL' as RZ_TIPO, " +CRLF
	cFlEmp += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		cFlEmp += ", RC_ITEM,RC_CLVL " +CRLF
	Endif
	cFlEmp += "FROM " + cAliasSRA + " SRA," + cArqSRC + " SRC" +CRLF
	cFlEmp += "WHERE "+CRLF
	cFlEmp += "RC_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	cFlEmp += "RC_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	cFlEmp += "SRC." + cDel + " AND"  +CRLF
	cFlEmp += "SRA." + cDel + " AND "  +CRLF
	cFlEmp += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	cFlEmp += "RC_FILIAL = RA_FILIAL AND "  +CRLF
	cFlEmp += "RC_MAT = RA_MAT "  +CRLF
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ No caso de encargos sintetcos (MV_ENCINSS = N), para os autonomos  ≥
	//≥ freteiros/carreteiros o INSS SEST/SENTAT (id. 437) tem seu valor   ≥
	//≥ replicado para a verba de %Terceiros (id. 149) e esta eh gerada no ≥
	//≥ SRC. Nesse ponto desprezamos esta verba pois seu totalizador sera  ≥
	//≥ gerado na procedure de encargos.                                   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If cEncInss == "N"
		cFlEmp += "AND NOT EXISTS (	"  +CRLF
		cFlEmp += "					SELECT 1 "
		cFlEmp += "					from " + cAliasSRA + " SRA1," + cArqSRC + " SRC1," + cAliasSRV + " SRV1 " +CRLF
		cFlEmp += "					where	SRC1." + cDel + " AND "  +CRLF
		cFlEmp += "							SRA1." + cDel + " AND "  +CRLF
		cFlEmp += "							SRV1." + cDel + " AND "  +CRLF
		cFlEmp += "							SRC1.RC_FILIAL = SRA1.RA_FILIAL AND "  +CRLF
		cFlEmp += "							SRC1.RC_MAT = SRA1.RA_MAT AND "  +CRLF
		cFlEmp += "							SRC1.RC_PD = SRV1.RV_COD AND "  +CRLF
		cFlEmp += "							SRV1.RV_CODFOL = '149' AND "  +CRLF
		cFlEmp += "							SRV1.RV_FILIAL = "+ cSUBSTR + "(SRA.RA_FILIAL,1," +cTamSRVFil+ ") AND "  +CRLF
		cFlEmp += "							SRA1.RA_CATFUNC = 'A' AND "  +CRLF
		cFlEmp += "							SRA1.RA_CATEG = '15' AND "  +CRLF
		cFlEmp += "							SRA1.RA_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cFlEmp += "							SRA1.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
		cFlEmp += "							SRA1.RA_MAT = SRA.RA_MAT AND "  +CRLF
		cFlEmp += "							SRC1.RC_PD = SRC.RC_PD "  +CRLF
		cFlEmp += "					) "  +CRLF
	EndIf
	
	If lItemClVl
		cFlEmp += "GROUP BY RC_PD, RA_TPCONTR, RC_ITEM, RC_CLVL "  +CRLF
	Else
		cFlEmp += "GROUP BY RC_PD, RA_TPCONTR "  +CRLF
	Endif
	cFlEmp += "ORDER BY 1, 2, 4, 9 " +CRLF
	cFlEmp += "OPEN curEmp"  +CRLF
	If lItemClVl
		cFlEmp += "fetch curEmp into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlEmp += "fetch curEmp into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlEmp += "while (@@fetch_Status = 0) begin "  +CRLF
	cFlEmp += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	cFlEmp += "      If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlEmp += "         Begin Transaction"+CRLF
	Endif
	cFlEmp += "         Select @iNroRegs = @iNroRegs"+CRLF
	cFlEmp += "      End"+CRLF
	cFlEmp += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	cFlEmp += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		cFlEmp += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		cFlEmp += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		cFlEmp += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		cFlEmp += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	
	//Commit a cada 1024 linhas
	
	cFlEmp += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlEmp += "         Commit Transaction"+CRLF
	Endif
	cFlEmp += "         select @iNroRegs = 0"+CRLF
	cFlEmp += "      End"+CRLF
	If lItemClVl
		cFlEmp += "fetch curEmp into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlEmp += "fetch curEmp into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlEmp += "End"  +CRLF
	cFlEmp += "   If @iNroRegs > 0  begin"+CRLF
	cFlEmp +=	"		select @iNroRegs = 0"+CRLF
	cFlEmp += "      select @iTranCount = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlEmp += "      Commit Transaction"+CRLF
	Endif
	cFlEmp += "   End"+CRLF
	cFlEmp += "Close curEmp"  +CRLF
	cFlEmp += "Deallocate curEmp"  +CRLF
Endif

If lFol13Sl
	c13Emp := "Declare curEmp13 insensitive cursor for"  +CRLF
	c13Emp += "SELECT "  +CRLF
	c13Emp += "'" + Replicate("z", FWGETTAMFILIAL) + "' as RZ_FILIAL,"  +CRLF
	c13Emp += "'zzzzzzzzz' as RZ_CC,"  +CRLF
	c13Emp += "'zzzzzz' as RZ_MAT, "  +CRLF
	c13Emp += "RI_PD as RZ_PD, "  +CRLF
	c13Emp += "SUM(RI_HORAS) as RZ_HRS, "  +CRLF
	c13Emp += "ROUND(SUM(RI_VALOR),2) as RZ_VAL, "  +CRLF
	c13Emp += "COUNT( RI_PD ) RZ_OCORREN, "  +CRLF
	c13Emp += "'13' as RZ_TIPO, " +CRLF
	c13Emp += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		c13Emp += ", RI_ITEM,RI_CLVL " +CRLF
	Endif
	c13Emp += "FROM " + cAliasSRA + " SRA," + cArqSRI + " SRI" +CRLF
	c13Emp += "WHERE "
	c13Emp += "RI_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	c13Emp += "RI_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	c13Emp += "SRI." + cDel + " AND"  +CRLF
	c13Emp += "SRA." + cDel + " AND "  +CRLF
	c13Emp += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	c13Emp += "RI_FILIAL = RA_FILIAL AND "  +CRLF
	c13Emp += "RI_MAT = RA_MAT "  +CRLF
	If lItemClVl
		c13Emp += "GROUP BY RI_PD, RA_TPCONTR, RI_ITEM,RI_CLVL "  +CRLF
	Else
		c13Emp += "GROUP BY RI_PD, RA_TPCONTR "  +CRLF
	Endif
	c13Emp += "ORDER BY 1, 2, 4, 9 " +CRLF
	c13Emp += "OPEN curEmp13"  +CRLF
	If lItemClVl
		c13Emp += "fetch curEmp13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13Emp += "fetch curEmp13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13Emp += "while (@@fetch_Status = 0) begin "  +CRLF
	c13Emp += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	c13Emp += "      If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13Emp += "         Begin Transaction"+CRLF
	Endif
	c13Emp += "         Select @iNroRegs = @iNroRegs"+CRLF
	c13Emp += "      End"+CRLF
	c13Emp += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	c13Emp += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		c13Emp += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		c13Emp += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		c13Emp += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		c13Emp += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	
	//Commit a cada 1024 linhas
	
	c13Emp += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13Emp += "         Commit Transaction"+CRLF
	Endif
	c13Emp += "         select @iNroRegs = 0"+CRLF
	c13Emp += "      End"+CRLF
	If lItemClVl
		c13Emp += "fetch curEmp13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13Emp += "fetch curEmp13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13Emp += "End"  +CRLF
	c13Emp += "   If @iNroRegs > 0  begin"+CRLF
	c13Emp +=	"		select @iNroRegs = 0"+CRLF
	c13Emp += "      select @iTranCount = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		c13Emp += "      Commit Transaction"+CRLF
	Endif
	c13Emp += "   End"+CRLF
	c13Emp += "Close curEmp13"  +CRLF
	c13Emp += "Deallocate curEmp13"  +CRLF
Endif

cFim := "End "  +CRLF

//TOTAL DE FUNCIONARIOS POR CENTRO DE CUSTO
cIni := "Begin "  +CRLF
If lFolPgto
	cFlFunCc += "Declare curFunCDC insensitive cursor for"  +CRLF
	cFlFunCc += "SELECT DISTINCT "  +CRLF
	cFlFunCc += "RC_FILIAL RZ_FILIAL,"  +CRLF
	cFlFunCc += "RC_CC RZ_CC,"  +CRLF
	cFlFunCc += "'zzzzzz' as RZ_MAT,"  +CRLF
	cFlFunCc += "'zzz' as RZ_PD,"  +CRLF
	cFlFunCc += "0 RZ_HRS,"  +CRLF
	cFlFunCc += "0 RZ_VAL,"  +CRLF
	cFlFunCc += "COUNT(DISTINCT  RC_MAT) RZ_OCORREN,"  +CRLF
	cFlFunCc += "'FL' as RZ_TIPO, " +CRLF
	cFlFunCc +="RA_TPCONTR as RZ_TPC "
	If lItemClVl
		cFlFunCc += ", RC_ITEM,RC_CLVL " +CRLF
	Endif
	cFlFunCc += "FROM " + cAliasSRA + " SRA," + cArqSRC + " SRC" +CRLF
	cFlFunCc += "WHERE RC_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	cFlFunCc += "RC_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	cFlFunCc += "SRC." + cDel + " AND "  +CRLF
	cFlFunCc += "SRA." + cDel + " AND "  +CRLF
	cFlFunCc += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	cFlFunCc += "RC_FILIAL = RA_FILIAL AND "  +CRLF
	cFlFunCc += "RC_MAT = RA_MAT "  +CRLF
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ No caso de encargos sintetcos (MV_ENCINSS = N), para os autonomos  ≥
	//≥ freteiros/carreteiros o INSS SEST/SENTAT (id. 437) tem seu valor   ≥
	//≥ replicado para a verba de %Terceiros (id. 149) e esta eh gerada no ≥
	//≥ SRC. Nesse ponto desprezamos esta verba pois seu totalizador sera  ≥
	//≥ gerado na procedure de encargos.                                   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If cEncInss == "N"
		cFlFunCc += "AND NOT EXISTS (	"  +CRLF
		cFlFunCc += "					SELECT 1 "
		cFlFunCc += "					from " + cAliasSRA + " SRA1," + cArqSRC + " SRC1," + cAliasSRV + " SRV1 " +CRLF
		cFlFunCc += "					where	SRC1." + cDel + " AND "  +CRLF
		cFlFunCc += "							SRA1." + cDel + " AND "  +CRLF
		cFlFunCc += "							SRV1." + cDel + " AND "  +CRLF
		cFlFunCc += "							SRC1.RC_FILIAL = SRA1.RA_FILIAL AND "  +CRLF
		cFlFunCc += "							SRC1.RC_MAT = SRA1.RA_MAT AND "  +CRLF
		cFlFunCc += "							SRC1.RC_PD = SRV1.RV_COD AND "  +CRLF
		cFlFunCc += "							SRV1.RV_CODFOL = '149' AND "  +CRLF
		cFlFunCc += "							SRV1.RV_FILIAL = "+ cSUBSTR + "(SRA.RA_FILIAL,1," +cTamSRVFil+ ") AND "  +CRLF
		cFlFunCc += "							SRA1.RA_CATFUNC = 'A' AND "  +CRLF
		cFlFunCc += "							SRA1.RA_CATEG = '15' AND "  +CRLF
		cFlFunCc += "							SRA1.RA_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cFlFunCc += "							SRA1.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
		cFlFunCc += "							SRA1.RA_MAT = SRA.RA_MAT AND "  +CRLF
		cFlFunCc += "							SRC1.RC_PD = SRC.RC_PD "  +CRLF
		cFlFunCc += "					) "  +CRLF
	EndIf
	
	If lItemClVl
		cFlFunCc += "GROUP BY RC_FILIAL, RC_CC, RA_TPCONTR, RC_ITEM, RC_CLVL "  +CRLF
	Else
		cFlFunCc += "GROUP BY RC_FILIAL, RC_CC, RA_TPCONTR "  +CRLF
	Endif
	cFlFunCc += "ORDER BY 1, 2, 4, 9 " +CRLF
	cFlFunCc += "OPEN curFunCDC"  +CRLF
	If lItemClVl
		cFlFunCc += "fetch curFunCDC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlFunCc += "fetch curFunCDC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlFunCc += "while (@@fetch_Status = 0) begin "  +CRLF
	cFlFunCc += "      select @iNroRegs = @iNroRegs + 1"+CRLF
	cFlFunCc += "      If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlFunCc += "         Begin Transaction"+CRLF
	Endif
	cFlFunCc += "         Select @iNroRegs = @iNroRegs"+CRLF
	cFlFunCc += "      End"+CRLF
	cFlFunCc += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	cFlFunCc += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		cFlFunCc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		cFlFunCc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,  @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		cFlFunCc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		cFlFunCc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	
	//Commit a cada 1024 linhas
	
	cFlFunCc += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlFunCc += "         Commit Transaction"+CRLF
	Endif
	cFlFunCc += "         select @iNroRegs = 0"+CRLF
	cFlFunCc += "      End"+CRLF
	If lItemClVl
		cFlFunCc += "fetch curFunCDC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cFlFunCc += "fetch curFunCDC into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cFlFunCc += "End"  +CRLF
	cFlFunCc += "   If @iNroRegs > 0  begin"+CRLF
	cFlFunCc +=	"	 select @iNroRegs = 0"+CRLF
	cFlFunCc += "      select @iTranCount = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		cFlFunCc += "      Commit Transaction"+CRLF
	Endif
	cFlFunCc += "   End"+CRLF
	cFlFunCc += "Close curFunCDC"  +CRLF
	cFlFunCc += "Deallocate curFunCDC"  +CRLF
Endif

If lFol13Sl
	c13FunCc += "Declare curFunCDC13 insensitive cursor for"  +CRLF
	c13FunCc += "SELECT DISTINCT "  +CRLF
	c13FunCc += "RI_FILIAL RZ_FILIAL,"  +CRLF
	c13FunCc += "RI_CC RZ_CC,"  +CRLF
	c13FunCc += "'zzzzzz' as RZ_MAT,"  +CRLF
	c13FunCc += "'zzz' as RZ_PD,"  +CRLF
	c13FunCc += "0 RZ_HRS,"  +CRLF
	c13FunCc += "0 RZ_VAL,"  +CRLF
	c13FunCc += "COUNT(DISTINCT  RI_MAT) RZ_OCORREN,"  +CRLF
	c13FunCc += "'13' as RZ_TIPO," +CRLF
	c13FunCc += "RA_TPCONTR as RZ_TPC "
	If lItemClVl
		c13FunCc += ", RI_ITEM,RI_CLVL " +CRLF
	Endif
	c13FunCc += "FROM " + cAliasSRA + " SRA," + cArqSRI + " SRI" +CRLF
	c13FunCc += "WHERE RI_FILIAL   >='"+ cFilDe +"'" + " AND"  +CRLF
	c13FunCc += "RI_FILIAL   <='"+ cFilAte+"'" + " AND"  +CRLF
	c13FunCc += "SRI." + cDel + " AND "  +CRLF
	c13FunCc += "SRA." + cDel + " AND "  +CRLF
	c13FunCc += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
	c13FunCc += "RI_FILIAL = RA_FILIAL AND "  +CRLF
	c13FunCc += "RI_MAT = RA_MAT "  +CRLF
	If lItemClVl
		c13FunCc += "GROUP BY RI_FILIAL, RI_CC, RA_TPCONTR, RI_ITEM,RI_CLVL "  +CRLF
	Else
		c13FunCc += "GROUP BY RI_FILIAL, RI_CC, RA_TPCONTR "  +CRLF
	Endif
	c13FunCc += "ORDER BY 1, 2, 4, 9 " +CRLF
	c13FunCc += "OPEN curFunCDC13"  +CRLF
	If lItemClVl
		c13FunCc += "fetch curFunCDC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13FunCc += "fetch curFunCDC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13FunCc += "while (@@fetch_Status = 0) "  +CRLF
	c13FunCc += "	begin "+CRLF
	c13FunCc += "		select @iNroRegs = @iNroRegs + 1"+CRLF
	c13FunCc += "      	If @iNroRegs = 1 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13FunCc += "		Begin Transaction"+CRLF
	Endif
	c13FunCc += "		Select @iNroRegs = @iNroRegs"+CRLF
	c13FunCc += "		End"+CRLF
	c13FunCc += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
	c13FunCc += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If lItemClVl
		c13FunCc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		c13FunCc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
	Else
		c13FunCc += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		c13FunCc += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
	Endif
	c13FunCc += "      If @iNroRegs = 1024 begin"+CRLF
	If !("MSSQL"$tcGetDB())
		c13FunCc += "         Commit Transaction"+CRLF
	Endif
	c13FunCc += "         select @iNroRegs = 0"+CRLF
	c13FunCc += "      End"+CRLF
	If lItemClVl
		c13FunCc += "fetch curFunCDC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		c13FunCc += "fetch curFunCDC13 into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	c13FunCc += "End"  +CRLF
	c13FunCc += "   If @iNroRegs > 0  begin"+CRLF
	c13FunCc +=	"		select @iNroRegs = 0"+CRLF
	c13FunCc += "      select @iTranCount = 0"+CRLF
	If !("MSSQL"$tcGetDB())
		c13FunCc += "      Commit Transaction"+CRLF
	Endif
	c13FunCc += "   End"+CRLF
	c13FunCc += "Close curFunCDC13"  +CRLF
	c13FunCc += "Deallocate curFunCDC13"  +CRLF
Endif

cFim := "End "  +CRLF

If len(aGPSVal) > 0
	cParam15 := "begin"  +CRLF
	cParam15 += "Declare curParam insensitive cursor for"  +CRLF
	cParam15 += "SELECT"  +CRLF
	cParam15 += "TMPFILIAL RZ_FILIAL,"  +CRLF
	cParam15 += "TMPCC RZ_CC,"  +CRLF
	cParam15 += "TMPMAT as RZ_MAT,"  +CRLF
	cParam15 += "TMPPD as RZ_PD,"  +CRLF
	cParam15 += "TMPHRS RZ_HRS,"  +CRLF
	cParam15 += "TMPVAL RZ_VAL,"  +CRLF
	cParam15 += "TMPOCORREN RZ_OCORREN,"  +CRLF
	cParam15 += "TMPTIPO as RZ_TIPO, " +CRLF
	cParam15 += "TMPTPC as RZ_TPC "
	If lItemClVl
		cParam15 += ", ' ' RC_ITEM,' ' RC_CLVL " +CRLF
	Endif
	cParam15 += "FROM " +  ctableTmp  +CRLF
	cParam15 += "	WHERE TMPFILIAL   >='"+ cFilDe +"'" + " AND "  +CRLF
	cParam15 += "	TMPFILIAL   <='"+ cFilAte+"'" + " AND "  +CRLF
	cParam15 += 	cDel  +CRLF
	cParam15 += "ORDER BY 1, 2, 4, 9 " +CRLF
	cParam15 += "open curParam"  +CRLF
	If lItemClVl
		cParam15 += "fetch curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
	Else
		cParam15 += "fetch curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	Endif
	cParam15 += "   while (@@fetch_Status = 0) begin "  +CRLF
	cParam15 += "	Select  @MaxRecno =  Isnull(Max(" + cRecno + "),1) from " +  cAliasSRZ +CRLF
	cParam15 += "	Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If !("MSSQL"$tcGetDB())
		cParam15 += "		Begin Transaction"  +CRLF
	Endif
	If lItemClVl
		cParam15 += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		cParam15 += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,  @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
		If !("MSSQL"$tcGetDB())
			cParam15 += "		Commit Transaction"  +CRLF
		Endif
		cParam15 += "Fetch  curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ"  +CRLF
	Else
		cParam15 += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		cParam15 += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
		If !("MSSQL"$tcGetDB())
			cParam15 += "		Commit Transaction"  +CRLF
		Endif
		cParam15 += "Fetch  curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC"  +CRLF
	Endif
	cParam15 += "End"  +CRLF
	cParam15 += "close curParam"  +CRLF
	cParam15 += "deallocate curParam"  +CRLF
	cParam15 += "end"  +CRLF
	
	cParam15 += "begin"  +CRLF
	cParam15 += "declare curTotParam insensitive cursor for"  +CRLF
	cParam15 += "select	TMPFILIAL, "  +CRLF
	cParam15 += "'zzzzzzzzz' as TMPCC,"  +CRLF
	cParam15 += "'zzzzzz' as TMPMAT,"  +CRLF
	cParam15 += "TMPPD,"  +CRLF
	cParam15 += "0 AS TMPHRS,"  +CRLF
	cParam15 += "ROUND(Sum(TMPVAL),2) as TMPVAL,"  +CRLF
	cParam15 += "1 AS TMPOCORREN,"  +CRLF
	If lFol13Sl
		cParam15 += "'13' AS TMPTIPO,"  +CRLF
	Else
		cParam15 += "'FL' AS TMPTIPO,"  +CRLF
	Endif
	cParam15 += "TMPTPC AS TMPTPC"   +CRLF
	cParam15 += "from TBLRXTMP"  +CRLF
	cParam15 += "group by TMPFILIAL, TMPPD,TMPHRS,TMPOCORREN,TMPTIPO,TMPTPC"  +CRLF
	cParam15 += "union "+CRLF
	cParam15 += "Select '" + Replicate("z", FWGETTAMFILIAL) + "' as TMPFILIAL, "  +CRLF
	cParam15 += "'zzzzzzzzz' as TMPCC,"  +CRLF
	cParam15 += "'zzzzzz' as TMPMAT,"  +CRLF
	cParam15 += "TMPPD,"  +CRLF
	cParam15 += "0 AS TMPHRS,"  +CRLF
	cParam15 += "ROUND(Sum(TMPVAL),2) as TMPVAL,"  +CRLF
	cParam15 += "1 AS TMPOCORREN,"  +CRLF
	If lFol13Sl
		cParam15 += "'13' AS TMPTIPO,"  +CRLF
	Else
		cParam15 += "'FL' AS TMPTIPO,"  +CRLF
	Endif
	
	cParam15 += "TMPTPC AS TMPTPC"   +CRLF
	cParam15 += "from TBLRXTMP"  +CRLF
	cParam15 += "group by TMPPD,TMPHRS,TMPOCORREN,TMPTIPO,TMPTPC"  +CRLF
	cParam15 += "ORDER BY 1, 2, 4, 9 " +CRLF
	cParam15 += "open curTotParam"  +CRLF
	cParam15 += "fetch curTotParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
	cParam15 += "while (@@fetch_Status = 0) begin "  +CRLF
	cParam15 += "Select  @MaxRecno =  @MaxRecno + 1" +CRLF
	If !("MSSQL"$tcGetDB())
		cParam15 += "		Begin Transaction"  +CRLF
	Endif
	If lItemClVl
		cParam15 += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
		cParam15 += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,  ' ' , ' ', @MaxRecno )" +CRLF
		If !("MSSQL"$tcGetDB())
			cParam15 += "		Commit Transaction"  +CRLF
		Endif
		cParam15 += "Fetch  curTotParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC"  +CRLF
	Else
		cParam15 += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
		cParam15 += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
		If !("MSSQL"$tcGetDB())
			cParam15 += "		Commit Transaction"  +CRLF
		Endif
		cParam15 += "Fetch  curTotParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC"  +CRLF
	Endif
	
	cParam15 += "End"  +CRLF
	cParam15 += "close curTotParam"  +CRLF
	cParam15 += "deallocate curTotParam"  +CRLF
	cParam15 += "end"  +CRLF
Endif



//TOTAL GERAL DE FUNCIONARIOS
cProcTotFun := "begin "  +CRLF
cProcTotFun += "declare curFunGer insensitive cursor for"  +CRLF
cProcTotFun += "Select distinct "  +CRLF
cProcTotFun += "RZ_FILIAL,"  +CRLF
cProcTotFun += "'zzzzzzzzz' as RZ_CC,"  +CRLF
cProcTotFun += "'zzzzzz' as RZ_MAT,"  +CRLF
cProcTotFun += "'zzz' as RZ_PD, "  +CRLF
cProcTotFun += "0 RZ_HRS, "  +CRLF
cProcTotFun += "0 RZ_VAL,"  +CRLF
cProcTotFun += "SUM(RZ_OCORREN) RZ_OCORREN,"  +CRLF
cProcTotFun += "RZ_TIPO, " +CRLF
cProcTotFun += "'"+AllTrim(str(nTpContr))+"'" + "  as RZ_TPC "
If lItemClVl
	cProcTotFun += ", ' ' RZ_ITEM,' ' RZ_CLVL " +CRLF
Endif
cProcTotFun += "from " + cAliasSRZ + " SRZ" +CRLF
cProcTotFun += "where RZ_PD = 'zzz' AND "  +CRLF
cProcTotFun += "RZ_TIPO = '" + cQryTipo+ "' AND " +CRLF
cProcTotFun += "RZ_FILIAL <> '" + Replicate("z", FWGETTAMFILIAL) + "'" +CRLF
cProcTotFun += "AND RZ_TPC = '" + cTPC + "' "  +CRLF
cProcTotFun += "group by RZ_FILIAL, RZ_TIPO, RZ_TPC"  +CRLF

cProcTotFun += "union "  +CRLF
cProcTotFun += "Select distinct "  +CRLF
cProcTotFun += "'" + Replicate("z", FWGETTAMFILIAL) + "' as RZ_FILIAL,"  +CRLF
cProcTotFun += "RZ_TIPO  RZ_CC, " +CRLF
cProcTotFun += "'      ' as RZ_MAT,"  +CRLF
cProcTotFun += "'   ' as RZ_PD,"  +CRLF
cProcTotFun += "0 RZ_HRS, "  +CRLF
cProcTotFun += "0 RZ_VAL, "  +CRLF
cProcTotFun += "0 RZ_OCORREN,"  +CRLF
cProcTotFun += "RZ_TIPO, " +CRLF
cProcTotFun += "'"+AllTrim(str(nTpContr))+"'" + " as RZ_TPC "
If lItemClVl
	cProcTotFun += ", ' ' RZ_ITEM,' ' RZ_CLVL " +CRLF
Endif
cProcTotFun += "from " + cAliasSRZ + " SRZ " +CRLF
cProcTotFun += "where RZ_PD = 'zzz' AND "  +CRLF
cProcTotFun += "RZ_TIPO = '" + cQryTipo+ "' AND " +CRLF
cProcTotFun += "RZ_FILIAL <> '" + Replicate("z", FWGETTAMFILIAL) + "'" +CRLF
cProcTotFun += "AND RZ_TPC = '" + cTPC + "' "  +CRLF
cProcTotFun += "group by RZ_FILIAL, RZ_TIPO, RZ_TPC"  +CRLF
cProcTotFun += "ORDER BY 1, 2, 4, 9 " +CRLF
cProcTotFun += "open curFunGer"  +CRLF
If lItemClVl
	cProcTotFun += "fetch curFunGer into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
Else
	cProcTotFun += "fetch curFunGer into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
Endif
cProcTotFun += "while (@@fetch_Status = 0) begin "  +CRLF
cProcTotFun += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
cProcTotFun += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF
If !("MSSQL"$tcGetDB())
	cProcTotFun += "		Begin Transaction"  +CRLF
Endif
cProcTotFun += "If @RZ_TIPO = 'FL'"+CRLF
cProcTotFun += "	Begin" +CRLF
cProcTotFun += "		Select @RZ_CC = " + cTPFL
cProcTotFun += "	End" +CRLF
cProcTotFun += "	Else" +CRLF
cProcTotFun += "	Begin" +CRLF
cProcTotFun += "		Select @RZ_CC = " + cTP13
cProcTotFun += "	End" +CRLF

If lItemClVl
	cProcTotFun += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM,RZ_CLVL, " + cRecno + ")" +CRLF
	cProcTotFun += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,@lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
Else
	cProcTotFun += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
	cProcTotFun += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
Endif

If !("MSSQL"$tcGetDB())
	cProcTotFun += "		Commit Transaction"  +CRLF
Endif

If lItemClVl
	cProcTotFun += "fetch curFunGer into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
Else
	cProcTotFun += "fetch curFunGer into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
Endif

cProcTotFun += "end"  +CRLF
cProcTotFun += "close curFunGer"  +CRLF
cProcTotFun += "deallocate curFunGer"  +CRLF
cProcTotFun += "select @OUT_RESULTADO = '1'"  +CRLF
cProcTotFun += "end"+CRLF
cFim := "End "  +CRLF


//EXECUTA A PROCEDURE QUE GERA O SRZ
cParam := "CREATE PROCEDURE SPGERASRZ_"+cEmpAnt+"("+CRLF
cParam += " @OUT_RESULTADO CHAR(01) OutPut " +CRLF
cParam += " )"+CRLF
cParam += " AS "+CRLF
cQueryExec := cParam+ cDeclare
cQueryExec += cIni + cDelete
cQueryExec += cFlFun	+	c13Fun
cQueryExec += cIni		+	cFlFil		+	c13Fil		+	cFim
cQueryExec += cIni		+	cFlCC		+	c13CC		+	cFim
cQueryExec += cIni		+	cFlEmp		+	c13Emp		+	cFim
cQueryExec += cIni		+	cFlFunCc	+	c13Funcc	+	cFim
cQueryExec += cParam15	+	cProcTotFun	+	cFim
cQueryExec := MsParse(cQueryExec,Alltrim(TcGetDB()))
If ( AllTrim( Upper( TcGetDb() ) ) == 'INFORMIX' )
	cQueryExec := StrTran(cQueryExec, "LET viTranCount  = 0 ;" , "LET viTranCount  = 0 ;" +CRLF+ "	COMMIT WORK ;")
Endif

//Verifica se a procedure existe no Banco

If TCSPExist(cProcName+"_"+cEmpAnt)
	TcSqlExec("DROP PROCEDURE " + cProcName+"_"+cEmpAnt)
EndIf

//Cria a Procedure para a geracao do SRZ
cRetProc:= TcSqlExec(cQueryExec)

//Executa a procedure
If cRetProc <> 0
	
	cProcErr := TCSQLError()
	MsgStop("TCSQLError() " + cProcErr)
	
	nSbsErr := 1
	For nCnt := 1 To ( nPos := MlCount(cProcErr,100) )
		If nCnt < nPos
			cDescErr += Substr( cProcErr, nSbsErr, 100 ) + CRLF
		Else
			cDescErr += Substr( cProcErr, nSbsErr, Len(cProcErr) - nSbsErr + 1 )
		EndIf
		
		nSbsErr += 100
	Next nCnt
	
	aAdd( aErrProc[1], "TCSQLError() " + cDescErr )
	lGerouSRZ := .F.
Else
	aResult := TCSPExec( xProcedures(cProcName))
	If Empty(aResult)
		cProcErr := TCSQLError()
		MsgStop("TCSQLError() " + cProcErr)
		
		nSbsErr := 1
		For nCnt := 1 To ( nPos := MlCount(cProcErr,100) )
			If nCnt < nPos
				cDescErr += Substr( cProcErr, nSbsErr, 100 ) + CRLF
			Else
				cDescErr += Substr( cProcErr, nSbsErr, Len(cProcErr) - nSbsErr + 1 )
			EndIf
			
			nSbsErr += 100
		Next nCnt
		
		aAdd( aErrProc[2], "TCSQLError() " + cDescErr )
		lGerouSRZ := .F.
	EndIf
Endif


// Exclui tabela temporaria
If TCCanOpen(cTableTmp)
	If Select("QTMP") > 0
		QTMP->(__dbZap())	//TcDelFile(cTableTmp)
	EndIf
EndIf
If Select("QTMP") > 0
	QTMP->( dbCloseArea() )
EndIf

If cEncInss == "N"  .AND. lGerouSRZ
	lGerouSRZ := fGeraEncInss (nRelat, nTpContr, cArqSRC, cArqSRI)
Endif

// Gera os lancamentos na SRZ da verba refente Id 973 (INSS Empresa s/ Faturamento) de acordo
// com os registros existentes na tabela auxiliar S033 para contabilizacao
// quando for Brasil e for ocntabilizacao da Folha
If cPaisLoc == "BRA" .And. IsInCallStack("GPEM110") .And. nRelat == 2 .And. cTpc == "1"
	fContIdFat()
EndIf

// Identifica que o SRZ ja foi gerado
lPrimeira	:= !lGerouSRZ
aSvCdFl		:= aClone( aCodFol )

DbSelectArea("SX2")
Set Filter to
DbSetOrder(1)
DbSeek("SRZ")
TcRefresh(RetArq("TOPCONN",Alltrim(X2_PATH)+alltrim(X2_ARQUIVO),.T.))
dbSelectArea("SRZ")
Return( lGerouSRZ )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fGerEncInss∫Autor  ≥Luciana Silveira    ∫ Data ≥  12/08/08  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥  Gerar encargos de INSS atraves da chamada da              ∫±±
±±∫          ≥  funcao fProcGravaSRZ  quando o parametro   	  			  ∫±±
±±∫          ≥ cEncInss estiver com "N"                                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPER040													  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function fGeraEncInss  (nRelat, nTpContr, cArqSRC, cArqSRI)

//-- Variaveis para tratamento de Expatriados/Residentes no Exterior
Local cAliasDedRes  := ''
Local aDedRes		:= {}
Local aDedProlab	:= {}  
Local nDedProLab	:= 0
Local bBloco		:= {|x|Nil}
Local cCond 		:= ''
Local nPos			:= 0
Local lTemResExt	:= SRA->( FieldPos( "RA_RESEXT" )) # 0
//-- Fim Variaveis Expatriados/Residentes no Exterior
Local cAliasSRZ		:= InitSqlName( "SRZ" )
Local cAliasSRV		:= InitSqlName( "SRV" )
Local cAliasTMP		:= ""
Local cQuery		:= ""
Local cFil 			:= ""
Local cCusto 		:= ""
Local cPD			:= ""
Local cDescPd		:= ""
Local cVal			:= ""
Local cTipCod		:= ""
Local cParPis		:= ""
Local cParCusto		:= ""
Local cSRZFil		:= ""
Local cString		:= ""
Local cQueryExec	:= ""
Local cTipo			:= "1"
Local cTableInss	:= "TBLENCINSS"
Local nValBas		:= 0
Local x				:= 0
Local nRegProc		:= 0
Local nVal			:= 0
Local nHrs			:= 0
Local nMaxRecno 	:= 0
Local nPD			:= 0
local nx			:= 0
Local nMaximo		:= 0
Local nConta,nCon	:= 0
Local cRecno
Local cDel
Local cRetProc		:= 0
Local cAciFil 		:= ""
Local cAciCusto 	:= ""
Local cRvCod 		:= ""
Local cRvVerba		:= ""
Local nSal 			:= 0
Local nPercSat		:= 0
Local nPercI3Aci	:= 0
Local nAciVal	   	:= 0
Local cParam		:= ""
Local cCorpo		:= ""
Local cDeclare		:= ""
Local cDelete		:= ""
Local cProcInss		:= "SPGERAENCINSS"
Local aResult   	:= {}
Local aFilProc		:= {}
Local cFilSRV		:= ""
Local cFilSi3		:= ""
Local cOrdAci		:= ""
Local cTipoAci		:= ""
Local cTipoBas		:= ""
Local cPisAci		:= ""
Local cRzItem		:= ""
Local cRzCLVL		:= ""
Local lTercCat15	:= .F.
Local cQryTipo		:= ""
Local lPercSRA		:= .F.
Local cGPCTLOG		:= SuperGetMv("MV_GPCTLOG",," ")

Private aInfo   	:= {}
Private aGPSPer		:= {}
Private aCampos		:= {}
Private	aFunB		:= {}
Private	aFunP		:= {}
Private aArray		:= Array(3,3)  // Controlador de Arrays
Private cAliasINSS		:= ""
Private cFilAnterior	:= ""
Private cEmpFil 		:= ""
Private cUniNeg 		:= ""
Private cContribuicao 	:= ""
Private cContrProAuto 	:= ""
Private cCCto			:= ""

If nRelat==4
	cQryTipo:= "13"
Else
	cQryTipo:= "FL"
Endif

cAliasTMP := GetNextAlias()
cTamFil:= Replicate("z", FWGETTAMFILIAL)
BeginSql alias cAliasTMP
	SELECT  RZ_FILIAL
	FROM %table:SRZ% SRZ
	WHERE   SRZ.%notDel%
	AND RZ_FILIAL NOT IN(%exp:cTamFil%)
	GROUP BY RZ_FILIAL
EndSql

( cAliasTMP )->( dbEval( { || Aadd( aFilProc, RZ_FILIAL ) }, { || .T.} ) )
( cAliasTMP )->( dbCloseArea() )

// Exclui tabela temporaria
If TCCanOpen(cTableInss)
	TcDelFile( cTableInss )
EndIf

AAdd( aCampos, { "TMPFILIAL"	, "C",       FWGETTAMFILIAL, 0 } )
AAdd( aCampos, { "TMPCC"		, "C",val(nTamSx3), 0 } )
AAdd( aCampos, { "TMPMAT"		, "C",	     06, 0 } )
AAdd( aCampos, { "TMPPD" 		, "C",       03, 0 } )
AAdd( aCampos, { "TMPHRS"		, "N",       17, 2 } )
AAdd( aCampos, { "TMPVAL"		, "N",       17, 2 } )
AAdd( aCampos, { "TMPOCORREN"	, "N",       17, 2 } )
AAdd( aCampos, { "TMPTIPO"		, "C",       02, 0 } )
AAdd( aCampos, { "TMPTPC"		, "C",       01, 0 } )
AAdd( aCampos, { "TMPPIS"		, "C",       01, 0 } )
If lItemClVl
	AAdd( aCampos, { "TMPRZITEM"		, "C",val(nTamRZItem), 0 } )
	AAdd( aCampos, { "TMPRZCLVL"		, "C",val(nTamRZClas), 0 } )
Endif

IF MsCreate( cTableInss , aCampos , __cRdd )
	IF !MsOpenDbf( .T. , __cRdd , cTableInss , "QTMC" , .F. )
		MsgInfo( OemToAnsi( STR0079 )  , OemToAnsi( STR0078 ) )	//"NÑo foi possivel abrir o arquivo Temporario para gerar os encargos"
		lPack := .F.
		Return( NIL )
	EndIF
Endif

For x = 1 to Len( aFilProc )
	If !FP_CODFOL(@aCodFol,aFilProc[x]) .Or. !fInfo(@aInfo,aFilProc[x])
		Loop
	Endif
	If cPaisLoc == "BRA" .And. !fInssEmp(aFilProc[x],@aInssEmp,,cAnoMesRef)
		Loop
	Endif
	fGPSVal(aFilProc[x],"999999",@aGPSPer,cTpC)
	If  !Empty( xFilial( "SRV", aFilProc[x] ))
		cFilSrv := xFilial( "SRV", aFilProc[x] )
	Else
		cFilSRV:= Space(FWGETTAMFILIAL)
	Endif
	If  !Empty( xFilial( "SI3", aFilProc[x] ))
		cFilSi3 := xFilial( "SI3", aFilProc[x] )
	Else
		cFilSi3:= Space(FWGETTAMFILIAL)
	Endif
	
	
	//RESGATA AS VERBAS QUE COMPOEM A BASE DE INSS
	cContribuicao := aCodFol[013,1]+"x"+aCodFol[014,1]+"x"+aCodFol[19,1]+"x"+aCodFol[20,1] //+"x"+aCodFol[338,1]+"x"+aCodFol[399,1]
	cContrProAuto := aCodFol[217,1]+"x"+aCodFol[218,1]+"x"+aCodFol[349,1]+"x"+aCodFol[352,1]
	
	cSRZFil := aFilProc[x]
	
	//-- Se existir campo de "Residente no Exterior" (Expatriados)
	//-- Trata base para calculo de terceiros.
	If lTemResExt
		cAliasDedRes := GetNextAlias()
		
		If lFolPgto
			
			cQuery := "SELECT DISTINCT RC_FILIAL RZ_FILIAL, RC_CC RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, "
			cQuery += "RV_CUSTO,  RA_TPCONTR RZ_TPC, SUM(RC_HORAS ) RZ_HRS, Round(SUM(RC_VALOR  ),2) RZ_VAL, "
			cQuery += " 'FL' RZ_TIPO "
			//-- O Campo Matricula foi um artificio adotado para identificar lancamentos
			//-- de deducao para da base de Terceiros qdo for Expatriados (Residentes no Exterior)
			cQuery += ", SRA.RA_RESEXT RZ_MAT "
			
			If lItemClVl
				cQuery += ", RC_ITEM RZ_ITEM, RC_CLVL RZ_CLVL " +CRLF
			Endif
			cQuery += "FROM " + cArqSRC + " SRC, " + RetSqlName("SRV") + " SRV, " + RetSqlName("SRA") + " SRA " + CRLF
			cQuery += "WHERE RC_PD = RV_COD AND  RV_COD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
			cQuery += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]
			cQuery += "') AND "+CRLF
			cQuery += "SRC.D_E_L_E_T_ = ' ' AND "  +CRLF
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "  +CRLF
			cQuery += "SRV.D_E_L_E_T_ = ' ' AND "  +CRLF
			cQuery += "SRA.RA_RESEXT = '1' AND "  	   +CRLF
			cQuery += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
			cQuery += "SRC.RC_FILIAL = '" + cSRZFil + "' AND " +CRLF
			cQuery += "SRC.RC_FILIAL = SRA.RA_FILIAL AND "  +CRLF
			cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "  +CRLF
			cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "  +CRLF
			cQuery += "SRC.RC_PD = SRV.RV_COD AND "  +CRLF
			cQuery += "SRV.RV_FILIAL = '" + cFilSRV + "' "  +CRLF
			cQuery += "GROUP BY RC_FILIAL, RC_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RA_TPCONTR "
			If SRA->( FieldPos( "RA_RESEXT" )) # 0
			cQuery += ", RA_RESEXT "
			EndIf
			
			If lItemClVl
				cQuery += ", RC_ITEM, RC_CLVL " +CRLF
			Endif
			
		ElseIf lFol13Sl
			cQuery := "SELECT DISTINCT RI_FILIAL RZ_FILIAL, RI_CC RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, "
			cQuery += "RV_CUSTO,  RA_TPCONTR RZ_TPC, SUM(RI_HORAS ) RZ_HRS, Round(SUM(RI_VALOR  ),2) RZ_VAL, "
			cQuery += " '13' RZ_TIPO "
			//-- O Campo Matricula foi um artificio adotado para identificar lancamentos
			//-- de deducao para da base de Terceiros qdo for Expatriados (Residentes no Exterior)
			cQuery += ", SRA.RA_RESEXT RZ_MAT "
			
			
			If lItemClVl
				cQuery += ", RI_ITEM RZ_ITEM, RI_CLVL RI_CLVL " +CRLF
			Endif
			cQuery += "FROM " + cArqSRI + " SRI, " + RetSqlName("SRV") + " SRV, " + RetSqlName("SRA") + " SRA " + CRLF
			cQuery += "WHERE RI_PD = RV_COD AND  RV_COD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
			cQuery += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]
			cQuery += "') AND "+CRLF
			cQuery += "SRI.D_E_L_E_T_ = ' ' AND "  +CRLF
			cQuery += "SRA.D_E_L_E_T_ = ' ' AND "  +CRLF
			cQuery += "SRV.D_E_L_E_T_ = ' ' AND "  +CRLF
			cQuery += "SRA.RA_RESEXT = '1' AND "  	   +CRLF
			cQuery += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
			cQuery += "SRI.RI_FILIAL = '" + cSRZFil + "' AND " +CRLF
			cQuery += "SRI.RI_FILIAL = SRA.RA_FILIAL AND "  +CRLF
			cQuery += "SRI.RI_MAT = SRA.RA_MAT AND "  +CRLF
			cQuery += "SRI.RI_MAT = SRA.RA_MAT AND "  +CRLF
			cQuery += "SRI.RI_PD = SRV.RV_COD AND "  +CRLF
			cQuery += "SRV.RV_FILIAL = '" + cFilSRV + "' "  +CRLF
			cQuery += "GROUP BY RI_FILIAL, RI_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RA_TPCONTR "
			If SRA->( FieldPos( "RA_RESEXT" )) # 0
			cQuery += ", RA_RESEXT "
			EndIf
			
			If lItemClVl
				cQuery += ", RI_ITEM, RI_CLVL " +CRLF
			Endif
		Endif
		
		cQuery += "ORDER BY 1, 2, 3, 8 " +CRLF
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasDedRes, .F., .T.)
		
		cCond:=	'		x[01] ==  RZ_FILIAL  '
		cCond+=	'.and. 	x[02] ==  RZ_CC 		 '
		cCond+=	'.and.	x[03] ==  RV_COD 		 '
		cCond+= '.and.	x[04] ==  RV_DESC 		 '
		cCond+= '.and.	x[05] ==  RV_TIPOCOD	 '
		cCond+= '.and.	x[06] ==  RV_PIS 		 '
		cCond+= '.and.	x[07] ==  RV_CUSTO 		 '
		cCond+= '.and.	x[08] ==  RZ_TPC 		 '
		cCond+= '.and.	x[09] ==  RZ_TIPO 		 '
		cCond+= '.and.  x[10] ==  RZ_VAL		 '
		
		If lItemClVl
			cCond += '.and. x[11] ==  RZ_ITEM '
			cCond += '.and. x[12] ==  RZ_CLVL '
		Endif
		
		bBloco:=&('{|x| ' + cCond + ' }')
		
		//-- Identifica os valores de Expatriados que dever„o deduzir
		//-- da base para calculo de  terceiros
		While (cAliasDedRes)-> (!EOF())
			//-- O Campo Matricula foi um artificio adotado para identificar lancamentos
			//-- de deducao para da base de Terceiros qdo for Expatriados (Residentes no Exterior)
			IF  ( cAliasDedRes ) 		-> RZ_MAT  == "1"
				IF ( nPos:=( cAliasDedRes )->(Ascan(aDedRes, bBloco)) ) == 0.00
					( cAliasDedRes ) 		-> (AADD(aDedRes,{;
					RZ_FILIAL	,; //01-Filial
					RZ_CC		,; //02-CCusto
					RV_COD		,; //03-Codigo
					RV_DESC		,; //04-Descricao
					RV_TIPOCOD	,; //05-Tipo de Codigo
					RV_PIS		,; //06-Base PIS
					RV_CUSTO	,; //07-Por CCusto
					RZ_TPC		,; //08-Tipo de Contrato
					RZ_TIPO		,; //09-Tipo de Calculo  ('FL' ou '13')
					RZ_VAL		;  //10-Valor
					};
					);
					)
					
					IF lItemClVl
						( cAliasDedRes )->( aAdd( aDedRes[ Len(aDedRes) ], RZ_ITEM)	) //11-Item
						( cAliasDedRes )->( aAdd( aDedRes[ Len(aDedRes) ], RZ_CLVL)	) //12-Classe
					Endif
					
				Else
					aDedRes[nPos, 10]+=( cAliasDedRes )->RZ_VAL
				Endif
			Endif
			(cAliasDedRes)-> (dbSkip())
		Enddo
		(cAliasDedRes)-> (dbCloseArea())
	Endif
    ***********************************
  
	cAliasProlab := GetNextAlias() 
  
   	If lFolPgto

		cQuery := "SELECT DISTINCT RC_FILIAL RZ_FILIAL, RC_CC RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, "
		cQuery += "RV_CUSTO,  RA_TPCONTR RZ_TPC, SUM(RC_HORAS ) RZ_HRS, Round(SUM(RC_VALOR  ),2) RZ_VAL, "
		cQuery += " 'FL' RZ_TIPO " 
		//-- O Campo Matricula foi um artificio adotado para identificar lancamentos 
 			//-- de deducao para da base de Terceiros/Acidente para Pro-labore
		cQuery += ", SRA.RA_CATFUNC RZ_MAT " 
	
		If lItemClVl
			cQuery += ", RC_ITEM RZ_ITEM, RC_CLVL RZ_CLVL " +CRLF
		Endif
		cQuery += "FROM " + cArqSRC + " SRC, " + RetSqlName("SRV") + " SRV, " + RetSqlName("SRA") + " SRA " + CRLF
		cQuery += "WHERE RC_PD = RV_COD AND  RV_COD IN('"+aCodFol[217,1]+"','"+aCodFol[352,1]+"','"  
		cQuery += aCodFol[338,1]+"','"+aCodFol[399,1]
		cQuery += "') AND "+CRLF
		cQuery += "SRC.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRA.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRV.D_E_L_E_T_ = ' ' AND "  +CRLF  
		cQuery += "SRA.RA_CATFUNC = 'P' AND "  	   +CRLF  
		cQuery += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF			
		cQuery += "SRC.RC_FILIAL = '" + cSRZFil + "' AND " +CRLF
		cQuery += "SRC.RC_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "  +CRLF 
		cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "  +CRLF 	
		cQuery += "SRC.RC_PD = SRV.RV_COD AND "  +CRLF
		cQuery += "SRV.RV_FILIAL = '" + cFilSRV + "' "  +CRLF
		cQuery += "GROUP BY RC_FILIAL, RC_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RA_TPCONTR,RA_CATFUNC "  
			
		If lItemClVl
			cQuery += ", RC_ITEM, RC_CLVL " +CRLF
		Endif
		
	ElseIf lFol13Sl	     
		cQuery := "SELECT DISTINCT RI_FILIAL RZ_FILIAL, RI_CC RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, "
		cQuery += "RV_CUSTO,  RA_TPCONTR RZ_TPC, SUM(RI_HORAS ) RZ_HRS, Round(SUM(RI_VALOR  ),2) RZ_VAL, "
		cQuery += " '13' RZ_TIPO " 
	

		If lItemClVl
			cQuery += ", RI_ITEM RZ_ITEM, RI_CLVL RI_CLVL " +CRLF
		Endif
		cQuery += "FROM " + cArqSRI + " SRI, " + RetSqlName("SRV") + " SRV, " + RetSqlName("SRA") + " SRA " + CRLF
		cQuery += "WHERE RI_PD = RV_COD AND  RV_COD IN('"+aCodFol[217,1]+"','"+aCodFol[352,1]+"','"  
		cQuery += aCodFol[338,1]+"','"+aCodFol[399,1]
	
		cQuery += "') AND "+CRLF
		cQuery += "SRI.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRA.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRV.D_E_L_E_T_ = ' ' AND "  +CRLF  
		cQuery += "SRA.RA_CATFUNC = 'P' AND "  	   +CRLF  
		cQuery += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF	 
		cQuery += "SRI.RI_FILIAL = '" + cSRZFil + "' AND " +CRLF		
		cQuery += "SRI.RI_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cQuery += "SRI.RI_MAT = SRA.RA_MAT AND "  +CRLF 
		cQuery += "SRI.RI_MAT = SRA.RA_MAT AND "  +CRLF 	
		cQuery += "SRI.RI_PD = SRV.RV_COD AND "  +CRLF
		cQuery += "SRV.RV_FILIAL = '" + cFilSRV + "' "  +CRLF
		cQuery += "GROUP BY RI_FILIAL, RI_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RA_TPCONTR, RA_CATFUNC "   
			
		If lItemClVl
			cQuery += ", RI_ITEM, RI_CLVL " +CRLF
		Endif
	Endif	
	
	cQuery += "ORDER BY 1, 2, 3, 8 " +CRLF 
	cQuery := ChangeQuery(cQuery)

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasProlab, .F., .T.) 
		
	cCond:=	'		x[01] ==  RZ_FILIAL  ' 
	cCond+=	'.and. 	x[02] ==  RZ_CC 		 ' 
 	cCond+=	'.and.	x[03] ==  RV_COD 		 ' 
	cCond+= '.and.	x[04] ==  RV_DESC 		 ' 
	cCond+= '.and.	x[05] ==  RV_TIPOCOD	 ' 
	cCond+= '.and.	x[06] ==  RV_PIS 		 ' 
	cCond+= '.and.	x[07] ==  RV_CUSTO 		 '	
	cCond+= '.and.	x[08] ==  RZ_TPC 		 '
	cCond+= '.and.	x[09] ==  RZ_TIPO 		 ' 
	cCond+= '.and.  x[10] ==  RZ_VAL         '
  											
		   		
	If lItemClVl
		cCond += '.and. x[11] ==  RZ_ITEM ' 	
		cCond += '.and. x[12] ==  RZ_CLVL ' 	
	Endif
	
	bBloco:=&('{|x| ' + cCond + ' }')

	//-- Identifica os valores de Expatriados que dever„o deduzir
	//-- da base para calculo de  terceiros 
	While (cAliasProlab)-> (!EOF()) 
 	    IF ( nPos:=( cAliasProlab )->(Ascan(aDedProlab, bBloco)) ) == 0.00 
 	       ( cAliasProlab ) 		-> (AADD(aDedProlab,{;
 	       											RZ_FILIAL	,; //01-Filial
 	       											RZ_CC		,; //02-CCusto
 	       											RV_COD		,; //03-Codigo
 	       											RV_DESC		,; //04-Descricao
 	       											RV_TIPOCOD	,; //05-Tipo de Codigo
 	       											RV_PIS		,; //06-Base PIS
 	       											RV_CUSTO	,; //07-Por CCusto
 	       											RZ_TPC		,; //08-Tipo de Contrato
 	       											RZ_TIPO		,; //09-Tipo de Calculo  ('FL' ou '13')
 	       											RZ_VAL		;  //10-Valor
 	       											};
 	       								);
 	       							)
 	       
 	       	IF lItemClVl
 	       		 ( cAliasProlab )->( aAdd( aDedProlab[ Len(aDedProlab) ], RZ_ITEM)	) //11-Item				
 		 	       		 ( cAliasProlab )->( aAdd( aDedProlab[ Len(aDedProlab) ], RZ_CLVL)	) //12-Classe				
 	       	Endif	 
 		 	       	
 	    Else
 	    	aDedProlab[nPos, 10]+=( cAliasProlab )->RZ_VAL
 	    Endif

	 	(cAliasProlab)-> (dbSkip())
	Enddo 
	(cAliasProlab)-> (dbCloseArea())
    
    
    
	cAliasINSS := GetNextAlias()
	
	lQuery := .T.
	
	cQuery := "SELECT DISTINCT RZ_FILIAL, RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,  RZ_TPC,SUM(RZ_HRS) RZ_HRS, Round(SUM(RZ_VAL),2) RZ_VAL, RZ_TIPO "
	If lItemClVl
		cQuery += ", RZ_ITEM,RZ_CLVL " +CRLF
	Endif
	cQuery += "FROM " + RetSqlName("SRZ") + " SRZ, " + RetSqlName("SRV") + " SRV " +CRLF
	cQuery += "WHERE RZ_PD = RV_COD AND  RV_COD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
	cQuery += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]+"','"
	cQuery += aCodFol[221,1]+"','"+aCodFol[225,1]+"','"+aCodFol[229,1]+"','"+aCodFol[223,1]+"','"
	cQuery += aCodFol[217,1]+"','"+aCodFol[218,1]+"','"+aCodFol[349,1]+"','"+aCodFol[352,1] //Verbas de Autonomos
	cQuery += "') AND "+CRLF
	cQuery += "RZ_CC <> 'zzzzzzzzz' "+CRLF
	cQuery += "AND RZ_FILIAL = '" + cSRZFil + "'" +CRLF
	cQuery += "AND RV_FILIAL = '" + cFilSRV + "'" +CRLF
	cQuery += "AND RZ_TIPO = '" + cQryTipo+ "'" +CRLF
	cQuery += "AND RZ_TPC = '" + cTPC + "' "  +CRLF
	cQuery += "GROUP BY RZ_FILIAL, RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RZ_TPC,RZ_TIPO "
	If lItemClVl
		cQuery += ", RZ_ITEM,RZ_CLVL " +CRLF
	Endif
	cQuery += "UNION "+CRLF
	cQuery += "SELECT DISTINCT RZ_FILIAL, RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,  RZ_TPC, SUM(RZ_HRS) RZ_HRS, Round(SUM(RZ_VAL),2) RZ_VAL, RZ_TIPO "
	If lItemClVl
		cQuery += ", RZ_ITEM,RZ_CLVL " +CRLF
	Endif
	cQuery += "FROM " + RetSqlName("SRZ") + " SRZ, " + RetSqlName("SRV") + " SRV "+CRLF
	cQuery += "WHERE RZ_PD = RV_COD AND RV_PIS= 'S' " +CRLF
	cQuery += "AND RZ_FILIAL = '" + cSRZFil + "'" +CRLF
	cQuery += "AND RV_FILIAL = '" + cFilSRV + "'" +CRLF
	cQuery += "AND RZ_CC <> 'zzzzzzzzz' "+CRLF
	cQuery += "AND RZ_TIPO = '" + cQryTipo+ "'" +CRLF
	cQuery += "AND RZ_TPC = '" + cTPC + "' "  +CRLF
	cQuery += "GROUP BY RZ_FILIAL, RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RZ_TPC, RZ_TIPO "
	If lItemClVl
		cQuery += ", RZ_ITEM,RZ_CLVL " +CRLF
	Endif
	cQuery += "UNION "+CRLF
	cQuery += "SELECT DISTINCT RZ_FILIAL, RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,  RZ_TPC, SUM(RZ_HRS) RZ_HRS, Round(SUM(RZ_VAL),2) RZ_VAL, RZ_TIPO "
	If lItemClVl
		cQuery += ", RZ_ITEM,RZ_CLVL " +CRLF
	Endif
	cQuery += "FROM " + RetSqlName("SRZ") + " SRZ, " + RetSqlName("SRV") + " SRV "+CRLF
	cQuery += "WHERE RZ_PD = RV_COD AND RV_CUSTO= 'S' "+CRLF
	cQuery += "AND RZ_FILIAL = '" + cSRZFil + "'" +CRLF
	cQuery += "AND RV_FILIAL = '" + cFilSRV + "'" +CRLF
	cQuery += "AND RZ_CC <> 'zzzzzzzzz' "+CRLF
	cQuery += "AND RZ_TIPO = '" + cQryTipo+ "'" +CRLF
	cQuery += "AND RZ_TPC = '" + cTPC + "' "  +CRLF
	cQuery += "GROUP BY RZ_FILIAL, RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RZ_TPC, RZ_TIPO "
	If lItemClVl
		cQuery += ", RZ_ITEM,RZ_CLVL " +CRLF
	Endif
	
	If lFolPgto
		cQuery += "UNION "+CRLF
		cQuery += "SELECT DISTINCT RC_FILIAL RZ_FILIAL, RC_CC RZ_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,  RA_TPCONTR RZ_TPC, SUM(RC_HORAS) RZ_HRS, Round(SUM(RC_VALOR),2) RZ_VAL, 'FL' RZ_TIPO "
		
		If lItemClVl
			cQuery += ", RC_ITEM RZ_ITEM, RC_CLVL RZ_CLVL " +CRLF
		Endif
		cQuery += "FROM " + cArqSRC + " SRC, " + RetSqlName("SRV") + " SRV, " + RetSqlName("SRA") + " SRA " + CRLF
		cQuery += "WHERE " + CRLF
		cQuery += "SRC.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRA.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRV.D_E_L_E_T_ = ' ' AND "  +CRLF
		cQuery += "SRC.RC_FILIAL = '" + cSRZFil + "' AND " +CRLF
		cQuery += "SRC.RC_FILIAL = SRA.RA_FILIAL AND "  +CRLF
		cQuery += "SRC.RC_MAT = SRA.RA_MAT AND "  +CRLF
		cQuery += "SRC.RC_PD = SRV.RV_COD AND "  +CRLF
		cQuery += "SRV.RV_CODFOL = '149' AND "  +CRLF
		cQuery += "SRV.RV_FILIAL = '" + cFilSRV + "' AND "  +CRLF
		cQuery += "SRA.RA_CATFUNC = 'A' AND "  +CRLF
		cQuery += "SRA.RA_CATEG = '15' AND "  +CRLF
		cQuery += "SRA.RA_TPCONTR = '" + cTPC + "' "  +CRLF
		cQuery += "GROUP BY RC_FILIAL, RC_CC, RV_COD, RV_DESC, RV_TIPOCOD, RV_PIS, RV_CUSTO,RA_TPCONTR "
		
		If lItemClVl
			cQuery += ", RC_ITEM, RC_CLVL " +CRLF
		Endif
	Endif
	
	cQuery += "ORDER BY 1, 2, 3, 8 " +CRLF
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasINSS, .F., .T.)
	
	//-- Montar a Base Total de Inss
	While (cAliasINSS)-> (!EOF())
		nDedRes := 0
	  	nDedProLab	:= 0
		//-- Tratamento para deducao de valores de Expatriados da base de terceiros
		If lTemResExt
			//-- Recupera valores de deducao "reservados"
			IF ( nPos:=(cAliasINSS)->(Ascan(aDedRes, bBloco))) > 0.00
				nDedRes:=aDedRes[nPos, 10]
			Endif
		Endif
		//-- Recupera valores de deducao "reservados"
	
		IF ( nPos:=(cAliasINSS)->(Ascan(aDedProlab, bBloco))) > 0.00 
		    nDedProLab:=aDedProlab[nPos, 10]
		 Endif
		cCCto		 :=cCusto
		
		// monta o array
		cFil 				:= ( cAliasINSS ) 		-> ( RZ_FILIAL )
		cCusto 				:= ( cAliasINSS ) 		-> ( RZ_CC )
		cPD	  		   		:= ( cAliasINSS ) 		-> ( RV_COD )
		nHrs		   		:= Round(( cAliasINSS )	-> ( RZ_HRS ),2)
		nVal		   		:= Round(( cAliasINSS )	-> ( RZ_VAL ),2)
		cTipCod				:= ( cAliasINSS ) 		-> ( RV_TIPOCOD )
		cParPis				:= ( cAliasINSS ) 		-> ( RV_PIS )
		cParCusto  			:= ( cAliasINSS ) 		-> ( RV_CUSTO )
		cTPC				:= ( cAliasINSS ) 		-> ( RZ_TPC )
		cTipoBas			:= ( cAliasINSS ) 		-> ( RZ_TIPO )
		If lItemClVl
			cRzItem				:= ( cAliasINSS ) 		-> ( RZ_ITEM )
			cRzCLVL				:= ( cAliasINSS ) 		-> ( RZ_CLVL )
		Endif
		aCcP	:= {}
		aCcD	:= {}
		aCcB	:= {}
		aMatExt	:= {} // bases para funcion·rios expatriados
    	aMatProLab	:= {} // bases para Pro-Labore
		
		lTercCat15 := ( cPD == aCodFol[149,1] )
		
		If !lTercCat15
			If cTipCod == "1"
				Aadd (aCcP,{cPD,nHrs,nVal,0,1,"",""})  // se nao cria elemento
			Elseif cTipCod == "2"
				Aadd (aCcD,{cPD,nHrs,nVal,0,1,"",""})  // se nao cria elemento
			Elseif cTipCod == "3"
				Aadd (aCcB,{cPD,nHrs,nVal,0,1,"",""})  // se nao cria elemento
			Endif
		EndIf
		
		// calcula o encargo
		fCalcInss("2",cFil,cCusto,{lTercCat15,nVal},nDedRes, nDedProLab)
		
		aArray[1] := aClone(aCcP)
		aArray[2] := aClone(aCcD)
		aArray[3] := aClone(aCcB)
		
		nMaximo:= MAX(MAX(Len(aArray[1]),Len(aArray[2])),Len(aArray[3]))
		
		For nConta :=1 TO nMaximo
			For nCon := 1 To 3
				If nConta <= Len(aArray[nCon])
					If (aArray[nCon,nConta,1] $ aCodFol[148,1]+ "x" + aCodFol[149,1] + "x" + aCodFol[204,1] ;
						+ "x" + aCodFol[184,1] + "x" + aCodFol[185,1] + "x" + aCodFol[186,1] + "x" + aCodFol[187,1] + "x" + aCodFol[188,1] ;
						+ "x" + aCodFol[189,1] + "x" + aCodFol[190,1] + "x" + aCodFol[191,1] + "x" + aCodFol[192,1] + "x" + aCodFol[193,1] ;
						+ "x" + aCodFol[200,1] + "x" + aCodFol[201,1] + "x" + aCodFol[782,1] + "x" + aCodFol[223,1] + "x" + aCodFol[229,1] ;
						+ "x" + aCodFol[194,1] + "x" + aCodFol[195,1] + "x" + aCodFol[196,1])
						Reclock ("QTMC",.T.)
						TMPFILIAL	:= cFil
						TMPCC		:= cCusto
						TMPMAT		:= "zzzzzz"
						TMPPD		:= aArray[nCon,nConta,1]
						TMPHRS		:= aArray[nCon,nConta,2]
						TMPVAL		:= aArray[nCon,nConta,3]
						TMPOCORREN	:= 1
						TMPTIPO     := cTipoBas
						TMPTPC		:= cTPC
						TMPPIS		:= If (TMPPD $ aCodFol[223,1] + "*" + aCodFol[229,1],"N", cParPis)
						TMPPIS		:= If( UPPER(TMPPIS) <> 'S', Space(1), TMPPIS )
						If lItemClVl
							TMPRZITEM	:= " "
							TMPRZCLVL	:= " "
						Endif
						QTMC-> (msUnlock())
					Endif
				EndIf
			Next nCon
		Next nConta
		
		(cAliasINSS)-> (dbSkip())
	Enddo
	cFilAnterior := cFil
	(cAliasINSS)-> (dbCloseArea())
	
	IF cPaisloc == 'BRA'
		
		//Calcula % Acidente de Trabalho
		cAliasAci 	:= GetNextAlias()
		
		If lFolPgto
			cQueryAci := "SELECT DISTINCT RC_FILIAL, RC_CC, RC_PD, RC_MAT, RV_TIPOCOD, 0 RA_SALARIO, RA_PERCSAT, 0 I3_PERCACI , RA_TPCONTR, RC_HORAS , RC_VALOR, 'FL' RZ_TIPO, RV_PIS, RA_CATFUNC "
			If lItemClVl
				cQueryAci += ",RC_ITEM, RC_CLVL " +CRLF
			Endif
			cQueryAci += "FROM "  + RetSqlName("SRV") + " SRV, " + cArqSRC + " SRC , " + RetSqlName("SRA") + " SRA" +CRLF
			cQueryAci += "WHERE SRV.RV_COD = SRC.RC_PD AND "+CRLF
			cQueryAci += "SRA.RA_FILIAL = SRC.RC_FILIAL AND "+CRLF
			cQueryAci += "SRA.RA_MAT = SRC.RC_MAT AND "+CRLF
			cQueryAci += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
			cQueryAci += "SRC.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci += "SRA.D_E_L_E_T_ = ' '  AND "	+CRLF
			cQueryAci += "RC_CC NOT IN(SELECT I3_CUSTO FROM "  +  RetSqlName("SI3") + " QSI3 WHERE QSI3.I3_FILIAL  = '" + cFilSI3 + "' AND QSI3.D_E_L_E_T_ = ' ' ) AND "+CRLF
			cQueryAci += "RV_COD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
			cQueryAci += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]+"','"
			cQueryAci += aCodFol[221,1]+"','"+aCodFol[225,1]+"','"+aCodFol[229,1]+"','"+aCodFol[223,1]+"','"
			cQueryAci += aCodFol[217,1]+"','"+aCodFol[218,1]+"','"+aCodFol[349,1]+"','"+aCodFol[352,1] //Verbas de Autonomos
			cQueryAci += "') AND "+CRLF
			cQueryAci += "RC_FILIAL = '" + cSRZFil + "'" +CRLF
			cQueryAci += "AND RV_FILIAL = '" + cFilSRV + "'" +CRLF
			
			cQueryAci += "UNION " +CRLF
			cQueryAci += "SELECT DISTINCT RC_FILIAL, RC_CC, RC_PD,  RC_MAT, '3' RV_TIPOCOD, 0 RA_SALARIO, RA_PERCSAT, I3_PERCACI , RA_TPCONTR, RC_HORAS , RC_VALOR, 'FL' RZ_TIPO, RV_PIS, RA_CATFUNC "
			If lItemClVl
				cQueryAci += ",RC_ITEM, RC_CLVL " +CRLF
			Endif
			cQueryAci += "FROM " +  RetSqlName("SI3") + " SI3, " + cArqSRC + " SRC, " + RetSqlName("SRA") + " SRA, " + RetSqlName("SRV") + " SRV" +CRLF
			cQueryAci += "WHERE SI3.I3_CUSTO = SRC.RC_CC AND " +CRLF
			cQueryAci += "SRV.RV_COD = SRC.RC_PD AND "+CRLF
			cQueryAci += "SI3.I3_FILIAL  = '" + cFilSI3 + "' AND " +CRLF
			cQueryAci += "SI3.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci += "SRA.RA_FILIAL = SRC.RC_FILIAL AND "+CRLF
			cQueryAci += "SRA.RA_MAT = SRC.RC_MAT AND "+CRLF
			cQueryAci += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
			cQueryAci += "RC_FILIAL = '" + cSRZFil + "' AND " +CRLF
			cQueryAci += "SRC.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci += "SRA.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci += "RC_MAT NOT IN(SELECT RA_MAT FROM " +  RetSqlName("SRA") + " QSRA WHERE QSRA.RA_CATFUNC IN('P','A') AND QSRA.RA_FILIAL = '" + cSRZFil + "' AND QSRA.D_E_L_E_T_ = ' ' ) AND "
			cQueryAci += "RC_PD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
			cQueryAci += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]+"','"
			cQueryAci += aCodFol[221,1]+"','"+aCodFol[225,1]+"','"+aCodFol[229,1]+"','"+aCodFol[223,1]
			cQueryAci += "')"+CRLF
		Endif
		
		// Query devera ser executada quando for 13o. salario
		If lFol13Sl
			cQueryAci13 := "SELECT DISTINCT RI_FILIAL RC_FILIAL, RI_CC RC_CC, RI_PD RC_PD, RI_MAT RC_MAT, RV_TIPOCOD, 0 RA_SALARIO, RA_PERCSAT, 0 I3_PERCACI , RA_TPCONTR, RI_HORAS RC_HORAS , RI_VALOR RC_VALOR, '13' RZ_TIPO, RV_PIS, RA_CATFUNC "
			If lItemClVl
				cQueryAci13 += ",RI_ITEM RC_ITEM, RI_CLVL RC_CLVL " +CRLF
			Endif
			cQueryAci13 += "FROM "  + RetSqlName("SRV") + " SRV, " + cArqSRI + " SRI , " + RetSqlName("SRA") + " SRA" +CRLF
			cQueryAci13 += "WHERE SRV.RV_COD = SRI.RI_PD AND "+CRLF
			cQueryAci13 += "SRA.RA_FILIAL = SRI.RI_FILIAL AND "+CRLF
			cQueryAci13 += "SRA.RA_MAT = SRI.RI_MAT AND "+CRLF
			cQueryAci13 += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
			cQueryAci13 += "SRI.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci13 += "SRA.D_E_L_E_T_ = ' '  AND "	+CRLF
			cQueryAci13 += "RI_CC NOT IN(SELECT I3_CUSTO FROM "  +  RetSqlName("SI3") + " QSI3 WHERE QSI3.I3_FILIAL  = '" + cFilSI3 + "' AND QSI3.D_E_L_E_T_ = ' ' ) AND "+CRLF
			cQueryAci13 += "RV_COD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
			cQueryAci13 += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]+"','"
			cQueryAci13 += aCodFol[221,1]+"','"+aCodFol[225,1]+"','"+aCodFol[229,1]+"','"+aCodFol[223,1]+"','"
			cQueryAci13 += aCodFol[217,1]+"','"+aCodFol[218,1]+"','"+aCodFol[349,1]+"','"+aCodFol[352,1] //Verbas de Autonomos
			cQueryAci13 += "') AND "+CRLF
			cQueryAci13 += "RI_FILIAL = '" + cSRZFil + "'" +CRLF
			cQueryAci13 += "AND RV_FILIAL = '" + cFilSRV + "'" +CRLF
			
			cQueryAci13 += "UNION " +CRLF
			cQueryAci13 += "SELECT DISTINCT RI_FILIAL RC_FILIAL, RI_CC RC_CC, RI_PD RC_PD,  RI_MAT RC_MAT, '3' RV_TIPOCOD, 0 RA_SALARIO, RA_PERCSAT, I3_PERCACI , RA_TPCONTR, RI_HORAS RC_HORAS, RI_VALOR RC_VALOR, '13' RZ_TIPO, RV_PIS, RA_CATFUNC "
			If lItemClVl
				cQueryAci13 += ",RI_ITEM RC_ITEM, RI_CLVL RC_CLVL " +CRLF
			Endif
			cQueryAci13 += "FROM " +  RetSqlName("SI3") + " SI3, " + cArqSRI + " SRI, " + RetSqlName("SRA") + " SRA, " + RetSqlName("SRV") + " SRV" +CRLF
			cQueryAci13 += "WHERE SI3.I3_CUSTO = SRI.RI_CC AND " +CRLF
			cQueryAci13 += "SRV.RV_COD = SRI.RI_PD AND "+CRLF
			cQueryAci13 += "SI3.I3_FILIAL  = '" + cFilSI3 + "' AND " +CRLF
			cQueryAci13 += "SI3.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci13 += "SRA.RA_FILIAL = SRI.RI_FILIAL AND "+CRLF
			cQueryAci13 += "SRA.RA_MAT = SRI.RI_MAT AND "+CRLF
			cQueryAci13 += "SRA.RA_TPCONTR = '" + cTPC + "' AND "  +CRLF
			cQueryAci13 += "RI_FILIAL = '" + cSRZFil + "' AND " +CRLF
			cQueryAci13 += "SRI.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci13 += "SRA.D_E_L_E_T_ = ' '  AND "+CRLF
			cQueryAci13 += "RI_MAT NOT IN(SELECT RA_MAT FROM " +  RetSqlName("SRA") + " QSRA WHERE QSRA.RA_CATFUNC IN('P','A') AND QSRA.RA_FILIAL = '" + cSRZFil + "' AND QSRA.D_E_L_E_T_ = ' ' ) AND "
			cQueryAci13 += "RI_PD IN('"+aCodFol[013,1]+"','"+aCodFol[014,1]+"','"
			cQueryAci13 += aCodFol[19,1]+"','"+aCodFol[20,1]+"','"+aCodFol[338,1]+"','"+aCodFol[399,1]+"','"
			cQueryAci13 += aCodFol[221,1]+"','"+aCodFol[225,1]+"','"+aCodFol[229,1]+"','"+aCodFol[223,1]
			cQueryAci13 += "')"+CRLF
		Endif
		
		cOrdAci := "ORDER BY 1,2,3,8" +CRLF
		
		If lFolPgto .AND. !lFol13Sl
			cQueryAci  := ChangeQuery(cQueryAci + cOrdAci)
		Elseif !lFolPgto .AND. lFol13Sl
			cQueryAci  := ChangeQuery(cQueryAci13 + cOrdAci)
		Elseif lFolPgto .AND. lFol13Sl
			cQueryAci  := ChangeQuery(cQueryAci + CRLF + "UNION " + CRLF + cQueryAci13 + cOrdAci)
		Endif
		
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryAci), cAliasAci, .F., .T.)
		
		//-- Montar a Base Total de Inss
		While (cAliasAci)-> (!EOF())
			cAciFil 		:= ""
			cAciCusto  		:= ""
			cRvCod 			:= ""
			nSal 			:= 0
			nPercSat   		:= 0
			nPercI3Aci 		:= 0
			nAciVal	   		:= 0
			cMat			:= ""
			cTipoAci		:= ""
			cPisAci			:= ""
			If lItemClVl
				cRzItem			:= ""
				cRzCLVL			:= ""
			Endif
			
			cAciFil 		:= ( cAliasAci ) -> ( RC_FILIAL )
			cAciCusto 		:= ( cAliasAci ) -> ( RC_CC )
			cMat			:= ( cAliasAci ) -> ( RC_MAT )
			cRvCod 			:= ( cAliasAci ) -> ( RV_TIPOCOD )
			cRvVerba		:= ( cAliasAci ) -> ( RC_PD )
			nSal 			:= ( cAliasAci ) -> ( RA_SALARIO )
			nPercSat		:= ( cAliasAci ) -> ( RA_PERCSAT )
			nPercI3Aci		:= ( cAliasAci ) -> ( I3_PERCACI )
			cTPC			:= ( cAliasAci ) -> ( RA_TPCONTR )
			nAciHrs			:= ( cAliasAci ) -> ( RC_HORAS )
			cTipoAci		:= ( cAliasAci ) -> ( RZ_TIPO )
			cPisAci			:= ( cAliasAci ) -> ( RV_PIS )
			cPisAci			:= if( Upper(cPisAci) <> 'S',	 Space(1),  cPisAci )
			If lItemClVl
				cRzItem			:= ( cAliasAci ) -> ( RC_ITEM )
				cRzCLVL			:= ( cAliasAci ) -> ( RC_CLVL )
			Endif
			
			nPercAci := aInssEmp[3,Val(cTpc)]
			
			lPercSRA := .F.
			If  nPercSat > 0
				nPercAci := nPercSat / 100
				lPercSRA := .T.
			Else
				//-- Verifica o % de Acidente do C.Custo
				If nPercI3Aci > 0
					nPercAci := nPercI3Aci / 100
				Endif
			Endif
			
			nAciVal	 := 0
			nValAci	 := 0
			//--Calcula %Acidente apenas para Funcionario normal ou Pro labore / autonomo com % informado no SRA
			If  ( ( cAliasAci )->RA_CATFUNC $ "P*A"  .and.  lPercSRA ) .and. ( cRvVerba $ cContrProAuto )
			 		nAciVal := ( cAliasAci )-> ( RC_VALOR ) 
			ElseIF ( !( cAliasAci )->RA_CATFUNC $ "P*A"   ) .and. ( cRvVerba $ cContribuicao )
			 		nAciVal := ( cAliasAci )-> ( RC_VALOR ) 
			EndIf			
			
			nValAci := Round(nAciVal * nPercAci,2)
			
			If nValAci > 0
				Reclock ("QTMC",.T.)
				TMPFILIAL				:= cAciFil
				TMPCC					:= cAciCusto
				TMPMAT					:= cMat
				TMPPD					:= aCodFol[150,1]
				TMPTIPO			   		:= cTipoAci
				TMPOCORREN				:= 1
				TMPTPC					:= cTPC
				TMPHRS			   		:= Round(nAciHrs,2)
				TMPVAL					:= Round(nValAci,2)
				TMPPIS					:= cPisAci
				If lItemClVl
					TMPRZITEM	:= cRzItem
					TMPRZCLVL	:= cRzCLVL
				Endif
				QTMC-> (msUnlock())
			Endif
			(cAliasAci)-> (dbSkip())
		Enddo
		
		(cAliasAci)-> (dbCloseArea())
	EndIF
	
Next x

//QTMC->( dbCloseArea() )

If lFolPgto
	cQryTipo:= "FL"
Elseif lFol13Sl
	cQryTipo:= "13"
Endif

#IFDEF TOP
	Private lExInAs400
	lExInAs400 := ExeInAs400()
#ENDIF

If TcSrvType() == "AS/400"
	cRecno	:=  IF( lExInAs400 , "RRN("+cRetSqlName+")", "R_E_C_N_O_" )
	cDel	:=  "@DELETED@  = ' '"
Else
	cRecno	:= "R_E_C_N_O_"
	cDel	:= "D_E_L_E_T_ = ' '"
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de variaveis da procedure                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
cDeclare := "Declare @RZ_FILIAL char(" + Alltrim(Str(FWGETTAMFILIAL)) + ")" +CRLF
cDeclare += "Declare @RZ_CC char(" + nTamSx3 + ")"  +CRLF
cDeclare += "Declare @RZ_MAT char(6)"  +CRLF
cDeclare += "Declare @RZ_PD char(3)" +CRLF
cDeclare += "Declare @RZ_HRS float" +CRLF
cDeclare += "Declare @RZ_VAL float" +CRLF
cDeclare += "Declare @RZ_OCORREN float" +CRLF
cDeclare += "Declare @RZ_TIPO char(2)" +CRLF
cDeclare += "Declare @RZ_TPC char(1)" +CRLF
cDeclare += "Declare @TMPPIS char(1)" +CRLF
cDeclare += "Declare @MaxRecno integer "  +CRLF
cDeclare += "Declare @Desc15 varchar(100)"  +CRLF
cDeclare += "Declare @RxCod varchar(20)"  +CRLF
cDeclare += "Declare @vcCC char(" +  nTamSx3 + ")"  +CRLF
cDeclare += "Declare @vcFil char(" + Alltrim(Str(FWGETTAMFILIAL)) + ")"  +CRLF
cDeclare += "Declare @vcPD char(3)"  +CRLF
cDeclare += "Declare @vcTPC char(1)"  +CRLF
cDeclare += "Declare @vvVal Float"  +CRLF
cDeclare += "Declare @vcPerc Float"  +CRLF
cDeclare += "Declare @vvValFim Float"  +CRLF
cDeclare += "Declare @Recno15 integer "  +CRLF
cDeclare += "Declare @Compr integer "  +CRLF
cDeclare += "Declare @iNroRegs integer "  +CRLF
cDeclare += "Declare @iTranCount Integer"+CRLF
If lItemClVl
	cDeclare += "Declare @lTemItemRC char(" + nTamRZItem + ")"  +CRLF
	cDeclare += "Declare @lTemClVlRC char(" + nTamRZClas + ")"  +CRLF
	cDeclare += "Declare @lTemItemRZ char(" + nTamRZItem + ")"  +CRLF
	cDeclare += "Declare @lTemClVlRZ char(" + nTamRZClas + ")"  +CRLF
Endif
cCorpo	 := "begin "  +CRLF
cCorpo   += "	SELECT @OUT_RESULTADO = '0'" +CRLF

// RECUPERA O ULTIMO RECNO DO TOP
cCorpo	+= "	select @iNroRegs = 0"+CRLF
cCorpo	+= "		begin"  +CRLF
cCorpo 	+= "			declare curParam insensitive cursor for"  +CRLF
cCorpo 	+= "			SELECT"  +CRLF
cCorpo 	+= "			TMPFILIAL RZ_FILIAL,"  +CRLF
cCorpo 	+= "			TMPCC RZ_CC,"  +CRLF
cCorpo 	+= "			'zzzzzz' as TMPMAT,"  +CRLF
cCorpo 	+= "			TMPPD as RZ_PD,"  +CRLF
cCorpo 	+= "			SUM(TMPHRS) RZ_HRS,"  +CRLF
cCorpo 	+= "			ROUND(SUM(TMPVAL),2) RZ_VAL,"  +CRLF
cCorpo 	+= "			TMPOCORREN RZ_OCORREN,"  +CRLF
cCorpo 	+= "			TMPTIPO as RZ_TIPO, " +CRLF
cCorpo 	+= "			TMPTPC as RZ_TPC, " +CRLF
cCorpo 	+= "			TMPPIS "
If lItemClVl
	cCorpo 	+= ",TMPRZITEM,TMPRZCLVL " +CRLF
Endif
cCorpo 	+= "			FROM " +  ctableInss  +CRLF
cCorpo 	+= "			WHERE TMPFILIAL   >='"+ cFilDe +"'" + " AND "  +CRLF
cCorpo 	+= "			TMPFILIAL   <='"+ cFilAte+"'" + " AND "  +CRLF
cCorpo 	+= "			TMPPIS <> 'S' AND "  +CRLF
cCorpo 	+= 			    cDel  +CRLF
If lItemClVl
	cCorpo 	+= "			GROUP BY TMPFILIAL, TMPCC, TMPPD, TMPOCORREN,TMPTIPO, TMPTPC, TMPPIS,TMPRZITEM, TMPRZCLVL " +CRLF
Else
	cCorpo 	+= "			GROUP BY TMPFILIAL, TMPCC, TMPPD, TMPOCORREN,TMPTIPO, TMPTPC, TMPPIS " +CRLF
Endif
cCorpo 	+= "			ORDER BY 1, 2, 4, 9"  +CRLF
cCorpo 	+= "		open curParam"  +CRLF
If lItemClVl
	cCorpo 	+= "		Fetch  curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @TMPPIS, @lTemItemRZ, @lTemClVlRZ"  +CRLF
Else
	cCorpo 	+= "		Fetch  curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @TMPPIS"  +CRLF
Endif
cCorpo 	+= "		while (@@fetch_Status = 0) begin "  +CRLF
/* ------------- Tratamento para executar Commit a cada  registros --------------- */
cCorpo 	+= "		select @iNroRegs = @iNroRegs + 1"+CRLF
cCorpo 	+= "		If @iNroRegs = 1 begin"+CRLF

If !("MSSQL"$tcGetDB())
	cCorpo	+= "			Begin Transaction"+CRLF
Endif

cCorpo += "         Select @iNroRegs = @iNroRegs"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "					select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
cCorpo += "					Select  @MaxRecno =  @MaxRecno + 1" +CRLF


If lItemClVl
	cCorpo += "					insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM, RZ_CLVL," + cRecno + ")" +CRLF
	cCorpo += "					values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
Else
	cCorpo += "					insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
	cCorpo += "					values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
Endif

If "C" $ cGPCTLOG
	If lItemClVl
	    cCorpo += "           If @@Error <> 0  begin"
		cCorpo += "					insert into TBLOG (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM, RZ_CLVL)" +CRLF
		cCorpo += "					values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ )" +CRLF
	    cCorpo += "           End"
	Else                             
		cCorpo += "           If @@Error <> 0  begin"
		cCorpo += "					insert into TBLOG (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC)" +CRLF
		cCorpo += "					values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC )" +CRLF
	    cCorpo += "           End"
	EndIf
EndIf

//Commit a cada 1024 linhas

cCorpo += "      If @iNroRegs = 1024 begin"+CRLF

If !("MSSQL"$tcGetDB())
	cCorpo += "         Commit Transaction"+CRLF
Endif

cCorpo += "         Select @iNroRegs = 0"+CRLF
cCorpo += "      End"+CRLF
If lItemClVl
	cCorpo 	+= "		Fetch  curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @TMPPIS, @lTemItemRZ, @lTemClVlRZ"  +CRLF
Else
	cCorpo 	+= "		Fetch  curParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @TMPPIS"  +CRLF
Endif
cCorpo += "	end"  +CRLF
cCorpo += "	If @iNroRegs > 0 begin"+CRLF
cCorpo += "       Select @iTranCount  = 0"+CRLF

If !("MSSQL"$tcGetDB())
	cCorpo += "		Commit Transaction"+CRLF
Endif

cCorpo += "		select @iNroRegs = 0"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "close curParam " +CRLF
cCorpo += "deallocate curParam " +CRLF
cCorpo += "end "  +CRLF
cCorpo += "begin"  +CRLF
cCorpo += "declare curTotParam insensitive cursor for"  +CRLF
cCorpo += "select	TMPFILIAL, "  +CRLF
cCorpo += "'zzzzzzzzz' as TMPCC,"  +CRLF
cCorpo += "'zzzzzz' as TMPMAT,"  +CRLF
cCorpo += "TMPPD,"  +CRLF
cCorpo += "ROUND(Sum(TMPHRS),2) AS TMPHRS,"  +CRLF
cCorpo += "ROUND(Sum(TMPVAL),2) as TMPVAL,"  +CRLF
cCorpo += "Count(TMPOCORREN) AS TMPOCORREN,"  +CRLF
cCorpo += "TMPTIPO,"  +CRLF
cCorpo += "TMPTPC AS TMPTPC "
If lItemClVl
	cCorpo 	+= ",TMPRZITEM, TMPRZCLVL " +CRLF
Endif
cCorpo += "from  "+cTableInss+CRLF
cCorpo += "where TMPPIS <> 'S' "  +CRLF
If lItemClVl
	cCorpo += "group by TMPFILIAL, TMPPD,TMPTIPO,TMPTPC,TMPRZITEM, TMPRZCLVL"  +CRLF
Else
	cCorpo += "group by TMPFILIAL, TMPPD,TMPTIPO,TMPTPC"  +CRLF
Endif
cCorpo += "union "+CRLF
cCorpo += "Select '" + Replicate("z", FWGETTAMFILIAL) + "' as TMPFILIAL, "  +CRLF
cCorpo += "'zzzzzzzzz' as TMPCC,"  +CRLF
cCorpo += "'zzzzzz' as TMPMAT,"  +CRLF
cCorpo += "TMPPD,"  +CRLF
cCorpo += "Round(Sum(TMPHRS),2) AS TMPHRS,"  +CRLF
cCorpo += "Round(Sum(TMPVAL),2) as TMPVAL,"  +CRLF
cCorpo += "Count(TMPPD) AS TMPOCORREN,"  +CRLF
cCorpo += "TMPTIPO,"  +CRLF
cCorpo += "TMPTPC " +CRLF
If lItemClVl
	cCorpo 	+= ",TMPRZITEM, TMPRZCLVL" +CRLF
Endif
cCorpo += "from "+cTableInss +CRLF
cCorpo += "where TMPPIS <> 'S' "  +CRLF
If lItemClVl
	cCorpo += "group by TMPPD,TMPTIPO, TMPTPC,TMPRZITEM, TMPRZCLVL"  +CRLF
Else
	cCorpo += "group by TMPPD,TMPTIPO, TMPTPC"  +CRLF
Endif
cCorpo += "ORDER BY 1, 2, 4, 9"  +CRLF
cCorpo += "open curTotParam"  +CRLF
If lItemClVl
	cCorpo += "fetch curTotParam into	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC,@lTemItemRZ, @lTemClVlRZ "  +CRLF
Else
	cCorpo += "fetch curTotParam into	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC "  +CRLF
Endif
cCorpo += "while (@@fetch_Status = 0) begin "  +CRLF
cCorpo += "      select @iNroRegs = @iNroRegs + 1"+CRLF
cCorpo += "      If @iNroRegs = 1 begin"+CRLF

If !("MSSQL"$tcGetDB())
	cCorpo += "         Begin Transaction"+CRLF
Endif

cCorpo += "         Select @iNroRegs = @iNroRegs"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "			select @MaxRecno = isnull( max( R_E_C_N_O_ ), 1) from " + RetSqlName("SRZ") +CRLF
cCorpo += "			Select  @MaxRecno =  @MaxRecno + 1" +CRLF
If lItemClVl
	cCorpo += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM, RZ_CLVL," + cRecno + ")" +CRLF
	cCorpo += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ, @MaxRecno )" +CRLF
Else
	cCorpo += "			insert into " + cAliasSRZ + " (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, " + cRecno + ")" +CRLF
	cCorpo += "			values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @MaxRecno )" +CRLF
Endif

If "C" $ cGPCTLOG
	If lItemClVl
	    cCorpo += "           If @@Error <> 0  begin"
		cCorpo += "					insert into TBLOG (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC, RZ_ITEM, RZ_CLVL)" +CRLF
		cCorpo += "					values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ )" +CRLF
	    cCorpo += "           End"    
	Else                             
		cCorpo += "           If @@Error <> 0  begin"
		cCorpo += "					insert into TBLOG (RZ_FILIAL, RZ_CC, RZ_MAT, RZ_PD, RZ_HRS, RZ_VAL, RZ_OCORREN, RZ_TIPO, RZ_TPC)" +CRLF
		cCorpo += "					values(	@RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC )" +CRLF
	    cCorpo += "           End"   
	EndIf
EndIf

cCorpo += "      If @iNroRegs = 1024 begin"+CRLF

If !("MSSQL"$tcGetDB())
	cCorpo += "         Commit Transaction"+CRLF
Endif

cCorpo += "         Select @iNroRegs = 0"+CRLF
cCorpo += "      End"+CRLF
If lItemClVl
	cCorpo += "fetch curTotParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC, @lTemItemRZ, @lTemClVlRZ" +CRLF
Else
	cCorpo += "fetch curTotParam into @RZ_FILIAL,@RZ_CC,@RZ_MAT,@RZ_PD,@RZ_HRS, @RZ_VAL, @RZ_OCORREN ,@RZ_TIPO,@RZ_TPC" +CRLF
Endif
cCorpo += "end"  +CRLF
cCorpo += "	If @iNroRegs > 0 begin"+CRLF
cCorpo += "       Select @iTranCount  = 0"+CRLF

If !("MSSQL"$tcGetDB())
	cCorpo += "		Commit Transaction"+CRLF
Endif

cCorpo += "		select @iNroRegs = 0"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "close curTotParam " +CRLF
cCorpo += "deallocate curTotParam "+CRLF
cCorpo += "end "  +CRLF
cCorpo += "SELECT @OUT_RESULTADO = '1' "  +CRLF
cCorpo += "end "  +CRLF

//criar a procedure para inserir no SRZ
cParam := "CREATE PROCEDURE " + cProcInss + "_"+cEmpAnt+"("+CRLF
cParam += " @OUT_RESULTADO CHAR(01) OutPut " +CRLF
cParam += " )"+CRLF
cParam += " AS "+CRLF
cQueryExec := cParam+ cDeclare + cCorpo
cQueryExec := MsParse(cQueryExec,Alltrim(TcGetDB()))
If ( AllTrim( Upper( TcGetDb() ) ) == 'INFORMIX' )
	cQueryExec := StrTran(cQueryExec, "LET viTranCount  = 0 ;" , "LET viTranCount  = 0 ;" +CRLF+ "	COMMIT WORK ;")
Endif

//Verifica se a procedure existe no Banco
If TCSPExist(cProcInss+"_"+cEmpAnt)
	TcSqlExec("DROP PROCEDURE " + cProcInss+"_"+cEmpAnt)
EndIf

//Cria a Procedure para a geracao do SRZ
cRetProc:= TcSqlExec(cQueryExec)

//Executa a procedure
If cRetProc <> 0
	MsgStop("TCSQLError() " + TCSQLError())
Else
	aResult := TCSPExec( xProcedures(cProcInss))
	If Empty(aResult)
		MsgStop("TCSQLError() " + TCSQLError())
		lGerouSRZ := .F.
	Endif
Endif

// Exclui tabela temporaria
If TCCanOpen(cTableInss)
	If Select("QTMC") > 0
		QTMC->(__dbZap())	//TcDelFile(cTableTmp)
	EndIf
EndIf
If Select("QTMC") > 0
	QTMC->( dbCloseArea() )
EndIf

Return ( lGerouSRZ )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥Rst040Imp  ∫Autor  ≥Jonatas A. T. Alves ∫ Data ≥  22/10/08  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥  Restaura variavel estatica do GPER040.	                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPEM110                            						  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Rst040Imp()
Return( ( lPrimeira := .T. ) )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥AjustaHlp  ∫ Autor ≥Jonatas A. T. Alves ∫ Data ≥  16/06/09  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Desc.    ≥ Inclui help sobre acesso ao arquivo SRZ.                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Uso      ≥ GPER040                            						  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function AjustaHlp()

Local aSaveArea := GetArea()
Local lUpDate	:= .T.

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualizar o Help ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//Atualiza Help NOPENSRZ
aHelpPor	:= {}

AADD(aHelpPor,"O arquivo SRZ n„o pÙde ser aberto por ")
AADD(aHelpPor,"estar sendo utilizado por outro       ")
AADD(aHelpPor,"usu·rio.                              ")

PutSX1Help("P"+"NOPENSRZ",aHelpPor,,,lUpDate)

aHelpPor	:= {}

AADD(aHelpPor,"Execute novamente a rotina apÛs a     ")
AADD(aHelpPor,"liberaÁ„o de acesso ao arquivo SRZ.   ")

PutSX1Help("S"+"NOPENSRZ",aHelpPor,,,lUpDate)

RestArea( aSaveArea )

Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥GPR040VerbaLiq ∫ Autor ≥Christiane Vieira  ∫ Data ≥ 26/05/10∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Desc.    ≥ Verifica qual a verba de lÌquido para a impressao em dolar ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Uso      ≥ GPER040                            						  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GPR040VerbaLiq()
Local cVerba

If nRelat == 1       // Adiantamento
	cVerba := aCodFol[546,1]
ElseIf nRelat == 2   // Folha de Pagamento
	cVerba := aCodFol[047,1]
ElseIf nRelat == 3 .Or. nRelat == 4 // 13o Sal·rio
	cVerba := aCodFol[021,1]
Endif
Return cVerba

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥AjustaSX1 ∫Autor  ≥Christiane Vieira   ∫ Data ≥  27/05/2010 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Inclus„o da pergunta 24 para o URUGUAI                     ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPER040                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function AjustaSx1()
Local aArea		:= GetArea()
Local aRegs 	:= {}
Local aHelp	:= 	{}
Local aHelpE:= 	{}
Local aHelpI:= 	{}
Local cHelp	:=  ""

If cPaisLoc == "URU"
	
	cHelp	:=  ".GPR04024."
	aHelp := { "Informe se deseja efetuar a impress„o ",;
	"do valor lÌquido em dÛlar." }
	aHelpE:= { "Informe si desea efectuar la impresion ",;
	"del valor neto en dolar." }
	aHelpI:= { "Informe se deseja efetuar a impress„o ",;
	"do valor lÌquido em dÛlar." } // aguarda traduÁ„o
	
	PutSX1Help("P"+".GPR04024.",aHelp,aHelpI,aHelpE,.T.)
	Aadd(aRegs,{"GPR040","24","Impr. Liquido em Dolar?","øImpr. Neto en Dolar ?","Print Net in Dollars ?","MV_CHO","C",1,0,1,"C","naovazio","mv_par24","1-Sim","1-Si","1-Yes","","","2-Nao","2-No","2-No","","","","","","","","","","","","","","","","","","","S","","","",cHelp})
	
	cHelp	:=  ".GPR04025."
	aHelp := { "Informe a data de referÍncia que ser· ",;
	"utilizada para efetuar a convers„o dos ",;
	"valores das verbas de lÌquidos em dÛlar. ",;
	"A data informada ser· considerada como ",;
	"a data da cotaÁ„o do dÛlar." }
	
	aHelpE:= { "Informe la fecha de referencia que se ",;
	"utilizara para realizar la conversion ",;
	"de los valores de los conceptos de " ,;
	"netos en dolar.", ;
	"La fecha informada se considerara como ",;
	"la fecha de la cotizacion del dolar." }
	
	aHelpI:= { "Enter the date of reference that will ",;
	"be used to effect the conversion of the ",;
	"liquid funds in dollars. ",;
	"A date which will be considered as ",;
	"the date of the dollar." } // aguarda traduÁ„o
	
	PutSX1Help("P"+".GPR04025.",aHelp,aHelpI,aHelpE,.T.)
	Aadd(aRegs,{"GPR040","25","Data de cotaÁ„o do dÛlar?","øFch de cotizacion del dolar ?","Dollar pricing date ?","MV_CHP","D",8,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","","","S","","","",cHelp})
	
	ValidPerg(aRegs,"GPR040",.T.)
	RestArea(aArea)
Endif

Return



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥fnTamFil  ∫Autor  ≥Mauricio MR         ∫ Data ≥  28/10/2010 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Retorna o tamanho da chave de busca de uma tabela em funcao∫±±
±±∫          ≥ do seu compartilhamento                                    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPER040                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function fnTamFil(cAlias)

Local nlen:=0
IF FWModeAccess(cAlias,1) =='E'
	nLen+=len(FWCompany())
Endif

IF FWModeAccess(cAlias,2)=='E'
	nLen+=len(FWUnitBusiness())
Endif

IF FWModeAccess(cAlias,3)=='E'
	nLen+=len(FWFilial())
Endif

Return nLen

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥fLoadReciSRG≥ Autor ≥ Jordan Lazarine       ≥ Data ≥19/01/11  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Identifica se existe rescisao complementar para o funcionario≥±±
±±≥          ≥ no mÍs de calculo da Folha para totalizacao.                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ fDifPensaoSM( cFil, cMat, dDtPesq )                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ cFil     = Filial do funci. a verificar                      ≥±±
±±≥          ≥ cMat     = Matricula do funci. a verificar                   ≥±±
±±≥          ≥ dDtPesq  = Data referencia para verificacao                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Generico                                                     ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function fLoadReciSRG(cFil, cMat, dDtPesq, dDtLim)
Local aArea		:= GetArea()
Local _aAreaSRG := SRG->(GetArea())
Local cChave 	:= ""
Local cFilPsq	:= ""
Local cMatPsq	:= ""
Local nCompl	:= 0
Local lComplmes := .F.
Local lRet	    := .F.
#IFDEF TOP
	//Caracteres
	Local cQuery		:= ""	// Variavel p/ montagem da query
	Local cAliasSRG		:= ""	// Alias da query para cabecalho de rescisao
	
	//Logicas
	Local lAs400		:= ( TcSrvType() == "AS/400" ) //Execucao em ambiente AS/400
#ENDIF
cFilPsq := Iif( cFil == NIL, xFilial("SRG", SRA->RA_FILIAL), cFil )
cMatPsq := Iif( cMat == NIL, SRA->RA_MAT, cMat )
cChave  := cFilPsq + cMatPsq //+ DtoS(MV_PAR01)

// Verifica Todos os Registros do Funcionario no "SRG"
dbSelectArea("SRG")

// Implementado tratamento para Top Connect
#IFDEF TOP
	If !lAs400
		cAliasSRG  := GetNextAlias()
			cQuery := " SELECT "
			cQuery += "		RG_DTGERAR, RG_DATAHOM, RG_MAT"
			cQuery += " FROM "
			cQuery += "		" + RetSqlName("SRG") + " SRG "
			cQuery += " WHERE "
			cQuery += "		SRG.RG_FILIAL  = '" + cFilPsq + "' AND "
			cQuery += "		SRG.RG_MAT	   = '" + cMatPsq + "' AND "
			//cQuery += "		SRG.RG_DATAHOM BETWEEN '" + DTOS(dDataDe) +"' AND '"+ DTOS(dDataAte) +"' AND "
			cQuery += "		SRG.RG_EFETIVA = 'S' AND "
			cQuery += "		SRG.D_E_L_E_T_ = ' ' "
		cQuery 	   := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSRG)
		                        
		(cAliasSRG)->(dbGoTop()) 
		
  		If ValType(dDtLim)=="U"  
			While !(cAliasSRG)->(Eof())
				lComplmes := If (MesAno( StoD((cAliasSRG)->RG_DTGERAR)) == MesAno(dDtPesq), .T., .F. ) // rescisao complementar mesmo mes
				If lComplMes 															// se for rescisao complementar ultimo mes, utilizar somente o da ultima rescisao
					nCompl++
				EndIf
				(cAliasSRG)->(dbSkip())
			EndDo
		Else 
		    dbSelectArea("SRG")      
		    dbSetOrder(1)     
		    While dDtPesq <= dDtLim .and. nCompl < 1    
				dDtPesq:=dToS(dDtPesq)           
				If dbSeek(cFil+cMat+dDtPesq)
	 	 			nCompl++										
	 			EndIf  
	 			dDtPesq:=SToD(dDtPesq)
	  	 		dDtPesq ++ 
	  	 	Enddo   
	 	 Endif	
		(cAliasSRG)->(dbCloseArea())
	Else  
		cAliasSRG := "SRG"
		(cAliasSRG)->( dbSeek(cChave, .T.) )
		If ValType(dDtLim)=="U"
			While !(cAliasSRG)->(Eof() ) .And. cChave == (cAliasSRG)->(RG_FILIAL+RG_MAT) //+DtoS((cAliasSRG)->DTGERAR)
				lComplmes := If (MesAno( StoD((cAliasSRG)->RG_DTGERAR)) == MesAno(dDtPesq), .T., .F. ) 
				If lComplMes
					nCompl++
				EndIf
				(cAliasSRG)->(dbSkip())
			EndDo 
		Else	
		dbSelectArea("SRG")      
		    dbSetOrder(1)     
		    While dDtPesq <= dDtLim .and. nCompl < 1    
				dDtPesq:=dToS(dDtPesq)           
				If dbSeek(cFil+cMat+dDtPesq)
	 	 			nCompl++										
	 			EndIf  
	 			dDtPesq:=SToD(dDtPesq)
	  	 		dDtPesq ++ 
	  	 	Enddo   
	 	 Endif	
	Endif
#ELSE
	cAliasSRG := "SRG"
	(cAliasSRG)->( dbSeek(cChave, .T.) )
	If ValType(dDtLim)=="U"
		While !(cAliasSRG)->(Eof() ) .And. cChave == (cAliasSRG)->(RG_FILIAL+RG_MAT) //+DtoS((cAliasSRG)->DTGERAR)
			lComplmes := If (MesAno((cAliasSRG)->RG_DTGERAR) == MesAno(dDtPesq), .T., .F. ) 
			If lComplMes
				nCompl++
			EndIf
			(cAliasSRG)->(dbSkip())
		EndDo
	Else
		dbSelectArea("SRG")      
	    dbSetOrder(1)     
	    While dDtPesq <= dDtLim .and. nCompl < 1    
			dDtPesq:=dToS(dDtPesq)           
			If dbSeek(cFil+cMat+dDtPesq)
	 			nCompl++										
			EndIf  
			dDtPesq:=SToD(dDtPesq)
	 		dDtPesq ++ 
	 	Enddo   
	 Endif	
#ENDIF

lRet := Iif( nCompl > 0, .T., .F. )

RestArea(_aAreaSRG)
RestArea(aArea)
Return(lRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GP40TbLog ∫Autor  ≥MMR 			     ∫ Data ≥  01/11/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria tab. log para stored procedure                         ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GP40TabLog( cTableTmp,cAlias,lItemClVl )

Local aCampos	:= {} 
Local lSPGP110  := .F. 
Local nTamSx3	:= Alltrim(str(TamSx3( "RZ_CC     " )[1]))
Local nTamRZItem
Local nTamRZClas

If lItemClVl
	DEFAULT nTamRZItem	:= Alltrim(str(TamSx3( "RA_ITEM     " )[1]))
	DEFAULT nTamRZClas	:= Alltrim(str(TamSx3( "RA_CLVL     " )[1]))
Endif

#IFDEF TOP
	lSPGP110 := SuperGetMv("MV_SPGP110",,.F.)
#ENDIF

If TCCanOpen(cTableTmp)
	TCDelFile(cTableTmp)
EndIf
	
AAdd( aCampos, { "RZ_FILIAL"	, "C",	FWGETTAMFILIAL, 0 } )
AAdd( aCampos, { "RZ_CC"		, "C",	val(nTamSx3), 0 } )
AAdd( aCampos, { "RZ_MAT"		, "C",	06, 0 } )
AAdd( aCampos, { "RZ_PD" 		, "C",  03, 0 } )
AAdd( aCampos, { "RZ_HRS"		, "N",  17, 2 } )
AAdd( aCampos, { "RZ_VAL"		, "N",  17, 2 } )
AAdd( aCampos, { "RZ_OCORREN"	, "N",  17, 2 } )
AAdd( aCampos, { "RZ_TIPO"		, "C",  02, 0 } )
AAdd( aCampos, { "RZ_TPC"		, "C",  01, 0 } )
If lItemClVl
	AAdd( aCampos, { "RZ_ITEM"		, "C",val(nTamRZItem), 0 } )
	AAdd( aCampos, { "RZ_CLVL"		, "C",val(nTamRZClas), 0 } )
Endif

MsCreate(cTableTmp,aCampos,"TOPCONN")

MsOpenDbf( .T. , __cRdd , cTableTmp , cAlias , .F. )  

Return(lSPGP110)