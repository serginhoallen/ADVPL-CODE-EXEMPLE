#include "rwmake.ch"
#include "colors.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"


User Function MD_BCOEPI()

Local cCadastro := "Impressao da Ficha de EPI"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.
//private _sArqLog := U_NomeLog ()
//u_logID ()
Private cPerg :=  padr("EPY_BCO",len(SX1->X1_GRUPO)," ")

ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

AADD(aSays, "Este programa tem como objetivo imprimir ")
AADD(aSays, "a Ficha de EPI em formato grafico.")
AADD(aSays, "")
AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg .Or. Pergunte(cPerg,.T.)) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| _Gera() } )
endif
return

// --------------------------------------------------------------------------
Static Function _TudoOk()
Local _lRet     := .T.
Return _lRet


// --------------------------------------------------------------------------
Static Function _Gera()

local _nVia      := 0
local _sQuery    := ""
local _sAliasQ   := ""
local _aCodFol   := {}
local _cNroHoras := &("{ || If(SRC->RC_QTDSEM > 0, SRC->RC_QTDSEM, SRC->RC_HORAS) }")
local _aCodBenef := {}
local aOrdBag    := {}
local cMesArqRef := ""
local cArqMov    := ""
local cAliasMov  := ""
local _dDatPag   := ctod ("")
local _aInfo     := {}
Local _nJ
Local i
private _oPrn    := NIL
Private _aLanca  := {}
Private _aProve  := {}
Private _aDesco  := {}
Private _aBases  := {}
private _oCour8N   := TFont():New("Courier New",,8,,.T.,,,,,.F.)
private _oCour10   := TFont():New("Courier New",,10,,.F.,,,,,.F.)
private _oCour10N  := TFont():New("Courier New",,10,,.T.,,,,,.F.)
private _oCour12   := TFont():New("Courier New",,12,,.F.,,,,,.F.)
private _oCour12N  := TFont():New("Courier New",,12,,.T.,,,,,.F.)
private _oCour14N  := TFont():New("Courier New",,14,,.T.,,,,,.F.)
private _oCour16N  := TFont():New("Courier New",,16,,.T.,,,,,.F.)
private _oCour20N  := TFont():New("Courier New",,20,,.T.,,,,,.F.)
private _oArial7   := TFont():New("Arial",,7,,.F.,,,,,.F.)
private _oArial8   := TFont():New("Arial",,8,,.F.,,,,,.F.)
private _oAria8N  := TFont():New("Arial",,8,,.T.,,,,,.F.)
private _oArial8N  := TFont():New("Arial",,18,,.T.,,,,,.F.)
private _oArial10N := TFont():New("Arial",,10,,.T.,,,,,.F.)
private _oArial10  := TFont():New("Arial",,10,,.F.,,,,,.F.)
private _oArial16N := TFont():New("Arial",,16,,.T.,,,,,.F.)
private _sPosPag   := "S"  // Controla posicionamento na pagina: [S]uperior ou [I]nferior (2 recibos por folha A4).
// Inicializa objeto para impressao
oPrint:=TMSPrinter():New(" Relatorio de Ficha de EPI")
oPrint:Setup()            // Impressora Padrão
oPrint:SetPortrait()
//oPrint:SetPaperSize(9)

ProcRegua(RecCount())

For i:=1 to mv_par01
	
	_nPagAtual := 1
	_nLinAtual := 0
	_nMargSup  := 40
	_nMargInf  := 50
	_nMargEsq  := 40
	_nAltPag   := 1600
	_nLargPag  := 2350
	_nVerba    := 0
	_oBrush    := TBrush():New( , CLR_HGRAY )
	_nlinha    := 0
	
	if _sPosPag == "S" // .or. mv_par09 == 1
		oPrint:StartPage ()
	endif

	_nMargSup = iif (_sPosPag == "S", 50, _nAltPag + 130)  //era 330

//	oPrint:StartPage()
	lin := 250
	
	//	oPrint:SayBitMap(lin-20,45,NGLocLogo(),540,200)
	
	// Monta uma caixa em torno de todo o recibo.
	oPrint:Box(_nMargSup + 20, _nMargEsq + 20, _nMargSup + _nAltPag + 50, _nLargPag - _nMargEsq)
	// Cabecalho
	oPrint:Say (_nMargSup + 40,  _nMargEsq + 40, left (sm0 -> m0_nomecom, 55), _oCour14N, 100)
	oPrint:SayBitMap(_nMargSup + 80,  _nMargEsq + 40,NGLocLogo(),540,180)
	oPrint:Say (_nMargSup + 80,  _nMargEsq + 1000, "RECIBO DE E.P.I", _oArial8N, 100)
	oPrint:Say (_nMargSup + 80,  _nMargEsq + 1800, "Data de Admissao",_oArial8, 100)
//    If !empty(_dAdmissa)
	oPrint:Say (_nMargSup + 150,  _nMargEsq + 1800," ",_oArial8, 100)
//	Endif
	oPrint:Say (_nMargSup + 280,  _nMargEsq + 100, "Nome:",_oArial8, 100)
	oPrint:Say (_nMargSup + 280,  _nMargEsq + 250, " ",_oArial8, 100)
	oPrint:Say (_nMargSup + 280,  _nMargEsq + 1500, "C. Custo:",_oArial8, 100)
	oPrint:Say (_nMargSup + 280,  _nMargEsq + 1700, " ",_oArial8, 100)
	oPrint:Say (_nMargSup + 320,  _nMargEsq + 100, "Funcao:",_oArial8, 100)
	oPrint:Say (_nMargSup + 320,  _nMargEsq + 250, " ",_oArial8, 100)
	oPrint:Say (_nMargSup + 350,  _nMargEsq + 100, "Trocas de Função/C Custo:",_oArial8, 100)
	oPrint:Say (_nMargSup + 350,  _nMargEsq + 1500,"Função:",_oArial8, 100)
	
	//LINHA INICIAL, COLUNA, INICIAL, LINHA FINAL, COLUNA FINAL
	//ENTÃO FAZ LINHA INICIAL E FINAL IGUAL... MUDA AS COLUNAS INICIAL E FINAL
	
	
	
	oPrint:Line(_nMargSup + 400,_nMargEsq + 30,_nMargSup + 400,_nMargEsq + 2250)
	oPrint:Say (_nMargSup + 450,  _nMargEsq + 750, "Pelo Presente Declaro ter recebido EPI's abaixo por mim assinado:",_oArial8, 100)
	oPrint:Line(_nMargSup + 500,_nMargEsq + 30,_nMargSup + 500,_nMargEsq + 2250)
	oPrint:Say (_nMargSup + 550,  _nMargEsq + 100, "EQUIPAMENTO DE PROTEÇÃO INDIVIDUAL",_oArial8, 100)
	oPrint:Say (_nMargSup + 550,  _nMargEsq + 1500,"ENTREGA",_oArial8, 100)
	oPrint:Line(_nMargSup + 600,_nMargEsq + 30,_nMargSup + 600,_nMargEsq + 2250)
	oPrint:Say (_nMargSup + 650,  _nMargEsq + 1100,"C.A                                    DATA                                                          ASSINATURA",_oArial8, 100)
	oPrint:Line(_nMargSup + 700,_nMargEsq + 30,_nMargSup + 700,_nMargEsq + 2250)
	
	
	_nPos:= 750
    _cepiant:='xx'
    _nCont:=10
    _jFiz:="N"

	For _nJ := 1 to _nCont                 
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq +100,"__________________________________________",_oArial8, 100)
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1000,"_______________",_oArial8, 100)
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1300,"____/____/_____",_oArial8, 100)
		oPrint:Say (_nMargSup + _nPos,  _nMargEsq +1600,"___________________________________",_oArial8, 100)
		_nPos += 50		
		SumLine(180)  
		_nCont-=1
	    _jFiz:="S"
	Next


	_nPos+=45
	oPrint:Line(_nMargSup + _nPos,_nMargEsq + 30,_nMargSup + _nPos,_nMargEsq + 2250)
	_nPos+=45
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "Outro Sim, estou ciente da obrigatoriedade de seu uso, bem como da devolução do mesmo no término do contrato de trabalho ou indenização no caso de dano ou extravio, ",_oArial8, 100)
	_nPos+=45
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "conforme NR-6 da Portaria Ministerial No. 3.214 de 08.06.78, alterada com a portaria No. 6 de 09.03.83",_oArial8, 100)
	_nPos+=45
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "Nesta data recebi orientação quanto aos aspectos relacionados ao uso correto, hgienização, conservação e importancia dos EPI(s)",_oArial8, 100)
	_nPos+=80
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "__________________________________________________",_oArial8, 100)
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 1000, "__________________________________________________",_oArial8, 100)
	_nPos+=40
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 100, "                          Empregado                      ",_oArial8, 100)
	oPrint:Say (_nMargSup + _nPos,  _nMargEsq + 1000, "        	                   SESMT                        ",_oArial8, 100)


	// Inverte local de impressao (inferior/superior) do proximo recibo.
	if _sPosPag == "I" //.or. mv_par09 == 1  // Um recibo por folha
		_sPosPag = "S"
	else
		_sPosPag = "I"
	endif

	// Se a proxima impressao eh na parte superior da folha, entao eh por que a folha atual deve ser terminada.
	if _sPosPag == "S"
		oPrint:EndPage()
	endif

//	oPrint:EndPage()
	
Next


	oPrint:Preview()
//	oPrint:Print()

Return .T.


Static Function ValidPerg
//PutSx1(cPerg,"01","Data emissao de   ?","Data emissao de   ?","Data emissao de   ?","mv_ch1","D",8,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a data inicial do relatorios","intervalo de datas para a geracao do"," relatório!"},{},{})
//PutSx1(cPerg,"02","Data emissao ate  ?","Data emissao ate  ?","Data emissao ate  ?","mv_ch2","D",8,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a data final do relatorios","intervalo de datas para a geracao do"," relatório!"},{},{})

Local cAlias := Alias()
Local aRegs := {}
Local i,j

// Grupo//Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Qte de Fichas em Branco  ?"," "," ","mv_ch1","N",2,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
//cPerg := PADR(cPerg,6)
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
/**************************
Função que retorna a query
***************************/
Static Function OkProc(_cFuncao,_cCentro,_xfilial)

cQuery := "SELECT TNX_EPI,B1_DESC FROM " + RetSqlName('TN0') +" TN0, " + RetSqlName('TNX') +" TNX, " + RetSqlName('SB1') +" SB1 "
cQuery += " WHERE TN0.D_E_L_E_T_ <> '*'
cQuery += " AND TNX.D_E_L_E_T_ <> '*'
cQuery += " AND SB1.D_E_L_E_T_ <> '*'
cQuery += " AND TN0_CODFUN = '" + _cFuncao + "'"
cQuery += " AND TN0_CC = '" + _cCentro + "'"
cQuery += " AND TN0_FILIAL = '" + _xFilial + "'"
cQuery += " AND TN0_NUMRIS = TNX_NUMRIS"
cQuery += " AND TN0_AGENTE = TNX_AGENTE"
cQuery += " AND TNX_EPI = B1_COD" 

TCQUERY cQuery NEW ALIAS "TRB"

//msgalert(cQuery)

Return

Static Function SumLine(nLinhas)
Local nOldLin   := lin
nOldLin += nLinhas

// Se o numero de linhas ultrapassar 3200 pixels, cria uma nova pag.
If nOldLin > 3200
	lin += nLinhas
	oPrint:Line(lin,50,lin,2300)
	oPrint:EndPage()
	oPrint:StartPage()	//Inicio de uma nova Pag.
	lin := 255
	oPrint:Line(lin,50  ,lin+10,50  )
	oPrint:Line(lin,2300,lin+10,2300)
	oPrint:Line(lin,50  ,lin   ,2300)
	lin += 5
Else
	lin := nOldLin
EndIf

Return
