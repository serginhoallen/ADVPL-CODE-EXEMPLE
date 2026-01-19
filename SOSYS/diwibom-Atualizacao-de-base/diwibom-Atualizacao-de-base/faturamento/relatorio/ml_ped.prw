#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_PED  ³ Autor ³ Jose Vergani        ³ Data ³ 18/12/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Impressao do Pedido de Venda                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_PED()

Local cDesc1         := "Este programa ira imprimir os pedidos de venda conforme parametros."
Local cDesc2         := ""
Local cDesc3         := ""
Local cPict          := ""
Local nLin           := 80
local _aRegsPerg     := {}
local _aHelpPerg     := {}
Local imprime        := .T.
Local aOrd           := {}
Private Cabec1       := ""
Private Cabec2       := ""
private _sCabec3     := "Codigo         Descricao                                   Quantidade   UM  TES         Vlr Unit            Valor total    Entrega"
Private titulo       := "Pedido de Venda"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "ML_PED"
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "ML_PED"
Private cPerg        := Padr("ML_PED",Len(SX1->X1_GRUPO))
Private cString      := "SC5"

// Monta perguntas
_aRegsPerg = {}
//               GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01          DEFSPA1 DEFENG1 CNT01 VAR02 DEF02        DEFSPA2 DEFENG2 CNT02 VAR03 DEF03 DEFSPA3 DEFENG3 CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     GRPSXG
aadd(_aRegsPerg,{cPerg, "01", "Metodo de impressao          ?", "",    "",    "mv_ch1", "N", 1,  0,  0,     "C", "",   "mv_par01", "Intercalado", "",     "",     "",   "",   "Intervalo", "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",    ""})
aadd(_aRegsPerg,{cPerg, "02", "Pedidos (quando intercalado) ?", "",    "",    "mv_ch2", "C", 60, 0,  0,     "G", "",   "mv_par02", "",            "",     "",     "",   "",   "",          "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SC5", ""})
aadd(_aRegsPerg,{cPerg, "03", "Pedido de (quando intervalo) ?", "",    "",    "mv_ch3", "C", 6,  0,  0,     "G", "",   "mv_par03", "",            "",     "",     "",   "",   "",          "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SC5", ""})
aadd(_aRegsPerg,{cPerg, "04", "Pedido ate (quando intervalo)?", "",    "",    "mv_ch4", "C", 6,  0,  0,     "G", "",   "mv_par04", "",            "",     "",     "",   "",   "",          "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "SC5", ""})
aadd(_aRegsPerg,{cPerg, "05", "Tipo de relatorio            ?", "",    "",    "mv_ch5", "N", 1,  0,  0,     "C", "",   "mv_par05", "Analitico",   "",     "",     "",   "",   "Sintetico", "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",    ""})
aadd(_aRegsPerg,{cPerg, "06", "Numero de vias               ?", "",    "",    "mv_ch6", "N", 2,  0,  0,     "G", "",   "mv_par06", "",            "",     "",     "",   "",   "",          "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",    ""})

//                 Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
aadd (_aHelpPerg, {"01", {"Indica se o filtro da numeracao dos pe- ", "didos vai considerar pedidos especificos", "(digitados um a um) ou um intervalo.    "}})
aadd (_aHelpPerg, {"02", {"Pedidos especificos (quando usada opcao ", "'Intercalada'). Informar separados por  ", "barras. Ex.: 516001/516300/000010       "}})
aadd (_aHelpPerg, {"03", {"Pedido inicial (quando usada opcao de   ", "impressao por intervalo)                "}})
aadd (_aHelpPerg, {"04", {"Pedido final (quando usada opcao de     ", "impressao por intervalo)                "}})
aadd (_aHelpPerg, {"05", {"Informe o tipo de relatorio a imprimir. "}})
aadd (_aHelpPerg, {"06", {"Numero de vias a imprimir.              "}})

U_ValPerg (cPerg, _aRegsPerg, _aHelpPerg)
Pergunte(cPerg,.F.)

//Monta a interface padrao com o usuario
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,Tamanho,,.T.)
If nLastKey == 27
	Return
Endif
fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//Processamento. RPTSTATUS monta janela com a regua de processamento
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºDesc.     ³Funcao de impressao                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
local _aAreaQ    := {}
local _sAliasQ   := ""
SetRegua(RecCount())
         //        10        20        30        40        50        60        70        80        90       100       110
         //012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := "Pedido  Cliente                                          Cidade                     Rota  Emissao"
If mv_par05 == 1
   			//        10        20        30        40        50        60        70        80        90       100       110       120
   		   //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
   Cabec2 := "Codigo          Descricao                                   Qtd. Vend.   UM  TES   Valor Unitario            Valor Total  Emissao"
Else
   Cabec2 := ""
EndIf

_xCONT := 0

_aAreaQ := getarea ()
_sQuery := ""
_sQuery += " SELECT C5_NUM, "
_sQuery += "        C5_EMISSAO, "
_sQuery += "        C5_CLIENTE, "
_sQuery += "        C5_LOJAENT, "
_sQuery += "        C5_VEND1, "
_sQuery += "        C5_TIPO, "
_sQuery += "        C5_MENNOTA, "
_sQuery += "        C5_VOLUME1 "
_sQuery += "  FROM "+RetSQLName("SC5")+" SC5 "
_sQuery += " WHERE SC5.D_E_L_E_T_ = ''"
if mv_par01 == 1
	_sQuery += "   AND SC5.C5_NUM IN " + FormatIn (alltrim (mv_par02), "/")
else
	_sQuery += "   AND SC5.C5_NUM BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "'"
endif
_sQuery += "   AND SC5.C5_FILIAL   = '" + xfilial ("SC5") + "'"
_sQuery += " ORDER BY SC5.C5_NUM "
_sAliasQ = GetNextAlias()
DbUseArea(.t., 'TOPCONN', TcGenQry (,, _sQuery), _sAliasQ, .f., .t.)
TCSetField (_sAliasQ, "C5_EMISSAO", "D")
Do While ! (_sAliasQ) -> (eof ())
	
	IncRegua()              // Termometro de Impressao
	
	_xNumPed  := (_sAliasQ) -> C5_NUM
	_xEmissao := (_sAliasQ) -> C5_EMISSAO
	_xCliente := (_sAliasQ) -> C5_CLIENTE
	_xLojaCli := (_sAliasQ) -> C5_LOJAENT
	_xCodVen  := (_sAliasQ) -> C5_VEND1
	_xMenNota := (_sAliasQ) -> C5_MENNOTA
	_xTipo    := (_sAliasQ) -> C5_TIPO
	_nVolumes := (_sAliasQ) -> c5_volume1
	
	//Verifica o cancelamento pelo usuario
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//Impressao do cabecalho do relatorio
	If nLin > 57 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	
	If _xTipo == "D" .Or. _xTipo == "B"
		DbSelectArea("SA2")
		DbSetOrder(1)
		DbSeek(xFilial()+_xCliente+_xLojaCli)
		If Found()
			_xDesCli  := SA2->A2_NOME
			_xMunCli  := SA2->A2_MUN
		Else
			_xDesCli  := Replicate("?",40)
			_xMunCli  := Replicate("?",25)
		Endif
	Else
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial()+_xCliente+_xLojaCli)
		If Found()
			_xDesCli  := SA1->A1_NOME
			_xMunCli  := SA1->A1_MUN
		Else
			_xDesCli  := Replicate("?",40)
			_xMunCli  := Replicate("?",25)
		Endif
	Endif
	
	@ nLin, 000 PSAY _xNumPed                 //pedido
	@ nLin, 008 PSAY _xCliente+"-"+ALLTRIM(_xDesCli) //
	@ nLin, 057 PSAY ALLTRIM(_xMunCli)        //cidade
	@ nLin, 084 PSAY ALLTRIM(_xCodVen)                 //rota
	@ nLin, 090 PSAY DTOC(_xEmissao)          //data
	nLin:=nLin+1
	
	_xTOTAL   := 0
	If mv_par05 == 1
	   nLin:=nLin+1
		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial()+_xNumPed)
		Do While !Eof() .And. SC6->C6_FILIAL+SC6->C6_NUM == xFilial()+_xNumPed
			@ nLin, 001 PSAY SC6->C6_PRODUTO
			@ nLin, 016 PSAY SC6->C6_DESCRI
			@ nLin, 061 PSAY SC6->C6_QTDVEN  Picture "@E    99,999.99"
			@ nLin, 073 PSAY SC6->C6_UM
			@ nLin, 077 PSAY SC6->C6_TES
			@ nLin, 087 PSAY SC6->C6_PRCVEN  Picture "@E   999,999.99"
			@ nLin, 107 PSAY SC6->C6_VALOR   Picture "@E 99,999,999.99"
			@ nLin, 122 PSAY SC6->C6_ENTREG
			_xTOTAL   := _xTOTAL + SC6->C6_VALOR
			nLin:=nLin+1
		
		//Impressao do cabecalho do relatorio
		If nLin > 55
			Cabec(Titulo,_sCabec3,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		Endif
		
			DbSelectArea("SC6")
			DbSkip()
		Enddo
   EndIf
	_xCONT := _xCONT + 1
	
	If _xCONT >= mv_par06
		_xCONT := 0
		(_sAliasQ) -> (dbskip ())
		
		If mv_par05 == 1
		   nLin := nLin + 1
		EndIf
		
	Endif
	
Enddo
(_sAliasQ) -> (dbclosearea ())
restarea (_aAreaQ)

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	DbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()
Return
