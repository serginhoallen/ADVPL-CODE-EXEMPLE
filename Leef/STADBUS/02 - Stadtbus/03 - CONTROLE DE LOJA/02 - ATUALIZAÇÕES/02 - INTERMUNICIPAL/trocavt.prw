#include "rwmake.ch"
#include "protheus.ch"

/*/{Protheus.doc} TROCAVT
 Troca de Vale Transporte (Alteracoes na Tarifa) 
@author Stadtbus
@since 01/06/2008
@version 1.0
@table SX3,SZ9,SA1,SX1
/*/User Function TROCAVT()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  TROCAVT ³ Autor ³     Jeferson Rech     ³ Data ³ Jun/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Troca de Vale Transporte (Alteracoes na Tarifa)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Local aCampos:= {}

Private cCadastro := OemToAnsi("Troca de Vale Transporte (Alteracoes na Tarifa)")
Private cMarca    := GetMark()
Private lRet      := .F.

Private aRotina   := {  { OemToAnsi("Pesquisar")  ,"U_xPRE_Pesq" ,0,1},;
{ OemToAnsi("Atualiza"   )  ,"U_xPRE_Upda" ,0,3} }

aCampos:={}
AADD(aCampos,{"OK"       ,"C",02,0})
aTam:=TamSX3("Z9_DTEMISS")
AADD(aCampos,{"DTEMISS"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_NUMERO")
AADD(aCampos,{"NUMERO"   ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_SERIE")
AADD(aCampos,{"SERIE"    ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_TARIFA")
AADD(aCampos,{"TARIFA"   ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_CLIENTE")
AADD(aCampos,{"CLIENTE"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_LOJACLI")
AADD(aCampos,{"LOJACLI"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("A1_NOME")
AADD(aCampos,{"NOMECLI"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_ORIGEM")
AADD(aCampos,{"ORIGEM"   ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_DESCORI")
AADD(aCampos,{"DESCORI"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_DESTINO")
AADD(aCampos,{"DESTINO"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_DESCDES")
AADD(aCampos,{"DESCDES"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_QTDVALE")
AADD(aCampos,{"QTDVALE"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_TXMANUT")
AADD(aCampos,{"TXMANUT"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_SEGURO")
AADD(aCampos,{"SEGURO"   ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_TOTAL")
AADD(aCampos,{"TOTAL"    ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_DATA")
AADD(aCampos,{"XDATA"    ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("Z9_IDSZ9")
AADD(aCampos,{"IDSZ9"    ,aTam[3],aTam[1],aTam[2]})
AADD(aCampos,{"RECNOZ9"  ,"N",12,0})

lInverte  := .F.  // Trazer os Itens Marcados (Tomar cuidado se alterar esse conteudo)
cNomeArq  := CriaTrab(aCampos)
cIndOrdPag:= CriaTrab(Nil,.F.)

If Select("TRB") <> 0
	DbSelectArea("TRB")
	DbCloseArea()
EndIf
DbUseArea( .T., __cRDDNTTS, cNomeArq,"TRB", if(.F. .Or. .F., !.F., NIL), .F. )
IndRegua("TRB",cNomeArq,"NUMERO+SERIE",,,OemToAnsi("Selecionando Registros..."))

Processa({|lEnd| lRet:= _Carregar()},,OemToAnsi("Preparando Dados..."))

If lRet  // Se tem Dados
	
	DbSelectArea('SX3')
	_nOrdem := IndexOrd()
	DbSetOrder(2)
	
	aCampos := {}
	AADD(aCampos,{"OK"        ,""," "})
	SX3->(DbSeek("Z9_DTEMISS"))
	AADD(aCampos,{"DTEMISS"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_NUMERO"))
	AADD(aCampos,{"NUMERO"    ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_SERIE"))
	AADD(aCampos,{"SERIE"     ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_CLIENTE"))
	AADD(aCampos,{"CLIENTE"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_LOJACLI"))
	AADD(aCampos,{"LOJACLI"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("A1_NOME"))
	AADD(aCampos,{"NOMECLI"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_ORIGEM"))
	AADD(aCampos,{"ORIGEM"    ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_DESCORI"))
	AADD(aCampos,{"DESCORI"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_DESTINO"))
	AADD(aCampos,{"DESTINO"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_DESCDES"))
	AADD(aCampos,{"DESCDES"   ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_QTDVALE"))
	AADD(aCampos,{"QTDVALE"   ,"",X3Titulo(),"@E 999,999,999.99"})
	SX3->(DbSeek("Z9_TARIFA"))
	AADD(aCampos,{"TARIFA"    ,"",X3Titulo(),"@E 999,999,999.99"})
	SX3->(DbSeek("Z9_TXMANUT"))
	AADD(aCampos,{"TXMANUT"   ,"",X3Titulo(),"@E 999,999,999.99"})
	SX3->(DbSeek("Z9_SEGURO"))
	AADD(aCampos,{"SEGURO"    ,"",X3Titulo(),"@E 999,999,999.99"})
	SX3->(DbSeek("Z9_TOTAL"))
	AADD(aCampos,{"TOTAL"     ,"",X3Titulo(),"@E 999,999,999.99"})
	SX3->(DbSeek("Z9_DATA"))
	AADD(aCampos,{"XDATA"     ,"",X3Titulo(),"@!"})
	SX3->(DbSeek("Z9_IDSZ9"))
	AADD(aCampos,{"IDSZ9"     ,"",X3Titulo(),"@!"})
	
	DbSetOrder(_nOrdem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MarkBrow("TRB","OK",,aCampos,lInverte,cMarca,"U_xMAllMk()",,,,"U_xMMk()")
	
Endif

DbSelectArea("TRB")
DbCloseArea()
If File(cNomeArq+GetDBExtension())
	Ferase(cNomeArq+GetDBExtension())
	Ferase(cNomeArq+OrdBagExt())
	Ferase(cIndOrdPag+OrdBagExt())
EndIf

DbSelectArea("SZ9")
DbSetOrder(1)
DbClearFilter()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³xPRE_Pesq ³ Autor ³     Jefeson Rech       ³      ³ Mai/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³ Pesquisa em Arquivo de Trabalho                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
User Function xPRE_Pesq(cAlias,nReg,nOpcx)
Local oCbx,oDlgPesq

cCampo  := Space(15)
cOrd    := OemToAnsi("Numero")
aOrd    := {}
Aadd(aOrd,OemToAnsi("Numero"))
Aadd(aOrd,OemToAnsi("ID SZ9"))
Aadd(aOrd,OemToAnsi("Cliente + Loja"))
DEFINE MSDIALOG oDlgPesq FROM  5, 5 TO 140, 350 PIXEL TITLE OemToAnsi("Pesquisar")

@ 05, 05  COMBOBOX oCBX VAR cOrd ITEMS aOrd  SIZE 165,12 PIXEL OF oDlgPesq
@ 22, 05  GET cCampo SIZE 165,10  PIXEL

DEFINE SBUTTON FROM 40, 100  TYPE 1 ACTION _Buscar(oDlgPesq) ENABLE
DEFINE SBUTTON FROM 40, 135  TYPE 2 ACTION (oDlgPesq:End())  ENABLE
ACTIVATE MSDIALOG oDlgPesq CENTERED
Return(.T.)

Static Function _Buscar(oDlgPesq)
orden:="NUMERO"
Do Case
	case cord==OemToAnsi("Numero")
		orden:="NUMERO+SERIE+DTOS(XDATA)"
	case cord==OemToAnsi("ID SZ9")
		orden:="IDSZ9+DTOS(XDATA)"
	case cord==OemToAnsi("Cliente + Loja")
		orden:="CLIENTE+LOJACLI+DTOS(XDATA)+IDSZ9"
EndCase
IndRegua("TRB",cIndOrdPag,orden,,,OemToAnsi("Ordenando por ")+ cord)
DbSelectArea("TRB")
TRB->(DbSeek(Alltrim(cCampo),.T.))
oDlgPesq:End()
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³xPRE_Upda  ³ Autor ³   Jeferson Rech      ³ Data ³ Mai/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Atualizacao - Detalhe das Pre-NFs              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function xPRE_Upda()

Local lOk     := .T.

If lOk
	Processa({|lEnd| Atualiza()})
	CloseBrowse()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Atualiza ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Atualiza()

Local _x         := 0
Local _aRecno    := {}
Local _nCredito  := 0
Local _cValesTro := ""
Local _cCliente  := ""
Local _cLojaCli  := ""
Local _cFaixa    := ""
Local _cNumAnt   := ""
Local _cNumero   := ""

DbSelectArea("TRB")
nTotalTRB := RecCount()
ProcRegua(nTotalTRB,21,04)
DbGoTop()
Do While !Eof()
	IncProc()
	If IsMark("OK",cMarca)
		Aadd(_aRecno,{TRB->RECNOZ9})
		_nCredito  += TRB->TOTAL
		_cCliente  := TRB->CLIENTE
		_cLojaCli  := TRB->LOJACLI
		_cNumero   := Alltrim(TRB->NUMERO)
		If Empty(_cFaixa)
			_cFaixa    += _cNumero
		Endif
		
		//_cValesTro += IIf(!Empty(_cValesTro),"/","")+Alltrim(TRB->NUMERO)
		If !Empty(_cNumAnt) .And. Soma1(_cNumAnt) <> _cNumero
			_cFaixa    += " - "+_cNumAnt
			_cValesTro += IIf(!Empty(_cValesTro)," / ","")+Alltrim(_cFaixa)
			_cFaixa    := _cNumero
		Endif
		
		_cNumAnt   := _cNumero
	EndIf
	DbSelectArea("TRB")
	DbSkip()
Enddo

_cFaixa    += " - "+_cNumAnt
_cValesTro += IIf(!Empty(_cValesTro)," / ","")+Alltrim(_cFaixa)
_cFaixa    := ""

If _nCredito > 0
	// Chama rotina de Geracao / Impressao dos Vales Transportes
	ExecBlock("ML_IMVA",.F.,.F.,{_nCredito,_cValesTro,_cCliente,_cLojaCli})
Else
	MsgInfo("NAO selecionado nenhum Vale Transporte para troca.","Atencao!")
Endif

// Cancela os Vales que foram base para geracao
For _x:= 1 To Len(_aRecno)
	DbSelectArea("SZ9")
	MsGoTo(_aRecno[_x][1])
	If !Eof()
		RecLock("SZ9",.F.)
		SZ9->Z9_SIT := 'C'
		MsUnlock("SZ9")
	EndIf
Next _x

DbSelectArea("TRB")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  _Carregar ³ Autor ³    Jeferson Rech    ³ Data ³ Mai/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca as informacoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _Carregar()

cPerg := Padr("PRE-"+cFilAnt,Len(SX1->X1_GRUPO))
ValidPerg()
If !Pergunte(cPerg,.T.)
	Return(.F.)
Endif

cAliasTmp := GetNextAlias()
aStruSZ9  := SZ9->( dbStruct() )
cQuery := " SELECT SZ9.*, SA1.A1_NOME "
cQuery += " FROM "
cQuery += RetSqlName("SA1")+" SA1, "
cQuery += RetSqlName("SZ9")+" SZ9  "
cQuery += " WHERE "
cQuery += " SA1.A1_FILIAL='"+xFilial("SA1")+"' AND "
cQuery += " SZ9.Z9_FILIAL='"+xFilial("SZ9")+"' AND "
cQuery += " SZ9.Z9_CLIENTE  = SA1.A1_COD       AND "
cQuery += " SZ9.Z9_LOJACLI  = SA1.A1_LOJA      AND "
cQuery += " SZ9.Z9_CLIENTE  = '" + mv_par01 + "' AND "
cQuery += " SZ9.Z9_LOJACLI  = '" + mv_par02 + "' AND "
cQuery += " SZ9.Z9_DATA    between '" + Dtos(mv_par03) + "' AND '" + Dtos(mv_par04) + "' AND "
cQuery += " SZ9.Z9_DTEMISS between '" + Dtos(mv_par05) + "' AND '" + Dtos(mv_par06) + "' AND "
cQuery += " SZ9.Z9_NUMERO  between '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += " SZ9.Z9_SIT     <> 'C' AND "
cQuery += " SZ9.Z9_NUMORC  <> '      ' AND "
cQuery += " SZ9.D_E_L_E_T_ = ' ' AND "
cQuery += " SA1.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SZ9.Z9_NUMERO, SZ9.Z9_SERIE "
cQuery := ChangeQuery( cQuery )

DbUseArea( .t., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .f., .t. )

For nLoop := 1 To Len( aStruSZ9 )
	If aStruSZ9[ nLoop, 2 ] <> "C"
		TcSetField( cAliasTmp, aStruSZ9[nLoop,1],aStruSZ9[nLoop,2],aStruSZ9[nLoop,3],aStruSZ9[nLoop,4])
	EndIf
Next nLoop

Do While !( cAliasTmp )->(Eof())
	
	DbSelectArea("TRB")
	DbSeek((cAliasTmp)->Z9_NUMERO+(cAliasTmp)->Z9_SERIE)
	If Found()
		RecLock("TRB",.F.)
	Else
		RecLock("TRB",.T.)
	Endif
	Replace TRB->OK        With If(lInverte, cMarca, "  ")
	Replace TRB->NUMERO    With (cAliasTmp)->Z9_NUMERO
	Replace TRB->SERIE     With (cAliasTmp)->Z9_SERIE
	Replace TRB->DTEMISS   With (cAliasTmp)->Z9_DTEMISS
	Replace TRB->CLIENTE   With (cAliasTmp)->Z9_CLIENTE
	Replace TRB->LOJACLI   With (cAliasTmp)->Z9_LOJACLI
	Replace TRB->NOMECLI   With (cAliasTmp)->A1_NOME
	Replace TRB->ORIGEM    With (cAliasTmp)->Z9_ORIGEM
	Replace TRB->DESCORI   With (cAliasTmp)->Z9_DESCORI
	Replace TRB->DESTINO   With (cAliasTmp)->Z9_DESTINO
	Replace TRB->DESCDES   With (cAliasTmp)->Z9_DESCDES
	Replace TRB->QTDVALE   With (cAliasTmp)->Z9_QTDVALE
	Replace TRB->TXMANUT   With (cAliasTmp)->Z9_TXMANUT
	Replace TRB->SEGURO    With (cAliasTmp)->Z9_SEGURO
	Replace TRB->TOTAL     With (cAliasTmp)->Z9_TOTAL
	Replace TRB->XDATA     With (cAliasTmp)->Z9_DATA
	Replace TRB->IDSZ9     With (cAliasTmp)->Z9_IDSZ9
	Replace TRB->RECNOZ9   With (cAliasTmp)->R_E_C_N_O_
	MsUnLock()
	
	( cAliasTmp )->( dbSkip() )
EndDo

( cAliasTmp )->( dbCloseArea() )
DbSelectArea("SZ9")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia de registros em TRB.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGotop()
If Bof() .And. Eof()
	cMsg := OemToAnsi("Nao existem registros no arquivo em pauta!")
	MsgStop( cMsg )
	Return(.F.)
EndIf

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ xMAllMk    ³ Autor ³    Jeferson Rech    ³ Data ³ Mai/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca todos os Registros da MarkBrowse()                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function xMAllMk()

Local aAreaAnt := GetArea()

DbSelectArea("TRB")
DbGoTop()
Do While !Eof()
	
	U_xMMk()  // Marca / Desmarca e Atualiza as informacoes
	
	DbSelectArea("TRB")
	DbSkip()
EndDo

MarkBRefresh()
RestArea(aAreaAnt)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³xMMk       ³ Autor ³     Jeferson Rech    ³ Data ³ Mai/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca o Registro Posicionado da MarkBrowse()               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function xMMk()

Local aAreaAnt := GetArea()

If IsMark("OK",cMarca)
	Reclock('TRB',.F.)
	TRB->OK           := Space(Len(TRB->OK))
	MsUnlock()
Else
	Reclock('TRB',.F.)
	TRB->OK           := cMarca
	MsUnlock()
EndIf

RestArea(aAreaAnt)
Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Cliente            ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"02","Loja               ?","","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Data Emissao De    ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data Emissao Ate   ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Data Validade De   ?","","","mv_ch5","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Data Validade Ate  ?","","","mv_ch6","D",08,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Numero Vale De     ?","","","mv_ch7","C",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Numero Vale Ate    ?","","","mv_ch8","C",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

DbSelectArea(cAlias)
Return