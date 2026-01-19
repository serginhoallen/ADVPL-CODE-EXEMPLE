#INCLUDE "PROTHEUS.CH"
#INCLUDE "PONR040.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PONCALEN.CH"
#INCLUDE "topconn.ch"
#include "tbiconn.ch"


/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������Ŀ��
���Fun��o    � PONR040  � Autor � R.H. - J. Ricardo     � Data � 10.04.96 ���
�������������������������������������������������������������������������Ĵ��
���Descri��o � Divergencias nas marcacoes                                 ���
�������������������������������������������������������������������������Ĵ��
���Sintaxe   � PONR040(void)                                              ���
�������������������������������������������������������������������������Ĵ��
���Modula    � SIGAPON                                                    ���
�������������������������������������������������������������������������Ĵ��
���Menu      � Relatorios / Especificos / Divergencias Marcacoes          ���
�������������������������������������������������������������������������Ĵ��
���Parametros�                                                            ���
�������������������������������������������������������������������������Ĵ��
��� Uso      � Generico                                                   ���
�������������������������������������������������������������������������Ĵ��
���         ATUALIZACOES SOFRIDAS DESDE A CONSTRU�AO INICIAL.             ���
�������������������������������������������������������������������������Ĵ��
���Programador � Data   � BOPS �  Motivo da Alteracao                     ���
�������������������������������������������������������������������������Ĵ��
���Mauricio MR �17/10/01�010812�Correcao Impressao Nome Func Completo e   ���
���            �        �      �de Todas as Ocorrencias Qdo quebra de Pag.���
���Mauricio MR �01/11/01�      �Calcula Qtde de Marcacoes no Dia de Acordo���
���            �        �      �com o calendario do funcionario para veri-���
���            �        �      �ficar numero de Marcacoes Efetuadas.      ���
���Mauricio MR �05/11/01�      �Quebra de Turno Corrigida.                ���
���Marinaldo   �19/11/01�Melhor�A funcao GetMarcacoes passara a utilizar a���
���            �--------�------�Funcao fDiasFolga() para Verificar as  Fol���
���            �--------�------�gas Automaticas.						  ���
���Mauricio MR �19/11/01�      �Correcao Calculo de Marcacoes p/ H.Noturno���
���            �        �      �Limita a verificacao de Divergencias ao   ���
���            �        �      �periodo solicitado.                       ���
���Mauricio MR �02/01/02�Acerto�Verificacao da existencia de Ordem Valida ���
���            �        �      �para calculo do no. de Marcacoes segundo  ���
���            �        �      �a TabCalend.                              ���
��� Priscila R.�04/06/02�------�Ajuste no relatorio para que seja impresso���
���            �--------�------�corretamente o C.C no tamanho 20.         ���
���Mauricio MR �07/06/02�Acerto�Chamada a funcao correta DescCC().        ���
���Mauricio MR �04/12/02�------�Retirada a restricao de existencia de cra-���
���            �--------�------�cha para a emissao do relatorio.	      ���
���Leandro Dr. �28/04/09�010239�Ajuste na utilizacao do parametro         ���
���            �--------�------�MV_DIVTINT.                       	      ���
���Diego Bueno �15/07/15�GWAYA �Adequacao para gerar em planilha e param. ���
���            �--------�------�por Depto. e ordenacoes.           	      ���
��������������������������������������������������������������������������ٱ�
�������������������������������������������������������������������������������������������
���������������������������������������������������������������������������������������Ŀ��
���Programador  � Data     � FNC            �  Motivo da Alteracao                      ���
���������������������������������������������������������������������������������������ĳ��
���Rogerio R.   �29/07/2009�00000018267/2009�Compatibilizacao dos fontes para aumento do���
���             �          �                �campo filial e gest�o corporativa.         ���
����������������������������������������������������������������������������������������ٱ�
�������������������������������������������������������������������������������������������
�������������������������������������������������������������������������������������������*/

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

#DEFINE MOTIVO1 	20
#DEFINE MOTIVO2		21
#DEFINE MOTIVO3		22
#DEFINE MOTIVO4		23
#DEFINE MOTIVO5		24
#DEFINE MOTIVO6		25
#DEFINE MOTIVO7		26
#DEFINE MOTIVO8		27
#DEFINE MOTIVO9		28
#DEFINE MOTIVO10	29
#DEFINE OCOCCO		30

User Function RPONR040(lJob,CcDe,CcAte,cRespCC,cNomeResp) // caso seja chamado pelo job ele passa os parametros
	//��������������������������������������������������������������Ŀ
	//� Define Variaveis Locais (Basicas)                            �
	//����������������������������������������������������������������
	Local cDesc1  := STR0001  // 'Divergencias nas Marcacoes'
	Local cDesc2  := STR0002  // 'Ser� impresso de acordo com os parametros solicitados pelo'
	Local cDesc3  := STR0003  // 'usuario.'
	Local cString := 'SRA' //-- Alias do arquivo principal (Base)
	Local aOrd    := {STR0004 , STR0005 , STR0006 , STR0007 , STR0030 } //
	Local aOrd    := {'Matricula','Centro de Custo','Nome','Turno','C.Custo+Nome','Depto+Matricula','Depto+Nome','Filial+C.Custo+Depto','C.Custo+Depto+Nome'}
	Local wnRel
	Local dBkpDataBase := dDataBase

	//��������������������������������������������������������������Ŀ
	//� Define Variaveis PRIVATE(Basicas)                            �
	//����������������������������������������������������������������
	Private aReturn    := { STR0008 , 1, STR0009 , 2, 2, 1, '',1 } // 'Zebrado'###'Administra��o'
	Private nomeprog   := 'RPONR040'
	Private aLinha     := {}
	Private nLastKey   := 0
	Private cPerg      := 'RPNR040'
	Private aTabPadrao := {}
	Private nPagAtu    := 1
	Private nQtdMinHE  := 1 // 2  ALTERADO DE 2 PARA 1 HORA Conforme solicitacao da Vilma/Rose em 11/10/16
	//��������������������������������������������������������������Ŀ
	//� Variaveis Utilizadas na funcao IMPR                          �
	//����������������������������������������������������������������
	Private Titulo   := OemToAnsi(STR0001 ) // 'Divergencias nas Marcacoes'
	Private cCabec   := ''
	Private AT_PRG   := 'PONR040'
	Private wCabec0  := 1
	Private wCabec1  := STR0011  // 'Data   Marcacoes                                                                       Ocorrencia'
	Private CONTFL   := 1
	Private LI       := 0
	Private nTamanho := 'M'
	Private lRoda	 := .F.
	Private nTipoRel
	Private CcDe
	Private CcAte
	Private ccDJob
	Private ccAJob
	Private cDirSalve := ''

	default lJob 	:= .F.
	default ccDe 	:= ''
	default ccAte	:= ''
	default cRespCC := ''  
	default cNomeResp := ''
	//��������������������������������������������������������������Ŀ
	//� Define Variaveis Private(Programa)                           �
	//����������������������������������������������������������������
	Private nOrdem   := 1   // 9
	Private cEOL     := chr(13)+chr(10)

	//Verifica se e periodo inferior ao atual
	private lAcumulado := .F.

	//��������������������������������������������������������������Ŀ
	//� Verifica as perguntas selecionadas                           �
	//����������������������������������������������������������������
	if ! lJob
		If !Pergunte('RPNR040',.T.)
			dDataBase := dBkpDataBase	
			Return(.F.)
		Endif
	endif

	//��������������������������������������������������������������Ŀ
	//� Variaveis utilizadas para parametros                         �
	//� MV_PAR01        //  Filial  De                               �
	//� MV_PAR02        //  Filial  Ate                              �
	//� MV_PAR03        //  Centro de Custo De                       �
	//� MV_PAR04        //  Centro de Custo Ate                      �
	//� MV_PAR05        //  Turno De                                 �
	//� MV_PAR06        //  Turno Ate                                �
	//� MV_PAR07        //  Matricula De                             �
	//� MV_PAR08        //  Matricula Ate                            �
	//� MV_PAR09        //  Nome De                                  �
	//� MV_PAR10        //  Nome Ate                                 �
	//� MV_PAR11        //  Situacao                                 �
	//� MV_PAR12        //  Categoria                                �
	//� MV_PAR13        //  Imprime C.C em outra Pagina              �
	//� MV_PAR14        //  Imprime Mensagem No. Marca��es           �
	//� MV_PAR15        //  Imprime Mensagem H. Extra                �
	//� MV_PAR16        //  Imprime Intervalo                        �
	//� MV_PAR17        //  Imprime Situa��o do Funcion�rio          �
	//� MV_PAR18        //  Data Inicial                             �
	//� MV_PAR19        //  Data Final                               �
	//� MV_PAR20        //  Departamento De                          �
	//� MV_PAR21        //  Departamento Ate                         �
	//� MV_PAR22        //  Tipo de Relatorio                        �
	//� MV_PAR23        //  Critica HE acima de?                     �
	//� MV_PAR24        //  Tolerancia intervalo menor?              �
	//� MV_PAR25        //  Tolerancia intervalo maior?              �
	//����������������������������������������������������������������

	if lJob //caso seja job

		cFilDe   := ' '
		cFilAte  := 'ZZ'
		CcDe     := CcDe
		CcAte    := CcAte 
		ccDJob   := CcDe
		ccAJob   := CcAte 
		TurDe    := ' '
		TurAte   := 'ZZZ'
		MatDe    := ' '
		MatAte   := 'ZZZZZZ'
		NomDe    := ' '
		NomAte   := 'ZZZZZZZZZZZZZZZZZZZZZZZZZ'
		cSit     := ' A*FT'
		cCat     := 'ACDEGHIJMPST  '
		lCC      := .F. //If(MV_PAR13 == 1,.T.,.F.)
		lFaltas  := .T.
		lNMarc   := .T.
		lHExtr   := .T.
		lInter   := .T.
		lSitfu   := .T.
		dDataIni := Date() - GETMV("MV_XDIAS40",,1) 
		dDataFim := Date() - 1 // caso o ponto esteja abert no periodo em questao, enviar ate a data de um dia anterior a atual

		if Type("dDataFim") == 'D'
			dDataBase := dDataFim
		endif
		cDeptoDe := ' '
		cDeptoAte:= 'ZZZZZZ'
		nTipoRel := 3
		nQtdMinHE:= 1 // 2  ALTERADO DE 2 PARA 1 HORA Conforme solicitacao da Vilma/Rose em 11/10/16

		MV_PAR01 := cFilDe
		MV_PAR02 := cFilAte
		MV_PAR03 := CcDe
		MV_PAR04 := CcAte
		MV_PAR05 := TurDe
		MV_PAR06 := TurAte
		MV_PAR07 := MatDe
		MV_PAR08 := MatAte
		MV_PAR09 := NomDe
		MV_PAR10 := NomAte
		MV_PAR11 := cSit
		MV_PAR12 := cCat
		MV_PAR13 :=  2 
		MV_PAR14 :=  1 
		MV_PAR15 :=  1 
		MV_PAR16 :=  1 			
		MV_PAR17 :=  1 				
		MV_PAR18 := dDataIni
		MV_PAR19 := dDataFim
		MV_PAR20 := cDeptoDe
		MV_PAR21 := cDeptoAte
		MV_PAR22 := nTipoRel
		MV_PAR23 := nQtdMinHE
		MV_PAR24 := 60   //-- Minutos para Tolerancia de Intervalo Menor que o programado
		MV_PAR25 := 90

	else

		cFilDe   := MV_PAR01
		cFilAte  := MV_PAR02
		CcDe     := MV_PAR03
		CcAte    := MV_PAR04
		TurDe    := MV_PAR05
		TurAte   := MV_PAR06
		MatDe    := MV_PAR07
		MatAte   := MV_PAR08
		NomDe    := MV_PAR09
		NomAte   := MV_PAR10
		cSit     := MV_PAR11
		cCat     := MV_PAR12
		lCC      := .F. //If(MV_PAR13 == 1,.T.,.F.)
		lFaltas  := If(MV_PAR13 == 1,.T.,.F.)
		lNMarc   := If(MV_PAR14 == 1,.T.,.F.)
		lHExtr   := If(MV_PAR15 == 1,.T.,.F.)
		lInter   := If(MV_PAR16 == 1,.T.,.F.)
		lSitfu   := If(MV_PAR17 == 1,.T.,.F.)
		dDataIni := MV_PAR18
		dDataFim := MV_PAR19
		cDeptoDe := MV_PAR20
		cDeptoAte:= MV_PAR21
		nTipoRel := MV_PAR22
		nQtdMinHE:= MV_PAR23
		cDirSalve:= AllTrim(MV_PAR26)

	endif

	if Empty(cDirSalve) .And. nTipoRel == 1
		MsgInfo("Informe o caminho onde sera salvo a Planilha!","PARAMETROS INVALIDOS")
		return( NIL )
	endif

	if mv_par22 == 2 // se nao for impressao em disco/spool
		//��������������������������������������������������������������Ŀ
		//� Envia controle para a funcao SETPRINT                        �
		//����������������������������������������������������������������
		wnrel := 'RPONR040' //-- Nome Default do relatorio em Disco
		wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

		//��������������������������������������������������������������Ŀ
		//� Carregando variaveis MV_PAR?? para Variaveis do Sistema.     �
		//����������������������������������������������������������������
		nOrdem   := aReturn[8]
	endif

	If	nLastKey == 27
		dDataBase := dBkpDataBase
		Return( NIL )
	Endif

	if nTipoRel == 2 // se nao for impressao em disco/spool
		SetDefault(aReturn,cString)

		If nLastKey == 27
			dDataBase := dBkpDataBase	
			Return( NIL )
		Endif
	endif

	//��������������������������������������������������������Ŀ
	//� Define o periodo de Apuracao, de acordo com MV_PAPONTA �
	//����������������������������������������������������������
	Private dPerIni := CTOD('  /  /  ')
	Private dPerFim := CTOD('  /  /  ')

	cPerPonto := GetMv("MV_PONMES",,)  //20160715/20160814  
	dPerIni   := StoD(SubStr(cPerPonto,1,8))
	dPerFim   := StoD(SubStr(cPerPonto,10,8))

	if type("dPerIni") <> 'D' .Or. type("dPerFim")  <> 'D'

		MsgInfo("Inconsist�ncia no parametro MV_PONMES","MV_PONMES")
		dDataBase := dBkpDataBase	
		Return( NIL )	

	endif

	// Diego - 22/08/2016 - n�o limitar, tratado para outro periodos
	//	If !PerAponta(@dPerIni,@dPerFim)
	//		dDataBase := dBkpDataBase
	//		Return( NIL )
	//	Endif

	//-- Limita as datas iniciais e finais entre dPerIni e dPerFim
	//	dDataIni := If(dDataIni<dPerIni,dPerIni,dDataIni)
	//	dDataFim := If(dDataFim>dPerFim,dPerFim,dDataFim)
	// Diego - 22/08/2016 - n�o limitar, tratado para outro periodos


	cCabec := STR0001  // 'Divergencias nas Marcacoes'

	Titulo := OemToAnsi(cCabec)

	if lJob //caso seja job
		PO040Imp(.F.,wnRel,cString,lJob,cRespCC,cNomeResp)
	else
		RptStatus({|lEnd| PO040Imp(@lEnd,wnRel,cString,lJob,cRespCC,cNomeResp)},Titulo)
	endif

	dDataBase := dBkpDataBase
Return( NIL )

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������Ŀ��
���Fun��o    � PO040Imp � Autor � R.H. - J. Ricardo     � Data � 10.04.96 ���
�������������������������������������������������������������������������Ĵ��
���Descri��o � Divergencia nas Marcac�es                                  ���
�������������������������������������������������������������������������Ĵ��
���Sintaxe e � PO040Imp(lEnd,wnRel,cString)                               ���
�������������������������������������������������������������������������Ĵ��
���Parametros� lEnd        - A��o do Codelock                             ���
���          � wnRel       - T�tulo do relat�rio                          ���
���          � cString     - Mensagem                                     ���
�������������������������������������������������������������������������Ĵ��
��� Uso      � Gen�rico                                                   ���
��������������������������������������������������������������������������ٱ�
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������*/
Static Function PO040Imp(lEnd,WnRel,cString,lJob,cRespCC,cNomeResp)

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
	Local cOcoCCO := ''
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
	Local aDet := { StoD('')/*data*/ ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ;
	' '/*motivo1*/, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/, /*qtde. horas extras*/ 0}
	Local aMotivo    := {}
	Local aTurnos    := {}
	Local aHENA      := {}
	Local aIntervalo := {}
	Local aSiglaMarc := {}
	Local aAreaAtual  := {}

	* L�gico
	Local lCabec     := .F.
	Local lCabecCC   := .F.
	Local lIntMaior	 := .F.
	Local lIntMenor  := .F.
	* N�m�rico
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
	Local nTolIntMenor := 60
	Local nTolIntMaior := 90
	Local nTotHE     := 0
	Local nHoras     := 0
	Local nHorasNot  := 0
	Local nHrSaidaDiaAnterior := 0
	
	Local nGw := 1
	
	Private aTipoFalta := {}
	Private cFilAnte   := ''
	Private cTnoAnt    := ''
	Private cCcAnt     := ''
	Private aDadosPlan := {}
	Private cCCAtual   := ''

	Default lJob	   := .F.
	Default cRespCC    := ''
	Default cNomeResp  := ''

	if ! lJob // estava perdendo o valor
		CcDe     := MV_PAR03
		CcAte    := MV_PAR04  
	else
		CcDe     := ccDJob
		CcAte    := ccAJob  
	endif

	TabMarc('SPJ',@aSiglaMarc)

	if nTipoRel == 3 // Se envio por e-mail
		nOrdem := 9  // Ordena por Centro de Custos
	endif

	dbSelectArea('SRA')
	dbGoTop()
	dbSetOrder(nOrdem)
	If nOrdem == 1      // Matricula
		dbSeek(cFilDe + MatDe,.T.)
		cInicio := 'SRA->RA_FILIAL + SRA->RA_MAT'
		cFim    := cFilAte + MatAte
	ElseIf nOrdem == 2  // CC + Matricula
		dbSeek(cFilDe + CcDe + MatDe,.T.)
		cInicio := 'SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT'
		cFim    := cFilAte + CcAte + MatAte
	ElseIf nOrdem == 3 // Nome + Matricula
		dbSeek(cFilDe + NomDe + MatDe,.T.)
		cInicio := 'SRA->RA_FILIAL + SRA->RA_NOME + SRA->RA_MAT'
		cFim    := cFilAte + NomAte + MatAte
	ElseIf nOrdem == 4 // Turno
		dbSeek(cFilDe + TurDe,.T.)
		cInicio := 'SRA->RA_FILIAL + SRA->RA_TNOTRAB'
		cFim    := cFilAte + TurAte
	ElseIf nOrdem == 5 // CC + Nome
		dbSetOrder(8)
		dbSeek(cFilDe + CcDe + NomDe,.T.)
		cInicio  := 'SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_NOME'
		cFim     := cFilAte + CcAte + NomAte
	ElseIf nOrdem == 6 // Depto + Matricua
		dbSetOrder(21)
		dbSeek(cFilDe + cDeptoDe + MatDe,.T.)
		cInicio  := 'SRA->RA_FILIAL + SRA->RA_DEPTO + SRA->RA_MAT'
		cFim     := cFilAte + cDeptoAte + MatAte
	ElseIf nOrdem == 7 // Depto + Nome
		dbSetOrder(22)
		dbSeek(cFilDe + cDeptoDe + NomDe,.T.)
		cInicio  := 'SRA->RA_FILIAL + SRA->RA_DEPTO + SRA->RA_NOME'
		cFim     := cFilAte + cDeptoAte + NomAte
	ElseIf nOrdem == 8 // Filial + C. Custos + Depto + Nome
		If !dbOrderNickName("FILCCDEPTO")
			MsgBox("Indice nao encontrado (FILCCDEPTO)")
			return .F.
		Else
			dbSeek(cFilDe + CcDe +cDeptoDe + NomDe,.T.)
			cInicio  := 'SRA->RA_FILIAL + SRA->RA_CC+ SRA->RA_DEPTO + SRA->RA_NOME'
			cFim     := cFilAte + CcAte + cDeptoAte + NomAte
		Endif
	ElseIf nOrdem == 9 // C. Custo + Depto + Nome
		If !dbOrderNickName("CCUSTODEPT")
			MsgBox("Indice nao encontrado (CCUSTODEPT)")
			return .F.
		Else
			dbSeek(CcDe + cDeptoDe + NomDe,.T.)
			cInicio  := 'SRA->RA_CC + SRA->RA_DEPTO + SRA->RA_NOME'
			cFim     := CcAte + cDeptoAte + NomAte
		Endif
	Endif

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


	// Carrega tipos de faltas
	aTipoFalta := {}
	cKey  := xFilial("SP9")
	DbSelectArea("SP9")
	SP9->(DbSetOrder(1))
	SP9->(DbGoTop())
	If SP9->(DbSeek(cKey))
		While !SP9->(Eof()) .And. SP9->P9_FILIAL  == cKey
			if AllTrim(SP9->P9_CLASEV) == '02'
				aAdd(aTipoFalta, SP9->P9_CODIGO) // Faltas
			endif
			SP9->(dbSkip())
		EndDo
	EndIf

	RestArea(aAreaAtual)

	/* Diego - 21/08/2015 - tratado para exibir todos os tipos de horas extras
	//-- Carrega C�digos de Hora Extra N�o Autorizada
	cKey  := ''
	aHENA := {}
	If SP4->(dbSeek(fFilFunc('SP4') + Space(Len(SRA->RA_TNOTRAB)), .F.)) .Or. ;
	SP4->(dbSeek(fFilFunc('SP4') + SRA->RA_TNOTRAB, .F.)) .Or. ;
	SP4->(dbSeek(Space(Len(SRA->RA_FILIAL)) + SRA->RA_TNOTRAB, .F.)) .Or. ;
	SP4->(dbSeek(Space(Len(SRA->RA_FILIAL)) + Space(Len(SRA->RA_TNOTRAB)), .F.))
	cKey := SP4->P4_FILIAL + SP4->P4_TURNO
			While !SP4->(Eof()) .And. SP4->P4_FILIAL + SP4->P4_TURNO == cKey
			If Len(aHena) == 0 .Or. aScan(aHENA, SP4->P4_CODNAUT) == 0
	aAdd(aHENA, SP4->P4_CODNAUT)
			EndIf
	SP4->(dbSkip())
		EndDo
	EndIf
	*/
	if !lJob
		SetRegua(SRA->(RecCount()))
	endif

	While SRA->(!Eof()) .And. &cInicio <= cFim

		if !lJob
			IncRegua()
		endif

		//-- Cancela, caso pressionado ALT+A
		If lEnd
			Impr(cCancela,'C')
			Exit
		EndIF

		//��������������������������������������������������������������Ŀ
		//� Consiste controle de acessos e filiais validas               �
		//����������������������������������������������������������������
		//	If SRA->( !(RA_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRA) )   	fValidFil() nao retorna filial quando Scheduler

		//��������������������������������������������������������������Ŀ
		//� Verifica situacao do Funcionario.                            �
		//����������������������������������������������������������������
		if !(SRA->RA_SITFOLH $ cSit ) .Or. ( lJob .And. !Empty(SRA->RA_DEMISSA) )
			dbSelectArea( "SRA" )
			SRA->(dbSkip())
			Loop
		EndIf

		//��������������������������������������������������������������Ŀ
		//� Verifica categoria do Funcionario.                           �
		//����������������������������������������������������������������
		if !(SRA->RA_CATFUNC $ cCat )
			dbSelectArea( "SRA" )
			SRA->(dbSkip())
			Loop
		EndIf

		If SRA->( !(RA_FILIAL >= cFilDe .And. RA_FILIAL <= cFilAte) .Or. !Eval(cAcessaSRA) )
			fCabTotal()
			Loop
		EndIf

		//��������������������������������������������������������������Ŀ
		//� Consiste Parametrizacao do Intervalo de Impressao            �
		//����������������������������������������������������������������
		If (SRA->RA_DEMISSA < dDataIni .And. !Empty(SRA->RA_DEMISSA)) .Or. ;
				(SRA->RA_TNOTRAB < TurDe) .Or. (SRA->RA_TNOTRAB > TurAte) .Or. ;
				(SRA->RA_NOME < NomDe) .Or. (SRA->RA_NOME > NomAte) .Or. ;
				(SRA->RA_MAT < MatDe) .Or. (SRA->RA_MAT > MatAte) .Or. ;
				(SRA->RA_CC < CcDe) .Or. (SRA->RA_CC > CCAte) .Or. ;
				(SRA->RA_DEPTO < cDeptoDe) .Or. (SRA->RA_DEPTO > cDeptoAte)

			fCabTotal()
			Loop
		Endif

		//-- Processa a Quebra de Filial
		If SRA->RA_FILIAL != cFilAnte
			//--Somente "Zera" as veriaveis se jah houve impressao anterior
			//-- Pois existe tratamento posterior em que eh verificado se algumas dessas
			//-- variaveis estao em branco para nao pular pagina se ainda nao foi nada impresso
			If !Empty(cTnoAnt)
				cTnoAnt := Replicate("�", GetSx3Cache("RA_TNOTRAB", "X3_TAMANHO"))
				cSeqAnt := Replicate("�", GetSx3Cache("RA_SEQTURN", "X3_TAMANHO"))
				cCcAnt  := Replicate("!", GetSx3Cache("RA_CC", "X3_TAMANHO"))
			Endif
			/* Diego - 21/08/2015 - tratado para exibir todos os tipos de horas extras
			//-- Carrega C�digos de Hora Extra N�o Autorizada (Filial)
			cKey  := ''
			If SP4->(dbSeek(SRA->RA_FILIAL + SRA->RA_TNOTRAB, .F.)) .Or. ;
			SP4->(dbSeek(SRA->RA_FILIAL, .F.))
			aHENA := {}
			cKey  := SP4->P4_FILIAL + SP4->P4_TURNO
					While !SP4->(Eof()) .And. SP4->P4_FILIAL + SP4->P4_TURNO == cKey
					If Len(aHena) == 0 .Or. aScan(aHENA, SP4->P4_CODNAUT) == 0
			aAdd(aHENA, SP4->P4_CODNAUT)
					EndIf
			SP4->(dbSkip())
				EndDo
			EndIf                               //MV_DIVTINT
			*/
			nTolIntMenor := __Min2Hrs( mv_par24 )   //-- Minutos para Tolerancia de Intervalo Menor que o programado
			nTolIntMaior := __Min2Hrs( mv_par25 )   //-- Minutos para Tolerancia de Intervalo Maior que o programado
		Endif

		//-- Processa a Quebra de Turno
		If cTnoAnt+cSeqAnt # SRA->RA_TNOTRAB+SRA->RA_SEQTURN
			If !Empty(cTnoAnt)
				cTnoAnt := Replicate("�", GetSx3Cache("RA_TNOTRAB", "X3_TAMANHO"))
			Endif

			/* Diego - 21/08/2015 - tratado para exibir todos os tipos de horas extras
			//-- Carrega C�digos de Hora Extra N�o Autorizada (Turno)
			cKey  := ''
			If SP4->(dbSeek(SRA->RA_FILIAL + SRA->RA_TNOTRAB, .F.)) .Or. ;
			SP4->(dbSeek(Space(Len(SRA->RA_FILIAL)) + SRA->RA_TNOTRAB, .F.))
			aHENA := {}
			cKey  := SP4->P4_FILIAL + SP4->P4_TURNO
					While !SP4->(Eof()) .And. SP4->P4_FILIAL + SP4->P4_TURNO == cKey
					If Len(aHena) == 0 .Or. aScan(aHENA, SP4->P4_CODNAUT) == 0
			aAdd(aHENA, SP4->P4_CODNAUT)
					EndIf
			SP4->(dbSkip())
				EndDo
			EndIf
			*/
			cSeqAnt    := SRA->RA_SEQTURN
		Endif

		DbSelectArea("ZPO")
		ZPO->(DbSetOrder(1))
		ZPO->(DbSeek( xFilial("ZPO") + DtoS(dDataIni) , .T. ) )
		if ! ZPO->(EOF())
			if dDataIni < ZPO->ZPO_DATAIN // N�o foi informado periodo exato, o seek esta no proximo
				ZPO->(DbSkip(-1))
			endif

		else

			if lJob
				conout("Data inicio e fim invalidas! Informe um periodo do ponto valido.")

			else
				MsgInfo("Data inicio e fim invalidas! Informe um periodo do ponto valido.","PARAMETROS INVALIDOS - ZPO")
			endif

			return( NIL )

		Endif

		// Obtem a data do periodo de apontamento da datafim
		xBkpDtBase := dDataBase
		dxIni	:= StoD('')
		dxFim  := StoD('')
		dDataBase := dDataFim
		PerAponta(@dxIni,@dxFim)
		dDataBase := xBkpDtBase

		While ! ZPO->( EOF() ) .And. dxFim >= ZPO->ZPO_DATAFI

			aMarcacoes := {}
			aTabCalend := {}
			aTurnos    := {}

			If ZPO->ZPO_DATAIN >= dPerIni .And. ZPO->ZPO_DATAFI <= dPerFim // Periodo do ponto em aberto
				lAcumulado := .F.
				//-- Carrega as Marcacoes do Periodo
				If !U_gwMarcacoes( @aMarcacoes		,;	//Marcacoes dos Funcionarios
					@aTabCalend		,;	//Calendario de Marcacoes
					@aTabPadrao		,;	//Tabela Padrao
					@aTurnos		,;	//Turnos de Trabalho
					ZPO->ZPO_DATAIN ,;	//Periodo Inicial
					ZPO->ZPO_DATAFI	,;	//Periodo Final
					SRA->RA_FILIAL	,;	//Filial
					SRA->RA_MAT		,;	//Matricula
					SRA->RA_TNOTRAB	,;	//Turno
					SRA->RA_SEQTURN	,;	//Sequencia de Turno
					SRA->RA_CC		,;	//Centro de Custo
					"SP8"			,;	//Alias para Carga das Marcacoes
					.F.    			,;	//Se carrega Recno em aMarcacoes
					.T.      		,;	//Se considera Apenas Ordenadas
					.T. 			,;	//Se Verifica as Folgas Automaticas
					.F.    			 ;	//Se Grava Evento de Folga Automatica Periodo Anterior
					)
					fCabTotal()
					Loop
				EndIf

			else
				lAcumulado := .T.

				if !U_gwMarcacoes( ;
						@aMarcacoes		,;	//01 -> Marcacoes dos Funcionarios
					@aTabCalend		,;	//02 -> Calendario de Marcacoes
					@aTabPadrao		,;	//03 -> Tabela Padrao
					@aTurnos		,;	//04 -> Turnos de Trabalho
					ZPO->ZPO_DATAIN ,;	//05 -> Periodo Inicial
					ZPO->ZPO_DATAFI	,;	//06 -> Periodo Final
					SRA->RA_FILIAL	,;	//07 -> Filial
					SRA->RA_MAT		,;	//08 -> Matricula
					SRA->RA_TNOTRAB	,;	//09 -> Turno
					SRA->RA_SEQTURN	,;	//10 -> Sequencia de Turno
					SRA->RA_CC		,;	//11 -> Centro de Custo
					iif(ZPO->ZPO_DATAIN >= dPerFim,"SP8","SPG") ,;	//12 -> Alias para Carga das Marcacoes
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
					fCabTotal()
					Loop
				EndIf

			endif


			aNewMarc := {}
			nLenMarc := Len( aMarcacoes )
			For nX := 1 To nLenMarc
				IF ( cOrdem := aMarcacoes[ nX , 03 ] ) == "ZZ"
					Loop
				EndIF
				aAdd( aNewMarc , {} )
				For nY := nX To nLenMarc
					IF aMarcacoes[ nY , 03 ] == cOrdem .and. aMarcacoes[ nY , 03 ] != "ZZ"
						aAdd( aNewMarc[Len(aNewMarc)] , aClone( aMarcacoes[ nY ] ) )
						aMarcacoes[ nY , 03 ] := "ZZ"
					Else
						Exit
					EndIF
				Next nY
			Next nX

			aMarcacoes := aClone( aNewMarc )

			//-- Monta o Array aImp com as ocorr�ncias do per�odo
			aImp := {}
			aDet := { StoD('')/*data*/ ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ;
				' '/*motivo1*/, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/, /*qtde. horas extras*/ 0}

			nLenMarc := Len(aMarcacoes)
			nLenCalend:=Len(aTabCalend)

			//-- MSG Faltas em data antes da primeira marcacao
			If lFaltas .And. Len(aTipoFalta) > 0 .And. Len(aMarcacoes) > 0
				dDtAux := dDataIni
				While dDtAux < aMarcacoes[1, 1, 1]

					// Limita as marcaoes do filtro de datas nos parametros
					if dDtAux < dDataIni .Or. dDtAux > dDataFim
						dDataDiaAnterior := dDtAux
						dDtAux++
						Loop
					endif

					//-- Limita as Marcacoes ao Periodo Solicitado
					dDataOk := If( ( nPos1Ex := aScan(aTabCalend, { |x| x[4] == '1E' .And. x[1] == dDtAux }) ) > 0, aTabCalend[nPos1Ex,1], dDtAux)
					If Abs(dDtAux - dDataOk) > 2  .OR. ;
							(Abs(dDtAux - dDataOk) <= 2 .And. dDataOk < ZPO->ZPO_DATAIN) .Or. ;
							(Abs(dDtAux - dDataOk) <= 2 .And. dDataOk > ZPO->ZPO_DATAFI)
						dDataDiaAnterior := dDtAux
						dDtAux++
						Loop
					EndIf

					//--Se Existe Calendario para a Ordem Obtem Numero de Marcacoes Possiveis
					If nPos1Ex > 0

						For nGw := 1 to Len(aTipoFalta)

							gdFalta := .F.

							DbSelectArea("SP9")
							SP9->(DbSetOrder(1))
							if SP9->(DbSeek(xFilial("SP9")+aTipoFalta[nGw]))
								cDescFalta := AllTrim(SP9->P9_DESC)
							ELSE
								cDescFalta := ''
							endif

							if lAcumulado
								If SPH->(dbSeek(fFilFunc('SPH')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dDtAux), .F.))
									gdFalta := .T.
									gdAbono := SPH->PH_ABONO
								endif
							else
								If SPC->(dbSeek(fFilFunc('SPC')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dDtAux), .F.))
									gdFalta := .T.
									cOcoCCO = SPC->PC_XOCORRE
									gdAbono := SPC->PC_ABONO
								EndIf
							endif

							if gdFalta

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

								if !Empty(gdAbono)
									DbSelectArea("SP6")
									SP6->(DbSetOrder(1))



									If SP6->(DbSeek(xFilial("SP6")+gdAbono,.F.))
										if SP6->P6_ABHORAS == 'S'
											dDataDiaAnterior := dDtAux
											aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
												SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
												dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
												'** '+cDescFalta+'. Horas abonadas por '+AllTrim(SP6->P6_DESC), ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
										Else
											dDataDiaAnterior := dDtAux
											aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
												SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
												dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
												'** '+cDescFalta+'. Horas n�o abonadas devido '+AllTrim(SP6->P6_DESC), ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
										endif
									Else
										dDataDiaAnterior := dDtAux
										aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
											SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
											dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
											'** '+cDescFalta, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
									EndIf
								Else
									dDataDiaAnterior := dDtAux
									aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
										SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
										dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
										'** '+cDescFalta, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
								EndIf
								Exit

							endif

						Next nGw
					Endif
					dDtAux++
				End
			EndIf

			For nX := 1 to nLenMarc
				dData  := aMarcacoes[nX, 1, 1]
				cOrdem := aMarcacoes[nX, 1, 3]

				// Limita as marcaoes do filtro de datas nos parametros
				if dData < dDataIni .Or. dData > dDataFim
					Loop
				endif

				//-- Limita as Marcacoes ao Periodo Solicitado
				dDataOk := If( ( nPos1E := aScan(aTabCalend, { |x| x[2] == cOrdem .And. x[4] == '1E' }) ) > 0, aTabCalend[nPos1E,1], dData)
				If Abs(dData - dDataOk) > 2  .OR. ;
						(Abs(dData - dDataOk) <= 2 .And. dDataOk < ZPO->ZPO_DATAIN) .Or. ;
						(Abs(dData - dDataOk) <= 2 .And. dDataOk > ZPO->ZPO_DATAFI)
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
				cOcoCCO := ''

				If nPos1E == 0
					aAdd(aMotivo, STR0015 ) // '** Nao existe Calendario           '
				EndIf

				//-- MSG Faltas com marcacao na SP8
				If lFaltas .And. Len(aTipoFalta) > 0  .And. Len(aMarcacoes) > 0

					// Diego Bueno - 23/03/2016 - caso a data do dia anterior NAO haja marca��es, verificar FALTAS
					if !Empty(dDataDiaAnterior) .And. (dData - 1) <> dDataDiaAnterior

						dDtVerificar := dDataDiaAnterior

						While dDtVerificar < dData
							fVerFaltas(dDtVerificar)
							dDtVerificar++
						End

					endif

					fVerFaltas(dData)

				EndIf

				// Diego Bueno - 21/08/2015 - caso a data do dia anterior haja marca��es, verificar Interjornada
				if (dData - 1) == dDataDiaAnterior
					if nHrSaidaDiaAnterior > 0

						aAux := {}
						For nZ := 1 to Len(aMarcacoes[nX])
							aAdd(aAux, aMarcacoes[nX, nZ, 2])
						Next nZ

						//			fCalHoras(dData,aAux[1],dDataDiaAnterior,nHrSaidaDiaAnterior,@nHoras,@nHorasNot,.F.)

						nHoras := 0

						CalcHours(  dData		,;	 			//01 -> Data 1
						aAux[1]		,;  			//02 -> Hora 1
						dDataDiaAnterior,;			//03 -> Data 2
						nHrSaidaDiaAnterior	,;		//04 -> Hora 2
						@nHoras 				,;	//05 -> <@>Horas Normais Apontadas
						NIL						,;	//06 -> <@>Horas Noturnas Apontadas
						.F.						;	//07 -> Apontar Horas Noturnas
						)

						if nHoras < 11
							aAdd(aMotivo, '** Interjornada. Apenas '+StrZero(nHoras, 5, 2) + ' hs de intervado entre '+DtoC(dDataDiaAnterior)+' e '+DtoC(dData) )
						endif
					endif

				EndIf


				nTotalDeHoras := 0
				For nZ := 1 to (Len(aMarcacoes[nX]) - 1 )

					nTotalDeHoras := SomaHoras(nTotalDeHoras,  SubHoras( aMarcacoes[nX, nZ + 1 , 2] , aMarcacoes[nX, nZ, 2] ) )

				Next nZ

				if Posicione("SRJ",1 , xFilial("SRJ") + SRA->RA_CODFUNC, "RJ_XNIVEL" ) $ '7/8' // Checa se estagiario acima de 6 horas por dia

					if nTotalDeHoras > 6 + GetMV("MV_XTOLEST",,0.1)
						aAdd(aMotivo, "** Estagiario com mais de 6 horas trabalhada" )
					endif

				elseif nTotalDeHoras > 6 .And. Len(aMarcacoes[nX]) == 2 // Colaboradores sem intervalo - qualitor 22441
					aAdd(aMotivo, "** Colaborador trabalhou sem intervalo almoco/descanco" )
				endif

				//-- MSG n�mero de Marca��es
				If lNMarc .And. ! ( Posicione("SRJ",1 , xFilial("SRJ") + SRA->RA_CODFUNC, "RJ_XNIVEL" ) $ '7/8' ) // Qualitor: 27704-Estagiario ou menos aprendiz
					//-- Marca��es Impares
					If Len(aMarcacoes[nX])%2 > 0
						aAdd(aMotivo, STR0016 ) // '** Numero de Marcacoes Impar       '
					EndIf

					//-- Menos ou Mais marca��es que o programado
					If Len(aMarcacoes[nX]) < nQuant
						aAdd(aMotivo, STR0017 ) // '** Menos Marcacoes que o Programado'
					ElseIf Len(aMarcacoes[nX]) > nQuant .And. nQuant > 0
						aAdd(aMotivo, STR0018 ) // '** Mais Marcacoes que o Programado '
					EndIf
				EndIf

				//-- MSG Hora Extra n�o autorizada
				If lHExtr .And. Len(aHENA) > 0
					For nY := 1 to Len(aHENA)
						If SPC->(dbSeek(fFilFunc('SPC')+SRA->RA_MAT+aHENA[nY]+DtoS(dData), .F.))
							cOcoCCO = SPC->PC_XOCORRE
							if SPC->PC_QUANTC > nQtdMinHE
								// aAdd(aMotivo, '** Hora Extra realizada acima de '+AllTrim(Str(nQtdMinHE))+' horas do limite definido.' )
								aAdd(aMotivo, '** Hora Extra realizada acima do limite definido.' )
								nTotHE := SomaHoras(nTotHE ,SPC->PC_QUANTC)
								//	elseif SPC->PC_QUANTC > 1 .and. SPC->PC_QUANTC < nQtdMinHE
								//		aAdd(aMotivo, '** Hora Extra realizada entre 1  e '+AllTrim(Str(nQtdMinHE))+' horas do limite definido.' )
								//		nTotHE := SomaHoras(nTotHE ,SPC->PC_QUANTC)
								//						aAdd(aMotivo, STR0019 ) // '** Hora Extra Nao Autorizada       '
							endif
							Exit
						EndIf
					Next nY
				EndIf

				//-- MSG Intervalo
				If lInter
					//-- Intervalo Menor ou Maior que o Programado
					nW := 0
					For nW := 1 To Len(aIntervalo)
						nIntReal := 0
						nIntProg := 0
						nHrReal	 := 0
						//-- Obtem o numero de horas/minutos de intervalo

						//-- Localiza o numero da posicao da marcacao pela sigla.
						nPosInt := Ascan(aSiglaMarc, { |x| x == aIntervalo[nW,2] })

						lIntMaior:=lIntMenor:= .F.
						If nPosInt+1 <= Len(aMarcacoes[nX])

							//					If  Empty(nTolInt)
							//					if ( nTolIntMenor == 0 .Or. nTolIntMaoir == 0 )

							nIntReal := fDHtoNS(aMarcacoes[nX, nPosInt+1, 1], aMarcacoes[nX, nPosInt+1, 2]) - fDHtoNS(aMarcacoes[nX, nPosInt, 1], aMarcacoes[nX, nPosInt, 2])
							nIntProg := fDhToNs(,aIntervalo[nW,1])

							if nTolIntMenor == 0
								lIntMenor:= (nIntReal) < (nIntProg)
							endif

							if nTolIntMaior == 0
								lIntMaior:=	(nIntReal) > (nIntProg)
							endif

							//                    Else

							CalcHours(  aMarcacoes[nX, nPosInt+1, 1]		,;	//01 -> Data 1
							aMarcacoes[nX, nPosInt+1, 2]		,;	//02 -> Hora 1
							aMarcacoes[nX, nPosInt, 1]			,;	//03 -> Data 2
							aMarcacoes[nX, nPosInt, 2]			,;	//04 -> Hora 2
							@nHrReal							,;	//05 -> <@>Horas Normais Apontadas
							NIL									,;	//06 -> <@>Horas Noturnas Apontadas
							.F.									;	//07 -> Apontar Horas Noturnas
							)
							If nHrReal > SomaHoras(aIntervalo[nW,1],nTolIntMaior)
								lIntMaior:=.T.
							ElseIf aIntervalo[nW,1] > SomaHoras(nHrReal,nTolIntMenor)
								lIntMenor:=.T.
							Endif
							//					Endif

						Endif

						If lIntMenor
							//aAdd(aMotivo, '** Intrajornada. '+Trim(Str(nW,2))+'o.'+STR0020) // ' Intervalo Menor que o Programado'
							aAdd(aMotivo, '** Intrajornada. '+Trim(Str(nW,2))+'o.** Hora Extra realizada menor que 01 hora do limite definido .') // ' Intervalo Menor que o Programado'
						ElseIf   lIntMaior
							aAdd(aMotivo, '** '+Trim(Str(nW,2))+'o.**Intervalo Maior que o Programado.')
						EndIf
					Next nW
				EndIf

				//-- MSG Situacao do Funcionario
				If lSitFu
					//-- Marca��es Anteriores a Admiss�o ou Posteriores a Demiss�o
					If !Empty(SRA->RA_ADMISSA) .And. dData < SRA->RA_ADMISSA
						aAdd(aMotivo, STR0022 ) // '** Marcacoes antes da Admisssao    '
					ElseIf !Empty(SRA->RA_DEMISSA) .And. dData > SRA->RA_DEMISSA
						aAdd(aMotivo, STR0023 ) // '** Marcacoes apos Demissao         '
					EndIf

					//-- Marcacoes durante Ferias ou Afastamentos
					If nPos1E > 0 .And. fAfasta( SRA->RA_FILIAL,SRA->RA_Mat,dData,@dDtafas,@dDtRet,@cTipAfas) .And. aTabCalend[nPos1E,10] # 'E'
						If cTipAfas == 'F'
							aAdd(aMotivo, STR0024 ) // '** Marcacoes durante as Ferias     '
						Else
							aAdd(aMotivo, STR0025 ) // '** Marcacoes durante Afastamento   '
						EndIf
					EndIf
				EndIf

				If Len(aMotivo) > 0

					aDet := { StoD('')/*data*/ ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ;
						' '/*motivo1*/, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/, /*qtde. horas extras*/ 0}

					aDet[1]  := dData
					aDet[18] := StrZero(nTotHE, 5, 2)

					cDet := Subs(Dtos(dData),7,2)+'/' + Subs(Dtos(dData),5,2) + Space(2)
					For nZ := 1 to Len(aMarcacoes[nX])
						cDet 	 	+= StrZero(aMarcacoes[nX, nZ, 2], 5, 2) + Space(1)
						aDet[nZ+1]  := StrZero(aMarcacoes[nX, nZ, 2], 5, 2)
					Next nZ
					cDet 	:= If(Len(cDet)>=87,Left(cDet,87),cDet+Space(87-Len(cDet)))
					aAdd(aImp, cDet)

					For nZ := 1 to Len(aMotivo)
						aDet[ 7 + nZ] := aMotivo[nZ]
						If nZ == 1
							aImp[Len(aImp)] += aMotivo[nZ]
						Else
							aAdd(aImp, Space(87) + aMotivo[nZ])
						EndIf
					Next nZ

					if nTipoRel == 1 .Or. nTipoRel == 3 // Tipo de impressao Planilha ou e-mail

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
						dDataDiaAnterior := dData
						aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
							SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
							aDet[1],aDet[2],aDet[3],aDet[4],aDet[5],aDet[6],aDet[7],aDet[18],aDet[8],aDet[9],aDet[10],aDet[11],aDet[12],aDet[13],;
							aDet[14],aDet[15],aDet[16],aDet[17],;
							cOcoCCO})

					endif

				EndIf

				dDataDiaAnterior := dData

				aAux := {}
				For nZ := 1 to Len(aMarcacoes[nX])
					aAdd(aAux, aMarcacoes[nX, nZ, 2])
				Next nZ

				if Len(aAux) > 0
					nHrSaidaDiaAnterior := aAux[Len(aAux)]
				else
					nHrSaidaDiaAnterior := 0
				endif

			Next nX

			//-- MSG Faltas em data depois da ulitma marcacao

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


			If lFaltas .And. Len(aTipoFalta) > 0 .and. Len(aMarcacoes) > 0

				cOcoCCO = ''
				cMotivo	:= ''
				dDtAux  := aMarcacoes[nLenMarc, 1, 1]

				While dDtAux <= dDataFim

					// Limita as marcaoes do filtro de datas nos parametros
					if dDtAux < dDataIni .Or. dDtAux > dDataFim
						dDataDiaAnterior := dDtAux
						dDtAux++
						Loop
					endif

					//-- Limita as Marcacoes ao Periodo Solicitado
					dDataOk := If( ( nPos1Ex := aScan(aTabCalend, { |x| x[4] == '1E' .And. x[1] == dDtAux }) ) > 0, aTabCalend[nPos1Ex,1], dDtAux)
					If Abs(dDtAux - dDataOk) > 2  .OR. ;
							(Abs(dDtAux - dDataOk) <= 2 .And. dDataOk < ZPO->ZPO_DATAIN) .Or. ;
							(Abs(dDtAux - dDataOk) <= 2 .And. dDataOk > ZPO->ZPO_DATAFI)
						dDataDiaAnterior := dDtAux
						dDtAux++
						Loop
					EndIf

					//--Se Existe Calendario para a Ordem Obtem Numero de Marcacoes Possiveis
					If nPos1Ex > 0

						For nGw := 1 to Len(aTipoFalta)
							gdFalta := .F.

							DbSelectArea("SP9")
							SP9->(DbSetOrder(1))
							if SP9->(DbSeek(xFilial("SP9")+aTipoFalta[nGw]))
								cDescFalta := AllTrim(SP9->P9_DESC)
							ELSE
								cDescFalta := ''
							endif

							if lAcumulado
								If SPH->(dbSeek(fFilFunc('SPH')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dDtAux), .F.))
									gdFalta := .T.
									gdAbono := SPH->PH_ABONO
								endif

							else
								//					If SPC->(dbSeek(fFilFunc('SPC')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dData), .F.))
								If SPC->(dbSeek(fFilFunc('SPC')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dDtAux), .F.))

									gdFalta := .T.
									cOcoCCO = SPC->PC_XOCORRE
									gdAbono := SPC->PC_ABONO


								EndIf

							endif

							if gdFalta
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

								if !Empty(gdAbono)
									DbSelectArea("SP6")
									SP6->(DbSetOrder(1))
									If SP6->(DbSeek(xFilial("SP6")+gdAbono,.F.))
										if SP6->P6_ABHORAS == 'S'
											dDataDiaAnterior := dDtAux
											aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
												SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
												dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
												'** '+cDescFalta+'. Horas abonadas por '+AllTrim(SP6->P6_DESC), ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
										Else
											dDataDiaAnterior := dDtAux
											aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
												SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
												dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
												'** '+cDescFalta+'. Horas n�o abonadas devido '+AllTrim(SP6->P6_DESC), ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
										endif
									Else
										dDataDiaAnterior := dDtAux
										aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
											SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
											dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
											'** '+cDescFalta, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
									EndIf
								Else
									dDataDiaAnterior := dDtAux
									aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
										SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
										dDtAux ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
										'** '+cDescFalta, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
								EndIf
								Exit
							endif

						Next nGw
					Endif
					dDtAux++
				End
			EndIf

			ZPO->(DbSkip())

		End

		if nTipoRel == 2
			//��������������������������������������������������������������Ŀ
			//� Imprime Funcionarios                                         �
			//����������������������������������������������������������������
			fImpFun(@aImp)
			fCabTotal()
		else

			dbSelectArea( "SRA" )
			SRA->(dbSkip())

			if nTipoRel == 3 .And. ( SRA->(EOF()) .Or. AllTRim(cCCAtual) <> AllTrim(SRA->RA_CC)   )// e-mail do dono do Centro de Custo

				if Len(aDadosPlan) > 0

					DbSelectArea("SZ6")
					SZ6->(DbSetOrder(1))
					if ! Empty(cCCAtual) .And. SZ6->(DbSeek(xFilial("SZ6") + cCCAtual  ))

						While ! SZ6->(EOF()) .And. xFilial("SZ6") + cCCAtual == SZ6->Z6_FILIAL + SZ6->Z6_CC

							cRespCC   := RetMailFunc( SZ6->Z6_USR )
							cNomeResp := AllTrim( SZ6->Z6_DESCUSR )

							if ! Empty(cRespCC)
								PO040Excel(aDadosPlan,cRespCC,cNomeResp)
							else
								MsgInfo("RPONR040: E-mail nao informado no cadastro do colaborador "+ SZ6->Z6_USR +" - "+AllTrim( SZ6->Z6_DESCUSR ) )
							endif

							SZ6->(DbSkip())

						End

					endif
				else
					MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")
				endif

				aDadosPlan := {}
				cRespCC    := ''
				cNomeResp  := ''
				cCCAtual   := SRA->RA_CC

				dbSelectArea( "SRA" )

			endif
		endif

	end

	IF nTipoRel == 2
		/*
		��������������������������������������������������������������Ŀ
		� Imprime o Rodape do Relatorio                                �
		����������������������������������������������������������������*/
		if lRoda
			IF Li < 58
				Li := 58
			EndIF
			Impr("","F")
		EndIF

		/*
		��������������������������������������������������������������Ŀ
		� T�rmino do Relat�rio                                         �
		����������������������������������������������������������������*/
		Set Device To Screen
		If aReturn[5] == 1
			Set Printer To
			Commit
			OurSpool(wnrel)
		Endif
		MS_FLUSH()

	elseif nTipoRel == 1      // Planilha o
		if Len(aDadosPlan) > 0
			PO040Excel(@aDadosPlan,cRespCC,cNomeResp)
		else
			MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")
		endif

	elseif  nTipoRel == 3      //  email

		dbSelectArea( "SRA" )
		if nTipoRel == 3 .And. ( SRA->(EOF()) .Or. AllTRim(cCCAtual) <> AllTrim(SRA->RA_CC)   )// e-mail do dono do Centro de Custo

			if Len(aDadosPlan) > 0

				DbSelectArea("SZ6")
				SZ6->(DbSetOrder(1))
				if !Empty(cCCAtual) .And. SZ6->(DbSeek(xFilial("SZ6") + cCCAtual  ))

					While ! SZ6->(EOF()) .And. xFilial("SZ6") + cCCAtual == SZ6->Z6_FILIAL + SZ6->Z6_CC

						cRespCC   := RetMailFunc( SZ6->Z6_USR )
						cNomeResp := AllTrim( SZ6->Z6_DESCUSR ) 

						if !Empty(cRespCC)
							PO040Excel(aDadosPlan,cRespCC,cNomeResp)
						else
							MsgInfo("RPONR040: E-mail nao informado no cadastro do colaborador "+ SZ6->Z6_USR +" - "+AllTrim( SZ6->Z6_DESCUSR ) )
						endif

						cRespCC    := ''
						cNomeResp  := ''

						SZ6->(DbSkip())

					End

				endif
			else
				MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")
			endif

			aDadosPlan := {}
			cRespCC    := ''
			cNomeResp  := '' 
			cCCAtual   := SRA->RA_CC
			dbSelectArea( "SRA" )

		endif

	endif

	Return( NIL )

	*---------------------------*
Static Function fCabTotal()
	*---------------------------*
	dbSelectArea( "SRA" )
	dbSkip()

	nPagAtu := ContFl

Return( NIL )



//*-------------------------------------------*
// Imprime um Funcionario e Executa Quebras
//*-------------------------------------------*
Static Function fImpFun(aFun)

	If	Len(aFun) == 0
		Return( NIL )
	Endif

	If cCcAnt != SRA->RA_CC .And. SRA->( !Eof() ) .And. (nOrdem == 2 .Or. nOrdem == 5)	// Quebra p/ C.Custo
		fImprime({},2)
	Elseif cTnoAnt != SRA->RA_TNOTRAB .And. SRA->( !Eof() ) .And. nOrdem == 4			// Quebra p/ Turno
		fImprime({},4)
	ElseIf cFilAnte != SRA->RA_FILIAL .And. SRA->( !Eof() )								// Quebra p/ Filial
		fImprime({},3)
	Endif

	cFilAnte:= SRA->RA_FILIAL
	cCcAnt  := SRA->RA_CC
	cTnoAnt := SRA->RA_TNOTRAB

	fImprime(aFun,1)
	aFun := {}
	Return

	*-----------------------------------------------*
Static Function fImprime(aFun,nTipo)
	*-----------------------------------------------*
	// nTipo: 1- Funcionario
	//        2- Centro de Custo
	//        3- Filial
	//        4- Turno

	Local Det    := ""
	Local nPre   := 0

	If nTipo == 2	// Salta pagina a cada Centro de Custo
		If lCC .And. !Empty(cCcAnt)
			fPNR040Linha(2,,"P")
		Else
			fPNR040Linha(2)
		Endif
	ElseIf nTipo == 3	// Salta pagina a cada Filial
		If nOrdem == 2 .Or. nOrdem == 4 .Or. nOrdem == 5
			fPNR040Linha(nOrdem,,"P")
		Else
			fPNR040Linha(3,,"P")
		Endif
	ElseIf nTipo == 4	// Salta pagina a cada Filial
		fPNR040Linha(4)	// Imprime cabecalho do Turno
	Endif

	If nTipo == 1
		Det := STR0031 + SRA->RA_CHAPA+" "+STR0032+SRA->RA_MAT+" "+STR0033+SRA->RA_NOME+" " // "CHAPA: "###"MATR: "###"NOME: "
		fPNR040Linha(1,Det)
		For nPre := 1 to Len(aFun)
			If Li >= 58
				If nOrdem == 2	.Or. nOrdem == 4 .Or. nOrdem == 5 // - Centro de Custo ou Turno de Trab
					fPNR040Linha(nOrdem,,"P")
				Else
					fPNR040Linha(3,,"P")
				Endif
				Det := STR0031+SRA->RA_CHAPA+" "+STR0032+SRA->RA_MAT+" "+STR0033+SRA->RA_NOME+" "
				fPNR040Linha(1,Det)

			Endif
			fPNR040Linha(1,aFun[nPre])
		Next nPre
		IF Li < 58
			fPNR040Linha(1,Replicate("-",132))
		EndIF
	Endif

	Return( NIL )

	*-------------------------------------------*
Static Function fPNR040Linha(nTipo,Det,cPara)	// Imprime cabecalhos
	*-------------------------------------------*
	Local cDet:=""

	nTipo := If(nTipo==NIL,0,nTipo)
	cPara := If(cPara==Nil,"C",cPara)

	If nTipo == 1
		Impr(Det,"C")
		lRoda := .T.
	ElseIf nTipo > 0
		If nTipo == 2 .Or. nTipo == 5 .Or. nPagAtu <> ContFl
			cDet:= STR0027+SRA->RA_FILIAL+SPACE(1)+STR0029+SUBS(SRA->RA_CC+SPACE(20),1,20)+' - '+DescCc(SRA->RA_CC,SRA->RA_FILIAL,30)		//"Filial: "###"    C.C: "
		Elseif nTipo == 3 .Or. nPagAtu <> ContFl
			cDet:= STR0027+SRA->RA_FILIAL		//"Filial: "
		Elseif nTipo == 4 .Or. nPagAtu <> ContFl
			cDet:= STR0027+SRA->RA_FILIAL+SPACE(1)+STR0028+SRA->RA_TNOTRAB+' - '+FDescTno(SRA->RA_FILIAL,SRA->RA_TNOTRAB)		//"Filial: "###" Turno: "
		Endif
		Impr(cDet,cPara)
		Impr(Replicate("-",132),"C")
		lRoda := .T.
	Endif
	nPagAtu := ContFl

Return( NIL )

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������Ŀ��
���Fun��o    � PO040Excel � Autor � Diego Bueno          � Data � 15.07.15���
�������������������������������������������������������������������������Ĵ��
���Descri��o � Gera Planilha Excel ref. as marcacoes                      ���
�������������������������������������������������������������������������Ĵ��
���Sintaxe e � PO040Excel()                                               ���
�������������������������������������������������������������������������Ĵ��
���Parametros�                                                            ���
���          �                                                            ���
���          �                                                            ���
�������������������������������������������������������������������������Ĵ��
��� Uso      � RPONR040                                                   ���
��������������������������������������������������������������������������ٱ�
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������*/

Static Function PO040Excel(aDados,cTo,cNomeResp)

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
	Local cWorkSheet := "Diverg�ncias nas Marca��es em "+DtoC(Date())+" as "+Time()
	Local cTable     := "Diveng�ncias nas Marca��es"
	Local lTotalize  := .F.
	Local lPicture   := .F.
	Local nI 		 := 0     
	Local cEmailCC 	 := AllTrim(GetMV("MV_XPONR40",,"")) 

	Private cFi
	Default aDados   := {}
	Default cTo		 := ''   
	Default cNomeResp:= ''

	_aHeadXls := {"Filial","Matricula","Nome","Cod. Funcao","Desc. Funcao","Cod. Centro de Custo","Desc. Centro de Custo","Cod. Departamento","Desc. Departamento", ;
	"Turno","Desc. Turno","Data","1 Entrada","1 Saida","2 Entrada","2 Saida","3 Entrada","3 Saida","Qtd. Horas Extras",  ;
	"Ocorrencias CCO",;
	"Ocorrencias","","","","","","","","",""}

	For nI := 1 to Len(aDados)
		aAdd(_aColsXls,{aDados[nI,FILIAL],aDados[nI,MATRICULA],aDados[nI,NOME],aDados[nI,CODFUNCAO],aDados[nI,DESCFUNCAO],aDados[nI,CODCCUSTO],;
		aDados[nI,DESCCCUSTO],aDados[nI,CODDEPTO],aDados[nI,DESCDEPTO],aDados[nI,CODTURNO],aDados[nI,DESCTURNO],aDados[nI,DATAAPON], ;
		aDados[nI,1ENT],aDados[nI,1SAI],aDados[nI,2ENT],aDados[nI,2SAI],aDados[nI,3ENT],aDados[nI,3SAI],aDados[nI,QUANT_HE], ;
		aDados[nI,OCOCCO],;
		aDados[nI,MOTIVO1],aDados[nI,MOTIVO2],aDados[nI,MOTIVO3],aDados[nI,MOTIVO4],aDados[nI,MOTIVO5],aDados[nI,MOTIVO6], ;
		aDados[nI,MOTIVO7],aDados[nI,MOTIVO8],aDados[nI,MOTIVO9],aDados[nI,MOTIVO10]})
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
				MsgInfo("Falha ao tentar criar arquivo " + cFile,"ARQUIVO NAO CRIADO")
				BREAK
			EndIF

			if nTipoRel == 3
				cFileTMP := ( '\ponr040\' + cFile )
			elseif nTipoRel == 1
				cFileTMP := ( cDirSalve + AllTrim(cFile) )
			else
				cFileTMP := (GetTempPath()+cFile)
			endif

			IF .NOT.( __CopyFile( cFile , cFileTMP ) )
				fErase( cFile )
				cFile := ""
				MsgInfo("Falha ao tentar copiar arquivo " + cFileTMP + " para " + cFile ,"ARQUIVO NAO CRIADO")
				BREAK
			EndIF

			fErase( cFile )
			cFile := cFileTMP
			IF .NOT.( File( cFile ) )
				cFile := ""
				MsgInfo("Falha ao tentar apagar arquivo temporario " + cFile + " para copiar " + cFileTMP ,"ARQUIVO NAO CRIADO")		
				BREAK
			EndIF

			if nTipoRel <> 3    // caso seja envio por email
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
			elseif nTipoRel == 3

				ConOut('RPONR040: Enviando e-mail das Divergencias nas Marcacoes para '+cTo )		

				cSub := cWorkSheet
				cMensagem := '<html>'
				cMensagem += '<body>'
				cMensagem += '<font face="arial" size="3"><p>Prezado(a)'+iif(!Empty(cNomeResp),' '+cNomeResp+',',',')+'<br><br>'
				cMensagem += 'Favor enviar retorno dentro de 48 horas para ponto@triunfoconcebra.com.br <br><br>'
				cMensagem += 'Atenciosamente <br>'
				cMensagem += 'Recursos Humanos Concebra <br><br></font>'
				cMensagem += '<font face="arial" size="2"><i>Esta � uma mensagem automatica, favor n�o responder.</i><br></font>'
				cMensagem += '</body></html>'

				u_sendMail(cTo + ";" + cEmailCC,'',cSub,cMensagem,alltrim(alltrim(cFile)))

				//	u_sendMail('diego@gwaya.com.br;felipe.neves@triunfoconcebra.com.br','',cSub,cMensagem,alltrim(alltrim(cFile)))

				if nTipoRel == 3
					fErase( cFile )
				endif

			endif

		END SEQUENCE
	else
		MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")
	endif

Return( cFile )

// job


User Function RPONRJOB()

	lJob := .T.
	n 	 := 1

	aEmp := {}

	AADD(aEmp,{'01','01'})
	AADD(aEmp,{'03','01'}) 
	//AADD(aEmp,{'01','02'})
	//AADD(aEmp,{'01','05'}) // caso seja necessario rodar o job para mais filiais � s� adicionar nesse array

	while n <= len(aEmp)
		cCodEmp := aEmp[n,1]
		cCodFil := aEmp[n,2]

		if Select("SX2") > 0
			reset environment
		endif

		conout("Envio de email de diverg�ncias na marca��o iniciado.")
		Conout("Empresa"+": "+cCodEmp) //"Empresa"
		Conout("Filial"+".: "+cCodFil) //"Filial"
		RpcSetType(3)
		prepare environment empresa cCodEmp filial cCodFil

		// lJob, ccDe   , ccAte
		u_RPONR040(.T., SPACE(9), 'ZZZZZZZZZ' )

		reset environment
		n++

	enddo

return


Static Function RetMailFunc(cMatFunc)
	Local cEmail	 := ''
	Default cMatFunc := ''
	cQuery:="SELECT RA_EMAIL "
	cQuery+= "FROM "+RetSqlName("SRA")+" SRA "
	cQuery+="WHERE SRA.D_E_L_E_T_ <> '*'"
	cQuery+=" AND SRA.RA_FILIAL BETWEEN ' ' AND  'ZZ'"
	cQuery+=" AND SRA.RA_DEMISSA = ' ' "
	cQuery+=" AND SRA.RA_MAT = '"+cMatFunc+"' "
	cQuery := ChangeQuery(cQuery)
	if Select("TMP1") > 0
		TMP1->(DbCloseArea())
	endif
	TcQuery cQuery New Alias "TMP1" 
	cEmail := AllTrim(TMP1->RA_EMAIL)
	TMP1->(DbCloseArea())
return(cEmail)



Static Function fverFaltas(dDataFalta)
	
	local nGw := 1

	Default dDataFalta := dData

	For nGw := 1 to Len(aTipoFalta)
		gdFalta := .F.
		cOcoCCO := ""

		DbSelectArea("SP9")
		SP9->(DbSetOrder(1))
		if SP9->(DbSeek(xFilial("SP9")+aTipoFalta[nGw]))
			cDescFalta := AllTrim(SP9->P9_DESC)
		else
			cDescFalta := ''
		endif
		
		if lAcumulado
								If SPH->(dbSeek(fFilFunc('SPH')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dDataFalta), .F.))
									gdFalta := .T.
									gdAbono := SPH->PH_ABONO
								endif
							else
								If SPC->(dbSeek(fFilFunc('SPC')+SRA->RA_MAT+aTipoFalta[nGw]+DtoS(dDataFalta), .F.))
									gdFalta := .T.
									cOcoCCO = SPC->PC_XOCORRE
									gdAbono := SPC->PC_ABONO
								EndIf
							endif

		if gdFalta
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
			
			
			if !Empty(gdAbono)
				DbSelectArea("SP6")
				SP6->(DbSetOrder(1))
				
				
				
				If SP6->(DbSeek(xFilial("SP6")+gdAbono,.F.))
					if SP6->P6_ABHORAS == 'S'
						aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
						SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
						dDataFalta ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
						'** '+cDescFalta+'. Horas abonadas por '+AllTrim(SP6->P6_DESC), ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
					Else
						aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
						SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
						dDataFalta ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
						'** '+cDescFalta+'. Horas n�o abonadas devido '+AllTrim(SP6->P6_DESC), ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
					endif
				Else
					aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
					SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
					dDataFalta ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
					'** '+cDescFalta, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
				EndIf
			Else
				aAdd(aDadosPlan,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_NOME,;
				SRA->RA_CODFUNC,cDescFuncao,SRA->RA_CC,cDescCCusto,SRA->RA_DEPTO,cDescDepto,SRA->RA_TNOTRAB,cDescTurno,;
				dDataFalta ,  ' '/*1.ent*/ , ' '/*1.sai*/ ,' ' /*2.ent*/,' ' /*2.sai*/, ' '/*3.ent*/ , ' '/*3.sai*/, ' ' /*qtd HE */,;
				'** '+cDescFalta, ' '/*motivo2*/, ' '/*motivo3*/, ' '/*motivo4*/, ' '/*motivo5*/, ' '/*motivo6*/, ' '/*motivo7*/, ' '/*motivo8*/, ' '/*motivo9*/, ' '/*motivo10*/,cOcoCCO/*ocorrencia CCO*/, /*qtde. horas extras*/ 0})
			EndIf
			exit // Para a data dDataFalta j� foi encontrada um motivo de Falta, nao precisa verificar as demais				
		
		endif
		
		
			

	Next nGw

return( )

