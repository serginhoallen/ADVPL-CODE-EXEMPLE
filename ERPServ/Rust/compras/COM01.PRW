#include "rwmake.ch"      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   COM01  ³ Autor ³ Adaptado-Luis Zanardo ³ Data ³ 05.05.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fun‡…o    ³   COM01  ³Alterad³Paulo Cesar T Oliveira ³ Data ³ 06.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao das Solicitacoes de Compras                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM01()      

SetPrvt("CSAVCUR1,CSAVROW1,CSAVCOL1,CSAVCOR1,CSAVSCR1,CBTXT")
SetPrvt("CBCONT,CABEC1,CABEC2,NCOL,NCONTADOR,WNREL")
SetPrvt("TAMANHO,J,CCODALTER,CDESC1,CDESC2,CDESC3")
SetPrvt("AMESES,AORDEM,CMESES,NANO,NMES,CMES")
SetPrvt("CCAMPOS,CDESCRI,I,CPERG,ARETURN,ALINHA,CCOMPL")
SetPrvt("NOMEPROG,NLASTKEY,CSTRING,LIMITE,LI,M_PAG")
SetPrvt("TITULO,NTIPO,TREGS,M_MULT,P_ANT,P_ATU")
SetPrvt("P_CNT,M_SAV20,M_SAV7,WSCNUM,WCC,MV_PAR08")
SetPrvt("WNUM,WSOLIC,NK,C_CLIENTE")

c_cliente 	:= SM0->M0_NOMECOM
CbTxt    		:= " "
CbCont   	    := " "
cabec1         	:= " "
cabec2      	:= " "
nCol     		:= 0
nContador   	:= 0
wnrel    		:= 0
tamanho	    	:=" "
j				:=" "
cCodAlter	    :=" "
cDesc1		    :=oemtoansi("Solicitação de Compra de Materiais")
cDesc2		    :=""
cDesc3		    :=""
aMeses		    := {"Jan","Fev","Mar","Abr","Mai","Jun","Jul","Ago","Set","Out","Nov","Dez"}
aOrdem		    :={}
cMeses		    :=" "
nAno  			:= 0
nMes  			:= 0
cMes  			:=" "
cCampos 	    :=" "
cDescri 		:=" "
cCompl	    	:=" "
i				:=" "
cabec1		    :=" "
cabec2		    := ""
cPerg  		    :="MTR140"
aReturn 		:= { "Zebrado", 1,"Administracao", 1, 2, 1, "",0 }
aLinha			:= { }
nomeprog	    :="COM01"
nLastKey 	    := 0
cString  		:= "SC1"
Titulo          := OemToAnsi("Solicitação de Compra de Materiais")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a Integridade dos dados de Entrada                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    	    := SPACE(10)
cbcont   	    := 0
wnrel    	    := "COM01"
limite   	    := 115
li       		:= 80
m_pag           := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("MTR140",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01    Do Numero                                        ³
//³ mv_par02    Ate o Numero                                     ³
//³ mv_par03    Todas ou em Aberto                               ³
//³ mv_par04    A Partir da data de emissao                      ³
//³ mv_par05    Ate a data de emissao                            ³
//³ mv_par06    Do Item                                          ³
//³ mv_par07    Ate o Item                                       ³
//³ mv_par08    Campo Descricao do Produto.                      ³
//³ mv_par09    Imprime Empenhos ?                               ³
//³ mv_par14    Imprime Itens Zerados ?                          ³
//³ mv_par15    Imprime Req. Unica/Geral ?                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.)

SetDefault(aReturn,cString)

If LastKey() == 27 .Or. nLastKey == 27
	Return
Endif

nTipo := IIF(aReturn[4]==1,15,18)

tregs := RECCOUNT()
m_mult:=1
IF tregs>0
	m_mult:=70/tregs
ENDIF
p_ant:=4
p_atu:=4
p_cnt:=0

//RptStatus({|lEnd| R030ImpL(@lEnd,wnRel,cString,cMesAnoRef)},Titulo)
RptStatus({|| C110PC()},titulo)// Substituido pelo assistente de conversao do AP6 IDE em 11/12/02 ==>    RptStatus({|| Execute(C110PC)},titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa as Solicitacoes de Compra a serem impressas         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static function C110PC()

dbSelectArea("SC1")
Set SoftSeek On
Seek XFILIAL()+mv_par01
Set SoftSeek Off

dbSelectArea("SC1")
Seek XFILIAL()+mv_par01
While !EOF() .And. C1_FILIAL==XFILIAL() .And. C1_NUM>=mv_par01 .And. C1_NUM<=mv_par02
	
	p_cnt:=p_cnt+1
	p_atu := 3+INT(p_cnt*m_mult)
	If p_atu != p_ant
		p_ant := p_atu
		#IFNDEF WINDOWS
			RestScreen(23,0,24,79,m_sav7)
			RestScreen(23,p_atu,24,p_atu+3,m_sav20)
		#ENDIF
	EndIf
	
	dbSelectArea("SA5")
	dbSetOrder(2)
	Seek(XFILIAL()+SC1->C1_PRODUTO)
	WCC := SC1->C1_CC
	dbSelectArea("SB1")
	Seek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SB2")
	Seek(XFILIAL()+SC1->C1_PRODUTO+SC1->C1_LOCAL)
	dbSelectArea("SB3")
	Seek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SD4")
	Seek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SI3")
	Seek(XFILIAL()+SC1->C1_CC)
	dbSelectArea("SC1")
	dbSetOrder(1)
	Seek(XFILIAL()+SC1->C1_NUM+SC1->C1_ITEM)
	
	dbSelectArea("SA5")
	dbSetOrder(2)
	dbSelectArea("SB5")
	dbSetOrder(1)
	dbSeek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SB1")
	dbSeek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SB2")
	dbSeek(XFILIAL()+SC1->C1_PRODUTO+SC1->C1_LOCAL)
	dbSelectArea("SB3")
	dbSeek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SD4")
	dbSeek(XFILIAL()+SC1->C1_PRODUTO)
	dbSelectArea("SI3")
	dbSeek(XFILIAL()+SC1->C1_CC)
	
	cDescri := " "
	If Empty(mv_par08)
		cDescri := "B1_DESC"
	EndIf
	
	If AllTrim(mv_par08) == "C1_DESCRI"     // Impressao da Descricao do produto
		cDescri := SC1->C1_DESCRI            // do arquivo de Solicitacao.
	EndIf
	
	If AllTrim(mv_par08) == "B5_CEME"   //Descricao cientifica do Produto.
		dbSelectArea("SB5")
		dbSetOrder(1)
		dbSeek( XFILIAL()+SC1->C1_PRODUTO )
		If Found()
			cDescri := B5_CEME
		EndIf
	EndIf
	
	If Empty(cDescri)         // Impressao da descricao do Produto SB1.
		dbSelectArea("SB1")
		dbSeek( XFILIAL()+SC1->C1_PRODUTO )
		cDescri := SB1->B1_DESC
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra as que ja' tem pedido cadastrado                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If mv_par03 == 2
		If sc1->C1_QUJE == 0
			dbSkip()
			Loop
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra a data de emissao e os itens a serem impressos        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SC1")
	If C1_EMISSAO < mv_par04 .Or. C1_EMISSAO > mv_par05
		dbSkip()
		Loop
	EndIf
	
	If C1_ITEM < mv_par06 .Or. C1_ITEM > mv_par07
		dbSkip()
		Loop
	EndIf
	
	_obs := .f.
	
	If li > 55
		titulo += oemtoansi(" - Número: ")  + SC1->C1_NUM
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		li:= 6
		If SM0->M0_CODIGO == "01"
			DbSelectArea("SZ6")
			DbSetOrder(1)
			If DbSeek(xfilial("SZ6")+SC1->C1_NUM)
				_cProjeto := SZ6->Z6_PROJETO     // Cliente/Projeto
				_cLocentr := SZ6->Z6_LOCENTR     // Local de Entrega
				_dDtEntOb := dtoc(SZ6->Z6_DTENTOB)     // Data de Entrega dos Produtos na Obra
				_cTipVend := iif(SZ6->Z6_TIPVEND="1","RUST","RESINAR")  // Tipo da Venda (1=Rust,2=Resinar)
				_cTransp  := SZ6->Z6_TRANSP      // Transportadora
				_cTipoSC  := iif(SZ6->Z6_TIPOSC="T","TOTAL",iif(SZ6->Z6_TIPOSC="P","PARCIAL","ADICIONAL"))  // Tipo da SC (T=Total,P=Parcial,A=Adicional)
				_cObserv  := MSMM(SZ6->Z6_OBSERV,,,,3)    // Observacao
				_obs := .t.
				li++
				@ li,000 PSAY "Empresa Vendedora: "+_cTipVend
				@ li,050 PSAY "Tipo de Solic.Compra: "+_cTipoSC
				@ li,100 PSAY "Data de Entrega: "+_dDtEntOb
				li++
				@ li,000 PSAY "Obra/Projeto ....: "+_cProjeto
				li++
				@ li,000 PSAY "Local de Entrega : "+_cLocentr
				li++
				@ li,000 PSAY "Transportadora ..: "+_cTransp
				li++
	        Endif
		Endif
		li++        
		@ li,000 PSAY Replicate("*",132)   //4
		li++
		@ li,000 PSAY "Item    Codigo    Descrição                       UM      QTDE      CENTRO    DESCRICAO          Observações"   //1o.FORN      2o.FORN      3o.FORN"//5
		li++
		@ li,000 PSAY "        Produto                                                     CUSTO        C.C" //   |           |           |          |"//6
		li++
		@ li,000 PSAY Replicate("*",132)   //7
		li++
	Endif
	dbSelectArea("SC1")
	dbSetOrder(1)
	Seek(XFILIAL()+SC1->C1_NUM+SC1->C1_ITEM)
	//@ li,000 PSAY SC1->C1_NUM            Picture "999999"
	@ li,000 PSAY SC1->C1_ITEM           Picture "9999"
	@ li,006 PSAY alltrim(SC1->C1_PRODUTO)
	@ li,019 PSAY SubStr(cDescri,1,30)   //antes 20
	@ li,050 PSAY SC1->C1_UM
	@ li,052 PSAY SC1->C1_QUANT          Picture "9999,999.99"
	@ li,070 PSAY subs(SC1->C1_CC,1,10)
	@ li,077 PSAY SUBS(SI3->I3_DESC,1,10)
	//@ li,090 PSAY SUBS(SC1->C1_SOLICIT,1,9)
	@ li,089 PSAY SC1->C1_OBS
	li := li + 1
	
	WNUM := SC1->C1_NUM
	WSOLIC := SC1->C1_SOLICIT
	dbSelectArea("SC1")
	dbSkip()
	
	if li > 35 .or. eof() .OR. WNUM <> SC1->C1_NUM
		
		nk := 1
		if li < 35
			@ li,000 PSAY REPLICATE("-",132)
			li:=li+1
		endif
		While li<35
			@ li,000 PSAY "|"
			@ li,004 PSAY "|"
			@ li,020 PSAY "|"
			@ li,020 + nk PSAY "*"
			nk := IIf( nk == 32 , 1 , nk + 1 )
			@ li,052 PSAY "|"
			@ li,055 PSAY "|"
			@ li,069 PSAY "|"
			@ li,084 PSAY "|"
			@ li,101 PSAY "|"
			@ li,110 PSAY "|"
			@ li,131 PSAY "|"
			li := li + 1
		End
		/*
		@ li,000 PSAY REPLICATE("-",136)
		li:=li+1
		@ li,000 PSAY "|  C O N C O R R E N C I A S  | PRECO UNIT. | IPI  | COND.PGTO  | DT COTADO |  ENTREGA |    TELEFONE   |  VALOR   | CONTATO            |"
		li:=li+1
		@ li,000 PSAY "|-----------------------------|-------------|------|------------|-----------|----------|---------------|----------|--------------------|"
		For j :=1 To 3
			li:=li+1
			@ li,000 PSAY "|                             |             |      |            |           |          |               |          |                    |"
			li:=li+1
			@ li,000 PSAY "|-----------------------------|-------------|------|------------|-----------|----------|---------------|----------|--------------------|"
		Next j
		*/
		//observ()
		
		dbSelectArea("SC1")
		@ li,000 PSAY REPLICATE("-",132)
		li:=li+1
		@ li,000 PSAY "|               REQUISITANTE                  |                  COMPRADOR                 |                                       |"
		li:=li+1
		@ li,000 PSAY "|                                             |                                            |                                       |"
		li:=li+1
		@ li,000 PSAY "|   ---------------------------------------   |   --------------------------------------   |                                       |"
		li:=li+1
		@ li,000 PSAY "|"
		@ li,016 PSAY WSOLIC
		@ li,046 PSAY "|                                            |                                       |"
		li:=li+1
		@ li,000 PSAY REPLICATE("-",132)
		If _obs
			li := li + 2
			@ li,000 PSAY OEMTOANSI("Observações: ")
			li:=li+1
			@ li,000 PSAY OEMTOANSI("-----------")
			li := li + 2   
			For _ni := 1 to MlCount(_cObserv,130)
				_cLine := Memoline(_cObserv,130,_ni,,.T.)
				@ li,000 PSAY _cLine
				li++
			Next _ni
		Endif
		li:=80
	endif
End

//endif
@ 00 , 00 PSAY " "
Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	Commit
	OurSpool(wnrel)
Endif

FT_PFLUSH()
return
