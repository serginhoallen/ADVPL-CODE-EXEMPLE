#include "rwmake.ch"

User Function AJUATF()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AJUATF   ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera conservadoras para o ativo fixo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

dbselectarea("SZ8")
dbsetorder(1)
dbgotop()
do while ! eof()
	_cCodigo   := Z8_CODIGO
	_cSerie    := Z8_SERIE
	_cModelo   := Z8_MODELO
	_cTampas   := Z8_TAMPAS
	_cFabrica  := Z8_FABRICA
	_cVolts    := Z8_VOLTS
	_cNota     := Z8_NOTA
	_cContrat  := Z8_CONTRAT
	_dData     := Z8_DATA
	_nValor    := Z8_VALOR
	_cPropri   := Z8_PROPRI
	_cAtfixo   := Z8_ATFIXO
	_cCliente  := Z8_CLIENTE
	_cLoja     := Z8_LOJA
	_cCor      := Z8_COR
	_cStatus   := Z8_STATUS
	_cTipo     := Z8_TIPO
	_cNome     := Z8_NOME
	_dDtnfe    := Z8_DTNFE
	_cNfEntr   := Z8_NFENTR
	_cSitCont  := Z8_SITCONT
	_cCodMod   := Z8_CODMOD
	_cPotenci  := Z8_POTENCI
	_cCanal    := Z8_CANAL
	_cNFRetir  := Z8_NFRETIR
	_dDTRetir  := Z8_DTRETIR
	
	_cCCusto := ""
	dbselectarea("SA1")
	dbsetorder(1)
	dbseek(xFilial("SA1")+_cCliente+_cLoja)
	If Found()
		If ALLTRIM(SA1->A1_VEND) == "001"
			_cCCusto := "01001"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "002"
			_cCCusto := "01002"
		EndIf
		If alltrim(SA1->A1_VEND) == "003"
			_cCCusto := "01003"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "004"
			_cCCusto := "01004"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "005"
			_cCCusto := "01005"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "006"
			_cCCusto := "01006"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "007"
			_cCCusto := "01007"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "008"
			_cCCusto := "01008"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "009"
			_cCCusto := "01009"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "010"
			_cCCusto := "01010"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "011"
			_cCCusto := "01011"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "012"
			_cCCusto := "01012"
		EndIf
		If ALLTRIM(SA1->A1_VEND) == "013"
			_cCCusto := "01013"
		EndIf
	EndIf              
	_cNomCust := ""
	If !Empty(_cCCusto)
		dbselectarea("CTT")
		dbsetorder(1)
		dbseek(xFilial("CTT")+_cCCusto)
		If Found()  
			_cNomCust := CTT->CTT_DESC01
		EndIf
	EndIf
	
	dbselectarea("ST9")
	reclock("ST9",.T.)
	// campos padrao
	T9_FILIAL  := xFilial("ST9")
	T9_CODBEM  := _cCodigo
	T9_CODFAMI := "000100"
	T9_NOMFAMI := "CONSERVADORAS"
	T9_PADRAO  := "N"
	T9_CCUSTO  := _cCCusto
	T9_NOMCUST := _cNomCust
	T9_CALENDA := "000"
	T9_TEMCONT := "N"
	T9_SERIE   := _cSerie
	T9_NOME    := _cModelo
	If Left(AllTrim(_cFabrica),5)=="PROSD"
		T9_FABRICA := "000100"
	EndIf
	If Left(AllTrim(_cFabrica),5)=="METAL"
		T9_FABRICA := "000101"
	EndIf
	If Left(AllTrim(_cFabrica),6)=="FRICON"
		T9_FABRICA := "000102"
	EndIf
	If Left(AllTrim(_cFabrica),5)=="ELETR"
		T9_FABRICA := "000103"
	EndIf
	If Left(AllTrim(_cFabrica),6)=="FRAMEC"
		T9_FABRICA := "000104"
	EndIf
	If Left(AllTrim(_cFabrica),5)=="MIMET"
		T9_FABRICA := "000105"
	EndIf
	If AllTrim(_cFabrica)=="ISA"
		T9_FABRICA := "000106"
	EndIf
	If Left(AllTrim(_cFabrica),7)=="FIBRA F"
		T9_FABRICA := "000107"
	EndIf
	If Left(AllTrim(_cFabrica),5)=="KIBON"
		T9_FABRICA := "000108"
	EndIf
	If Left(AllTrim(_cFabrica),6)=="CARAVE"
		T9_FABRICA := "000109"
	EndIf
	If Left(AllTrim(_cFabrica),6)=="FIBRAL"
		T9_FABRICA := "000110"
	EndIf
	If Left(AllTrim(_cFabrica),6)=="CONSUL"
		T9_FABRICA := "000111"
	EndIf
	If Left(AllTrim(_cFabrica),6)=="GELOPA"
		T9_FABRICA := "000112"
	EndIf
	T9_NOMFABR := _cFabrica
	T9_MODELO  := _cTipo
	T9_VALCPA  := _nValor
	T9_CODIMOB := _cAtfixo
	T9_CLIENTE := _cCliente
	T9_LOJACLI := _cLoja
	T9_SITBEM  := _cStatus
	T9_NOMCLIE := _cNome
	T9_DTCOMPR := _dDtnfe
	// campos criados
	T9_TAMPAS  := _cTampas
	T9_COR     := _cCor
	T9_VOLTS   := _cVolts
	T9_CONTRAT := _cContrat
	T9_PROPRI  := _cPropri
	T9_POTENCI := _cPotenci
	T9_CANAL   := _cCanal
	T9_NOTA    := _cNota
	T9_NFENTR  := _cNfEntr  
	T9_NFRETIR := _cNfRetir
	T9_DTRETIR := _dDtRetir
	msunlock()
	
	dbselectarea("SZ8")
	dbskip()
	
enddo

return
