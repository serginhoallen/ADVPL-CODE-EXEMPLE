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
