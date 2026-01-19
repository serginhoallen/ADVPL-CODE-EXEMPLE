#include "rwmake.ch"

//--------------------------------------------------------------------------------------------
// Programa : convpeso
// Funcao   : converte litros em quilos
// Autor    : Rogerio Silva - Call System
// Data     : 23/04/2008
// Cliente  : Rust
//--------------------------------------------------------------------------------------------

User Function convpeso(produto,embl,quant)
Private VarProd := produto
Private VarEmbl := embl
Private VarQuant:= quant
Private Retorno := 0
Private xDens   := GetAdvFVal("SB1","B1_XDENS",xFilial("SB1") + varprod, 1, 0)
Private cUM     := GetAdvFVal("SB1","B1_UM",xFilial("SB1") + varprod, 1, "")

if embl <> ' ' .And. cUM == "KG"
	sx5->(dbseek(XFILIAL("SX5")+"ZU"+VarEmbl))
	retorno := val(substr(sx5->x5_descri,1,6)) * VarQuant * xDens

Else
	retorno := quant
endif

return(retorno)

//--------------------------------------------------------------------------------------------
// Programa : sugembl
// Funcao   : sugere embalagem com base no cadastro
// Autor    : Rogerio Silva - Call System
// Data     : 23/04/2008
// Cliente  : Rust
//--------------------------------------------------------------------------------------------

User Function sugembal(produto,embl,quant)
Private VarProd := produto
Private VarEmbl := embl
Private VarQuant:= quant
Private Retorno := 0

if embl <> ' '
	sb1->(dbsetorder(1))
	sb1->(DBSEEK(XFILIAL("SB1")+varprod))
	do case
		case substr(sb1->b1_rlemb01,1,2) = VarEmbl
			retorno := substr(sb1->b1_rlemb01,3,4)
		case substr(sb1->b1_rlemb02,1,2) = VarEmbl
			retorno := substr(sb1->b1_rlemb02,3,4)
		case substr(sb1->b1_rlemb03,1,2) = VarEmbl
			retorno := substr(sb1->b1_rlemb03,3,4)
		case substr(sb1->b1_rlemb04,1,2) = VarEmbl
			retorno := substr(sb1->b1_rlemb04,3,4)
		otherwise
			retorno := '    '
	endcase 
ELSE
    Alert('Preencha o campo Embalagem.')	
endif    

sx5->(dbseek(XFILIAL("SX5")+"ZU"+substr(retorno,1,2)))
emblb := substr(sx5->x5_descri,8,40)
sx5->(dbseek(XFILIAL("SX5")+"ZU"+substr(retorno,3,2)))
emblc := substr(sx5->x5_descri,8,40)

return(retorno)

//--------------------------------------------------------------------------------------------
// Programa : sugcertif
// Funcao   : sugere certificado conforme cadastro do cliente
// Autor    : Rogerio Silva - Call System
// Data     : 23/04/2008
// Cliente  : Rust
//--------------------------------------------------------------------------------------------

User Function sugcertif(cliente,loja)
Private VarClie := Cliente
Private VarLoja := loja
Private Retorno := ' '
sa1->(dbsetorder(1))
sa1->(DBSEEK(XFILIAL("SA1")+VarClie+Varloja))
retorno := sa1->a1_certif
return(retorno)

User Function convvalor(produto,embl,quant,premb1) // a partir do c6_premb1
Private VarProd := produto
Private VarEmbl := embl
Private VarQuant:= quant
Private PrcEmb1 := premb1
Private Retorno := 0
Private xDens   := GetAdvFVal("SB1","B1_XDENS",xFilial("SB1") + varprod, 1, 0)
Private cUM     := GetAdvFVal("SB1","B1_UM",xFilial("SB1") + varprod, 1, "")

if embl <> ' ' .And. cUM == "KG"
	sx5->(dbseek(XFILIAL("SX5")+"ZU"+VarEmbl))
	retorno := prcemb1 / (val(substr(sx5->x5_descri,1,6)) * xDens)

Else
	retorno := prcemb1
endif

A410MULTT("C6_PRCVEN", retorno)

return(retorno)

User Function libpeso(produto,embl,quant)
Private VarProd := produto
Private VarEmbl := embl
Private VarQuant:= quant
Private Retorno := 0
Private xDens   := GetAdvFVal("SB1","B1_XDENS",xFilial("SB1") + varprod, 1, 0)
Private cUM     := GetAdvFVal("SB1","B1_UM",xFilial("SB1") + varprod, 1, "")

if quant <> 0 .And. cUM == "KG"
	sx5->(dbseek(XFILIAL("SX5")+"ZU"+VarEmbl))
	retorno := val(substr(sx5->x5_descri,1,6)) * VarQuant * xDens

Else
	retorno := quant
endif

return(retorno)
