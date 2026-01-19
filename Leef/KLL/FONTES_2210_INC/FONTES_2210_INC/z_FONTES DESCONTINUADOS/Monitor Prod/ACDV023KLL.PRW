#INCLUDE "Acdv023.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APVT100.CH'

/*/{Protheus.doc} CB023OPERAC - LEIA COM ATENÇÃO
PROGRAMA PROVISÓRIO PARA USO DA KLL - ERRO DE VALIDACAO NO CAMPO CBH_OPERAC
VALIDAÇÃO NO SX3 FOI ALTERADA PARA U_CB023OPERAC(M->CBH_OP,M->CBH_OPERAC)
Problema da Original: Não está gerando o valor de saldo da Operação corretamente

@type function
@author Rafael Scheibler
@since 12/02/2020
@version P12.1.25
/*/

User Function CB023OPERAC(cOP,cOperacao)
Local nRecSG2:= 0
Local cApontMax:=""
Local aOperac:= CB023ArrOp(cProduto,cRoteiro,cOP)
Local nMaxOper 	:= 0
Local l023VOPER := ExistBlock("ACD023VOPER")

IF !Type("lVT100B") == "L"
	Private lVT100B := .F.
EndIf

If Empty(cOperacao)
	If l023VOPER

      cOperacao := ExecBlock("ACD023VOPER",.F.,.F.,{cOP,cRoteiro,cOperacao,cProduto})
      cOperacao := If(ValType(cOperacao)=="C",cOperacao,"")
		If Empty(cOperacao)
		Return .f.
		Endif
	Else
		Return .f.
	Endif
Endif

If TerProtocolo() # "PROTHEUS"
	If lVT100B
		@ 3,00 VtSay Space(20)
	ElseIf IsTelnet() .and. VtModelo() == "RF"
	@ 5,00 VtSay Space(20)
	Else
	If  VtModelo() == "MT44"
		@ 1,20 TerSay Space(20)
	Else
		@ 1,00 TerSay Space(20)
	EndIf
EndIf
EndIf

SG2->(DbSetOrder(1))
If ! SG2->(DbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))
	CBAlert(STR0014,STR0002,.T.,3000,2,.t.) //"Operacao nao encontrada no roteiro "###"Aviso"	
	If TerProtocolo() # "PROTHEUS"
		If IsTelnet() .and. VtModelo() == "RF"
			VTKeyBoard(chr(20))
		EndIf
	EndIf
	Return .f.
EndIf

If lMod1
	SH8->(DbSetOrder(1))
	If ! SH8->(DbSeek(xFilial('SH8')+Padr(cOP,Len(SH8->H8_OP))+cOperacao))
		CBAlert(STR0015,STR0002,.T.,3000,2,.t.) //"Operacao nao alocada na ultima Carga Maquina"###"Aviso"	
		If TerProtocolo() # "PROTHEUS"
				If IsTelnet() .and. (VtModelo() == "RF" .or. lVT100B )
				VTKeyBoard(chr(20))
			EndIf
		EndIf
		Return .f.
	EndIf
EndIf

nRecSG2  := SG2->(RECNO())
cUltOper := CB023UG2(cProduto,cRoteiro) // Retorna o codigo da ultima operacao do roteiro existente no SG2
cPriOper := CB023PG2(cProduto,cRoteiro) // Retorna o codigo da primeira operacao do roteiro existente no SG2
cUltApont:= CB023UH6(cOP) // Ultima Operacao apontada no SH6
cApontAnt:= CB023AH6(cOP,cOperacao) // Retorna a operacao anterior a atual apontada no SH6
nMaxOper := aScan(aOperac,{|aX| aX==If(!Empty(cUltApont),cUltApont,cPriOper)})+If(!Empty(cUltApont).And.!(cUltOper==cPriOper),1,0)
cApontMax:= aOperac[If(nMaxOper>Len(aOperac),Len(aOperac),nMaxOper)] //retorna a operação maxima que pode ser apontada

If lVldOper .and. cOperacao>cApontMax
	CBAlert(STR0017,STR0002,.T.,3000,2,.t.) //"Sequencia de operacao incorreta"###"Aviso"
	If TerProtocolo() # "PROTHEUS"
		If IsTelnet() .and. (VtModelo() == "RF" .or. lVT100B)
			VTKeyBoard(chr(20))
		EndIf
	EndIf
	Return .f.
EndIf

nSldOPer := U_CB023Sld(cOP,cProduto,cOperacao) // Retorna o Saldo disponivel considerando a quantidade ja apontada nas operacoes anteriores

If	CB023PTot(cOP,cProduto,cOperacao,cOperador,.f.)
	CBAlert(STR0016,STR0002,.T.,3000,2,.t.) //"Capacidade da operacao desta OP ja esta totalizada"###"Aviso"
	If	TerProtocolo() # "PROTHEUS"
		If	IsTelnet() .and. (VtModelo() == "RF" .or. lVT100B)
			VTKeyBoard(chr(20))
		EndIf
	EndIf
	Return .f.
EndIf

If TerProtocolo() # "PROTHEUS"
		If IsTelnet() .and. (VtModelo() == "RF" .or. lVT100B )
		VtClearGet("cTransac")
		VtClearBuffer()
	Else
		TerCBuffer()
	EndIf
EndIf

SG2->(DbGoto(nRecSG2))

If TerProtocolo() # "PROTHEUS"
		If lVT100B
			@ 3,00 VtSay Left(SG2->G2_DESCRI,20)
		ElseIf IsTelnet() .and. VtModelo() == "RF"
		@ 5,00 VtSay Left(SG2->G2_DESCRI,20)
	Else
		If  VtModelo() == "MT44"
			@ 1,20 TerSay Left(SG2->G2_DESCRI,20)
		Else
			@ 1,00 TerSay Left(SG2->G2_DESCRI,20)
		EndIf
		TerInkey(0)
		TerCBuffer()
	EndIf
EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CB023Sld   ³ Autor ³ Anderson Rodrigues  ³ Data ³ 28/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o saldo para validacao da qtd do apontamento       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CB023Sld(cOP,cProduto,cOperacao)
Local cOper1SH6,cOper2SH6
Local nQtd1SH6   := 0
Local nQtd2SH6   := 0
Local nRecSH6
Local nSaldo     := 0
Local nRecSH6Atu := SH6->(Recno())
Local nSldOperAnt := 0
Local cSeek		:= xFilial("SH6")+cOP+cProduto

SH6->(DbSetOrder(1))

If ! SH6->(DbSeek(cSeek+cOperacao))
	If Empty(cApontAnt) .or. ! SH6->(DbSeek(cSeek+cApontAnt))
		nSaldo:= (nQtdOP - nSaldo) // Saldo disponivel considerando a quantidade ja apontada
		SH6->(DbGoTo(nRecSH6Atu))
		Return(nSaldo)
	EndIf
	While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cApontAnt
		nSaldo+= SH6->H6_QTDPROD
		SH6->(DbSkip())
	Enddo
	SH6->(DbGoTo(nRecSH6Atu))
	Return(nSaldo)
EndIf
//calcula saldo da operacao anterior
SH6->(DbSeek(cSeek+cApontAnt))
While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cApontAnt
	nSldOperAnt+= SH6->H6_QTDPROD+SH6->H6_QTDPERD
	SH6->(DbSkip())
Enddo
SH6->(DbSeek(cSeek+cOperacao))
While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cOperacao
	nQtd1SH6 += (SH6->H6_QTDPROD+SH6->H6_QTDPERD) // Total de Producao da operacao atual inclusive perda
	cOper1SH6:= SH6->H6_OPERAC
	nRecSH6  := SH6->(Recno())
	SH6->(DbSkip())
Enddo
If nQtd1SH6 >= If(Empty(cApontAnt) .Or. cOperacao == cPriOper ,nQtdOP,nSldOperAnt)
	nSaldo := 0
	SH6->(DbGoTo(nRecSH6Atu))
	Return(nSaldo)
EndIf
SH6->(DbGoTo(nRecSH6))
While ! SH6->(BOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cOper1SH6
	SH6->(DbSkip(-1))
Enddo
cOper2SH6:= SH6->H6_OPERAC
While ! SH6->(BOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cOper2SH6
	nQtd2SH6+= SH6->H6_QTDPROD // Aqui deve considerar a somente a producao sem perda.
	SH6->(DbSkip(-1))
Enddo
If Empty(nQtd2SH6)
	nSaldo:= (nQtdOP-nQtd1SH6) // Neste caso o Saldo disponivel e o total da OP
Else
	nSaldo:= (nQtd2SH6-nQtd1SH6)
Endif
If nSaldo < 0
	nSaldo:= 0
Endif
SH6->(DbGoTo(nRecSH6Atu))

Return(nSaldo)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CB023Qtd   ³ Autor ³ Anderson Rodrigues  ³ Data ³ 28/01/04   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida as quantidades requisitadas x quantidade a ser apontada³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CB023Qtd(cOP,cOperacao,cOperador,nQTD,lInicio)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MV_GANHOPR - Parametro utilizado para verificar se NAO permite o conceito   ³
//|              de "Ganho de Producao" na inclusao do apontamento de Producao. |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lGanhoProd:= SuperGetMV("MV_GANHOPR",.F.,.T.)
Local lRetBkp
Local lRet      := .T.
Default lInicio := .F.

If lInicio .and. ! lVldQtdOP // Nao valida a quantidade a ser produzida com a quantidade da OP no inicio da OP+Operacao
	lRet := .T.
Else
	If	lGanhoProd
		lRet := .T.
	ElseIf lInicio // --> Indica que a transacao e do tipo 1 --> Inicio da OP+Operacao
		If ! VldQtdOP(cOP,cOperacao,nQtd) // Valida a quantidade a ser iniciada com a OP e o Saldo da Producao
			lRet := .F.
		EndIf
	ElseIf lVldQtdIni // --> Validacao quando a transacao for do tipo 4 ou 5 --> Apontamento de Producao e/ou Perda
		If ! VldQeComIni(cOP,cOperacao,cOperador,nQtd,lInicio)
			lRet := .F.
		EndIf
	ElseIf lVldOper
		If ! VldQeComOP(cOP,cOperacao,cOperador,nQtd,lInicio)
			lRet := .F.
		EndIf
	EndIf
	If lRet .And. (nQtd >= nSldOPer) .and. (Len(aOperadores) > 1) .and. ! lConjunto
		CBAlert(STR0048,STR0002,.T.,Nil,2,Nil) //"Existem outros operadores em andamento nesta operacao, a quantidade informada finaliza o saldo da operacao"###"Aviso"
		lRet := .F.
	Endif
	If lRet .And. CBH->(ColumnPos( "CBH_PARTOT" )) > 0

		_nQuant  := QtdComp(nQtd)			//Apont Agora    ... 
		_nQuantR := SC2->C2_QUANT - QtdComp(U_A023RetSld()) //Apont Já feito ...

		if _nQuant <= _nQuantR
			M->CBH_PARTOT := IIF( _nQuant < _nQuantR , "P", "T")
		else
			M->CBH_PARTOT := "T" //Pode haver ganho
		endif
	EndIf
EndIf

/*
If lRet .And. lACD023VQ
	lRetBkp := lRet
	lRet := ExecBlock('ACD023VQ',.F.,.F.,{cOP,cOperacao,cOperador,nQTD,lInicio})  //Retorno .F. para nao validar a quantidade informada
	If ValType(lRet)!= "L"
		lRet := lRetBkp
	EndIf
Endif
*/

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldQtdOP   ³ Autor ³ Anderson Rodrigues  ³ Data ³ 10/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a quantidade a ser iniciada com o saldo da Operacao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldQtdOP(cOP,cOperacao,nQtd)
Local nSldCBH := 0
Local nSaldo  := 0

If nQtd > nSldOPer
	If TerProtocolo() == "PROTHEUS"
		MsgAlert(STR0049+". "+STR0050+Str(nSldOper,16,2))
	Else
		CBAlert(STR0049,STR0002,.T.,4000,2,Nil) //"Quantidade maior do que o saldo disponivel para o inicio da operacao"###"Aviso"
		CBAlert(STR0050+Str(nSldOPer,16,2),STR0002,.t.,4000,Nil,Nil) //"O saldo disponivel e  ---> "###"Aviso"
	EndIf
	Return .f.
EndIf

nSldCBH:= CBSldCBH(cOP,cOperacao) // Retorna a quantidade de producao iniciada para a operacao anterior a atual

If nSldCBH > 0 .and. nQtd > nSldCBH	
	nSaldo:= (nSldCBH	- nQtd)
	If nSaldo < 0
		nSaldo:= 0
	EndIf
	If nSaldo == 0 .and. nQtd == 0
		Return .t.
	EndIf
	If TerProtocolo() == "PROTHEUS"
		MsgAlert(STR0051+". "+STR0050+Str(nSaldo,16,2))
	Else
		CBAlert(STR0051,STR0002,.T.,4000,2,Nil) //"Quantidade a ser iniciada e maior do que a quantidade do inicio da Operacao anterior"###"Aviso"
		CBAlert(STR0050+Str(nSaldo,16,2),STR0002,.t.,4000,Nil,Nil) //"O saldo disponivel e  ---> "###"Aviso"
	EndIf
	Return .f.
EndIf

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldQeComOP ³ Autor ³ Anderson Rodrigues  ³ Data ³ 10/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a quantidade do apontamento com a quantidade da OP  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VldQeComOP(cOP,cOperacao,cOperador,nQtd,lInicio)
Local nX      := 0
Local nPos    := 0
Local nQtdSH6 := 0
Local nTotSH6 := 0
Local nQtdNec := 0
Local nQtdPend:= 0
Local nQtdRe  := 0
Local nTotRe  := 0
Local aSave   := {}
Local aProds  := {}
Local aErros  := {}
Local aAreaAnt:= GetArea()
Local cProd   := SB1->B1_COD
If TerProtocolo() # "PROTHEUS"
	If IsTelnet() .and. (VtModelo() == "RF" .or. lVT100)
		aSave:= VtSave()
	Else
		aSave:= TerSave()
	EndIf
EndIf

If !("ACDV025" $ FunName())
	If lVldOper .and. nQtd > nSldOPer // Validar somente no apontamento PCP MOD1
		If TerProtocolo() == "PROTHEUS"
			MsgAlert(STR0054+". "+STR0050+Str(nSldOPer,16,2))
		Else
			CBAlert(STR0054,STR0002,.T.,3000,2,Nil) //"Quantidade excede o saldo disponivel da OP"###"Aviso"
			CBAlert(STR0050+Str(nSldOPer,16,2),STR0002,.t.,4000,Nil,Nil) //"O saldo disponivel e  ---> "###"Aviso"
		EndIf
		Return .f.
	EndIf
ElseIf cOperacao > "01" 
	If !Empty(cApontAnt)
		If cOperacao == cApontAnt .and. nSldOPer == 0
			If lVldOper
				If TerProtocolo() == "PROTHEUS"
					MsgAlert(STR0053+". "+STR0050+Str(nSldOPer,16,2))
				Else
					CBAlert(STR0053,STR0002,.T.,4000,2,Nil) //"Quantidade maior do que o saldo disponivel para o apontamento da operacao"###"Aviso"
					CBAlert(STR0050+Str(nSldOPer,16,2),STR0002,.t.,4000,Nil,Nil)             //"O saldo disponivel e  ---> "###"Aviso"
				EndIf
				Return .f.
			EndIf
		ElseIf cOperacao > cApontAnt
			If lVldOper .and. (nQtd > nSldOPer)
				If TerProtocolo() == "PROTHEUS"
					MsgAlert(STR0053+". "+STR0050+Str(nSldOPer,11,2))
				Else
					CBAlert(STR0053,STR0002,.T.,4000,2,Nil) //"Quantidade maior do que o saldo disponivel para o apontamento da operacao"###"Aviso"
				   	CBAlert(STR0050+Str(nSldOPer,16,2),STR0002,.t.,4000,Nil,Nil)//"O saldo disponivel e  ---> "###"Aviso"
				EndIf
				Return .f.   
			EndIf
		EndIf
	EndIf
EndIf

aAreaAnt   := GetArea()
dbSelectArea("SB5")
SB5->(DbSetOrder(1))  
If SB5->(DbSeek(xFilial("SB5")+cProd))
	If SB5->B5_VLDREQ == "3" // Nao valida em Hipotese alguma
		Return.T.
	EndIf
	
	If Empty(GetMV("MV_VLDREQ")).and. Empty(SB5->B5_VLDREQ)
		Return.T.
	EndIf
	
	If Empty(SB5->B5_VLDREQ)
		If GetMV("MV_VLDREQ") == "1" .and. cOperacao # "01"
			Return.T.
		EndIf
	Else
		If SB5->B5_VLDREQ == "1" .and. cOperacao # "01"
			Return.T.
		EndIf
	EndIf
	
	If Empty(SB5->B5_VLDREQ)
		If GetMV("MV_VLDREQ") == "2" .and. cUltOper # cOperacao
			Return.T.
		Endif
	Else
		If SB5->B5_VLDREQ == "2" .and. cUltOper # cOperacao
			Return.T.
		EndIf
	EndIf
Else
	Return.T.
EndIf	
RestArea(aAreaAnt)

SD4->(DbSetOrder(2))
SB1->(DbSetOrder(1))

If ! SD4->(DbSeek(xFilial("SD4")+cOP))
	Return .t.
EndIf

While ! SD4->(EOF()) .and. SD4->(D4_FILIAL+D4_OP) == xFilial("SD4")+cOP
	If SB1->(DbSeek(xFilial("SB1")+SD4->D4_COD))
	If Alltrim(SB1->B1_TIPO) == "MO"
		SD4->(DbSkip())
			Loop
		EndIf
	EndIf
	nPos:= Ascan(aProds,{|x| x[1] == SD4->D4_COD})
	If nPos > 0
		aProds[nPos,2]+= SD4->D4_QTDEORI
		aProds[nPos,3]+= SD4->D4_EMPROC
	Else
		aadd(aProds,{SD4->D4_COD,SD4->D4_QTDEORI,SD4->D4_EMPROC})
	EndIf
	SD4->(DbSkip())
Enddo

nTotSH6:= 0
SH6->(DbSetOrder(1))
If SH6->(DbSeek(xFilial("SH6")+Padr(cOP,Len(H6_OP))+cProduto+cOperacao))
	While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == xFilial("SH6")+cOP+cProduto+cOperacao
		nQtdSH6:= (SH6->H6_QTDPROD+SH6->H6_QTDPERD)
		nTotSH6+= nQtdSH6
		SH6->(DbSkip())
	Enddo
EndIf

For nX:= 1 to Len(aProds)
	nQtdNec:= (aProds[nX,2]/nQtdOP)  // --> Descobre a quantidade necessaria por unidade a ser produzida
	If CBArmProc(aProds[nX,1],cTM)
		nQtdNec:= (nQtd*nQtdNec)      // --> Descobre a quantidade necessaria para o total ser produzido
		If nQtdNec > aProds[nX,3]
			nQtdPend:= (nQtdNec-aProds[nX,3])
			aadd(aErros,{aProds[nX,1],Str(nQtdPend,6,2)})
		EndIf
	Else
		nQtdNec:= ((nQtd+nTotSH6)*nQtdNec) // --> Descobre a quantidade necessaria para o total ser produzido
		nTotRe:= 0
		SD3->(DbSetOrder(1))
		If SD3->(DbSeek(xFilial("SD3")+Padr(cOP,Len(SD3->(D3_OP)))+aProds[nX,1]))
			While ! SD3->(EOF()) .and. SD3->(D3_FILIAL+D3_OP+D3_COD) == xFilial("SD3")+cOP+aProds[nX,1]
				If SD3->D3_CF == "RE0"
					nQtdRe:= SD3->D3_QUANT
					nTotRe+= nQtdRe
				EndIf
				SD3->(DbSkip())
			Enddo
		Else
			nTotRe:= 0
		EndIf
		If nQtdNec > nTotRe
			nQtdPend:= (nQtdNec-nTotRe)
			aadd(aErros,{aProds[nX,1],Str(nQtdPend,6,2)})
		EndIf
	EndIf
Next
If Empty(aErros)
	Return .t.
EndIf
ShowErros(aErros,aSave)
Return .f.

//-------------------------------------------------------------------
/*/{Protheus.doc} A023RetSld
Retorna o saldo disponível para gatilhar o campo CBH_PARTOT - NESTA OPERAÇÃO
@author jose.eulalio
@since 10/07/2018
@version 1.0
/*/
//------------------------------------------------------------------- 
User Function A023RetSld()
Local cSeek		:= ""
Local cSeq		:= ""
Local cDesdobr	:= "" 
Local nProd		:= 0
Local nQtMaior	:= 0
Local aAreaSH6	:= SH6->(GetArea())
Local lPerdInf	:= SuperGetMV("MV_PERDINF",.F.,.F.)

local cOPAtu	:= iif("ACDA080" $ FUNNAME(),M->CBH_OP,Paramixb[1])
local cOperac	:= iif("ACDA080" $ FUNNAME(),M->CBH_OPERAC,Paramixb[2])

SH6->(DbSetOrder(1))
SH6->(DbGotop())

cSeek := xFilial("SH6") + cOPAtu

If SH6->(DbSeek(cSeek))
	cSeq		:= SH6->H6_SEQ
	cDesdobr	:= SH6->H6_DESDOBR
	nQtMaior	:= SH6->H6_QTMAIOR

	Do While !SH6->(Eof()) .And. SH6->(H6_FILIAL + H6_OP) == cSeek
		If SH6->H6_OPERAC == cOperac
			If SH6->(H6_DESDOBR + H6_SEQ) == cDesdobr + cSeq
				nProd += SH6->(H6_QTDPROD + If(!lPerdInf,H6_QTDPERD,0)) + nQtMaior
			EndIf
		EndIf
		SH6->(DbSkip())
	Enddo
	If nProd >= SC2->C2_QUANT
		nProd := 0
	EndIf
Else
	//Não achou apontamento 
	nProd := 0 //SC2->C2_QUANT
EndIf

RestArea(aAreaSH6)

Return nProd
