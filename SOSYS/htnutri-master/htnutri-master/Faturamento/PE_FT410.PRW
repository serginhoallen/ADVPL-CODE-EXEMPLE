//{HT} ================================================================================
//{HT} 000008 = USER FUNCTION MT410TOK
//{HT} 000032 = User Function MTA410()
//{HT} 000106 = USER FUNCTION A410CONS()
//{HT} 000127 = User Function M410STTS()
//{HT} ================================================================================
#Include "PROTHEUS.CH"
USER FUNCTION MT410TOK
   //=====================================================//
   //NOMEAR: PE_MT410TOK.PRW
   //NOMEFU: MT410TOK
   //INICIO: 23/09/10
   //APL001: Este ponto de entrada é executado ao clicar no botão 'OK' e pode ser usado para validar a confirmação da operação (incluir, alterar, copiar e excluir).
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001: 27/06/11 - INCLUIDA VALIDACAO DO VALOR DO FRETE INCLUIDO.
   //=====================================================//
   //Local nPosTes  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_TES"})
   u_ponto("MT410TOK")
   //for e:=1 to len(aCols)
   // IF "915"$posicione("SF4",1,xFilial("SF4")+aCols[e][nPosTes],"F4_CF") .AND. m->c5_tipo<>"B"
   //  alert("CFOP x915 não pode ser usada para CLIENTE !")
   //  return .f.
   // endif
   //next
   IF ((M->C5_PBRUTO/1000)*M->C5_FRTINC)>0
      RETURN MSGYESNO("Valor TOTAL do Frete Incluido : "+transform(((M->C5_PBRUTO/1000)*M->C5_FRTINC),"999,999.99"), "Confirma ?")
   ENDIF
RETURN .t.
User Function MTA410()
   //=====================================================//
   //NOMEAR: PE_FT410.PRW
   //NOMEFU: MTA410()
   //INICIO:
   //APL001: VALIDA PEDIDO DE VENDA
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local _lRet   := .T.
   Local _nTot1   := 0 , _nTot2 := 0
   // identifica quais elementos correpondem aos campos desejados.
   Local nPosValor  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_VALOR"})
   Local nPosLid  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_HTLIDO"})
   Local nPosITE  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_ITEM"})
   Local nPosPRO  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_PRODUTO"})
   Local nPosCAR  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_CARREG"})
   Local nPosENT  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_ENTREG"})
   Local nPosQTD  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_QTDVEN"})
   Local nFCICod  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_FCICOD"})
   Local nPosTes  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_TES"})
   Local nPosLib  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_QTDLIB"})
   Local nPosLot  :=Ascan(aHeader,{|x|Alltrim(x[2])=="C6_LOTECTL"})
   Local area410  :=getArea()
   u_ponto("MTA410")
   dbselectarea("SA1")
   DbSetOrder(1)
   DBSeek(xFilial("SA1")+M->c5_cliente+m->C5_LOJACLI)
   IF SA1->A1_est=="EX"
      If sa1->a1_tipo<>"X"
         alert("O cliente é EX mas no CADASTRO não esta como Exportação !")
      endif
      if m->c5_tipocli<>"X"
         alert("O cliente é EX mas no PEDIDO não esta como Exportação !")
      endif
   endif
   if m->c5_tpfrete=="C" .and. m->c5_frtinc<=0
      alert("Frete CIF deve ter valor embutido na NF !")
   endif
   U_C5CLIENTE()  // VERIFICA TITULOS ATRASADOS
   dbselectarea("SC6")
   dbsetorder(1)
   for e:=1 to len(aCols)
      VB1FCI:=posicione("SB1",1,xFilial("SB1")+aCols[e][nPosPRO],"B1_FCI")
      aCols[e][nFCICod]:=VB1FCI
      IF aCols[e][nPosLib]>0
         IF POSICIONE("SF4",1,xFilial("SF4")+aCols[e][nPosTes],"F4_ESTOQUE")=="S"
          //  IF posicione("SB1",1,xFilial("SB1")+aCols[e][nPosPro],"B1_RASTRO")=="L" 
               //	if empty(aCols[e][nPosLot])
	            //   ALERT("INFORME O LOTE DO PRODUTO !")
   	           // return .f.
   	        // else                             
   	          //	VSLDLOTE:=posicione("SB8",5,xFilial("SB8")+aCols[e][nPosPro]+aCols[e][nPosLot],"B8_SALDO")
 	            //	IF VSLDLOTE<aCols[e][nPosLib]
	              //		alert("Lote não tem saldo suficiente ! Disponivel:" +transform(vsldLote,"999,999"))
   	         		//return .f.
      	    //  	endif	
      	    //  endif	
          //  ENDIF
         ENDIF
      endif 
      IF "915"$posicione("SF4",1,xFilial("SF4")+aCols[e][nPosTes],"F4_CF") .AND. m->c5_tipo<>"B"  //NOVA
         alert("CFOP x915 não pode ser usada para CLIENTE !")
         return .f.
      endif
      dbselectarea("SC6")
      if !inclui
         dbseek(SC5->C5_FILIAL+SC5->C5_NUM+aCols[e][nPosITE]+aCols[e][nPosPRO])
         if aCols[e][nPosCAR]<>SC6->C6_CARREG .OR. aCols[e][nPosENT]<>SC6->C6_ENTREG .OR. aCols[e][nPosQTD]<>SC6->C6_QTDVEN
            // se algum dos campos chave da planilha de produção for alterado, marca como não lido
            aCols[e][nPosLID]:=""
         ENDIF
      endif
      if aCols[e][nPosValor]>70000
         Alert("ATENÇÃO ! Existem itens com valores altos; verifique.")
      endif
   next
   RestArea(area410)
Return(_lRet)
USER FUNCTION A410CONS()
   //=====================================================//
   //NOMEAR: PE_A410CONS.PRW
   //NOMEFU: A410CONS()
   //INICIO: 00/00/00
   //APL001: Inclui botoes na enchoice bar do pedido de venda
   //CHM001: Ponto de entrada na montagem da enchoice bar do pedido de venda
   //DEP001: HTA007(); HTA055(); CLWF002()
   //PAR001:
   //ALT001:
   //=====================================================//
   LOCAL X :=  1
   PRIVATE aARRAY := {}
   u_ponto("A410CONS")
   if dDataBase<>Date()
      alert("ATENÇÃO DATABASE DIFERENTE DA DATA ATUAL !!!")
      alert("ATENÇÃO DATABASE DIFERENTE DA DATA ATUAL !!!")
   endif
   AADD(aARRAY,{'BUDGETY',{||U_CLWF002()},"Imprime"})    //  imprime ordem de carregamento
RETURN(aARRAY)
User Function M410STTS()
   //=====================================================//
   //NOMEAR: PE_FT410.PRW
   //NOMEFU: M410STTS
   //INICIO: 22/11/12
   //APL001: Desbloqueia estoque automaticamente
   //CHM001: Após a gravação do pedido de venda.
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local areastts:=GetArea()
  u_ponto("M410STTS")
   //dbselectarea("SC9")
   //dbsetorder(2) // filial+cliente+loja+pedido
   //alert(sc5->c5_filial+sc5->c5_cliente+sc5->c5_lojacli+sc5->c5_num)
   //dbseek(sc5->c5_filial+sc5->c5_cliente+sc5->c5_lojacli+sc5->c5_num)
   //do while !eof() .and. ((sc9->c9_filial+sc9->c9_cliente+sc9->c9_loja+sc9->c9_pedido)==(sc5->c5_filial+sc5->c5_cliente+sc5->c5_lojacli+sc5->c5_num))
     // if sc9->c9_blest=='02'
     //    reclock("SC9",.f.)
     //    sc9->c9_blest:="  "
     //    msunlock()
     // endif
     // dbskip()
  // enddo
  RestArea(areastts)
Return(.t.)
