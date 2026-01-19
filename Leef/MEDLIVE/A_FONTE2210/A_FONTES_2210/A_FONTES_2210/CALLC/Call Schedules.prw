//{IX} ================================================================================
//{IX} 000033 = User Function LE001SCH()
//{IX} 000089 = User Function LibPedEs(aParam) // (42586) Percorre SC5 E SC6 para liberação dos pedidos não faturados na data definida
//{IX} 000198 = user Function EmVendSC(aParam) //( 42589) Envia email com pedidos a vencer HOJE e AMANHÃ para vendedor 1 e vendedor 2 no cadastro do pedido
//{IX} 000326 = user Function EmVendFT(aParam) // (42587) Envia email com pedidos a FATURAR HOJE (BOMPARA) para vendedor 1 e vendedor 2 no cadastro do pedido
//{IX} 000417 = Static Function MontaHtm(cOpc) // Monta texto para pedidos a vencer/FATURAR
//{IX} 000437 = Static Function envEm()  // Envia e-mail Bom para e Datal Limite
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "TBICONN.CH"
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "ap5mail.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE IMP_DISCO 1
#DEFINE IMP_SPOOL 2
#DEFINE IMP_EMAIL 3
#DEFINE IMP_EXCEL 4
#DEFINE IMP_HTML  5
#DEFINE IMP_PDF   6
#Define  CRLF Chr(13)+Chr(10)

///*/{Protheus.doc} LE001SCH
//Função LE001SCH
//@author koliveira
//@version 1.0
///*/
User Function LE001SCH()
   Private lJob   := Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu (.F.)
   Private oProcess := NIL
   Private cServer
   Private cAccount
   Private cFrom
   Private cPassword
   Private lExeHora := .F.
   Private cMsg := ''

   cMsg := ('[LE001SCH] 43 - Executando LE001SCH '+ DTOC(DATE()) + ' - ' +TIME())+" ->  lJOB = "+iif(lJob,'.T.','.F.')+CRLF

   //Bloco adicionado devido ao Bug do serviço de schedule.
   //O mesmo está disparando os schedules às 00:00
   //Independente do primeiro horário agendado.
   //Adicionado dia 08/08/2019
   If Substr(Time(),1,2) ==  '00' //13:40:00
      lExeHora := .F.
      cMsg += ("[LE001SCH] 51- Execução LE001SCH interrompida. Processo disparado em hora incorreta ")+CRLF
   Else
      lExeHora := .T.
      cMsg += ("[LE001SCH] 54 - Executando o processo LE001SCH na hora: " +Time())+CRLF
   EndIf
   If lExeHora
      ///*cServer    := ALLTRIM(GETMV("MV_RELSERV"))    // smtplw.com.br:587
      //cAccount   := ALLTRIM(GETMV("MV_RELACNT"))    // medilar-idc
      //cFrom      := ALLTRIM(GETMV("MV_RELAUSR"))    // erp@medlive.com.br
      //cPassword  := ALLTRIM(GETMV("MV_RELPSW"))     // KOzVDrMK9677
      //cMsg += ('[LE001SCH] 51 - EmVendSc')+CRLF
      //U_EmVendSC()*/
      If lJob
         RPCSetType(3)
         PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FAT' TABLES 'SC5,SC6,SC0,SC9,SA3'
         cServer    := ALLTRIM(GETMV("MV_RELSERV"))    // smtplw.com.br:587
         cAccount   := ALLTRIM(GETMV("MV_RELACNT"))    // medilar-idc
         cFrom      := ALLTRIM(GETMV("MV_RELAUSR"))    // erp@medlive.com.br
         cPassword  := ALLTRIM(GETMV("MV_RELPSW"))     // KOzVDrMK9677

         cMsg += ('[LE001SCH] 71 - libPedEs')+CRLF
         U_LibPedEs()
         cMsg += ('[LE001SCH] 73 - EmVendSc')+CRLF
         U_EmVendSC()
         cMsg += ('[LE001SCH] 75 - EmVendFT')+CRLF
         U_EmVendFT()
         cMsg += ('[LE001SCH] 77 - le001sch')+CRLF
         ////conout( cMsg )
         //MemoWrite( "\console_LE001SCH_"+DTOC(DATE())+".txt", cMsg )
      EndIf
   Else
      cMsg += ('diognes - Pulou rotina LE001SCH. Hora Errada ')+CRLF
   EndIf //If da correção do BUG
  //conout( cMsg )
Return



User Function LibPedEs(aParam) // (42586) - Percorre SC5 E SC6 para liberação dos pedidos não faturados na data definida
   Local cQry := ''
   Local lJob   := Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu
   Local lExeHora := .F.
   Local cMsg := ''
   Local nc6:=0
   Private aCabec   := {}
   Private aItens   := {}
   Private ac6itens := {}
   PRivate aLinha := {}
 
   cMsg := ('[LibPedEs] 95 - Executando LibPedEs '+ DTOC(DATE()) + ' - ' +TIME())+" ->  lJOB = "+iif(lJob,'.T.','.F.')+CRLF

   //Bloco adicionado devido ao Bug do serviço de schedule.
   //O mesmo está disparando os schedules às 00:00
   //Independente do primeiro horário agendado.
   //Adicionado dia 08/08/2019
   If Substr(Time(),1,2) ==  '00' //13:40:00
      lExeHora := .F.
      cMsg += ("[LibPedEs] 103 - Execução LibPedEs interrompida. Processo disparado em hora incorreta ")+CRLF
   Else
      lExeHora := .T.
      cMsg += ("[LibPedEs] 106 - Executando o processo LibPedEs na hora: " +Time())+CRLF
   EndIf

   If lExeHora

      If lJob

         RPCSetType(3)
         RpcSetEnv(aParam[1],aParam[2],,,"FAT")
         //PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FAT' TABLES 'SC5,SC6,SC0,SC9,SA3'
         //Query na SC5
         cQry := 'select C5_FILIAL,'
         cQry += ' C5_NUM,    '
         cQry += ' C5_BOMPARA,'
         cQry += ' C5_MDTLIM   '
         cQry += ' from ' + RetSqlName("SC5")
         cQry += " wheRE D_E_L_E_T_ =  '' "
         cQry += " and ('" + dToS(date()) + "' > C5_MDTLIM  AND '" + dToS(date()) + "'  >  C5_BOMPARA)"
         cQry += " and (C5_MDTLIM != '' OR C5_BOMPARA != '' )"
         cQry += " and (C5_NOTA = '')"   // Assis - para não pegar pedidos encerrados (42589) - 09/01/20-10:57
         cQry += " and                                       "
         /* cQry += " ((select count(C9_PEDIDO)  from "+ RetSqlName("SC9")+ " where SC9010.D_E_L_E_T_ = '' and C9_PEDIDO = C5_NUM                       ) >0  OR "
         cQry += "  (select count(C6_RESERVA) from "+ RetSqlName("SC6")+ " where SC6010.D_E_L_E_T_ = '' and C6_NUM    = C5_NUM  and C6_RESERVA != '' ) >0  )  "*/
         cQry += " ((select count(C9_PEDIDO)  from "+ RetSqlName("SC9")+ " where SC9010.D_E_L_E_T_ = '' and C9_PEDIDO = C5_NUM    AND C9_FILIAL=C5_FILIAL AND  C9_BLCRED=' '  AND C9_NFISCAL=' ' and C9_BLEST =' '     ) >0  OR "
         cQry += "  (select count(C6_RESERVA) from "+ RetSqlName("SC6")+ " where SC6010.D_E_L_E_T_ = '' and  C6_FILIAL=C5_FILIAL  AND C6_BLQ NOT IN('R','S') and C6_NUM    = C5_NUM  and C6_RESERVA != '' ) >0  ) 
         cMsg += cQry +CRLF
         cMsg +=('[LibPedEs] 133 - libPedEs')+CRLF
		 cQry := ChangeQuery(cQry)
         dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TEMPC5",.T.,.T.)
		 if TEMPC5->(EOF())
            cMsg += ('[LibPedEs] 137 - EOF() na Query C5 - (TEMPC5)')+CRLF
		 endif
         While TEMPC5->(!(EOF()))
				cMsg +=('[LibPedEs] 140 - Pedido venda: '+ TEMPC5->C5_NUM)+CRLF
				aCabec:={}
				ac6itens:={}
				aadd(aCabec, {"C5_NUM"    , TEMPC5->C5_NUM   , Nil})
				dbselectarea('SC6')
				dbsetorder(1)
				dbseek(xfilial('SC6')+TEMPC5->C5_NUM)
				while SC6->(!EOF()) .and. (TEMPC5->C5_FILIAL+TEMPC5->C5_NUM == xfilial('SC6')+SC6->C6_NUM)
                  //Bloco que verifica e limpa reserva na SC0
                  IF alltrim(SC6->C6_RESERVA) != ''
                     dbselectarea('SC0');dbsetorder(1)
                     IF dbseek(xfilial('SC0')+SC6->C6_RESERVA+SC6->C6_PRODUTO+SC6->C6_LOCAL)
                        a430Reserv({ 3,SC0->C0_TIPO,SC0->C0_DOCRES,SC0->C0_SOLICIT,SC0->C0_FILRES},;
                        SC0->C0_NUM,;
                        SC0->C0_PRODUTO,;
                        SC0->C0_LOCAL,;
                        SC0->C0_QUANT,;
                        {SC0->C0_NUMLOTE,SC0->C0_LOTECTL,SC0->C0_LOCALIZ,SC0->C0_NUMSERI})
                        cMsg += ('[LibPedEs] 158 - deleção de reserva da SC0')+CRLF
                     EndIf
                     cMsg += ('[LibPedEs] 160 - deleção de reserva da SC6(na SC0)')+CRLF
                     RecLock("SC6",.F.)
                     SC6->C6_RESERVA := ''
                     SC6->(MsUnLock())
                  Endif
				  aadd(ac6itens, {SC6->C6_ITEM, SC6->C6_PRODUTO,SC6->C6_QTDVEN,SC6->C6_PRCVEN,SC6->C6_VALOR,SC6->C6_TES, SC6->(RECNO()), .F.})
                  dbselectarea('SC6')
                  SC6->(dbskip())
				End do
				if len(ac6itens)>0
					aItens:={}
					for nc6:=1 to len(ac6itens)
						ac6Itens[nc6][5]:=round(ac6Itens[nc6][3]*ac6Itens[nc6][4],2)
						aLinha := {}
						aadd(aLinha,{"LINPOS","C6_ITEM",ac6Itens[nc6][1]})
						aadd(aLinha,{"C6_ITEM"   , ac6Itens[nc6][1], Nil})
						aadd(aLinha,{"C6_PRODUTO", ac6Itens[nc6][2], Nil})
						aadd(aLinha,{"C6_QTDVEN" , ac6Itens[nc6][3], Nil})
						aadd(aLinha,{"C6_PRCVEN" , ac6Itens[nc6][4], Nil})
						aadd(aLinha,{"C6_VALOR"  , ac6Itens[nc6][5], Nil})
						aadd(aLinha,{"C6_TES"    , ac6Itens[nc6][6], Nil})
						aadd(aLinha,{"AUTDELETA","N",Nil})
						aadd(aItens, aLinha)    
					Next nc6   
					if len(aItens)>0  // tem novos itens para incluir
						exesmfrt:= .F.
						lMsErroAuto := .F.
						cMsg += ('[LibPedEs] 187 - MSexecAuto Mata410 ')+CRLF
						MSExecAuto({|a, b, c, d| MATA410(a, b, c, d)}, aCabec, aItens, 4, .F.)  // 3= inlucaso 4=alteracao incluindo novos itens
                  //
                  ConfirmSx8()  // FORÇA LIBERAÇÃO DOS NUMEROS - MACHADO 10/06/22
                  //
						If lMsErroAuto
							cMsg += ('[LibPedEs] 190- Erro no MSexecAuto Mata410 ')+CRLF+MostraErro()+CRLF
						else	
							cMsg += ('[LibPedEs] 193 - Sucesso no MsExecAuto  Mata410 ')+CRLF
						endif
        		        dbselectarea("SC6")
						dbsetorder(1)
						dbseek(xfilial("SC6")+ TEMPC5->C5_NUM )
						do while !eof() .and. (xfilial("SC6")+ TEMPC5->C5_NUM )==(sc6->c6_filial+sc6->c6_num)
							reclock("SC6", .F.)
							sc6->c6_regwms :="1" 
							msunlock()
							sc6->(dbskip())
						enddo
						exesmfrt:= .T.
					else 	
						cMsg += ('[LibPedEs] 196 - len(aItens)<=0 ')+CRLF
					endif
				else	
						cMsg += ('[LibPedEs] 199 - len(ac6Itens)<=0 ')+CRLF
				endif
            dbselectarea('TEMPC5')
            TEMPC5->(dbskip())
         enddo
         TEMPC5->(dbclosearea())
        //conout(cMsg)
		 RpcClearEnv()
         //RESET ENVIRONMENT
      Endif
   Endif
Return


user Function EmVendSC(aParam) //( 42589) Envia email com pedidos a vencer HOJE e AMANHÃ para vendedor 1 e vendedor 2 no cadastro do pedido
   Local   cQry := ''
   Private lJob   := Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu
   Private oProcess := NIL
   Private cServer
   Private cAccount
   Private cFrom
   Private cPassword
   Private lExeHora := .F.
   Private cMsg := ''
   Private cTodosEm := ''
   Private aPed  := {}
   Private CNOMEV  := ''
   Private cSub     := "Pedidos a vencer - MEDILAR"
   Private cTexto    := ""
   PRIVATE cLF_ACOMP := ""  // Parametro Leef para acompanhamento de e-mails - Preencher o parametro com e-mail 

   cMsg := ('[EmVendSC] 216 - Executando EmVendSC '+ DTOC(DATE()) + ' - ' +TIME())+" ->  lJOB = "+iif(lJob,'.T.','.F.')+CRLF

   //Bloco adicionado devido ao Bug do serviço de schedule.
   //O mesmo está disparando os schedules às 00:00
   //Independente do primeiro horário agendado.
   //Adicionado dia 08/08/2019
   If Substr(Time(),1,2) ==  '00' //13:40:00
      lExeHora := .F.
      cMsg += ("[EmVendSC] 224 - Execução EmVendSC interrompida. Processo disparado em hora incorreta")+CRLF
   Else
      lExeHora := .T.
      cMsg += ("[EmVendSC] 227 - Executando o processo EmVendSC na hora: " +Time())+CRLF
   EndIf
   If lExeHora

      If lJob
         RPCSetType(3)
         RpcSetEnv(aParam[1],aParam[2],,,"FAT")
         //PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FAT' TABLES 'SC5,SC6,SC0,SC9,SA3'
         cLF_ACOMP  :=alltrim(SuperGetMV("LF_ACOMP"))         
         cServer    := ALLTRIM(GETMV("MV_RELSERV"))    // smtplw.com.br:587
         cAccount   := ALLTRIM(GETMV("MV_RELACNT"))    // medilar-idc
         cFrom      := ALLTRIM(GETMV("MV_RELAUSR"))    // erp@medlive.com.br
         cPassword  := ALLTRIM(GETMV("MV_RELPSW"))     // KOzVDrMK9677


         cQry := " select * from " + RetSqlName("SA3")
         cQry += " wheRE D_E_L_E_T_ =  '' "

         dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SA3",.T.,.T.)
         cMsg += ('[EmVendSC] 245 - Pós Query ')+CRLF
         dbselectarea("SA3")
         While !SA3->(EOF())
            If !Empty(SA3->A3_EMAIL)

               CNOMEV:= SA3->A3_NOME
               cQry := ""
               cQry := "select count(C5_FILIAL) contador "
               cQry += " from " + RetSqlName("SC5")
               cQry += " wheRE D_E_L_E_T_ =  '' "
               cQry += " and ( ( C5_BOMPARA >= C5_MDTLIM  and C5_BOMPARA between '" + dToS(date())+ "' and '" + dToS(DaySum(date(),1)) + "' ) "
               cQry += "   or  ( C5_MDTLIM  >= C5_BOMPARA and C5_MDTLIM  between '" + dToS(date())+ "' and '" + dToS(DaySum(date(),1)) + "' ))"
               cQry += " and (C5_MDTLIM != '' OR C5_BOMPARA != '' ) and C5_LIBEROK = ''"
               cQry += " and (C5_VEND1 = '"+SA3->A3_COD+"' or C5_VEND2 = '"+SA3->A3_COD+"') "

               If Select("TEMP_count") > 0
                  dbSelectArea("TEMP_count")
                  dbCloseArea()
               EndIf

               dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TEMP_count",.F.,.T.)
               dbselectarea("TEMP_count")
               nRec := TEMP_count->contador
               cQry := ""
               cQry := "select C5_FILIAL,"
               cQry += " C5_NUM,    "
               cQry += " C5_BOMPARA,"
               cQry += " C5_VEND1,  "
               cQry += " C5_VEND2,  "
               cQry +=  " C5_CLIENTE,"
               cQry += " C5_MDTLIM  "
               cQry += " from " + RetSqlName("SC5")
               cQry += " wheRE D_E_L_E_T_ =  '' "
               cQry += " and ( ( C5_BOMPARA >= C5_MDTLIM  and C5_BOMPARA between '" + dToS(date())+ "' and '" + dToS(DaySum(date(),1)) + "' ) "
               cQry += "   or  ( C5_MDTLIM  >= C5_BOMPARA and C5_MDTLIM  between '" + dToS(date())+ "' and '" + dToS(DaySum(date(),1)) + "' ))"
               //Paulo Soares  12/04/2022 Solictado por Cleiton 
               //cQry += " and ((('" + dToS(DaySum(date(),1)) + "' = C5_MDTLIM and C5_MDTLIM >= C5_BOMPARA)  or (C5_MDTLIM <= C5_BOMPARA and '" + dToS(DaySum(date(),1)) + "' = C5_BOMPARA))"
               //cQry += " or  (('"  + dToS(date())           + "' = C5_MDTLIM and C5_MDTLIM >= C5_BOMPARA)  or (C5_MDTLIM <= C5_BOMPARA and '" + dToS(date())           + "' = C5_BOMPARA)))"
               cQry += " and (C5_MDTLIM != '' OR C5_BOMPARA != '' ) and C5_LIBEROK = ''"
               cQry += " and (C5_VEND1 = '"+SA3->A3_COD+"' or C5_VEND2 = '"+SA3->A3_COD+"') "

               cMsg += cQry +CRLF

               If Select("TEMPC5") > 0
                  dbSelectArea("TEMPC5")
                  dbCloseArea()
               EndIf

               dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TEMPC5",.F.,.T.)

               dbselectarea("TEMPC5")
               cMsg += ('[EmVendSC] 295 - Vend-> '+SA3->A3_COD+" Regs-> "+cValToChar(nRec))+CRLF

               while !(eof())

                  aadd(aPed,{TEMPC5->C5_NUM,;
                  TEMPC5->C5_CLIENTE,;
                  posicione('SA1',1,xFilial('SA1')+TEMPC5->C5_CLIENTE,"A1_NOME")})
                  dbselectarea("TEMPC5")
                  dbskip()
               end
               TEMPC5->(dbclosearea())
               //Envia Email para vendedor
               cTodosEm  := SA3->A3_EMAIL+iif(len(alltrim(cLF_ACOMP))>0,';'+cLF_ACOMP,'') //SA3->A3_EMAIL//'diognes@leef.com.br;koliveira@leef.com.br'//SA3->A3_EMAIL
               If Len(aPed) > 0
                  MontaHtm('1')
                  cMsg += ('[EmVendSC] 310 - EmVendSC - Montou email')+CRLF
                  cMsg += envEm('EmVendSC')+ CRLF
                  cMsg += ('[EmVendSC] 312 - envio email vendedor: '+SA3->A3_COD)+CRLF
               endif
               aPed:={}
            EndIf
            dbselectarea('SA3')
            SA3->(dbskip())
         End
         SA3->(dbCloseArea())
        //conout(cMsg)
		 RpcClearEnv()
      Endif
   Endif
Return



user Function EmVendFT(aParam) // (42587) - Envia email com pedidos a FATURAR HOJE (BOMPARA) para vendedor 1 e vendedor 2 no cadastro do pedido
   Local   cQry := ''
   Private lJob   := Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu
   Private oProcess := NIL
   Private cServer
   Private cAccount
   Private cFrom
   Private cPassword
   Private lExeHora := .F.
   Private cMsg := ''
   Private cTodosEm := ''
   Private aPed  := {}
   Private CNOMEV  := ''
   Private cSub     := "Pedidos a faturar - MEDILAR"
   Private cTexto    := ""
   PRIVATE cLF_ACOMP := ""  // Parametro Leef para acompanhamento de e-mails - Preencher o parametro com e-mail 
   cMsg := ('[EmVendFT] 343- Executando EmVendFT '+ DTOC(DATE()) + ' - ' +TIME())+" ->  lJOB = "+iif(lJob,'.T.','.F.')+CRLF

   //Bloco adicionado devido ao Bug do serviço de schedule.
   //O mesmo está disparando os schedules às 00:00
   //Independente do primeiro horário agendado.
   //Adicionado dia 08/08/2019
   If Substr(Time(),1,2) ==  '00' //13:40:00
      lExeHora := .F.
      cMsg += ("[EmVendFT] 351 - Execução EmVendFT interrompida. Processo disparado em hora incorreta ")+CRLF
   Else
      lExeHora := .T.
      cMsg += ("[EmVendFT] 354 - Executando o processo EmVendFT na hora: " +Time())+CRLF
   EndIf
   If lExeHora

      If lJob
         RPCSetType(3)
         RpcSetEnv(aParam[1],aParam[2],,,"FAT")
         //PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' MODULO 'FAT' TABLES 'SC5,SC6,SC0,SC9,SA3'
         cLF_ACOMP  :=alltrim(SuperGetMV("LF_ACOMP"))         
         cServer    := ALLTRIM(GETMV("MV_RELSERV"))    // smtplw.com.br:587
         cAccount   := ALLTRIM(GETMV("MV_RELACNT"))    // medilar-idc
         cFrom      := ALLTRIM(GETMV("MV_RELAUSR"))    // erp@medlive.com.br
         cPassword  := ALLTRIM(GETMV("MV_RELPSW"))     // KOzVDrMK9677


         cMsg += ('[EmVendFT] 368 - Inicio Leitura')+CRLF
         dbselectarea('SA3')
         dbgotop()
         While !(EOF())
            If !Empty(SA3->A3_EMAIL)
               CNOMEV:= SA3->A3_NOME
               cQry := "select C5_FILIAL,"
               cQry += " C5_NUM,    "
               cQry += " C5_BOMPARA,"
               cQry += " C5_VEND1,  "
               cQry += " C5_VEND2,  "
               cQry +=  " C5_CLIENTE,"
               cQry += " C5_MDTLIM  "
               cQry += " from " + RetSqlName("SC5")
               cQry += " wheRE D_E_L_E_T_ =  '' "
               cQry += " and ('" + dToS(date())+ "' = C5_BOMPARA)"
               cQry += " and (C5_BOMPARA != '' ) and C5_LIBEROK = '' "
               cQry += " and (C5_VEND1 = '"+SA3->A3_COD+"' or C5_VEND2 = '"+SA3->A3_COD+"') "

               dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TEMPC5",.T.,.T.)

               dbselectarea("TEMPC5")
               while !(eof())
                  aadd(aPed,{TEMPC5->C5_NUM,;
                  TEMPC5->C5_CLIENTE,;
                  posicione('SA1',1,xFilial('SA1')+TEMPC5->C5_CLIENTE,"A1_NOME")})
                  dbselectarea("TEMPC5")
                  dbskip()
               end
               TEMPC5->(dbclosearea())
               //Envia Email para vendedor
               cTodosEm  := SA3->A3_EMAIL+iif(len(alltrim(cLF_ACOMP))>0,';'+cLF_ACOMP,'') //SA3->A3_EMAIL
               If Len(aPed) > 0
                  MontaHtm('2')
                  cMsg += ('[EmVendFT] 402 - Montou email')+CRLF
                  cMsg += envEm('EmVendFT')+ CRLF
                  cMsg += ('[EmVendFT] 404 - envio email vendedor: '+SA3->A3_COD)+CRLF
               endif
               aPed:={}
               dbclosearea()
            EndIf
            dbselectarea('SA3')
            dbskip()
         End
        //conout(cMsg)
		 RpcClearEnv()
         //RESET ENVIRONMENT
      Endif
   Endif
Return


Static Function MontaHtm(cOpc) // Monta texto para pedidos a vencer/FATURAR
Local iX:=0
   cTexto := "<html>Prezado(a) Vendedor "+ alltrim(cNomeV)+". <br>" + CRLF+ CRLF
   cTexto += "Estamos encaminhando a lista de pedidos"
   If cOpc = '1'
      cTexto += " prestes a vencer.<br><br>" + CRLF+ CRLF
   ElseIf cOpc = '2'
      cTexto += " para faturar hoje.<br><br>" + CRLF+ CRLF
   Endif
   for iX := 1 to len(aPed)
      cTexto += "<tr><td>Pedido: "+alltrim(aPed[iX,1])+" - "
      cTexto += " Cliente: " + alltrim(aPed[iX,2]) + ' - ' +  alltrim(aPed[iX,3]) + " </td></tr>"
      cTexto += "<br>"
   next iX
   cTexto += " <br>"
   cTexto += "<tr><td> Este email foi gerado via Workflow. Não responda este email.</td></tr>" + CRLF+ CRLF
   cTexto += "</table>" + CRLF
   cTexto += "</html>" + CRLF
Return

Static Function envEm(_FunOri)  // Envia e-mail Bom para e Datal Limite
   Local cMsgEr     := ""
   Local cBcc       := ""
   Local cSubject   := cSub
   Local cTextoEmail:= cTexto
   Local cTo        := cTodosEm
   Local cUser      := ""
   Local cPass      := ""
   Local xRet
   Local oServer
   Local oMessage
   Private LMSGERROR
   cServer:=strtran(cServer,":587","")
   cUser  :=cAccount
   cPass  :=cPassword

   cMsg += ('['+_FunOri+'] envEm() 455 - Envio Email bom para e data limite')+ CRLF
   oServer := tMailManager():New()
   oServer:SetUseTLS( .T. )
   xRet    := oServer:Init( "", cServer, cAccount, cPassword, 0, 587 )

   if xRet != 0
      cMsgEr := "["+_FunOri+"] envEm() 461 - Falha na inicialização do servidor SMTP : " + oServer:GetErrorString( xRet )
      return
   endif
   xRet := oServer:SetSMTPTimeout( 60 )
   if xRet != 0
      cMsgEr := "["+_FunOri+"] envEm() 466 - Tempo para ajuste do protocolo  " + cProtocol + " expirou em " + cValToChar( nTimeout )
   endif
   xRet := oServer:SMTPConnect()
   if xRet <> 0
      cMsgEr := "["+_FunOri+"] envEm() 470 - Falha ao conectar no Servidor SMTP: " + oServer:GetErrorString( xRet )
      return
   endif
   xRet := oServer:SmtpAuth( cUser, cPass )
   if xRet <> 0
      cMsgEr := "["+_FunOri+"] envEm() 475 - Falha ao autenticar no servidor SMTP : " + oServer:GetErrorString( xRet )
      oServer:SMTPDisconnect()
      return
   endif
   oMessage := TMailMessage():New()
   oMessage:Clear()
   oMessage:cDate    := cValToChar( Date() )
   oMessage:cFrom    := cFrom
   oMessage:cSubject := cSub
   oMessage:cTo      := cTo//+''
   oMessage:cBody    := cTextoEmail

   xRet :=oMessage:Send( oServer )
   if xRet <> 0
      cMsgEr := "["+_FunOri+"] envEm() 489 - Falha ao enviar a mensagem : " + oServer:GetErrorString( xRet )
   else
      cMsgEr := ("["+_FunOri+"] envEm() 491 - Email Enviado  para vendedor " +cTo+"!  via schedule EmVendSC() call schedules.prw")
   endif
   xRet := oServer:SMTPDisconnect()
   if xRet <> 0
      cMsgEr := "["+_FunOri+"] envEm() 495 - Falha ao disconectar do servidor SMTP: " + oServer:GetErrorString( xRet )
   endif

Return cMsgEr





