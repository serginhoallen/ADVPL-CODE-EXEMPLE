`#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_MCONS  º Autor ³ Jose Vergani       º Data ³  10/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de movimentacao de conservadoras                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DV_MCONS()

  
cPerg   :=Padr("DVMCON",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros        ³
//³ mv_par01      // Cliente  de                ³
//³ mv_par02      // Cliente ate                ³
//³ mv_par03      // Cod. Mov  de               ³
//³ mv_par04      // Cod. Mov ate               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Define Variaveis
cString  := "SZK"
titulo   := "Movimentação de Conservadoras"
cDesc1   := ""
cDesc2   := ""
cDesc3   := ""
tamanho  := "P"
aReturn  := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cNomePrg := "DV_MCONS" 
wnrel    := "DV_MCONS"
nomeprog := "DV_MCONS"
cTitulo  := "Movimento de Conservadoras"
nTipo    := 0
_nSalto  := 0

cabec1 := "" 
cabec2 := ""

//Envia controle para a funcao SETPRINT
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
   Return
Endif

//Processamento. RPTSTATUS monta janela com a regua de processamento
RptStatus({|| RptDetail()})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  29/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()

//Inicializa os codigos de caracter Comprimido/Normal da impressora
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1

_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SA1.A1_COD, "
_sQuery += "        SA1.A1_LOJA, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA1.A1_NREDUZ, "
_sQuery += "        SA1.A1_DTCAD, "
_sQuery += "        SA1.A1_END, "
_sQuery += "        SA1.A1_CEP, "
_sQuery += "        SA1.A1_BAIRRO, "
_sQuery += "        SA1.A1_MUN, "
_sQuery += "        SA1.A1_EST, "
_sQuery += "        SA1.A1_CGC, "
_sQuery += "        SA1.A1_INSCR, "
_sQuery += "        SA1.A1_VEND, "
_sQuery += "        SA1.A1_CONTATO, "
_sQuery += "        SA1.A1_TEL, "
_sQuery += "        SA1.A1_EXCLUSI, "
_sQuery += "        SA1.A1_CODCAN, "
_sQuery += "        SA1.A1_LITRAGD, "
_sQuery += "        SA1.A1_LITRAGE, "
_sQuery += "        SA1.A1_LITRAGF, "
_sQuery += "        SA1.A1_LITRAGG, "       
_sQuery += "        SA1.A1_LITRAGH, "
_sQuery += "        SA1.A1_LITRAGI, "
_sQuery += "        SA1.A1_LITRAGJ, "
_sQuery += "        SA1.A1_LITRAGK, "
_sQuery += "        SA1.A1_LITRAGL, "
_sQuery += "        SA1.A1_LITRAGM, " //20180208
_sQuery += "        SA1.A1_LITRAGN, " //20190103
_sQuery += "        SA1.A1_LITRAG3, " //20200116
_sQuery += "        SA1.A1_LITRAG2, " //20210210 - Marchi
_sQuery += "        SA1.A1_LITRAG1, " //20210210 - Marcelo
_sQuery += "        SA1.A1_LITRAG4, " //20230214 - Marcelo
_sQuery += "        SZK.ZK_STATUS, "
_sQuery += "        SZK.ZK_CLIENTE, "
_sQuery += "        SZK.ZK_LOJACLI, "
_sQuery += "        SZK.ZK_NUMERO, "
_sQuery += "        SZK.ZK_DTIMPOR, "
_sQuery += "        SZK.ZK_SUBST, "
_sQuery += "        SZK.ZK_TROCA, "
_sQuery += "        SZK.ZK_CONDREF, "
_sQuery += "        SZK.ZK_MECANIC, "
_sQuery += "        SZK.ZK_ENVIA, "
_sQuery += "        SZK.ZK_RETIRA, "
_sQuery += "        SZK.ZK_CODMARC, "
_sQuery += "        SZK.ZK_INICIO, "
_sQuery += "        SZK.ZK_ESTCONS, "
_sQuery += "        SZK.ZK_ABERTUR, "
_sQuery += "        SZK.ZK_CONQUIS, "
_sQuery += "        SZK.ZK_LOCALIZ, "
_sQuery += "        SZK.ZK_VISIBIL, "
_sQuery += "        SZK.ZK_CONCERT, "
_sQuery += "        SZK.ZK_DIVISAO, "
_sQuery += "        SZK.ZK_MATPROM, "
_sQuery += "        SZK.ZK_EXCLUSI, "
_sQuery += "        SZK.ZK_NUMAFIX, "
_sQuery += "        SZK.ZK_OUTROS1, "
_sQuery += "        SZK.ZK_OUTROS2, "
_sQuery += "        SZK.ZK_OUTROS3, "
_sQuery += "        SZK.ZK_ADICAO, "
_sQuery += "        SZK.ZK_DESMARC, "
_sQuery += "        SZK.ZK_RETIRAD, "
_sQuery += "        SZK.ZK_DESMODE, "
_sQuery += "        SZK.ZK_REDUCAO, "
_sQuery += "        SZK.ZK_ENCERRA, "
_sQuery += "        SZK.ZK_PERDA, "
_sQuery += "        SZK.ZK_PAROU, "
_sQuery += "        SZK.ZK_CONDENA, "
_sQuery += "        SZK.ZK_LITRAGE, "
_sQuery += "        SZK.ZK_INADIMP, "
_sQuery += "        SZK.ZK_MELEQUI, "
_sQuery += "        SZK.ZK_TRANSF, "
_sQuery += "        SZK.ZK_CIENCIA, "
_sQuery += "        SZK.ZK_INATIVA, "
_sQuery += "        SZK.ZK_DTPREVI, "
_sQuery += "        SZK.ZK_CODAFIX, "
_sQuery += "        SZK.ZK_DOCMEMO "
_sQuery += "   FROM "+RetSQLName("SZK")+" SZK, "
_sQuery += "        "+RetSQLName("SA1")+" SA1 "
_sQuery += "  WHERE SZK.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"'"
_sQuery += "    AND SZK.ZK_FILIAL  = '"+xFilial("SZK")+"' "
_sQuery += "    AND SZK.ZK_CLIENTE = SA1.A1_COD "
_sQuery += "    AND SZK.ZK_LOJACLI = SA1.A1_LOJA "
//_sQuery += "    AND SZK.ZK_STATUS  NOT IN ('4') "


//20161108 - apenas Elano pode imprimir quando estiver finalizada ou cancelada
//status em andamento ou aguardando impressão - todos
//1=Aguard. Impressao;2=Em Andamento;3=Finalizada;4=Cancelada
If !UPPER(UsrRetName(__CUSERID))$UPPER(GetMV("DW_USRLOGI")) 
	_sQuery += "    AND SZK.ZK_STATUS  IN ('1','2')" 
Endif


_sQuery += "    AND SZK.ZK_NUMERO  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
_sQuery += "    AND SZK.ZK_CLIENTE BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY SZK.ZK_NUMERO "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTMP,.T.,.F.)
TcSetField(cAliasTMP,"A1_DTCAD","D")
TcSetField(cAliasTMP,"ZK_DTPREVI", "D")
TcSetField(cAliasTMP,"ZK_DTIMPOR","D")
While !(cAliasTMP)->(EOF())
	
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @ li,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
	
   //Impressao do cabecalho do relatorio
   If li >= 58
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   Endif
   
   @ li, 025 PSAY "NUMERO DA MOVIMENTACAO..: "+(cAliasTMP)->zk_numero
   li++
   @ li, 025 PSAY "DATA DA MOVIMENTACAO....: "+dtoc((cAliasTMP)->zk_dtimpor)
   li+=2
   @ li, 000 PSAY "----------------------------- [ DADOS DO CLIENTE ]-----------------------------"
   li++
   @ li, 001 PSAY "CLIENTE..: "+ALLTRIM((cAliasTMP)->a1_cod)+" - "+ALLTRIM((cAliasTMP)->a1_nome)
   li++
   @ li, 001 PSAY "NOME FANTASIA..: "+ALLTRIM((cAliasTMP)->a1_nreduz)
   li++
   @ li, 001 PSAY "ENDERECO.......: "+ALLTRIM((cAliasTMP)->a1_end)
   li++
   @ li, 001 PSAY "BAIRRO.........: "+ALLTRIM((cAliasTMP)->a1_bairro)
   @ li, 039 PSAY "MUNICIPIO.: "+ALLTRIM((cAliasTMP)->a1_mun)
   li++
   @ li, 001 PSAY "CEP............: "+(cAliasTMP)->a1_cep
   @ li, 039 PSAY "ESTADO..: "+(cAliasTMP)->a1_est
   li++
   @ li, 001 PSAY "C N P J........: "+(cAliasTMP)->a1_cgc
   @ li, 039 PSAY "INSCRICAO......: "+(cAliasTMP)->a1_inscr
   li++
   @ li, 001 PSAY "NOME CONTATO ..: "+ALLTRIM((cAliasTMP)->a1_contato)
   @ li, 039 PSAY "TELEFONE: "+(cAliasTMP)->a1_tel
   li++
   @ li, 001 PSAY "ROTA.: "+ALLTRIM((cAliasTMP)->a1_vend)+" - VENDEDOR: "+;
                  ALLTRIM(fBuscaCpo("SA3",1,xfilial("SA3")+(cAliasTMP)->a1_vend,"A3_NOME"))
   li++
   @ li, 001 PSAY "TIPO DE CLIENTE: "+IIf((cAliasTMP)->a1_exclusi=="K", "[ X ] EXCLUSIVO", "[ X ] DIVIDIDO" )
   //@ li, 039 PSAY "POTENCIAL..: "+ALLTRIM((cAliasTMP)->a1_potenci)
   li++
   
  // @ li, 001 PSAY "LITRAGEM 2011: "+cValToChar((cAliasTMP)->A1_LITRAGF)+" LITROS"
  // @ li, 001 PSAY "LITRAGEM 2012: "+cValToChar((cAliasTMP)->A1_LITRAGG)+" LITROS"  
  // @ li, 039 PSAY "LITRAGEM 2013: "+cValToChar((cAliasTMP)->A1_LITRAGH)+" LITROS"
   //@ li, 001 PSAY "LITRAGEM 2013: "+cValToChar((cAliasTMP)->A1_LITRAGH)+" LITROS"  
   //@ li, 039 PSAY "LITRAGEM 2014: "+cValToChar((cAliasTMP)->A1_LITRAGI)+" LITROS"
   //@ li, 001 PSAY "LITRAGEM 2015: "+cValToChar((cAliasTMP)->A1_LITRAGJ)+" LITROS"  
   //@ li, 039 PSAY "LITRAGEM 2016: "+cValToChar((cAliasTMP)->A1_LITRAGK)+" LITROS"
   //li++
  //@ li, 039 PSAY "LITRAGEM 2017: "+cValToChar((cAliasTMP)->A1_LITRAGL)+" LITROS"
  // li++ //20180208
   @ li, 039 PSAY "LITRAGEM 2018: "+cValToChar((cAliasTMP)->A1_LITRAGM)+" LITROS"   
   li++
   li++ //20190103
   @ li, 039 PSAY "LITRAGEM 2019: "+cValToChar((cAliasTMP)->A1_LITRAGN)+" LITROS"   
   li++   
   li++ //20200116
   @ li, 039 PSAY "LITRAGEM 2020: "+cValToChar((cAliasTMP)->A1_LITRAG3)+" LITROS"   
   li++  
   li++ //20210210 - Marchi
   @ li, 039 PSAY "LITRAGEM 2021: "+cValToChar((cAliasTMP)->A1_LITRAG2)+" LITROS"   
   li++   
   li++ 
   @ li, 039 PSAY "LITRAGEM 2022: "+cValToChar((cAliasTMP)->A1_LITRAG1)+" LITROS"   
   li++   
   li++ 
   @ li, 039 PSAY "LITRAGEM 2023: "+cValToChar((cAliasTMP)->A1_LITRAG4)+" LITROS"   
   li++   

   // Ir liberando 2023 conforme chegar na epoca
   //li++ //20200116
   //@ li, 039 PSAY "LITRAGEM 2022: "+cValToChar((cAliasTMP)->A1_LITRAGXXXX)+" LITROS"   
   //li++   

   
   @ li, 001 PSAY "CANAL.....: "+ALLTRIM(TABELA("ZE",(cAliasTMP)->a1_codcan))
   //li++
   
   //IMPRIME QUANTAS CONSERVADORAS O CLIENTE POSSUI
   _lHist := .F.
   _aAreaTmp := GetArea()
   DbSelectArea("ST9")
   DbSetOrder(12)
   DbSeek(xFilial("ST9")+(cAliasTMP)->A1_COD+(cAliasTMP)->A1_LOJA,.T.)
   Do While !Eof() .and. ST9->T9_FILIAL == xFilial("ST9") .And. ;
                         ST9->T9_CLIENTE == (cAliasTMP)->A1_COD .And. ;
                         ST9->T9_LOJACLI == (cAliasTMP)->A1_LOJA
      If !(_lHist)
         li++
         @ li, 001 PSAY "CONSERVADORAS EM PODER DO CLIENTE: "
         _lHist := .T.
      EndIf
      @ li, 036 PSAY ALLTRIM(ST9->T9_CODBEM)+" - "+ALLTRIM(ST9->T9_NOME)
      li++
      DbSelectArea("ST9")
      DbSkip()
   EndDo
   RestArea(_aAreaTmp)
   
   li++
   
   //SUBSTITUICAO DE CONSERVADORA
   If (cAliasTMP)->zk_subst == "S" .And. (cAliasTMP)->zk_troca == "N" .And.;
      (cAliasTMP)->zk_inicio == "N" .And. (cAliasTMP)->zk_adicao == "N" .And.;
      (cAliasTMP)->zk_retirad == "N"

      @ li, 000 PSAY "___________________  SUBSTITUICAO DE CONSERVADORA CLIENTE  ____________________"
      li+=2
      
      //CORSERVADORA CONDENADA
      If (cAliasTMP)->zk_condref == "S"
	      @ li, 001 PSAY "CONSERVADORA CONDENADA PELA REFRIGERACAO.....? [ SIM ]"
	      li++
	      
         @ li, 001 PSAY "NOME DO MECANICO.............................? "+"[ " + alltrim((cAliasTMP)->zk_mecanic) + " ]"
         li++
      EndIf
      
      //OUTROS
      If (cAliasTMP)->zk_outros1 == "S"
         @ li, 001 PSAY "OUTROS MOTIVOS ( ESPECIFICADO NA OBS ) ......? [ SIM ]"
	      li++
      EndIf
      
      //RETIRA CONSERVADORA ANTERIOR
      @ li, 001 PSAY "RETIRA CONSERVADORA ANTERIOR ...................? ["+;
                     IIF((cAliasTMP)->zk_retira == "S", " SIM ", " NAO ")+"]"
	   li+=2
	   
	   //DADOS DA CONSERVADORA A SER RETIRADA
	   If !Empty((cAliasTMP)->zk_codafix)
	      @ li, 015 PSAY "------ [ DADOS CONSERVADORA PARA RETIRAR ] ------ "
	      li++
	      @ li, 001 PSAY "NUMERO DO ATIVO FIXO NO CLIENTE..............: "+"[ " + (cAliasTMP)->zk_codafix+ " ]"
	      li++
         _PrintRet((cAliasTMP)->zk_codafix) //imprime a marca e o modelo do AF do cliente
         li++
	   EndIf
	   
	   @ li, 001 PSAY "CLIENTE CIENTE DA RETIRADA......................: "+"[ "+;
	                  IIf((cAliasTMP)->zk_ciencia=="N", "NAO", "SIM") + " ]"
	   li++
	   @ li, 001 PSAY "DATA PREVISTA PARA RETIRADA.....................: "+"[ "+;
	                  DTOC((cAliasTMP)->zk_dtprevi)+" ]"
	   li++
	   @ li, 001 PSAY "INATIVAR CLIENTE DO ROTEIRO.....................: "+"[ "+;
	                  IIf((cAliasTMP)->zk_inativa=="N", "NAO", "SIM") + " ]"
	   li+=2
	   
      //ENVIA CONSERVADORA PARA TROCA - SUGESTAO
      @ li, 001 PSAY "ENVIA NOVA CONSERVADORA PARA TROCA..............? ["+;
                     IIF((cAliasTMP)->zk_envia=="S"," SIM "," NAO ")+"]"
	   li+=2
	   
	   If (cAliasTMP)->zk_envia == "S"
		   @ li, 015 PSAY "---- [ DADOS CONSERVADORA A ENVIAR - SUGESTAO ] ---- "
		   li++
		   //DADOS DA SUGESTAO
		   @ li, 001 PSAY "NUMERO DO ATIVO FIXO - SUGESTAO..............: ["+SPACE(12)+" ]"
		   li++
	      @ li, 001 PSAY "MARCA DA CONSERVADORA NOVA..: "+"[ "+ALLTRIM((cAliasTMP)->zk_desmarc)+" ]"
	      li++
	      @ li, 001 PSAY "MODELO DA CONSERVADORA NOVA.: "+"[ "+ALLTRIM((cAliasTMP)->zk_desmode)+" ]"
	      li++
	      @ li, 001 PSAY "ESTADO  DA CONSERVADORA......................: "+;
		                  "[ "+IIf((cAliasTMP)->zk_estcons=="N", "NOVA", "USADA") + " ]"
		   li++
		   @ li, 001 PSAY "LOCALIZACAO CONSERVADORA NO PONTO............: "+;
		               "[ "+IIf((cAliasTMP)->zk_localiz=="P", "PORTA", "OUTROS")+ " ]"
		   li++
		   @ li, 001 PSAY "A CONSERVADORA ESTARA VISIVEL NO PONTO.......: "+;
		                  "[ " + IIf(szk->zk_visibil=="S", "SIM", "NAO") + " ]"
			li++
			@ li, 001 PSAY "COLOCAR MATERIAL DE MERCHANDISING............: "+;
		                  "[ "+IIf((cAliasTMP)->zk_matprom=="T", "TRANCA",;
		                       IIf((cAliasTMP)->zk_matprom=="H", "HASTE", "TRANCA E HASTE")) + " ]"
      EndIf
      
	   li+=2
   
   //TROCA DE RAZAO SOCIAL DO CLIENTE
   ElseIf (cAliasTMP)->zk_subst == "N" .And. (cAliasTMP)->zk_troca == "S" .And.;
          (cAliasTMP)->zk_inicio == "N" .And. (cAliasTMP)->zk_adicao == "N" .And.;
          (cAliasTMP)->zk_retirad == "N"
          
   	@ li, 001 PSAY "____________________  TROCA DE RAZAO SOCIAL DO CLIENTE  _______________________"
      li+=2
      
      //RETIRA CONSERVADORA ANTERIOR
      @ li, 001 PSAY "RETIRA CONSERVADORA DA RAZAO SOCIAL ANTERIOR....? ["+;
                     IIF((cAliasTMP)->zk_retira=="S"," SIM "," NAO ")+"]"
	   li+=2
	   
	   //DADOS DA CONSERVADORA A SER RETIRADA
	   If !Empty((cAliasTMP)->zk_codafix)
	      @ li, 015 PSAY "------ [ DADOS CONSERVADORA PARA RETIRAR ] ------ "
	      li++
	      @ li, 015 PSAY "------- [ PROCEDIMENTO INTERNO DIVIBOM ] ------- "
	      li++
	      @ li, 001 PSAY "NUMERO DO ATIVO FIXO DO CLIENTE..............: "+"[ " + (cAliasTMP)->zk_codafix+ " ]"
	      li++
         _Print((cAliasTMP)->zk_codafix) //imprime a marca e o modelo do AF do cliente
         li++
	   EndIf
	   
	   @ li, 001 PSAY "INATIVAR CLIENTE ANTIGO DO ROTEIRO..............: "+"[ "+;
	                  IIf((cAliasTMP)->zk_inativa=="N", "NAO", "SIM") + " ]"
	   li+=2
	   
	   If (cAliasTMP)->zk_envia == "S"
		   @ li, 015 PSAY "---- [ DADOS CONSERVADORA A ENVIAR ] ---- "
		   li++
		   
		   //DADOS DA SUGESTAO
		   @ li, 001 PSAY "NUMERO DO ATIVO FIXO ..............: ["+ ALLTRIM((cAliasTMP)->zk_codafix) +" ]"
		   li++
	      _PrintEnv((cAliasTMP)->zk_codafix)
	      li++
      EndIf
      
      li+=2
      
   //ENVIO DE CONSERVADORA
   ElseIf (cAliasTMP)->zk_subst == "N" .And. (cAliasTMP)->zk_troca == "N" .And.;
          (cAliasTMP)->zk_inicio == "S" .And. (cAliasTMP)->zk_adicao == "N" .And.;
          (cAliasTMP)->zk_retirad == "N"

      @ li, 000 PSAY "__________________________  ENVIO DE CONSERVADORA  ____________________________"
      li+=2
	   
	   //ABERTURA DE PONTO VIRGEM
	   If (cAliasTMP)->zk_abertur == "S"
		   @ li, 001 PSAY "ABERTURA DE PONTO VIRGEM.....................: [ SIM ]"
	   EndIf
	   
	   //CLIENTE EXCLUSIVO DA CONCORRENCIA
	   If (cAliasTMP)->zk_conquis == "S"
		   @ li, 001 PSAY "CONQUISTA CLIENTE EXCLUSIVO CONCORRENCIA.....: [ SIM ]"
	   EndIf
	   
	   //CONQUISTA DE CLIENTE COM DIVISAO
	   If (cAliasTMP)->zk_divisao == "S"
		   @ li, 001 PSAY "CONQUISTA CLIENTE COM DIVISAO................: [ SIM ]"
	   EndIf
	   
	   //EXCLUSIVIDADE
	   If (cAliasTMP)->zk_exclusi == "S"
		   @ li, 001 PSAY "OBTENCAO DE EXCLUSIVIDADE....................: [ SIM ]"
	   EndIf
	   
	   //OUTROS
	   If (cAliasTMP)->zk_outros2 == "S"
		   @ li, 001 PSAY "OUTROS.......................................: [ SIM ]"
	   EndIf
	   
	   li+=2
	   
	   If (cAliasTMP)->zk_envia == "S"
		   @ li, 015 PSAY "---- [ DADOS CONSERVADORA A ENVIAR - SUGESTAO ] ---- "
		   li++
		   //DADOS DA SUGESTAO
		   @ li, 001 PSAY "NUMERO DO ATIVO FIXO - SUGESTAO..............: ["+SPACE(12)+" ]"
		   li++
	      @ li, 001 PSAY "MARCA DA CONSERVADORA NOVA..: "+"[ "+ALLTRIM((cAliasTMP)->zk_desmarc)+" ]"
	      li++
	      @ li, 001 PSAY "MODELO DA CONSERVADORA NOVA.: "+"[ "+ALLTRIM((cAliasTMP)->zk_desmode)+" ]"
	      li++
	      @ li, 001 PSAY "ESTADO  DA CONSERVADORA......................: "+;
		                  "[ "+IIf((cAliasTMP)->zk_estcons=="N", "NOVA", "USADA") + " ]"
		   li++
		   @ li, 001 PSAY "LOCALIZACAO CONSERVADORA NO PONTO............: "+;
		               "[ "+IIf((cAliasTMP)->zk_localiz=="P", "PORTA", "OUTROS")+ " ]"
		   li++
		   @ li, 001 PSAY "A CONSERVADORA ESTARA VISIVEL NO PONTO.......: "+;
		                  "[ " + IIf(szk->zk_visibil=="S", "SIM", "NAO") + " ]"
			li++
			@ li, 001 PSAY "COLOCAR MATERIAL DE MERCHANDISING............: "+;
		                  "[ "+IIf((cAliasTMP)->zk_matprom=="T", "TRANCA",;
		                       IIf((cAliasTMP)->zk_matprom=="H", "HASTE", "TRANCA E HASTE")) + " ]"
      EndIf
      
      li+=2
   
   //ADICAO DE CONSERVADORA
   ElseIf (cAliasTMP)->zk_subst == "N" .And. (cAliasTMP)->zk_troca == "N" .And.;
          (cAliasTMP)->zk_inicio == "N" .And. (cAliasTMP)->zk_adicao == "S" .And.;
          (cAliasTMP)->zk_retirad == "N"
      
      @ li, 000 PSAY "____________________  ADICAO DE CONSERVADORA NO CLIENTE  ______________________"
      li+=2

      If (cAliasTMP)->zk_envia == "S"
		   @ li, 015 PSAY "---- [ DADOS CONSERVADORA A ENVIAR - SUGESTAO ] ---- "
		   li++
		   //DADOS DA SUGESTAO
		   @ li, 001 PSAY "NUMERO DO ATIVO FIXO - SUGESTAO..............: ["+SPACE(12)+" ]"
		   li++
	      @ li, 001 PSAY "MARCA DA CONSERVADORA NOVA..: "+"[ "+ALLTRIM((cAliasTMP)->zk_desmarc)+" ]"
	      li++
	      @ li, 001 PSAY "MODELO DA CONSERVADORA NOVA.: "+"[ "+ALLTRIM((cAliasTMP)->zk_desmode)+" ]"
	      li++
	      @ li, 001 PSAY "ESTADO  DA CONSERVADORA......................: "+;
		                  "[ "+IIf((cAliasTMP)->zk_estcons=="N", "NOVA", "USADA") + " ]"
		   li++
		   @ li, 001 PSAY "LOCALIZACAO CONSERVADORA NO PONTO............: "+;
		               "[ "+IIf((cAliasTMP)->zk_localiz=="P", "PORTA", "OUTROS")+ " ]"
		   li++
		   @ li, 001 PSAY "A CONSERVADORA ESTARA VISIVEL NO PONTO.......: "+;
		                  "[ " + IIf(szk->zk_visibil=="S", "SIM", "NAO") + " ]"
			li++
			@ li, 001 PSAY "COLOCAR MATERIAL DE MERCHANDISING............: "+;
		                  "[ "+IIf((cAliasTMP)->zk_matprom=="T", "TRANCA",;
		                       IIf((cAliasTMP)->zk_matprom=="H", "HASTE", "TRANCA E HASTE")) + " ]"
      EndIf
	   
	   li+=2
   
   //RETIRADA DE CONSERVADORA
   ElseIf (cAliasTMP)->zk_subst == "N" .And. (cAliasTMP)->zk_troca == "N" .And.;
          (cAliasTMP)->zk_inicio == "N" .And. (cAliasTMP)->zk_adicao == "N" .And.;
          (cAliasTMP)->zk_retirad == "S"
      
      @ li, 000 PSAY "_____________________  RETIRADA CONSERVADORA DO CLIENTE  ______________________"
      li+=2
	   
	   //REDUCAO DE QUANTIDADE
	   If (cAliasTMP)->zk_reducao == "S"
		   @ li, 001 PSAY "REDUCAO QUANTIDADE CONSERVADORAS NO CLIENTE..: [ SIM ]"
		   li++
	   EndIf
	   
	   //RETIRADA PARA CONCERTO
	   If (cAliasTMP)->zk_concerto == "S"
		   @ li, 001 PSAY "RETIRADA CONSERVADORA P/CONSERTO E RETORNO...: [ SIM ]"
		   li++
	   EndIf
	   
	   //ENCERRAMENTO DE ATIVIDADES
	   If (cAliasTMP)->zk_encerra == "S"
		   @ li, 001 PSAY "CLIENTE ENCERRANDO ATIVIDADES................: [ SIM ]"
		   li++
	   EndIf
	   
	   //PERDA DE CLIENTE
	   If (cAliasTMP)->zk_perda == "S"
		   @ li, 001 PSAY "PERDA DE CLIENTES PELA CONCORRENCIA..........: [ SIM ]"
		   li++
	   EndIf
	   
	   //PAROU DE TRABALHAR COM SORVETE
	   If (cAliasTMP)->zk_parou == "S"
		   @ li, 001 PSAY "CLIENTE PAROU DE TRABALHAR COM SORVETE.......: [ SIM ]"
		   li++
	   EndIf
	   
	   //CONSERVADORA CONDENADA
	   If (cAliasTMP)->zk_condena == "S"
		   @ li, 001 PSAY "CONSERVADORA CONDENADA PELA REFRIGERACAO.....: [ SIM ]"
		   li++
	   EndIf
	   
	   //NAO ATINGIU LITRAGEM
	   If (cAliasTMP)->zk_litrage == "S"
		   @ li, 001 PSAY "RECOLHIDA POR NAO ATINGIR LITRAGEM...........: [ SIM ]"
		   li++
	   EndIf
	   
	   //INADIMPLENCIA
	   If (cAliasTMP)->zk_inadimp == "S"
		   @ li, 001 PSAY "RECOLHIDA POR INADIMPLENCIA..................: [ SIM ]"
		   li++
	   EndIf
	   
	   //TRANSFERENCIA DO EQUIPAMENTO
	   If (cAliasTMP)->zk_transf == "S"
	      @ li, 001 PSAY "ENVIAR A CONSERVADORA A OUTRO CLIENTE........: [ SIM ]"
	      li++
	   EndIf
	   
	   //MELHORIA DO EQUIPAMENTO
	   If (cAliasTMP)->zk_melequi == "S"
		   @ li, 001 PSAY "MELHORAR EQUIPAMENTO DO CLIENTE..............: [ SIM ]"
		   li++
	   EndIf
      
      li++
      
	   //DADOS DA CONSERVADORA A SER RETIRADA
	   If !Empty((cAliasTMP)->zk_codafix)
	      @ li, 015 PSAY "------ [ DADOS CONSERVADORA PARA RETIRAR ] ------ "
	      li++
	      @ li, 001 PSAY "NUMERO DO ATIVO FIXO NO CLIENTE..............: "+"[ " + (cAliasTMP)->zk_codafix+ " ]"
	      li++
         _PrintRet((cAliasTMP)->zk_codafix) //imprime a marca e o modelo do AF do cliente
         li+=2
	   EndIf
	   
	   @ li, 001 PSAY "CLIENTE CIENTE DA RETIRADA......................: "+"[ "+;
	                  IIf((cAliasTMP)->zk_ciencia=="N", "NAO", "SIM") + " ]"
	   li++
	   @ li, 001 PSAY "DATA PREVISTA PARA RETIRADA.....................: "+"[ "+;
	                  DTOC((cAliasTMP)->zk_dtprevi)+" ]"
	   li++
	   @ li, 001 PSAY "INATIVAR CLIENTE DO ROTEIRO.....................: "+"[ "+;
	                  IIf((cAliasTMP)->zk_inativa == "N", "NAO", "SIM") + " ]"
	   li+=2
   
   EndIf
   
   @ li, 001 PSAY __PrtFatLine()
   li++

   _aObs := {}
   
   @ li, 001 PSAY "OBSERVACOES: "
   li++
   
   //IMPRIME AS OBSERVAÇÕES
   _aObs := U__QuebraTxt(ALLTRIM(MSMM((cAliasTMP)->zk_docmemo,,,,3)),80)
   For _n:=1 To Len(_aObs)
   	@ li, 001 psay UPPER(_aObs[_n])
   	li++
   Next _n
   
   //IMPRIME AS LINHAS DE ASSINATURA
   li++
   @ li, 000 psay "____/____/____    ____________________"
   @ li, 041 psay "____/____/____    ____________________"
   li++
   @ li, 020 psay "Vendedor"
   @ li, 060 psay "Coord.Vendas"
   
   li+=2
   @ li, 000 psay "____/____/____    ____________________"
   li++
   @ li, 020 psay "Expedicao"
   
   li+=2
   @ li, 000 psay "____/____/____    ____________________"
   @ li, 041 psay "____/____/____    ____________________"
   li++
   @ li, 020 psay "Gerencia"
   @ li, 060 psay "Faturamento"
      
   li:= 58
   
   //Atualiza o status das movimentações
   
   //201609287 - Se for apenas reimpressao , nao altera status
 	
   _aArea := GetArea()
   DbSelectArea("SZK")
   DbSetOrder(1)
   If DbSeek(xFilial("SZK")+(cAliasTMP)->ZK_NUMERO)
   	   If SZK->ZK_STATUS == "1" // altera o status apenas se estiver aguardando impressao
			RecLock("SZK",.F.)
			SZK->ZK_STATUS := "2"  //ENCAMINHADO PARA LOGISTICA
			MsUnlock("SZK")
	   Endif
   EndIf
   RestArea(_aArea)
   
   (cAliasTMP)->(DbSkip())

EndDo
(cAliasTMP)->(DbCloseArea())
RestArea(_aAreaQry)

Set Device to Screen

If aReturn[5] == 1
   Set Printer To 
   DbCommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH()

Return

//IMPRIME OS DADOS DA CONSERVADORA A SER RETIRADA
Static Function _PrintRet(_cBem)

   Local _aArea  := GetArea()
   Local cAlias  := GetNextAlias()
   Local _sQuery := ""
   
   _sQuery := ""
   _sQuery := "SELECT T7.T7_NOME, "
	_sQuery += "       T9.T9_CODMOD "
	_sQuery += "FROM "+RetSqlName("ST7")+" T7, "
	_sQuery += "     "+RetSqlName("ST9")+" T9 "
	_sQuery += "WHERE T9.T9_CODBEM  = '"+_cBem+SPACE(16-len(_cBem))+"'"
	_sQuery += "  AND T7.T7_FABRICA = T9.T9_FABRICA "
	_sQuery += "  AND T9.T9_FILIAL   = '"+xfilial("ST9")+"' "
	_sQuery += "  AND T7.T7_FILIAL   = '"+xfilial("ST7")+"' "
	_sQuery += "  AND T9.D_E_L_E_T_  = '' "
	_sQuery += "  AND T7.D_E_L_E_T_  = '' "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cAlias,.F.,.T.)
	Do While !(cAlias)->(EOF())
      
      @ li, 001 PSAY "MARCA DA CONSERVADORA ......: "+"[ "+ALLTRIM((cAlias)->T7_NOME)+" ]"
      li++
      @ li, 001 PSAY "MODELO DA CONSERVADORA .....: "+"[ "+ALLTRIM(TABELA("ZC",(cAlias)->T9_CODMOD))+" ]"
      
   	(cAlias)->(DbSkip())
	End Do
	(cAlias)->(DbCloseArea())
   RestArea(_aArea)
   
Return

//IMPRIME OS DADOS DA CONSERVADORA A SER ENVIADA
//UTILIZADA SOMENTE NO CASO DE TRANSFERENCIA DE RAZAO SOCIAL
Static Function _PrintEnv(_cBem)

   Local _aArea  := GetArea()
   Local cAlias  := GetNextAlias()
   Local _sQuery := ""
   
   _sQuery := ""
   _sQuery := "SELECT T7.T7_NOME, "
	_sQuery += "       T9.T9_CODMOD "
	_sQuery += "FROM "+RetSqlName("ST7")+" T7, "
	_sQuery += "     "+RetSqlName("ST9")+" T9 "
	_sQuery += "WHERE T9.T9_CODBEM  = '"+_cBem+SPACE(16-len(_cBem))+"'"
	_sQuery += "  AND T7.T7_FABRICA = T9.T9_FABRICA "
	_sQuery += "  AND T9.T9_FILIAL   = '"+xfilial("ST9")+"' "
	_sQuery += "  AND T7.T7_FILIAL   = '"+xfilial("ST7")+"' "
	_sQuery += "  AND T9.D_E_L_E_T_  = '' "
	_sQuery += "  AND T7.D_E_L_E_T_  = '' "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cAlias,.F.,.T.)
	Do While !(cAlias)->(EOF())
      
      @ li, 001 PSAY "MARCA DA CONSERVADORA DO CLIENTE......: "+"[ "+ALLTRIM((cAlias)->T7_NOME)+" ]"
      li++
      @ li, 001 PSAY "MODELO DA CONSERVADORA DO CLIENTE.....: "+"[ "+ALLTRIM(TABELA("ZC",(cAlias)->T9_CODMOD))+" ]"
      
   	(cAlias)->(DbSkip())
	End Do
	(cAlias)->(DbCloseArea())
   RestArea(_aArea)
   
Return

//
Static Function _ValidPerg()

	local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}   
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Cliente  De                  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "02", "Cliente Ate                  ?", "",    "",	  "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "03", "Cod. Moviment.  De           ?", "",	 "",	  "mv_ch3", "C", 06, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZK", ""})
	AADD(_aRegs,{cPerg, "04", "Cod. Moviment. Ate           ?", "",	 "",	  "mv_ch4", "C", 06, 0,	 0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZK", ""})
	//AADD(_aRegs,{cPerg, "05", "De Bem                       ?", "",	 "",	  "mv_ch5", "C", 13, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "ST9", ""})
	//AADD(_aRegs,{cPerg, "06", "Ate Bem                      ?", "",	 "",	  "mv_ch6", "C", 13, 0,	 0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "ST9", ""})
	
	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)

Return
