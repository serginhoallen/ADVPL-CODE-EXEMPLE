#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SD1100E  º Autor ³ Eleandro Casagrandeº Data ³  Maio/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada exclusao nota fiscal (itens)              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Divibom                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function SD1100E()

Local _aAmb     := U_SalvaAmb()
Local _aArea    := GetArea()
Local _Calcula  := ALLTRIM(FBUSCACPO("SF4",1,xFilial("SF4") + sd1 -> d1_tes , "F4_CALCLIT"))
Local _lCondic  := iif(_Calcula == "S" , .t. , .f. )
Local _nQtLitr  := sd1->d1_quant * FBUSCACPO("SB1",1,xFilial("SB1")+sd1->d1_cod,"B1_DCONV") // sd1 -> d1_qtsegum //Troca_Segunda_Unidade  //20230606 - Troca_Segunda_Unidade
Local _nQtCaix  := sd1 -> d1_quant
Local _nValor   := sd1 -> d1_total
Local _cNumnf   := sd1->d1_doc
Local _cSernf   := sd1->d1_serie
Local _cFornf   := sd1->d1_fornece
Local _cLojnf   := sd1->d1_loja
Local xConserv  := sd1->d1_codbem
Local _cAno     := strzero(  year(sd1 -> d1_dtdigit) , 4)
Local _cMes     := strzero( month(sd1 -> d1_dtdigit) , 2)
Local _cCodGru  := sd1 -> d1_grupo
Local _cVended  := ""
Local _cCodSub  := FBUSCACPO("SB1",1,xFilial("SB1") + sd1 -> d1_cod , "B1_SUBGPO")
Local _cProdut  := sd1 -> d1_cod
Local _cVended := FBUSCACPO("SF2",1,xFilial("SF2") + sd1 -> d1_nfori + sd1 -> d1_seriori , "F2_VEND1" )

//Devolucao de venda
if sd1 -> d1_tipo == "D"     

	//Rotina de estorno de acumulado de vendas e metas
	if _lCondic
	  	dbselectarea("SZY")
		dbsetorder(1)
	  	if dbseek(xFilial("SZY") + sd1 -> d1_fornece + sd1 -> d1_loja + _cAno + _cMes + _cCodGru + _cCodSub )
	   	// retorna acumula totais de venda
			reclock("SZY", .f. )
	  		szy -> zy_litros := szy -> zy_litros + _nQtLitr
   		szy -> zy_valor  := szy -> zy_valor  + _nValor
	   	msunlock()
			// caso tenha ficado zerado o registro deleta
	  		if szy -> zy_litros == 0
				dbselectarea("SZY")
	  			reclock("SZY", .f. )
	   		dbdelete()
		   	msunlock()
			endif
			U_FB115FAT(sd1 -> d1_fornece, sd1 -> d1_loja)
		endif
	endif
	
	//Rotina que estorna metas atingidas vendedor + mesano + grupo
	DbSelectArea("SZN")
	DbSetOrder(1)
	If DbSeek(xFilial("SZN") + _cMes + _cAno + _cVended + _cCodGru ) .and. _lCondic
	   reclock("SZN", .f. )
	   szn -> zn_ating := szn -> zn_ating + _nQtLitr
	   msunlock("SZN")
	EndIf
	   
	//Rotina que estorna metas atingidas vendedor + anomes + produto
	DbSelectArea("SZM")
	DbSetOrder(1)
	If DbSeek(xFilial("SZM")+_cVended+_cAno+_cMes+_cProdut) .and. _lCondic
	   reclock("SZM",.F.)
	   szm->zm_aticxs := szm->zm_aticxs + _nQtCaix       
	   msunlock("SZM")
	EndIf
	
	//RETIRA DO CONTROLE DE DOCUMENTOS
	//GRAVACAO PARA O CONTROLE DE DOCUMENTOS
	If ALLTRIM(SD1->D1_DESCRI) == "CONSERVADORA"
		
		DbSelectArea("ZZ0")
		DbSetOrder(1)
		If DbSeek(xFilial("ZZ0")+_cNumnf+_cSernf+_cFornf+_cLojnf+xConserv)
		   RecLock("ZZ0",.F.)
		   DbDelete()
		   MsUnlock("ZZ0")
		EndIf
		
		//RETORNA AO CLIENTE ANTERIOR A CONSERVADORA (NOTA ESTA SENDO EXCLUIDA)
		DbSelectArea("ST9")
		DbSetOrder(1)
		If DbSeek(xFilial("ST9")+xConserv)
		   RecLock("ST9")
		   ST9->T9_CLIENTE := _cFornf
		   ST9->T9_LOJACLI := _cLojnf
		   ST9->T9_NOMCLI  := fBuscaCpo("SA1",1,xFilial("SA1")+_cFornf+_cLojnf,"A1_NOME")
			ST9->T9_NFRETIR := _cNumnf
			ST9->T9_STSKIBN := "02" //EM CLIENTE
			ST9->T9_DSTATUS := "ALOC" 			
			ST9->T9_DESCSTA := TABELA("Z3",ST9->T9_STSKIBN)
		   MsUnlock("ST9")
		EndIf
		
	EndIf
	
endif

U_SalvaAmb(_aAmb)
	
RestArea(_aArea)

return      
