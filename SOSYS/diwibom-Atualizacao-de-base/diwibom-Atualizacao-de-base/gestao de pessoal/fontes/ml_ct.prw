#include "rwmake.ch"

// Programa..: ML_CEXP.PRX
// Autor.....: Claudioir Macedo
// Data......: 10/04/02
// Nota......: Emissao Relatorio Contrato de Experiencia
User Function ml_ct()

SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NLIN,NTAMNF,LI,M_PAG,_ZMAT,_XMAT")
SetPrvt("_XFUNCAO,_XSAL,CALIAS,AREGS,I,J")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Matricula De                                 ³
//³ mv_par02     // Matricula Ate                                *
//* mv_par03     // Dias Experiencia                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Variaveis obrigatorias dos programas de relatorio
cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir o Contrato   "
cDesc2  :="de Experiencia             "
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("ML_CTE",Len(SX1->X1_GRUPO))
titulo  :="Contrato de Experiencia        "
wnrel   :="ML_CTE"
nTipo   :=0
nLin    :=0
nTamNf  :=32

_ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//Envia controle para a funcao SETPRINT
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 11/10/00 ==>    RptStatus({|| Execute(RptDetail)})

Return

Static Function RptDetail()

//Inicializa  regua de impressao
SetRegua(LastRec())

//Inicializa os codigos de caracter Comprimido/Normal da impressora
nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

//Posiciona o Arquivo na ordem correta
_zMAT:="######"
DbSelectArea("SRA")                //Cadastro de Funcionarios
DbSetOrder(1)
DbSeek(xFilial("SRA")+mv_par01,.T.)
Do While !Eof() .and. xFilial("SRA") == SRA->RA_FILIAL .And. SRA->RA_MAT <= mv_par02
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
	@ li, 020 PSAY "C O N T R A T O   D E   T R A B A L H O "
	li := li + 2
	@ li, 017 PSAY "A  T I T U L O   D E   E X P E R I E N C I A "
	li := li + 3
	@ LI, 000 PSAY "Entre a Empresa  "+SM0->M0_NOMECOM
	li := li + 1
	@ li, 000 PSAY "com sede em  "+SM0->M0_CIDCOB+SPACE(10)+"a"+SPACE(05)+SM0->M0_ENDCOB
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
	DbSelectArea("SRJ")//Funcao
	DbSetOrder(1)
	DbSeek(xFilial()+_xFuncao,.T.)
	@ li, 000 PSAY  "01-Fica o EMPREGADO admitido no quadro de funcionarios da EMPREGADORA para exer-"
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
	@ li, 000 PSAY "02-A remuneracao do empregado sera de R$"+str(_xSal,9,2) +"("+Substr(EXTENSO(_xSal),1,30)+Replicate("*",30-Len(EXTENSO(_xSal)))
	li := li + 1
	@ li, 000 PSAY Substr(EXTENSO(_xSal),31,77)+Replicate("*",60-Len(EXTENSO(_xSal)))+") por "+IIF (SRA->RA_CATFUNC="H","hora de trabalho.","mes de trabalho.")
	li := li + 2
	DbSelectArea("SR6")//Turno
	DbSetOrder(1)
	DbSeek(xFilial()+_xTurno,.T.)
	@ li, 000 PSAY "03-O Empregado é admitido para desenvolver uma jornada de trabalho de "+cValToChar(SRA->RA_HRSMES)+ " ("
	li := li + 1
	@ li, 000 PSAY LEFT(EXTENSO(SRA->RA_HRSMES),LEN(EXTENSO(SRA->RA_HRSMES))-6)+") horas  mensais, ficando, entretanto nos termos do"
	li := li + 1
	@ li, 000 PSAY "disposto no artigo 62,I, da CLT, isento de qualquer controle ou fiscalizacao    "
	li := li + 1
	@ li, 000 PSAY "da jornada de trabalho efetivamente desenvolvida."
	li := li + 2
	@ li, 000 PSAY "04-Fica ajustado nos termos de que dispoe o paragrafo 1.do Art.469 da CLT, que o"
	li := li + 1
	@ li, 000 PSAY "EMPREGADO acatara ordem emanada da EMPREGADORA para a prestacao de servicos tan-"
	li := li + 1
	@ li, 000 PSAY "to na localidade de celebracao do CONTRATO DE TRABALHO, como em  qualquer  outra"
	li := li + 1
	@ li, 000 PSAY "cidade, territorio nacional,quer esta transferencia seja transitoria, quer  seja"
	li := li + 1
	@ li, 000 PSAY "definitiva."
		li := li + 1
	@ li, 000 PSAY "04-01- Fica ajustado entre as partes que o período de entre safra, o   empregado"
		li := li + 1
	@ li, 000 PSAY "podera exercer outras atividades que nao a sua preponderante sem prejuizo  sala-"
		li := li + 1
	@ li, 000 PSAY "larial."
	li := li + 2
	@ li, 000 PSAY "05-No ato da assinatura deste contrato,o EMPREGADO recebe Regulamento Interno da"
	li := li + 1
	@ li, 000 PSAY "Empresa, cujas clausulas  fazem  parte  integrante do  Contrato de Trabalho, e a"
	li := li + 1
	@ li, 000 PSAY "violacao de qualquer delas implicara em sancao cuja graduacao  dependera da gra-"
	li := li + 1
	@ li, 000 PSAY "vidade da mesma, culminando com a Rescisao por justo motivo do contrato."
	li := li + 2
	@ li, 000 PSAY "06-Em caso de dano causado pelo EMPREGADO, fica a EMPREGADORA, autorizada a efe-"
	li := li + 1
	@ li, 000 PSAY "tivar o desconto da  importancia  correspondente ao  prejuizo, o qual tera  fun-"
	li := li + 1
	@ li, 000 PSAY "damento no paragrafo 1. do artigo 462 da CLT, ja que essa possibilidade fica ex-"
	li := li + 1
	@ li, 000 PSAY "pressamente prevista em contrato."
	li := li + 2
	@ li, 000 PSAY "07-O  Presente contrato, vigorara pelo prazo de "+Alltrim(STR(mv_par03))+" ("+Strtran (alltrim (EXTENSO (mv_par03)), "REAIS", "")+")"
	@ li, 063 PSAY "Dias, podendo  ao"
	li := li + 1
	@ li, 000 PSAY "seu final, ser renovado por igual período ou, por prazo superior, limitado, con-"
	li := li + 1
	@ li, 000 PSAY "tudo, ao prazo maximo de 90(noventa)dias."
	li := li + 2
	@ li, 000 PSAY "08-Na hipotese deste ajuste transformar-se em Contrato por  Prazo  Indeterminado"
	li := li + 1
	@ li, 000 PSAY "no decurso do tempo, continuarao  em  plena  vigencia  as  condicoes contratuais"
	li := li + 1
	@ li, 000 PSAY "a enquanto durarem as relacoes do EMPREGADO com a EMPREGADORA."
	
	li := 0
	li := li + 3
	@ li, 000 PSAY "09-As omissoes do presente contrato serao dirimidas pela CLT e legislacao vigen-"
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

MS_FLUSH()

//Cria Perguntas no SX1
Static Function _ValidPerg()
	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05   F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Matricula Inicial             ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA", ""})
	AADD(_aRegs,{cPerg, "02", "Matricula Final               ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA", ""})
	AADD(_aRegs,{cPerg, "03", "Dias Experiencia              ?", "",    "",    "mv_ch3", "N", 02, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         //Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   //Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   RestArea(_aArea)
Return