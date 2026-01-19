#Include 'Protheus.ch'
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
#INCLUDE "TOTVS.CH"   
                  
// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RegrasApi.PRW                                                             ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                  ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrtios - Sosys Business Insight            		         ##
// Data......: 12/01/2022                                                           ##
// Objetivo..: Fonte responsavel pela montagem cnab de transferências entre         ##
//             contas Zenvia                                                        ##
//--------------------------------------------------------------------------------- ##
// ###################################################################################

User Function CNABTRANSF()

   Local nI := 0      
   Local aTransfP := {}
   Local aTransfR := {}

   SetPrvt("DTEMP,CNOMARQ,NARQ,NTOT,CAGENCIA,CCTACOR,cBanco,cCodConv")
   SetPrvt("CRAZSOC,CDATAGRV,CDTTIME,CDATACRD,DDATFOL,cEndEmp,cMunEmp,cCEPEmp,cEstEmp")
   SetPrvt("NSEQUEN,CSEQ,NSEQLOTE,CSEQLOTE,nQtdLotes,CSEQHDR,NTOTAL,CREG,WFILIAL,NTIPO,CTIPO,")
   SetPrvt("cNomeBco,oTipo,cMatIni,cMatFim,cCCIni,cCCFim,cCCConv")
   
   Private oGet1
   Private oGet2
   Private dGet1 := Date()
   Private dGet2 := Date()
   Private cFil := Alltrim(cFilAnt)
   Private cNomeEmp   := SM0->M0_NOMECOM
   Private cRazSoc    := SM0->M0_NOME     // RAZAO SOCIAL DA EMPRESA 
   Private cEndEmp    := SM0->M0_ENDCOB   // ENDERECO EMPRESA
   Private cMunEmp    := SM0->M0_CIDCOB  // CIDADE
   Private cCEPEmp    := SM0->M0_CEPCOB                // CEP
   Private cEstEmp    := SM0->M0_ESTCOB                // UF  
   Private cBairroEnt := SM0->M0_BAIRENT
   Private cCidEnt    := SM0->M0_CIDENT
   Private cCnpjEmp   := SM0->M0_CGC
   Private cEstEnt    := SM0->M0_ESTENT
   Private cCepEnt    := SM0->M0_CEPENT


   //PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101" TABLES 'SE5' MODULO "FIN"

   DEFINE MSDIALOG oDlg1 TITLE "Qual período deseja gerar CNAB ?" FROM 0,0 TO 200,300 PIXEL
   @ 070, 030 BUTTON "Confirma" SIZE 40,10 PIXEL ACTION (lOk:=.T.,oDlg1:End())
   @ 070, 075 BUTTON "Cancela"  SIZE 40,10 PIXEL ACTION (lOk:=.F.,oDlg1:End())
   @ 020, 030 MSGET oGet1 VAR dGet1 SIZE 050, 010 OF oDlg1 COLORS 0, 16777215 PIXEL	
   @ 020, 075 MSGET oGet2 VAR dGet2 SIZE 050, 010 OF oDlg1 COLORS 0, 16777215 PIXEL 
   ACTIVATE DIALOG oDlg1 CENTERED 

   If !lOk
      //RESET ENVIRONMENT
      Return
   Endif   


   For nI :=1 to 4
      // Parametros da rotina.
     
      Do Case 
         Case nI == 1
            //cTipo    := Str(nTipo,1)
            cBanco   := "341" // COD. DO BANCO
            cAgencia := "0579 " // COD. DA AGENCIA DA EMPRESA
            cCtaCor  := "00829     " // COD. DA CONTA CORRENTE
            cDgtoVer := "3" 
            cDesc    := "Itau"  
            //cNomArq := "D:\TOTVS\PROD\Protheus12\Protheus_data\CNAB_Transferencia" + cBanco + "ZENVIA_CNAB400_ITAU_COBREM_"+FWTimeStamp()+".rem"'
            cNomArq  := "\CNAB_Transferencia\ZENVIA_CNAB240_ITAU_TRANSBANC_"+Dtos(date())+"_"+FWTimeStamp()+".rem"
         Case nI  == 2 
            cBanco	 := "104"
            cAgencia  := "2515 "
            cCtaCor   := "00002033"
            cDgtoVer  := "8" 
            cDesc     := "Caixa"
            cNomArq   := "\CNAB_Transferencia\ZENVIA_CNAB240_CAIXA_TRANSBANC_"+Dtos(date())+"_"+FWTimeStamp()+".rem"
         Case nI  == 3
            cBanco	 := "001"
            cAgencia  := "3415 "
            cCtaCor   := "35217    "
            cDgtoVer  := "9" 
            cDesc     := "Banco do Brasil"
            cNomArq   := "\CNAB_Transferencia\ZENVIA_CNAB240_BB_TRANSBANC_"+Dtos(date())+"_"+FWTimeStamp()+".rem"
         Case nI  == 4
            cBanco	 := "033"
            cAgencia  := "0079 "
            cCtaCor   := "13005236  "
            cDgtoVer  := "8" 
            cDesc     := "Santander"
            cNomArq   := "K:\ZENVIA\zenviasantandertest.rem"
         
         
      EndCase 

      IIF( Select('T_SE5')  !=0, T_SE5->(DbCLoseArea()  ), ) // Busca
      cQuery := "SELECT * FROM " + RetSqlName("SE5") + " WHERE "
      cQuery += " E5_PROCTRA IN( SELECT E5_PROCTRA FROM "+ RetSqlName("SE5") + " WHERE  E5_BANCO =  '" + cBanco + "' AND "
      cQuery += " E5_DATA BETWEEN '" + DtoS(dGet1) + "' AND '" + DtoS(dGet2) + "' AND "
      cQuery += " E5_TIPO = '' AND E5_MOEDA = 'TB' AND E5_ORIGEM = 'FINA100' AND E5_FILIAL= '"+xFilial("SE5")+ "' "
      cQuery += " AND E5_RECPAG = 'P') "
   
      dbUseArea( .F., "TOPCONN", TcGenQry(,,cQuery), "T_SE5", .T., .T. )
      ConOut(cQuery)

      aTransfR := {}
      aTransfP := {}
      While !T_SE5->(Eof())
         If T_SE5->E5_RECPAG == "P"
            //iF T_SE5->E5_CNABGER == "2" .OR. empty(T_SE5->E5_CNABGER)
               aadd(aTransfP,{T_SE5->E5_DOCUMEN})
               /*Dbgoto(T_SE5->R_E_C_N_O_)
               RecLock("SE5", .F.)
                  SE5->E5_CNABGER := "S"
               MsUnlock()*/
            //ENDIF
         else 
            //iF T_SE5->E5_CNABGER == "2" .OR. empty(T_SE5->E5_CNABGER)
            aadd(aTransfR,{T_SE5->E5_FILIAL,T_SE5->E5_BANCO,T_SE5->E5_AGENCIA,T_SE5->E5_CONTA,;
            Posicione("SA6",1,T_SE5->E5_BANCO + T_SE5->E5_AGENCIA+ T_SE5->E5_CONTA,"A6_DVCTA" ),;
            T_SE5->E5_DTDISPO,ALLtrim(STR(T_SE5->E5_VALOR)),T_SE5->E5_PROCTRA,T_SE5->E5_BENEF,T_SE5->E5_DOCUMEN})
            //retornar informações 
            /*Dbgoto(T_SE5->R_E_C_N_O_)
            RecLock("SE5", .F.)
               SE5->E5_CNABGER := "S"
            MsUnlock()*/
            //Endif
         Endif


         T_SE5->(dbskip())
      EndDo 

      If Empty(aTransfP) .and. Empty(aTransfR)
         Conout(" Rotina nao encontrou nenhum dado com os parametros informados do banco "+cDesc)
         Loop 
      Else
         If !( MsgYesNo("Confirma geracao do  arquivos do banco " + cDesc + "? " ) )
            Loop
         Endif
      EndIf

      T_SE5->(DBCLOSEAREA())
      

      GeraCNAB(aTransfP,aTransfR)
   Next nI
   
   //RESET ENVIRONMENT
Return

// Funcao que gera TXT

Static FuncTion GeraCNAB(aTransfP,aTransfR)
   nArq := FCreate(cNomArq)
   
   DbSelectARea("SA6")
   DbSetOrder(1)
   If dbSeek(xFilial("SA6")+cBanco+cAgencia+cCtaCor)
      cNomeBco := SUBS( SA6->A6_NOME,1,30) 
   Else
      Msgstop("Banco "+cBanco+" nÃ£o encontrado.")
      Return
   EndIf


   If cBanco == "341" //itau
      Processa( {|| GeraArqItau(aTransfP,aTransfR) } , "Gerando o Arquivo .." , "Aguarde....." )
   Elseif cBanco == "104" //caixa
      Processa( {|| GeraArqCaixa(aTransfP,aTransfR) } , "Gerando o Arquivo .." , "Aguarde....." )
   Elseif cBanco == "001" //bb
      Processa( {|| GeraArqBB(aTransfP,aTransfR) } , "Gerando o Arquivo .." , "Aguarde....." )
   Elseif cBanco == "033" //santander
      Processa( {|| GeraArqSant(aTransfP,aTransfR) } , "Gerando o Arquivo .." , "Aguarde....." )
   Endif

  
      

Return

Static Function GeraArqItau(aTransfP,aTransfR)
  Local nI := 1
  Local nJ := 1
  Local nValorTot := 0
  Local cSeqLot := SUPERGETMV ("MV_"+cBanco+"SEQ",.T.,"0001") 
  

  cDataGrv := STRZERO(DAY(DATE()),2)+STRZERO(MONTH(DATE()),2)+STR(YEAR(DATE()),4)        // DATA DE GRAVACAO
  //cDataCrd := STRZERO(DAY(mv_par01),2)+STRZERO(MONTH(mv_par01),2)+STR(YEAR(mv_par01),4)     // DATA DO CREDITO
  cDtTime  := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2) //HORA DA GRAÇAVAO
   
  /*cParHdr  := "'MV_"+cBanco+"SEQ'"
  cSeqHdrDt:= Substr(GETMV(&cParHdr),1,8)
  cSeqHdrSq:= Substr(GETMV(&cParHdr),9,6) 
  
  If cSeqHdrDt <> cDataGrv 
     cSeqHdr  := "000001"
     cHdrDtSq := cDataGrv+cSeqHdr 
  Else
     cSeqHdr  := StrZero(Val(cSeqHdrSq)+1,6)
     cHdrDtSq := cDataGrv+cSeqHdr
  EndIf */
  
  /*//dDatFol   := mv_par02 
  nSeqLote  := 0 
  nQtdLotes := 2
  nSequen   := 1
  nTotal    := 0   
         
  // GRAVAR NOVA SEQUENCIA NO PARAMETRO
  PutMV(&cParHdr,cHdrDtSq)
  
  ProcRegua( nTot )*/


          
  // Header do Arquivo - Registro Tipo 0
  //cReg := SM0->M0_NOME+cNomeBco+SPACE(10)+"1"+SUBSTR(DTOS(DDATABASE),7,2)+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+STRTRAN(TIME(),":","")+"000000000"+"00000"+SPACE(69)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
  //cReg := cReg+SPACE(10)+"1"+cDataGrv+cDtTime+cSeqHdr+"020"+"00000"+SPACE(69)+CHR(13)+CHR(10)   
  //nSequen := nSequen + 1  header

  //0H

  cReg := cBanco+"0000"+"0"+SPACE(6)+"0812"
  iF cFil = "0101"
   cReg +="14096190000105"
  ELSEIF cFil = "0601"
   cReg += "20919790000110"
   Endif
   cReg += SPACE(20)+"0"+SUBSTR(cAgencia,1,4)+space(1)+STRZERO(val(cCtaCor),12)+space(1)+cDgtoVer+SUBSTR(cNomeEmp,1,30)+cNomeBco+SPACE(10)+"1"
   cReg += SUBSTR(DTOS(DDATABASE),7,2)+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+STRTRAN(TIME(),":","")+"000000000"+"00000"+space(69) + CHR(13)+CHR(10) 
  FWrite(nArq , cReg)  

   //Header do lote
   //1H
  cReg := cBanco+cSeqLot+"1"+"C"+"2043"+"040"+SPACE(1)+"2"
  iF cFil = "01"
   cReg +="14096190000105"
  ELSEIF cFil = "06"
   cReg += "20919790000110"
   Endif
   cReg += SPACE(20)+"0"+SUBSTR(cAgencia,1,4)+SPACE(1)+STRZERO(val(cCtaCor),12)+space(1)+cDgtoVer+SUBSTR(cNomeEmp,1,30)+SPACE(40)+SUBSTR(cEndEmp,1,30)+"00000"+SPACE(15)+SUBSTR(cMunEmp,1,20)+cCEPEmp+cEstEmp+SPACE(8)+space(10)+CHR(13)+CHR(10)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
  
   FWrite(nArq , cReg)

   //
  // Detalhe do Arquivo
  //cReg := cBanco+"0001"+"1"+"C"+"30"+"01"+"020"+SPACE(1)+"2"+SUBST(SM0->M0_CGC,1,14)+cCodConv+SPACE(15)+"0"+cAgencia+"0000"+cCtaCor+SPACE(1)+cRazSoc
  //cReg := cReg  + SPACE(40)+cEndEmp+SPACE(5)+SPACE(15)+cMunEmp+cCEPEmp+cEstEmp+"VA"+SPACE(6)+SPACE(10)+CHR(13)+CHR(10)   
   While nI <= len(aTransfR)
       //1D                                                                                                                                                                                                                                               
      cReg := cBanco+cSeqLot+"3"+STRZERO(nJ,5)+"A"+"000"+"000"+aTransfR[nI][2]+RIGHT("00000"+ALLTRIM(aTransfR[nI][3]),5)+SPACE(1)+RIGHT("00000000000" + SUBSTR(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")  ),1,LEN(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")))),12)+SPACE(1)+aTransfR[nI][5]+SUBSTR(aTransfR[nI][9],1,30)
      cReg += STRZERO(val(aTransfr[nI][10]),10)+SPACE(10)+SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+ "REA"+"000000000000000"+STRTRAN(STRZERO(val(aTransfr[nI][7]),16,2),".","")+SPACE(20)+"00000000"+"00000000000000"+SPACE(21)+"000000"+STRZERO(VAL(SUBS(cCNPJEmp,1,14)),14)+"  "+"     "+SPACE(5)+"0"+space(10)+CHR(13)+CHR(10)
   
      FWrite(nArq , cReg)
      //1D2
      nJ++
      cReg := cBanco+cSeqLot+"3"+STRZERO(nJ,5)+"B"+SPACE(3)+"2"+cCnpjEmp+SUBSTR(cEndEmp,1,30)+"00000"+SPACE(15)+SUBSTR(cBairroEnt,1,15)+SUBSTR(cCidEnt,1,20)
      cReg += SUBSTR(cCepEnt,1,8)+SUBSTR(cEstEnt,1,8)+"00000000"+STRZERO(val(aTransfr[nI][7]),13) +"000000000000000"+"000000000000000"+"000000000000000"+"000000000000000" +"000000000000000"+"0000" +SPACE(13) +CHR(13)+CHR(10)  
      FWrite(nArq , cReg)
      nValorTot := nValorTot + val(aTransfr[nI][7])
      nI++  
      nJ++
   End
  //nSequen := nSequen + 1   
    
  // 1T
  cReg := cBanco+cSeqLot+"5"+SPACE(9)+STRZERO(nI+2,6)+STRZERO(nValorTot,16)+"000000000000000000"+SPACE(171)+SPACE(12)  +CHR(13)+CHR(10)
  FWrite(nArq , cReg)

  // RODAPE 0T
  cReg := cBanco+"9999"+"9"+SPACE(9)+"00" + "00" + Alltrim(STR(nI)) + SPACE(218)   +CHR(13)+CHR(10)                                                                                                                                                                                                                                                  
   FWrite(nArq , cReg)



  // Fecha o Arquivo
  FClose( nArq )

  MessageBox(" Arquivo de envio ao " + cNomeBco + ", Criado ...","INFO",0)
  
Return


Static Function GeraArqCaixa(aTransfP,aTransfR)

Local nI := 1
Local nJ := 1
Local nValorTot := 0
Local cSeqLot := SUPERGETMV ("MV_"+cBanco+"SEQ",.T.,"0001") 


   
  

  cDataGrv := STRZERO(DAY(DATE()),2)+STRZERO(MONTH(DATE()),2)+STR(YEAR(DATE()),4)        // DATA DE GRAVACAO
  //cDataCrd := STRZERO(DAY(mv_par01),2)+STRZERO(MONTH(mv_par01),2)+STR(YEAR(mv_par01),4)     // DATA DO CREDITO
  cDtTime  := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2) //HORA DA GRAÇAVAO

   //0H  -- HEADER DO ARQUIVO
   cReg := cBanco+"0000"+"0"+SPACE(9)+"2"
  iF cFil = "0101"
   cReg +="14096190000105"
  ELSEIF cFil = "0601"
   cReg += "20919790000110"
   Endif
   cReg += "384769"+"02"+"P"+SPACE(1)+SPACE(3)+"0000"+SPACE(3)+"0"+SUBSTR(cAgencia,1,4)+"1"+"000300002033"+cDgtoVer+SPACE(1)+SUBSTR(cRazSoc,1,30)+"CAIXA"+space(35)
   cReg += "1"+cDataGrv+cDtTime+"000000"+"080"+"01600"+SPACE(19)+SPACE(20)+SPACE(11)+SPACE(4)+ "000" + SPACE(2) + SPACE(10)  +CHR(13)+CHR(10)      

   FWrite(nArq , cReg) 
   //1H -- header do lote
   cReg :="104"+cSeqLot+"1"+"C"+"98"+"41"+"041"+SPACE(1)+"2"
   iF cFil = "0101"
      cReg +="14096190000105"
   ELSEIF cFil = "0601"
      cReg += "20919790000110"
   Endif
   cReg += "384769" + "01" + "0001" + "02" + SPACE(6) + "0"+SUBSTR(cAgencia,1,4)+ "1" +"000300002033"+cDgtoVer+SPACE(1) + SUBSTR(cRazSoc,1,30) + SPACE(40)
   cReg += SUBSTR(cEndEmp,1,30) + SPACE(5)+ SPACE(15) + SUBSTR(cMunEmp,1,20) +  "00000" + SPACE(3) + cEstEmp + SPACE(8) + SPACE(10) +CHR(13)+CHR(10)  

   FWrite(nArq , cReg) 


   While nI <= len(aTransfR)
   //Detalhe A    
      cReg :="104"+cSeqLot +"3" +STRZERO(nJ,5)+"A"+"000"+"018"+aTransfR[nI][2]+ RIGHT("00000"+ALLTRIM(aTransfR[nI][3]),5)+SPACE(1)+RIGHT("000000000000" + SUBSTR(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")  ),1,LEN(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")))),12) + aTransfR[nI][5]+SPACE(1) + SUBSTR(aTransfR[nI][9],1,30)                                                                                                                                                                                                                                                                                                                                                                                          
      cReg += STRZERO(nJ,6) + SPACE(13) + "1" + SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+"BRL"+"000000000000000"+STRZERO((VAL(aTransfR[nI][7]) * 100),15)+"000000000" + SPACE(3)+ "01"  + "N" + "1"  + SUBSTR(aTransfR[nI][6],7,2)                                                                                                                                                          
      cReg += "00" + "00000000" + "000000000000000" + SPACE(40) + "00"  + SPACE(10) +"0"+ SPACE(10)+ CHR(13)+CHR(10)
      FWrite(nArq , cReg)
      nJ++   

   //DETALHE B
      cReg :="104"+cSeqLot +"3" + STRZERO(nJ,5)+"B"+SPACE(3)+ "2"+ cCnpjEmp+SUBSTR(cEndEmp,1,30)+SPACE(5)+SPACE(15)+SUBSTR(cBairroEnt,1,15)+SUBSTR(cCidEnt,1,20)                                                                                                                                                                                                                                                      
      cReg += SUBSTR(cCepEnt,1,8)+SUBSTR(cEstEnt,1,8)+SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+"000000000000000"+"000000000000000"+"000000000000000"+"000000000000000"+"000000000000000"
      cReg += SPACE(15) +SPACE(15)+CHR(13)+CHR(10) 
      FWrite(nArq , cReg)
      nValorTot := nValorTot + val(aTransfr[nI][7])
      nI++  
      nJ++
   End


   //1T
   cReg := "104" + "0001" + "5" + SPACE(9) +  STRZERO(nJ+2,6) +STRZERO(nValorTot*100,18) + "000000000000000000" + "000000" + SPACE(165) + SPACE(10)  +CHR(13)+CHR(10)
   FWrite(nArq , cReg)    

   //OT
   cReg := "104"+"9999"+"9"+SPACE(09)  +"000001" +STRZERO(nI,6) + "000000"+SPACE(205) + CHR(13)+CHR(10)                                                                                                                                                                                                                                                          
   FWrite(nArq , cReg) 
   // Fecha o Arquivo
   FClose( nArq )

  MessageBox(" Arquivo de envio ao " + cNomeBco + ", Criado ...","INFO",0)
  

  FWrite(nArq , cReg) 
Return


Static Function GeraArqBB(aTransfP,aTransfR)

Local nI := 1
Local nJ := 1
Local nValorTot := 0
Local cSeqLot := SUPERGETMV ("MV_"+cBanco+"SEQ",.T.,"0001") 



  cDataGrv := STRZERO(DAY(DATE()),2)+STRZERO(MONTH(DATE()),2)+STR(YEAR(DATE()),4)        // DATA DE GRAVACAO
  //cDataCrd := STRZERO(DAY(mv_par01),2)+STRZERO(MONTH(mv_par01),2)+STR(YEAR(mv_par01),4)     // DATA DO CREDITO
  cDtTime  := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2) //HORA DA GRAÇAVAO

   //0H  -- HEADER DO ARQUIVO
   cReg := cBanco+"0000"+"0"+SPACE(9)+"2"
  iF cFil = "0101"
   cReg +="14096190000105"
  ELSEIF cFil = "0601"
   cReg += "20919790000110"
   Endif
   cReg += "000330698"+"0126"+SPACE(5)+SPACE(2)+"0"+SUBSTR(cAgencia,1,4)+"0"+STRZERO(VAL(cCtaCor),12)+ cDgtoVer + "0" + SUBSTR(cRazSoc,1,30) + cNomeBco+ SPACE(10) + "1"                                                                                                                                                                                                                                                      
   cReg += SUBSTR(DTOS(DDATABASE),7,2)+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4) + STRTRAN(TIME(),":","") + "000000" + "081" + "00000" + SPACE(19) + SPACE(20) + SPACE(12)
   cReg += SPACE(3) + "000" + "00" + "0000000000" +CHR(13)+CHR(10)                                                                                                                                                                                                                                                                                                                                                                                                                                       

   FWrite(nArq , cReg) 
   //1H -- header do lote
   cReg :="001"+cSeqLot+"1"+"C"+"98"+"43"+"040"+SPACE(1)+"2"
   iF cFil = "0101"
      cReg +="14096190000105"
   ELSEIF cFil = "0601"
      cReg += "20919790000110"
   Endif
   cReg += "000330698" + "0126" + SPACE(5) + SPACE(2)+"0"+SUBSTR(cAgencia,1,4)+ "0" +STRZERO(VAL(cCtaCor),12)+cDgtoVer+"0"+ SUBSTR(cRazSoc,1,30) + SPACE(40)
   cReg += SUBSTR(cEndEmp,1,30) + SPACE(5)+ SPACE(15) + SUBSTR(cMunEmp,1,20) +  "00000" + SPACE(3) + cEstEmp + SPACE(8) + "0000000000" +CHR(13)+CHR(10)  

   FWrite(nArq , cReg) 


   While nI <= len(aTransfR)
   //Detalhe A    
      cReg :="001"+cSeqLot +"3" +STRZERO(nJ,5)+"A"+"000"+"018"+aTransfR[nI][2]+ RIGHT("00000"+ALLTRIM(aTransfR[nI][3]),5)+SPACE(1)+RIGHT("000000000000" + SUBSTR(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")  ),1,LEN(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")))),12) + aTransfR[nI][5] +sPACE(1) +  SUBSTR(aTransfR[nI][9],1,30)                                                                                                                                                                                                                                                                                                                                                                                          
      cReg += STRZERO(nJ,15) + SPACE(4) + "1" + SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+"BRL"+"000000000000000"+STRZERO((VAL(aTransfR[nI][7]) * 100),15)+SPACE(20)+"000000000" +"000000000000000"+ SPACE(25) 
      iF cFil = "0101"
         cReg +="14096190000105"
      ELSEIF cFil = "0601"
         cReg += "20919790000110"
      Endif                                                                                                                                                      
      cReg += "07" + "00005" + SPACE(2) + space(3) +"0"+ "0000000000" + CHR(13)+CHR(10)
      FWrite(nArq , cReg)
      nJ++   

   //DETALHE B
      cReg :="001"+cSeqLot +"3" + STRZERO(nJ,5)+"B"+SPACE(3)+ "2"+ cCnpjEmp+SUBSTR(cEndEmp,1,30)+"00000"+SPACE(15)+SUBSTR(cBairroEnt,1,15)+SUBSTR(cCidEnt,1,20)                                                                                                                                                                                                                                                      
      cReg += SUBSTR(cCepEnt,1,8)+SUBSTR(cEstEnt,1,2)+SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+STRZERO((VAL(aTransfR[nI][7]) * 100),15)+"000000000000000"+"000000000000000"+"000000000000000"+"000000000000000"
      cReg += SPACE(15) +"0"+SPACE(06)+SPACE(08)+CHR(13)+CHR(10) 
      FWrite(nArq , cReg)
      nValorTot := nValorTot + val(aTransfr[nI][7])
      nI++  
      nJ++
   End


   //1T
   cReg := "001" + "0001" + "5" + SPACE(9) +  STRZERO(nJ+2,6) +STRZERO(nValorTot*100,18) + "000000000000000000" + "000000" + SPACE(165) + "0000000000" +CHR(13)+CHR(10)
   FWrite(nArq , cReg)    

   //OT
   cReg := "001"+"9999"+"9"+SPACE(09)  +"000001" +STRZERO(nI,6) + "000000"+SPACE(205) + CHR(13)+CHR(10)                                                                                                                                                                                                                                                          
   FWrite(nArq , cReg) 
   // Fecha o Arquivo
   FClose( nArq )

  MessageBox(" Arquivo de envio ao " + cNomeBco + ", Criado ...","INFO",0)
  

  FWrite(nArq , cReg) 
Return


Static Function GeraArqSant(aTransfP,aTransfR)

Local nI := 1
Local nJ := 1
Local nValorTot := 0
Local cSeqLot := SUPERGETMV ("MV_"+cBanco+"SEQ",.T.,"0001") 



  cDataGrv := STRZERO(DAY(DATE()),2)+STRZERO(MONTH(DATE()),2)+STR(YEAR(DATE()),4)        // DATA DE GRAVACAO
  //cDataCrd := STRZERO(DAY(mv_par01),2)+STRZERO(MONTH(mv_par01),2)+STR(YEAR(mv_par01),4)     // DATA DO CREDITO
  cDtTime  := SUBSTR(TIME(), 1, 2)+SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2) //HORA DA GRAÇAVAO

   //0H  -- HEADER DO ARQUIVO
   cReg := cBanco+"0000"+"0"+SPACE(9)+"2"
  iF cFil = "0101"
   cReg +="14096190000105"
  ELSEIF cFil = "0601"
   cReg += "20919790000110"
   Endif
   cReg += "00330079004902041803"+"0"+SUBSTR(cAgencia,1,4)+space(1)+STRZERO(VAL(cCtaCor),12)+ cDgtoVer + SPACE(1) + SUBSTR(cRazSoc,1,30) + SUBSTR(cNomeBco,1,30)+ SPACE(10) + "1"                                                                                                                                                                                                                                                      
   cReg += SUBSTR(DTOS(DDATABASE),7,2)+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4) + STRTRAN(TIME(),":","") + "000000" + "081" + "00000" + SPACE(20) + SPACE(20) + SPACE(11)
   cReg += SPACE(3) + space(3) + SPACE(2) + SPACE(10) +CHR(13)+CHR(10)                                                                                                                                                                                                                                                                                                                                                                                                                                       

   FWrite(nArq , cReg) 
   //1H -- header do lote
   cReg :="033"+cSeqLot+"1"+"C"+"98"+"43"+"031"+SPACE(1)+"2"
   iF cFil = "0101"
      cReg +="14096190000105"
   ELSEIF cFil = "0601"
      cReg += "20919790000110"
   Endif
   cReg += "00330079004902041803"+ "0"+SUBSTR(cAgencia,1,4)+space(1)+STRZERO(VAL(cCtaCor),12)+cDgtoVer+space(1)+ SUBSTR(cRazSoc,1,30) + SPACE(40)
   cReg += SUBSTR(cEndEmp,1,30) + SPACE(5)+ SPACE(15) + SUBSTR(cMunEmp,1,20) +  "00000" + SPACE(3) + cEstEmp + SPACE(8) + "0000000000" +CHR(13)+CHR(10)  

   FWrite(nArq , cReg) 


   While nI <= len(aTransfR)
   //Detalhe A    
      cReg :="033"+cSeqLot +"3" +STRZERO(nJ,5)+"A"+"0"+"00"+SPACE(3)+  aTransfR[nI][2]+ RIGHT("00000"+ALLTRIM(aTransfR[nI][3]),5)+SPACE(1)+RIGHT("000000000000" + SUBSTR(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")  ),1,LEN(ALLTRIM(STRTRAN(aTransfR[nI][4],"-","")))),12) +sPACE(1) + aTransfR[nI][5] +  SUBSTR(aTransfR[nI][9],1,30)                                                                                                                                                                                                                                                                                                                                                                                          
      cReg += STRZERO(nJ,16) + SPACE(4)  + SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+"BRL"+"000000000000000"+STRZERO((VAL(aTransfR[nI][7]) * 100),15)+SPACE(20)+"00000000" +"000000000000000"+ SPACE(40) 
      /*iF cFil = "0101"
         cReg +="14096190000105"
      ELSEIF cFil = "0601"
         cReg += "20919790000110"
      Endif   */                                                                                                                                                   
      cReg += "07" + "00005" + SPACE(2) + space(3) +"0"+ "0000000000" + CHR(13)+CHR(10)
      FWrite(nArq , cReg)
      nJ++   

   //DETALHE B
      cReg :="033"+cSeqLot +"3" + STRZERO(nJ,5)+"B"+SPACE(3)+ "2"
      iF cFil = "0101"
         cReg +="14096190000105"
      ELSEIF cFil = "0601"
         cReg += "20919790000110"
      Endif   */
      cReg += SUBSTR(cEndEmp,1,30)+SPACE(5)+SPACE(15)+SUBSTR(cBairroEnt,1,15)+SUBSTR(cCidEnt,1,20)                                                                                                                                                                                                                                                      
      cReg += SUBSTR(cCepEnt,1,8)+SUBSTR(cEstEnt,1,2)+SUBSTR(aTransfr[nI][6],7,2)+SUBSTR(aTransfr[nI][6],5,2)+SUBSTR(aTransfr[nI][6],1,4)+STRZERO((VAL(aTransfR[nI][7]) * 100),13)+"00000000000000"+"00000000000000"+"00000000000000"+"00000000000000"+"000000"
      cReg += "0000" +SPACE(11)+"0000"+"0"+SPACE(1)+SPACE(1)+SPACE(8)+CHR(13)+CHR(10) 
      FWrite(nArq , cReg)
      nValorTot := nValorTot + val(aTransfr[nI][7])
      nI++  
      nJ++
   End


   //1T
   cReg := "033" + "0001" + "5" + SPACE(9) +  STRZERO(nJ+2,6) +STRZERO(nValorTot*100,18) + "000000000000000000" + "000000" + SPACE(165) + "0000000000" +CHR(13)+CHR(10)
   FWrite(nArq , cReg)    

   //OT
   cReg := "033"+"9999"+"9"+SPACE(09)  +"000001" +STRZERO(nI,6) + "000000"+SPACE(205) + CHR(13)+CHR(10)                                                                                                                                                                                                                                                          
   FWrite(nArq , cReg) 
   // Fecha o Arquivo
   FClose( nArq )

  MessageBox(" Arquivo de envio ao " + cNomeBco + ", Criado ...","INFO",0)
  

  FWrite(nArq , cReg) 
Return
