#INCLUDE "PROTHEUS.CH"
#INCLUDE "AVPRINT.CH"
#INCLUDE "FONT.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER901   ºAutor  ³Rogerio Aparecido   º Data ³  01/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio - Certificado de Analises - RESINAR               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Resinar Materiais Compostos                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function QIER901()

Private oPrn		:= NIL
Private oFont1		:= NIL
Private oFont2		:= NIL
Private oFont3		:= NIL
Private oFont4		:= NIL
Private cTitulo 	:= "Certificado de Análises"
Private cRodape		:= Space(250)
Private cPerg		:= "QER901"
Private cQuery		:= ""			// QUERY DA ENTRADA (TABELA QEK)
Private cQuery1		:= ""		// QUERY DOS ENSAIOS (TABELA QER + QES + QEQ)
Private cTrab		:= ""
Private cTrab1		:= ""
Private cCerQua		:= ""
Private _cNotaFiscal:= ""  	//INCLUIDO POR ROBSON WILLIAM EM 18/11/05
Private cFornec		:= ""
Private cDescFor	:= ""
Private cLjForn		:= ""
Private cProdut		:= ""
Private cRevi		:= ""
Private cDescProd	:= ""
Private cLote		:= ""
Private cLoteForn   := ""
Private cDtFabric	:= ""
Private cDtValida	:= ""
Private cDtEntr     := ""
Private cProduto    := ""
Private aEnsaios	:= {}
Private aMedicoes	:= {}
Private cComenta	:= ""
Private cObserva	:= ""
Private cDtEmissao	:= ""
Private cInfArinos	:= ""
Private nMrg		:= 0080
Private nEnsaios	:= 0
Private nAltEns		:= 0570
Private aArea		:= GetArea()
Private cLab        := ""

DEFINE FONT oFont1 NAME "Arial" BOLD SIZE 0,20 OF oPrn
DEFINE FONT oFont2 NAME "Arial" BOLD SIZE 0,10 OF oPrn
DEFINE FONT oFont3 NAME "Arial" SIZE 0,7 OF oPrn
DEFINE FONT oFont4 NAME "Tahoma" SIZE 0,8 OF oPrn

If SM0->M0_CODIGO = "01"    
	MsgBox("Esta empresa não possui Certificado de Analise !","A T E N C A O","ALERT")
ELSEIF SM0->M0_CODIGO = "02" 
	AjustaSX1()

	If Upper(AllTrim(FunName())) == "QIER901" 	// VERIFICA SE O RELATORIO ESTA SENDO CHAMADO ATRAVES
		oPrn := TMSPrinter():New(cTitulo)			// SERAO PASSADOS ATRAVES DO PONTO DE ENTRADA.
		oPrn:SetPortrait()
		U_QIER901E()
		//	oPrn:Preview()
	Else
		oPrn := TMSPrinter():New(cTitulo)
		oPrn:SetPortrait()
		U_QIER901E()
		//	oPrn:Preview()
	EndIf
ELSEIF SM0->M0_CODIGO == "03" .OR. SM0->M0_CODIGO == "04" .OR. SM0->M0_CODIGO == "05"
	MsgBox("Este Certificado é especifico para a empresa Resinar !","A T E N C A O","ALERT")
ENDIF

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER901E	ºAutor  ³Marcio Dias         º Data ³  02/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona as tabelas e grava nas variaveis conforme parame- º±±
±±º          ³tros passados pelo usuario via Pergunte()                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Arinos                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function QIER901E
Private aEnsaios	:= {}
Private cLie		:= ""
Private cLse		:= ""
Private aArea		:= GetArea()
Private cLab        := ""

Private cFabr 		:= ""
Private _cObs 		:= ""

Pergunte("QER901")

// apontar o lote em Z2, apontar Z1 e alimentar o array de ensaios
dbselectarea("SZ2")
dbsetorder(2)
if !(dbseek(xfilial("SZ2")+mv_par01))
	msgalert("Lote Nao Encontrado "+mv_par01)
	return
endif

sc2->(dbsetorder(9))
sc2->(dbseek(xfilial("SC2")+SZ2->(Z2_NUM+Z2_ITEM+Z2_PRODUTO)))

// informacoes da tabela SZ1 = valores validos por produto
// informacoes da tabela SZ2 = valores obtidos por lote de produto

resultadoparc := 0
resultado := 3
descricao := ""
dbselectarea("SZ1")
if dbseek(xfilial("SZ1")+sz2->z2_produto)
	sb1->(dbseek(xfilial("SB1")+sz2->z2_produto))
	descricao := sb1->b1_desc
	while sz1->z1_codpro == sz2->z2_produto
		CpoAtual := "Z2_"+ALLTRIM(Z1_CODMET)
		dbselectarea("SZ2")
		sx5->(dbseek(xfilial("SX5")+"ZM"+ALLTRIM(sz1->Z1_CODMET)))
		if alltrim(sz1->Z1_CODMET) $ "MR007"
			aAdd(aEnsaios,{sx5->x5_DESCri,"M",(&(CpoAtual)),,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
		else
			/*
			// GEORGE 14/02/2011
			Do case
			case sz1->Z1_CODPRO = '90.04.952' .and. (sz1->Z1_CODMET = 'MR003' .OR. sz1->Z1_CODMET = 'MR004')
			exit
			case sz1->Z1_CODPRO = '90.04.960' .AND. (sz1->Z1_CODMET = 'MR003' .OR. sz1->Z1_CODMET = 'MR004')
			exit
			OTHERWISE
			aAdd(aEnsaios,{sx5->x5_DESCri,"M",str(&(CpoAtual)),,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
			Endcase
			*/
			aAdd(aEnsaios,{sx5->x5_DESCri,"M",str(&(CpoAtual)),,ALLTRIM(sz1->Z1_CODMET),sz1->z1_um,,sz1->z1_MI,sz1->z1_MF})
		endif
		dbselectarea("SZ1")
		dbskip()
	end
endif

//
RestArea(aArea)
Imprime()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Imprime   ºAutor  ³Marcio Dias         º Data ³  02/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desenha o relatorio e imprime o valor contido nas variaveis º±±
±±º          ³e no array de ensaios / medicoes                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Especifico Arinos                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Imprime()

oPrn:StartPage()

// DESENHA A MOLDURA DA PAGINA
oPrn:Line(nMrg,nMrg,nMrg,2300) // LINHA HORIZONTAL DE CIMA
oPrn:Line(nMrg,nMrg,3100,nMrg) // LINHA VERTICAL DA ESQUERDA
//oPrn:Line(3200,nMrg,3100,2300) // LINHA HORIZONTAL DE BAIXO
//oPrn:Line(nMrg,2300,3200,2300) // LINHA VERTICAL DA DIREITA
oPrn:Line(nMrg,2300,3100,2300) // LINHA VERTICAL DA DIREITA

// DESENHA O CABECALHO DO RELATORIO

oPrn:SayBitmap(0100,0200,"resinar.bmp",0300,0200)

oPrn:Say(0100,0800,"Certificado de Análises"	,oFont1)
oPrn:Say(0100,1900,"Nº " +substr(sz2->z2_lote,3,6) ,oFont2)
//oPrn:Say(0200,1900,"N.F.:" 					,oFont2)
oPrn:Say(0320,0100,"Produto: "+sz2->z2_produto+ " - "+ descricao ,oFont2)
//oPrn:Say(0320,1550,"Qtd.: "+ str(sc2->c2_quant,10,2) +" "+sb1->b1_um,oFont2)    //1400  GSR 10/02/15
oPrn:Say(0320,1550,"Qtd.: "+ str(sc2->C2_QUJE,10,2) +" "+sb1->b1_um,oFont2)    //1400  GSR 10/02/15
oPrn:Say(0320,1950,"Lote: "+ sz2->z2_lote,oFont2)                               //1800 

oPrn:Line(0380,nMrg,0380,2300)

montdata := substr(sz2->z2_lote,13,1)
montdata += substr(sz2->z2_lote,12,1)
montdata += "/"
montdata += substr(sz2->z2_lote,11,1)
montdata += substr(sz2->z2_lote,10,1)
montdata += "/"
montdata += substr(sz2->z2_lote,02,1)
montdata += substr(sz2->z2_lote,01,1)

oPrn:Say(0400,0100,"Data de Fabricação: "+montdata	,oFont2) // montar a data a partir do numero do lote
oPrn:Say(0400,1000,"Prazo de Validade: " +Dtoc(Ctod(montdata)+SB1->B1_PRVALID) 		,oFont2) // pegar do campo do z2 ou do cadastro do produto
oPrn:Say(0400,1700,"Prazo de Revalidacao: " +Dtoc(SZ2->Z2_XVALID) 	,oFont2) // pegar do campo do z2 


//         ALT  DIST ALT  DIST  LINHA DUPLA DO INICIO DO CABEC. DAS ANALISES
oPrn:Line(0460,nMrg,0460,2300)
oPrn:Line(0470,nMrg,0470,2300)

// IMPRESSAO DAS DESCRICOES DAS CAIXAS NO CABECALHO
oPrn:Say(0490,0180,"Análises / Unidade"								,oFont2)
oPrn:Say(0490,1100,"Resultados"										,oFont2)
//oPrn:Say(0490,1000,"Valor Informado"								,oFont2)
oPrn:Say(0470,1570,"Especificação"									,oFont2)
oPrn:Say(0520,1500,"Mín."											,oFont2)
oPrn:Say(0520,1780,"Máx."											,oFont2)
//oPrn:Say(0520,1830,"Nominal"										,oFont2)
oPrn:Say(0490,2080,"Método"											,oFont2)

//         ALT  DIST ALT  DIST  LINHAS VERTICAIS DO CABEC. DAS ANALISES
oPrn:Line(0470,1000,0570,1000)
//oPrn:Line(0470,0900,0570,0900)
oPrn:Line(0470,1400,0570,1400)
oPrn:Line(0470,2000,0570,2000)

//         ALT  DIST ALT  DIST  LINHA HORIZ. DO CABEC. DA ESPECIFICACAO
oPrn:Line(0520,1400,0520,2000)

//         ALT  DIST ALT  DIST  LINHAS HORIZ. DO CABEC. "MIN. MAX. NOMINAL"
oPrn:Line(0520,1700,0570,1700)
//oPrn:Line(0520,1800,0570,1800)

//         ALT  DIST ALT  DIST  ULTIM. LINHA HORIZ. DO CABEC.
oPrn:Line(0570,nMrg,0570,2300)

// IMPRESSAO DOS RESULTADOS DOS ENSAIOS

nAltEns		:= 0570
For nEnsaios = 1 to Len(aEnsaios)
	oPrn:Line(nAltEns,1000,nAltEns+60,1000)						 		 // LINHAS VERTIC. ENSAIOS
	//oPrn:Line(nAltEns,0900,nAltEns+60,0900)
	oPrn:Line(nAltEns,1400,nAltEns+60,1400)
	oPrn:Line(nAltEns,2000,nAltEns+60,2000)
	
	If aEnsaios[nEnsaios][2] == "M"
		oPrn:Line(nAltEns,1700,nAltEns+60,1700)						 // LINHAS VERTIC. MIN MAX ESPEC.
		//		oPrn:Line(nAltEns,1800,nAltEns+60,1800)
	EndIf
	
	//	oPrn:Say(nAltEns+15,0120,aEnsaios[nEnsaios][1]			,oFont4) // DESCR. ENSAIO
	oPrn:Say(nAltEns+15,0120,rtrim(aEnsaios[nEnsaios][1])+" / "+Posicione("SAH",1,xfilial("SAH")+aEnsaios[nEnsaios][6],"AH_DESCPO"),oFont4) // DESCR. ENSAIO + UN.MEDIDA
	
	oPrn:Say(nAltEns+15,1020,alltrim(aEnsaios[nEnsaios][3])          ,oFont4) // RESULTADO
	oPrn:Say(nAltEns+15,1515,aEnsaios[nEnsaios][8]			,oFont4) // LIM. INFERIOR
	oPrn:Say(nAltEns+15,1825,aEnsaios[nEnsaios][9]			,oFont4) // LIM. SUPERIOR
	//		oPrn:Say(nAltEns+15,1845,aEnsaios[nEnsaios][7]	,oFont4) // NOMINAL
	oPrn:Say(nAltEns+15,2020,aEnsaios[nEnsaios][5]			,oFont4) // METODO
	//oPrn:Say(nAltEns+15,2020,aEnsaios[nEnsaios][5]			,oFont4) // METODO
	nAltEns	:=	nAltEns + 60
	oPrn:Line(nAltEns,nMrg,nAltEns,2300)						 // LINHAS HORIZ. ENSAIOS
Next

//---------------------------------------
// Obs
/* anulada por rogerio
nLin := 2100

For _ni := 1 to MlCount(_cObs,100)
_cLine := Memoline(_cObs,100,_ni,,.T.)
oPrn:Say(nLin,0100,_cLine,oFont2)
nLin += 50
Next _ni
*/
//---------------------------------------
oPrn:Say(2500,0100,"Certificado emitido eletronicamente sob responsabilidade do controle de qualidade, dispensa assinatura." ,oFont2)
                    
oPrn:Say(2600,0100,"Tel.:+ 55 11 3140-1515 / Fax: + 55 11 3140-1525" ,oFont2)
oPrn:Say(2650,0100,"e-mail: resinar@resinar.com.br",oFont2)
oPrn:Say(2700,0100,"http://www.resinar.com.br",oFont2)
oPrn:Say(2750,0100,"Rua Bahia, 92 Vila Oriental",oFont2)
oPrn:Say(2800,0100,"CEP 09941-740 - Diadema - SP - Brasil",oFont2)

// IMPRESSAO DAS DESCRICOES DAS CAIXAS DO RODAPE

oPrn:Say(2910,0100,"Data de Emissão: " + DTOC(dDataBase),oFont2)
oPrn:Say(2910,1200,"Quimico Responsavel:",oFont2) // Assinatura
oPrn:Say(2910,1700,"Edno Bocardo  " ,oFont2)
oPrn:Say(2960,1700,"CRQ 01103757",oFont2)
oPrn:Say(3010,1700,"IV Região",oFont2)

//oPrn:Say(2910,1130,"Documento emitido eletronicamente sob"					,oFont2)
//oPrn:Say(2960,1130,"responsabilidade do laboratório - Dispensa Assinatura"	,oFont2)

oPrn:Say(3150,0100,"Este documento nao pode ser usado, copiado"+;
" ou cedido sem prévia autorização da matriz"			,oFont3)

// FALTA INCLUIR O CAMPO REVISAO!!! TRATAMENTO DE IMPRESSAO DO RELATORIO !!!!!!!
oPrn:Say(3150,1600,"Rev: "+MesExtenso(Month(dDatabase))+" / "+AllTrim(Str(Year(dDatabase))),oFont3)

// DESENHA O RODAPE DO RELATORIO
//         ALT  DIST ALT  DIST  PRIMEIRA LINHA HORIZ. DO RODAPE
oPrn:Line(2900,nMrg,2900,2300)
//         ALT  DIST ALT  DIST  LINHA VERTICAL DIVISORIA DO RODAPE
oPrn:Line(2900,1110,3100,1110)
//         ALT  DIST ALT  DIST  ULTIM. LINHA HORIZ. DO RODAPE
oPrn:Line(3100,nMrg,3100,2300)

cInfArinos	:= "Resinar Materiais Compostos " +;
" - TEL.: - FAX: "+;
" e-mail: - Home-Page: "+;
""
//oPrn:Say(3245,nMrg,cInfArinos,oFont3)

SetPrc(0,0)          // (Zera o Formulario)

oPrn:EndPage()

oPrn:Preview()

Return

Static Function AjustaSX1()

Local aArea := GetArea()

PutSx1(cPerg,"01","Lote Producao :"    ," "," ","mv_ch1","C",13,0,0,"G","","","","","mv_par01","","","","","","","","","","","","",""," ",	" "," ",{"Informe o Lote"},{""},{""})

RestArea(aArea)
Return
