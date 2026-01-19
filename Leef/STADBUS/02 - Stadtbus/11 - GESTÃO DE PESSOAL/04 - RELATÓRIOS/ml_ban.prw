#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 12/04/00

User Function ml_ban()        // incluido pelo assistente de conversao do AP5 IDE em 12/04/00

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP5 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("CPERG,NOPC,_ARQ1,LINHA_STR,CALIAS,AREGS")
SetPrvt("I,J,")              

#IFNDEF WINDOWS
   #DEFINE PSAY SAY
#ENDIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01     // Matricula De                                 Ё
//Ё mv_par02     // Matricula Ate                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis obrigatorias dos programas de relatorio            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir as Informacoes "
cDesc2  :="do Arquivo de Liquidos Enviado ao Banrisul CNAB 240"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("ML_BAN",Len(SX1->X1_GRUPO))
titulo  :="Demonstrativo Liquidos Banrisul CNAB 240"
wnrel   :="ML_BAN"
nTipo   :=0
nLin    :=0

ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
    Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
    Return
Endif

#IFDEF WINDOWS
   RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 24/05/01 ==>    RptStatus({|| Execute(RptDetail)})
   Return
// Substituido pelo assistente de conversao do AP5 IDE em 24/05/01 ==>    Function RptDetail
Static Function RptDetail()
#ENDIF

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa  regua de impressao                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(LastRec())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o cabeГalho do relatorio                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cabec1 :="Bco/Agen  Conta Corrent       Nome Favorecido                  N.Doc.Atribuido    Dt.Cred              Valor"
cabec2 := "                                                                                "
*****                     XXXXXX X-----------------------------------X  XX  XXX,XXX,XXX.XX
*****                1         2         3         4         5         6         7         8         9         0         1         2         3
*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera arquivo de Trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCampos := {}
AADD(aCampos,{"LINHA_STR"  ,"C",242,0})

cArqTra := CriaTrab(aCampos)
DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"

    DbSelectArea(cArqTra)
      //Index on ESTADO+CODPRD+PRODUTO+TIPO+CLASSE+ESPECIE to &cArqTra1
    Index on SUBSTR(LINHA_STR,44,30) to &cArqTra1 

    APPEND FROM &mv_par01 SDF 
     
_xValor:=0
_xValor1:=0

//_ARQ1 := fOpen(mv_par01,0)

DbSelectArea(cArqTra)
DbSeek(" ",.T.)
 
Do While !Eof()     

    If SUBSTR(LINHA_STR,8,1) <> "3"
       DbSelectArea(cArqTra)
       DbSkip()
       Loop
    Endif   

   If li>58
      cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
   Endif

           li := li + 1
           @ li, 000 PSAY SUBSTR(LINHA_STR,21,9) 
           @ li, 009 PSAY SUBSTR(LINHA_STR,30,13) 
           @ li, 029 PSAY SUBSTR(LINHA_STR,44,30) 
           @ li, 062 PSAY SUBSTR(LINHA_STR,74,16) 
           @ li, 081 PSAY CTOD(SUBSTR(LINHA_STR,94,2)+"/"+SUBSTR(LINHA_STR,96,2)+"/"+SUBSTR(LINHA_STR,98,4)) 
           _xValor:= VAL(SUBSTR(LINHA_STR,122,13))/100
           @ li, 102 PSAY _xValor picture "@e 999,999,999.99"
           _xValor1:=_xValor1+_xValor
           _xValor:=0

    DbSelectArea(cArqTra)
    DbSkip()

Enddo

           li := li + 2 
           @ li, 020 PSAY "Total dos Liquidos"
           @ li, 102 PSAY _xValor1 picture "@e 999,999,999.99"


Set Device To Screen

If aReturn[5]==1
   Set Printer TO
   dbcommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Deleta o Arquivo de Trabalho                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea(cArqTra)
DbCloseArea()
cDelArq:=cArqTra+".DBF"
Ferase(cDelArq)
cDelArq:=cArqTra1+".CDX"
Ferase(cDelArq)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Perguntas no SX1                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Static Function ValidPerg
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{cPerg,"01","Nome do Arquivo ?","Nome do Arquivo ?","Nome do Arquivo ?","mv_ch1","C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})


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


