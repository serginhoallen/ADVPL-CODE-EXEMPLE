#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_ZZ8  ³ Autor ³    Jose Vergani       ³ Data ³ 27/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Modelo2 Para cadastro de bonificacoes do tipo MixGold      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Diwibom Ltda.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ML_ZZ8()

Private _cCodProm := ""
Private _cDesProm := ""
Private _dDataIni := ""
Private _dDataFim := ""
Private _nQtdeLan := ""
Private _nQtdeMix := ""
Private _nQtdeBon := ""
Private _cPriori  := ""

Private cCadastro:= OemToAnsi("Cadastro de Bonificacao - MixGold")

Private aRotina  :=   { { "Pesquisar" , "AxPesqui"            , 0 , 1} ,;
								{ "Visualizar", 'U_ML_ZZ8A(,,2)'      , 0 , 2} ,;
								{ "Incluir"   , 'U_ML_ZZ8A(,,3)'      , 0 , 3} ,;
								{ "Alterar"   , 'U_ML_ZZ8A(,,4)'      , 0 , 4} ,;
								{ "Excluir"   , 'U_ML_ZZ8A(,,5)'      , 0 , 5} }

MBrowse(06,01,60,150,"ZZ8")

//Restaura a Integridade da Rotina
DbSelectArea("ZZ8")
DbSetOrder(1)
DbClearFilter()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_ZZ8A ³ Autor ³    Jose Vergani       ³ Data ³ 27/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ MBrowse Inclusao / Alteracao / Exclusao / Visualizacao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Diwibom Ltda.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//Chama a Funcao
User Function ML_ZZ8A(cAlias,nReg,_nOpcx)

//Montando aHeader
aNotFields  := {}
AADD(aNotFields,"ZZ8_KCODPR")
AADD(aNotFields,"ZZ8_KDESCP")
AADD(aNotFields,"ZZ8_KDTINI")
AADD(aNotFields,"ZZ8_KDTFIM")
AADD(aNotFields,"ZZ8_KQTDEL")
AADD(aNotFields,"ZZ8_KQTDEM")
AADD(aNotFields,"ZZ8_KQTDEB")
AADD(aNotFields,"ZZ8_KPRIOP")

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ZZ8")
nUsado  := 0
aHeader := {}
aCols   := {}
Do While !Eof() .And. SX3->X3_ARQUIVO == "ZZ8"
	If X3Uso(SX3->X3_USADO) .And.;
		cNivel >= SX3->X3_NIVEL .And.;
		SX3->X3_CONTEXT <> "V" .And.;
		( aScan( aNotFields, Upper( AllTrim( X3_CAMPO ) ) ) == 0.00 )
		
		AADD(aHeader, {   AllTrim(X3Titulo()),;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT } )
		
		nUsado++
	EndIf
	DbSelectArea("SX3")
	DbSkip()
Enddo

//Montando aCols
If _nOpcx == 3     // Inclusao
	AADD(aCols,Array(nUsado+1))
	For nX := 1 To nUsado
		aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
	Next nX
	aCols[Len(aCols)][nUsado+1] := .F.
Else         // Alteracao
	DbSelectArea("ZZ8")     // Restricoes das Marcacoes
	xChv := (xFilial()+ZZ8->ZZ8_KCODPR)
	DbSetOrder(1)
	DbSeek(xChv)
	Do While !Eof() .And. ZZ8->ZZ8_FILIAL+ZZ8->ZZ8_KCODPR == xChv
		AADD(aCols,Array(nUsado+1))
		For nX := 1 To nUsado
			If ( aHeader[nX,10] !=  "V" )
				aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX,2]))
			Else
				aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
			EndIf
		Next nX
		aCols[Len(aCols)][nUsado+1] := .F.
		DbSelectArea("ZZ8")
		DbSkip()
	Enddo
	DbSeek(xChv)
	
Endif

//Variaveis do Cabecalho do Modelo 2
If _nOpcx == 3     // Inclusao
	_cCodProm := CriaVar("ZZ8_KCODPR",.T.)
	_cDesProm := CriaVar("ZZ8_KDESCP",.T.)
	_dDataIni := CriaVar("ZZ8_KDTINI",.T.)
	_dDataFim := CriaVar("ZZ8_KDTFIM",.T.)
	_nQtdeLan := CriaVar("ZZ8_KQTDEL",.T.)
	_nQtdeMix := CriaVar("ZZ8_KQTDEM",.T.)
	_nQtdeBon := CriaVar("ZZ8_KQTDEB",.T.)
	_cPriori  := CriaVar("ZZ8_KPRIOP",.T.)
Else              // Alteracao
	DbSelectArea("ZZ8")
	_cCodProm := ZZ8->ZZ8_KCODPR
	_cDesProm := ZZ8->ZZ8_KDESCP
	_dDataIni := ZZ8->ZZ8_KDTINI
	_dDataFim := ZZ8->ZZ8_KDTFIM
	_nQtdeLan := ZZ8->ZZ8_KQTDEL
	_nQtdeMix := ZZ8->ZZ8_KQTDEM
	_nQtdeBon := ZZ8->ZZ8_KQTDEB
	_cPriori  := ZZ8->ZZ8_KPRIOP
Endif

//Variaveis do Cabecalho do Modelo 2

//Titulo da Janela
cTitulo:="Cadastro de Bonificacao MixGold"

//Array com descricao dos campos do Cabecalho do Modelo 2
aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.
AADD(aC,{"_cCodProm" ,{15,005} ,"Cod Promo."  ,"@!"        ,'Existchav("ZZ8",_cCodProm)'                        , .F., IIF(_nOpcx==3,.T.,.F.)})
AADD(aC,{"_cPriori"  ,{15,075} ,"Prioridade"  ,"@!"        ,'Pertence("12345")'                                 , .F., IIF(_nOpcx==3,.T.,.T.)})
AADD(aC,{"_dDataIni" ,{15,125} ,"Dt.Inicio"   ,"@D"        ,''                                                  , .F., IIF(_nOpcx==3,.T.,.T.)})
AADD(aC,{"_dDataFim" ,{15,205} ,"Dt.Fim"      ,"@D"        ,''                                                  , .F., IIF(_nOpcx==3,.T.,.T.)})
AADD(aC,{"_nQtdeLan" ,{28,005} ,"Qtd. Lanc"   ,"@E 999.99" ,'Positivo(_nQtdeLan) .Or. NaoVazio(_nQtdeLan)'      , .F., IIF(_nOpcx==3,.T.,.T.)})
AADD(aC,{"_nQtdeMix" ,{28,075} ,"Qtd. Mix"    ,"@E 999.99" ,'Positivo(_nQtdeMix) .Or. NaoVazio(_nQtdeMix)'      , .F., IIF(_nOpcx==3,.T.,.T.)})
AADD(aC,{"_nQtdeBon" ,{28,175} ,"Qtd. Bon."   ,"@E 999.99" ,'Positivo(_nQtdeBon) .Or. NaoVazio(_nQtdeBon)'      , .F., IIF(_nOpcx==3,.T.,.T.)})
AADD(aC,{"_cDesProm" ,{41,005} ,"Descricao"  ,"@!"        ,'NaoVazio(_cDesProm)'                               , .F., IIF(_nOpcx==3,.T.,.T.)})

//Array com descricao dos campos do Rodape do Modelo2
aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.
//AADD(aR,{"_cDesProm" ,{185,005} ,"Descricao"  ,"@!"        ,'NaoVazio(_cDesProm)'                               , .F., IIF(_nOpcx==3,.T.,.T.)})

//Array com coordenadas da GetDados no modelo2
aCGD   := {100,2,100,393} //180 - 175 //{44,5,118,315}
aCordw := {115,2,516,800} //120 - 115

//Validacoes na GetDados da Modelo 2
_cLinhaOk  := "ExecBlock('ML_SZGV',.F.,.F.,{_nQtdeBon})"
_cTudoOk   := "AllwaysTrue()"

//Chamada da Modelo2
/*
// cTitulo      Caracter              Titulo da janela
//   aC          Vetor                  Array com os campos do cabeçalho
//   aR          Vetor                  Array com os campos do rodapé
//   aGd         Vetor                  Array com as posições para edição dos itens (GETDADOS)
//   nOp         Numérico               Modo de operação (3 ou 4 altera e inclui itens, 6 altera mas não inclui itens, qualquer outro número só visualiza os itens)
//  cLinhaOk     Caracter               Função para validação da linha.
//  cTudoOk      Caracter               Função para validação na confirmação.
//  aGetsD       Vetor                  Array com gets editáveis
//  bF4          Bloco de código        Bloco de código para tecla F4
//  cIniCpos     Caracter               String com nome dos campos que devem ser inicializados ao teclar seta para baixo.
//  nMax         Numérico               Quantidade Máxima de ítens da GetDados
//  aCordW       Vetor                  Coordenadas para montagem da dialog
//  lDelGetD     Lógico                 Determina se as linas da GetDados podem ser deletadas ou não
//  lMaximazed   Lógico                 Se a tela virá Maximizada
//  aButtons     Vetor                  Array com botões do usuário
*/
lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,_nOpcx,_cLinhaOk,_cTudoOk,,,,999999,aCordw,.T.,.T.,)
lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,_nOpcx,_cLinhaOk,_cTudoOk,,,,999999,,.T.,.T.,)

If lRetMod2 .And. (_nOpcx == 3 .Or. _nOpcx == 4)  // Incluiu,Alterou e Confirmou
	
	aRegNo    := {}
	lGravou   := .F.
	lTravou   := .T.
	nX        := 0
	nY        := 0
	nUsado    := Len(aHeader)
	bCampo    := {|nCPO| Field(nCPO) }
	
	//Guarda os registro para reaproveita-los
	DbSelectArea("ZZ8")
	xChv := (xFilial("ZZ8")+_cCodProm)
	DbSetOrder(1)
	DbSeek(xChv)
	Do While !Eof() .And. ZZ8->ZZ8_FILIAL+ZZ8->ZZ8_KCODPR == xChv
		AADD(aRegNo,Recno())
		DbSelectArea("ZZ8")
		DbSkip()
	Enddo
	
	//Grava os itens
	For nX := 1 To Len(aCols)
		lTravou := .F.
		If nX <= Len(aRegNo)
			DbSelectArea("ZZ8")
			DbGoTo(aRegNo[nX])
			RecLock("ZZ8")
			lTravou := .T.
		EndIf
		If ( !aCols[nX][nUsado+1] )
			If !lTravou
				RecLock("ZZ8",.T.)
			EndIf
			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					ZZ8->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
				EndIf
			Next nY
			ZZ8->ZZ8_FILIAL := xFilial("ZZ8")
			ZZ8->ZZ8_KCODPR := _cCodProm
			ZZ8->ZZ8_KDESCP := _cDesProm
			ZZ8->ZZ8_KDTINI := _dDataIni
			ZZ8->ZZ8_KDTFIM := _dDataFim
			ZZ8->ZZ8_KQTDEL := _nQtdeLan
			ZZ8->ZZ8_KQTDEM := _nQtdeMix
			ZZ8->ZZ8_KQTDEB := _nQtdeBon
			ZZ8->ZZ8_KPRIOP := _cPriori
			MsUnLock("ZZ8")
			lGravou := .T.
		Else
			If lTravou
				ZZ8->(DbDelete())
			EndIf
		EndIf
		MsUnLock()
	Next nX
	
Elseif lRetMod2 .And. _nOpcx == 5      // Excluiu e Confirmou
	
	DbSelectArea("ZZ8")
	DbSetOrder(1)
	For l:=1 To Len(aCols)
		If DbSeek(xFilial("ZZ8")+_cCodProm)
			RecLock("ZZ8",.F.)
			DbDelete()
			MsUnLock("ZZ8")
		Endif
	Next
	
Endif

SysRefresh()

Return(.T.)

//Valida Linha do Produto a ser bonificado
//paramixb[1] - quantidade total a bonificar
User Function ML_SZGV()

Local _aArea  := GetArea()
Local nX      := 0
Local nTotBon := 0
Local lVolta  := .T.

If !GDDeleted( n )
	If lVolta
		//-- Verifica campos obrigatorios
		lVolta := MaCheckCols( aHeader, aCols, n )
	EndIf
	If lVolta
		//-- Verifica chave duplicada
		lVolta := GDCheckKey( { "ZZ8_KCODPR", "ZZ8_KDTINI", "ZZ8_KCODGR", "ZZ8_KCDSUB", "ZZ8_KCDPRD" }, 4 )
	EndIf
	If lVolta
	   //-- Verifica se a quantidade a bonificar é maior do que a inform
	   For nX:=1 To Len(aCols)	      
	      If acols[nX][Len(aHeader)+1] != .T. // testa se a linha esta deletada
	         nTotBon += aCols[nX][7] //soma o total das bonificacoes
	      EndIf
	   Next nX
	   If nTotBon > paramixb[1]
	      MsgInfo("A quantidade de produtos a bonificar é maior do que o informado. Verifique.")
	      lVolta := .F.
	   EndIf
	EndIf
Endif
RestArea(_aArea)

Return(lVolta)