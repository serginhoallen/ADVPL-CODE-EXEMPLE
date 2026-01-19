//{IX} ================================================================================
//{IX} 000022 = User Function FINALEG()
//{IX} ================================================================================
#include "protheus.ch"
///*
//O ponto de entrada FINALEG é utilizado para customizar as legendas de Mbrowse do módulo Financeiro.
//O resultado deste ponto de entrada substitui as legendas padrões do sistema.
//*/
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: FINALEG.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 14/01/2019                                                          ##
// Objetivo..: Montar legenda módulo financeiro                                    ##
//           :                                                                     ##
// ##################################################################################
User Function FINALEG()
	Local nReg     := PARAMIXB[1]
	Local cAlias   := PARAMIXB[2]
	Local aRegras := PARAMIXB[3] // Regras do padrão
	Local aLegendas := PARAMIXB[4] // Legendas do padrão
	Local uRetorno := {}
	Local aLegenda := {}
	local lCmpCustm:= (SE1->(FieldPos("E1_CBBANCO"))) > 0  //testa se foi aplicado o Upstr e Criada as tabelas e campos
	Aadd(aLegenda , {"BR_VERDE"   , "Titulo em aberto"       })  // 1
	Aadd(aLegenda , {"BR_AZUL"    , "Baixado parcialmente"   }) // 2
	Aadd(aLegenda , {"BR_VERMELHO", "Titulo baixado"         })  //3
	Aadd(aLegenda , {"BR_PRETO"   , "Titulo em bordero"      })// 4
	Aadd(aLegenda , {"BR_BRANCO"  , "Adiantamento com saldo" })  //5
	Aadd(aLegenda , {"BR_CINZA"   , "Titulo baixado parcialmente e em bordero" })  //6
	Aadd(aLegenda , {"BR_MARROM"  , "Adiantamento de Imp. Bx. com saldo"}) //7
	Aadd(aLegenda , {"BR_PINK"    , "CO.Xml Registrado em Banco"}) //8
	Aadd(aLegenda , {"BR_VIOLETA" , "Titulo Vencido"})  //9
	Aadd(aLegenda , {"BR_AMARELO" , "Titulo protestado"}) //10 "
	//Aadd(aLegenda , {"br_cancel", "Titulo Rejeitado no Banco"}) //12
	//if SE1->(FieldPos("E1_CBBANCO")) > 0  //testa se foi aplicado o Upstr e Criada as tabelas e campos
	If nReg = Nil
		If cAlias = "SE1"
//			DbSelectarea("SE1")
//				Aadd(uRetorno, { 'AllTrim(E1_ITSSIT) $ "S4"', aLegenda[12][1] } ) //3
			Aadd(uRetorno, { '((ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2)) .and. ROUND(E1_SALDO,2) > 0)', aLegenda[2][1] } ) //8   e veio para cá , porque estava aparecendo vencido o parcial
			Aadd(uRetorno, { '((E1_VENCREA < dDataBase) .and. ROUND(E1_SALDO,2) > 0)', aLegenda[9][1] } ) //3
			if lCmpCustm
				Aadd(uRetorno, { '(!EMPTY(E1_CBBANCO))', aLegenda[8][1] } ) //3
			endif
			Aadd(uRetorno, { 'ROUND(E1_SALDO,2) = 0', aLegenda[3][1] } ) //2
			Aadd(uRetorno, { '!Empty(E1_NUMBOR) .and.(ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2))', aLegenda[6][1] } )  //5
			Aadd(uRetorno, { 'E1_TIPO == "'+MVRECANT+'".and. ROUND(E1_SALDO,2) > 0', aLegenda[5][1] } ) //6
			Aadd(uRetorno, { '!Empty(E1_NUMBOR)', aLegenda[4][1] } ) //7
//				Aadd(uRetorno, { 'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. E1_SITUACA == "F"', aLegenda[11][1] } )   //9
			Aadd(uRetorno, { '.T.', aLegenda[1][1] } )
		Else
//			DbSelectarea("SE2")
			IF !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")
				aLegenda[10,2] := "Titulo aguardando liberacao"
				Aadd(uRetorno, { ' EMPTY(E2_DATALIB) .AND. (SE2->E2_SALDO+SE2>E2_SDACRES-SE2->E2_SDDECRE) > GetMV("MV_VLMINPG") .AND. E2_SALDO > 0', aLegenda[11][1] } )
			EndIf
			For nI := 1 To Len(aRegras)
				aAdd(uRetorno,{aRegras[nI][1],aRegras[nI][2]})
			Next nI
			if len(aLegendas) > 0
				aLegenda:= aLegendas
			endif
			// Retirado por Assis em 25/01/2024
			// Aadd(uRetorno, { 'E2_TIPO == "'+MVPAGANT+'" .and. ROUND(E2_SALDO,2) > 0', aLegenda[5][1] } )
			// Aadd(uRetorno, { 'ROUND(E2_SALDO,2) + ROUND(E2_SDACRES,2) = 0', aLegenda[3][1] } )
			// Aadd(uRetorno, { '!Empty(E2_NUMBOR)', aLegenda[4][1] } )
			// Aadd(uRetorno, { 'ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2)', aLegenda[2][1] } )
			// Aadd(uRetorno, { 'E2_TIPO $ "INA/'+MVTXA+'" .and. ROUND(E2_SALDO,2) > 0 .And. E2_OK == "TA"  ', aLegenda[7][1] } )
			// Aadd(uRetorno, { '!Empty(E2_NUMBOR) .and.(ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2))', aLegenda[6][1] } )
			// Aadd(uRetorno, { '.T.', aLegenda[1][1] } )

		Endif
	Else
		If cAlias = "SE1"
//				Aadd(aLegenda, {"BR_AMARELO", "Titulo protestado"})
		Else
			IF !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")
				aLegenda[11,2] := "Titulo aguardando liberacao"
//				Aadd(aLegenda, {"BR_AMARELO",  "Titulo aguardando liberacao"})
			EndIf
		Endif
		BrwLegenda(cCadastro, "Legenda", aLegenda)
	Endif
	// endif
Return uRetorno
