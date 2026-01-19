#INCLUDE "Finr560.ch"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ MFINR560	³ Autor ³ Eleandro Casagrande ³ Data ³ Dez/2005 0 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimento do Caixinha			 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR560(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Convertido fonte original                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ML_FINR560()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := STR0001 //"Este programa tiene como objetivo imprimir un "
Local cDesc2         := STR0002 //"informe de movimientos de Caja Chica de acuerdo con"
Local cDesc3         := STR0003 //"los parametros informados por el usuario."
Local titulo       	:= STR0004 //"Movimiento de caja chica"
Local nLin         	:= 80
Local Cabec1       	:= ""
Local Cabec2       	:= ""

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private tamanho      := "P"
Private nomeprog     := "MLFINR560" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0005, 1, STR0006, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg       	:= Padr("MLR560",Len(SX1->X1_GRUPO))
Private CONTFL     	:= 1
Private m_pag      	:= 1
Private wnrel      	:= "FINR560" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "SEU"

dbSelectArea("SEU")
dbSetOrder(4)

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
//          10        20        30        40        50        60        70        80        90        100       110
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678

Cabec1 := "Descricao                                    Data                    Valor "
Cabec2 := ""


If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Bruno Sobieski     º Data ³  02/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cAdia,lSaldo	:=	.T.
Local aArea
Local cCaixa	    	:=	""
Local lPrinted 	   :=	.F.
Local cbtxt	      	:= Space(10)
Local cbcont	     	:= 1

Private nSaldo	   :=	0
Private nSaldoTot := 0

nTotAd   := 0
nTotDesp := 0
nTotDvAd := 0

dbSelectArea("SEU")
dbSetOrder(4)
SetRegua(RecCount())

DbSeek(xFilial()+mv_par01+DTOS(mv_par03),.T.)

While !EOF() .And.xFilial() == EU_FILIAL .And. EU_CAIXA <= MV_PAR02
	
	IncRegua()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@nLin,00 PSAY STR0010 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	if EU_NRCOMP < mv_par07 .or. EU_NRCOMP > mv_par08
		dbskip()
		loop
	endif
	/*
	If mv_par05 <> 1 .And.(EU_TIPO	==	"01" .And. EU_SLDADIA == 0)
		DbSkip()
		Loop
	Endif
	*/
	IF SEU->EU_TIPO == "02" //.OR. SEU->EU_TIPO == "01"
		Dbskip()
		Loop
	ENDIF
	
	//Vou me posicionar no primeiro registro para porcessar de acordo com a data de inicio.
	If EU_DTDIGIT > mv_par04 .And. cCaixa == EU_CAIXA
		SET->(DbSetOrder(1))
		SET->(DbSeek(xFilial()+SEU->EU_CAIXA))
		SET->(DbSkip())
		If !SET->(EOF())  .and. SET->ET_FILIAL == xFilial("SET") .and. (SET->ET_CODIGO >= mv_par01 .and. SET->ET_CODIGO <= mv_par02)
			SEU->(DbSeek(xFilial()+SET->ET_CODIGO+DTOS(mv_par03),.T.))
		Else
			Exit
		EndIf
	Endif
	
	dbSelectArea("SEU")
	If EU_CAIXA < MV_PAR01 .or. EU_CAIXA > MV_PAR02
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 58 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	
	//Posicionar no primeiro registro de acordo com a data escolhida.
	If cCaixa <> EU_CAIXA .And. mv_par06 == 1
//		SEU->(DbSeek(xFilial()+EU_CAIXA+DTOS(mv_par03),.T.))
		If !lSaldo
			nLin++
			
			@nLin, 038 PSAY IIf(mv_par06==1,STR0013,STR0014) //"Saldo Caja ---->"###"Total Gastos ---->"
			@nLin, 058 PSAY nSaldo	PICTURE PesqPict("SEU","EU_VALOR",16)
			
			nSaldoTot	+=	nSaldo
			nSaldo	:=	0
			lSaldo	:=	.T.
			lPrinted :=	.F.
		Endif
	Endif
	
	If mv_par06 == 1 .And. !Empty(EU_NROADIA) .and. EU_TIPO <> "02"
		aArea	:=	GetArea()
		DbSetOrder(3)
		DbSeek(xFilial()+EU_NROADIA)
		If EU_SLDADIA > 0 //.Or.	mv_par05 == 1
			RestArea(aArea)
			DbSkip()
			Loop
		Endif
		RestArea(aArea)
	Endif
	
	If mv_par06 == 2 .And. EU_TIPO <> "00"  .And.  EU_TIPO <> "02" //So listar despesas
		DbSkip()
		Loop
	Endif
	
	
	If !lPrinted
		
		If !Empty(cCaixa)
			nLin+=2
		Else
			nLin++
		Endif
		SET->(DbSetOrder(1))
		SET->(DbSeek(xFilial()+SEU->EU_CAIXA))
		
		@ nLin, 000 PSAY "FUNCIONARIO: " + SEU->EU_CAIXA + " - "+trim(SET->ET_NOME) //"Caja chica "
		@ nLin, 050 PSAY "ROTA.......: " + SET->ET_CC
		
		nLin++
		
		@ nLin, 000 psay "AUXILIAR: " + SET->ET_AUXILIA
		@ nLin, 050 psay "VEICULOS: " + trim(SET->ET_CODVEI) + " - " + posicione("DA3",1,xFilial("DA3")+SET->ET_CODVEI,"DA3_PLACA")
		
		nLin++
		
		@ nLin, 000 psay "DATA INICIAL " + dtoc(set -> et_dtini) + " a " + "DATA FINAL "+dtoc(set -> et_dtfin)
		nLin++
		@ nLin, 000 psay "MOTIVO..: " + set -> et_motivo
		nLin++
		nLin++
		
		cCaixa	:=	EU_CAIXA
		lPrinted	:=	.T.
		
	Endif
	
	lSaldo	:=	.F.
	
	If SEU->EU_DTDIGIT >= mv_par03 .and. SEU->EU_DTDIGIT <= mv_par04
		
		nLin++
		MLF560Print(@nLin,0,Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo,@nTotAd,@nTotDesp,@nTotDvAd)
		
		If mv_par05 == 1 .And.EU_TIPO =="01"
			
			@ nLin,088	PSAY	EU_VALOR - EU_SLDADIA PICTURE PesqPict("SEU","EU_VALOR",16)
			
			If EU_VALOR <> EU_SLDADIA
				nLin++
				@ nLin,002	PSAY	STR0012 //"Detalles del Anticipo"
				dbSelectArea("SEU")
				aArea	:=	GetArea()
				DbSetOrder(3)
				cAdia	:=	EU_NUM
				DbSeek(xFilial("SEU")+cAdia)
				While ! EOF() .And. xFilial() == EU_FILIAL .And. EU_NROADIA == cAdia
					nLin++
          		MLF560Print(@nLin,4,Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo,@nTotAd,@nTotDesp,@nTotDvAd)
					dbSelectArea("SEU")
					DbSkip()
				Enddo
				RestArea(aArea)
			Endif
		Endif
		
	EndIf
	
	dbSelectArea("SEU")
	dbSkip() // Avanca o ponteiro do registro no arquivo
	
	If cCaixa <> EU_CAIXA .And. !lSaldo
		
		nLin+=2
		@nLin, 038 PSAY IIf(mv_par06==1,STR0013,STR0014) //"Saldo Caja ---->"###"Total Gastos ---->"
		@nLin, 058 PSAY nSaldo	PICTURE PesqPict("SEU","EU_VALOR",16)
		
		nSaldoTot	+=	nSaldo
		nSaldo	:=	0
		lSaldo	:=	.T.
		lPrinted	:=	.F.
	Endif
	
EndDo

If nLin > 58 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

If !lSaldo
	nLin++
	@nLin, 038 PSAY IIf(mv_par06==1,STR0013,STR0014) //"Saldo Caja ---->"###"Total Gastos ---->"
	@nLin, 058 PSAY nSaldo	PICTURE PesqPict("SEU","EU_VALOR",16)
	nSaldoTot	+=	nSaldo
Endif

If nLin > 58 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

If mv_par06 == 2
	nLin++
	nLin++
	@nLin, 038 PSAY STR0015 //"Total General Gastos ---->"
	@nLin, 058 PSAY nSaldoTot	PICTURE PesqPict("SEU","EU_VALOR",16)
Endif

nLin++
nLin++
nLin++
nLin++

//totalizador de adiantamento
@nLin, 038 PSAY "Total de Adiant. ------->"
@nLin, 058 PSAY @nTotAd	PICTURE PesqPict("SEU","EU_VALOR",16)
nLin++
@nLin, 037 PSAY "*Total de Gastos -------->"
@nLin, 058 PSAY @nTotDesp	PICTURE PesqPict("SEU","EU_VALOR",16)
/*
nLin++
@nLin, 036 PSAY "**Total de Dev. Adiant. -->"
@nLin, 058 PSAY @nTotDvAd	PICTURE PesqPict("SEU","EU_VALOR",16)
  */

//totalizador de despesas
nLin++
nLin++
nLin++
nLin++
nLin++
@ nLin, 001 psay "OBSERVACOES: _________________________________________________________________"
nLin++
nLin++
nLin++
nLin++
@ nLin, 001 psay "________________________________           ___________________________________"
nLin++
@ nLin, 001 psay "           MOTORISTA                         DIVIBOM DISTR. PROD. ALIM. LTDA  "
nLin++
nLin++
nLin++
@ nLin, 001 psay "________________________________           ___________________________________"
nLin++
@ nLin, 001 psay "   AUXILIAR CARGA E DESCARGA                  AUXILIAR CARGA E DESCARGA       "
nLin++
nLin++
nLin++
nLin++
nLin++
nLin++
nLin++
_cMes := montames(month(ddatabase))

@ nLin, 001 psay "Caxias do Sul, " +strzero(day(ddatabase),2) + space(01) + _cmes + " / " + trim(str(year(ddatabase),4))

If nLin != 80
	Roda(cbcont,cbtxt,Tamanho)
endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³F560Print º Autor ³ Bruno Sobieski     º Data ³  02/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Imprime um item.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MLF560Print(nLin,nDesp,Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo,nTotAd,nTotDesp,nTotDvAd)

Local cTipo	:=	""

Do Case
	Case EU_TIPO == "00"
		cTipo	:=	IIf(Empty(EU_HISTOR),STR0016,EU_HISTOR) //"Gasto"
	Case EU_TIPO == "01"
		cTipo	:=	IIf(Empty(EU_HISTOR),STR0017,STR0018+ Substr(EU_HISTOR,1,20)) //"Anticipo"###"Ant. "
	Case EU_TIPO == "02"
		cTipo	:=	STR0019  //"Dev. Anticipo"
	Case EU_TIPO == "10"
		cTipo	:=	STR0020 //"Adiantamento""Reposicion"
	Case EU_TIPO == "11"
		cTipo	:=	IIf(Empty(EU_HISTOR),STR0021,STR0019+" - "+EU_HISTOR) //"Transf. por cierre"
	Case EU_TIPO == "12"
		cTipo	:=	IIf(Empty(EU_HISTOR),STR0022,EU_HISTOR) //"Dev. por cierre Caja Menor"
	Case EU_TIPO == "13"
		cTipo	:=	IIf(Empty(EU_HISTOR),STR0023,EU_HISTOR) //"Repos. Caja Menor"
	Case EU_TIPO == "90"
		cTipo	:=	STR0024 //"Reposicao cancelada"
	Case EU_TIPO == "91"
		cTipo	:=	STR0025 //"Aguardando autorizacao para reposicao"
	Case EU_TIPO == "92"
		cTipo	:=	STR0026 //"Aguardando debito do titulo para reposicao"
Endcase

If nLin > 58 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
Endif

@ nLin,000 + nDesp	PSAY	left(alltrim(cTipo) , 40)

@ nLin,043			   PSAY	DTOC(EU_DTDIGIT)

If EU_TIPO < "90"
	
//	nSigno	:=	IIf(mv_par06 == 2 .Or. !(EU_TIPO$"00|01|11|13"),1,-1)
	nSigno	:=	IIf(mv_par06 == 2 .Or. !(EU_TIPO$"00|11|13"),1,-1)
	//totalizadores
	if nSigno < 0
		if EU_TIPO == "00"  //despesa
		   nTotDesp := nTotDesp + EU_VALOR
		else //if EU_TIPO == "11"
   		     nTotDvAd := nTotDvAd + EU_VALOR
           //endif
		endif		
	else
		if nSigno > 0
			nTotAd := nTotAd + EU_VALOR
		endif
		
	endif
	
	If nDesp == 0
	   @ nLin,058			PSAY	(EU_VALOR*nSigno)	PICTURE PesqPict("SEU","EU_VALOR",16)

      if nSigno < 0 .and. EU_TIPO == "00"
		   @ nLin,075			PSAY	"*" //gasto
		else 
			  if nSigno < 0 .and. EU_TIPO == "11"
				  @ nLin,075			PSAY	"**"	//devolucao de adiantamento
		     endif
		endif
	Else
		
		If EU_TIPO == "02" //Devolucao de adiantamento
			@ nLin,058		PSAY	EU_VALOR	PICTURE PesqPict("SEU","EU_VALOR",16)
			
		else
			
			@ nLin,058		PSAY	EU_VALOR	PICTURE PesqPict("SEU","EU_VALOR",16)
			
		Endif
		
	Endif
	
	If nDesp == 0 .Or. EU_TIPO == "02"
		nSaldo		+=	(EU_VALOR*nSigno)
	Endif
	
ElseIf EU_TIPO>"90"
	
	@ nLin,058			PSAY	EU_VALOR	PICTURE PesqPict("SEU","EU_VALOR",16)
	
Endif

Return



static function Montames ()

do case
	case month(ddatabase)==1
		_cMes := "Janeiro"
	case month(ddatabase)==2
		_cMes := "Fevereiro"
	case month(ddatabase)==3
		_cMes := "Marco"
	case month(ddatabase)==4
		_cMes := "Abril"
	case month(ddatabase)==5
		_cMes := "Maio"
	case month(ddatabase)==6
		_cMes := "Junho"
	case month(ddatabase)==7
		_cMes := "Julho"
	case month(ddatabase)==8
		_cMes := "Agosto"
	case month(ddatabase)==9
		_cMes := "Setembro"
	case month(ddatabase)==10
		_cMes := "Outubro"
	case month(ddatabase)==11
		_cMes := "Novembro"
	case month(ddatabase)==12
		_cMes := "Dezembro"
endcase

return(_cMes)        