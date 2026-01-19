#include "RWMAKE.CH"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPAGFOR    บAutor  ณMicrosiga           บ Data ณ  10/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera informa็๕es para o CNAB                               บฑฑ
ฑฑบVersใo    ณ 2.0                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function PAGFOR(_cOp)
Local _Juros:=  0
Local _nLote:=  0
Local _aArea:= ""

SetPrvt("_COP,_CAGENCIA,_CDVAGENCIA,_CNUMCC,_CDVNUMCC")
SetPrvt("_CDV,_CRETURN,_NRETURN")

_cReturn  := ""
_nReturn  := 0


If _cOp == "1"    // obter c๓digo do banco
	
	If SEA->EA_MODELO== "30" .OR. SEA->EA_MODELO=="31"  // boleto bancario
		_cReturn:= SubStr(SE2->E2_CODBAR,1,3)
	ElseIf SEA->EA_MODELO=="01" .OR. SEA->EA_MODELO=="03" .OR. SEA->EA_MODELO=="41" // Cred C/C ou DOC OU TED
		_cReturn:= ALLTRIM(SA2->A2_BANCO)
	Else
		_cReturn:= " "
	EndIf
	
ElseIf _cOp == "2"
	
	If SEA->EA_MODELO == "01" .OR. SEA->EA_MODELO == "03" .OR. SEA->EA_MODELO == "41"
		
		_cAgencia :=  Alltrim(SA2->A2_AGENCIA)
		
		If AT("-",_cAgencia) > 0
			_cAgencia := Substr(_cAgencia,1,AT("-",_cAgencia)-1)
		Endif
		
		_cAgencia := STRTRAN(_cAgencia,".","")
		
		_cAgencia := strzero(val(_cAgencia),5)
		
		_DVAgencia :=  Alltrim(SA2->A2_AGENCIA)
		
		If AT("-",_DVAgencia) > 0
			_DVAgencia := Substr(_DVAgencia,AT("-",_DVAgencia)+1,1)
		Else
			_DVAgencia := Space(1)
		Endif
		
		_cReturn := _cAgencia + _DVAgencia
		
	ElseIf SEA->EA_MODELO == "30"
		
		If !EMPTY(ALLTRIM(SE2->E2_CODBAR))
			_Agencia  :=  "0" + SUBSTR(SE2->E2_CODBAR,20,4)
			
			_RETDIG := " "
			_DIG1   := SUBSTR(SE2->E2_CODBAR,20,1)
			_DIG2   := SUBSTR(SE2->E2_CODBAR,21,1)
			_DIG3   := SUBSTR(SE2->E2_CODBAR,22,1)
			_DIG4   := SUBSTR(SE2->E2_CODBAR,23,1)
			
			_MULT   := (VAL(_DIG1)*5) +  (VAL(_DIG2)*4) +  (VAL(_DIG3)*3) +   (VAL(_DIG4)*2)
			_RESUL  := INT(_MULT /11 )
			_RESTO  := INT(_MULT % 11)
			_DIGITO := 11 - _RESTO
			
			_RETDIG := IF( _RESTO == 0,"0",IF(_RESTO == 1,"0",ALLTRIM(STR(_DIGITO))))
			
			_Agencia:= _Agencia + _RETDIG
			_cReturn:= _Agencia
		EndIf
	Else
		_Agencia:= replicate("0",5)
		_cReturn:= _Agencia
	EndIf
	
ElseIf _cOp == "3"  // CONTA CORRENTE DO FORNECEDOR
	
	If SEA->EA_MODELO == "01" .OR. SEA->EA_MODELO == "03" .OR. SEA->EA_MODELO == "41"
		
		_cNumCC :=  Alltrim(SA2->A2_NUMCON)
		
		If AT("-",_cNumCC) > 0
			_cNumCC := Substr(_cNumCC,1,AT("-",_cNumCC)-1)
		Endif
		
		_cNumCC := StrZero(val(_cNumCC),13)
		
		_cDVNumCC :=  Alltrim(SA2->A2_NUMCON)
		
		If AT("-",_cDVNumCC) > 0
			_cDVNumCC := Substr(_cDVNumCC,AT("-",_cDVNumCC)+1,2)
		Else
			_cDVNumCC := Space(1)
		Endif
		
		_cReturn := _cNumCC + _cDvNumCC
		
	ElseIf SEA->EA_MODELO == "30"
		
		_Ctaced  :=  STRZERO(VAL(SUBSTR(SE2->E2_CODBAR,37,7)),13,0)
		
		_RETDIG := " "
		_DIG1   := SUBSTR(SE2->E2_CODBAR,37,1)
		_DIG2   := SUBSTR(SE2->E2_CODBAR,38,1)
		_DIG3   := SUBSTR(SE2->E2_CODBAR,39,1)
		_DIG4   := SUBSTR(SE2->E2_CODBAR,40,1)
		_DIG5   := SUBSTR(SE2->E2_CODBAR,41,1)
		_DIG6   := SUBSTR(SE2->E2_CODBAR,42,1)
		_DIG7   := SUBSTR(SE2->E2_CODBAR,43,1)
		
		_MULT   := (VAL(_DIG1)*2) +  (VAL(_DIG2)*7) +  (VAL(_DIG3)*6) +   (VAL(_DIG4)*5) +  (VAL(_DIG5)*4) +  (VAL(_DIG6)*3)  + (VAL(_DIG7)*2)
		_RESUL  := INT(_MULT /11 )
		_RESTO  := INT(_MULT % 11)
		_DIGITO := STRZERO((11 - _RESTO),1,0)
		
		_RETDIG := IF( _resto == 0,"0",IF(_resto == 1,"P",_DIGITO))
		_Ctaced:= _Ctaced + _RETDIG
		_cReturn:= _CtaCed
	Else
		_Ctaced:= replicate("0",15)
		_cReturn:= _CtaCed
	EndIf
	
ElseIf _cOP == "4"   // carteira
	
	_RetCar:= "000"
	
	If SubStr(SE2->E2_CODBAR,01,3) == "237"
		
		_RetCar := StrZero(Val(SubStr(SE2->E2_CODBAR,24,2)),3)
		
	EndIf
	
	_cReturn := StrZero(Val(_RetCar),3)
	
ElseIf _cOP ==  "5"  // nosso numero
	
	_RetNos:= REPLICATE("0",12)
	
	If SEA->EA_MODELO == "30"   // titulos Bradesco
		_RetNos := SubStr(SE2->E2_CODBAR,26,11)
	Else
		_RetNos:= REPLICATE("0",12)
	EndIf
	
	_cReturn:= _RetNos
	
ElseIf _cOP == "6"  // fator de vencimento
	
	_FtVen:= "0000"
	
	If SEA->EA_MODELO == "30" .OR. SEA->EA_MODELO == "31"
		_FtVen:= SubStr(SE2->E2_CODBAR,6,4)
	Else
		_FtVen:= "0000"
	EndIf
	
	_cReturn:= _FtVen
	
ElseIf _cOP == "7"  // Valor do Documento
	
	_nValor:= Replicate("0",10)
	
	If SEA->EA_MODELO  == "30" .OR. SEA->EA_MODELO == "31"
		
		_nValor := SubStr(SE2->E2_CODBAR,10,10)
		
	Elseif SEA->EA_MODELO =="01" .OR. SEA->EA_MODELO =="03"
		
		_nVlTit:= SE2->E2_SALDO
		
		_nAbat := SOMAABAT(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",1,dDataBase,SE2->E2_FORNECE+SE2->E2_LOJA)
		
		If _nAbat != 0
			_nVlTit := _nVlTit - _nAbat
		EndIf
		
		_nValor := Strzero((_nVlTit*100),10)
		
	Endif
	
	_cReturn:= _nValor
	
ElseIf _cOP == "8"  //Valor do Pagamento
	
	_nVlTit:= SE2->E2_SALDO
	
	_nAbat := SOMAABAT(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",1,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)
	
	If _nAbat != 0
		_nVlTit := _nVlTit - _nAbat
	EndIf
	_cValout = ""
	_nValout = 0
	_cValout = POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
    _nValout = POSICIONE("FKD",1,SE2->E2_FILIAL+"000001" + _cValout,"FKD_VALOR")                                                                                                                                                                                         
	
	_cValjur = ""
	_nValjur = 0
	_cValjur = POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
    _nValjur = POSICIONE("FKD",1,SE2->E2_FILIAL+"000002" + _cValjur,"FKD_VALOR")                                                                                                                                                                                         

    _cValmult = ""
	_nValmult = 0
	_cValmult = POSICIONE("FK7",2,SE2->E2_FILIAL+"SE2"+SE2->E2_FILIAL+"|"+SE2->E2_PREFIXO+"|"+SE2->E2_NUM+"|"+SE2->E2_PARCELA+"|"+SE2->E2_TIPO+"|"+SE2->E2_FORNECE+"|"+SE2->E2_LOJA,"FK7_IDDOC")
    _nValmult = POSICIONE("FKD",1,SE2->E2_FILIAL+"000003" + _cValmult,"FKD_VALOR")                                                                                                                                                                                         

	//_nVlPag:= _nVlTit + (SE2->E2_MULTA + SE2->E2_VALJUR + SE2->E2_JUROS + SE2->E2_ACRESC + SE2->E2_XVALOUT) - (SE2->E2_DECRESC + SE2->E2_DESCONT)
	//_nVlPag:= _nVlTit + (SE2->E2_VALJUR + SE2->E2_ACRESC + nSE2->E2_XVALOUT) - SE2->E2_DECRESC 	
	_nVlPag:= _nVlTit + (SE2->E2_VALJUR + SE2->E2_ACRESC + _nValout + _nValjur + _nValmult) - SE2->E2_DECRESC 	
	

	//If SEA->EA_MODELO $ "01/03/05/13/41/43"
		_cReturn := STRZERO(_nVlPag *100,15) // SE2->E2_SALDO verificar pois sempre da erro de arredondamento
	//Else
	//	_cReturn := Strzero((_nVlPag * 100),Iif(SEA->EA_MODELO $ '16/17/21/22/28/35',14,15),0) //Strzero(Int(Round(_nVlPag,2) * 100) foir retirado por dar diferen็a de centavos
	//End
ElseIf _cOP == "9"     // Campo livre tipo de modalidade tratam tudo aqui
	
	_cMod  := Space(40)
	
	If SEA->EA_MODELO $ "01/03/05/41" // SE FOR DOC/TED/CC
		_cMod := "C000000"
		
		_cTpCred:= "01"    // DOC para conta corrente
		
		_cReturn := _cMod + _cTpCred
		
	ElseIf SEA->EA_MODELO == "01"    // SE FOR CREDITO EM C/C
		_cReturn := Space(40)
		
	ElseIf SEA->EA_MODELO == "31" .OR. SEA->EA_MODELO=="30"  // BOLETOS
		_CpoLiv:= SubStr(SE2->E2_CODBAR,20,25)
		_cDvBar:= SubStr(SE2->E2_CODBAR,5,1)
		_cMoeda:= SubStr(SE2->E2_CODBAR,4,1)
		_cReturn := _CpoLiv + _cDvBar + _cMoeda
	EndIf
	
ElseIf _cOP == "10"
	
	If SEA->EA_MODELO == "01"  // Credito em C/C
		_cReturn := "01"
	ElseIF SEA->EA_MODELO == "03"   // TED STR
		_cReturn := "03"
	ElseIf 	SEA->EA_MODELO == "30"   // Boleto Bradesco
		_cReturn := "31"
	ElseIf 	SEA->EA_MODELO == "31"   // Boleto Outros Bancos
		_cReturn := "31"
	ElseIf 	SEA->EA_MODELO == "41"   // Boleto Outros Bancos
		_cReturn := "08"
	EndIf
	
ElseIf _cOP == "11"
	
	_nTamCpf:= " "
	_cCPF   := " "
	_cCtlCpf:= " "
	_cNum:=" "
	
	If SA2->A2_TIPO<>'F'
		_cReturn:= Strzero(val(SA2->A2_CGC),15)
		
	Else
		_nTamCpf:= len(Alltrim(SA2->A2_CGC))
		_cNum:= Alltrim(SA2->A2_CGC)
		_cCPF   := Substr(_cNum,1,_nTamCpf-2)  // -2 para tirar o controle do CPF
		_cCtlCpf:= RIGHT(alltrim(SA2->A2_CGC),2)
		// base                + filial   + controle
		_cReturn:= Strzero(val(_cCPF),9) + "0000" + _cCtlCpf
	EndIf
	
ElseIf _cOP == "12"  // zerar o campo que acumula o valor total dos pagamentos para o proximo arquivo de remessa.
	
	RecLock("SEE",.F.)
	SEE->EE_VALTOT := 0
	MsUnlock()
	// Zero as variaveis publicas, pois ้ trailer de lote
	_nTotEnt   := 0
	_nTotAcres := 0
	_nTotGps   := 0
	_nSubDar   := 0
	_nTotDar   := 0
	_cReturn:= ""
ElseIf _cOP == '13'  // Data para desconto
	
	IF SUBSTR(SE2->E2_CODBAR,6,14) == "00000000000000" .AND. SUBSTR(SE2->E2_CODBAR,1,3) # "   "
		_cReturn := "00000000"
	Else
		_cReturn := IF((SE2->E2_VALOR-SE2->E2_SALDO+SE2->E2_DESCONT) = 0,"00000000",DTOS(SE2->E2_VENCREA))
	END
ElseIf _cOP == '14'  // Vou guardando o numero do lote, pois se mudar deverei colocar no proximo registro
	_nLote:= Val(SEE->EE_LOTE)
	_nLote:= _nLote + 1
	RecLock("SEE",.F.)
	SEE->EE_LOTE  := StrZero(_nLote,4)     // nTotCnab2 foi retirado
	MsUnlock()
	_cReturn:= " "
ElseIf _cOP == '15'  // Volto o numero de lote
	RecLock("SEE",.F.)
	SEE->EE_LOTE := '0001'
	MsUnlock()
	_cReturn:= " "
ElseIf _cOP == '16' // Totais no Trailer de lote
	If _cTIPOPAG == "22"    // Somatoria para tributos SEA->EA_TIPOPAG
		If SEE->EE_CODIGO = "341" .and. _cMODELO = '19' // O itau trata IPTU Diferente
			_cReturn:= STRZERO((SEE->EE_VALTOT*100),18)+"000000000000000"
		Else
			_cReturn:= Iif(_cModelo $ '17',STRZERO((_nTotGPS*100),14),STRZERO((_nTotDar*100),14) )
			_cReturn+= STRZERO((_nTotEnt*100),14)
			_cReturn+= STRZERO((_nSubdar*100),14)
			_cReturn+= STRZERO((_nTotDar+_nSubDar)*100,14)
		End
	Else
		_cReturn:= STRZERO((SEE->EE_VALTOT*100),18)
		If _cMODELO $ "13/16/17/18/21" .AND. SEE->EE_CODIGO <> "341" //SEA->EA_MODELO
			_cReturn+=SPACE(15)
		Else
			If _cMODELO $ "13" .and. SEE->EE_CODIGO = "341" // SEA->EA_MODELO  Concessionarias
				_cReturn:= _cReturn+"000000000000000"
			ElseIf SEE->EE_CODIGO = "399" .and. _cMODELO $ "01/03/41/43"
				_cReturn:= Space(3)+STRZERO((SEE->EE_VALTOT*100),15)
			Else
				_cReturn:= _cReturn+"000000000000000000"
			End
		End
	End
	_nSeq:= _nSeq + (nSeq+1)
	nSeq:= 1
	_nTotReg:= 0 // Zero o contator TED/DOC
	_lReg:= .F.  // coloco fal็o para o contatdo de TED/DOC/CC
	_cTIPOPAG  := Nil  // Anulo a variavel tipo pagamento
	_cMODELO   := Nil  // Anulo a Variavel modelo pagamento
ElseIf _cOP == '17'
	_lJaSoma:= .F.  // Esta varial logica ้ usada no ponto de entrada favor nใo mudar
	_cReturn:= ' '
ElseIf _cOP == '18'	 // Usado para trazer melhor os campos agencia e c/c para Itau e Brasil DOC/TED
	If SEE->EE_CODIGO = '341'
		_cReturn := strzero(val(SA2->A2_agencia),5)+" "
		_cReturn += strzero(val(Left(Alltrim(SA2->A2_NumCon),Len(AllTrim(SA2->A2_NumCon))-1)),12,0)+" "+Right(alltrim(SA2->A2_NUMCON),1)
	ElseIf SEE->EE_CODIGO = '399'
		_cReturn := strzero(val(SA2->A2_agencia),5)+" "
		_cReturn += strzero(val(Left(Alltrim(SA2->A2_NumCon),Len(AllTrim(SA2->A2_NumCon))-1)),11,0)+Right(alltrim(SA2->A2_NUMCON),1)+" "
	Else
		_cReturn := strzero(val(SA2->A2_agencia),6)
		_cReturn += strzero(val(Left(Alltrim(SA2->A2_NumCon),Len(AllTrim(SA2->A2_NumCon))-1)),12,0)+Right(alltrim(SA2->A2_NUMCON),1)+" "
	End
ElseIF _cOP == '19'
	IF SEA->EA_MODELO $ "03/41/43" .AND. SA2->A2_BANCO # SEE->EE_CODIGO // TED/DOC para outros bancos deverใo ser borderos separados
		_cReturn:= "03"
	ElseIF SEA->EA_MODELO $ "03/41/43" .And. SA2->A2_BANCO = SEE->EE_CODIGO // TED/DOC para mesmo banco deverแ ser border๔ separados
		_cReturn:= "01"
	ElseIF SEA->EA_MODELO = '30' .and. SEE->EE_CODIGO # SUBSTR(SE2->E2_CODBAR,1,3) // Pagamento Boletos para outro banco
		_cReturn:= '31'
	ElseIf SEA->EA_MODELO $ '31' .and. SEE->EE_CODIGO = SUBSTR(SE2->E2_CODBAR,1,3) // Pagamentos Boletos para o mesmo banco
		_cReturn:= '30'
	Else
		_cReturn:= SEA->EA_MODELO
	End
ElseIf _cOP == '20'
	IF SEE->EE_CODIGO = "001"
		_cReturn:= STRZERO(VAL(SEE->EE_CODEMP),9,0)+"0126"
	ElseIf SEE->EE_CODIGO $ '275/279/399' // Real / HSBC
		_cReturn:= SEE->EE_CODEMP
	Else
		_cReturn:= ' '
	End
ElseIf _cOP == '21'	
    If SEE->EE_CODIGO = '353' // Especifico para bancos que usam historio no pagamento.
    	_cReturn:= SUBS(TIME(), 1, 2) + SUBS(TIME(), 4, 2)+Space(11)+'00183'
    Else
    	_cReturn:= ' '
    End
EndIf

Return(_cReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTRFCODBAR บAutor  ณ                    บ Data ณ  03/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTransforma a linha digitavel em codigo de barras.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*User Function TRFCODBAR()
Local cMonta1 := ""
Local cMonta2 := ""
Local cMonta3 := ""
Local cMonta4 := ""
Local cMonta5 := ""
Local cMonta6 := ""
Local cMonta7 := ""
Local cRetorno:= Trim(M->E2_CODBAR)
Local cCodbar := Trim(M->E2_CODBAR)
Local nTamCod := Len(cCodbar)
Local nTamVal := Len(cCodbar)-33

// Verifica tamanho da linha digitแvel

If !empty(alltrim(cCodbar)) .and. SubStr(cCodBar,1,2) # '85'
	
	If nTamCod == 44
		cRetorno:= cCodbar
	ElseIf nTamCod == 48
		cRetorno:= Left(cCodBar,11)+SubStr(cCodBar,13,11)+SubStr(cCodBar,25,11)+SubStr(cCodBar,37,11)
	Else
		If nTamVal < 14        // Codigo de Barras sem fator de vencimento.
			cMonta3 := "0000"
			cMonta4 := Strzero(Val(Substr(cCodbar,34,nTamVal)),10)
		Else                    // Codigo de Barras com fator de vencimento.
			cMonta3:= Substr(cCodbar,34,4)
			cMonta4:= Substr(cCodbar,38,10)
		Endif
		
		// Monta o Codigo de Barras
		
		cMonta1:= Substr(cCodbar,1,4)    // Banco e Moeda um digito
		cMonta2:= Substr(cCodbar,33,1)   // Digito verificador do codigo de barras
		cMonta5:= Substr(cCodbar,5,5)    // Fator vencimento
		cMonta6:= Substr(cCodbar,11,10)  // Valor do Titulo
		cMonta7:= Substr(cCodbar,22,10)  // Campo Livre
		
		cRetorno:= cMonta1 + cMonta2 + cMonta3 + cMonta4 + cMonta5 + cMonta6 + cMonta7
	Endif
EndIf

Return(cRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVALCODBAR1บAutor  ณSandro Alves        บ Data ณ  14/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณvalida a linha digitavel / codigo de barras.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*User Function VALCOD1()
Local LRET := .T.
Local cCodBar

if ValType(M->E2_CODBAR) == NIL
	Return(.t.)
Endif

If EMPTY(alltrim(M->E2_CODBAR))
	Return(.t.)
Endif

If SubStr(M->E2_CODBAR,1,2) = '85'  // Nใo estou tratando Codigo de barras do FGTS
	Return(.T.)
End

cStr := M->E2_CODBAR
cCodBar:= M->E2_CODBAR

If "*" $ cStr
	Help(" ", 1, "ONLYNUM")
	Return(.f.)
EndIf

i := 0
nMult := 2
nModulo := 0
cChar := SPACE(1)
cDigito := SPACE(1)

If len(AllTrim(cStr)) == 48  // linha digitada
	nRet := 1
	// Elimina os digitos
	cCodSemDv := Left(cCodBar,11)+SubStr(cCodBar,13,11)+SubStr(cCodBar,25,11)+SubStr(cCodBar,37,11)
	// Calcula os digitos e os compara com os digitos informados
	For nX := 1 To Len(cCodSemDv) Step 11
		cCampo := SubStr(cCodSemDv,nX,11)
		If _Mod10(cCampo) != SubStr(cCodBar,nX+If(nX==1,11,If(nX=23,13,If(nX=34,14,12))),1)
			Help(" ",1,"INVALCODBAR")
			lRet := .F.
			Exit
		Endif
	Next
	
ElseIf len(AllTrim(cStr)) == 47
	nRet:= 3
	// Elimina os digitos
	cCodSemDv := Left(cCodBar,9)+SubStr(cCodBar,11,10)+SubStr(cCodBar,22,10)
	// Calcula os digitos e os compara com os digitos informados
	For nX := 1 To 3
		cCampo := SubStr(cCodSemDv,If(nX==1,1,If(nX==2,10,20)),If(nX==1,9,10))
		If _Mod10(cCampo) != SubStr(cCodBar,If(nX==1,10,If(nX==2,21,32)),1)
			Help(" ",1,"DgSISPAG")
			lRet := .F.
			Exit
		Endif
	Next
	// Se nao conseguir validar o DV do codigo de barras, tenta validar como
	// se fosse titulo de concessionaria.
	If _Dv_BarCode(Left(cCodBar,4)+SubStr(cCodBar,6))!= SubStr(cCodBar,5,1) .and. !lRet
		nRet := 1 // Codigo de barras de concessionarias
		// Concessionarias
		If _Mod10(Left(cCodBar,3)+SubStr(cCodBar,5))!= SubStr(cCodBar,4,1)
			Help(" ",1,"INVALCODBAR")
			lRet := .F. // Invalido
		Endif
	Endif
ElseIf len(AllTrim(cStr)) == 44 // concessionarias
	lRet:= .T. // Nใo valido mais pois jแ fora validado com 48 posi็๕es
Else
	cDigito := SUBSTR(cStr,5, 1)
	cStr    := SUBSTR(cStr,1, 4)+ ;
	SUBSTR(cStr,6,39)
	
	/*
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
	ฑฑณDescri…o ณ Calculo do modulo 11 sugerido pelo ITAU. Esta funcao       ณฑฑ
	ฑฑณ          ณ somente e utilizada como validacao do campo E2_CODBAR.     ณฑฑ
	ฑฑณ          ณ Verifica o codigo de barras grafico (Atraves de leitor)    ณฑฑ
	ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	
	
	cStr := AllTrim(cStr)
	
	if Len(cStr) < 43
		Help(" ", 1, "FALTADG")
		Return(.f.)
	Endif
	
	For i := Len(cStr) to 1 Step -1
		cChar := Substr(cStr,i,1)
		if isAlpha(cChar)
			Help(" ", 1, "ONLYNUM")
			Return(.f.)
		endif
		nModulo := nModulo + Val(cChar)*nMult
		nMult:= if(nMult==9,2,nMult+1)
	Next
	nRest := 11 - (nModulo % 11)
	nRest := if(nRest==10 .or. nRest==11 .or. nRest == 0,1,nRest)
	if nRest <> Val(cDigito)
		Help(" ",1,"DgCnab")
		lRet := .f.
	else
		lRet := .t.
	endif
	
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBBRASIL   บAutor  ณ                    บ Data ณ  28/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera as informacoes para o cnab a pagar o banco do brasil. บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿


User Function BBrasil(cOpcao)

Local cReturn   := ""
Local cAgencia  := " "
Local cNumCC    :=" "
Local cDVAgencia:= " "
Local cDVNumCC  := " "


If cOpcao == "1"  // Obtem o numero da agencia
	
	//cAgencia :=  Alltrim(SA2->A2_AGFORN)
	cAgencia :=  Alltrim(SA2->A2_AGENCIA)
	
	If AT("-",cAgencia) > 0
		cAgencia := Substr(cAgencia,1,AT("-",cAgencia)-1)
	Endif
	
	cAgencia := STRTRAN(cAgencia,".","")
	
	cReturn  := strzero(val(cAgencia),5)
	
ElseIf cOpcao =="2"  // Obtem o digito da agencia
	
	//cDVAgencia :=  Alltrim(SA2->A2_AGFORN)
	cDVAgencia :=  Alltrim(SA2->A2_AGENCIA)
	
	If AT("-",cDVAgencia) > 0
		cDVAgencia := Substr(cDVAgencia,AT("-",cDVAgencia)+1,1)
	Else
		cDVAgencia := Space(1)
	Endif
	
	cReturn:= cDVAgencia
	
ElseIf cOpcao == "3"    // Obtem o numero da conta corrente
	
	cNumCC :=  Alltrim(SA2->A2_NUMCON)
	
	If AT("-",cNumCC) > 0
		cNumCC := Substr(cNumCC,1,AT("-",cNumCC)-1)
	Endif
	
	cReturn  := StrZero(val(cNumCC),12)
	
	
ElseIf cOpcao =="4"         // EXECUTA ROTINA DV C/C
	
	cDVNumCC :=  Alltrim(SA2->A2_NUMCON)
	If AT("-",cDVNumCC) > 0
		cDVNumCC := Substr(cDVNumCC,AT("-",cDVNumCC)+1,2)
	Else
		cDVNumCC := Space(1)
	Endif
	
	cReturn := cDvNumCC
	
ElseIf cOpcao =="5"   // EXECUTA ROTINA DV AGENCIA ou C/C
	
	cDV :=  Alltrim(SA2->A2_AGENCIA)
	
	If AT("-",cDV) > 0
		cDV := Substr(cDV,AT("-",cDV)+2,1)
	Else
		cDV :=  Alltrim(SA2->A2_NUMCON)
		If AT("-",cDV) > 0
			cDV := Substr(cDV,AT("-",cDV)+2,1)
		Else
			cDV := Space(1)
		Endif
	Endif
	
	cReturn := cDv
	
ElseIf cOpcao == "6"  // guarda totalizador
	// nใo estou usando mais na linha 231 a 240 quando brasil IIF(SEE->EE_CODIGO $ "001",U_BBRASIL("6")," ")
	
	nTotPag:= SE2->E2_SALDO - SE2->E2_DECRESC + SE2->E2_ACRESC
	
	RecLock("SEE",.F.)
	SEE->EE_VALTOT += nTotPag
	MsUnlock("SEE")
	
	cReturn:= " "
	
ElseIf cOpcao == "7"   // prepara para o proximo arquivo
	
	RecLock("SEE",.F.)
	SEE->EE_VALTOT:= 0
	MsUnlock("SEE")
	cReturn:= " "
ElseIf cOpcao == '8' // Numero sequencial para seguimento A e B
	nSeq++
	cReturn:= " "
EndIf

Return(cReturn)
///////////////////////////////////
Static Function _Mod10( cNum )
Local nFor    := 0
Local nTot    := 0
Local cNumAux

If Len(cNum)%2 #0
	cNum := "0"+cNum
EndIf

For nFor := 1 To Len(cNum)
	If nFor%2 == 0
		cNumAux := StrZero(2 * Val(SubStr(cNum,nFor,1)), 2)
	Else
		cNumAux := StrZero(Val(SubStr(cNum,nFor,1))    , 2)
	Endif
	nTot += ( Val(LEFT(cNumAux,1)) + Val(Right(cNumAux,1)) )
Next

nTot := nTot % 10
nTot := If( nTot#0, 10-nTot, nTot )

Return(StrZero(nTot,1))
/////////////////////////////////////////////////////////////
// Busca o periodo de apura็ใo formato de 8 digitos DDMMAAAA
// Sandro TI2464
// Usado em conjuto com os campos E2_MESBASE e E2_ANOBASE
User Function PerApuracao(cMes,cAno)
Local dDia   := CtoD('01/'+cMes+'/'+cAno) // Dia Inicial dDiaIni
Local dDiaIni:= CtoD('01/'+cMes+'/'+cAno)
Local cData  := " "

dDia:=dDia+30

While Month(dDiaIni)!=Month(dDia)
	dDia:=dDia-1
End
cData:= SubStr(DtoS(dDia),7,2)+cMes+cAno

Return(cData)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณDv_BarCodeบAutor  ณSandro Alves        บ Data ณ  14/03/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o digito verificador de um codigo de barras padrao  บฑฑ
ฑฑบ          ณFebraban.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*
Static Function _DV_BarCode( cBarCode )
Local cDig, nPos, nAux := 0
For nPos := 1 To 43
	nAux += Val(SubStr(cBarCode,nPos,1)) * If( nPos<= 3, ( 5-nPos),     ;
	Iif( nPos<=11, (13-nPos),     ;
	Iif( nPos<=19, (21-nPos),     ;
	Iif( nPos<=27, (29-nPos),     ;
	Iif( nPos<=35, (37-nPos),     ;
	(45-nPos) )))))
Next
nAux := nAux % 11
cDig := If( (11-nAux)>9, 1, (11-nAux) )

Return(StrZero( cDig, 1 ))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณLimpcarac บAutor  ณSandro Alves        บ Data ณ  31/05/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa caracter de ponto ou tra็o em campos numericos no     บฑฑ
ฑฑบ          ณformato caracter                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*
User Function Limpcarac(cString,nTamString,cLimp)
Local cPrimString:= AllTrim(cString)
Local cSegString := Alltrim(cString)
DEFAULT cLimp:= "-"
If At(cLimp,cPrimString) > 0
	cPrimString:= SubStr(cPrimString,1,At(cLimp,cPrimString)-1)
End
cPrimString:= StrZero(Val(cPrimString),nTamString)
If At(cLimp,cSegString) > 0
	cSegString:= SubStr(cSegString,At(cLimp,cSegString)+1,2)
Else
	cSegString:= Space(1)
End

Return(cPrimString+cSegString)
