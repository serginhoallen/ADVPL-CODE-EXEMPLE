#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#define DS_MODALFRAME   128

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_PRTDOC º Autor ³ Jose Vergani       º Data ³  07/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio para a impressao dos documentos enviados pelos   º±±
±±º          ³ representantes ou motoristas com a relacao de notas fiscaisº±±
±±º          ³ de envio de conservadoras                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_PRTDOC()

//Declaracao de Variaveis
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2         := "para com a relacao das notas fiscais enviadas pelos "
Local cDesc3         := "vendedores ou motoristas de envio de conservadoras. "
Local cPict          := ""
Local titulo         := " Relacao de Notas de Conservadoras"
Local nLin           := 80
//        10        20        30        40        50        60        70        80        90       100       110       120       130       140       150       160       170       180       190       200      210       220
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567891234567890123456789
Local Cabec1         := "Razao Social                               Ativo    Nota       |                       Envio de Conservadora                         |           Retorno de Conservadora                 |                                 "
Local Cabec2         := "                                           Fixo     Fiscal     |Rubrica do Vendedor                Rubrica do Motorista              |Rubrica Motorista                                  | Rubrica Divibom                 "
Local imprime        := .T.
Local aOrd           := {"Por Nota Fiscal", "Por Cliente"}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "G"
Private nomeprog     := "ML_PRTDOC"
Private nTipo        := 18
Private aReturn      := {"Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "MLPRDC"
Private cPerg        := "MLPRDC"
Private cString      := "ZZ0"

dbSelectArea("ZZ0")
dbSetOrder(1)

//_ValidPerg() //cria as perguntas no SX1
Pergunte(cPerg,.F.)

//Monta a interface padrao com o usuario
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
EndIf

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
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  07/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local _aArea    := GetArea()
Local cTmpAlias := GetNextAlias()
Local _sQuery   := ""
Local nOrdem    := aReturn[4]
Local cEdit1	 := Space(06)
Local oEdit1

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

//INFORMA O NOME DO FUNCIONARIO RESPONSAVEL PELAS
//NOTAS FISCAIS (SERA GRAVADO EM CADA REGISTRO)
DEFINE MSDIALOG _oDlg TITLE "Selecao de Funcionario" FROM 231,292 TO 330,469 PIXEL Style DS_MODALFRAME
// Cria Componentes Padroes do Sistema
@ 006,011 Say "Funcionario:" Size 031,008 COLOR CLR_BLACK PIXEL OF _oDlg
@ 018,020 MsGet oEdit1 Var cEdit1 F3 "SRA02A" Valid( ExistCpo("SRA",cEdit1) .And. NaoVazio(cEdit1) ) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
@ 036,046 Button "Ok" Size 037,012 Action (_oDlg:End())PIXEL OF _oDlg
_oDlg:lEscClose := .F. //20210517 - Marchi - Impedir que seja fechada a tela sem informar o funcionário
ACTIVATE MSDIALOG _oDlg CENTERED


_sQuery := ""
_sQuery += " SELECT ZZ0.ZZ0_NUMNF,"
_sQuery += "        ZZ0.ZZ0_SERIE, "
_sQuery += "        ZZ0.ZZ0_CODCLI, "
_sQuery += "        ZZ0.ZZ0_LOJA, "
_sQuery += "        ZZ0.ZZ0_CODBEM, "
_sQuery += "        ZZ0.ZZ0_DTENV, "
_sQuery += "        ZZ0.ZZ0_CODFUN, "
_sQuery += "        ZZ0.ZZ0_TPNOTA "
_sQuery += "   FROM "+RetSqlName("ZZ0")+" ZZ0 "
_sQuery += "  WHERE ZZ0.D_E_L_E_T_ = '' "
_sQuery += "    AND ZZ0.ZZ0_FILIAL = '"+xFilial("ZZ0")+"' "
If mv_par05 == 1 //Seleciona um intervalo de notas
	_sQuery += "    AND ZZ0.ZZ0_NUMNF  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
Else
	_cRetIn := _SelNf(mv_par06,mv_par07)
	If !Empty(_cRetIn)
		_sQuery += "    AND ZZ0.ZZ0_NUMNF IN "+_cRetIn
	Endif
	//_sQuery += "    AND ZZ0.ZZ0_NUMNF IN "+_SelNf(mv_par05,mv_par06)
EndIf
_sQuery += "    AND ZZ0.ZZ0_SERIE BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
_sQuery += "    AND ZZ0.ZZ0_DTENV BETWEEN '"+DTOS(mv_par06)+"' AND '"+DTOS(mv_par07)+"' "
If mv_par08 == 1  //tipo de nota (1=envio)
	_sQuery += "    AND ZZ0.ZZ0_TPNOTA = '1' "
ElseIf mv_par08 == 2 //tipo de nota (2=recebimento)
	_sQuery += "    AND ZZ0.ZZ0_TPNOTA = '2' "
EndIf
If (!Empty(mv_par09) .OR. !Empty(mv_par10)) //20180815 - Incluído filtro por funcionário
	_sQuery += "    AND ZZ0.ZZ0_CODFUN BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
EndIf 
_sQuery += "    AND ZZ0.ZZ0_RETORN = 'N' "
_sQuery += " ORDER BY "+IIF(nOrdem == 1,"ZZ0.ZZ0_NUMNF ","ZZ0.ZZ0_CODCLI ")
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)


If mv_par05 == 2 .and. Empty(_cRetIn)
		
ELSE
	
While !(cTmpAlias)->(EOF())
	
	//Verifica o cancelamento pelo usuario
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif

	
	
	//Impressao do cabecalho do relatorio
	If nLin > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	
	//GRAVAO CODIGO DO FUNCIONARIO PARA CONTROLE
	_GrvFunc((cTmpAlias)->ZZ0_NUMNF,;
				(cTmpAlias)->ZZ0_SERIE,;
				(cTmpAlias)->ZZ0_CODCLI,;
				(cTmpAlias)->ZZ0_LOJA,;
				(cTmpAlias)->ZZ0_CODBEM,;
				cEdit1)
	
	@nLin,000 PSAY ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->ZZ0_CODCLI+(cTmpAlias)->ZZ0_LOJA,"A1_NOME"))
	@nLin,043 PSAY (cTmpAlias)->ZZ0_CODBEM
	@nLin,053 PSAY (cTmpAlias)->ZZ0_NUMNF
	@nLin,064 PSAY "|"
	@nLin,065 PSAY Replicate("_", 30) //rubrica vendedor (envio)
	@nLin,100 PSAY Replicate("_", 30) //rubrica motorista (envio)
	@nLin,134 PSAY "|"
	@nLin,135 PSAY Replicate("_", 30) //rubrica motorista (recebimento)
	@nLin,186 PSAY "|"
	@nLin,188 PSAY Replicate("_", 30) //rubrica divibom
	
	nLin := nLin + 1
	
	@nLin,064 PSAY "|"
	@nLin,134 PSAY "|"
	@nLin,186 PSAY "|"
	
	nLin := nLin + 1
	
	@nLin,005 PSAY IIf((cTmpAlias)->ZZ0_TPNOTA == '1', "( ENVIO DE CONSERVADORA )","( RETIRADA DE CONSERVADORA )")
	@nLin,040 PSAY "Data NF: " + DTOC(STOD((cTmpAlias)->ZZ0_DTENV))
	@nLin,064 PSAY "|"
	@nLin,065 PSAY "______/______/________"
	@nLin,100 PSAY "______/______/________"
	@nLin,134 PSAY "|"
	@nLin,135 PSAY "______/______/________"
	@nLin,186 PSAY "|"
	@nLin,187 PSAY "______/______/________"
	
	nLin := nLin + 1
	
	@nLin,000 PSAY __PrtThinLine()
	
	nLin := nLin + 1
	
	(cTmpAlias)->(dbSkip())
EndDo

RestArea(_aArea)

nLin := 54
//@nLin,010 PSAY "DATA DE ENTREGA DO DOCUMENTO: "+DTOC(dDatabase) - 20180813
@nLin,010 PSAY "DATA DE ENTREGA DO DOCUMENTO: "+DTOC(mv_par06)
nLin ++
@nLin,010 PSAY "FUNCIONARIO: "+cEdit1+"-"+ALLTRIM(fBuscaCpo("SRA",1,xFilial("SRA")+cEdit1,"RA_NOME"))+;
SPACE(02)+"ASSINATURA: _____________________________________________ "

//Finaliza a execucao do relatorio
SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()
Endif
(cTmpAlias)->(DbCloseArea())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_PRTDOC ºAutor  ³Microsiga           º Data ³  02/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para gravacao do funcionario no controle de notas    º±±
±±º          ³fiscais enviadas                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _GrvFunc(cNumNf,cSerie,cCliente,cLoja,cBem,cFunc)
Local _aArea := GetArea()
Local _sMsg  := ""

DbSelectArea("ZZ0")
DbSetOrder(1)
DbSeek(xFilial("ZZ0")+cNumNf+cSerie+cCliente+cLoja+cBem)
Do While xFilial("ZZ0") == ZZ0->ZZ0_FILIAL .And. cNumNf == ZZ0->ZZ0_NUMNF .And. cSerie == ZZ0->ZZ0_SERIE .And.;
	      cCliente == ZZ0->ZZ0_CODCLI .And. cLoja == ZZ0->ZZ0_LOJA .And. cBem == ZZ0->ZZ0_CODBEM
	
	If ZZ0->ZZ0_CODFUN != cFunc
		
		If !Empty(ZZ0_CODFUN)
			_cMsg := "Atualmente o Responsavel das Notas é: "+CHR(10)+CHR(13)+;
			ALLTRIM(ZZ0->ZZ0_CODFUN)+" - "+;
			ALLTRIM(fBuscaCpo("SRA",1,xFilial("SRA")+ZZ0->ZZ0_CODFUN,"RA_NOME"))+CHR(10)+CHR(13)+;
			"Confirma a Sobreposicao do Responsavel Pelas Notas Fiscais ?"
		EndIf
		
		If !Empty(ZZ0->ZZ0_CODFUN)
			If MsgYesNo(_cMsg)
				RecLock("ZZ0",.F.)
				ZZ0->ZZ0_CODFUN := cFunc
				MsUnlock("ZZ0")
			EndIf
		Else
			RecLock("ZZ0",.F.)
			ZZ0->ZZ0_CODFUN := cFunc
			MsUnlock("ZZ0")
		EndIf
		
	EndIf
	
	DbSelectArea("ZZ0")
	DbSkip()
EndDo

RestArea(_aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_PRTDOC ºAutor  ³Microsiga           º Data ³  02/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para selecao de notas fiscais                        º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _SelNf(dDtIni, dDtFim)

Local _aArea    := GetArea()
Local _aAreaQry := {}
Local cTmpALias := ""
Local _sQuery   := ""
Local _sTemp    := ""
Local _sIn      := ""
Local nOpc      := 0

// Variaveis Locais da Funcao
Local oOk 	   := LoadBitmap( GetResources(), "LBOK" )
Local oNo 	   := LoadBitmap( GetResources(), "LBNO" )
Local cEdit1	:= Space(06)
Local cEdit2	:= Space(06)
Local oEdit1
Local oEdit2

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.

// Privates das ListBoxes
Private aListBox1 := {}
Private oListBox1

_aAliasQry := GetArea()
cAliasTmp  := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT ZZ0.ZZ0_NUMNF NF,"
_sQuery += "        ZZ0.ZZ0_SERIE SERIE, "
_sQuery += "        ZZ0.ZZ0_CODCLI CLIENTE, "
_sQuery += "        ZZ0.ZZ0_LOJA LOJA "
_sQuery += "   FROM "+RetSqlName("ZZ0")+" ZZ0 "
_sQuery += "  WHERE ZZ0.D_E_L_E_T_ = '' "
_sQuery += "    AND ZZ0.ZZ0_FILIAL = '"+xFilial("ZZ0")+"' "
_sQuery += "    AND ZZ0.ZZ0_DTENV BETWEEN '"+DTOS(dDtIni)+"' AND '"+DTOS(dDtFim)+"' "
_sQuery += "    AND ZZ0.ZZ0_SERIE BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
If mv_par08 == 1 //tipo de nota (1=envio)
	_sQuery += "    AND ZZ0.ZZ0_TPNOTA = '1' "
ElseIf mv_par08 == 2 //tipo de nota (2=recebimento)
	_sQuery += "    AND ZZ0.ZZ0_TPNOTA = '2' "
EndIf
_sQuery += "    AND ZZ0.ZZ0_RETORN  = 'N' "
_sQuery += " ORDER BY ZZ0.ZZ0_NUMNF, "
_sQuery += "          ZZ0.ZZ0_CODCLI "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
Do While !(cAliasTmp)->(EOF())
	
	//Carrega o array da Listbox
	Aadd(aListBox1,{.F.,;
						(cAliasTmp)->NF,;
						(cAliasTmp)->SERIE,;
						(cAliasTmp)->CLIENTE,;
						ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasTmp)->CLIENTE+(cAliasTmp)->LOJA,"A1_NOME")) })
	
	(cAliasTmp)->(DbSkip())
EndDo
(cAliasTmp)->(DbCloseArea())
RestArea(_aAliasQry)

DEFINE MSDIALOG _oDlg TITLE "Selecao de Notas Fiscais" FROM 228,237 TO 500,761 PIXEL

// Chamadas das ListBox do Sistema
@ 007,008 ListBox oListBox1 Fields ;
                  HEADER "","Nota Fiscal","Serie","Cliente","Nome do Cliente";
						Size 249,114 Of _oDlg Pixel;
						ColSizes 50,50,50,50,50;
						On DBLCLICK ( aListBox1[oListBox1:nAt,1] := !(aListBox1[oListBox1:nAt,1]), oListBox1:Refresh() )
						oListBox1:SetArray(aListBox1)

oListBox1:bLine := {|| { If(aListBox1[oListBox1:nAT,1],oOk,oNo),;
									 aListBox1[oListBox1:nAT,02],;
									 aListBox1[oListBox1:nAT,03],;
									 aListBox1[oListBox1:nAT,04],;
									 aListBox1[oListBox1:nAT,05]}}

@ 125,177 Button "OK"       Size 037,012 ACTION(nOpc := 1, _oDlg:End()) PIXEL OF _oDlg
@ 125,219 Button "Cancelar" Size 037,012 ACTION(nOpc := 2, _oDlg:End()) PIXEL OF _oDlg

ACTIVATE MSDIALOG _oDlg CENTERED

//CRIA E FORMATA A CLAUSULA IN
If nOpc == 1
	For nX := 1 To Len(aListBox1)
		If aListBox1[nX][1] == .T.
			_sTemp += aListBox1[nX][2] + ";"
		EndIf
	Next nX
	_sTemp := Substr(_sTemp, 1, Len(_sTemp)-1)
	_sIn := FormatIn(_sTemp,";")
ELSEIF nOpc == 2
sIn := ''
EndIf

RestArea(_aArea)

Return(_sIn)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02         DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
AADD(_aRegs,{cPerg, "01", "De Nota Fiscal               ?", "",    "",    "mv_ch1", "C", 09, 0,  0,     "G", "",   "mv_par01", "",          "",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "02", "Ate Nota Fiscal              ?", "",    "",    "mv_ch2", "C", 09, 0,  0,     "G", "",   "mv_par02", "",          "",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "03", "Serie De                     ?", "",    "",    "mv_ch3", "C", 03, 0,  0,     "G", "",   "mv_par03", "",          "",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "04", "Serie Ate                    ?", "",    "",    "mv_ch4", "C", 03, 0,  0,     "G", "",   "mv_par04", "",          "",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "05", "Selecao de Notas             ?", "",    "",    "mv_ch5", "N", 01, 0,  0,     "C", "",   "mv_par05", "Intervalo", "",           "",           "",   "",   "Selecao",      "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "06", "Data de Emissao De           ?", "",    "",    "mv_ch6", "D", 08, 0,  0,     "G", "",   "mv_par06", "",          "",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "07", "Data de Emissao Ate          ?", "",    "",    "mv_ch7", "D", 08, 0,  0,     "G", "",   "mv_par07", "",          "",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "08", "Tipo de Nota                 ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Envio",     "",           "",           "",   "",   "Retirada",     "",           "",           "",   "",   "Ambas",        "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
AADD(_aRegs,{cPerg, "09", "Funcionário De               ?", "",    "",    "mv_ch9", "C", 06, 0,  0,     "G", "",   "mv_par09", "",			"",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA", ""})
AADD(_aRegs,{cPerg, "10", "Funcionário Ate              ?", "",    "",    "mv_ch10","C", 06, 0,  0,     "G", "",   "mv_par10", "",      	"",           "",           "",   "",   "",     		"",           "",           "",   "",   "",         	"",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SRA", ""})


DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock("SX1")
Next _i

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
Do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete()
		msunlock("SX1")
	endif
	DbSkip()
Enddo

Restarea(_aArea)
Return
*/