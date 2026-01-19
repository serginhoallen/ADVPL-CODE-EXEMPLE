#Include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ARGR030   º Autor ³ Jeferson Silva     º Data ³  06/12/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Faturamento por Cliente/Arrendatario          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ARGR030()

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := ""
Local aOrd 			 := {}
Local cPict          := ""
Local titulo         := "Relatorio de Faturamento por Cliente/Arrendatario"
Local cabec1		 := "Serie Documento  Emissao   Destinatario        Produto                             Quantidade           Vlr Unitario       IPI           Vlr Total"
Local cabec2		 := ""
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "ARGR030" 
Private nTipo        := 15
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := PadR( "ARGR030B", 10 )
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ARGR030" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "SF2"
Private nLin         := 80

//"Serie Documento  Emissao   Destinatario        Produto                             Quantidade        Vlr Unitario                 IPI    Vlr Total"
// 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21
// 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789


Private aDados		:= {{ "Cliente/Arrend de:  "	, "", "", "mv_ch1", "C",  9, 0, 0, "G", ""					, "mv_par01", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SA1"	, "" }, ;
						{ "Loja de:            "	, "", "", "mv_ch2", "C",  4, 0, 0, "G", ""					, "mv_par02", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
						{ "Cliente/Arrend ate: "	, "", "", "mv_ch3", "C",  9, 0, 0, "G", ""					, "mv_par03", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SA1"	, "" }, ;
						{ "Loja ate:           "	, "", "", "mv_ch4", "C",  4, 0, 0, "G", ""					, "mv_par04", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
						{ "Destinat NF de:     "	, "", "", "mv_ch5", "C",  9, 0, 0, "G", ""					, "mv_par05", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SA1"	, "" }, ;
						{ "Loja de:            "	, "", "", "mv_ch6", "C",  4, 0, 0, "G", ""					, "mv_par06", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
						{ "Destinat NF ate:    "	, "", "", "mv_ch7", "C",  9, 0, 0, "G", ""					, "mv_par07", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SA1"	, "" }, ;
						{ "Loja ate:           "	, "", "", "mv_ch8", "C",  4, 0, 0, "G", ""					, "mv_par08", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
						{ "Emissao NF de:      "	, "", "", "mv_ch9", "D",  8, 0, 0, "G", ""					, "mv_par09", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
						{ "Emissao NF até:     "	, "", "", "mv_cha", "D",  8, 0, 0, "G", ""					, "mv_par10", ""			, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }}

//AjustaSx1( cPerg, aDados )

pergunte(cPerg,.f.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  13/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo)

Local cQuery := " "

cQuery := " SELECT CLIARRE,LJARRE,DOC,SERIE,EMISSAO,CLIENTE,LOJA "
cQuery += " FROM ( "
cQuery += " 	SELECT F2_CLIARRE CLIARRE,F2_LJARRE LJARRE,F2_DOC DOC,F2_SERIE SERIE,F2_EMISSAO EMISSAO,F2_CLIENTE CLIENTE,F2_LOJA LOJA"
cQuery += " 	FROM  "+RetSqlName("SF2")+" SF2 " 
cQuery += " 		WHERE SF2.D_E_L_E_T_='' "
cQuery += " 		AND F2_FILIAL = '" + xFilial('SF2') + "'"
cQuery += " 		AND F2_CLIARRE + F2_LJARRE BETWEEN '" + mv_par01 + mv_par02 + "' AND '" + mv_par03 + mv_par04 + "' "
cQuery += " 		AND F2_CLIENTE + F2_LOJA BETWEEN '" + mv_par05 + mv_par06 + "' AND '" + mv_par07 + mv_par08 + "' "
cQuery += " 		AND F2_CLIARRE > '' "
cQuery += "			UNION	ALL "
cQuery += " 	SELECT F2_CLIENTE CLIARRE,F2_LOJA LJARRE,F2_DOC DOC,F2_SERIE SERIE,F2_EMISSAO EMISSAO,F2_CLIENTE CLIENTE,F2_LOJA LOJA"
cQuery += " 	FROM  "+RetSqlName("SF2")+" SF2a " 
cQuery += " 		WHERE SF2a.D_E_L_E_T_='' "
cQuery += " 		AND F2_FILIAL = '" + xFilial('SF2') + "'"
cQuery += " 		AND F2_CLIENTE + F2_LOJA BETWEEN '" + mv_par01 + mv_par02 + "' AND '" + mv_par03 + mv_par04 + "' "
cQuery += " 		AND F2_CLIENTE + F2_LOJA BETWEEN '" + mv_par05 + mv_par06 + "' AND '" + mv_par07 + mv_par08 + "' "
cQuery += " 		AND F2_CLIARRE = '' "
cQuery += "			) AS TRAB " 
cQuery += " ORDER BY CLIARRE,LJARRE,DOC,SERIE "

cQuery := ChangeQuery(cQuery)

DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB02",.F.,.T.)


TCSetField('TRB02','F2_EMISSAO','D',08,0)
dbSelectArea("TRB02")

cCli := '' 
cRep := '' 
lPri := .T.

nTotalcli := 0
nTotal    := 0

While !EOF()                           
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin > 60
		nLin:=Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)+1
	Endif   
	
	If !lPri .And. cCli <> TRB02->CLIARRE+TRB02->LJARRE
		
		lPri := .F.
		cCli := TRB02->CLIARRE+TRB02->LJARRE
		
		@nLin,  00 PSAY "Total do Cliente    -->"
		@nLin, 133 PSAY nTotalcli Picture PesqPict("SD2","D2_TOTAL")
		nLin++
		@nLin, 00  PSAY __PrtThinLine()
		nLin++
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+TRB02->CLIARRE+TRB02->LJARRE))
		@nLin, 00 PSAY "Cliente/Arrendatario : " + SA1->A1_COD+' '+SA1->A1_LOJA+" - "+SA1->A1_NOME
		nLin+=2
		
		nTotalcli := 0

	Endif   
	
    
	If lPri
		cCli := TRB02->CLIARRE+TRB02->LJARRE
		lPri := .F.                          
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+TRB02->CLIARRE+TRB02->LJARRE))
		@nLin, 00 PSAY "Cliente/Arrendatario : " + SA1->A1_COD+' '+SA1->A1_LOJA+" - "+SA1->A1_NOME
		nLin+=2
	Endif

	@nLin, 000 PSAY TRB02->SERIE
	@nLin, 006 PSAY TRB02->DOC
	@nLin, 017 PSAY TRB02->EMISSAO
	@nLin, 027 PSAY Posicione("SA1",1,xFilial("SA1")+TRB02->CLIENTE+TRB02->LOJA,"SubStr(A1_NREDUZ,1,20)")

	SD2->(DbSetOrder(3))
	SD2->(DbSeek(xFilial("SD2")+TRB02->DOC+TRB02->SERIE))
	While SD2->(!Eof()) .And. xFilial("SD2")+TRB02->DOC+TRB02->SERIE = SD2->(D2_FILIAL+D2_DOC+D2_SERIE)
	
		@nLin, 049 PSAY Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"SubStr(B1_DESC,1,30)")
		@nLin, 080 PSAY SD2->D2_QUANT Picture PesqPict("SD2","D2_QUANT") 
		@nLin, 097 PSAY SD2->D2_PRCVEN Picture PesqPict("SD2","D2_PRCVEN") 
		@nLin, 113 PSAY SD2->D2_VALIPI Picture PesqPict("SD2","D2_VALIPI") 
		@nLin, 133 PSAY SD2->D2_TOTAL Picture PesqPict("SD2","D2_TOTAL") 
		nLin++
		nTotal 		+= SD2->D2_TOTAL
	
		nTotalcli 	+= SD2->D2_TOTAL
				
		SD2->(DbSkip())
	End
	                           
	
	DbSkip()
End
                         
@nLin,  00 PSAY "Total do Cliente    -->"
@nLin, 133 PSAY nTotalcli Picture PesqPict("SD2","D2_TOTAL") 

nLin++
@nLin, 00  PSAY __PrtThinLine()
nlin+=2


@nLin,  00 PSAY "TOTAL GERAL           -->"
@nLin, 133 PSAY nTotal Picture PesqPict("SD2","D2_TOTAL") 

nLin++
@nLin, 00  PSAY __PrtThinLine()
nlin+=2

TRB02->(dbCloseArea())

If aReturn[5]==1
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
