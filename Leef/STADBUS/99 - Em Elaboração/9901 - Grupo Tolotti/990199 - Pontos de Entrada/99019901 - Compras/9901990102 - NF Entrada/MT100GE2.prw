/////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////
//	MT100GE2 - Complementa a Gravação dos Títulos Financeiros a Pagar		//
//	Aqui utilizado para gravar as informações de instrução para protesto	//
//	Elaborado por: Dario Jr													//
//	Data:	23/07/2018														//
//	Solicitante: Marcus Gomes (Financeiro - Stadtbus)						//
//////////////////////////////////////////////////////////////////////////////
User Function MT100GE2()
Local aTitAtual	:=	PARAMIXB[1]
Local nOpc		:=	PARAMIXB[2]
Local aHeadSE2	:=	PARAMIXB[3]
Local 	:=	0
Local aParcelas	:=	{}
Local nPos		:=	0

If	Len(PARAMIXB) > 3
	Alert("Len(PARAMIXB[4]): " + Len(PARAMIXB[4]))
	Alert("PARAMIXB[4]: " + Transform(PARAMIXB[4],"@!"))
	nParcProc	:=	Len(PARAMIXB[4])
	aParcelas	:=	PARAMIXB[5]
EndIf

//If	PARAMIXB[4]
//	
//EndIf

nPos	:=	Ascan(aHeadSE2,{|x| Alltrim(x[2]) == 'E2_ZPROTES'})	// Título Protestável ?
If nOpc == 1 .And. nPos <> 0//.. inclusao
	SE2->E2_ZPROTES := aTitAtual[ nPos ]
EndIf
nPos	:=	Ascan(aHeadSE2,{|x| Alltrim(x[2]) == 'E2_ZDIASPR'})	// Dias para Protesto
If nOpc == 1 .And. nPos <> 0		//.. inclusao
	SE2->E2_ZDIASPR := aTitAtual[ nPos ]
EndIf
nPos	:=	Ascan(aHeadSE2,{|x| Alltrim(x[2]) == 'E2_ZDATALI'})	// Data Limite para Pagamento
If nOpc == 1 .And. nPos <> 0		//.. inclusao
	SE2->E2_ZDATALI := aTitAtual[ nPos ]
EndIf
nPos	:=	Ascan(aHeadSE2,{|x| Alltrim(x[2]) == 'E2_CODBAR'})	// Código de Barras do Boleto
If nOpc == 1 .And. nPos <> 0//.. inclusao
	SE2->E2_CODBAR := aTitAtual[ nPos ]
EndIf
nPos	:=	Ascan(aHeadSE2,{|x| Alltrim(x[2]) == 'E2_LD'})	// Linha Digitável do Código de Barras do Boleto
If nOpc == 1 .And. nPos <> 0//.. inclusao
	SE2->E2_LD := aTitAtual[ nPos ]
EndIf

Return(Nil)
/////////////////////////////////////////////////////////////////////////////////////////////////////////