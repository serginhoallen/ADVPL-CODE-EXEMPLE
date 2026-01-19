#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"


User Function MT145LEG()

AADD(PARAMIXB[1]	, { "DB1_HOMOLO=='0'"	,'BR_PINK'				})
AADD(PARAMIXB[1]	, { "DB1_HOMOLO=='9'"	,'BR_PRETO'				})
AADD(PARAMIXB[1]	, { "DB1_HOMOLO=='8'"	,'BR_AZUL'				})

AADD(aLegenda		, { 'BR_PRETO'		    ,'A.R. Com Divergencia'	})
AADD(aLegenda		, { 'BR_PINK'		    ,'A.R. Cancelada'	    })
AADD(aLegenda		, { 'BR_AZUL'		    ,'A.R. Não homologado aguardando recebimento"'	    })


Return PARAMIXB[1]


User Function M145BUT()
Local aButtons :=  {{ 'BITMAP', { || C2CALCT() }, OemtoAnsi('Vlr Total')}}
Return(aButtons)

Static Function C2CALCT()
Local nTotal := 0
Local nX

iF Len(aCols) == 1
	MsgStop("Adicione os Itens no A.R.")
	Return
Endif

iF Len(aCols) == 1
	MsgStop("Adicione os Itens no A.R.")
	Return
Endif
For nX := 1 To Len(aCols)
	If !aCols[nX][Len(aHeader)+1]
		nTotal+= aCols[nX][GDFieldPos("DB3_QUANT")] * aCols[nX][GDFieldPos("DB3_VUNIT")]
	EndIf
Next nX
MsgInfo("Valor total: " + AllTrim(Transform(nTotal, '@E 999,999.99')))

Return



//Revisão 000 - FABRICIO E. RECHE - 01/08/2013 - Criação
