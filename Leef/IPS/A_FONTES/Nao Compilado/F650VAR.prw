#include "rwmake.ch"       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F650VAR   ºAutor  ³Fernando Mazzarolo  º Data ³  11/30/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  P.E. Atualizar as Variaveis TIPO no retorno do Cnab dos   º±±
±±º          ³ Bancos Banrisul e Sicredi                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus - Arm Sul - Bellenzier Pneus Ltda                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function F650VAR()    

 /*	 aValores[01] - N£mero do t¡tulo
	 aValores[02] - Data da Baixa
	 aValores[03] - Tipo do T¡tulo
	 aValores[04] - Nosso N£mero
	 aValores[05] - Valor da Despesa
	 aValores[06] - Valor do Desconto
	 aValores[07] - Valor do Abatimento
	 aValores[08] - Valor Recebido
	 aValores[09] - Valor dos Juros
	 aValores[10] - Valor da Multa
	 aValores[11] - Valor de Outras Despesas
	 aValores[12] - Valor do Cr‚dito
	 aValores[13] - Data do Cr‚dito
	 aValores[14] - Ocorrˆncia
	 aValores[15] - Motivo da Baixa
	 aValores[16] - Linha inteira -> retornada pelo banco   ...*/
                            
	If Mv_Par03 == "041" 
		nValRec += nJuros	
	EndIf

Return
