#INCLUDE "rwmake.ch"   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_BOL   ³ Autor ³ ALEXANDRE DALPIAZ     ³ Data ³ 28,05,02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ROTINA DE GERACAO DO ARQUIVO DE BOLETOS BANCARIOS          ³±±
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
User Function ML_BOL()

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
cPerg   :=Padr("KD1601",Len(SX1->X1_GRUPO))
nTipo   :=0
_FIM    :=0
nopc    :=1

ValidPerg()
If !Pergunte(cPerg,.t.)      // Pergunta no SX1
    Return
EndIf

Processa({ ||RptDetail() })

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_BOL    ºAutor  ³Microsiga           º Data ³  01/24/08   º±±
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

Local aCampos := {}

ProcRegua(val(mv_par06) - val(mv_par05) + 1)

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

   @ 200, 300 TO 300, 585 DIALOG oDlg1 TITLE "Seq. Boleto"
   @ 007, 005 Say "Num. Boleto Inic.: "
   @ 007, 050 GET _NumBco PICTURE "@E 999999999999999999" SIZE 60,15
   @ 032, 075 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
   @ 032, 105 BMPBUTTON TYPE 2 ACTION Execute(Final)
   ACTIVATE DIALOG oDlg1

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
//DbUseArea(.t.,,'\boletos\boletos.dbf','BOL',.f.,.f.)
cArq    := CriaTrab(aCampos,.T.)
DbUseArea (.T.,,cArq,"BOL",.F.,.F.)
Do While NetErr()
   If MsgBox('Outro usuario acessando o arquivo.','Tentar novamente?','YESNO')
      DbUseArea(.t.,,cArq,"BOL",.f.,.f.)
   Else
      Return
   EndIf
EndDo
zap

DbSelectArea("SE1")
DbSetOrder(1)
DbSeek(xFilial("SE1")+mv_par07+mv_par05,.t.)
Do While !Eof() .And. xFilial("SE1")==E1_FILIAL .And. E1_PREFIXO==mv_par07 .And. E1_NUM<=mv_par06

   IncProc()              // Termometro de Impressao

   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)

   If SA1->A1_BOLETO <> 'S'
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

   If SE1->E1_SALDO==0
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

      //DBSELECTAREA('SE1')
      //DBSKIP()
      //LOOP      

      If SE1->E1_PORT2<>mv_par01
         If MsgYesNo("Boleto Ja Impresso no Banco "+SE1->E1_PORT2+". Confirma Reimpressao?")
            nOpc := 1
         Else
            nOpc := 3
         Endif
         Do Case
            Case nOpc==2
          //   DbSelectArea("SE1")
          //   DbSkip()
          //   Loop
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
         DbSelectArea('BOL')
         RecLock('BOL',.t.)
         BOL->VENCIMENTO := SE1->E1_VENCTO
         BOL->DATADOC    := SE1->E1_EMISSAO
         BOL->NUMERODOC  := SE1->E1_NUM+" "+SE1->E1_PARCELA
         BOL->VALOR      := SE1->E1_SALDO
         _nDesconto      := SE1->E1_DECRESC    //(SE1->E1_VALOR * SA1->A1_DESCBOL) / 100
         If _nDesconto > 0
           BOL->DESCONTO   := tran(_nDesconto,'@E 999,999,999.99')
         EndIf
//       BOL->LINHA1     := _Instr1
//       BOL->LINHA2     := _Instr2
         BOL->LINHA3     := _Instr3
         BOL->LINHA4     := "NOTA FISCAL No.: " + SE1->E1_NUM
         BOL->SACADO     := SA1->A1_NOME + '   ' + SA1->A1_COD
         BOL->ENDERECO   := tran(SA1->A1_CEP,'@R 99999-999') + '  ' + AllTrim(SA1->A1_MUN)+"  "+SA1->A1_EST+"  "+AllTrim(SA1->A1_END)
         BOL->CGC        := TRAN(SA1->A1_CGC,"@R 99.999.999/9999-99") + '  ' + SA1->A1_INSCR
         MsUnLock()
         DbSelectArea('SE1')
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
      MsUnLock()

      _cCodBarras := ''

      _fCodBarras()

      _cDigitavel := ''
      _cCampo     := '0019' + substr(_cCodBarras,20,5)
      _DigVer()

      _cCampo     := substr(_cCodBarras,25,10)
      _DigVer()

      _cCampo     := substr(_cCodBarras,35,10)
      _DigVer()

      _dDatainic  := ctod('07/10/1997')
      _cDigitavel := _cDigitavel + substr(_cCodBarras,5,1) + '  '
      _cValor     := strzero(SE1->E1_SALDO,10,2)
      _cValor     := strzero(val(left(_cValor,7) + right(_cValor,2)),10)
      _cDigitavel := _cDigitavel + strzero(SE1->E1_VENCTO-_dDataInic,4) + _cValor

      DbSelectArea('BOL')
      RecLock('BOL',.f.)
      BOL->NOSSONUMER := SE1->E1_NUMBCO
      BOL->DIGITAVEL  := _cDigitavel
      BOL->BARCOD     := _cCodBarras
      MsUnLock()

      DbSelectArea("SEE")
      RecLock("SEE",.F.)
      SEE->EE_BOLATU:=_NumBco
      MsUnlock()
   Endif

   DbSelectArea("SE1")
   DbSkip()

Enddo

DbSelectArea('BOL')

If WWC==0
   MsgAlert("Nao Houve Bloquetos Selecionados p/ Impressao.")
   Return
EndIf

If int(lastrec()/2) <> lastrec()/2
    reclock('bol',.t.)
    MsUnLock()                   
Endif

_nLastRec := lastrec()

For _nI := 1 to _nLastrec / 2

   For _nh := 1 to 2

      If _nh == 1
         DbGoTo(_nI)
      Else
         DbGoTo((_nI*_nh/2) + (_nLastrec/2) )
      EndIf

       _aCampos := {}
       For _nJ := 1 to fCount()
           aAdd(_aCampos,FieldGet(_nJ))
       Next
    
       reclock('bol',.f.)
       BOL->NOSSONUMER := ''
       MsUnLock()

       reclock('bol',.t.)
       For _nJ := 1 to fCount()
           FieldPut(_nJ,_aCampos[_nJ])
       Next
       MsUnLock()                   

    Next

Next                

DbGoTop()
Do While !eof()
   If empty(BOL->NOSSONUMER)
      RecLock('BOL',.f.)
      DbDelete()
      MsUnLock()
   EndIf
   DbSkip()
EndDo

Pack

dbselectarea("BOL")
DbCloseArea()

If WWC==0
   MsgAlert("Nao Houve Bloquetos Selecionados p/ Impressao.")
Else

   winexec("S:\BOLETOSLASER\IMPDOC.EXE")

EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_BOL    ºAutor  ³Microsiga           º Data ³  01/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidPerg()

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
   Endif
Next
DbSelectArea(cAlias)
Return
                   

**************************
Static Function _fCodBarra
**************************

STR_NUM := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,}

STR_NUM[1]:=0
STR_NUM[2]:=0
STR_NUM[3]:=1
STR_NUM[4]:=9    && MOEDA

_dDatainic  := ctod('07/10/1997')
_XX := strzero(SE1->E1_VENCTO-_dDataInic,4)
STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))

_XX := STRZERO(SE1->E1_SALDO*100,10)
STR_NUM[10]:=VAL(SUBSTR(_XX,01,1))
STR_NUM[11]:=VAL(SUBSTR(_XX,02,1))
STR_NUM[12]:=VAL(SUBSTR(_XX,03,1))
STR_NUM[13]:=VAL(SUBSTR(_XX,04,1))
STR_NUM[14]:=VAL(SUBSTR(_XX,05,1))
STR_NUM[15]:=VAL(SUBSTR(_XX,06,1))
STR_NUM[16]:=VAL(SUBSTR(_XX,07,1))
STR_NUM[17]:=VAL(SUBSTR(_XX,08,1))
STR_NUM[18]:=VAL(SUBSTR(_XX,09,1))
STR_NUM[19]:=VAL(SUBSTR(_XX,10,1))

_XX := STRZERO(VAL(SE1->E1_NUMBCO),11)
STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))

_XX:=SEE->EE_AGENCIA
STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))

_XX := padl(alltrim(SEE->EE_CODEMP),8,'0')
STR_NUM[35]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[36]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[37]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[38]:=VAL(SUBSTR(_XX,4,1))
STR_NUM[39]:=VAL(SUBSTR(_XX,5,1))
STR_NUM[40]:=VAL(SUBSTR(_XX,6,1))
STR_NUM[41]:=VAL(SUBSTR(_XX,7,1))
STR_NUM[42]:=VAL(SUBSTR(_XX,8,1))
STR_NUM[43]:=1
STR_NUM[44]:=7

//---------------------------------- CALCULO DIGITO POS. 5

_nNum  := 9
_nSoma := 0
For _nI := 44 to 1 step -1

    If _nI == 5
      Loop
    EndIf

    If _nNum == 9
      _nNum := 2
    Else
      _nNum := _nNum +1
    EndIf

    _nMult := _nNum * Str_Num[_nI]
    //alert(str(_nNum) + str(str_num[_ni]) + str(_nMult))
    _nSoma := _nSoma + _nMult

Next

_nResto := Mod(_nSoma,11)
_nDV    := 11 - _nResto
//alert(str(_nsoma) + str(_nresto) + str(_ndv))

If _nDV > 9 .or. _nDV == 0
   _nDV := 1
EndIf

STR_NUM[5] := _nDV

_ccodbar := ""

For I := 1 to 44
    _ccodbar := _ccodbar + str(str_num[I],1,0)
Next

_cCodBarras := _cCodBar

Return


***********************
Static Function _DigVer
***********************

_nNum  := 1
_nSoma := 0

For _nI := len(_cCampo) to 1 step -1

    _nNum := iif(_nNum==1,2,1)

    _nMult := val(substr(_cCampo,_nI,1)) * _nNum
    
    If _nMult > 9
       _cNum  := strzero(_nMult,2)
       _nMult := val(left(_cNum,1)) + val(right(_cNum,1))
    EndIf

    _nSoma := _nSoma + _nMult

Next      

_nDV := (int(_nSoma/10) + 1 ) * 10
_nDV := _nDV - _nSoma

If _nDV == 10
   _nDv := 0
EndIf                   

_cDigitavel := _cDigitavel + alltrim(tran(_cCampo,'@R 99999.99999')) + str(_nDV,1) + '  '

Return

*********************
Static Function Final
*********************

_FIM:=1
Close(oDlg1)
Return

***********************
Static FUNCTION Z_DVBCO
***********************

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
