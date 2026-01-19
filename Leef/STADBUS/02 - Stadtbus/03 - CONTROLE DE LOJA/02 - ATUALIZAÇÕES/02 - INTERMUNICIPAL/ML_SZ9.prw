#include "rwmake.ch"

/*/{Protheus.doc} ML_SZ9
(long_description)
@author Stadtbus
@since 01/08/2007
@version 1.0
@table SZ9,SX1,SA1,SL1,SE4,SB1,SF4,SED,SL2,SL4
/*/User Function ML_SZ9()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_SZ9  ³ Autor ³     Jeferson Rech     ³ Data ³ Ago/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de Vale Transportes                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Local _cCondicao := ""
Local _aIndSZ9   := {}

aCores    := {}
AADD(aCores,{"Z9_SIT<>'C' .and. Empty(Z9_NUMORC)"               ,"ENABLE"    })     // Impresso
AADD(aCores,{"Z9_SIT<>'C' .and. !Empty(Z9_NUMORC)"              ,"DISABLE"   })     // Orcamento
AADD(aCores,{"Z9_SIT=='C'"                                      ,"BR_PRETO"  })     // Cancelado

Private cCadastro   := "Vale Transportes - Intermunicipais"
Private bFiltraBrw  := {|| Nil}
Private cPerg       := Padr("ML_SZ9",Len(SX1->X1_GRUPO))

ValidPerg()
If !Pergunte(cPerg,.T.)
	Return
Endif

dbSelectArea("SZ9")
_cCondicao  := 'Z9_FILIAL=="' + xFilial("SZ9") + '"'
_cCondicao  += ' .And. Dtos(Z9_DATA) >= "' + Dtos(mv_par01)+ '"'
_cCondicao  += ' .And. Dtos(Z9_DATA) <= "' + Dtos(mv_par02)+ '"'

bFiltraBrw := {|| FilBrowse("SZ9",@_aIndSZ9,@_cCondicao) }
Eval(bFiltraBrw)

Private aRotina   :=  { {"Pesquisar"  ,"PesqBrw()" , 0, 1} ,;
{"Visualizar" ,"AxVisual"  , 0, 2} ,;
{"Canc. Indiv","U_canVlTr(SZ9->Z9_NUMERO,SZ9->Z9_SERIE)" , 0, 4} ,;
{"Canc. Todos","U_canTodo(SZ9->Z9_IDSZ9)" , 0, 4} ,;
{"Gera Orc."  ,"U_GeraOrc(SZ9->Z9_CLIENTE,SZ9->Z9_LOJACLI,SZ9->Z9_DATA)" , 0, 4} ,;
{"Legenda"    ,'U_SZ9LEGE_()'             , 0, 2} }

dbSelectArea("SZ9")
MBrowse( 06, 01, 22, 75,"SZ9",,,,,,aCores)

EndFilBrw("SZ9",_aIndSZ9)
Retindex("SZ9")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Integridade da Rotina                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SZ9")
DbSetOrder(1)
DbClearFilter()
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³canVlTr   ºAutor  ³Jose Vergani        º Data ³  12/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Dependente da funcao ML_SZ9 - criada para o cancelamento   º±±
±±º          ³ dos vale-transportes (Individualmente)                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para cliente Stadtbus                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function canVlTr(_cNumero,_cSerie)

Local _aArea     := GetArea()
Local _aAreaSZ9  := SZ9->(GetArea())

If MsgYesNo("Atencao! Você tem certeza que deseja cancelar este vale transporte?")
	
	DbSelectArea("SZ9")
	DbSetOrder(1)
	DbSeek(xFilial("SZ9")+_cNumero+_cSerie)
	If Found()
		If SZ9->Z9_SIT == 'C'
			MsgAlert("O vale transporte "+_cNumero+"/"+_cSerie+" já está cancelado.")
		Else
			RecLock("SZ9")
			SZ9->Z9_SIT := 'C'
			MsUnlock("SZ9")
			MsgInfo("O Vale transporte "+_cNumero+"/"+_cSerie+" foi cancelado com sucesso.")
		EndIf
	EndIf
EndIf

RestArea(_aAreaSZ9)
RestArea(_aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³CanTodo   ºAutor  ³   Jeferson Rech    º Data ³  Ago/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Dependente da funcao ML_SZ9 - criada para o cancelamento   º±±
±±º          ³ dos vale-transportes  (Toda a Sequencia)                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para cliente Stadtbus                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CanTodo(_cIDSZ9)

Local _aArea     := GetArea()
Local _aAreaSZ9  := SZ9->(GetArea())

If MsgYesNo("Atencao! Você tem certeza que deseja cancelar este Conjunto de vales transportes?")
	
	DbSelectArea("SZ9")
	DbSetOrder(2)
	DbSeek(xFilial("SZ9")+_cIDSZ9,.F.)
	Do While !Eof() .And. SZ9->Z9_FILIAL==xFilial("SZ9") .And. SZ9->Z9_IDSZ9 <= _cIDSZ9
		_cNumero := SZ9->Z9_NUMERO
		_cSerie  := SZ9->Z9_SERIE
		If SZ9->Z9_SIT == 'C'
			MsgAlert("O vale transporte "+_cNumero+"/"+_cSerie+" já está cancelado.")
		Else
			RecLock("SZ9")
			SZ9->Z9_SIT := 'C'
			MsUnlock("SZ9")
		EndIf
		DbSelectArea("SZ9")
		DbSkip()
	Enddo
	
EndIf

RestArea(_aAreaSZ9)
RestArea(_aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GeraOrc   ºAutor  ³   Jeferson Rech    º Data ³  Ago/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Orcamento de Venda para Futura Geracao de NF          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para cliente Stadtbus                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GeraOrc(_cCLIENTE,_cLOJACLI,_dDATA)

Local _aArea     := GetArea()
Local _aAreaSZ9  := SZ9->(GetArea())

Private _aRecno    := {}
Private _aMatriz   := {}
Private _xNUMORC   := ""
Private _nTotOrc   := 0
Private _k         := 0
Private _n         := 0
Private _nLinha    := 0
Private _xDESCRICAO:= ""
Private _xNUMDE    := ""
Private _xNUMATE   := ""
Private _xORIGEM   := ""
Private _xDESTINO  := ""

If MsgYesNo("Atencao! Confirma a geracao do Orcamento de vendas?")
	
	DbSelectArea("SZ9")
	DbSetOrder(3)
	DbSeek(xFilial("SZ9")+_cCLIENTE+_cLOJACLI+Dtos(_dDATA),.F.)
	Do While !Eof() .And. SZ9->Z9_FILIAL==xFilial("SZ9") .And. SZ9->Z9_CLIENTE+SZ9->Z9_LOJACLI == _cCLIENTE+_cLOJACLI .And. SZ9->Z9_DATA == _dDATA
		
		_lMESMO     := .T.
		_cIDSZ9     := SZ9->Z9_IDSZ9
		cWhile1     := "_cIDSZ9==SZ9->Z9_IDSZ9 .And. !Eof()"
		
		_xDESCRICAO:= ""
		_xNUMDE    := ""
		_xNUMATE   := ""
		_xORIGEM   := ""
		_xDESTINO  := ""
		
		DbSelectArea("SZ9")
		Do While _lMESMO .And. !Eof() // mesma
			
			// Diferente de Cancelado   e NAO gerado Orc
			If SZ9->Z9_SIT <> 'C' .And. Empty(SZ9->Z9_NUMORC)
				Aadd(_aRecno,{SZ9->(Recno())})
				_xQTDVALE  := 1 //SZ9->Z9_QTDVALE
				_xTARIFA   := SZ9->Z9_TARIFA
				_xSEGURO   := SZ9->Z9_SEGURO
				_xTAXA     := SZ9->Z9_TXMANUT
				_xTOTAL    := SZ9->Z9_TOTAL
				
				If SZ9->Z9_NUMERO < _xNUMDE .Or. Empty(_xNUMDE)
					_xNUMDE    := SZ9->Z9_NUMERO
				Endif
				
				If SZ9->Z9_NUMERO > _xNUMATE
					_xNUMATE   := SZ9->Z9_NUMERO
				Endif
				
				_xORIGEM   := Alltrim(SZ9->Z9_DESCORI)
				_xDESTINO  := Alltrim(SZ9->Z9_DESCDES)
				_xDESCRICAO:= Alltrim(_xNUMDE+"-"+_xNUMATE)+" / "+_xORIGEM+"-"+_xDESTINO
				
				// Verifica os possiveis valores
				For _k:= 1 to 3
					_xPRODUTO := ""
					If _k == 1  .And. _xTARIFA > 0  // Tarifa
						_xPRODUTO := Left("000101"+Space(15),15)
						_xPRUNIT  := _xTARIFA
						_xTOTAL   := _xTARIFA * _xQTDVALE
						_xIDSZ9   := SZ9->Z9_IDSZ9
					Endif
					If _k == 2  .And. _xSEGURO > 0  // Seguro
						_xPRODUTO := Left("000102"+Space(15),15)
						_xPRUNIT  := _xSEGURO
						_xTOTAL   := _xSEGURO * _xQTDVALE
						_xIDSZ9   := ""
					Endif
					If _k == 3  .And. _xTAXA > 0  // Taxa Manutencao
						_xPRODUTO := Left("000103"+Space(15),15)
						_xPRUNIT  := _xTAXA
						_xTOTAL   := _xTAXA   * _xQTDVALE
						_xIDSZ9   := ""
					Endif
					
					If !Empty(_xPRODUTO) .And. _k <> 3   // Taxa nao soma no preco
						// Acumula na Matriz
						_nCol := aScan(_aMatriz,{|x|x[1]+x[6]==_xPRODUTO+_xIDSZ9})
						If _nCol == 0
							Aadd (_aMatriz, {_xPRODUTO,_xQTDVALE,_xPRUNIT,_xTOTAL,_xDESCRICAO,_xIDSZ9})
						Else
							_aMatriz[_nCol,2] += _xQTDVALE
							_aMatriz[_nCol,3] := _xPRUNIT
							_aMatriz[_nCol,4] += _xTOTAL
							_aMatriz[_nCol,5] := _xDESCRICAO
							_aMatriz[_nCol,6] := _xIDSZ9
						Endif
					Endif
				Next _k
			EndIf
			
			DbSelectArea("SZ9")
			DbSkip()
			If &(cWhile1)
				Loop
			Else
				_lMESMO:=.F.
			EndIf
		Enddo
		
		DbSelectArea("SZ9")
	Enddo
	
	// Ordena
	aSort(_aMatriz,,,{|x,y| x[1]+x[6]<y[1]+y[6]})
	
//    u_sHOWaRRAY(_aMatriz)
	//        u_sHOWaRRAY(_aRecno)
	
	If Len(_aRecno) > 0 .And. Len(_aMatriz) > 0
		
		GeraOrc1()
		
	Endif
	
Endif

RestArea(_aAreaSZ9)
RestArea(_aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SZ9LEGE_  ³ Autor ³     Jeferson Rech     ³ Data ³ Set/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Legenda                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function SZ9LEGE_()

Local aLegenda := {        ;
{"ENABLE"    ,"Impresso"   },;
{"DISABLE"   ,"Orcamento"  },;
{"BR_PRETO"  ,"Cancelado"  } }

BrwLegenda(cCadastro,"Legenda" ,aLegenda)
Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01     /D1/DS/DE/Cn/V2/D2/DS/DE/Cn/V3/D3/DS/DE/Cn/V4/D4/DS/DE/Cn/V5/D5/DS/DE/Cn/F3/GRPSXG
AADD(aRegs,{cPerg,"01","Data Inicial        ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data Final          ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraOrc1()

DbSelectArea("SZ9")
MsGoTo(_aRecno[1][1])

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+SZ9->Z9_CLIENTE+SZ9->Z9_LOJACLI)

_cCliPed  := SA1->A1_COD
_cLojaCli := SA1->A1_LOJA
_cNomeCli := SA1->A1_NOME
_cTipoCli := SA1->A1_TIPO
_cEndCob  := SA1->A1_ENDCOB
_cEndEnt  := SA1->A1_ENDENT
_cEstCli  := SA1->A1_EST
xNAT_CLI  := SA1->A1_NATUREZ

_xNUMORC  := Criavar("L1_NUM",.T.)    // Novo numero ja com inicializador padrao
If SL1->(Dbseek(xFilial("SL1")+_xNUMORC,.F.))
	MsgBox("Problemas no arquivo sequencial: Numero "+_xNUMORC+" ja existe!","Erro","STOP")
	Do While __lSX8
		RollBackSxe()
	Enddo
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega dados da cond pagamento     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cCondPag  := "100"     // A vista
_cVendedor := "000001"  // Vendedor Padrao

DbSelectArea("SE4")
DbSetOrder(1)
DbSeek(xFilial("SE4")+_cCondPag)
_cFormaPg := SE4->E4_FORMA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento de Troca de Vales        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SZ9->Z9_TROVL) .And. SZ9->Z9_TROCRED > 0
	// Leitura da Matriz com os Produtos Ja Acumulados
	For _nLinha := 1 to Len(_aMatriz)
		_cProduto := _aMatriz[_nLinha,1]
		// Vale
		If _cPRODUTO == Left("000101"+Space(15),15)
			_xQTDVALE := _aMatriz[_nLinha,2]
			_xTOTAL   := _aMatriz[_nLinha,4]
			_xDIF     := ( _xTOTAL - SZ9->Z9_TROCRED )
			If _xDIF <= 0
				MsgBox("Inconsistencia calculo diferenca de Credito na Troca de Vales.","Erro","STOP")
				_xDIF     := 10
			Endif
			_aMatriz[_nLinha,4] := _xDIF               // Novo Valor Total (Abatendo o Credito da Troca)
			_aMatriz[_nLinha,3] := _xDIF / _xQTDVALE   // Novo Valor Unitario
		Endif
	Next _nLinha
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava SL1                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL1")
RecLock("SL1",.T.)
SL1->L1_FILIAL  := xFilial("SL1")
SL1->L1_NUM     := _xNUMORC
SL1->L1_VEND    := _cVendedor
SL1->L1_CLIENTE := _cCliPed
SL1->L1_LOJA    := _cLojacli
SL1->L1_TIPOCLI := _cTipocli
SL1->L1_DTLIM   := dDatabase + GetMv("MV_DTLIMIT")
SL1->L1_CONDPG  := _cCondPag
SL1->L1_FORMPG  := _cFormaPg
SL1->L1_EMISSAO := dDataBase
SL1->L1_CONFVEN := "SSSSSSSNSSSS"
SL1->L1_IMPRIME := "2N"
SL1->L1_ENDCOB  := _cEndCob
SL1->L1_ENDENT  := _cEndEnt
SL1->L1_FRETE   := 0
SL1->L1_TIPOJUR := 1
SL1->L1_ESTACAO := "001"
SL1->L1_DIAFIXO := "2"
SL1->L1_TRANSP  := ""
SL1->L1_TROVL   := SZ9->Z9_TROVL
SL1->L1_TROCRED := SZ9->Z9_TROCRED
MsUnlock()

Do While __lSX8
	ConfirmSx8 ()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Importacao dos ITENS                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cItem   := "00"

// Leitura da Matriz com os Produtos Ja Acumulados
For _nLinha := 1 to Len(_aMatriz)
	
	_cItem    := Soma1(_cItem)
	_cProduto := _aMatriz[_nLinha,1]
	_nQtde    := _aMatriz[_nLinha,2]
	_nPrUnit  := _aMatriz[_nLinha,3]
	_cTabela  := "1"
	_nPrLista := _aMatriz[_nLinha,3]
	_nPerdesc := 0
	_nVlrdesc := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega dados do produto                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+_cProduto)
	
	// Vale
	If _cPRODUTO == Left("000101"+Space(15),15)
		//  _cDescric := _xDESCRICAO
		_cDescric := _aMatriz[_nLinha,5]  // Descricao
//		_cDescric := _xDescricao  // Descricao
	Else
		_cDescric := SB1->B1_DESC
	Endif
	_cLocal   := SB1->B1_LOCPAD
	_cTes     := SB1->B1_TS
	_cUm      := SB1->B1_UM
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega dados do TES                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial("SF4")+_cTes)
	_cCf := SF4->F4_CF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava SL2                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL2")
	RecLock("SL2",.T.)
	SL2->L2_FILIAL  := xFilial("SL2")
	SL2->L2_NUM     := _xNUMORC
	SL2->L2_ITEM    := _cItem
	SL2->L2_PRODUTO := _cProduto
	SL2->L2_DESCRI  := _cDescric
	SL2->L2_QUANT   := _nQtde
	SL2->L2_VRUNIT  := _nPrUnit
	SL2->L2_VLRITEM := Round((_nQtde * _nPrUnit),2)
	SL2->L2_LOCAL   := _cLocal
	SL2->L2_UM      := _cUm
	SL2->L2_DESC    := _nPerdesc
	SL2->L2_VALDESC := _nVlrdesc
	SL2->L2_TES     := _cTes
	SL2->L2_CF      := _cCf
	SL2->L2_VALIPI  := 0
	SL2->L2_VALICM  := 0
	SL2->L2_BASEICM := 0
	SL2->L2_TABELA  := _cTabela
	SL2->L2_EMISSAO := dDataBase
	SL2->L2_PRCTAB  := _nPrLista
	SL2->L2_GRADE   := "N"
	SL2->L2_VEND    := _cVendedor
	MsUnlock()
	
	DbSelectArea("SED")
	DbSetOrder(1)
	If DbSeek(xFilial("SED")+xNAT_CLI)
		_xDESC := SED->ED_PERCPIS+SED->ED_PERCCOF+SED->ED_PERCCSL+SED->ED_PERCIRF
		
		If Alltrim(_cProduto) == "000101" .And. _xDESC > 0           // Tarifa
			_xPRCTAB  := _nPrLista
			_xQUANT   := _nQtde
			_xVRUNIT  := _nPrUnit
			
			_xVALDESC :=  ((_xPRCTAB * _xDESC)/100)*_xQUANT
			_xVRUNIT  := NoRound(_xPRCTAB - (_xVALDESC / _xQUANT),2)
			_xVLRITEM := NoRound(_xPRCTAB * _xQUANT,2) - _xVALDESC
			_xDESC    := (_xVALDESC * 100) / (_xPRCTAB * _xQUANT)
			
			DbSelectArea("SL2")
			RecLock("SL2",.F.)
			SL2->L2_VRUNIT  := _xVRUNIT
			SL2->L2_VLRITEM := _xVLRITEM
			SL2->L2_DESC    := _xDESC
			SL2->L2_VALDESC := _xVALDESC
			MsUnlock()
		Endif
		
	Endif
	
	_nTotOrc += Round((SL2->L2_QUANT * SL2->L2_VRUNIT),2)
	
Next _nLinha

DbSelectArea("SL1")
DbSetOrder(1)
DbSeek(xFilial("SL1")+_xNUMORC)
If Found()
	RecLock("SL1",.F.)
	SL1->L1_VLRTOT  := _nTotOrc
	SL1->L1_VLRLIQ  := _nTotOrc
	SL1->L1_VALBRUT := _nTotOrc
	SL1->L1_VALMERC := _nTotOrc
	SL1->L1_ENTRADA := _nTotOrc
	SL1->L1_PARCELA := 1
	MsUnlock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava SL4                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nValTot := _nTotOrc
_cCond   := _cCondPag
_aParc   := Condicao(_nValTot,_cCond,,dDataBase)

For _n := 1 To Len(_aParc)
	DbSelectArea("SL4")
	RecLock("SL4",.T.)
	SL4->L4_FILIAL  := xFilial("SL1")
	SL4->L4_NUM     := _xNUMORC
	SL4->L4_DATA    := _aParc[_n,1]
	SL4->L4_VALOR   := _aParc[_n,2]
	SL4->L4_FORMA   := _cFormaPg
	SL4->L4_TERCEIR := .F.
	MsUnlock()
Next _n

MsgInfo("Gerado Orcamento de Vendas: "+_xNUMORC)

For _x:= 1 To Len(_aRecno)
	DbSelectArea("SZ9")
	MsGoTo(_aRecno[_x][1])
	If !Eof()
		RecLock("SZ9",.F.)
		SZ9->Z9_NUMORC  := _xNUMORC
		MsUnLock()
	EndIf
Next _x

Return
