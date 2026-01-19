#INCLUDE "rwmake.ch"

User Function KD16001()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16001  ³ Autor ³ Evandro Mugnol        ³ Data ³ 22.07.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Emissao de Boleto Bancario                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#IFNDEF WINDOWS
   #DEFINE PSAY SAY
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // Cod. Banco                                   ³
//³ mv_par02     // Agencia                                      ³
//³ mv_par03     // Conta                                        ³
//³ mv_par04     // Sub Conta                                    ³
//³ mv_par05     // Duplicata Inicial                            ³
//³ mv_par06     // Duplicata Final                              ³
//³ mv_par07     // Prefixo                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString :="SE1"
titulo  :="Emissao de Boletos"
cDesc1  :="Este programa tem como objetivo, Imprimir Boletos Bancarios da"
cDesc2  :="Divibom Distribuidora de Produtos Alimenticios Ltda."
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1601",Len(SX1->X1_GRUPO))
wnrel   :="BOLETO"
nTipo   :=0
_FIM    :=0

NOPC:=1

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
   RptStatus({|| RptDetail()})
   Return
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
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SEE")
DbSetOrder(1)
DbSeek(xFilial("SEE")+mv_par01+mv_par02+mv_par03+mv_par04)
If Found()
   _NumBco := SEE->EE_BOLATU
   _Instr1 := SEE->EE_INSTRU1
   _Instr2 := SEE->EE_INSTRU2
   _Instr3 := SEE->EE_INSTRU3

   If _NumBco<SEE->EE_BOLINI .or. _NumBco>SEE->EE_BOLFIN
      MsgAlert("Atencao! Intervalo Sequencia de Boleto Invalida.")
      Return
   EndIF

   @ 200, 300 TO 300, 585 DIALOG oRefresh TITLE "Seq. Boleto"
   @ 007, 005 Say "Num. Boleto Inic.: "
   @ 007, 050 GET _NumBco PICTURE "@E 999999999999999999"
   @ 032, 075 BMPBUTTON TYPE 1 ACTION Close(oRefresh)
   @ 032, 105 BMPBUTTON TYPE 2 ACTION Final()
   ACTIVATE DIALOG oRefresh

   IF _FIM==1
      nOpc:=3
   Endif
 
   Do Case
      Case nOpc==2
         Return
      Case nOpc==3
         Return
   EndCase

Else

   MsgAlert("Atencao! Nao Econtrado Dados Parametros Bancos.")
   Return

EndIf

WWC:=0

DbSelectArea("SE1")
DbSetOrder(1)
DbSeek(xFilial("SE1")+mv_par07+mv_par05,.t.)

@ li, 000 PSAY CHR(27)+"0"         && OITAVOS
@ li, 001 PSAY CHR(18)

Do While !Eof() .And. xFilial("SE1") == E1_FILIAL .And. E1_PREFIXO==mv_par07 .And. E1_NUM<=mv_par06

   IncRegua()              // Termometro de Impressao

   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
   If SA1->A1_BOLETO == "N"
      DbSelectArea("SE1")
      DbSkip()
      Loop
   EndIf

   If _NumBco<SEE->EE_BOLINI .Or. _NumBco>SEE->EE_BOLFIN
      MsgAlert("Atencao! Intervalo Sequencia de Boleto Invalida!")
      DbSelectArea("SE1")
      DbSkip()
      Loop
   EndIf

   If SE1->E1_VALOR==0
      DbSelectArea("SE1")
      DbSkip()
      Loop
   EndIf

   If !Empty(SE1->E1_HIST)
      DbSelectArea("SE1")
      DbSkip()
      Loop
   EndIf

   If SE1->E1_BOLIMP=="S"
      If SE1->E1_PORT2<>mv_par01
         If MsgYesNo("Boleto Ja Impresso no Banco "+SE1->E1_PORT2+". Confirma Reimpressao?")
            nOpc := 1
         Else
            nOpc := 3
         Endif
         Do Case
            Case nOpc==2
               DbSelectArea("SE1")
               DbSkip()
               Loop
            Case nOpc==3
               Exit
         EndCase
      EndIf
      If MsgYesNo("Boleto "+AllTrim(STR(_NumBco,18,0))+" Ja Impresso Confirma Reimpressao?")
         nOpc := 1
      Else
         nOpc := 3
      Endif
      Do Case
         Case nOpc==2
            DbSelectArea("SE1")
            DbSkip()
            Loop
         Case nOpc==3
            Exit
      EndCase
   EndIf

   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
   If !Found()
      MsgAlert("Cliente/Loja "+SE1->E1_CLIENTE+" "+SE1->E1_LOJA+" Nao Cadastrado!")
      DbSelectArea("SE1")
      DbSkip()
      Loop
   EndIf

   _Flag1:=0

   DO CASE   
      CASE mv_par01=="001"        && BCO DO BRASIL
         li:=li+2
         @ li, 052 PSAY SE1->E1_VENCTO
         li:=li+4
         @ li, 000 PSAY Dtoc(SE1->E1_EMISSAO)+"   "+SE1->E1_NUM+" "+SE1->E1_PARCELA
         li:=li+2
         @ li, 002 PSAY "45489"
         @ li, 048 PSAY SE1->E1_VALOR Picture "@E 999,999,999.99"
         li:=li+2
         @ li, 048 PSAY (SE1->E1_VALOR * SA1->A1_DESCBOL) / 100 Picture "@E@Z 999,999,999.99"
         li:=li+1
         @ li, 001 PSAY _Instr1
         li:=li+1
         @ li, 001 PSAY _Instr2
         li:=li+1
         @ li, 001 PSAY _Instr3
         li:=li+2
//       If SE1->E1_TAXABOL > 0
//          @ li, 001 PSAY "Tarifa Bancaria R$ "+alltrim(str(SE1->E1_TAXABOL,12,2))
//       Endif
         li:=li+1
         @ li, 001 PSAY "NOTA FISCAL No.: "+SE1->E1_NUM
         li:=li+4
         @ li, 001 PSAY SA1->A1_NOME
         @ li, 056 PSAY SA1->A1_COD
         li:=li+1
         @ li, 001 PSAY SA1->A1_CEP Picture "@R 99999-999"
         @ li, 012 PSAY AllTrim(SA1->A1_MUN)+"  "+SA1->A1_EST+"  "+AllTrim(SA1->A1_END)
         li:=li+1
         @ li, 001 PSAY SA1->A1_CGC Picture "@R 99.999.999/9999-99"
         @ li, 026 PSAY SA1->A1_INSCR
         li:=li+10
         _Flag1:=1

   OTHERWISE

         MsgAlert("Banco / Tipo Formulario Nao Disponivel.")
         Exit

   ENDCASE

   If _Flag1==1
      DbSelectArea("SE1")
      RecLock("SE1",.F.)
      DO CASE
         CASE mv_par01=="001"
            _char2:=StrZero(_NumBco,11,0)
            Z_DVBCO()
            SE1->E1_NUMBCO:=StrZero(_NumBco,11,0)+"-"+_char2
            SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
            _NumBco:=_NumBco+1
      ENDCASE
      SE1->E1_PORT2  := mv_par01
      SE1->E1_BOLIMP := "S"
      WWC:=WWC+1
      DbSelectArea("SEE")
      RecLock("SEE",.F.)
      SEE->EE_BOLATU:=_NumBco
      MsUnlock()
   Endif

   DbSelectArea("SE1")
   MsUnlock()
   DbSkip()

Enddo

@ li, 000 PSAY CHR(27)+"2"         && SEXTOS
If WWC==0
   MsgAlert("Nao Houve Bloquetos Selecionados p/ Impressao.")
EndIf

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

static Function ValidPerg()

cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Numero Banco       ?","Numero Banco       ?","Numero Banco       ?","mv_ch1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA6",""})
AADD(aRegs,{cPerg,"02","Agencia            ?","Agencia            ?","Agencia            ?","mv_ch2","C",05,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Num Conta          ?","Num Conta          ?","Num Conta          ?","mv_ch3","C",10,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Sub Conta          ?","Sub Conta          ?","Sub Conta          ?","mv_ch4","C",03,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Duplicata inicial  ?","Duplicata inicial  ?","Duplicata inicial  ?","mv_ch5","C",09,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Duplicata final    ?","Duplicata final    ?","Duplicata final    ?","mv_ch6","C",09,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Prefixo            ?","Prefixo            ?","Prefixo            ?","mv_ch7","C",03,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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
   Endif]
Next
DbSelectArea(cAlias)
Return



Static FUNCTION Z_DVBCO
* Syntax: Z_DVBCO( <expC1>,<expC2> )  && cod. banco e Nosso Numero
* Return: Retorna <expN1> - Retorna Digito Verificador p/ Banco
do case
   case mv_par01=="237"  && P/ BRADESCO
      _num3 := (val(subs(_char2,1,1)) * 7) +;
                     (val(subs(_char2,2,1)) * 6) + (val(subs(_char2,3,1)) * 5) +;
                     (val(subs(_char2,4,1)) * 4) + (val(subs(_char2,5,1)) * 3) +;
                     (val(subs(_char2,6,1)) * 2) + (val(subs(_char2,7,1)) * 7) 
      _num3:=_num3+  (val(subs(_char2,8,1)) * 6) + (val(subs(_char2,9,1)) * 5) +;
                     (val(subs(_char2,10,1)) * 4) + (val(subs(_char2,11,1)) * 3) +; 
                     (val(subs(_char2,12,1)) * 2)
      _num2  := mod(_num3,11)
      if (_num2 == 0) .or. (_num2 == 1)
         if (_num2 == 0)
            _char2 := "0"
         else
            _char2 := "P"
         endif
      else
         _num4  := 11 - _num2
         _char2 := str(_num4,1)
      endif
   case mv_par01=="001"  && P/ BANCO DO BRASIL
      _num3 := (val(subs(_char2,1,1)) * 7) +;
                     (val(subs(_char2,2,1)) * 8) + (val(subs(_char2,3,1)) * 9) +;
                     (val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 3) +;
                     (val(subs(_char2,6,1)) * 4) + (val(subs(_char2,7,1)) * 5) 
      _num3:=_num3+  (val(subs(_char2,8,1)) * 6) + (val(subs(_char2,9,1)) * 7) +;
                     (val(subs(_char2,10,1)) * 8) + (val(subs(_char2,11,1)) * 9)
      _num2  := mod(_num3,11)
      if _num2==10
         _char2:="X"
      else
         _char2:=str(_num2,1)
      endif
   case mv_par01=="041"    && P/ BANRISUL
      _num3 := (val(subs(_char2,1,1)) * 1) - iif(val(subs(_char2,1,1)) * 1 >9,9,0) +;
                (val(subs(_char2,2,1)) * 2) - iif(val(subs(_char2,2,1)) * 2 >9,9,0) +;
                (val(subs(_char2,3,1)) * 1) - iif(val(subs(_char2,3,1)) * 1 >9,9,0) +;
                (val(subs(_char2,4,1)) * 2) - iif(val(subs(_char2,4,1)) * 2 >9,9,0) +;
                (val(subs(_char2,5,1)) * 1) - iif(val(subs(_char2,5,1)) * 1 >9,9,0) 
  _num3:=_num3+ (val(subs(_char2,6,1)) * 2) - iif(val(subs(_char2,6,1)) * 2 >9,9,0) +;
                (val(subs(_char2,7,1)) * 1) - iif(val(subs(_char2,7,1)) * 1 >9,9,0) +;
                (val(subs(_char2,8,1)) * 2) - iif(val(subs(_char2,8,1)) * 2 >9,9,0)
      if _num3<10
         _num2:=_num3
      else
         _num2 := mod(_num3,10)
      endif
      if _num2 == 0
         _num4 := 0
      else
         _num4 := 10 - _num2
      endif
      _char2 := _char2+str(_num4,1)
      _num3 := (val(subs(_char2,1,1)) * 4) +;
                     (val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
                     (val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
                     (val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
                     (val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
     if _num3<11
        _num2:=_num3
     else
        _num2 := mod(_num3,11)
     endif
     if _num2 == 1
        IF VAL(RIGHT(_CHAR2,1))+1==10
           _CHAR2:=LEFT(_CHAR2,8)+"0"
        ELSE
           _CHAR2:=LEFT(_CHAR2,8)+STR(VAL(RIGHT(_CHAR2,1))+1,1)
        ENDIF
        _num3 := (val(subs(_char2,1,1)) * 4) +;
                  (val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
                  (val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
                  (val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
                  (val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
        if _num3<11
           _num2:=_num3
        else
           _num2 := mod(_num3,11)
        endif
     endif
     if _num2 == 0
        _num4 := 0
     else
        _num4 := 11 - _num2
     endif
     _char2 := right(_char2,1)+str(_num4,1)
   case mv_par01=="399"  && P/ HSBC Bamerindus
      _num3 := (val(subs(_char2,1,1)) * 5) +;
                     (val(subs(_char2,2,1)) * 4) + (val(subs(_char2,3,1)) * 3) +;
                     (val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 7) +;
                     (val(subs(_char2,6,1)) * 6) + (val(subs(_char2,7,1)) * 5) 
      _num3:=_num3+  (val(subs(_char2,8,1)) * 4) + (val(subs(_char2,9,1)) * 3) +;
                     (val(subs(_char2,10,1)) * 2)
      _num2  := Mod(_num3,11)
      if _num2==0 .or. _num2==1
         _char2:="0"
      else
         _char2:=str(11-_num2,1)
      endif
   case mv_par01=="008"  && MERIDIONAL         
      _num3 := (val(subs(_char2,01,1)) * 5) +;
               (val(subs(_char2,02,1)) * 4) +;
               (val(subs(_char2,03,1)) * 3) +;
               (val(subs(_char2,04,1)) * 2) +;
               (val(subs(_char2,05,1)) * 7) +;
               (val(subs(_char2,06,1)) * 6) +;
               (val(subs(_char2,07,1)) * 5) +;
               (val(subs(_char2,08,1)) * 4) +;
               (val(subs(_char2,09,1)) * 3) +;
               (val(subs(_char2,10,1)) * 2) 
      _num2 := mod(_num3,11)
      if _num2 == 0
         _num4 := 0
      else
         _num4 := 11 - _num2
      endif
      if _num2 == 1
         _num4 := 6
      endif
     _char2 := str(_num4,1)
endcase

return



static Function Final

_FIM:=1

Return
