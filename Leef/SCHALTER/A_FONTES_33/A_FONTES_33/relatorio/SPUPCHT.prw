#include "ap5mail.ch"   
#include "rwmake.ch"  
#include "totvs.ch"
#include "matr110.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPUPCHT   ºAutor  ³Josue Valente       º Data ³ 25/ABR/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa para geracao de Pedido de Compras em HTML         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPUPCHT()

	SetPrvt("CRLF,WNREL,CDESC1,CDESC2,CDESC3,NBASEIPI,CSTRING,_C,_CTKDHENV")
	SetPrvt("LEND,TAMANHO,TITULO,ARETURN,NOMEPROG,NLASTKEY")
	SetPrvt("NBEGIN,ALINHA,ADRIVER,CPERG,ASENHAS,AUSUARIOS")
	SetPrvt("NHDLALCA,NTAMALCA,NLIDOS,CREGISTRO,NREEM,LIMITE")
	SetPrvt("LI,NTOTNOTA,NTOTGER,NTOTDESC,NTOTDESP,NTOTIPI,NDESCPROD")
	SetPrvt("NTOTAL,NUMPED,NORDEM,LTFORNEC,COBS01,COBS02")
	SetPrvt("COBS03,COBS04,LLIBERADOR,CVAR,CDESC,NLINREF")
	SetPrvt("CDESCRI,NLINHA,PNUM01,PNUM02,PNUM03,PNUM04")
	SetPrvt("PNUM05,PNUM06,PNUM07,PNUM08,PNUM09,PNUM10,FAB01,FAB02,FAB03,FAB04,FAB05")
	SetPrvt("FAB06,FAB07,FAB08,FAB09,FAB10,MV_PAR06,BBLOCO,BBLOCO1,BBLOCO2,NK,CMENSAGEM,M_PAG")
	SetPrvt("CALIAS,NREGISTRO,COBS,COBSGL,NX,NTOTGERAL,NTOTUSD,CLIBERADOR,NPOS,AEMLUSU")
	SetPrvt("NPOSICAO,CSENHAA,EXPC1,EXPC2,CMSG,MAILLIST,AUSU,ACODUSU,X")
	SetPrvt("CBCONT,CBTXT,TRANSP,ESTFOR,LOCORI,CHORA,CFAX,NCOUNT")
	SetPrvt("CABEC1,CABEC2,NTIPO,ARADIO,NRADIO,FAXFOR,COPTEL,_CSIMBM")
	SetPrvt("APEDNOK,LNOVOS,ODLG,_CCONF,ACAMPOS,NCONT,CPEDBLOQ,_CTPPROD")
	SetPrvt("ACODUSU,ANOMUSU,AEMLUSU,ADEPUSU,_DIRTEMP,AFILES,_ADOCS,CDOCS,CDOCSNE")
	SetPrvt("CD_PRG,CTIT,CATENTION,CTIPROG,CATENTION1,CATENTION2,CBTNCAN,CTITACT,CTITPO,CDE,CATE,CREVISAR,CENVIAR")    

	cRevisar	:= "Revisar"
	cEnviar		:= "Enviar"
	cMsg		:= ""
	aUsu		:= {}
	aCodUsu		:= {}
	aNomUsu		:= {}
	aEmlUsu		:= {}
	aDepUsu		:= {}
	aPedNOk		:= {}
	aCampos		:= {}
	aRadio		:= {cRevisar   ,cEnviar}
	nRadio		:= 2
	lNovos		:= .T.

	aUsu		:= AllUsers(.T.)

	cbcont		:= 0
	cbTxt		:= ""
	cFax		:= ""
	cDocs		:= ""
	cDocsNE		:= ""
	_aDocs		:= {}
	_cConf		:= Space(8)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta um array somente com o nome dos usuarios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	For x := 1 to Len(aUsu)
		Aadd( aCodUsu , AllTrim(aUsu[x][01][01]) )
		Aadd( aNomUsu , AllTrim(aUsu[x][01][04]) )
		Aadd( aDepUsu , AllTrim(aUsu[x][01][12]) )
		Aadd( aEmlUsu , AllTrim(aUsu[x][01][14]) )
	Next x

	cHora		:= Transform(Time(),"99:99:99")
	wnrel    	:= dTos(dDatabase) + "~" + Transform(Time(),"99-99-99")
	cDesc1   	:= "Emissao de Pedido de Compras HTML."
	cDesc2   	:= ""
	cDesc3   	:= ""
	cabec1		:= " NUMERO  COD."
	cabec2		:= " PEDIDO  FORN.   LJ  NOME                  CONTATO          TELEFONE           FAX"
	cString  	:= "SC7"
	lEnd     	:= .F.
	tamanho  	:= "M"
	titulo   	:= "EMISSAO DE PEDIDO DE COMPRAS HTML"   

	aReturn  	:= { "Zebrado", 1,"Administracao", 2, 2, 1, "",0 }
	nomeprog 	:= "SPUPCHT"

	nLastKey 	:= 0
	nBegin   	:= 0
	aLinha   	:= { }
	aDriver  	:= ReadDriver()
	cPerg    	:= "MTR110"
	aSenhas  	:= {}
	aUsuarios	:= {}
	M_PAG		:= 1

	li			:= 80

	nTipo := If(aReturn[4]==1,15,18)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01               Do Pedido                             ³
	//³ mv_par02               Ate o Pedido                          ³
	//³ mv_par03               A partir da data de emissao           ³
	//³ mv_par04               Ate a data de emissao                 ³
	//³ mv_par05               Somente os Novos                      ³
	//³ mv_par06               Campo Descricao do Produto            ³
	//³ mv_par07               Unidade de Medida:Primaria ou Secund. ³
	//³ mv_par08               Imprime ? Pedido Compra ou Aut. Entreg³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte("MTR110",.F.)

	wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)

	If nLastKey == 27
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey == 27
		Return
	Endif

	If mv_par08 == 1

		RptStatus({||C110PC()})

	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C110PC   ³ Autor ³ Cristina M. Ogura     ³ Data ³ 09.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function C110PC()

	limite   := 132
	nTotNota := 0
	nTotGer  := 0
	nTotDesc := 0
	nTotDesp := 0
	nTotIpi  := 0
	nDescProd:= 0
	nTotal   := 0
	nTotUsd	:= 0

	NumPed   := Space(6)

	IF li >= 63
	   	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		li := 9
	ENDIF

	dbSelectArea("SC7")
	dbSetOrder(1)

  	Set Filter To SC7->C7_NUM >= mv_par01 .and. SC7->C7_NUM <= mv_par02 .and. ( SC7->C7_ENCER = "E" .or. SC7->C7_RESIDUO = "S" ) .and. SC7->C7_FILIAL == xFilial("SC7")

	dbGotop()
	
	cPOs  := "Pedidos"
	cItem := "Item"
	cProd := "Produto"
	cQuan := "Quantidade"
	cQtimp:= "Qtd. Impr."
	cEmitd:= "Ja Emitido"
	cEntre:= "Entrega"
	cQtMai:= "Qtd. Mail"

	Continua()

Return(nil)

Static Function CONTINUA()        

	cPoBloq 	:= STR0022 //PEDIDOS BLOQUEADOS 
	cMsAtention := STR0009 //"NAO FORAM LOCALIZADOS PEDIDOS BLOQUEADOS NA SELECAO"
	cConfirm 	:= STR0031 //CONTINUE OU CONTINUA

	Set Filter to
	dbGotop()

	// Segue com o processo se confirmado cfe acima
	dbSelectArea("SC7")
	dbSetOrder(1)

	Set SoftSeek On
	dbSeek( xFilial("SC7") + mv_par01 )
	Set SoftSeek Off

	SetRegua(RecCount())

	While C7_FILIAL = xFilial() .And. C7_NUM >= mv_par01 .And. C7_NUM <= mv_par02 .And. !Eof()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria as variaveis para armazenar os valores do pedido        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotNota	:= 0
		nTotal		:= 0
		nTotGer		:= 0
		nTotUsd		:= 0
		nTotIpi		:= 0
	    nTotDesc	:= 0
		nTotDesp	:= 0
	    nDescProd	:= 0
		nOrdem		:= 1
		nReem		:= 0
	    ltFornec	:= 0
   		transp		:= ""
	    estfor		:= ""
	    cIncoter	:= ""

		mailList	:= ""
	    faxfor		:= ""

		cMsg		:= ""
		cObsGL		:= ""

		If SC7->C7_ENCER = "E"
			dbSkip()
			Loop
		Endif

		If SC7->C7_RESIDUO = "S"
			dbSkip()
			Loop
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Datas a serem consideradas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
			dbSkip()
			Loop
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se Usuario definiu usar o Controle de Alcadas.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lLiberador := .T.

		If C7_CONAPRO == "B"     //Empty(C7_CODLIB)
			AADD(aPedNOk,{ SC7->C7_FILIAL,SC7->C7_NUM,SC7->C7_FORNECE,SC7->C7_LOJA,SC7->C7_QTDMAIL,SC7->C7_QTDREEM,SC7->C7_USER})		
			dbSkip()
			Loop
		EndIf

		ImpCabec()

//		nTotNota	:= nTotNota + 1
//		nTotNota	:= SC7->C7_FRETE
		_aDocs		:= {}

		While C7_FILIAL == xFilial() .And. C7_NUM == NumPed
		
			IncRegua()
    	
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek( xFilial() + SC7->C7_PRODUTO )


/* VERSAO ANTIGA - SO PARA CONSULTA
//			Define se deve preparar anexos de compras
			If SB1->B1_DOCCOM = "S"
				dbSelectArea("ZD1")
				dbSetOrder(1)
				If dbSeek( xFilial("ZD1") + SB1->B1_COD )
					Do While !Eof() .and. ZD1->ZD1_FILIAL + ZD1->ZD1_CODIGO == SB1->B1_FILIAL + SB1->B1_COD
//						Carrega array com documentos de compras
						If ASCAN(_aDocs, AllTrim(ZD1->ZD1_DOC)) == 0
			    			AADD(_aDocs, AllTrim(ZD1->ZD1_DOC))
			  			Endif								
						dbSkip()
					EndDo
				Endif
				dbSelectArea("SB1")
			Endif
*/


			cMsg += "<TABLE WIDTH=90%>" 
        	cMsg += "<TR><TD COLSPAN=09 BGCOLOR='#D9ECFF'><FONT SIZE='1'><B>" + AllTrim(SC7->C7_DESCRI) + "</B></FONT></TD>"
  			cMsg +=     "<TD COLSPAN=02 ALIGN=CENTER BGCOLOR='#D9ECFF'><FONT SIZE='1'><B>" + AllTrim(SB1->B1_POSIPI) + "</B></FONT></TD></TR>"
        
			cMsg += "<TR><TD ALIGN=CENTER WIDTH=4% BGCOLOR='#D9ECFF'><FONT SIZE='1'><B>" + SC7->C7_ITEM + '</B></FONT></TD>'
			cMsg += '<TD ALIGN=CENTER WIDTH=16% BGCOLOR="#D9ECFF"><FONT SIZE="1"><B>' + AllTrim(SC7->C7_PRODUTO) + '</B></FONT></TD>'

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa Descricao do Produto                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			ImpProd()

			nBaseIPI	:= SC7->C7_TOTAL - IIF(SC7->C7_IPIBRUT == "L",nDescProd,0)
			nTotIpi		:= nTotIpi + Round(nBaseIPI * SC7->C7_IPI / 100,2)
        	nTotDesc	:= nTotDesc + sc7->c7_vldesc
			nTotDesp	:= nTotDesp + SC7->C7_DESPESA

			dbSelectArea("SC7")

			If nRadio == 2

				If !Empty(mailList)
					RecLock("SC7",.F.)  //Atualizacao do flag de Impressao e envio
//						Replace C7_QTDMAIL With C7_QTDMAIL + 1
//        		        Replace C7_EMITIDO With "S"
//          	  		Replace C7_TKOPENV With _cTkOpEnv
//						Replace C7_TKDHENV With _cTkDhEnv
					MsUnLock()
        		Else
        			If !Empty(faxfor)
        			RecLock("SC7",.F.)
 //       				Replace C7_QTDREEM With C7_QTDREEM + 1
 //       				Replace C7_EMITIDO With "S"
 //						Replace C7_TKOPENV With _cTkOpEnv
 //	                    Replace C7_TKDHENV With _cTkDhEnv
					MsUnLock()
					Endif
				Endif        

        	Endif

			dbSkip()

//			JV - 30/06/2014
//			NumPed	:= C7_NUM

		End

		Skip - 1
    	
		FinalPed()
    
		dbSkip()
	
	End

	If Len(aPedNOk) > 0

		li++

		IF li >= 63
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			li := 9
		ENDIF	

		@li, 002 PSAY cPoBloq //STR0022 "PEDIDOS BLOQUEADOS"

		li++
		li++

		IF li >= 63
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			li := 9
		ENDIF	
		
		cPedBloq	:= ""

		For	nCont	:= 1 to Len(aPedNOk)

			If cPedBloq <> aPedNOk[nCont][2]

		        @li,001 PSAY aPedNOk[nCont][2]
				@li,009 PSAY aPedNOk[nCont][3]
				@li,017 PSAY aPedNOk[nCont][4]			
				@li,116 PSAY aPedNOk[nCont][6] Picture "999"
				@li,122 PSAY aPedNOk[nCont][5] Picture "999"                
 				@li,126 PSAY aPedNOk[nCont][7]

				li++

				IF li >= 63
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
					li := 9
				ENDIF					

			Endif

			cPedBloq	:= aPedNOk[nCont][2]		

		Next

	Else
	
		li++

		IF li >= 63
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			li := 9
		ENDIF	

		@li, 002 PSAY cMsAtention //STR0009 "NAO FORAM LOCALIZADOS PEDIDOS BLOQUEADOS NA SELECAO"
	
	Endif

	if li != 80
	   	RODA(cbcont,cbtxt,Tamanho)
	endif

	dbSelectArea("SC7")
	dbSetOrder(1)

	dbSelectArea("SX3")
	dbSetOrder(1)

	Set device to Screen

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se em disco, desvia para Spool                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
		Set Printer TO
		Commit
		ourspool(wnrel)
	Endif

	MS_FLUSH()

//	Close(oDlg)

Return

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpProd  ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisar e imprimir  dados Cadastrais do Produto.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpProd(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

Static Function ImpProd()

	cDesc   := ""
	nLinRef := 1
	nBegin  := 0
	cDescri := ""
	nLinha  := 0

	dbSelectArea("SC7")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime da descricao selecionada                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	ImpCampos()

	cMsg += "<TABLE WIDTH=90%>"   
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek( xFilial() + SC7->C7_PRODUTO )
	
	dbSelectArea("SC7")
	
	If !Empty(SC7->C7_OBS)																								 
		cObsGL += "<TR><TD COLSPAN=11 BGCOLOR='#D9ECFF'><FONT SIZE='2'>" + AllTrim(SC7->C7_OBS) + "</FONT></TD></TR>" 
	Endif 																												 

	_cTpProd	:= ""

	Do Case
		Case SB1->B1_TIPO $ "GG/MC"
			_cTpProd	:= "Material de Uso e Consumo"
		Case SB1->B1_TIPO $ "MA/ME/MP"
			_cTpProd	:= "Matéria-Prima"
	EndCase

	If !Empty(_cTpProd)
	
		cMsg += "<TR><TD COLSPAN=3 BGCOLOR='#B1C2D8'><FONT SIZE='1'>Classe: " + AllTrim(_cTpProd) + "</FONT></TD></TR>"
	
	Endif	

	cMsg += "</TABLE><BR>"	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preparar Documentos de Compras³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	DESCOMENTAR ABAIXO QUANDO ATIVAR
	U_PURGACO(SC7->C7_PRODUTO,SC7->C7_NUM,SC7->C7_ITEM,SC7->C7_FORNECE,SC7->C7_LOJA)

Return
  
/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpCampos³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir dados Complementares do Produto no Pedido.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCampos(Void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

Static Function ImpCampos()

	nTotNota := nTotNota + SC7->C7_TOTAL

	cMsg += "<TD ALIGN=CENTER WIDTH=4% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + SC7->C7_UM + '</FONT></TD>'
	cMsg += "<TD ALIGN=CENTER WIDTH=5% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + " " + '</FONT></TD>'		//SC7->C7_REVISAO
	cMsg += "<TD ALIGN=RIGHT WIDTH=10% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + AllTrim(Transform(SC7->C7_QUANT  ,"@E 9,999,999.99")) + '</FONT></TD>'
	cMsg += "<TD ALIGN=RIGHT WIDTH=10% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + AllTrim(Transform(SC7->C7_PRECO  ,"@E 999,999.9999")) + '</FONT></TD>'
	cMsg += "<TD ALIGN=RIGHT WIDTH=5% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + AllTrim(Transform(SC7->C7_IPI     ,"@E 999,999.99"  )) + '</FONT></TD>'
	cMsg += "<TD ALIGN=RIGHT WIDTH=12% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + AllTrim(Transform(SC7->C7_TOTAL  ,"@E 999,999.99"  )) + '</FONT></TD>'
	cMsg += "<TD ALIGN=CENTER WIDTH=13% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + dtoc(SC7->C7_DATPRF - ltFornec) + '</FONT></TD>'
	cMsg += "<TD ALIGN=RIGHT WIDTH=10% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + AllTrim(Transform(SC7->C7_SCHVLUS ,"@E 999,999.9999")) + "</FONT></TD>"
	cMsg += "<TD ALIGN=RIGHT WIDTH=12% BGCOLOR='#D9ECFF'><FONT SIZE='1'>" + AllTrim(Transform(SC7->C7_SCHVLRS ,"@E 999,999.9999")) + "</FONT></TD></TR></TABLE>"

Return

/*/
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FinalPed ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os dados complementares do Pedido de Compra        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinalPed(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

Static Function FinalPed()

	cMsg += "</TABLE>"
	nk := 1

	dbSelectArea("SE4")
	dbSeek(xFilial()+SC7->C7_COND)

	dbSelectArea("SC7")

	If nTotDesc == 0.00
		nTotDesc := CalcDesc(nTotNota,SC7->C7_DESC1,SC7->C7_DESC2,SC7->C7_DESC3)
	EndIf

	nTotGeral := nTotNota + nTotIpi - nTotDesc + nTotDesp

	cMsg += "<B>TOTAL - "	+ _cSimbM + "</B><BR>"		//R$ (FOR BRAZILIAN SUPPLIERS ONLY)

	cMsg += "<TABLE WIDTH=90%><TR><TD ALIGN=CENTER WIDTH=20% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B>Total: " + AllTrim(Transform(nTotNota, "@E 999,999,999.99")) + "</B></FONT></TD>"		//(R$)
	cMsg += "<TD ALIGN=CENTER WIDTH=20% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B>Total IPI: " + AllTrim(Transform(nTotIpi,  "@E 99,999,999.99")) + "</B></FONT></TD>"						//(R$)
	cMsg += "<TD ALIGN=CENTER WIDTH=20% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B>Total Desconto: " + AllTrim(Transform(nTotDesc,  "@E 99,999,999.99")) + "</B></FONT></TD>"					//(R$)
	cMsg += "<TD ALIGN=CENTER WIDTH=20% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B>Total Despesa: " + AllTrim(Transform(nTotDesp,  "@E 99,999,999.99")) + "</B></FONT></TD>"					//(R$)
	cMsg += "<TD ALIGN=CENTER WIDTH=20% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B>Total Geral: " + AllTrim(Transform(nTotGeral,"@E 999,999,999.99")) + "</B></FONT></TD>"					//(R$)

	If !Empty(cObsGL)
		cMsg	+= "<TR><TD COLSPAN=11 BGCOLOR='#D9ECFF'><FONT SIZE='2'><B>Informações</B></FONT></TD></TR>" 
		cMsg	+= cObsGL
	Endif

	cMsg += "</TR></TABLE><BR>"


/*	If nTotUsd > 0	//Se houver US informado no pedido
		cMsg += "<B>TOTAL USD (FOR INTERNATIONAL SUPPLIERS ONLY)</B><BR>"
		cMsg += "<TABLE WIDTH=90%><TR><TD ALIGN=CENTER WIDTH=30% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B> </B></FONT></TD>"
		cMsg += "<TD ALIGN=CENTER WIDTH=30% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B> </B></FONT></TD>"
		cMsg += "<TD ALIGN=CENTER WIDTH=30% BGCOLOR='#B1C2D8'><FONT SIZE='2'><B>Total (USD): " + AllTrim(Transform(nTotUSD,"999,999,999.99")) + "</B></FONT></TD></TR></TABLE><BR>"
	Endif
*/


	cMsg += 'Tipo de Frete: ' + IIF(estfor <> "EX", IIF(SC7->C7_TPFRETE=="F","FOB","CIF") , IIF( !Empty(cIncoter) , Tabela("96",cIncoter) ,"") ) + "<BR>"

	dbSelectArea("SA4")
	dbSetOrder(1)
	If dbSeek(xFilial() + transp)
		cMsg += 'Transportadora: ' + SA4->A4_NOME + " - FONE: " + SA4->A4_DDD + "   " + SA4->A4_TEL + '<BR>'
	Endif

//	If	estfor == "EX"
//		cMsg += 'Local of Origin: ' + locori + "<BR>"
//	Endif	

	dbSelectArea("SC7")

	cMsg += 'Cond. Pagamento: ' + AllTrim(SE4->E4_DESCRI) + "<BR>"
	cMsg += "<BR>"
    

	cLiberador := ""
	nPosicao := 0
	If lLiberador
			cSenhaA  := SubStr(SC7->C7_CODLIB,1,6)
			For nx := 1 To Len(aSenhas)
				If aSenhas[nx][1] == cSenhaA
					nPosicao := nx
					Exit
				EndIf
			Next
			If nPosicao > 0
				cLiberador := EnCript(SubStr(aUsuarios[nPosicao][1],8,30),1)
			EndIf

	EndIf

	cMsg += '<FONT SIZE="1" FACE="ARIAL"><B>OBSERVAÇÕES:</B><BR><BR>'

	//If estfor <> "EX

    	cMsg += "<span style='color: #ff0000;'>CFOP 1101 - Compra para industrializa&ccedil;&atilde;o ou produ&ccedil;&atilde;o rural (NR Ajuste SINIEF 05/2005) (Decreto 28.868/2006) Compra de mercadoria a ser utilizada em processo de industrializa&ccedil;&atilde;o, bem como a entrada de mercadoria em estabelecimento industrial.</span><BR><BR>"
		cMsg += "ITENS SUJEITOS A SUBSTITUIÇÃO TRIBUTÁRIA:" + "<BR>"
		cMsg += "A SCHALTER Ltda. é fabricante de equipamentos relacionados nos ANEXOS únicos dos protocolos 53/09 (Abrange os estados RS e MG),  88/09 (Abrange os estados RS e SP) e 192/09 (Abrange os estados RS, SC e RJ)." + "<BR>"
		cMsg += "Sendo assim, é Sujeito Juridico passivo por substituição tributária, responsável pela retenção e recolhimento do Imposto sobre Operações Relativas à Circulação de Mercadorias - ICMS, referente às operações subseqüentes." + "<BR>"
		cMsg += "De acordo com os protocolos citados, os itens deste pedido, sujeitos a substituição tributária, deverão ser fornecidos à SCHALTER Ltda. conforme um dos procedimentos a seguir:" + "<BR>"
		cMsg += "1) FORNECEDORES FABRICANTES com produtos próprios listados no Anexo Único dos respectivos protocolos, não deverão aplicar à substituição tributária devido ao enquadramento no inciso II da Clausula Segunda dos respectivos protocolos." + "<BR>"
		cMsg += "2) FORNECEDORES DISTRIBUIDORES com produtos de terceiros que já foram SUBSTITUIDOS, deverão apresentar no campo dados adicionais/informações complementares do Documento Fiscal, a BASE DE CALCULO usada no calculo da substituição tributária" + "<BR>"
		cMsg += "de pelo menos uma unidade de cada item fornecido." + "<BR><BR>"
		cMsg += "FORNECEDORES ENQUADRADOS NO SIMPLES NACIONAL deverão obrigatoriamente informar nos dados adicionais de sua NF a respectiva alíquota de ICMS a qual estão submetidos." + "<BR><BR>"
		cMsg += "A data da entrega refere-se a data de chegada da Mercadoria na SCHALTER." + "<BR>"
	    cMsg += "Local de Entrega / Cobrança: Vide endereço acima" + "<BR>"
		cMsg += 'Só aceitaremos Notas Fiscais em que constem o NÚMERO / ITEM ref. ao Pedido de Compras SCHALTER.<BR>'
//		cMsg += 'Só aceitaremos mercadoria(s) com Part-Number(s) / Fabricante(s)  H O M O L O G A D O S  conforme especificado acima.<BR>'
//		cMsg += 'Só aceitaremos mercadoria(s) com até 4 (quatro) anos de fabricação.<BR>' 
		cMsg += 'Só aceitaremos mercadoria(s) QUIMICA(S) quando acompanhadas pela respectiva *FICHA DE INFORMACAO DE SEGURANCA PARA PRODUTOS QUIMICOS*.<BR>' 
//		cMsg += '<B><FONT SIZE="2" FACE="ARIAL">DATA CODE ' + Str(Year(Date()) - 4) + ' EM DIANTE.</B><BR>'
		cMsg += 'Pagamentos mediante Bloqueto de Cobrança. Caso inexistente, será descontado custo de DOC a cada transferência entre C/C.<BR>'
		cMsg += 'Não serão aceitas, sob quaisquer circunstancias, negociacões de direitos creditorios em nome da SCHALTER Ltda. com empresas de agencias de factoring, <BR>'
		cMsg += 'fomento mercantil, instituições financeiras, bancos ou terceiros.<BR>'
		cMsg += 'A não observância dos procedimentos acima descritos reservará SCHALTER o direito de recusar e devolver, às custas do FORNECEDOR, os DOCUMENTOS FISCAIS / MERCADORIAS recebidos.' + "<BR><BR>"

		cMsg += "<HR WIDTH=100%>"
		cMsg += "</FONT></BODY></HTML>"

	//Else


	//Endif


	If nRadio == 2

//		If !Empty(mailList)

			EnvPedMail()
	        @li,001 PSAY SC7->C7_NUM                               
			@li,009 PSAY SA2->A2_COD
			@li,017 PSAY SA2->A2_LOJA
			@li,021 PSAY SA2->A2_NREDUZ
			@li,043 PSAY SA2->A2_CONTATO
			@li,060 PSAY SA2->A2_TEL
			@li,080 PSAY SA2->A2_FAX
//			@li,100 PSAY SA2->A2_EMAIL
//			@li,116 PSAY SC7->C7_QTDREEM Picture"999"
//		   	@li,122 PSAY SC7->C7_QTDMAIL Picture"999"
//			@li,126 PSAY SC7->C7_USER

			li++

			IF li >= 63
				Li := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				li ++
			ENDIF

			@li,002 PSAY "E-MAIL: " + AllTrim(SA2->A2_EMAIL)
		
			li++

			IF li >= 63
				Li := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				li ++
			ENDIF

//	    Else

//		Endif
	    
	Endif

//	Josue - 11/04/2014
//	dbSkip()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ImpCabec ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime o Cabecalho do Pedido de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCabec(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpCabec()
 
	dbSelectArea("SA2")
	dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA)
	
	numPed := SC7->C7_NUM

	_cSimbM	:= GetMV("MV_SIMB" + AllTrim(STR(SC7->C7_MOEDA)) )

	cMsg += "<HTML>"
	cMsg += '<TITLE>S C H A L T E R  Eletronica Ltda. - PEDIDO DE COMPRAS - ' + AllTrim(SC7->C7_NUM) + '</TITLE>'

	cMsg += "<BODY>"

	cMsg += "<B>" + AllTrim(SM0->M0_NOMECOM) + " - " + AllTrim(SM0->M0_FILIAL) + "</B><BR>"
	cMsg += AllTrim(GetMV("SC_ENDPED"))

	cMsg += "<BR>"
	cMsg += "Fone/Fax: 55 " + AllTrim(SM0->M0_TEL) + " / 55 " + AllTrim(SM0->M0_FAX) + "<BR>"
	cMsg += "CNPJ: " + AllTrim(SM0->M0_CGC) + " - IE: " + AllTrim(SM0->M0_INSC) + " - IM: " + AllTrim(SM0->M0_INSCM) + "<BR>"

	If !Empty(SM0->M0_INS_SUF)

		cMsg += "SUFRAMA: " + AllTrim(SM0->M0_INS_SUF) + " / NIRE: " + AllTrim(SM0->M0_NIRE) + "<BR>"
	
	Endif

	cMsg += 'Site:  <A HREF="http://www.schalter.com.br">www.schalter.com.br</A><P>'


//	cMsg += 'Comprador/Buyer: <B>' + aNomUsu[Ascan(aCodUsu,SC7->C7_USER)] + '</B><BR>'
//	cMsg += 'Fone/Phone: 55 ' + aDepUsu[Ascan(aCodUsu,SC7->C7_USER)] + ' / FAX: 55 ' + AllTrim(SM0->M0_FAX) + ' <BR>'

//	cMsg += 'Confirmação de Recebimento: <A HREF="mailto:' + aEmlUsu[Ascan(aCodUsu,SC7->C7_USER)] + "?subject=Ref: SCHALTER - " + AllTrim(SC7->C7_NUM) + "&body=Pedido Recebido" + '">' + aEmlUsu[Ascan(aCodUsu,SC7->C7_USER)] + ' </A><BR>'

//	If SA2->A2_EST <> "EX"

		cMsg += '<H2>Pedido de Compras: ' + SC7->C7_NUM + ' - Emissão: ' + dtoc(SC7->C7_EMISSAO) + ' - ' + cHora + "</H2><P>"
		cMsg += '* Só serão aceitas Notas Fiscais em que conste o NÚMERO / ITEM do Pedido de Compras SCHALTER.<BR><BR>'
//		cMsg += '* ENDEREÇO DE ENTREGA: <B>AV. PATRIA, 60 - BAIRRO SAO GERALDO - 90.230-070 - PORTO ALEGRE - RS</B><BR><BR>'
//	Else

//		cMsg += '<H2>Purchase Order: ' + SC7->C7_NUM + ' - Emission: ' + CMonth(SC7->C7_EMISSAO) + ', ' + Str(Day(SC7->C7_EMISSAO)) + ', ' + Str(Year(SC7->C7_EMISSAO)) +  ' - ' + cHora + "</H2><P>"

//	Endif

//	cMsg += '<B><FONT SIZE="2" FACE="ARIAL">FORNECEDOR:</B><BR>'     

	cMsg += '<B>FORNECEDOR:</B><BR>'     
	cMsg += SA2->A2_COD + ' - ' + SA2->A2_LOJA + ' - ' + SA2->A2_NOME + "<BR>"
	cMsg += 'CGC.: ' + AllTrim(SA2->A2_CGC) + ' -  I.E.: ' + AllTrim(SA2->A2_INSCR) + "<BR>"
	cMsg += SA2->A2_END + "<BR>" 
	cMsg += 'CEP: ' + SA2->A2_CEP + ' - ' + Trim(SA2->A2_BAIRRO) + ' - ' + Trim(SA2->A2_MUN) + " - " + SA2->A2_EST + "<BR>"
	cMsg += 'Fone: ' + SA2->A2_TEL + " / FAX : " + SA2->A2_FAX + "<BR>"
	cMsg += "E-Mail: " + SA2->A2_EMAIL + "<P>"

//	06/FEV/2013 - Valtuir - Alterar para o contato do PC
//	cMsg += '<B>CONTATO</B>: ' + SA2->A2_CONTATO + "<P>"

	cMsg += '<B>CONTATO</B>: ' + SC7->C7_CONTATO + "<P>"

	mailList := SA2->A2_EMAIL

	faxfor   := SA2->A2_FAX
//	ltFornec := SA2->A2_LTF
	transp	 := SA2->A2_TRANSP
	estfor	 := SA2->A2_EST
//	locori	 := SA2->A2_LOCORI
//	cIncoter := SA2->A2_INCOTER

	cMsg += "<TABLE WIDTH=90%>" 

    cMsg += "<TR><TD COLSPAN=09 ALIGN=LEFT BGCOLOR='#B1C2D8'><FONT SIZE='1''><B>DESC</B></FONT></TD>"										// Descricao
    cMsg += "<TD COLSPAN=02 ALIGN=CENTER BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>NCM</B></FONT></TD></TR>"										// NCM

	cMsg += "<TR><TD ALIGN=CENTER WIDTH=4% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>IT</B></FONT></TD>"											// Item
	cMsg += "<TD ALIGN=CENTER WIDTH=16% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>COD</B></FONT></TD>"											// Codigo
	cMsg += "<TD ALIGN=CENTER WIDTH=4% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>UM</B></FONT></TD>"												// Unidade de Medida
	cMsg += "<TD ALIGN=CENTER WIDTH=5% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>REV</B></FONT></TD>"												// Revisao
	cMsg += "<TD ALIGN=RIGHT WIDTH=10% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>QTD</B></FONT></TD>"												// Quantidade
	cMsg += "<TD ALIGN=RIGHT WIDTH=10% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>UNIT(" + _cSimbM + ")</B></FONT></TD>"							// (R$)
	cMsg += "<TD ALIGN=RIGHT WIDTH=5% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>IPI (%)</B></FONT></TD>"				 							// %
	cMsg += "<TD ALIGN=RIGHT WIDTH=12% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>TOTAL(" + _cSimbM + ")</B></FONT></TD>"							// (R$)
	cMsg += "<TD ALIGN=CENTER WIDTH=13% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>ENTREGA</B></FONT></TD>"										// Data de Entrega
	cMsg += "<TD ALIGN=RIGHT WIDTH=10% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>" + "VL UN PARTE U$ " + "</B></FONT></TD>"						// Valor U$
	cMsg += "<TD ALIGN=RIGHT WIDTH=12% BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>" + "VL UN PARTE R$ " + "</B></FONT></TD></TR></TABLE><BR>"		// Valor R$

//	cMsg += "<TR><TD COLSPAN=11 BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>PNUMBER</B></FONT></TD></TR><BR>"										// Part-number
//	cMsg += "<TR><TD COLSPAN=11 BGCOLOR='#B1C2D8'><FONT SIZE='1'><B>OBSERVACOES</B></FONT></TD></TR></TABLE><BR>"							// Observacoes

	dbSelectArea("SC7")

Return
   
Static Function EnvPedMail()

//	nHdl := fCreate("\PEDIDOS\HTML\" + AllTrim(SC7->C7_NUM) + ".htm")
//	nHdl := fCreate("\PEDIDOS\HTML\VAL\" + AllTrim(SC7->C7_NUM) + ".htm")
	nHdl := fCreate("T:\Pedidos\TESTE33\" + AllTrim(SC7->C7_NUM) + ".htm")  //tentativa

	fWrite(nHdl,cMsg)
	fClose(nHdl)

	cDocs	:= ""
	cDocsNE	:= ""

Return

Static Function PrepArqFax()
Return

Static Function PrepArqRev()
Return

Static Function PrepArqErro()
Return
