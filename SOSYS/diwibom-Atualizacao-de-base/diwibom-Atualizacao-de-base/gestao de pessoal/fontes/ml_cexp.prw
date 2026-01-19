#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 11/10/00
#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF

User Function ml_cexp()        // incluido pelo assistente de conversao do AP5 IDE em 11/10/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NLIN,NTAMNF,LI,M_PAG,_ZMAT,_XMAT")
SetPrvt("_XFUNCAO,_XSAL,CALIAS,AREGS,I,J")

// Programa..: ML_CEXP.PRX
// Autor.....: Claudioir Macedo
// Data......: 10/04/02
// Nota......: Emissao Relatorio Contrato de Experiencia

#IFNDEF WINDOWS
	// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 11/10/00 ==>    #DEFINE PSAY SAY
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Matricula De                                 ³
//³ mv_par02     // Matricula Ate                                *
//* mv_par03     // Dias Experiencia                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir o Contrato   "
cDesc2  :="de Experiencia             "
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("ML_CEX",Len(SX1->X1_GRUPO))
titulo  :="Contrato de Experiencia        "
wnrel   :="ML_CEX"
nTipo   :=0
nLin    :=0
nTamNf  :=32

ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

#IFDEF WINDOWS
	RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 11/10/00 ==>    RptStatus({|| Execute(RptDetail)})
	Return
	// Substituido pelo assistente de conversao do AP5 IDE em 11/10/00 ==>    Function RptDetail
	Static Function RptDetail()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o Arquivo na ordem correta.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_zMAT:="######"
DbSelectArea("SRA")                // * Cadastro de Funcionarios
DbSetOrder(1)
DbSeek(xFilial()+mv_par01,.T.)
Do While !Eof() .and. xFilial() == SRA->RA_FILIAL .And. SRA->RA_MAT <= mv_par02
	_xMat:=SRA->RA_MAT
	_xFuncao:=SRA->RA_CODFUNC
	_xTurno:=SRA->RA_TNOTRAB
	_xSal:=IIF(SRA->RA_SITFOLH="H",(SRA->RA_SALARIO * SRA->RA_HRSMES),SRA->RA_SALARIO)
	If _zMAT <> _xMAT
		If _zMAT <> "######"
			li := 0
		Endif
		_zMAT:=_xMAT
	Endif
	li := li + 2
	@ li, 000 PSAY CHR(18)
	@ li, 020 PSAY "C O N T R A T O   D E   T R A B A L H O "
	li := li + 2
	@ li, 017 PSAY "A  T I T U L O   D E   E X P E R I E N C I A "
	li := li + 3
	@ LI, 000 PSAY "Entre a Empresa  "+SM0->M0_NOMECOM
	li := li + 1
	@ li, 000 PSAY "com sede em  "+alltrim(SM0->M0_CIDCOB)+SPACE(10)+"a"+SPACE(05)+alltrim(SM0->M0_ENDCOB)
	li := li + 1
	@ li, 000 PSAY "CGC  "
	@ LI, 010 PSAY SM0->M0_CGC Picture"@R 99.999.999/9999-99"
	@ li, 036 PSAY "doravante designada simplesmente EMPREGADORA"
	li := li + 1
	@ li, 000 PSAY "e "+SRA->RA_NOME+SPACE(5)+space(10)+"portador da CTPS "+SRA->RA_NUMCP+"/"+SPACE(1)+SRA->RA_SERCP
	li := li + 1
	@ li, 000 PSAY "a seguir chamado apenas EMPREGADO,e celebrado o presente CONTRATO DE EXPERIENCIA"
	li := li + 1
	@ li, 000 PSAY "que tera vigencia a partir da data de inicio da  prestacao de servicos de acordo"
	li := li + 1
	@ li, 000 PSAY "com as condicoes a seguir especificadas:"
	li := li + 2
	// @ li, 000 PSAY "Para exercer as funcoes de"
	DbSelectArea("SRJ")                // * Funcao
	DbSetOrder(1)
	DbSeek(xFilial()+_xFuncao,.T.)
	@ li, 000 PSAY "01-Fica o EMPREGADO admitido no quadro de funcionarios da EMPREGADORA para exer-"
	li := li + 1
	@ li, 000 PSAY "cer as funcoes de "+SRJ->RJ_DESC
	@ li, 038 PSAY ". A circunstancia, porem, da funcao  estar"
	li := li + 1
	@ li, 000 PSAY "especificada nao importa na  mudança  do EMPREGADO, para  outro servico, no qual"
	li := li + 1
	@ li, 000 PSAY "demonstre melhor capacidade de adaptacao desde que compativel com  sua  condicao"
	li := li + 1
	@ li, 000 PSAY "pessoal."
	li := li + 2
	@ li, 000 PSAY "02-A remuneracaoo do empregado sera de R$"+str(_xSal,9,2) +"("+Substr(EXTENSO(_xSal),1,29)+Replicate("*",29-Len(EXTENSO(_xSal)))
	li := li + 1
	@ li, 000 PSAY Substr(EXTENSO(_xSal),31,77)+Replicate("*",60-Len(EXTENSO(_xSal)))+") por "+IIF (SRA->RA_CATFUNC="H","hora de trabalho.","mes de trabalho.")
	If mv_par04 == 1
		li := li + 1
		@ li, 000 PSAY "Mais o valor de R$ "+str(MV_PAR05,12,2) +"("+ substr(EXTENSO(mv_par05),1,46)+Replicate("*",46-Len(EXTENSO(mv_par05)))
		li := li + 1
		@ li, 000 PSAY substr(EXTENSO(mv_par05),48,46)+Replicate("*",46-Len(EXTENSO(mv_par05)))+")
		li := li + 1
		@ li, 000 PSAY "a titulo de gratificacao de funcao.
	Endif
	li := li + 2
	DbSelectArea("SR6")                // * Turno
	DbSetOrder(1)
	DbSeek(xFilial()+_xTurno,.T.)
	@ li, 000 PSAY "03-O Trabalhador e contratado para desenvolver  uma jornada de  trabalho de  220"
	li := li + 1
	@ li, 000 PSAY "(duzendas e vinte)horas mensais, no seguinte horario:"
	li := li + 1
	If mv_par06 == 1
		@ li, 000 PSAY "->"+Left(SR6->R6_DESC,60)
	ElseIf mv_par06 == 2
		@ li, 000 PSAY "-> 13:00 16:00 - 17:00 22:00 - no periodo de 01/09 a 31/03"
		li := li + 1
		@ li, 000 PSAY "-> 10:00 11:48 - 13:00 20:00 - no periodo de 01/04 a 31/08"
	ElseIf mv_par06 == 3
		@ li, 000 PSAY "-> 13:00 17:00 - 18:00 22:00 - no periodo de 01/09 a 31/03"
		li := li + 1
		@ li, 000 PSAY "-> 10:00 11:48 - 13:00 20:00 - no periodo de 01/04 a 31/08"
	Endif
	li := li + 1
	@ li, 000 PSAY "A eventual reducao da jornada, por determinacao da EMPREGADORA, nao inovara este"
	li := li + 1
	@ li, 000 PSAY "ajuste, permanecendo sempre integra a obrigacao do EMPREGADO, de cumprir o hora-"
	li := li + 1
	@ li, 000 PSAY "rio que lhe for determinado, observando o limite legal."
	li := li + 2
	@ li, 000 PSAY "04-O EMPREGADO fica obrigado a cumprir horario de trabalho estabelecido pela em-"
	li := li + 1
	@ li, 000 PSAY "presa, em cada uma das unidades, seja ele diurno, noturno ou misto, em regime de"
	li := li + 1
	@ li, 000 PSAY "compensacaoo horaria ou nao, o que, desde ja fica acordado  entre as partes, nos"
	li := li + 1
	@ li, 000 PSAY "termos legais,podendo ser alterado pela mesma,a qualquer tempo,mediante  simples"
	li := li + 1
	@ li, 000 PSAY "comunicacao verbal ou escrita."
	li := li + 2
	@ li, 000 PSAY "05-Fica ajustado nos termos de que dispoe o paragrafo 1.do Art.469 da CLT, que o"
	li := li + 1
	@ li, 000 PSAY "EMPREGADO acatara ordem emanada da EMPREGADORA para a prestacao de servicos tan-"
	li := li + 1
	@ li, 000 PSAY "to na localidade  de celebracao do CONTRATO DE TRABALHO, como em  qualquer outra"
	li := li + 1
	@ li, 000 PSAY "cidade, territorio nacional,quer esta transferencia seja transitoria, quer  seja"
	li := li + 1
	@ li, 000 PSAY "definitiva."
	li := li + 1
	@ li, 000 PSAY "05-01- Fica ajustado entre as partes que o período de entre safra, o   empregado"
	li := li + 1
	@ li, 000 PSAY "podera exercer outras atividades que nao a sua preponderante sem prejuizo  sala-"
	li := li + 1
	@ li, 000 PSAY "larial."
	li := li + 2
	@ li, 000 PSAY "06-No ato da assinatura deste contrato,o EMPREGADO recebe Regulamento Interno da"
	li := li + 1
	@ li, 000 PSAY "Empresa, cujas clausulas  fazem  parte  integrante do  Contrato de Trabalho, e a"
	li := li + 1
	@ li, 000 PSAY "violacao de qualquer delas  implicara em sancao cuja graduacao dependera da gra-"
	li := li + 1
	@ li, 000 PSAY "vidade da mesma, culminando com a Rescisao por justo motivo do contrato."
	li := li + 2
	@ li, 000 PSAY "07-Em caso de dano causado pelo EMPREGADO, fica a EMPREGADORA, autorizada a efe-"
	li := li + 1
	@ li, 000 PSAY "tivar o desconto da  importancia  correspondente ao  prejuizo, o qual tera  fun-"
	li := li + 1
	@ li, 000 PSAY "damento no paragrafo 1. do artigo 462 da CLT, ja que essa possibilidade fica ex-"
	li := li + 1
	@ li, 000 PSAY "pressamente prevista em contrato."
	li := li + 2
	@ li, 000 PSAY "08-O  Presente contrato, vigorara pelo prazo de "+Alltrim(STR(mv_par03))+" ("+Strtran (alltrim (EXTENSO (mv_par03)), "REAIS", "")+")"
	@ li, 063 PSAY "Dias, podendo  ao"
	li := li + 1
	@ li, 000 PSAY "seu final, ser renovado por igual período ou, por prazo superior, limitado, con-"
	li := li + 1
	@ li, 000 PSAY "tudo, ao prazo maximo de 90(noventa)dias."
	li := li + 2
	@ li, 000 PSAY "09-Na hipotese deste ajuste transformar-se em Contrato por  Prazo  Indeterminado"
	li := li + 1
	@ li, 000 PSAY "no decurso do tempo, continuarao  em  plena  vigencia  as  contições contratuais"
	li := li + 1
	@ li, 000 PSAY "a enquanto durarem as relacoes do EMPREGADO com a EMPREGADORA."
	li := 0
	li := li + 3
	@ li, 000 PSAY "10-As omissoes do presente contrato serao dirimidas pela CLT e legislacao vigen-"
	li := li + 1
	@ li, 000 PSAY "te ou reguladas posteriormente pela empregadora, escrita ou verbalmente."
	li := li + 2
	@ li, 000 PSAY "E por estarem de pleno acordo, as partes contratantes,assinam o presente Contra-"
	li := li + 1
	@ li, 000 PSAY "to de Experiencia em duas vias, ficando a primeira em poder da EMPREGADORA, e  a"
	li := li + 1
	@ li, 000 PSAY "segunda com o EMPREGADO, que dela dara o competente recibo."
	li := li + 3
	@ li, 000 PSAY +SM0->M0_CIDCOB+"," +str(day(SRA->RA_ADMISSA),2,0)+" de "+mesextenso(month(SRA->RA_ADMISSA))+" de "+str(year(SRA->RA_ADMISSA),4,0)
	li := li + 4
	@ li, 000 PSAY replicate("_",27)+"" +SPACE(08)+""+replicate("_",30)
	li := li + 1
	@ li, 000 PSAY "         TESTEMUNHA        "+SPACE(08)+" "+Left(SRA->RA_NOME,30)
	li := li + 4
	@ li, 000 PSAY replicate("_",27)+"" +SPACE(08)+""+replicate("_",30)
	li := li + 1
	@ li, 000 PSAY "         TESTEMUNHA        "+SPACE(08)+" "+Left(SM0->M0_NOMECOM,30)
	li := li + 3
	
	DbSelectArea("SRA")
	DbSkip()
Enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 11/10/00 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Matricula Inicial   ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"02","Matricula Final     ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"03","Dias Experiencia    ?","","","mv_ch3","N",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Grat de Funcao S/N  ?","","","mv_ch4","C",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Valor Grat de Funcao?","","","mv_ch6","N",12,2,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Tipo de Contrato    ?","","","mv_ch5","C",01,0,0,"C","","mv_par06","Normal","","","","","Faturista","","","","","Camarista","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)
Return
