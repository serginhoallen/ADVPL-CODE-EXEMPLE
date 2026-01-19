#INCLUDE "totvs.CH"
#INCLUDE "finxfin.ch"


User Function YYF040URET()
    Local aArea := GetArea()
    Local aRet  := {}
	Local dLegenda   := PARAMIXB[2]
	Local aPRBX1     := PARAMIXB[1]
    RestArea(aArea)

/*
*****  FONTE DE APOIO PARA SABER OS CRITERIOS DAS LEGENDAS.
*/
//For nX := 1 To Len(dLegenda)
//	cTexto += dLegenda[nX,1] + " | " + dLegenda[nX,2] + CRLF
//Next nX
//    MsgInfo(cTexto,"cTexto dLegenda "+ "F040URET " + str(len(dLegenda)))
//   MsgInfo(varinfo("F040URET aPRBX1 " + str(len(aPRBX1)), aPRBX1),"aPRBX1 "+ "F040URET " + str(len(aPRBX1)))
     MemoWrit( "C:\Temp\F040RET_aPRBX1.txt" ,varinfo('aPRBX1 ',  aPRBX1) )
     MemoWrit( "C:\Temp\F040RET_dLegenda.txt" ,varinfo('dLegenda ',  dLegenda) )
Return aRet

User Function FINALEG
Local nReg     := PARAMIXB[1]
Local cAlias   := PARAMIXB[2]
Local uRetorno := {}
Local aLegenda := {}
If nReg = Nil
	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	If cAlias = "SE1"
	    Aadd(uRetorno, {'ROUND(E1_SALDO,2) = 0',                                                        'BR_VERMELHO'})
        Aadd(uRetorno,  {'!Empty(E1_NUMBOR) .and.(ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2))',               'BR_CINZA'})
        Aadd(uRetorno,{'E1_TIPO == "RA ".and. ROUND(E1_SALDO,2) > 0 .And. !FXAtuTitCo()',              'BR_BRANCO'})
        Aadd(uRetorno,{'!Empty(E1_NUMBOR)',                                                            'BR_PRETO'})
        Aadd(uRetorno,{'!(ROUND(E1_SDACRES,2) > ROUND(E1_ACRESC,2)) .And. ROUND(E1_SALDO,2) + ROUND(E1_SDACRES,2) # ROUND(E1_VALOR,2) + ROUND(E1_ACRESC,2) .And. !FXAtuTitCo()', 'BR_AZUL'})
        Aadd(uRetorno,{'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. AllTrim(E1_SITUACA)== "F"',       'BR_VERDE_ESCURO'})
        Aadd(uRetorno,{'Iif(FindFunction("JurCNF"), JurCNF(SE1->(Recno())), .F.)',                     'BR_AZUL_CLARO'})
		Aadd(uRetorno,{ '.T.',                                                                         'BR_VERDE'}) 	

	Else
        Aadd(uRetorno, {' !( SE2->E2_TIPO $ MVPAGANT ).and. EMPTY(E2_DATALIB) .AND. (SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE) > SuperGetMV("MV_VLMINPG",.F.,0) .AND. E2_SALDO > 0','BR_AMARELO'})
        Aadd(uRetorno, {' (ALLTRIM(SE2->E2_ORIGEM) $ "FINA667|FINA677") .and. SE2->E2_MOEDA > 1 .AND. SE2->E2_TXMOEDA == 0 .AND. SE2->E2_SALDO > 0','BR_LARANJA'})
        Aadd(uRetorno, {'E2_TIPO $ "INA/TXA" .and. ROUND(E2_SALDO,2) > 0 .And. E2_OK == "TA"  ','BR_PINK'})
        Aadd(uRetorno, {'E2_TIPO == "PA " .and. ROUND(E2_SALDO,2) > 0','BR_BRANCO'})
        Aadd(uRetorno, {'ROUND(E2_SALDO,2) + ROUND(E2_SDACRES,2)  = 0', 'BR_VERMELHO' })
        Aadd(uRetorno, {'!Empty(E2_NUMBOR) .and.(ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2))','BR_CINZA'})
        Aadd(uRetorno, {'!Empty(E2_NUMBOR)','BR_PRETO'})
        Aadd(uRetorno, {'ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2)','BR_AZUL'})
		Aadd(uRetorno,{ '.T.',                                                                         'BR_VERDE'}) 	
	Endif
Else
	If cAlias = "SE1"
		aLegenda := {;
        {"BR_VERDE",          "Titulo em aberto"},;
        {"BR_AZUL",          "Baixado parcialmente"},;
        {"BR_VERMELHO",          "Titulo Baixado"},;
        {"BR_PRETO",          "Títulos em borderô"},;
        {"BR_BRANCO",          "Adiantamento com saldo"},;
        {"BR_CINZA",          "Titulo baixado parcialmente e em bordero"},;
        {"BR_AMARELO",          "Adiantamento de Imp. Bx. com saldo"},;
        {"BR_VERDE_ESCURO",          "Titulo Protestado"},;
        {"BR_AZUL_CLARO",          "Fatura Cancelada (SIGAPFS)"};
	 	}
	    Aadd(uRetorno, {'ROUND(E1_SALDO,2) = 0',                                                        'BR_VERMELHO'})
        Aadd(uRetorno,  {'!Empty(E1_NUMBOR) .and.(ROUND(E1_SALDO,2) # ROUND(E1_VALOR,2))',               'BR_CINZA'})
        Aadd(uRetorno,{'E1_TIPO == "RA ".and. ROUND(E1_SALDO,2) > 0 .And. !FXAtuTitCo()',              'BR_BRANCO'})
        Aadd(uRetorno,{'!Empty(E1_NUMBOR)',                                                            'BR_PRETO'})
        Aadd(uRetorno,{'!(ROUND(E1_SDACRES,2) > ROUND(E1_ACRESC,2)) .And. ROUND(E1_SALDO,2) + ROUND(E1_SDACRES,2) # ROUND(E1_VALOR,2) + ROUND(E1_ACRESC,2) .And. !FXAtuTitCo()', 'BR_AZUL'})
        Aadd(uRetorno,{'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. AllTrim(E1_SITUACA)== "F"',       'BR_VERDE_ESCURO'})
        Aadd(uRetorno,{'Iif(FindFunction("JurCNF"), JurCNF(SE1->(Recno())), .F.)',                     'BR_AZUL_CLARO'})
	  	Aadd(uRetorno,{ '.T.',                                                                         'BR_VERDE'}) 	
	Else
		aLegenda := {;
     	{"BR_VERDE","Titulo em aberto"},;
     	{"BR_AZUL","Baixado parcialmente"},;
     	{"BR_VERMELHO","Titulo Baixado"},;
     	{"BR_PRETO","Títulos em borderô"},;
     	{"BR_BRANCO","Adiantamento com saldo"},;
     	{"BR_CINZA","Titulo baixado parcialmente e em bordero"},;
     	{"BR_PINK","Adiantamento de Imp. Bx. com saldo"},;
     	{"BR_AMARELO","Titulo aguardando liberacao"},;
     	{"BR_LARANJA","Adiantamento de Viagem sem taxa"};
	 	}
          Aadd(uRetorno, {' !( SE2->E2_TIPO $ MVPAGANT ).and. EMPTY(E2_DATALIB) .AND. (SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE) > SuperGetMV("MV_VLMINPG",.F.,0) .AND. E2_SALDO > 0','BR_AMARELO'})
          Aadd(uRetorno, {' (ALLTRIM(SE2->E2_ORIGEM) $ "FINA667|FINA677") .and. SE2->E2_MOEDA > 1 .AND. SE2->E2_TXMOEDA == 0 .AND. SE2->E2_SALDO > 0','BR_LARANJA'})
          Aadd(uRetorno, {'E2_TIPO $ "INA/TXA" .and. ROUND(E2_SALDO,2) > 0 .And. E2_OK == "TA"  ','BR_PINK'})
          Aadd(uRetorno, {'E2_TIPO == "PA " .and. ROUND(E2_SALDO,2) > 0','BR_BRANCO'})
          Aadd(uRetorno, {'ROUND(E2_SALDO,2) + ROUND(E2_SDACRES,2)  = 0', 'BR_VERMELHO' })
          Aadd(uRetorno, {'!Empty(E2_NUMBOR) .and.(ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2))','BR_CINZA'})
          Aadd(uRetorno, {'!Empty(E2_NUMBOR)','BR_PRETO'})
          Aadd(uRetorno, {'ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2)','BR_AZUL'})
          Aadd(uRetorno,{ '.T.',                                                                         'BR_VERDE'}) 	
	Endif
	 BrwLegenda(cCadastro, "Teste", aLegenda)
Endif
Return(uRetorno)
