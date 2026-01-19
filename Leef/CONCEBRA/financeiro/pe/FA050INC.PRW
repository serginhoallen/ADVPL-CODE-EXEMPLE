#include "totvs.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA050INC ³ Autor ³ Diego Bueno           ³ Data ³ 15/08/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ O ponto de entrada FA050INC - será executado na validação  ³±±
±±³          ³ da Tudo Ok na inclusão do contas a pagar.                  ³±±
±±³          ³ Utilizado para validar Centro de Custo                     ³±±			          
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                     				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGACOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gwaya                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FA050INC
	Local aArea      := GetArea()
	Local lRetorno   := .T.
	Local SaldoPC := 0
	local aRSaldo := {}
	local aPAs := {}
	local cMens := ""
	local cEoL := chr(13)+chr(10)
	local xCount := 1
	local lPAxPED := getMv("MV_XPAXPED",,.F.)
	local lPANat := getMv("MV_XPANAT",,.F.)
	local SaldoE2 := 0
	if (Funname() $ 'FINA050;FINA750') 

		IF ALLTRIM(M->E2_TIPO) == 'PA'
			//Validacoes Natureza PA
			if(lPANat)
				IF EMPTY(M->E2_XNATURE)
					MSGINFO("Para os tipos PA é obrigatório o preenchimento do campo Natureza PA","Dados Incompletos.(FA050INC)")
					RestArea(aArea)
					RETURN(.F.)
				ENDIF
			endif
			//Validacoes PA x Pedido de Compra
			if(lPAxPED )
				If Empty(M->E2_XPCFIL)
					MsgInfo("Para os tipos PA e obrigatorio o preenchimento da Filial do Pedido de Compras","Dados Incompletos.(FA050INC)")
					RestArea(aArea)
					Return (.F.)
				Endif

				IF EMPTY(M->E2_XPEDIDO)
					MSGINFO("Para os tipos PA é obrigatório o preenchimento do campo Pedido de Compras","Dados Incompletos.(FA050INC)")
					RestArea(aArea)
					RETURN(.F.)
				Endif

				aRSaldo := u_fSaldoPC(alltrim(M->E2_XPCFIL),M->E2_FORNECE,M->E2_LOJA,alltrim(M->E2_XPEDIDO))

				if Empty(aRSaldo)
					RestArea(aArea)
					return(.F.)
				endif

				SaldoPC := aRSaldo[1]
				aPAs := aRSaldo[2]

				if(SaldoPC<0)
					RestArea(aArea)
					Return(.F.)
				endif

				ValMax := ROUND(SaldoPC + (SaldoPC * GETMV("MV_XTOLERA")/100),2)
				if M->E2_MOEDA <> 1
					SaldoE2 := xMoeda(M->E2_SALDO,M->E2_MOEDA,1,M->E2_EMISSAO,TamSx3("E2_SALDO")[2])
				else
					SaldoE2 := M->E2_SALDO
				endif
				If(SaldoE2 > ValMax)
					cMens := "O saldo do titulo ultrapassa o saldo disponivel no pedido R$: "+ Transform(ValMax,"@E 999,999,999.99")+"." + cEoL +cEoL
					cMens += "PAs já utilizado para este pedido:"+cEoL
					for xCount := 1 to len(aPAs)
						cMens += "Prefixo: "+alltrim(aPAs[xCount][1])+" Numero: "+alltrim(aPAs[xCount][2])+" Parcela: "+alltrim(aPAs[xCount][3])+" Saldo R$: "+Transform(aPAs[xCount][4],"@E 999,999,999.99")+"."+ cEoL
					next xCOunt

					MsgInfo(cMens,"Saldo Insuficiente no Pedido de Compras. (FA050INC)")
					RestArea(aArea)
					Return(.F.)
				EndIf
			endif
		ENDIF
	ENDIF


	RestArea(aArea)
Return(lRetorno)  