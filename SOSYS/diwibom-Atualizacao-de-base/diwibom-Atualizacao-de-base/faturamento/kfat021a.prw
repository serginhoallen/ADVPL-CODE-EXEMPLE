#include "rwmake.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT021A ³ Autor ³ Silvio Cazela         ³ Data ³08.11.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Declaracao Para Revisao de Conservadoras                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Nov/2003 ³ Eleandro      ³Conversao para ap7                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
User Function KFAT021A()

SetPrvt("CSTRING,CDESC1,CDESC2,CDESC3,TAMANHO,ARETURN")
SetPrvt("ALINHA,NLASTKEY,CPERG,TITULO,WNREL,NTIPO")
SetPrvt("NLIN,NTAMNF,LI,M_PAG")
SetPrvt("CALIAS,AREGS,I,J,")

//Variaveis obrigatorias dos programas de relatorio
cString :="ST9"
cDesc1  :="Este programa tem como objetivo, Imprimir a Ordem de   "
cDesc2  :="Manutencao das Conservadoras "
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KFT21A",Len(SX1->X1_GRUPO))
titulo  :="Ordem de Manutencao"
wnrel   :="KFAT021A"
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

RptStatus({|| RptDetail()})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT021A  ºAutor  ³Microsiga           º Data ³  07/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()

//Inicializa  regua de impressao
SetRegua(LastRec())

//Inicializa os codigos de caracter Comprimido/Normal da impressora
nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

//Posiciona o Arquivo na ordem correta
DbSelectArea("ST9")
SetRegua(LastRec())
IncRegua()
	
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+ST9->T9_CLIENTE+ST9->T9_LOJACLI)

DbSelectArea("ST7")
DbSetOrder(1)
DbSeek(xFilial("ST7")+ST9->T9_FABRICA)

DbSelectArea("ST9")

mm := strzero(month(ddatabase),2)
If mm=="01"
	mes:="Janeiro  "
Elseif  mm=="02"
	mes:="Fevereiro"
Elseif  mm=="03"
	mes:="Marco    "
Elseif  mm=="04"
	mes:="Abril    "
Elseif  mm=="05"
	mes:="Maio     "
Elseif  mm=="06"
	mes:="Junho    "
Elseif  mm=="07"
	mes:="Julho    "
Elseif  mm=="08"
	mes:="Agosto   "
Elseif  mm=="09"
	mes:="Setembro "
Elseif  mm=="10"
	mes:="Outubro  "
Elseif  mm=="11"
	mes:="Novembro "
Elseif  mm=="12"
	mes:="Dezembro "
Else
	mes:="?????????"
EndIf

xCgc := Subs(SA1->A1_CGC,1,2)+"."+Subs(SA1->A1_CGC,3,3)+"."+Subs(SA1->A1_CGC,6,3)+"/"+Subs(SA1->A1_CGC,9,4)+"-"+Subs(SA1->A1_CGC,13,2)
li := 1
For x:=1 to	2

    @ li,001 psay "                   O R D E M   D E   M A N U T E N C A O" 
	li:=Li+1
   @ li,001 psay "Data de Emissao: "+StrZero(day(ddatabase),2)+" de "+mes+" de "+strzero(year(ddatabase),4)+"." + SPACE(05) + "Hora: "+time()
	li:=Li+1
	@ li,001 psay "Estabelecimento: "+ST9->T9_CLIENTE+"/"+ST9->T9_LOJACLI+"-"+SA1->A1_NOME
	li:=Li+1
   @ li,001 psay "Nome Fantasia  : "+SA1->A1_NREDUZ 
	li:=Li+1
	@ li,001 psay "Endereco.......: "+SA1->A1_END
	li:=Li+1
	@ li,001 psay "Bairro.........: "+SA1->A1_BAIRRO
	li:=Li+1
	@ li,001 psay "Cidade/UF......: "+Alltrim(SA1->A1_MUN)+"/"+SA1->A1_EST
	li:=Li+1
	@ li,001 psay "CGCMF..........: "+xCgc
	li:=Li+1
	@ li,001 psay "ICM............: "+SA1->A1_INSCR
	li:=Li+1
	@ li,001 psay "Telefone.......: "+SA1->A1_TEL
	li:=Li+1
	@ li,001 psay "Maq.Af.........: "+ST9->T9_CODIMOB
	li:=Li+1
	@ li,001 psay "Gabinete.......: "+ST9->T9_CODBEM
	li:=Li+1
	@ li,001 psay "Modelo.........: "+ST9->T9_NOME
	li:=Li+1
	@ li,001 psay "Marca..........: "+ST7->T7_NOME
	li:=Li+1
	@ li,001 psay "Contato........: "+SA1->A1_CONTATO
	li:=Li+1
	@ li,001 psay "Observacoes....: "+mv_par01
	li:=Li+1
   @ li,001 psay "Canal distrib..: "+alltrim(posicione("SX5",1,xFilial("SX5")+"ZE"+sa1->a1_codcan,"X5_DESCRI"))
   li:=Li+1		
	@ li,001 psay "                              D E C L A R A C A O"
	li:=Li+1
	li:=Li+1
    @ li,001 psay "Declaro para os devidos fins de controle da DIVIBOM DISTR. PROD. ALIM. LTDA que,"
	li:=Li+1
    @ li,001 psay "nesta data foi feita a Revisao Preventiva de minha conservadora,  graciosamente,"
	li:=Li+1
    @ li,001 psay "nos padroes da  Cia. O  servico  foi  executado  ,  sendo  por  nos  considerado"
	li:=Li+1
    @ li,001 psay "satisfatorio, pelo que aprovo. Senhor Cliente favor preencher o Horario de chega"
	li:=Li+1
    @ li,001 psay "da: ____:____ Hs e Horario de saida: ____:____ Hs, dos mecanicos de manutencao. "
	li:=Li+1
    @ li,001 psay "Data da Visita dos Tecnicos :   ___/___/___. Nome do Mecanico:________________________"
	li:=Li+1
    @ li,001 psay "OBS: Sr. Cliente favor  preencher  o  horario  da  chegada e saida dos tecnicos."
	li:=Li+1
	li:=Li+1
		
    @ li,001 psay "  CONSERVADORA QUE RETORNA              __________________________________"  
	li:=Li+1
    @ li,001 psay "  AF:________ NF:_________TIPO:_____       Assinatura do  Proprietario"
	li:=Li+1
	li:=Li+1
		
    @ li,001 psay "  CONSERVADORA PARA SOCORRO             __________________________________"
	li:=Li+1
    @ li,001 psay "  AF:________ NF:_________TIPO:_____       Nome legivel de quem assina"

	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1

Next

Set Device To Screen

If aReturn[5]==1
   Set Printer TO
   dbcommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT021A  ºAutor  ³Microsiga           º Data ³  07/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria Perguntas no SX1                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Observacoes        ?","","","mv_ch1","C",80,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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
