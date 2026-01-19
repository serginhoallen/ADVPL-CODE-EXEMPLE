#INCLUDE "IPSPr0501.CH"
#Include "RwMake.ch"
#INCLUDE "PROTHEUS.CH" 
#include "ap5mail.ch"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Staticas do Programa                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static aEntry	:= {}
Static aFisGet	:= Nil
Static aRelImp	:= Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³IPSPr0501  ³ Autor ³Reiner Trennepohl      ³ Data ³03.02.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina p/Geraçao do Romaneio de Embarque e Confirmação do     ³±±
±±³          ³ Embarque ao Faturista.                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Processamento Ok.                                    	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function IPSPr0501()

Local lContinua   := .T.
Local cFilSC9     := ""
Local cQrySC9     := ""
Local aIndexSC9   := {}

PRIVATE bFiltraBrw         // Expressao de Filtro
PRIVATE nOrdNFS   := 1     // Ordem de Geracao da Nota Fiscal
PRIVATE aRotina   := {  { "Pesquisar","Pr0501Pesq", 0 , 1},;  //"Pesquisar" MA460Pesq
	{ " Impr. Pik-List ","U_Pr0501ImpPkL", 0 , 0},;  //"Impr. PKList"                  Ma460Nota
	{ " Conf. Embarque ","U_Pr0501NFis", 0 , 0},;  //"Conf. Embar"                   Ma461Estor
	{ " Visualiza PV ","U_Pr0501View" , 0 , 0},; //"Conf. Embar"              Ma461View
	{ " Legenda ", "U_A0501LEGEN" , 0, 0 } }      //"Legenda"
	
PRIVATE cCadastro := "Preparação dos Pedidos Liberados para Seleção"
Private c0501Cond  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem das querys necessarias a fim de otimizar o programa            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TcSrvMap("SB2")
SB2->(MsGoto(RecNo()))
TcSrvMap("SB6")
SB6->(MsGoto(RecNo()))
TcSrvMap("SC9")
SC9->(MsGoto(RecNo()))
TcSrvMap("SF4")
SF4->(MsGoto(RecNo()))
TcSrvMap("SED")
SED->(MsGoto(RecNo()))
TCInternal(5,"*OFF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas MT461A                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros        Verde     Azul      Vermelha           ³
//³ mv_par01     // Relação de Embarque por - Liberadas/Impressas/Env.Faturistas/Ver Todas ³
//³ mv_par02     // Cons. Param. Abaixo    - Sim/Nao                                   ³
//³ mv_par03     // Trazer Ped. Marc       - Sim/Nao                                   ³
//³ mv_par04     // De  Pedido                                                         ³
//³ mv_par05     // Ate Pedido                                                         ³
//³ mv_par06     // De  Cliente                                                        ³
//³ mv_par07     // Ate Cliente                                                        ³
//³ mv_par08     // De  Loja                                                           ³
//³ mv_par09     // Ate Loja                                                           ³ 
//³ mv_par10     // De  Liberacao                                                      ³
//³ mv_par11     // Ate Liberacao                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Pergunte("PR0501",.T.) .And. lContinua )
	cFilSC9 := "C9_FILIAL='"+xFilial("SC9")+"'"
	cFilSC9 += ".And.C9_BLEST == '  '.And.SC9->C9_BLCRED == '  '.And.SC9->C9_BLWMS $ '05,06,07,  '"
	cQrySC9 := "SC9.C9_FILIAL='"+xFilial("SC9")+"'"
	If ( MV_PAR01 == 1 )  // Relação PV Liberada p/embarque - Impressao PKList
	    cFilSC9 += ".And.C9_PKL ==' '"  
	    c0501Cond := "!(SC9->C9_PKL = ' ')"
	ElseIf ( MV_PAR01 == 2 ) .Or. ( MV_PAR01 == 3 )// PKL já Impresso - Confirmacao do Embarque
		cFilSC9 += ".And.C9_PKL =='I'"             // Ou re impressao do PKL.
		c0501Cond := "!(SC9->C9_PKL == 'I')"
	ElseIf ( MV_PAR01 == 4 )  // Relação PV já Enviada ao Faturista p/Geração NF
		cFilSC9 += ".And.C9_PKL =='C'"	 // Permissao para reenvio do email de confirmacao
		c0501Cond := "!(SC9->C9_PKL == 'C')"
	Else    // Se Opção 4-Todas, serão relacionados todos os Pedidos sem Bloqueio  
 	    cFilSC9 += ".And.SC9->C9_PKL $ 'I,C, '" // porém, permitindo apenas a seleção
		c0501Cond := "(SC9->C9_PKL $ 'I,C')"    // dos pedidos a serem impressos.
	EndIf  
	If ( MV_PAR02 == 1 )
		cFilSC9 += ".And.C9_PEDIDO>='"+MV_PAR04+"'"
		cFilSC9 += ".And.C9_PEDIDO<='"+MV_PAR05+"'"
		cFilSC9 += ".And.C9_CLIENTE>='"+MV_PAR06+"'"
		cFilSC9 += ".And.C9_CLIENTE<='"+MV_PAR07+"'"
		cFilSC9 += ".And.C9_LOJA>='"+MV_PAR08+"'"
		cFilSC9 += ".And.C9_LOJA<='"+MV_PAR09+"'"
		cFilSC9 += ".And.Dtos(C9_DATALIB)>='"+Dtos(MV_PAR10)+"'"
		cFilSC9 += ".And.Dtos(C9_DATALIB)<='"+Dtos(MV_PAR11)+"'"
		cQrySC9 += " AND SC9.C9_PEDIDO>='"+MV_PAR04+"'"
		cQrySC9 += " AND SC9.C9_PEDIDO<='"+MV_PAR05+"'"
		cQrySC9 += " AND SC9.C9_CLIENTE>='"+MV_PAR06+"'"
		cQrySC9 += " AND SC9.C9_CLIENTE<='"+MV_PAR07+"'"
		cQrySC9 += " AND SC9.C9_LOJA>='"+MV_PAR08+"'"
		cQrySC9 += " AND SC9.C9_LOJA<='"+MV_PAR09+"'"
		cQrySC9 += " AND SC9.C9_DATALIB>='"+Dtos(MV_PAR10)+"'"
		cQrySC9 += " AND SC9.C9_DATALIB<='"+Dtos(MV_PAR11)+"'"			
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Filtragem                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	bFiltraBrw := {|x| If(x==Nil,FilBrowse("SC9",@aIndexSC9,@cFilSC9),{cFilSC9,cQrySC9,"","",aIndexSC9}) }
	Eval(bFiltraBrw)
	SC9->(MsSeek(xFilial()))
//	MarkBrow("SC9","C9_OK","U_A0501Avalia()",,MV_PAR03==1.And.MV_PAR02==1,GetMark(,"SC9","C9_OK"))
	MarkBrow("SC9","C9_OK","&(c0501Cond)",,MV_PAR03==1.And.MV_PAR02==1,GetMark(,"SC9","C9_OK"))
	dbSelectArea("SC9")
	RetIndex("SC9")
	dbClearFilter()
	aEval(aIndexSC9,{|x| Ferase(x[1]+OrdBagExt())})
Else
	lContinua := .F.
EndIf

SetKey(VK_F12,Nil)

Return(lContinua)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Pr0501Pesq ³ Autor ³Reiner Trennepohl      ³ Data ³03.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tratamento do Filtro na Pesquisa da MarkBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Pr0501Pesq()

AxPesqui()

Eval(bFiltraBrw)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Pr0501ImpPkL ³ Autor ³Reiner Trennepohl   ³ Data ³03.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina p/impressao do Romaneio de Embarque                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Pr0501ImpPkL(cAlias)

Local aArea    := GetArea()
Local lContinua:= .T.
Local nOpcA    := 0
LOCAL titulo
LOCAL cDesc1 := OemToAnsi("Este relatorio ira emitir a relacao de Pedidos")
LOCAL cDesc2 := OemToAnsi("liberados para o Embarque")
LOCAL cDesc3 := ""
LOCAL CbCont,cabec1,cabec2,wnrel
LOCAL tamanho:="M"
LOCAL limite := 132
LOCAL cString:="SC5"
LOCAL lContinua := .T.
LOCAL aTam    := {}
LOCAL j,nTotGer,nTotQuant,nTotProd,nTotGerVl:=nTotGer1:=nTotVend:=nTotVndVl:=nTotProdQ:=nTotProdVl:=nTotProdv:=0
LOCAL nTam1,nDec1,nTam2,nDec2,nTam3,nDec3

PRIVATE aReturn := { STR0003, 1,STR0004, 2, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:="IPS0501"
PRIVATE aLinha  := { },nLastKey := 0

If ( MV_PAR01 == 2 ) .Or. ( MV_PAR01 == 4 )  // Somente p/Confirmacao
   Msgbox(Substr(cUsuario,7,13) + ", a sua opção inicial não foi para impressao da Relação de Embarque, altere o Parâmentro.","Informação","STOP")
	
   RestArea(aArea)
       
   Return
EndIf

Titulo := OemToAnsi("PICK-LIST de Embarque - Pedido de Venda")

wnrel:="IPS0501"            //Nome Default do relatorio em Disco

wnrel:=SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

Titulo := OemToAnsi("PICK-LIST de Embarque - Pedidos Liberados")

RptStatus({|lEnd| IPS0501Imp(@lEnd,wnRel,cString)},Titulo)

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS500Imp  ³ Autor ³ Reiner Trennepohl   ³ Data ³ 20.01.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPS500			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IPS0501Imp(lEnd,WnRel,cString)

LOCAL titulo
LOCAL CbCont,cabec1,cabec2
LOCAL tamanho:="M"
LOCAL limite := 132
LOCAL lContinua := .T.
LOCAL aCampos := {}
LOCAL aTam    := {}
LOCAL j, nI
LOCAL nCont    := 0
Local aArea    := GetArea()
Local aAreaSC9 := SC9->(GetArea())
Local nCntFor  := 0
Local cQrySC9  := ""
Local cKeyArq  := ""
Local cKeySC9  := "C9_FILIAL+"
Local cAuxKey  := ""
Local cMarca   := ThisMark()
Local cProd    := ""
Local cBtxt    := ""
Local cCli     := ""
Local cAlmox   := ""
Local dDatLib  := dDataBase
Local nTotVol  := 0
Local nTotQtd  := 0
Local nQtdLib  := 0
Local cPed     := ""
Local cRecno   := 0 
Local cNomeCli := "" 
Local cNomeProd:= ""
Local cUM      := ""
Local cSavFil  := cFilAnt
Local lInverte := ThisInv()
Local lExecuta := .T.
Local nTipo    :=IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo := OemToAnsi("PICK-LIST de Embarque - Pedidos Liberados")
cabec1 := "Transportadora"                                                                
cabec2 := "   Codigo           Descrição do Material                    UM Qtd.Emb  Vol.Total Al Dt.Liber Cliente                     Pedido/It"
//            999999999999999  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX 999.999 99.999.999 XX 99/99/99 XXXXXXXXXXXXXXXXXXXXXXXXXXX 999999/99
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                   10        20        30        40        50        60        70        80        90        100       110       120       130
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1
////////////////////////
If ( lExecuta )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a filtragem da MarkBrowse                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If ( MV_PAR01 == 3 )  // Relação já Impressa - Reimpressao do PKList
	   cQrySC9 += "C9_PKL='I'" 	
	Else    // Se Opção 4-Todas, serão relacionados todos os Pedidos sem Bloqueio  
 	    cQrySC9 += "C9_PKL=' '"
	EndIf  
	If ( lInverte )
		cQrySC9    += " AND SC9.C9_OK<>'"+cMarca+"'"
	Else
		cQrySC9    += " AND SC9.C9_OK='"+cMarca+"'"
	EndIf

	cKeySC9 += "C5_TRANSP+C9_CLIENTE+C9_LOJA
	cKeySC9 += "+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Selecao do SC9 e da Tabela da Markbrowse se esta existir      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAuxKey := cQrySC9
    cQrySC9 := ""
	cArqProc:= "MA0501PROC"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem dos campos do SC9                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SC9")
	For nCntFor := 1 To FCount()
		cQrySC9 += ","+FieldName(nCntFor)
	Next nCntFor
			
	cQrySC9 := "SELECT DISTINCT "+SubStr(cQrySC9,2)
	cQrySC9 += ",SC9.R_E_C_N_O_ C9RECNO "
	cQrySC9 += ",SC5.R_E_C_N_O_ C5RECNO "
	cQrySC9 += ",SC6.R_E_C_N_O_ C6RECNO, SC6.C6_QTDENT, SC6.C6_QTDVEN "
	cQrySC9 += ",SB1.R_E_C_N_O_ B1RECNO "
	cQrySC9 += ",SC5.C5_TIPO,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_LOJAENT,SC5.C5_TRANSP,"
	If SC5->(FieldPos("C5_CLIENT"))>0
		cQrySC9 += "SC5.C5_CLIENT "
	EndIf
	cQrySC9 += "FROM "+RetSqlName("SC9")+" SC9 ,"
	cQrySC9 += RetSqlName("SC5")+" SC5 ,"
	cQrySC9 += RetSqlName("SC6")+" SC6 ,"
	cQrySC9 += RetSqlName("SB1")+" SB1 "
	cQrySC9 += "WHERE "
   	cQrySC9 += cAuxKey
	cQrySC9 += " AND SC9.C9_BLCRED='"+Space(Len(SC9->C9_BLCRED))+"'"
	cQrySC9 += " AND SC9.C9_BLEST='"+Space(Len(SC9->C9_BLEST))+"'"
	cQrySC9 += " AND SC9.C9_BLWMS IN('  ','05','06','07') "
	cQrySC9 += " AND SC9.D_E_L_E_T_=' ' "
	cQrySC9 += " AND SC5.C5_FILIAL="+"'"+xFilial("SC5")+"'"
	cQrySC9 += " AND SC5.C5_NUM=SC9.C9_PEDIDO"
	cQrySC9 += " AND SC5.D_E_L_E_T_=' '"
    cQrySC9 += " AND SC6.C6_FILIAL="+"'"+xFilial("SC6")+"'"
	cQrySC9 += " AND SC6.C6_NUM=SC9.C9_PEDIDO"
	cQrySC9 += " AND SC6.C6_ITEM=SC9.C9_ITEM"
	cQrySC9 += " AND SC6.C6_PRODUTO=SC9.C9_PRODUTO"
	cQrySC9 += " AND SC6.D_E_L_E_T_=' '"
	cQrySC9 += " AND SB1.B1_FILIAL="+"'"+xFilial("SB1")+"'"
	cQrySC9 += " AND SB1.B1_COD=SC9.C9_PRODUTO"
	cQrySC9 += " AND SB1.D_E_L_E_T_=' '"
	cQrySC9 += " ORDER BY "+SqlOrder(cKeySC9)
	cQrySC9 := ChangeQuery(cQrySC9)
//	MEMOWRIT("\MATA461A.txt",cQrySC9)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySC9),cArqProc,.F.,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa o Arquivo do Browse                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea(cArqProc)  // SC9 --> "MA0501PROC"   
	SetRegua(LastRec())
	Do While !Eof() .And. xFilial("SC9") == (cArqProc)->C9_FILIAL // Eval(bWhile1)
	    IF lEnd
	      @Prow()+1,001 PSAY "CANCELADO PELO OPERADOR"  
		  lContinua := .F.
		  Exit
	    Endif
	    IncRegua()
	    If li > 66
		  cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	    EndIF
	    nTotVol := 0
	    nTotQtd := 0	    
		cTransp := (cArqProc)->C5_TRANSP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Verifica se tem transportador     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    IF !Empty( cTransp ) 
	    
		   dbSelectArea("SA4")
		   dbSetOrder(1)
		   MsSeek(xFilial("SA4")+cTransp)
		
		   @li,00 PSAY A4_COD + " - " +A4_NOME
	    ELSE
		   @li,00 PSAY "******" + " " + "Venda Sem Transportador"
	    ENDIF
	    li +=2 
	
		dbSelectArea(cArqProc) // SC9  --> "MA0501PROC"
		Do While !Eof() .And. xFilial("SC9") == (cArqProc)->C9_FILIAL .And. (cArqProc)->C5_TRANSP == cTransp// Eval(bWhile2)
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³Controle de cancelamento do usuario                                     ³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           IF lEnd
				@PROW()+1,001 Psay "CANCELADO PELO OPERADOR"
				lContinua := .F.
				Exit
		   Endif
			
		   IF li > 66
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				li+=2
		   EndIF
		   nQtdLib:= 0
           cProd  := (cArqProc)->C9_PRODUTO 
           cCli   := (cArqProc)->C5_CLIENTE
           cAlmox := (cArqProc)->C9_LOCAL 
           dDatLib:= Substr((cArqProc)->C9_DATALIB,7,2)+"/"+Substr((cArqProc)->C9_DATALIB,5,2)+"/"+Substr((cArqProc)->C9_DATALIB,3,2)
           cPed   := (cArqProc)->C9_PEDIDO
           cItem  := (cArqProc)->C9_ITEM
           cRecno := C9RECNO
           cKeyArq:= "(cArqProc)->C9_FILIAL+(cArqProc)->C5_TRANSP+(cArqProc)->C5_CLIENTE+(cArqProc)->C5_LOJACLI+(cArqProc)->C9_PEDIDO+(cArqProc)->C9_PRODUTO "
           cKeySC9:= (cArqProc)->C9_FILIAL+(cArqProc)->C5_TRANSP+(cArqProc)->C5_CLIENTE+(cArqProc)->C5_LOJACLI+(cArqProc)->C9_PEDIDO+(cArqProc)->C9_PRODUTO
           Do While !Eof() .And. &cKeyArq == cKeySC9 
              nQtdLib += (cArqProc)->C9_QTDLIB 
                
              If MV_PAR01 == 1 .Or. MV_PAR01 == 5
              
	              dbSelectArea("SC9")
			      dbGoTo((cArqProc)->C9RECNO)
			      RecLock("SC9")
				     SC9->C9_PKL := "I"
			      MsUnLock()  
			   
			      dbSelectArea("SC6")
			      dbGoTo((cArqProc)->C6RECNO)
			      RecLock("SC6")
			      SC6->C6_PKL := "I"

			      // Atualiza a data de expedicao no PV
			      // Joao Mattos - 23/08/2011
			      SC6->C6_IPDLIBE := dDataBase
				  // Fim - Atualiza a data de expedicao no PV
				  
			      MsUnLock()
			   
			      dbSelectArea(cArqProc)
		      EndIf
              dbSkip()
           EndDo
            
		   dbSelectArea("SA1")
		   dbSetOrder(1)
		   dbSeek(xFilial("SA1")+cCli)
		   cNomeCli := Substr(SA1->A1_NOME,1,27) 
		   
		   dbSelectArea("SB1")
		   dbSetOrder(1)
		   dbSeek(xFilial("SB1")+cProd)
		   cNomeProd := Substr(SB1->B1_DESC,1,40)
		   cUM       := SB1->B1_UM 
		   cLP       := SB1->B1_LOCPAD
		   nVol      := SB1->B1_pesbru    //SB1->B1_VOLUME
			
		   @li, 03 PSAY cProd
		   @li, 20 PSAY cNomeProd
		   @li, 61 PSAY cUM
		   @li, 64 PSAY nQtdLib        PicTure "@E 999,999"
		   @li, 72 PSAY (nVol*nQtdLib) PicTure "@E 99,999,999"
		   @li, 83 PSAY cLP 
		   @li, 86 PSAY dDatLib  
		   @li, 95 PSAY cNomeCli  	
		   @li,123 PSAY cPed+"/"+cItem
		   li += 2		             
		   nTotQtd += nQtdLib 
		   nTotVol += (nVol*nQtdLib)
		               
		   dbSelectArea(cArqProc)
		EndDo
		li ++
	    @Li , 07 Psay "TOTAL TRANSPORTADORA - ( "+cTransp+" )"
        @Li , 61 Psay nTotQtd  PicTure "@E 99,999,999"
        @Li , 71 Psay nTotVol  PicTure "@E 999,999,999.999"  

	    roda(cbcont,cbtxt,tamanho)
		
		li := 80
		nCont ++
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a entrada da rotina                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea(cArqProc)
	dbCloseArea() 
	
	dbSelectArea("SC9")
	
EndIf     

If nCont > 0

	If aReturn[5] == 1
		dbCommitAll()
		Set Printer To
		OurSpool(wnrel)
	Endif

    Ms_Flush() 

Else
   Msgbox(Substr(cUsuario,7,13) + ", nem um item foi selecionado.","Informação","STOP")   
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a entrada da rotina                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cSavFil
RestArea(aAreaSC9)
RestArea(aArea)

Return(lContinua)
					
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Pr0501NFis³ Autor ³Reiner Trennepohl      ³ Data ³03.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Confirma embarque para Faturista - Via Email                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Pr0501NFis()
Local aArea    := GetArea()
Local lRetorno := .T.          
Local aArea    := GetArea()
Local aAreaSC9 := SC9->(GetArea())
Local nCntFor  := 0     
Local cPVEmb   := ""
Local cQrySC9  := ""
Local cKeySC9  := "C9_FILIAL+"
Local cAuxKey  := ""
Local cMarca   := ThisMark()
Local cRecno   := 0 
Local nCont    := 0
Local cSavFil  := cFilAnt
Local lInverte := ThisInv()
Local lExecuta := .T.  
Local cCRLF    := Chr(13) + Chr(10)

If ( lExecuta )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a filtragem da MarkBrowse                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( MV_PAR01 == 1 ) .Or. ( MV_PAR01 == 3 )  .Or. ( MV_PAR01 == 5 ) // Opcao inicial de impressao
	   Msgbox(Substr(cUsuario,7,13) + ", a sua opção inicial não foi de Confirmação do Embarque, altere o Parâmentro.","Informação","STOP")
	
	   cFilAnt := cSavFil
       RestArea(aAreaSC9)
       RestArea(aArea)
       
       Return
	ElseIf ( MV_PAR01 == 2 )  // A Confirmar C9_PKL == "I"
	   cQrySC9 += "C9_PKL='I'" 	
	Else    // Se Opção 4- Já Confirmadas, Reenvio do email.  
 	    cQrySC9 += "C9_PKL='C'"
	EndIf  
	If ( lInverte )
		cQrySC9    += " AND SC9.C9_OK<>'"+cMarca+"'"
	Else
		cQrySC9    += " AND SC9.C9_OK='"+cMarca+"'"
	EndIf
	
	cKeySC9 += "C5_TRANSP+C9_CLIENTE+C9_LOJA
	cKeySC9 += "+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Selecao do SC9 e da Tabela da Markbrowse se esta existir      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAuxKey := cQrySC9
    cQrySC9 := ""
	cArqProc:= "MA0501PROC"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem dos campos do SC9                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SC9")
	For nCntFor := 1 To FCount()
		cQrySC9 += ","+FieldName(nCntFor)
	Next nCntFor
			
	cQrySC9 := "SELECT DISTINCT "+SubStr(cQrySC9,2)
	cQrySC9 += ",SC9.R_E_C_N_O_ C9RECNO "
	cQrySC9 += ",SC5.R_E_C_N_O_ C5RECNO "
	cQrySC9 += ",SC6.R_E_C_N_O_ C6RECNO, SC6.C6_QTDENT, SC6.C6_QTDVEN "
	cQrySC9 += ",SB1.R_E_C_N_O_ B1RECNO "
	cQrySC9 += ",SC5.C5_TIPO,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_LOJAENT,SC5.C5_TRANSP,"
	If SC5->(FieldPos("C5_CLIENT"))>0
		cQrySC9 += "SC5.C5_CLIENT "
	EndIf
	cQrySC9 += "FROM "+RetSqlName("SC9")+" SC9 ,"
	cQrySC9 += RetSqlName("SC5")+" SC5 ,"
	cQrySC9 += RetSqlName("SC6")+" SC6 ,"
	cQrySC9 += RetSqlName("SB1")+" SB1 "
	cQrySC9 += "WHERE "
   	cQrySC9 += cAuxKey
	cQrySC9 += " AND SC9.C9_BLCRED='"+Space(Len(SC9->C9_BLCRED))+"'"
	cQrySC9 += " AND SC9.C9_BLEST='"+Space(Len(SC9->C9_BLEST))+"'"
	cQrySC9 += " AND SC9.C9_BLWMS IN('  ','05','06','07') "
	cQrySC9 += " AND SC9.D_E_L_E_T_=' ' "
	cQrySC9 += " AND SC5.C5_FILIAL="+"'"+xFilial("SC5")+"'"
	cQrySC9 += " AND SC5.C5_NUM=SC9.C9_PEDIDO"
	cQrySC9 += " AND SC5.D_E_L_E_T_=' '"
    cQrySC9 += " AND SC6.C6_FILIAL="+"'"+xFilial("SC6")+"'"
	cQrySC9 += " AND SC6.C6_NUM=SC9.C9_PEDIDO"
	cQrySC9 += " AND SC6.C6_ITEM=SC9.C9_ITEM"
	cQrySC9 += " AND SC6.C6_PRODUTO=SC9.C9_PRODUTO"
	cQrySC9 += " AND SC6.D_E_L_E_T_=' '"
	cQrySC9 += " AND SB1.B1_FILIAL="+"'"+xFilial("SB1")+"'"
	cQrySC9 += " AND SB1.B1_COD=SC9.C9_PRODUTO"
	cQrySC9 += " AND SB1.D_E_L_E_T_=' '"
	cQrySC9 += " ORDER BY "+SqlOrder(cKeySC9)
	cQrySC9 := ChangeQuery(cQrySC9)
//	MEMOWRIT("\MATA461A.sql",cQrySC9)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySC9),cArqProc,.F.,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa o Arquivo do Browse                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea(cArqProc)  // SC9 --> "MA0501PROC"   
	Do While !Eof() .And. xFilial("SC9") == (cArqProc)->C9_FILIAL // Eval(bWhile1)
		   
       cCli   := (cArqProc)->C5_CLIENTE
       dDatLib:= (cArqProc)->C9_DATALIB
       cPed   := (cArqProc)->C9_PEDIDO
       cItem  := (cArqProc)->C9_ITEM
       cRecno := C9RECNO 
		   
	   dbSelectArea("SA1")
	   dbSetOrder(1)
	   dbSeek(xFilial("SA1")+cCli)
	   cNomeCli := Substr(SA1->A1_NOME,1,30) 
		   
       cPVEmb += "[ "+cPed + "-"+cItem + "] - Cliente : " + cCli + " - " + cNomeCli + cCRLF
	   
	   If MV_PAR01 == 2
	   
		   dbSelectArea("SC9")
		   dbGoTo((cArqProc)->C9RECNO)
		   RecLock("SC9")
			 SC9->C9_PKL := "C"
		   MsUnLock()  
		   	   
		   dbSelectArea("SC6")
		   dbGoTo((cArqProc)->C6RECNO)
		   RecLock("SC6")
			 SC6->C6_PKL := "C"
		   MsUnLock() 
	   EndIf
	               
	   dbSelectArea(cArqProc) 
	   dbSkip()
       nCont ++
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a entrada da rotina                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea(cArqProc)
	dbCloseArea() 
	
	dbSelectArea("SC9")
	
EndIf

If nCont > 0
   If MsgYesNo(OemToAnsi("Confirma o Envio do Email ao Faturista?"),OemToAnsi("Atenção"))	
      Ma0501Mail(cPVEmb)
   EndIf    
Else
   Msgbox(Substr(cUsuario,7,13) + ", nem um item foi selecionado, email não enviado.","Informação","STOP")   
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Pr0501View ³ Autor ³Reiner Trennepohl     ³ Data ³03.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chama a visualizacao do documento de saida a partir da      ³±±
±±³          ³liberacao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1:= Pr0501View( ExpC1, ExpN1, ExpN2 )                   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias                                                ³±±
±±³          ³ExpN1: Numero do registro                                   ³±±
±±³          ³ExpN2: Opcao                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Pr0501View( cAlias, nRecno, nOpcx ) 
Local aArea    := GetArea() 
Local aAreaSC9 := SC9->( GetArea() ) 
Local aRotBack := AClone( aRotina ) 

SC5->( dbSetOrder( 3 ) ) 
If SC5->( MsSeek( xFilial( "SC5" ) + SC9->C9_CLIENTE + SC9->C9_LOJA + SC9->C9_PEDIDO)) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria um aRotina para compatibilizar com a visualizacao do documento     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRotina := { { "Visualiza PV", "A410Visual", 0, 2 } } //"Visualiza PV"
	A410Visual( "SC5", SC5->( recno() ), 1 )
EndIf 
                                      
RestArea( aAreaSC9 )                          
RestArea( aArea ) 

aRotina := AClone( aRotBack ) 

Return( .T. ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A0501Avalia³ Autor ³Reiner Trennepohl     ³ Data ³03.02.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tratamento das Cores da markbrowse                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica a Cor                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function A0501Avalia ( )
Local lRet	:= .F.

lRet := empty(SC9->C9_PKL)  // == "I" 

If ( lRet ) .And. ( ! Empty(c0501Cond) )
	lRet := &(c0501Cond)
EndIf

lRet := !( lRet )

Return( lRet )      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A0501LEGEN   ³ Autor ³ Reiner Trennepohl ³ Data ³ 04/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda referente ao status, PKL Impresso, Emb Lib ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060LEGEN()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function A0501LEGEN()

	BrwLegenda("Legenda do Campo","Status Embarque", {	    { "", "< > - Liberado p/Embarque"},;
	                                { "", "< I > - Pick-List Impresso" },;    
	                              	{ "", "< C > - Embarque Confirmado"}})  

Return Nil
                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ma0501Mail ³ Autor ³  Reiner Trennepohl   ³ Data ³ 04/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envio de Email ao Faturisto dos Pedidos Selecionados       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                       
Static Function Ma0501Mail(cText)

Local cCRLF  := Chr(13) + Chr(10)
Local cBody  := "A RELAÇÃO DOS PEDIDOS ABAIXO ESTA APTA A SER FATURADA" + cCRLF
cBody += '' + cCRLF
cBody += '' + cCRLF                           "
cBody := + cText 

cSubject  := "CONFIRMAÇÃO DE EMBARQUE"       

cEmailTo  := GetMV('IP_MAILFAT')
cEmailBcc := "" //"gerson.storck@ips.ind.br"
cServer   := GetMV('MV_RELSERVE')  // GetMV('MV_SNDMAIL')
cAccount  := AllTrim(Substr(cUsuario,7,15)) //GetMV('MV_WFMAIL')  // wkfcal@terra.com.br
cRemete   := AllTrim(Substr(cUsuario,7,15))  //GetMV('MV_WFREM')   // calabria --> OU CUSUARIO
cPassword := " " //GetMV('MV_WFPASSW') // wkf01c
lAuth     := .T. //Getmv("MV_RELAUTH") // Com Senha ou sem senha
lResult   := .F.
cError    := ""

// conectando-se com o servidor de e-mail
CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult
If !lResult
	
	//Erro na conexao com o SMTP Server
	GET MAIL ERROR cError
	MsgInfo( cError, OemToAnsi( "Nao foi possivel enviar o email ao Faturista, Erro de Conexao" ) )
	
EndIf

// enviando e-mail
If lResult

	SEND MAIL FROM cAccount TO cEmailTo BCC cEmailBcc SUBJECT cSubject BODY cBody RESULT lResult
	
	If !lResult
		
		//Erro no envio do email
		GET MAIL ERROR cError
		Help(" ",1,"ATENCAO",,cError,4,5)
		
	EndIf
	
	DISCONNECT SMTP SERVER
	
EndIf

Return( lResult )
