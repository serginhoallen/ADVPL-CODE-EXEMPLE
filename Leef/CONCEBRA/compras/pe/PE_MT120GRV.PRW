#include "TOTVS.CH"
#include "TOPCONN.CH"   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT120GRV    ³ Autor ³ Diego Bueno        ³ Data ³ 23/02/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de Entrada continuar ou não a inclusão, alteração    ³±±
±±³          ³ Function A120Pedido - Rotina de Inclusão, Alteração,       ³±±
±±³          ³ Exclusão e Consulta dos Pedidos de Compras e Autorizações  ³±±
±±³          ³ de Entrega.Finalidade...: O  ponto de entrada MT120GRV     ³±±
±±³          ³ utilizado para continuar ou não a Inclusão, alteração ou   ³±±
±±³          ³ exclusão do Pedido de Compra ou Autorização de Entrega.	  ³±±
±±³          ³                                                       	  ³±±
±±³          ³                                                        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGACOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Jopy                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MT120GRV    
	Local aArea     := GetArea()
	Local aAreaSC7  := SC7->(GetArea())
	Local aAreaSCR  := SCR->(GetArea())
	Local cFilPC    := xFilial("SC7") 
	Local cNum      := PARAMIXB[1]
	Local lInclui   := PARAMIXB[2]
	Local lAltera   := PARAMIXB[3]
	Local lExclui   := PARAMIXB[4]
	Local lRetorno  := .T.
	Local cDtMod 	:= AllTrim(GetMV("MV_GWDTMOD",,"")) 
	local cEoL := Chr(13) + Chr(10)
	local lBlqPCxSE2 := GetMv("MV_XBLPCPA",,.T.)
	local pdFornece := SC7->C7_FORNECE
	local pdLoja := SC7->C7_LOJA

	if lExclui .And. GetMV("MV_XMT120G",,.F.)
		u_CBRA022(cFilAnt,cNum,"EXCLUSAO") 
	elseif lAltera  .And. GetMV("MV_XMT120G",,.F.)
		u_limparZZH(cFilAnt,cNum,pdFornece,pdLoja)
		u_CBRA022(cFilAnt,cNum,"ALTERACAO")
	//Inclusao nao funciona nao esta posicionado corretamente na SC7 nem gerou as demais tabelas foi colocado no fonte MT120GOK
	endif

	//NA ALTERAÇÃO OU EXCLUSÃO DO PEDIDO NÃO PERMITIR SE TIVER PA GERADA
	IF (lAltera .OR. lExclui) .AND. lBlqPCxSE2
		CQUERY := "SELECT E2_PREFIXO, E2_NUM, E2_PARCELA FROM " + RETSQLNAME("SE2") + " SE2"
		CQUERY += " WHERE SE2.D_E_L_E_T_ <> '*'"
		CQUERY += " AND E2_XPEDIDO = '"+cNum+"'"
		CQUERY += " AND E2_XPCFIL = '"+xFilial("SC7")+"'"	

		IF SELECT("TMP003") > 0
			TMP003->(DBCLOSEAREA())
		ENDIF

		TCQUERY CQUERY NEW ALIAS "TMP003"

		IF !TMP003->(EOF())
			CMENS := "Pedido de compra informado em Pagamento Antecipado (PA)" + cEoL
			WHILE !TMP003->(EOF())
				CMENS +=  "Prefixo: " + TMP003->E2_PREFIXO + "      Número: " + TMP003->E2_NUM + "     Parcela:" + TMP003->E2_PARCELA + cEoL		
				TMP003->(DBSKIP())
			ENDDO
			MSGINFO(CMENS)
			lRetorno := .F.
		ENDIF

		TMP003->(DBCLOSEAREA())

	ENDIF

	RestArea(aAreaSCR)	
	RestArea(aAreaSC7)
	RestArea(aArea)
Return(lRetorno)


