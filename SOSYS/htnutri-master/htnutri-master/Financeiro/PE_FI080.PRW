//{HT} ================================================================================
//{HT} 000006 = User Function FA080PE
//{HT} 000071 = User Function MA090ATU(nOpc)
//{HT} 000096 = USER Function MMENS904
//{HT} ================================================================================
User Function FA080PE
   //=====================================================//
   //NOMEAR: PE_FI080.PRW
   //NOMEFU: FA080PE
   //INICIO: 00/00/00
   //APL001: chama impressão de cheques
   //CHM001: O ponto de entrada FA080PE sera executado na saida da funcao de baixa, apos gravar todos os dados e após a contabilização.
   //PAR001:
   //ALT001:
   //=====================================================//
   Local _aArea := getarea()
   //u_ponto("FA080PE")
   If !Empty(alltrim(M->cCheque))
      If MsgYesNo("Deseja Imprimir o Cheque ?","")
         dbSelectArea("SX1")
         dbSetOrder(1)
         If MsSeek("FIN480    01")
            //Acerto o parametro Banco
            RecLock("SX1",.F.)
            Replace x1_cnt01  With M->cBanco
            MsUnlock()
         Endif
         If MsSeek("FIN480    02")
            //Acerto o parametro Agencia
            RecLock("SX1",.F.)
            Replace x1_cnt01  With M->cAgencia
            MsUnlock()
         Endif
         If MsSeek("FIN480    03")
            //Acerto o parametro Conta
            RecLock("SX1",.F.)
            Replace x1_cnt01  With M->cConta
            MsUnlock()
         Endif
         If MsSeek("FIN480    04")
            //Acerto o parametro Cheque
            RecLock("SX1",.F.)
            Replace x1_cnt01  With M->cCheque
            MsUnlock()
         Endif
         If MsSeek("FIN480    05")
            //Acerto o parametro Cheque
            RecLock("SX1",.F.)
            Replace x1_cnt01  With M->cCheque
            MsUnlock()
         Endif
         If MsSeek("FIN480    08")
            //Acerto o parametro Data
            RecLock("SX1",.F.)
            Replace x1_cnt01  With dtos(dDebito)
            MsUnlock()
         Endif
         If MsSeek("FIN480    09")
            //Acerto o parametro Data
            RecLock("SX1",.F.)
            Replace x1_cnt01  With dtos(dDebito)
            MsUnlock()
         Endif
         FINR480()
      Endif
   Endif
   RestArea(_aArea)
Return
//*****************************************************
User Function MA090ATU(nOpc)
   //=====================================================//
   //NOMEAR: PE_FI080.PRW
   //NOMEFU: MA090ATU
   //INICIO: 14/11/2016
   //APL001: O ponto de entrada MA090ATU complementa após as operações de cadastro da rotina de moedas, passando como referencia a variável nOpc,
   //APL002: indicando qual operação foi realizada:1-Pesquisa 2-Visualiza 3-Inclui 4-Altera 5-Exclui 6-Projeta
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRetorno := .T.
   Local aInfo  := {}
   u_ponto("MA090ATU")
   IF ALTERA
      aadd(aInfo , "904-Alteraçao na cotação de moedas: " +DTOC(SM2->M2_DATA) )
      aadd(aInfo , "pelo usuário: "+Substr(cUsuario,7,15) )
      aadd(aInfo , " " )
      aadd(aInfo , "MOEDA2 (DOLAR)")
      aadd(aInfo , "Novo Conteúdo....: "+TRANSFORM(SM2->M2_MOEDA2,"@E 999,999.9999")  )
      MEnviaMail("904",aInfo)  // ENVIA MENSAGEM POR EMAIL
   ENDIF
Return .T.
USER Function MMENS904
   Local cMens := ""
   Local aInfo := PARAMIXB
   For m:=1 to Len(aInfo[1])
      cMens += aInfo[1][m]+CHR(13)+CHR(10)
   Next
Return cMens
//*******************************************************************
