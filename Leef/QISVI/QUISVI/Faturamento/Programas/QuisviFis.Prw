#include "rwmake.ch"

User Function QuisviFis()

Public cCodCtb:=Space(2)
SetPrvt("CPERG,AREGS,I,J")

CbTxt    := ""
CbCont   := ""
tamanho  := "G"
limite   := 220
titulo   := PADC("Gera Arquivo EXP - Quisvi Fiscal - ",74)
cDesc1   := PADC("Este programa ira gerar arquivo texto com extensão EXP das",74)
cDesc2   := PADC("inf. necessárias para exportaçao do Faturamento e Compras.",74)
cDesc3   := ""
nomeprog := "QuisviFis"
nLastKey := 0
lContinua:= .T.

@ 96,42 TO 323,505 DIALOG oDlg TITLE "Gera Arq.EXP"
cPerg    := "QUSCES"
@ 30,20 Psay "Esta Rotina efetuara a Exportacao de dados das "
@ 50,20 Psay "Notas Fiscais para arquivos textos com extensão EXP."
@ 91,139 BMPBUTTON TYPE 5 ACTION Pergunte("QUSCES")
@ 91,168 BMPBUTTON TYPE 1 ACTION GeraArq()
@ 91,196 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg CENTERED

Return

Static function GeraArq()
************************

If mv_par03 == 1
	V_NOMPRV:= "c:\SCENT.EXP"
	CFOP	:=	"1,2,3"
Else
	V_NOMPRV:= "c:\SCSAI.EXP"
	CFOP	:=	"5,6,7"
EndIf

V_ALIAS := fCreate(V_NOMPRV)

If V_ALIAS == -1
	MsgBox("Nao foi possivel criar arquivo EXP!","Atencao!","STOP")
	return
Endif

_cFilSF3 := ""
_cFilSF3 := _cFilSF3 + "F3_FILIAL == '"+xFilial("SF3")+"' .And. "
_cFilSF3 := _cFilSF3 + "Dtos(F3_ENTRADA) >= '"+Dtos(MV_PAR01)+"' .And. "
_cFilSF3 := _cFilSF3 + "Dtos(F3_ENTRADA) <= '"+Dtos(MV_PAR02)+"'"

dbSelectArea("SF3")
IndRegua("SF3",CriaTrab(,.F.),"F3_FILIAL+Dtos(F3_ENTRADA)",,_cFilSF3,"Selecionando Arquivo")
dbGotop()

//SetRegua(LastRec())

_nContador:=1

While !Eof()
	
	If !Subs(SF3->F3_CFO,1,1) $ CFOP
		DbSkip()
		Loop
	EndIf
	
	If mv_par03 == 1
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial("SA2") + SF3->F3_CLIEFOR + SF3->F3_LOJA)
		_cTipo:= SA2->A2_TIPO		// Tipo de pessoa - ("F" - fisica, "J" - juridica).
		_cCGC:= SA2->A2_CGC			// CNPJ/CPF do Emitente. Usado por sistemas de terceiros que tem CNPJ/CPF como chave da tabela de emitentes e nao codigo.
	Else
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1") + SF3->F3_CLIEFOR + SF3->F3_LOJA)
		_cTipo:= SA1->A1_TIPO		// Tipo de pessoa - ("F" - fisica, "J" - juridica).
		_cCGC:= SA1->A1_CGC			// CNPJ/CPF do Emitente. Usado por sistemas de terceiros que tem CNPJ/CPF como chave da tabela de emitentes e nao codigo.
	EndIf
	
	dbSelectArea("SF3")
	
	aLayC:= {}
	aadd(aLayC, StrZero(_nContador,5))						// 1 - Controle Interno (numero do registro)
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, F3_CLIEFOR)									// 2 - Condigo do Emitente. Deve ser coerente com o cadastro de emitentes do sistema de Livros Fiscais.
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, DTOS(SF3->F3_EMISSAO))						// 3 - Data de emissao da Nota, no formato AAAAMMDD
	aadd(aLayC, ",")										// Separado de Campos
	If mv_par03 == 1
		aadd(aLayC, DTOS(SF3->F3_ENTRADA))					// 4 - Data de efetiva entrada da Nota no estabelecimento, no formato AAAAMMDD
		aadd(aLayC, ",")									// Separado de Campos
		aadd(aLayC, '"')									// Separado de Campos
		aadd(aLayC, F3_NFISCAL)								// 5 - Numero do Documento
		aadd(aLayC, '"')									// Separado de Campos
	Else
		aadd(aLayC, '"')									// Separado de Campos
		aadd(aLayC, AllTrim(F3_NFISCAL))					// 4 - Numero do Documento
		aadd(aLayC, '"')									// Separado de Campos
		aadd(aLayC, ",")									// Separado de Campos
		aadd(aLayC, AllTrim(F3_NFISCAL))					// 5 - Numero do Documento
	EndIf
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, '"')										// Separado de Campos
	aadd(aLayC, F3_SERIE+Space(2))							// 6 - Serie do Documento
	aadd(aLayC, '"')										// Separado de Campos
	aadd(aLayC, ",")										// Separado de Campos
	If mv_par03 == 1
		aadd(aLayC, '"NFF  "')								// 7 - Especie do Documento
	Else
		aadd(aLayC, '"NF   "')								// 7 - Especie do Documento
	EndIf
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_VALCONT)*100),18))				// 8 - Valor Contabil
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, '"          "')								// 9 - Codigo da Conta Contabil para qual deve ser lancada a nota, numa posterior exportacao para a Contab2000, no formato 9999.9
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, '"')										// Separado de Campos
	aadd(aLayC, AllTrim(SF3->F3_CFO))						// 10 - Natureza de Operacao, no formato 9.999
	aadd(aLayC, '"')										// Separado de Campos
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_BASEICM)*100),18))				// 11 - Base de Calculo do ICMS
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_ISENICM)*100),18))				// 12 - Valor das mercadorias isentas de ICMS
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_OUTRICM)*100),18))				// 13 - ICMS - Outras Creditos
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_ALIQICM)*100),18))				// 14 - Aliquota do ICMS
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_VALICM)*100),18))				// 15 - Valor do ICMS
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_BASEIPI)*100),18))				// 16 - Base de Calculo do IPI
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_ISENIPI)*100),18))				// 17 - Isentas de IPI
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_OUTRIPI)*100),18))				// 18 - Outros Creditos de IPI
	aadd(aLayC, ",")										// Separado de Campos
	If mv_par03 == 1
		aadd(aLayC, "000000")    								// 19 - Aliquota do IPI
	Else
		aadd(aLayC, "0000000")    								// 19 - Aliquota do IPI
	EndIf
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_VALIPI)*100),18))				// 20 - Valor do IPI
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, StrZero(((F3_VALOBSE)*100),18))				// 21 - Valor da Observacao 1
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000000000000000000")						// 22 - Valor da Observacao 1
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000000000000000000") 						// 23 - Valor da Observacao 1
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, '"')										// Separado de Campos
	If Empty(F3_OBSERV)
		aadd(aLayC,Space(75))								// 24 - Texto da observacao, que sera impresso no livro fiscal;
	Else
		aadd(aLayC, Subs(F3_OBSERV,1,30)+Space(45))			// 24 - Texto da observacao, que sera impresso no livro fiscal;
	EndIf
	aadd(aLayC, '"')										// Separado de Campos
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, '" "')										// 25 - Nao necessariamente e a observacao da nota fiscal.
	aadd(aLayC, ",")										// Separado de Campos
	If mv_par03 == 1
		aadd(aLayC, "0")									// 26 - Continuacao
	Else
		aadd(aLayC, '"M"')									// 26 - Continuacao
	EndIf
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, '"P"')										// 27 - Continuacao
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000")										// 28 - Tabela de compatibilidade de aliquotas - mantida por razoes de compatibilidade, preencher com zeros.
	aadd(aLayC, ",")										// Separado de Campos
	If mv_par03 == 1
		aadd(aLayC, "0")										// 29 - Numero da tabela de observacoes. Deve ser coerente com a tabela cadastrada no sistema de livros fiscais.
	Else
		aadd(aLayC, '"S"')										// 29 - Numero da tabela de observacoes. Deve ser coerente com a tabela cadastrada no sistema de livros fiscais.
	EndIf
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000000000000000000")						// 30 - Indica se a compra e a vista ou a prazo. Influenciara diretamente uma futura exportacao para o Contab2000. Ver observacoes abaixo.
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000000000000000000")						// 31 - Codigo da rubrica de fluxo, para uma futura exportacao para o fluxo de caixa.
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000000000000000000")						// 32 - Numero do lancamento mestre, para lancamentos com desdobramento de aliquotas. Ver observacao abaixo.
	aadd(aLayC, ",")										// Separado de Campos
	aadd(aLayC, "000000000000000000")						// 33 - Codigo do pais, de acordo com a tabela de paises cadastrada do sistema.
	aadd(aLayC, ",")										// Separado de Campos
	If mv_par03 == 1
		aadd(aLayC, '"N"')						// 34 - Codigo do centro de custo, para o caso de uma futura exportacao para o Contab2000.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "0000000")						// 35 - Codigo de filial, para exportacao para o Contab2000.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '"M"')						// 36 - Base de calculo de substituicao tributaria.
		aadd(aLayC, ',"')										// Separado de Campos
		aadd(aLayC, _cTipo)						// 37 - Outras mercadorias sujeitas a substituicao tributaria.
		aadd(aLayC, '",')										// Separado de Campos
	Else
		aadd(aLayC, "000000000000000000")						// 34 - Codigo do centro de custo, para o caso de uma futura exportacao para o Contab2000.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 35 - Codigo de filial, para exportacao para o Contab2000.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 36 - Base de calculo de substituicao tributaria.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 37 - Outras mercadorias sujeitas a substituicao tributaria.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 38 - Valor do ICMS de substituicao tributaria.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 39 - Guarda lancamento pai para varias aliquotas no valor do IPI.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 40 - Tipo de pessoa - ("F" - fisica, "J" - juridica).
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 41 - CNPJ/CPF do Emitente. Usado por sistemas de terceiros que tem CNPJ/CPF como chave da tabela de emitentes e nao codigo.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '" "')										// 42 - Guarda lancamento pai para varias aliquotas no valor do IPI.
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 43 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 44 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 45 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '" "')										// 46 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, StrZero(((F3_ICMSRET)*100),07))				// 47 - Aliq. ICMS Substituição Tributária
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '"')
		If Len(AllTrim(_cCGC)) < 14
			aadd(aLayC, "F")										// 48 - Branco
		Else
			aadd(aLayC, "J")										// 48 - Branco
		EndIf
		aadd(aLayC, '"')
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '"')
		aadd(aLayC, _cCGC)										// 49 - Branco
		aadd(aLayC, '"')
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 50 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "000000000000000000")						// 51 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '" "')				 						// 52 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, "0")										// 53 - Branco
		aadd(aLayC, ",")										// Separado de Campos
		aadd(aLayC, '" "')										// 54 - Branco
		aadd(aLayC, ",")										// Separado de Campos
	EndIf
	aadd(aLayC,Chr(13)+Chr(10))
	V_LINHA := ""
	For ii := 1 to Len(aLayC)
		V_LINHA := V_LINHA + aLayC[ii]
	Next
	If fWrite(V_ALIAS, V_LINHA, Len(V_LINHA)) <> Len(V_LINHA)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			fClose(V_ALIAS)
			Exit
		Endif
	Endif
	_nContador += 1
	dbSelectArea("SF3")
	DbSkip()
End

fClose(V_ALIAS)
Close(oDlg)

Return
