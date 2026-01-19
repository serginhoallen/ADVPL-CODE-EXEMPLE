#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

#DEFINE  ENTER CHR(13)+CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_DEMON ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jul/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Demonstrativo de bonificacoes/indenizacoes/descontos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

user function ml_demon()
	
	cString   := "SF2"
	titulo    := "Demonstrativo Bonificacoes/Descontos"
	cDesc1    := "Este programa ira emitir relatorio das bonificacoes e     "
	cDesc2    := "descontos concedidos conforme os parametros estabelecidos "
	cDesc3    := "Especifico para a distribuidora Divibom."
	tamanho   := "M"
	aReturn   := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	cPerg     := Padr("MLDEMO",Len(SX1->X1_GRUPO))
	nTipo     := 0
	cCancel   := "*** Cancelado Pelo Operador ***"
	oText     := " "
	cbcont    :=0
	cbtext    := space(10)
	li        := 80
	m_pag     :=1
	nomeprog  := wnrel :="ML_DEMON"
	nLastKey  := 0
	lAbortPrint := .F.
	
	//Verifica as perguntas selecionadas
	_ValidPerg()
	Pergunte(cPerg,.F.)
	
	titulo := "Bonificacoes e Descontos Concedidos"
	
	//Envia controle para a funcao SETPRINT
	wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)
	
	If nLastKey==27
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey==27
		Return
	Endif
	
	
	
	//----------------------
	// Processa querys
	Processa({|| ApenDB() })
	
	//Alert("Debug Pós APENDB")
	//----------------------------------
	// Gera arquivo temporario e imprime
	RptStatus({|| RptDetail() })
	
	//Alert("Debug Fim")
	
Return





// ----------------------
// Querys
Static function ApenDB ()
	//alert('entrei')
	
	if mv_par05 == 1 .or. mv_par05 == 3
		   //alert('Debug 01')
		// bonificacoes no periodo
		cQuery := ""
		cQuery := "SELECT A1.A1_VEND, A1.A1_CEP, A1.A1_CGC, A1.A1_KNVPOTE, A3.A3_NOME, D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_DOC, D2.D2_EMISSAO, SUM(D2.D2_TOTAL) AS TOTAL, SUM(D2.D2_QTSEGUM) AS LITROS, SUM(D2.D2_DESCON) AS DESCON  "
		cQuery += " FROM " + RetSqlName("SD2") + " D2, " + RetSqlName("SA1") + " A1, "  + RetSqlName("SA3") + " A3 "
		cQuery += " WHERE D2.D_E_L_E_T_ = '' "
		cQuery += "   AND A1.D_E_L_E_T_ = '' "
		cQuery += "   AND A3.D_E_L_E_T_ = '' "
		cQuery += "   AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"'"
		cQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"'"
		cQuery += "   AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"'"
		cQuery += "   AND A1.A1_COD=D2.D2_CLIENTE "
		cQuery += "   AND A1.A1_LOJA=D2.D2_LOJA "
		cQuery += "   AND A3.A3_COD=A1.A1_VEND "
		//20160107 - busca informaçãod o campo do TES
		//cQuery += "   AND D2.D2_TES IN ('504','508','565') "
		cQuery += "   AND D2.D2_TES IN (Select F4_CODIGO from "+RetSqlName("SF4")+" SF4 where SF4.F4_TESBONI = 'S' and SF4.D_E_L_E_T_ = ' ') "
		cQuery += "   AND D2.D2_CLIENTE BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
		cQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
		cQuery += "   AND D2.D2_QTDEDEV = 0 "     // apenas o que foi realmente vendido
		cQuery += " GROUP BY A1.A1_VEND, A1.A1_CEP, A1.A1_CGC, A1.A1_KNVPOTE,  A3.A3_NOME,D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_DOC, D2.D2_EMISSAO "
		If mv_par08 == 1
			cQuery += " ORDER BY  D2.D2_EMISSAO, D2.D2_DOC "
		ElseIf mv_par08 == 2
			cQuery += " ORDER BY A1.A1_VEND, A3.A3_NOME,D2.D2_CLIENTE, D2.D2_EMISSAO "
		Endif
			
		cQuery := ChangeQuery(cQuery)
		//alert('Debug 03')
		DbUseArea( .T. ,'TOPCONN',TcGenQry(,,cQuery),"BNF",.F.,.F.)
		//alert('Debug 04')
		TCSetField("BNF","D2_EMISSAO","D")
		//alert('Debug 05')
		
		DbSelectArea("BNF")
		//	u_showtrb("BNF")
	endif
	//ALERT(mv_par05)
	if mv_par05 == 2 .or. mv_par05 == 3
		//	alert('estou aqui2')
		// descontos no periodo
		cQuery := ""
		cQuery += "SELECT A1.A1_VEND, A1.A1_CEP, A1.A1_CGC, A1.A1_KNVPOTE, A3.A3_NOME, D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_DOC, D2.D2_EMISSAO, SUM(D2.D2_TOTAL) AS TOTAL, SUM(D2.D2_QTSEGUM) AS LITROS, SUM(D2.D2_DESCON) AS DESCON "
		cQuery += " FROM " + RetSqlName("SD2") + " D2, " + RetSqlName("SA1") + " A1, "  + RetSqlName("SA3") + " A3 "
		cQuery += " WHERE D2.D_E_L_E_T_ = '' "
		cQuery += "   AND A1.D_E_L_E_T_ = '' "
		cQuery += "   AND A3.D_E_L_E_T_ = '' "
		cQuery += "   AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"'"
		cQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"'"
		cQuery += "   AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"'"
		cQuery += "   AND A1.A1_COD=D2.D2_CLIENTE "
		cQuery += "   AND A1.A1_LOJA=D2.D2_LOJA "
		cQuery += "   AND A3.A3_COD=A1.A1_VEND "
		cQuery += "   AND D2.D2_DESC > 0 "
		cQuery += "   AND D2.D2_CLIENTE BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
		cQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
		cQuery += "   AND D2.D2_QTDEDEV = 0 "     // apenas o que foi realmente vendido
		cQuery += " GROUP BY A1.A1_VEND, A1.A1_CEP, A1.A1_CGC, A1.A1_KNVPOTE, A3.A3_NOME,D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_DOC, D2.D2_EMISSAO "
		
		If mv_par08 == 1
			cQuery += " ORDER BY D2.D2_EMISSAO, D2.D2_DOC "
		Else
			cQuery += " ORDER BY A1.A1_VEND, A3.A3_NOME,D2.D2_CLIENTE, D2.D2_EMISSAO "
		Endif
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DES",.f.,.f.)
		
		TCSetField("DES","D2_EMISSAO","D")
		
		DbSelectArea("DES")
		//u_showtrb("DES")
	endif
	
	
return






//-----------------------
static function rptdetail

	Local cLin 		:= "" //20181129
	Local cDiretorio:= "C:\TEMP\ml_demon.csv" //20181129
	
	if mv_par05 == 1 .or. mv_par05 == 3
		//   ALERT('ESTOU POR AQUI')
		aCampos := {}
		AADD(aCampos,{"A1_VEND"  	,"C",06,0})
		AADD(aCampos,{"A3_NOME"  	,"C",50,0})
		AADD(aCampos,{"D2_CLIENTE"  ,"C",06,0})
		AADD(aCampos,{"A1_KNVPOTE"  ,"C",02,0})
		AADD(aCampos,{"D2_LOJA"     ,"C",02,0})
		AADD(aCampos,{"D2_EMISSAO"  ,"D",08,0})
		AADD(aCampos,{"D2_DOC"      ,"C",09,0})
		AADD(aCampos,{"TOTAL"       ,"N",12,2})
		AADD(aCampos,{"LITROS"      ,"N",12,2})
		AADD(aCampos,{"Motivo"      ,"C",60,0})
		AADD(aCampos,{"DESCONTO"    ,"N",12,2})
		AADD(aCampos,{"CEP"         ,"C",09,0})
		AADD(aCampos,{"CNPJ"        ,"C",14,0})
		
		
		cAlias  := "TRB1"
		cArqTRB := CriaTrab(aCampos,.T.)
		
		dbUseArea(.T.,,cArqTRB,cAlias,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par08 == 1
			IndRegua("TRB1",cArqTrb,"DTOS(D2_EMISSAO)+D2_DOC+D2_CLIENTE+D2_LOJA")
		else
			IndRegua("TRB1",cArqTrb,"A1_VEND+D2_DOC+D2_CLIENTE+D2_LOJA+DTOS(D2_EMISSAO)")
		Endif
		
		
		dbselectarea("BNF")
		dbgotop()
		do while ! eof ()
			//		ALERT("TRB1")
			//		ALERT(bnf -> d2_cliente)
			//		ALERT(bnf -> d2_loja)
			cGrupo :=	FbuscaCpo("SA1",1,Xfilial("SA1")+bnf -> d2_cliente+bnf -> d2_loja, "A1_GRPVEN")
			cCodMot :=	FbuscaCpo("SF2",2,Xfilial("SF2")+bnf -> d2_cliente+bnf -> d2_loja + bnf -> d2_doc, "F2_CTRBONI")
			//_cDescMot := FbuscaCpo("SZR",1,Xfilial("SZR")+ cCodMot , "ZR_MOTIVO")
			_cDescMot := FbuscaCpo("SZR",2,Xfilial("SZR")+ bnf -> d2_cliente+bnf -> d2_loja + cCodMot , "ZR_MOTIVO")//AJUSTADO MATHEUS
			//		alert(cGrupo)
			If cGrupo >= MV_PAR06 .and. cGrupo <= MV_PAR07
				//			alert('1')'
				reclock("TRB1", .t. )
				a1_vend	  := bnf -> a1_vend
				a3_nome	  := bnf -> a3_nome
				d2_cliente := bnf -> d2_cliente
				d2_loja    := bnf -> d2_loja
				d2_emissao := bnf -> d2_emissao
				d2_doc     := bnf -> d2_doc
				total      := bnf -> total
				litros     := bnf -> litros
				Motivo     := _cDescMot
				desconto   := 0
				CEP        := bnf -> a1_cep
				CNPJ       := bnf -> a1_cgc
				A1_KNVPOTE  := bnf -> A1_KNVPOTE
				msunlock("TRB1")
			Endif
			dbselectarea("BNF")
			dbskip()
		enddo
		
	endif
	
	//
	
	
	if mv_par05 == 2 .or. mv_par05 == 3
		
		//ALERT('ESTOU POR AQUI2')
		aCampos1 := {}
		
		AADD(aCampos1,{"A1_VEND"  	,"C",06,0})
		AADD(aCampos1,{"A3_NOME"  	,"C",50,0})
		AADD(aCampos1,{"D2_CLIENTE" ,"C",06,0})
		AADD(aCampos1,{"A1_KNVPOTE"  ,"C",02,0})
		AADD(aCampos1,{"D2_LOJA"    ,"C",02,0})
		AADD(aCampos1,{"D2_EMISSAO" ,"D",08,0})
		AADD(aCampos1,{"D2_DOC"     ,"C",09,0})
		AADD(aCampos1,{"TOTAL"      ,"N",12,2})
		AADD(aCampos1,{"LITROS"     ,"N",12,2})
		AADD(aCampos1,{"MOTIVO"     ,"C",30,0})
		AADD(aCampos1,{"DESCONTO"    ,"N",12,2})
		AADD(aCampos1,{"CEP"         ,"C",09,0})
		AADD(aCampos1,{"CNPJ"        ,"C",14,0}) 
		
		cAlias  := "TRB2"
		cArqTRB := CriaTrab(aCampos1,.T.)
		
		dbUseArea(.T.,,cArqTRB,cAlias,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If mv_par08 == 1
			IndRegua("TRB2",cArqTrb,"DTOS(D2_EMISSAO)+D2_DOC+D2_CLIENTE+D2_LOJA")
		Else
			IndRegua("TRB2",cArqTrb,"A1_VEND+D2_DOC+D2_CLIENTE+D2_LOJA+DTOS(D2_EMISSAO)")
		Endif
		
		dbselectarea("DES")
		dbgotop()
		do while ! eof ()
			//		ALERT("TRB2")
			//		ALERT(des -> d2_cliente)
			//		ALERT(des -> d2_cliente)
			cGrupo :=	FbuscaCpo("SA1",1,Xfilial("SA1")+des -> d2_cliente+des -> d2_loja, "A1_GRPVEN")
			cCodMot :=	FbuscaCpo("SF2",1,Xfilial("SF2")+bnf -> d2_cliente+bnf -> d2_loja + bnf -> d2_doc, "F2_CTRBONI")
			//_cDescMot := FbuscaCpo("SZR",1,Xfilial("SZR")+ cCodMot , "ZR_MOTIVO")
			_cDescMot := FbuscaCpo("SZR",2,Xfilial("SZR")+ bnf -> d2_cliente+bnf -> d2_loja + cCodMot , "ZR_MOTIVO")//AJUSTADO MATHEUS
			//	   ALERT(cGrupo)
			If cGrupo >= MV_PAR06 .and. cGrupo <= MV_PAR07
				//			alert('2')
				reclock("TRB2", .T. )
				a1_vend	  := des -> a1_vend
				a3_nome	  := des -> a3_nome
				d2_cliente := des -> d2_cliente
				d2_loja    := des -> d2_loja
				d2_emissao := des -> d2_emissao
				d2_doc     := des -> d2_doc
				total      := des -> total
				litros     := des -> litros
				Motivo     := _cDescMot
				desconto   := des -> descon
				CEP        := des -> a1_cep
				CNPJ       := des -> a1_cgc
				A1_KNVPOTE := des -> A1_KNVPOTE
				msunlock("TRB2")
			Endif
			dbselectarea("DES")
			dbskip()
		enddo
		
	endif
	
	
	// --------------------------------------
	
	cabec1 := "NOTA FISCAL EMISSAO CODIGO CEP CNPJ       CLIENTE                                           TOTAL            MOTIVO     "
	cabec2 := ""
	_vez   := 1
	_vend  :=" "
	_ent   :=0
	// inicio da impressao
	if mv_par05 == 1 .or. mv_par05 == 3
	 	//20181129
		cLin := "NOTA FISCAL;EMISSAO;CODIGO;CEP;CNPJ;POTENCIAL;CLIENTE;TOTAL;MOTIVO" + ENTER
	
		_totcli := 0
		_totlit := 0
		
		_totvcli := 0
		_totvlit := 0
		
		_litdia1 := 0
		_litdia2 := 0
		
		dbselectarea("TRB1")
		dbgotop()
		setregua(lastrec())
		do while ! eof ()
			incregua()
			
			if li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			endif
			
			if _vez == 1
				@ li, 000 psay "Bonificacoes"
				li++
				li++
				_vez := 2
				If mv_par09 == 1
					cLin += "Bonificacoes" + ENTER 
				EndIf
			endif
			
			If mv_par08 == 2
				if _vend<> a1_vend
					_vend:=a1_vend
					
					if _ent=1
						li++
						@ li, 036 psay "  Total Vendedor ------------>"
						@ li, 095 psay _totvcli picture "@E 999,999.99"
						li++
						@ li, 036 psay "  Total Vendedor Litros ----->"
						@ li, 095 psay _totvlit picture "@E 999,999.99"
						_totvcli:=0
						_totvlit:=0
						
						//20181129
						If mv_par09 == 1
							cLin += "Total Vendedor" + CValToChar(_totvcli) + ENTER
							cLin += "Total Vendedor Litros" + CValToChar(_totvlit) + ENTER
						EndIf		
												
					endif
					_ent:=1
					
					li++
					li++
					@ li, 000 psay a1_vend
					@ li, 015 psay a3_nome
					
					//20181129
					If mv_par09 == 1
						cLin += a1_vend + ENTER
						cLin += a3_nome + ENTER
					EndIf				
								
					li++
					li++
				endif
			Endif
			
			_cliente := fBuscaCpo("SA1",1,xFilial("SA1")+d2_cliente+d2_loja, "A1_NOME")
			
			@ li, 000 psay d2_doc
			@ li, 010 psay d2_emissao
			@ li, 021 psay d2_cliente
			@ li, 028 psay Alltrim(CEP)  //20150827
			@ li, 038 psay Alltrim(CNPJ) //27082015
			@ li, 053 psay left(A1_KNVPOTE+"-"+_cliente,40)
			@ li, 095 psay total picture "@E 999,999.99"
			//@ li, 093 psay litros picture "@E 999,999.99"
			@ li, 110 psay Motivo
			
			//20181129
			If mv_par09 == 1
				cLin += d2_doc + ";" 
				cLin += DToC(d2_emissao) + ";"
				cLin += d2_cliente + ";"
				cLin += Alltrim(CEP) + ";"
				cLin += Alltrim(CNPJ) + ";"
				cLin += AllTrim(A1_KNVPOTE) + ";" 
				cLin += AllTrim(_cliente) + ";"
				cLin += CValToChar(total) + ";"
				cLin += Motivo + ";" + ENTER		
			EndIf
			
			_totvcli := _totvcli + total
			_totvlit := _totvlit + litros
			
			_totcli := _totcli + total
			_totlit := _totlit + litros
			
			li++
			
			dbselectarea("TRB1")
			dbskip()
			
		enddo
		
		if mv_par08 ==2
			li++
			@ li, 036 psay "  Total Vendedor ------------>"
			@ li, 095 psay _totvcli picture "@E 999,999.99"
			li++
			@ li, 036 psay "  Total Vendedor Litros ----->"
			@ li, 095 psay _totvlit picture "@E 999,999.99"
			
			//20181129
			If mv_par09 == 1
				cLin += "Total Vendedor " + CValToChar(_totvcli) + ENTER
				cLin += "Total Vendedor Litros " + CValToChar(_totvlit) + ENTER
			EndIf			
		Endif
		li++
		li++
		li++
		@ li, 036 psay "** Total  ----------->"
		@ li, 095 psay _totcli picture "@E 999,999.99"
		li++
		@ li, 036 psay "** Total Litros ----->"
		@ li, 095 psay _totlit picture "@E 999,999.99"
		//endif
		
		//20181129
		If mv_par09 == 1
			cLin += "Total " + CValToChar(_totcli) + ENTER
			cLin += "Total Litros " + CValToChar(_totlit) + ENTER
		EndIf			
		
		DbSelectArea("BNF")
		dbCloseArea()
		
		DbSelectArea("TRB1")
		dbCloseArea()
		
	endif
	
	cabec1 := "NOTA FISCAL EMISSAO CODIGO CEP CNPJ       CLIENTE                                           TOTAL            DESCONTO     "
	_vend:=""
	_ent:=0
	if mv_par05 == 2 .or. mv_par05 == 3
		//20181129
		cLin := "NOTA FISCAL;EMISSAO;CODIGO;CEP;CNPJ;POTENCIAL;CLIENTE;TOTAL;DESCONTO" + ENTER
		
		li  :=80
		_vez:=1
		
		_totcli := 0
		_totlit := 0
		_totdes  := 0 
		
		_totvcli := 0
		_totvlit := 0
		_totvdes := 0 
		
		dbselectarea("TRB2")
		dbgotop()
		setregua(lastrec())
		do while ! eof ()
			incregua()
			if li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			endif
			
			if _vez == 1
				@ li, 000 psay "Descontos Concedidos"
				li++
				li++
				_vez := 2
			endif
			
			if mv_par08 == 2
				if _vend<> a1_vend
					_vend:=a1_vend
					
					if _ent=1
						li++
						@ li, 036 psay "  Total Vendedor ------------>"
						@ li, 095 psay _totvcli picture "@E 999,999.99"
						@ li, 110 psay _totvdes picture "@E 999,999.99"
						li++
						@ li, 036 psay "  Total Litros Vendedor ----->"
						@ li, 095 psay _totvlit picture "@E 999,999.99"
						_totvcli:=0
						_totvlit:=0
						_totvdes:=0
					endif
					_ent:=1
					
					li++
					li++
					@ li, 000 psay a1_vend
					@ li, 015 psay a3_nome
					li++
					li++
				endif
			Endif
			_cliente := fBuscaCpo("SA1",1,xFilial("SA1")+d2_cliente+d2_loja, "A1_NOME")
			
			
		
			
			@ li, 000 psay d2_doc
			@ li, 010 psay d2_emissao
			@ li, 021 psay d2_cliente
			@ li, 028 psay CEP  //20150827
			@ li, 038 psay CNPJ //27082015
			@ li, 053 psay left(A1_KNVPOTE+"-"+_cliente,40)
			@ li, 095 psay total picture "@E 999,999.99"
			//@ li, 093 psay litros picture "@E 999,999.99"
			@ li, 110 psay desconto picture "@E 999,999.99"
			@ li, 130 psay Motivo
			
			//20181129
			If mv_par09 == 1
				cLin += d2_doc + ";" 
				cLin += DToC(d2_emissao) + ";"
				cLin += d2_cliente + ";"
				cLin += CEP + ";"
				cLin += CNPJ + ";"
				cLin += AllTrim(A1_KNVPOTE) + ";" 
				cLin += AllTrim(_cliente) + ";"
				cLin += CValToChar(total) + ";"
				cLin += CValToChar(desconto) + ";"
				cLin += Motivo + ";" + ENTER	
			EndIf			
			
			/*@ li, 000 psay d2_doc
			@ li, 015 psay d2_emissao
			@ li, 027 psay d2_cliente
			@ li, 036 psay left(a1_kpoten1+"-"+_cliente,40)
			@ li, 082 psay total picture "@E 999,999.99"
			@ li, 093 psay litros picture "@E 999,999.99"
			@ li, 110 psay Motivo*/
			li++
			
			_totvcli := _totvcli + total
			_totvlit := _totvlit + litros
			_totvdes := _totvdes + desconto
			
			_totcli := _totcli + total
			_totlit := _totlit + litros
			_totDes := _totDes + desconto
			
			dbselectarea("TRB2")
			dbskip()
			
		enddo
		
		//if mv_par01 == mv_par02
		If mv_par08  == 2
			li++
			@ li, 036 psay "  Total Vendedor ------------>"
			@ li, 095 psay _totvcli picture "@E 999,999.99"
			@ li, 110 psay _totvdes picture "@E 999,999.99"
			li++
			@ li, 036 psay "  Total Litros Vendedor ----->"
			@ li, 095 psay _totvlit picture "@E 999,999.99"
			
			//20181129
			If mv_par09 == 1
				cLin += "Total Vendedor " + CValToChar(_totvcli) + ENTER
				cLin += "Total Vendedor Litros " + CValToChar(_totvlit) + ENTER
			EndIf						
		Endif
		li++
		li++
		li++
		@ li, 036 psay "** Total ------------>"
		@ li, 095 psay _totcli picture "@E 999,999.99"
		@ li, 110 psay _totdes picture "@E 999,999.99"
		li++
		@ li, 036 psay "** Total Litros ----->"
		@ li, 095 psay _totlit picture "@E 999,999.99"
		//endif
		
		//20181129
		If mv_par09 == 1
			cLin += "Total " + CValToChar(_totcli) + ENTER
			cLin += "Total Litros " + CValToChar(_totlit) + ENTER
		EndIf			
		
		DbSelectArea("DES")
		dbCloseArea()
		
		DbSelectArea("TRB2")
		dbCloseArea()
		
	endif
	
	//20181129
	If mv_par09 == 1
		MemoWrite(cDiretorio, cLin) 
	EndIf	
	
	Set Device To Screen
	Set Printer To
	
	If ( aReturn[5] = 1 )
		dbCommitAll()
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
	
	
return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
	
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0
	
	_aRegs = {}
	
	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(_aRegs,{cPerg,"01","Cliente  De        ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(_aRegs,{cPerg,"02","Cliente Ate        ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(_aRegs,{cPerg,"03","Periodo  De        ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"04","Periodo Ate        ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"05","Selecionar         ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Bonificacao","","","","","Descontos","","","","","Ambos","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"06","Grupo de           ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
	AADD(_aRegs,{cPerg,"07","Grupo Ate          ?","","","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
	AADD(_aRegs,{cPerg,"08","Ordem              ?","","","mv_ch8","N",01,0,0,"C","","mv_par08","Data","","","","","Vendedor","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"09","Gera Excel			?","","","mv_ch8","N",01,0,0,"C","","mv_par09","Sim","","","","","Não","","","","","","","","","","","","","","","","","","","",""})
	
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
