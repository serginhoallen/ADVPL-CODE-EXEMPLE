#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_RELIND³ Autor ³ Eleandro Casagrande   ³ Data ³ Jan/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de indenizacoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


User Function ML_RELIND()

cPerg := Padr("RELIND",Len(SX1->X1_GRUPO))

ValidPerg()
Pergunte(cPerg,.F.)

lAbortPrint := .F.
lEnd    := .f.
aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
li      := 80
m_pag   := 1
cString	:= "SZD"
cDesc1	:= "Este programa tem como objetivo, demonstrar as"
cDesc2   := "indenizacoes pagas."
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "ML_RELIND"
wnrel	   := nomeprog
nLastKey := 0
titulo   := "Relatorio de Indenizacoes Pagas.  "  
titulo   += "Pagamento: " + DTOC(mv_par03) +" ate " + DTOC(mv_par04)
cCancel  := "***** CANCELADO PELO OPERADOR *****"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01              Vendedor de                           ³
//³ mv_par02              Vendedor ate                          ³
//³ mv_par03              Dt.Pagto de                           ³
//³ mv_par04              Dt.Pagto ate                          ³
//³ mv_par05              Seleciona Analitico/Sintetico         ³
//³ mv_par06              Motivo de                             ³
//³ mv_par07              Motivo ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|| RptDetail() })

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_RELIND ºAutor  ³Microsiga           º Data ³  08/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()

cbcont:=0
cbtxt:= space(10)


if mv_par05 == 1
	// analitico
	cabec1 := " Cliente    Nome do cliente                          Dt.Inden.    Dt.Pgto      Nt.Fiscal     Valor indenizado    Motivo   Qtd itens"
	cabec2 := ""
	//cabec2   := "Pagamento: " + DTOC(mv_par03) +" ate " + DTOC(mv_par04)
else
	// sintetico
	cabec1 := " Vendedor                                            Valor indenizado                                                          "
	cabec2 := ""

endif

//          1  		  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

li:=155
m_pag:=1


if mv_par05 == 1
	// Analitico
	
	cQuery := "SELECT A3.A3_COD, A3.A3_NOME, ZD.ZD_CLIENTE, ZD.ZD_LOJA, ZD.ZD_NOMCLI, ZD.ZD_DATA, ZD.ZD_DTPGIND, " 
	cQuery := cQuery + " ZD.ZD_NUMNF, ZD.ZD_VALOR, ZB.ZB_MOTIND, ZB.ZB_CODIGO, ZD_TIPO, ZD_TIPOPES, ZD_CPF, ZD_AGENCIA, ZD_CONTA, ZD_BCO, ZD_NUMNF, ZD_EMINF "
	cQuery := cQuery + " FROM "
	cQuery := cQuery + RetSqlName("SA3") + " A3, "
	cQuery := cQuery + RetSqlName("SZD") + " ZD, "
	cQuery := cQuery + RetSqlName("SZB") + " ZB, "
	cQuery := cQuery + RetSqlName("SA1") + " A1 "
	cQuery := cQuery + " WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	cQuery := cQuery + "   AND ZD.ZD_FILIAL  = '"+XFILIAL("SZD")+"' "
	cQuery := cQuery + "   AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
	cQuery := cQuery + "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	cQuery := cQuery + "   AND A3.D_E_L_E_T_ = ' ' "
	cQuery := cQuery + "   AND ZD.D_E_L_E_T_ = ' ' "
	cQuery := cQuery + "   AND ZB.D_E_L_E_T_ = ' ' "
	cQuery := cQuery + "   AND A1.D_E_L_E_T_ = ' ' "
	cQuery := cQuery + "   AND A1.A1_COD     = ZD.ZD_CLIENTE "
	cQuery := cQuery + "   AND A1.A1_LOJA    = ZD.ZD_LOJA "
	cQuery := cQuery + "   AND A1.A1_VEND    = A3.A3_COD "
	cQuery := cQuery + "   AND ZB.ZB_CODIGO  = ZD.ZD_CODIGO "
	cQuery := cQuery + "   AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cQuery := cQuery + "   AND A1.A1_GRPVEN BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
	cQuery := cQuery + "   AND ZD.ZD_VALOR BETWEEN "+cvaltochar(mv_par10)+" AND "+cvaltochar(mv_par11) 
	cQuery := cQuery + "   AND ZD.ZD_DTPGIND BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	//motivo da indenização foi alterada para os itens da indenização
	//cQuery := cQuery + "   AND ZB.ZB_MOTIND  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	cQuery := cQuery + "         AND EXISTS (SELECT ZC_MOTIND FROM  " + RetSqlName("SZC") + " SZC "
	cQuery := cQuery + "   					where SZC.D_E_L_E_T_ = ' ' "
	cQuery := cQuery + "   					AND SZC.ZC_CODIGO = ZB.ZB_CODIGO "
	cQuery := cQuery + "   					AND SZC.ZC_MOTIND  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' ) "

	If mv_par12 == 2
		cQuery := cQuery + "         AND EXISTS (SELECT F2_DOC FROM  " + RetSqlName("SF2") + " SF2 "
		cQuery := cQuery + "   					where SF2.D_E_L_E_T_ = ' ' "
		cQuery := cQuery + "   					AND SF2.F2_DOC = ZD.ZD_NUMNF "
		cQuery := cQuery + "   					AND SF2.F2_SERIE = ZD.ZD_SERNF) "
	ENDIF

	cQuery := cQuery + " ORDER BY A3.A3_COD, ZD.ZD_NOMCLI,ZD_DTPGIND "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"IND",.f.,.f.)
	
	
	TCSetField("IND","ZD_DATA","D")
	TCSetField("IND","ZD_DTPGIND","D")
	
	// inicio da impressao dos dados
	_cVende := "######"
	_ntVend := 0
	_ntGera := 0
	_nGQtd  := 0
	
	
	dbselectarea("IND")
	dbgotop()
	setregua(lastrec())
	
	do while ! eof()
		
		incregua()
		
		if li >= 60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		endif
		
		if _cVende <> ind -> a3_cod
			li++
			@ li, 001 psay "Vendedor: "+ind -> a3_cod + "-" + ind -> a3_nome
			li++
			_cVende := ind -> a3_cod
		endif
		
		@ li, 001 psay ind -> zd_cliente + "-" + ind -> zd_loja   picture "@!"
		@ li, 011 psay ind -> zd_nomcli                           picture "@!"
		@ li, 052 psay ind -> zd_data                             picture "99/99/99"
		@ li, 065 psay ind -> zd_dtpgind                          picture "99/99/99"
		@ li, 080 psay ind -> zd_numnf                            picture "@!"
		@ li, 095 psay ind -> zd_valor                            picture "999,999.99"
		//@ li, 112 psay ind -> zb_motind                           picture "@!"
		
		_tQuant := 0
		_cMotivos := ""
		dbselectarea("SZC")
		dbsetorder(1)
		dbseek(xFilial("SZC") + ind -> zb_codigo )
		do while ! eof () .and. xFilial("SZC") + ind -> zb_codigo == ZC_FILIAL + ZC_CODIGO
			_tQuant := _tQuant + szc -> zc_quant
			If !SZC->ZC_MOTIND $ _cMotivos
				_cMotivos += SZC->ZC_MOTIND+"/"
			Endif
			dbskip()
		enddo
		
		If !Empty(_cMotivos)
			_cMotivos := Substr(_cMotivos,1,Len(_cMotivos)-1)
		Endif
		@ li, 110 psay _cMotivos                         picture "@!"
		@ li, 120 psay _tQuant  picture "99999"
		
		//20150813 - mostra valores da conta onde foi feito o deposito
		If !Empty(ind->ZD_BCO)
			//ZD_TIPO, ZD_TIPODES, ZD_CPF, ZD_AGENCIA, ZD_CONTA, ZD_BCO
			li++	
			@ li, 011 psay "CNPJ: "+ ind -> ZD_CPF +"   "+ ;
					 Alltrim( ind -> ZD_BCO) + " Ag: "+ ind -> ZD_AGENCIA +;
					 " Conta: "+ ind -> ZD_CONTA 
		Endif
		
		
		
		li++
		_nTVend := _nTVend + ind -> zd_valor
		_nTGera := _nTGera + ind -> zd_valor
		_nGQtd  := _nGQtd  + _tQuant
		
		
		dbselectarea("IND")
		dbskip()
		
		if _cVende <> ind -> a3_cod
			li++
			@ li, 065 psay "Total ->"
			@ li, 095 psay _nTVend  picture "999,999.99"
			_nTVend := 0
			if ! eof ()
				li:=80
			endif
		endif
		
	enddo
	
	li++
	li++
	@ li, 065 psay "Total geral ->"
	@ li, 095 psay _nTGera  picture "999,999.99"
	@ li, 120 psay _nGQtd   picture "99999"
	
	
else
	
	// sintetico
	
	cQuery := "SELECT A3.A3_COD, A3.A3_NOME, SUM(ZD.ZD_VALOR) AS VLRIND "
	cQuery := cQuery + " FROM "
	cQuery := cQuery + RetSqlName("SA3") + " A3, "
	cQuery := cQuery + RetSqlName("SZD") + " ZD, "
	cQuery := cQuery + RetSqlName("SZB") + " ZB, "
	cQuery := cQuery + RetSqlName("SA1") + " A1 "
	cQuery := cQuery + " WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	cQuery := cQuery + "   AND ZD.ZD_FILIAL  = '"+XFILIAL("SZD")+"' "
	cQuery := cQuery + "   AND ZB.ZB_FILIAL  = '"+XFILIAL("SZB")+"' "
	cQuery := cQuery + "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	cQuery := cQuery + "   AND A3.D_E_L_E_T_ = '' "
	cQuery := cQuery + "   AND ZD.D_E_L_E_T_ = '' "
	cQuery := cQuery + "   AND ZB.D_E_L_E_T_ = '' "
	cQuery := cQuery + "   AND A1.D_E_L_E_T_ = '' "
	cQuery := cQuery + "   AND A1.A1_COD     = ZD.ZD_CLIENTE "
	cQuery := cQuery + "   AND A1.A1_LOJA    = ZD.ZD_LOJA "
	cQuery := cQuery + "   AND A1.A1_VEND    = A3.A3_COD "
	cQuery := cQuery + "   AND ZB.ZB_CODIGO  = ZD.ZD_CODIGO "
	cQuery := cQuery + "   AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cQuery := cQuery + "   AND A1.A1_GRPVEN BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
	cQuery := cQuery + "   AND ZD.ZD_VALOR BETWEEN "+cvaltochar(mv_par10)+" AND "+cvaltochar(mv_par11) 	
	cQuery := cQuery + "   AND ZD.ZD_DTPGIND BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
	//motivo da indenização foi alterada para os itens da indenização
	//cQuery := cQuery + "   AND ZB.ZB_MOTIND  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' "
	cQuery := cQuery + "         AND EXISTS (SELECT ZC_MOTIND FROM  " + RetSqlName("SZC") + " SZC "
	cQuery := cQuery + "   					where SZC.D_E_L_E_T_ = ' ' "
	cQuery := cQuery + "   					AND SZC.ZC_CODIGO = ZB.ZB_CODIGO "
	cQuery := cQuery + "   					AND SZC.ZC_MOTIND  BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' ) "

	If mv_par12 == 2
		cQuery := cQuery + "         AND EXISTS (SELECT F2_DOC FROM  " + RetSqlName("SF2") + " SF2 "
		cQuery := cQuery + "   					where SF2.D_E_L_E_T_ = ' ' "
		cQuery := cQuery + "   					AND SF2.F2_DOC = ZD.ZD_NUMNF "
		cQuery := cQuery + "   					AND SF2.F2_SERIE = ZD.ZD_SERNF) "
	ENDIF

	cQuery := cQuery + " GROUP BY A3.A3_COD, A3.A3_NOME "
	cQuery := cQuery + " ORDER BY A3.A3_COD, A3.A3_NOME "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"IND",.f.,.f.)
	
	// inicio da impressao dos dados
	_nTotal := 0
	dbselectarea("IND")
	dbgotop()
	setregua(lastrec())
	
	do while ! eof()
		
		incregua()
		
		if li >= 60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		endif
		
		@ li, 001 psay ind -> a3_cod
		@ li, 008 psay ind -> a3_nome    picture "@!"
		@ li, 056 psay ind -> vlrind     picture "@E 999,999.99"
		li++
		
		_nTotal := _nTotal + ind -> vlrind
		
		dbskip()
		
	enddo
	
	li++
	
	@ li, 036 psay "Total -->"
	@ li, 056 psay _nTotal picture "@E 999,999.99"
	
	
endif


if ( li != 80 )
	roda(cbcont,cbtxt,tamanho)
endif

dbselectarea("IND")
dbclosearea()

if ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
endif

ms_flush()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_RELIND ºAutor  ³Microsiga           º Data ³  02/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg ()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(_aRegs,{cPerg,"01","Vendedor de        ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(_aRegs,{cPerg,"02","Vendedor ate       ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(_aRegs,{cPerg,"03","Dt.Pagto de        ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{cPerg,"04","Dt.Pagto ate       ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{cPerg,"05","Selecione          ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{cPerg,"06","Motivo indeniz de  ?","","","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SZ4",""})
AADD(_aRegs,{cPerg,"07","Motivo indeniz ate ?","","","mv_ch7","C",03,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SZ4",""})
AADD(_aRegs,{cPerg,"08","Grupo Clientes de  ?","","","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
AADD(_aRegs,{cPerg,"09","Grupo Clientes ate ?","","","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
AADD(_aRegs,{cPerg,"10","Valor Inicial ?","","","mv_chA","N",06,0,0,"C","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{cPerg,"11","Valor Final   ?","","","mv_chB","N",06,0,0,"C","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{cPerg,"12","Selecione          ?","","","mv_chC","N",01,0,0,"C","","mv_par12","Todas Notas","","","","","Nf c/ Desconto","","","","","","","","","","","","","","","","","","","",""})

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
