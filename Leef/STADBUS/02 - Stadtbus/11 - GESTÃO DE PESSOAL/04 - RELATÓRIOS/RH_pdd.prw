#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00
#IFNDEF WINDOWS
   #DEFINE PSAY SAY
#ENDIF

/*/{Protheus.doc} rh_pdm
Declaracao de variaveis utilizadas no programa atraves da funcao SetPrvt, 
que criara somente as variaveis definidas pelo usuario,identificando as 
variaveis publicas do sistema utilizadas no codigo Incluido pelo assistente de conversao do AP5 IDE 
@author Stadtbus
@since 23/08/2000
@version 1.0
/*/User Function rh_pdd()        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00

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

* Programa..: ML_PDD.PRX
* Autor.....: Claudioir Macedo     
* Data......: 10/04/02
* Nota......: Emissao Relatorio Pedido de Demissao c/ pagamento do Aviso Previo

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
cDesc2  :="de Pedido de Demissao."
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("RH_DDD",Len(SX1->X1_GRUPO))
titulo  :="Pedido de Demissao"
wnrel   :="RH_PDD"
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
DbSelectArea("SRA")                // * Movimentacao mensal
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
           li := li + 10
           @ li, 020 PSAY "P E D I D O    D E    D E M I S S A O"
           li := li + 2 
           @ li, 020 PSAY "      NAO TRABALHADO"
           li := li + 4
           @ li, 000 PSAY "De....:"+SRA->RA_MAT+"-"+Left(SRA->RA_NOME,30) + Space(3) + "CTPS..:" 
           @ li, 051 PSAY  alltrim(SRA->RA_NUMCP+"/"+SRA->RA_SERCP)
           li := li + 2
           @ li, 000 PSAY "Para..:"+Left(SM0->M0_NOMECOM,30) +Space(10)+"     CGC...:"
           @ li, 061 PSAY SM0->M0_CGC Picture"@R 99.999.999/9999-99"
           li := li + 3
           @ li, 000 PSAY replicate("-",80)
           li := li + 3
           @ li, 004 PSAY "Desejando afastar-me da atividade que venho exercendo, comunico, em carater"
           li := li + 2 
           @ li, 000 PSAY "irrevogavel, a decisao  de deixar o emprego que ocupo nesta empresa, forma-"
           li := li + 2
           @ li, 000 PSAY "lizando-se a rescisao do Contrato de Trabalho por minha iniciativa."
           li := li + 2
           @ li, 000 PSAY "Tendo interesse em desligar-me imediatamente, solicito a compreencao de V.Sas"
           li := li + 2
           @ li, 000 PSAY "no sentido de que nao me sejam descontados os salarios correspondentes ao    "
           li := li + 2
           @ li, 000 PSAY "prazo do aviso, previsto no Art. 487, &2o. da CLT."
           li := li + 5                               
           @ li, 004 PSAY LEFT(SM0->M0_CIDCOB,30)+",____/____/_____"   //"+dtoc(DDATABASE)transforma data p. caracter
           li := li + 4
           @ li, 000 PSAY replicate("_",30) 
           li := li + 1
           @ li, 000 PSAY left(SRA->RA_NOME,30)
           li := li + 4
           @ li, 000 PSAY replicate("_",30)  
           li := li + 1
           @ li, 000 PSAY Left(SM0->M0_NOMECOM,30) 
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
// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Matricula Inicial  ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"02","Matricula Final    ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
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
