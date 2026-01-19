#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00
#IFNDEF WINDOWS
   #DEFINE PSAY SAY
#ENDIF

/*/{Protheus.doc} rh_ape
Declaracao de variaveis utilizadas no programa atraves da funcao SetPrvt, 
que criara somente as variaveis definidas pelo usuario,identificando as 
variaveis publicas do sistema utilizadas no codigo Incluido pelo assistente de conversao do AP5 IDE 
@author Stadtbus
@since 23/08/2000
@version 1.0
/*/User Function rh_ape()        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NLIN,NTAMNF,LI,M_PAG,_ZMAT,_XMAT")
SetPrvt("CALIAS,AREGS,I,J,")

* Programa..: ML_APE.PRX
* Autor.....: Claudioir Macedo
* Data......: 10/04/02
* Nota......: Emissao Relatorio Aviso Previo Trabalhado

#IFNDEF WINDOWS
// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 23/08/00 ==>    #DEFINE PSAY SAY
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Matricula De                                 ³
//³ mv_par02     // Matricula Ate                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir o Formulario "
cDesc2  :="de Aviso Previo Trabalhado."
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RH_APE",Len(SX1->X1_GRUPO))
titulo  :="Aviso Previo Trabalhado"
wnrel   :="RH_APE"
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
   RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==>    RptStatus({|| Execute(RptDetail)})
   Return
// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==>    Function RptDetail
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
      If _zMAT <> _xMAT
         If _zMAT <> "######" 
           li := 0
         Endif
         _zMAT:=_xMAT
      Endif

	_dAdmissa:= SRA->RA_ADMISSA
	
	U__CalcAviso(_xMat,_dAdmissa,mv_par03)

           li := li + 03
           @ li, 025 PSAY "AVISO PREVIO DO EMPREGADOR"
           li := li + 2
           @ li, 025 PSAY "        (TRABALHADO)"
           li := li + 4
           @ li, 000 PSAY "De....:"+Left(SM0->M0_NOMECOM,35) + Space(15) + "CGC..:  "+SM0->M0_CGC
           li := li + 2
           @ li, 000 PSAY "Para..:"+SRA->RA_MAT+"-"+Left(SRA->RA_NOME,30) + Space(13) + "CTPS..:"+alltrim(SRA->RA_NUMCP)+"/"+alltrim(SRA->RA_SERCP)
           li := li + 1
           @ li, 000 PSAY replicate("-",80)
           li := li + 1
           @ li, 004 PSAY "Pela presente, levamos  ao conhecimento de V.Sa.  que nao mais convindo esta"
           
           li := li + 1
           @ li, 000 PSAY "empresa manter seu Contrato de  Trabalho, vimos por  meio deste, rescindi-lo, na"
           li := li + 1
           @ li, 000 PSAY "forma da legislacao pertinente,devendo V.Sa.cessar suas atividades em ___/___/___,"
           li := li + 1
           @ li, 000 PSAY "sendo que o período de serviço correspondente a ___ dias será indenizado em RCT."
           li := li + 2
           @ li, 004 PSAY "Ate o termino do Aviso Previo, conforme determina o artigo 488 da CLT havera"
           li := li + 1
           @ li, 000 PSAY "reducao do  seu horario  normal  de trabalho, sem  prejuizo do salario integral,"
           li := li + 1
           @ li, 000 PSAY "sendo-lhe facultada a  opcao por uma  das seguintes alternativas:"
           li := li + 2
           @ li, 000 PSAY "1. ( ) Reducao de 02(duas) horas diarias em seu horario de trabalho."
           li := li + 1
           @ li, 000 PSAY "2. ( ) Reducao de 07(sete) dias consecutivos."
           
           li := li + 2
           @ li, 004 PSAY "Agradecemos a cooperacao prestada  por V.Sa. ate a presente data, e  solici-"
           li := li + 1
           @ li, 000 PSAY "tamos devolucao deste aviso com o seu CIENTE."
           li := li + 4
           @ li, 004 PSAY +LEFT(SM0->M0_CIDCOB,30)+", ___/____/____"
	li := li + 4
	@ li, 000 PSAY replicate("_",30)+space(10)+replicate("_",30)
	li := li + 1
	@ li, 000 PSAY LEFT(SM0->M0_NOMECOM,30)+space(10)+Left(SRA->RA_NOME,30)
	li := li + 1
	@li,0     PSAY replicate("-",80)
	li := li + 1
	@ li, 004 PSAY "IMPORTANTE:"
	li := li + 2
	@ li, 000 PSAY "Solicitamos seu comparecimento no local abaixo indicado no dia   ___/____/____ as" 
	li := li + 1
	@ li, 000 PSAY "___:___ horas,de posse da C.T.P.S.Sendo menor de idade devera fazer-se acompanhar"
	li := li + 1
	@ li, 000 PSAY "de um representante legal."
	li := li + 3
	@ li, 000 PSAY "Local do acerto: _________________________________________"
	li := li + 2
	@ li, 000 PSAY "Endereco: ________________________________________________"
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
// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Matricula Inicial  ","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"02","Matricula Final    ","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"03","Data Demissao      ","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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
