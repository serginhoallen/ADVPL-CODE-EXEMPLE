User Function FINALEG
Local nReg     := PARAMIXB[1]
Local cAlias   := PARAMIXB[2]
Local uRetorno := {}
Local aLegenda := {	{"BR_VERDE"    , "Titulo em aberto"       },;	// "Titulo em aberto"					
{"BR_AZUL"     , "Baixado parcialmente"   },;	// "Baixado parcialmente"					
{"BR_VERMELHO" , "Titulo baixado"         },;	// "Titulo Baixado"					
{"BR_PRETO"    , "Titulo em bordero"      },;	// "Titulo em Bordero"					
{"BR_BRANCO"   , "Adiantamento com saldo" } }	// "Adiantamento com saldo"
If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado	
  uRetorno := {}	
  If cAlias = "SE1"		
   Aadd(aLegenda, {"BR_AMARELO", "Titulo protestado"}) //"Titulo Protestado"		
   Aadd(aLegenda, {"BR_MARRON_OCEAN", "Baixado parcialmente em Bordero"}) // Teste		
   Aadd(aLegenda, {"BR_PINK", "Entrada em Cartorio "}) // Teste	
   	
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) = 0', aLegenda[3][1] } )		
   Aadd(uRetorno, { 'E1_TIPO == "'+MVRECANT+'".and. ROUND(E1_SALDO,2) > 0', aLegenda[5][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. E1_SITUACA == "H"', aLegenda[8][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) <> ROUND(E1_VALOR,2) .and. !Empty(E1_NUMBOR)', aLegenda[7][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) <> ROUND(E1_VALOR,2) .and. Empty(E1_NUMBOR)', aLegenda[2][1] } )		
   Aadd(uRetorno, { '!Empty(E1_NUMBOR)', aLegenda[4][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. E1_SITUACA == "F"', aLegenda[6][1] } )		
   Aadd(uRetorno, { '.T.', aLegenda[1][1] } )	
  Else		
   IF !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")			
    Aadd(aLegenda, {"BR_AMARELO", "Titulo aguardando liberacao"}) //Titulo aguardando liberacao			
    Aadd(uRetorno, { ' EMPTY(E2_DATALIB) .AND. (SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE) > GetMV("MV_VLMINPG") .AND. E2_SALDO > 0', aLegenda[6][1] } )
   EndIf		
   Aadd(uRetorno, { 'E2_TIPO == "'+MVPAGANT+'" .and. ROUND(E2_SALDO,2) > 0', aLegenda[5][1] } )		
   Aadd(uRetorno, { 'ROUND(E2_SALDO,2) + ROUND(E2_SDACRES,2)  = 0', aLegenda[3][1] } )		
   Aadd(uRetorno, { '!Empty(E2_NUMBOR)', aLegenda[4][1] } )		
   Aadd(uRetorno, { 'ROUND(E2_SALDO,2)+ ROUND(E2_SDACRES,2) # ROUND(E2_VALOR,2)+ ROUND(E2_ACRESC,2)', aLegenda[2][1] } )		
   Aadd(uRetorno, { '.T.', aLegenda[1][1] } )	
  Endif
Else	
  If cAlias = "SE1"		
   Aadd(aLegenda, {"BR_AMARELO", "Titulo protestado"}) //"Titulo Protestado"		
   Aadd(aLegenda, {"BR_MARRON_OCEAN", "Baixado parcialmente em Bordero"}) // Teste		
   Aadd(aLegenda, {"BR_PINK", "Titulo em Cartorio "}) // Teste		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) = 0', aLegenda[3][1] } )		
   Aadd(uRetorno, { 'E1_TIPO == "'+MVRECANT+'".and. ROUND(E1_SALDO,2) > 0', aLegenda[5][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) <> ROUND(E1_VALOR,2) .and. !Empty(E1_NUMBOR)', aLegenda[7][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) <> ROUND(E1_VALOR,2) .and. Empty(E1_NUMBOR)', aLegenda[2][1] } )		
   Aadd(uRetorno, { '!Empty(E1_NUMBOR)', aLegenda[4][1] } )		
   Aadd(uRetorno, { 'ROUND(E1_SALDO,2) == ROUND(E1_VALOR,2) .and. E1_SITUACA == "F"', aLegenda[6][1] } )		
   Aadd(uRetorno, { '.T.', aLegenda[1][1] } )	
  Else		
   IF !Empty(GetMv("MV_APRPAG")) .or. GetMv("MV_CTLIPAG")			
    Aadd(aLegenda, {"BR_AMARELO",  "Titulo aguardando liberacao"}) //Titulo aguardando liberacao		
   EndIf	
  Endif		
  BrwLegenda(cCadastro, "Contas a Receber", aLegenda)
Endif
Return uRetorno