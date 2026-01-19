#include "rwmake.ch"
#include "colors.ch"
#include "MSOLE.CH"
#include "TOPCONN.CH"

User function MarcaFun()


Local aMarked := {}
Local aCampos := {}
local _nBoleto := 0
aAdd(aCampos, {"TM0_MAT"    , "Matricula"      , "@!"              })
aAdd(aCampos, {"TM0_CANDID" , "Candidato"      , "@!"              })
aAdd(aCampos, {"TM0_CODFUN" , "Funcao"         , "@!"              })
aAdd(aCampos, {"TM0_CC"     ,"Centro de Custo" , "@!"              })
aAdd(aCampos, {"TM0_RG"     ,"Rg"              , "@!"              })

Private aVars	:= {}
private _lAuto := .F.
Private Exec := .F.
_Xsai        := .F.
cAlias := Alias()


cIndexName := Criatrab(Nil,.F.)
cIndexKey  := "TM0_FILIAL + TM0_NOMFIC"
cFilter    := "TM0_CANDID = ' ' "
cPerg :=  padr("GERARL",len(SX1->X1_GRUPO)," ")
//ValidPerg()

IndRegua("TM0", cIndexName, cIndexKey,, cFilter, "Aguarde. Selecionando Registros....")
DbSelectArea("TM0")

DbGoTop()

aRotina := MenuDef()
cCadastro := "Ficha Medica"
cMarca    := 'S'
linverte  := .F.
Markbrow("TM0","TM0_OK",,,@linverte,@cmarca,'U_FRIT()',,,,'U_SPMarcCes()')

DbSelectArea("TM0")
Set Filter To
DbGoTop()
Return

Static Function MenuDef()
Private aRotina:= {{  "Pesquisar "	,"AxPesqui"                     , 0, 1, 0, NIL},;
                   {  "Agenda Medica"	,"mdta075()"            	, 0, 2, 0, NIL},;
                   {  "Altera"	,"altmdt005(0,4)"     		        , 0, 3, 0, NIL} }

nOpc := 1
Return aRotina

/////

user Function FRIT()

Local nRecno:=Recno()

DbSelectArea("TM0")
DbGotop()

Do While !eof()
	
	U_SPMarcCes()
	
	DbSkip()
EndDo

msgoto(nRecno)

Return

User Function SPMarcCes()
cSelect := ""
RecLock( 'TM0', .F. )
If IsMark( 'TM0_OK', cMarca )
	TM0_OK  := 'N'
Else
	TM0_OK  := cMarca
EndIf
MsUnLock()

//u__ContaRef()

Return

/*

User Function _ConfCest()

cString :="SRA"
cDesc1  :="Este programa tem como objetivo, Imprimir o Relatorio "
cDesc2  :="de conferencia dos valores da Cesta Basica"
cDesc3  :=""
tamanho :="G"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg:= padr("GECBAS",len(SX1->X1_GRUPO)," ")
titulo  :="Relacao Cesta Basica"
wnrel   :="GECBAS"
nTipo   :=0
nLin    :=0
nTamNf  :=32

//ValidPerg()
//Pergunte(cPerg,.F.)      // Pergunta no SX1

//здддддддддддддддддддддддддд©
//Ё Defini┤└o dos cabe┤alhos Ё
//юдддддддддддддддддддддддддды
titulo := "Relacao Conferencia Cesta Basica"
cabec1 := "Fil Mat     Nome                                       CCusto                               "
cabec2 := "                                                                                            "
*****      XXXXXXXXXXXXXXXXXXXXXXXXXX--XXXXXXXXXXXXXXXXXXXX-----XX.XX.XXXX------XXXXXXXXXXXXXXXXXXXX
*****                1         2         3         4         5         6         7         8         9         10
*****      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

RptStatus ({|| Rpt3Detail()})// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>    RptStatus ({|| Execute(RptDetail)})
Return

Static Function Rpt3Detail()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa  regua de impressao                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(LastRec())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1
_nValor:=0

SetPrc(0,0)

Set Device To Print

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona o Arquivo na ordem correta.                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//msgalert(mv_par01)
//msgalert(mv_par02)
//msgalert(mv_par14)

cQuery := "SELECT * FROM "
cQuery += RetSqlName('SRA') +" SRA, "+ RetSqlName('SRJ') + " SRJ, "+ RetSqlName('CTT') +  " CTT"
cQuery += " WHERE RA_CODFUNC = RJ_FUNCAO AND RA_CC = CTT_CUSTO AND CTT_DESC01 <> '' "
cQuery += " AND SRA.D_E_L_E_T_ <> '*' AND SRJ.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*'"
cQuery += " AND RA_CESTAB = 'S'"
cQuery += " AND RA_SITFOLH <> 'D'"
cQuery += " AND RA_FILIAL = '" + xFilial("SRA") + "'"
cQuery += " ORDER BY RA_FILIAL,RA_NOME"

TCQUERY cQuery NEW ALIAS "_TRB3"

TcSetField("_TRB3","RA_ADMISSA","D")
TcSetField("_TRB3","RA_DEMISSA","D")
TcSetField("_TRB3","RA_NASC","D")

count to _nLastRec
ProcRegua(_nLastRec)
//msgalert(_nLastRec)

_trb3 -> (dbgoTop ())

_nTotal:=0
_nTotal1:=0
_ccAnt:=_trb3->ra_cc

Do while !eof()
	
	
	IncProc("Gerando Relatorio")
	
	
	If li > 56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	
	//	If _trb3->ra_cc <> _ccAnt .and. _nTotal > 0
	//	    @li, 56  PSAY "Total Func"
	//	    @li, 78  PSAY _nTotal  Picture "@R 999"
	//        _nTotal1+=_nTotal
	//        _nTotal:=0
	//	    li:=li+2
	//	Endif
	
	@li, 01 PSAY _TRB3->RA_FILIAL
	@li, 04 PSAY _TRB3->RA_MAT
	@li, 12 PSAY SUBSTR(_TRB3->RA_NOME,1,40)
	@li, 55 PSAY _TRB3->RA_CC
	@li, 60 PSAY SUBSTR(POSICIONE("CTT",1,xFilial("CTT")+_TRB3->RA_CC,"CTT_DESC01"),1,20)
	@li, 88 PSAY "|__| ____________________________________________"
	//    @li, 95 PSAY IIF(_nValcesta == 86.44,"INTEGRAL","PROPORCIONAL")
	//    @li, 109 PSAY _nQteFal Picture "@R 999.99"
	//    @li, 115 PSAY IIF(_TRB->RA_SITFOLH == "D","****"," ")
	
	li:=li+1
	
	_nTotal+=1
	
	_ccant:=_TRB3->RA_CC
	
	DbSelectArea("_TRB3")
	DbSkip()
Enddo

//@li, 56  PSAY "Total Func"
//@li, 78  PSAY _nTotal  Picture "@R 999"

li:=li+2

_nTotal1+=_nTotal

DbSelectArea("ZZL")
DbSetOrder(3)
DbSeek(xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"O",.F.)

If Found()
	Reclock("ZZL",.F.)
Else
	Reclock("ZZL",.T.)
Endif

ZZL->ZZL_FILIAL:=xFilial("ZZL")
ZZL->ZZL_REF   :=SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)
ZZL->ZZL_TIPO  :="O"
ZZL->ZZL_QTE   :=_nTotal1

MsUnlock()

_nTotal2:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"A","ZZL_QTE")
_nTotal3:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"D","ZZL_QTE")
_nTotal4:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"O","ZZL_QTE")

@li, 56  PSAY "Total Cestas Funcionarios..:"
@li, 95  PSAY _nTotal4  Picture "@R 999"
li:=li+1
@li, 56  PSAY "Total Cestas Afastados.....:"
@li, 95  PSAY _nTotal2 Picture "@R 999"
li:=li+1
@li, 56  PSAY "Total Cestas Doacoes.......:"
@li, 95  PSAY _nTotal3 Picture "@R 999"
li:=li+1
@li, 56  PSAY "Total Geral................:"
@li, 95  PSAY _nTotal1+_nTotal2+_nTotal3+_nTotal4 Picture "@R 999"

_trb3 -> (dbclosearea ())

li:= li + 4

//relacao de fncionario que nao reservaram cesta basico

Li:= 80
titulo := "Relacao Conferencia Cesta Basica - FUNCIONARIOS SEM RESERVA DE CESTA"
cabec1 := "Fil Mat     Nome                                       CCusto                               "
cabec2 := "                                                                                            "

cQuery := "SELECT * FROM "
cQuery += RetSqlName('SRA') +" SRA, "+ RetSqlName('SRJ') + " SRJ, "+ RetSqlName('CTT') +  " CTT"
cQuery += " WHERE RA_CODFUNC = RJ_FUNCAO AND RA_CC = CTT_CUSTO AND CTT_DESC01 <> '' "
cQuery += " AND SRA.D_E_L_E_T_ <> '*' AND SRJ.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*'"
cQuery += " AND RA_CESTAB <> 'S'"
cQuery += " AND RA_SITFOLH <> 'D'"
cQuery += " AND RA_FILIAL = '" + xFilial("SRA") + "'"
cQuery += " ORDER BY RA_FILIAL,RA_NOME"

TCQUERY cQuery NEW ALIAS "_TRB3"

TcSetField("_TRB3","RA_ADMISSA","D")
TcSetField("_TRB3","RA_DEMISSA","D")
TcSetField("_TRB3","RA_NASC","D")

count to _nLastRec
ProcRegua(_nLastRec)
//msgalert(_nLastRec)

_trb3 -> (dbgoTop ())

_nTotal:=0
_nTotal1:=0
_ccAnt:=_trb3->ra_cc

Do while !eof()
	
	
	IncProc("Gerando Relatorio")
	
	
	If li > 56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	
	//	If _trb3->ra_cc <> _ccAnt .and. _nTotal > 0
	//	    @li, 56  PSAY "Total Func"
	//	    @li, 78  PSAY _nTotal  Picture "@R 999"
	//        _nTotal1+=_nTotal
	//        _nTotal:=0
	//	    li:=li+2
	//	Endif
	
	@li, 01 PSAY _TRB3->RA_FILIAL
	@li, 04 PSAY _TRB3->RA_MAT
	@li, 12 PSAY SUBSTR(_TRB3->RA_NOME,1,40)
	@li, 55 PSAY _TRB3->RA_CC
	@li, 60 PSAY SUBSTR(POSICIONE("CTT",1,xFilial("CTT")+_TRB3->RA_CC,"CTT_DESC01"),1,20)
	@li, 88 PSAY "|__| ____________________________________________"
	//    @li, 95 PSAY IIF(_nValcesta == 86.44,"INTEGRAL","PROPORCIONAL")
	//    @li, 109 PSAY _nQteFal Picture "@R 999.99"
	//    @li, 115 PSAY IIF(_TRB->RA_SITFOLH == "D","****"," ")
	
	li:=li+1
	
	_nTotal+=1
	
	_ccant:=_TRB3->RA_CC
	
	DbSelectArea("_TRB3")
	DbSkip()
Enddo

//@li, 56  PSAY "Total Func"
//@li, 78  PSAY _nTotal  Picture "@R 999"

li:=li+2
_trb3 -> (dbclosearea ())

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

Return

User Function _Gerafin()

_nVal1:=0
_nVal2:=0
_nVal3:=0
_nVal4:=0
_nVal5:=0
_nVal2:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"A","ZZL_QTE")
_nVal3:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"D","ZZL_QTE")
_nVal4:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"O","ZZL_QTE")
_nVal5:=POSICIONE("ZZL",3,xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"B","ZZL_QTE")

@ 150, 030 TO 350, 550 DIALOG oDlg1 TITLE "Valores/Qte Geracao Solicitacao de Compras"
@ 005, 005 Say "Valor"
@ 005, 045 Get _nVal1  Picture "@R 99,999.99" SIZE 115, 11
@ 025, 005 Say "Qte Cesta Func"
@ 025, 045 Get _nVal4  When .F. Picture "@R 999.99" SIZE 115, 11
@ 045, 005 Say "Qte Cesta Afas"
@ 045, 045 Get _nVal2  When .F. Picture "@R 999.99" SIZE 115, 11
@ 065, 005 Say "Qte Cesta Doaca"
@ 065, 045 Get _nVal3  When .F. Picture "@R 999.99" SIZE 115, 11
@ 085, 005 Say "Qte Cesta Bombeiros"
@ 085, 045 Get _nVal5  When .F. Picture "@R 999.99" SIZE 115, 11
@ 105, 125 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED

If MsgYesNo("Confirma a geraГЦo da solicitaГЦo de compras conforme Qte/Valores Informados ?")


Reclock("SC1",.T.)
SC1->C1_FILIAL := xFilial("SC1")
SC1->C1_NUM    := GetNumSC1(.T.)//GetSX8Num("SC1")
SC1->C1_ITEM   := "0001"
SC1->C1_PRODUTO :="RM02684"
SC1->C1_DESCRI :="CESTA BASICA"
SC1->C1_UM     :="UN"
SC1->C1_QUANT  := _nVal1+_nVal2+_nVal3+_nVal4+_nVal5
SC1->C1_CC     := "5604"
SC1->C1_DATPRF := DDATABASE
SC1->C1_LOCAL  := "01"
SC1->C1_EMISSAO := DDATABASE
SC1->C1_SOLICIT := "Almira"
SC1->C1_CLASS   := "1"
SC1->C1_USER    := __cuserid
SC1->C1_FILENT  := xFilial("SC1")
SC1->C1_QTDORIG  := _nVal1+_nVal2+_nVal3+_nVal4
SC1->C1_TIPO     := 1
MSUNLOCK()

Endif

Return

User Function _ContaRef

cQuery := "SELECT COUNT(RA_MAT) AS TOTREF FROM "
cQuery += RetSqlName('SRA') +" SRA, "+ RetSqlName('SRJ') + " SRJ, "+ RetSqlName('CTT') +  " CTT"
cQuery += " WHERE RA_CODFUNC = RJ_FUNCAO AND RA_CC = CTT_CUSTO AND CTT_DESC01 <> '' "
cQuery += " AND SRA.D_E_L_E_T_ <> '*' AND SRJ.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*'"
cQuery += " AND RA_CESTAB = 'S'"
cQuery += " AND RA_SITFOLH <> 'D'"
cQuery += " AND RA_FILIAL = '" + xFilial("SRA") + "'"
//cQuery += " ORDER BY RA_FILIAL,RA_MAT"

TCQUERY cQuery NEW ALIAS "_TRB4"

_TOTREF:=_TRB4->TOTREF

_trb4 -> (dbclosearea ())

DbSelectArea("ZZL")
DbSetOrder(3)
DbSeek(xFilial("ZZL")+SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)+"O",.F.)

If Found()
	Reclock("ZZL",.F.)
Else
	Reclock("ZZL",.T.)
Endif

ZZL->ZZL_FILIAL:=xFilial("ZZL")
ZZL->ZZL_REF   :=SUBSTR(DTOS(DDATABASE),5,2)+SUBSTR(DTOS(DDATABASE),1,4)
ZZL->ZZL_TIPO  :="O"
ZZL->ZZL_QTE   :=_TOTREF

MsUnlock()

dbSelectArea("ZZL")
dbSetOrder(1)

Return 
*/