#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_BOLLZ  ºAutor  ³Jose Vergani        º Data ³  02/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Emissao de boleto laser para banco do Brasil                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_BOLLZ()

cPerg   := Padr("BLLSR",Len(SX1->X1_GRUPO))
nTipo   := 0
_FIM    := 0
nopc    := 1

_ValidPerg()
If !Pergunte(cPerg,.t.)      // Pergunta no SX1
	Return
EndIf

Processa({ ||RptDetail() })

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RptDetail monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()

ProcRegua(val(mv_par06) - val(mv_par05) + 1)

DbSelectArea("SEE")
DbSetOrder(1)
DbSeek(xFilial("SEE")+mv_par01+mv_par02+mv_par03+mv_par04)
If Found()
	_NumBco := SEE->EE_BOLATU
	_Instr1 := SEE->EE_INSTRU1
	_Instr2 := SEE->EE_INSTRU2
	_Instr3 := SEE->EE_INSTRU3
	_Instr4 := SEE->EE_INSTRU4
	
	If _NumBco<SEE->EE_BOLINI .or. _NumBco>SEE->EE_BOLFIN
		MsgAlert("Atencao! Intervalo Sequencia de Boleto Invalida.")
		Return
	EndIF
	
	@ 200, 300 TO 300, 585 DIALOG oDlg1 TITLE "Seq. Boleto"
	@ 007, 005 Say "Num. Boleto Inic.: "
	@ 007, 050 GET _NumBco PICTURE "@E 999999999999999999" SIZE 60,15
	@ 032, 075 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	@ 032, 105 BMPBUTTON TYPE 2 ACTION (Close(oDlg1),nOpc := 3)
	ACTIVATE DIALOG oDlg1 centered
	
	If _FIM == 1
		nOpc:=3
	EndIf
	
	Do Case
		Case nOpc==2
			Return
		Case nOpc==3
			Return
	EndCase
	
Else
	
	MsgAlert("Atencao! Nao Encontrado Dados Parametros Bancos.")
	Return
	
EndIf

WWC:=0
_aEstru := {}
aAdd(_aEstru,{'NOSSONUMER','C',13,0})
aAdd(_aEstru,{'VENCIMENTO','D',08,0})
aAdd(_aEstru,{'VALOR'     ,'N',12,2})
aAdd(_aEstru,{'NUMERODOC' ,'C',12,0})
aAdd(_aEstru,{'SACADO'    ,'C',40,0})
aAdd(_aEstru,{'ENDERECO'  ,'C',80,0})
aAdd(_aEstru,{'DATADOC'   ,'D',08,0})
aAdd(_aEstru,{'BARCOD'    ,'C',44,0})
aAdd(_aEstru,{'LINHA1'    ,'C',50,0})
aAdd(_aEstru,{'LINHA2'    ,'C',50,0})
aAdd(_aEstru,{'LINHA3'    ,'C',50,0})
aAdd(_aEstru,{'LINHA4'    ,'C',50,0})
aAdd(_aEstru,{'LINHA5'    ,'C',50,0})
aAdd(_aEstru,{'DIGITAVEL' ,'C',60,0})
aAdd(_aEstru,{'DESCONTO'  ,'C',15,0})
aAdd(_aEstru,{'CGC'       ,'C',50,0})

_cArqBol := CriaTrab(_aEstru,.t.)
DbUseArea(.t.,,_cArqBol,'BOL',.f.,.f.)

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
		
		If SE1->E1_PORT2<>mv_par01
			If MsgYesNo("Boleto Ja Impresso no Banco "+SE1->E1_PORT2+". Confirma Reimpressao?")
				nOpc := 1
			Else
				nOpc := 3
				exit
			Endif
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
		CASE mv_par01=="001"         //BANCO DO BRASIL
			DbSelectArea("BOL")
			RecLock("BOL",.T.)
			BOL->VENCIMENTO := SE1->E1_VENCTO
			BOL->DATADOC    := SE1->E1_EMISSAO
			BOL->NUMERODOC  := SE1->E1_NUM+" "+SE1->E1_PARCELA
			BOL->VALOR      := SE1->E1_SALDO
			_nDesconto      := SE1->E1_DECRESC    //(SE1->E1_VALOR * SA1->A1_DESCBOL) / 100
			If _nDesconto > 0
				BOL->DESCONTO   := tran(_nDesconto,'@E 999,999,999.99')
			EndIf
			BOL->LINHA1     := _Instr1
			BOL->LINHA2     := _Instr2
			BOL->LINHA3     := _Instr3
			//BOL->LINHA4     := "NOTA FISCAL No.: " + SE1->E1_NUM
			BOL->LINHA5     := _Instr4 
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
		MsUnLock("BOL")
		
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
		
		DbSelectArea("BOL")
		RecLock("BOL",.f.)
		BOL->NOSSONUMER := SE1->E1_NUMBCO
		BOL->DIGITAVEL  := _cDigitavel
		BOL->BARCOD     := _cCodBarras
		MsUnLock("BOL")
		
		DbSelectArea("SEE")
		RecLock("SEE",.F.)
		SEE->EE_BOLATU:=_NumBco
		MsUnlock("SEE")
	Endif
	
	DbSelectArea("SE1")
	DbSkip()
	
Enddo

DbSelectArea("BOL")

//u_showtrb("BOL")

If WWC==0
	MsgAlert("Nao Houve Bloquetos Selecionados p/ Impressao.")
	Return
EndIf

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
		
		reclock("BOL",.f.)
		BOL->NOSSONUMER := ""
		MsUnLock("BOL")
		
		reclock("BOL",.t.)
		For _nJ := 1 to fCount()
			FieldPut(_nJ,_aCampos[_nJ])
		Next
		MsUnLock("BOL")
		
//		u_showtrb("BOL")
		
	Next
	
Next

DbGoTop()
Do While !eof()
	If empty(BOL->NOSSONUMER)
		RecLock("BOL",.f.)
		DbDelete()
		MsUnLock("BOL")
	EndIf
	DbSkip()
EndDo

//u_showtrb("BOL")

Pack

If WWC==0
	MsgAlert("Nao Houve Bloquetos Selecionados p/ Impressao.")
Else
	
	dbselectarea("BOL")
	
	oFont8   := TFont():New("Times New Roman",,8 ,,.F.,,,,,.F.)
	oFont10CN:= TFont():New("Courier New",,10,,.T.,,,,,.F.)
	oFont10  := TFont():New("Times New Roman",,10,,.T.,,,,,.F.)
	oFont12  := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
	oFont14  := TFont():New("Times New Roman",,14,,.T.,,,,,.F.)
	oFont16n := TFont():New("Times New Roman",,15,,.T.,,,,,.F.)
	oFont24  := TFont():New("Times New Roman",,20,,.T.,,,,,.F.)
	
	//oPrn := TAVPrinter():New("Boleto Laser")
	oPrn := TMSPrinter():New("Boleto Laser")
	oPrn:Setup()           // Impressora Padrão
	oPrn:SetPortrait()     // ou SetLandScape()
	
	DbGoTop()
	
	Do While !eof()
		
		oPrn:StartPage()       // Inicia uma Nova Página
		_nLin := 0020 //-6
		For _nI := 1 to 2
			
			//If mv_par08 == 1 //lexmark T640
				// Recibo do sacado
				oPrn:Say( _nLin+0045, 0900, BOL->DIGITAVEL 								 , oFont10 )
				//_nLin -= 10 //10
				oPrn:Say( _nLin+0140, 1660, BOL->NOSSONUMER 								 , oFont10 )
				oPrn:Say( _nLin+0140, 2030, BOL->NUMERODOC 								 , oFont10 )
				oPrn:Say( _nLin+0215, 1660, DTOC(BOL->VENCIMENTO)						 , oFont10 )
				oPrn:Say( _nLin+0215, 2030, TRAN(BOL->VALOR		, '@E 999,999.99') , oFont10 )
				oPrn:Say( _nLin+0270, 0160, BOL->DESCONTO									 , oFont10 )
				oPrn:Say( _nLin+0338, 0160, BOL->SACADO    								 , oFont10 )
				
				// Ficha de compensacao
				oPrn:Say( _nLin+0510, 0900, BOL->DIGITAVEL 								 , oFont14 )
				oPrn:Say( _nLin+0610, 1900, DTOC(BOL->VENCIMENTO)						 , oFont10 )
				oPrn:Say( _nLin+0746, 0100, DTOC(BOL->DATADOC)							 , oFont10 )
				oPrn:Say( _nLin+0746, 0550, BOL->NUMERODOC 								 , oFont10 )
				oPrn:Say( _nLin+0746, 1100, '2'             								 , oFont10 )
				oPrn:Say( _nLin+0746, 1900, BOL->NOSSONUMER 								 , oFont10 )
				oPrn:Say( _nLin+0815, 2030, TRAN(BOL->VALOR		, '@E 999,999.99') , oFont10 )
				oPrn:Say( _nLin+0920, 1890, BOL->DESCONTO                   	 	 , oFont10 )
				                   	
				oPrn:Say( _nLin+1105, 0300, BOL->NUMERODOC  								 , oFont10 )
				
				oPrn:Say( _nLin+1210, 0160, BOL->SACADO    								 , oFont10 )
				oPrn:Say( _nLin+1250, 0160, BOL->ENDERECO  								 , oFont10 )
				oPrn:Say( _nLin+1290, 0160, BOL->CGC       								 , oFont10 )
			
			
			   MSBAR("INT25",12.54 * _nI + ((_nI-1)*1.5) ,1.00,BOL->BARCOD,oPrn,.F.,,,0.02300,1.2,,,,.F.)
			/*
			Else //Lexmark E120n
			   
			   // Recibo do sacado
				oPrn:Say( _nLin, 0900, BOL->DIGITAVEL 							      	 , oFont10 )
				_nLin -= 20
				oPrn:Say( _nLin+0085, 1700, BOL->NOSSONUMER 								 , oFont10 )
				oPrn:Say( _nLin+0090, 2055, BOL->NUMERODOC 								 , oFont10 )
				oPrn:Say( _nLin+0165, 1700, dtoc(BOL->VENCIMENTO)						 , oFont10 )
				oPrn:Say( _nLin+0165, 2105, tran(BOL->VALOR		, '@E 999,999.99') , oFont10 )
				oPrn:Say( _nLin+0240, 0040, BOL->DESCONTO									 , oFont10 )
				oPrn:Say( _nLin+0290, 0120, BOL->SACADO    								 , oFont10 )
				
				// Ficha de compensacao
				oPrn:Say( _nLin+0480, 0900, BOL->DIGITAVEL 								 , oFont14 )
				oPrn:Say( _nLin+0580, 1900, dtoc(BOL->VENCIMENTO)						 , oFont10 )
				oPrn:Say( _nLin+0725, 0100, dtoc(BOL->DATADOC)							 , oFont10 )
				oPrn:Say( _nLin+0725, 0550, BOL->NUMERODOC 								 , oFont10 )
				oPrn:Say( _nLin+0725, 1100, '2'             								 , oFont10 )
				oPrn:Say( _nLin+0720, 1900, BOL->NOSSONUMER 								 , oFont10 )
				oPrn:Say( _nLin+0805, 2050, tran(BOL->VALOR		, '@E 999,999.99') , oFont10 )
				oPrn:Say( _nLin+0890, 1890, BOL->DESCONTO                   	 	 , oFont10 )
				                   	
				oPrn:Say( _nLin+1110, 0250, BOL->NUMERODOC  								 , oFont10 )
								
				oPrn:Say( _nLin+1230, 0100, BOL->SACADO    								 , oFont10 )
				oPrn:Say( _nLin+1270, 0100, BOL->ENDERECO  								 , oFont10 )
				oPrn:Say( _nLin+1310, 0100, BOL->CGC       								 , oFont10 )
			   
			   MSBAR("INT25", 11.80 * _nI + ((_nI-1)*2.3) ,1.00,BOL->BARCOD,oPrn,.F.,,,0.02300,1.2,,,,.F.)
			EndIf
			*/
			DbSkip()
			If eof()
				Exit
			EndIf
			
			_nLin := 1665 //1645
		Next
		
		oPrn:EndPage()
		
	EndDo
	
	oPrn:Preview()       // Visualiza antes de imprimir
	oPrn:End()
	
EndIf

dbselectarea("BOL")
DbCloseArea()
fErase(_cArqBol + '.dbf')

Return

//FUNCAO QUE MONTA O CODIGO DE BARRAS
Static Function _fCodBarra()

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

Static Function _DigVer()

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

Static FUNCTION Z_DVBCO()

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

Static Function _ValidPerg()

   local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Numero Banco                 ?", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA6",""})
	AADD(_aRegs,{cPerg, "02", "Agencia                      ?", "",    "",    "mv_ch2", "C", 05, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "03", "Num Conta                    ?", "",    "",    "mv_ch3", "C", 10, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "04", "Sub Conta                    ?", "",    "",    "mv_ch4", "C", 03, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "05", "Duplicata inicial            ?", "",    "",    "mv_ch5", "C", 09, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "06", "Duplicata final              ?", "",    "",    "mv_ch6", "C", 09, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "07", "Prefixo                      ?", "",    "",    "mv_ch7", "C", 03, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
   //AADD(_aRegs,{cPerg, "08", "Impressora                   ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "T640",       "",           "",           "",   "",   "E120n",      "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
   
	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()
         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock()
   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip()
   enddo
   
   restarea(_aArea)
Return
