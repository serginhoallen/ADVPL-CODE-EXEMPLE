#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TesGaia   ³ Autor ³ Julio Jacovenko       ³ Data ³05/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabrica de Softw ³Contato ³ jacovenko@microsiga.com.br     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function TesGaia()
// Variaveis Locais da Funcao
Local oGet1
Local oGet2
Local oGet3
Local oGet4
Local oGet5
Local oGet6
Local oGet7

// Variaveis da Funcao de Controle e GertArea/RestArea
PRIVATE _aArea   		:= {}
PRIVATE _aAlias  		:= {}


// Variaveis Private da Funcao
PRIVATE cGet1	 := Space(15)
PRIVATE cGet3	 := Space(25)
PRIVATE cGet4	 := Space(25)
PRIVATE cGet7	 := Space(15)
PRIVATE dGet5	 := CtoD("/ /")
PRIVATE dGet6	 := CtoD("/ /")
PRIVATE nGet2	 := 0
PRIVATE oSay1
PRIVATE oSay2

PRIVATE nQTDINSUMO:=0
PRIVATE nQTDITEM  :=0

Private oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.
// Privates das NewGetDados
Private oGetDados1
Private aVinc:={}



DEFINE MSDIALOG oDlg TITLE "IPS - OP's Vínculadas" FROM C(180),C(185) TO C(550),C(971) PIXEL

// Defina aqui a chamada dos Aliases para o GetArea
CtrlArea(1,@_aArea,@_aAlias,{"SB1","SC2"}) // GetArea

// Cria Componentes Padroes do Sistema
@ C(018),C(091) Say oSay1 PROMPT "Descrição do Produto principal vem aqui" Size C(163),C(008) COLOR CLR_RED PIXEL OF oDlg
@ C(019),C(004) Say "CodPr:" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(019),C(025) MsGet oGet1 Var cGet1 F3 "SB1" Size C(060),C(009) COLOR CLR_RED Picture "@!" PIXEL OF oDlg
@ C(034),C(003) Say "Insumo:" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(034),C(026) MsGet oGet7 Var cGet7 F3 "SG1A" Size C(060),C(009) COLOR CLR_BLUE Picture "@!" PIXEL OF oDlg
@ C(035),C(091) Say oSay2 PROMPT "Descricao do Insumo vem aqui..." Size C(164),C(008) COLOR CLR_BLUE PIXEL OF oDlg
@ C(047),C(118) MsGet oGet3 Var cGet3 F3 "ZZ1" Size C(019),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
@ C(047),C(171) MsGet oGet4 Var cGet4 F3 "CTT" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
@ C(047),C(259) MsGet oGet5 Var dGet5 Size C(045),C(009) COLOR CLR_BLACK Picture "@D 99/99/99" PIXEL OF oDlg
@ C(047),C(309) Say "Dta.Fim:" Size C(018),C(007) COLOR CLR_BLACK PIXEL OF oDlg
@ C(047),C(331) MsGet oGet6 Var dGet6 Size C(047),C(009) COLOR CLR_BLACK Picture "@D 99/99/99" PIXEL OF oDlg
@ C(048),C(092) Say "Armazem:" Size C(021),C(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(048),C(146) Say "C.Custo:" Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(048),C(239) Say "Dta.Ini:" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(049),C(025) MsGet oGet2 Var nGet2 Size C(060),C(009) COLOR CLR_BLACK Picture "@E 999,999,999.99" PIXEL OF oDlg
@ C(051),C(003) Say "Qtd:" Size C(017),C(008) COLOR CLR_BLACK PIXEL OF oDlg
@ C(165),C(255) Button "Gravar" Size C(037),C(012) PIXEL OF oDlg ACTION(FGRAVAR())
@ C(165),C(319) Button "Sair" Size C(037),C(012) PIXEL OF oDlg ACTION(FSAIR())

// Cria ExecBlocks dos Componentes Padroes do Sistema

oGet1:bValid     := {|| FVALID() }
oGet7:bValid     := {|| FVALID1()  }
// Chamadas das GetDados do Sistema
//fGetDados1()

CtrlArea(2,_aArea,_aAlias) // RestArea

ACTIVATE MSDIALOG oDlg CENTERED

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³fGetDados1()³ Autor ³ Julio Jacovenko           ³ Data ³05/08/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ O Objeto oGetDados1 foi criado como Private no inicio do Fonte   ³±±
±±³           ³ desta forma voce podera trata-lo em qualquer parte do            ³±±
±±³           ³ seu programa:                                                    ³±±
±±³           ³                                                                  ³±±
±±³           ³ Para acessar o aCols desta MsNewGetDados: oGetDados1:aCols[nX,nY]³±±
±±³           ³ Para acessar o aHeader: oGetDados1:aHeader[nX,nY]                ³±±
±±³           ³ Para acessar o "n"    : oGetDados1:nAT                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fGetDados1(cQuem)
// Variaveis deste Form
Local nX			:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da MsNewGetDados()      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       	:= {"B1_COD","B1_DESC","B1_LOCPAD","G1_QUANT"}
// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {"B1_LOCPAD"}
Local nSuperior    	:= C(090)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(006)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(151)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(381)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE
Local cLinOk       	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.
// Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do
// segundo campo>+..."
Local nFreeze      	:= 000              // Campos estaticos na GetDados.
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99
Local cFieldOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo
Local cSuperDel     	:= ""              // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cDelOk        	:= "AllwaysTrue"   // Funcao executada para validar a exclusao de uma linha do aCols
// Objeto no qual a MsNewGetDados sera criada
Local oWnd          	:= oDlg
Local aHead        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
Public aCol        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols

// Carrega aHead
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) // Campo
For nX := 1 to Len(aCpoGDa)
	If SX3->(DbSeek(aCpoGDa[nX]))
		Aadd(aHead,{ AllTrim(X3Titulo()),;
		SX3->X3_CAMPO	,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID	,;
		SX3->X3_USADO	,;
		SX3->X3_TIPO	,;
		SX3->X3_F3 		,;
		SX3->X3_CONTEXT,;
		SX3->X3_CBOX	,;
		SX3->X3_RELACAO})
	Endif
Next nX
// Carregue aqui a Montagem da sua aCol
aAux := {}
For nX := 1 to Len(aCpoGDa)
	If DbSeek(aCpoGDa[nX])
		Aadd(aAux,CriaVar(SX3->X3_CAMPO))
	Endif
Next nX


NQTDITEM:=0





//DBSELECTAREA("TRB2")
//DBGOTOP()
         
//DO WHILE !EOF()
if cQuem=="fValid1"

	
	NQTDIREM:=0
	 
/*	
SELECT G1_COD,G1_COMP,G1_QUANT,B1_COD,B1_DESC,B1_LOCPAD FROM SG1990 SG1, SB1990 SB1
WHERE
G1_COD='000001' AND
B1_CODPRIN='000001'  AND                         
--G1_COD=B1_COD AND
--G1_COMP='000002' AND
B1_COD<>'000002' AND
G1_COMP<>'000002' AND
SG1.D_E_L_E_T_ <> '*'	                                                                                              
*/
	
	BEGINSQL ALIAS 'TRB1'
	SELECT G1_COD,G1_COMP,G1_QUANT FROM %table:SG1% SG1
	WHERE
	G1_FILIAL=%xfilial:SG1% AND
	G1_COD=%exp:CGET1% AND                           
	G1_COMP<>%exp:cGet7% AND     
	SG1.D_E_L_E_T_ <> '*'
    ENDSQL

TCSetField('TRB1','G1_QUANT' ,'N',13,4)
//nQTDITEM:=POSICIONE("SG1",2,XFILIAL("SG1")+cGet7,"G1_QUANT")
CODIGO:=''
DESCRIC:=''
LOCPAD:=''    
NQTDITEM:=0 
DBSELECTAREA("TRB1")
DBGOTOP()
DO WHILE !EOF()
	CODIGO:=TRB1->G1_COMP
	DESCRIC:=POSICIONE("SB1",1,XFILIAL("SB1")+CODIGO,"B1_DESC")
	LOCPAD:=POSICIONE("SB1",1,XFILIAL("SB1")+CODIGO,"B1_LOCPAD")
	NQTDITEM:=TRB1->G1_QUANT
	aAux:={CODIGO,DESCRIC,LOCPAD,nQTDITEM}
	Aadd(aAux,.F.)
	Aadd(aCol,aAux)
	TRB1->(DBSKIP())
ENDDO


////SE NQTDITEM FOR ZERO TEM ERRO NA ESTRUTURA
IF NQTDITEM==0
	ALERT("PRODUTO: "+CODIGO+" "+DESCRIC+CHR(13)+" SEM QUANTIDADE!!! ")
ENDIF



CtrlArea(2,_aArea,_aAlias) // RestArea



aVinc:=aCol


oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinOk,cTudoOk,cIniCpos,;
aAlter,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk,oWnd,aHead,aCol)

DBSELECTAREA("TRB1")
DBCLOSEAREA("TRB1")

//DBSELECTAREA("TRB2")

oGetDados1:Refresh()
ENDIF           

//TRB2->(DBSKIP())
//ENDDO   //DO TRB2

//DBSELECTAREA("TRB2")
//DBCLOSEAREA("TRB2")



Return .T. //Nil





Static Function FSAIR

////Sai sem mudar nada...
oDlg:End()
Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CtrlArea º Autor ³Ricardo Mansano     º Data ³ 18/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºLocacao   ³ Fab.Tradicional  ³Contato ³ mansano@microsiga.com.br       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Static Function auxiliar no GetArea e ResArea retornando   º±±
±±º          ³ o ponteiro nos Aliases descritos na chamada da Funcao.     º±±
±±º          ³ Exemplo:                                                   º±±
±±º          ³ Local _aArea  := {} // Array que contera o GetArea         º±±
±±º          ³ Local _aAlias := {} // Array que contera o                 º±±
±±º          ³                     // Alias(), IndexOrd(), Recno()        º±±
±±º          ³                                                            º±±
±±º          ³ // Chama a Funcao como GetArea                             º±±
±±º          ³ P_CtrlArea(1,@_aArea,@_aAlias,{"SL1","SL2","SL4"})         º±±
±±º          ³                                                            º±±
±±º          ³ // Chama a Funcao como RestArea                            º±±
±±º          ³ P_CtrlArea(2,_aArea,_aAlias)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nTipo   = 1=GetArea / 2=RestArea                           º±±
±±º          ³ _aArea  = Array passado por referencia que contera GetArea º±±
±±º          ³ _aAlias = Array passado por referencia que contera         º±±
±±º          ³           {Alias(), IndexOrd(), Recno()}                   º±±
±±º          ³ _aArqs  = Array com Aliases que se deseja Salvar o GetArea º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAplicacao ³ Generica.                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CtrlArea(_nTipo,_aArea,_aAlias,_aArqs)
Local _nN
// Tipo 1 = GetArea()
If _nTipo == 1
	_aArea   := GetArea()
	For _nN  := 1 To Len(_aArqs)
		DbSelectArea(_aArqs[_nN])
		AAdd(_aAlias,{ Alias(), IndexOrd(), Recno()})
	Next
	// Tipo 2 = RestArea()
Else
	For _nN := 1 To Len(_aAlias)
		DbSelectArea(_aAlias[_nN,1])
		DbSetOrder(_aAlias[_nN,2])
		DbGoto(_aAlias[_nN,3])
	Next
	RestArea(_aArea)
Endif
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldPos ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna numero da coluna onde se encontra o Campo na         ³±±
±±³           ³ NewGetDados                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Numero da coluna localizada pelo aScan                       ³±±
±±³           ³ OBS: Se retornar Zero significa que nao localizou o Registro ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldPos(oObjeto,cCampo)
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})
Return(nCol)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldGet ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Valor da Celula da NewGetDados                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ xRet := O Valor da Celula independente de seu TYPE           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldGet(oObjeto,cCampo,nLinha)
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})
Local xRet
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto
Default nLinha := oObjeto:nAt
xRet := oObjeto:aCols[nLinha,nCol]
Return(xRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldPut ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Alimenta novo Valor na Celula da NewGetDados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±³           ³ xNewValue := Valor a ser inputado na Celula.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldPut(oObjeto,cCampo,nLinha,xNewValue)
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto
Default nLinha := oObjeto:nAt
// Alimenta Celula com novo Valor se este foi preenchido
If !Empty(xNewValue)
	oObjeto:aCols[nLinha,nCol] := xNewValue
Endif
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwDeleted  ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Verifica se a linha da NewGetDados esta Deletada.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ lRet := True = Linha Deletada / False = Nao Deletada         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwDeleted(oObjeto,nLinha)
Local nCol := Len(oObjeto:aCols[1])
Local lRet := .T.
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto
Default nLinha := oObjeto:nAt
// Alimenta Celula com novo Valor
lRet := oObjeto:aCols[nLinha,nCol]
Return(lRet)



STATIC FUNCTION FVALID()
Local cNomeProd
cNomeProd :=POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_DESC")
oSay1:SetText(cNomeProd)
nQtdItem:=0
//cQuem:="fValid"
//fGetDados1(cQUEM)

RETURN .T.


/*
QTD CABEC=1000
INSUMO=80
VINCULADO=10
SOMA=90

OS CABECALHO
=================
INSUMO/SOMA=88,9

(QTD CABE * (INSUMO/SOMA))/100 = 889/INSUMO = 11,1125



OS VINCULADOS
=============
BUSCA ESTRUTURA
QUE TENHA CODIGO DO INSUMO
E DENTRO O INSUMO = CODIGO DA LINHA
PEGO QTD DESTE INSUMO

QTD VINCULADO=10
SOMA =90

QTD VINCULADO/SOMA = 11,1

QTD CABEC*((QTD VINCULADO/SOMA)/100) = 111 / QTD VINCULADO = 11,1
*/


STATIC FUNCTION fValid1()
Local cNomeProd
nQTDINSUMO:=POSICIONE("SG1",2,XFILIAL("SG1")+cGet7,"G1_QUANT")

cNomeProd :=POSICIONE("SB1",1,XFILIAL("SB1")+cGet7,"B1_DESC")

oSay2:SetText(ALLTRIM(cNomeProd)+" - Qtd Insumo: "+alltrim(str(NQTDINSUMO)))

cQuem:="fValid1"
fGetDados1(cQuem)

RETURN .T.





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGRAVAR   ºAutor  ³Julio Jacovenko     º Data ³  08/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                                           

STATIC Function FGRAVAR

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T. //direciona o help para arquivos de log
Private lRet        := .F.

///GRAVA E SAI, OU GRAVA E LIMPA TELA?????

///grava N ops que tem a gravar
///mostrando ao usuario que esta gravando
///limpa  e apresenta a tela novamente

//-- Monta array para utilizacao da Rotina Automatica
//CAMPOS, INF. A GRAVAR, NIL


/*
QTD CABEC=1000
INSUMO=80
VINCULADO=10
SOMA=90

OS CABECALHO
=================
INSUMO/SOMA=88,9

(QTD CABE * (INSUMO/SOMA))/100 = 889/INSUMO = 11,1125



OS VINCULADOS
=============
BUSCA ESTRUTURA
QUE TENHA CODIGO DO INSUMO
E DENTRO O INSUMO = CODIGO DA LINHA
PEGO QTD DESTE INSUMO

QTD VINCULADO=10
SOMA =90

QTD VINCULADO/SOMA = 11,1

QTD CABEC*((QTD VINCULADO/SOMA)/100) = 111 / QTD VINCULADO = 11,1
*/



//VAMOS EFETUAR A SOMA DAS QUANTIDADES
nInsumo:=NQTDINSUMO  //qtd insumo
NqtdVinc:=0

For nsoma:=1 to Len(aCol) //Len(aVinc)   //vou ler fGetDados1
	
	Nqtdvinc:=Nqtdvinc+(aCol[nsoma][4])
	
Next

//ALERT("SOMA :"+STR(nQtdVinc+nInsumo))

nSoma:=nQtdVinc+nInsumo




Begin Transaction

//OS CABECALHO
//

//nQtdCabe:=(QTD CABE * (INSUMO/SOMA))/100 = 889/INSUMO = 11,1125
nQtd1 :=(nGET2 * (nInsumo/nSoma))
nQtdCabec:=nQtd1/NINSUMO //= 11,1125

//ALERT("QTD CABECALHO: "+ STR(nQTDCABEC))



////GRAVA CABECALHO
////
cNum:='000'    ///SEQUENCIA DA OP, COMEÇA COM ZERO, POIS VAI SOMAR+1 A CADA LINHA
cNumeroOP:=GETSX8NUM("SC2","C2_NUM")
cItemOP  :=Soma1(cNum) //incrementado quando do loop
cSeqOP   :='01'
cProduto :=ALLTRIM(cGET1)
cLocal   :=ALLTRIM(cGet3)  //'01'
nQuant   :=nQTDCABEC
dDatapri :=dGET5  //DDataBase     ///data inicio da producao
dDataPrf :=dGET6  //DDataBase     ///data entrega da producao
dDataEmi :=DDataBase     ///data emissao da producao
cUn      :="UN"
cOPMestre:=''

aMata650 := {{'C2_NUM'      ,cNumeroOp            ,NIL},;
             {'C2_ITEM'     ,cItemOp              ,NIL},;
             {'C2_SEQUEN'   ,cSeqOP               ,NIL},;
          {'C2_PRODUTO'  ,cProduto             ,NIL},;
          {'C2_LOCAL'    ,cLocal               ,NIL},;
{'C2_DATPRI'   ,dDatapri             ,NIL},;
{'C2_DATPRF'   ,dDataprf              ,NIL},;
{'C2_EMISSAO'  ,dDataEmi             ,NIL},;
{'C2_TPOP'     ,'P'                  ,NIL},;
{'C2_OPPRINC'  ,cOPMestre            ,NIL},;
          {'C2_QUANT'    ,nQuant               ,NIL}}

//-- Chamada da rotina automatica para gravar OP Principal
msExecAuto({|x,Y|Mata650(x,Y)},aMata650,3)


If lMSErroAuto
	DisarmTransaction()
	RollBackSX8()
	//MsgStop("Houve erro.")
	Break
endif


End Transaction

If lMsErroAuto
	MostraErro()
	lRet := .f.
Else
	MsgStop("Gerada Op de N.: "+cNumeroOp)
Endif
//////////////FIM GRAVACAO PRINCIPAL



/////////////GRAVA OP DOS VINCULADOS
//////////////
Begin Transaction

//OS CABECALHO
//

//nQtdCabe:=(QTD CABE * (INSUMO/SOMA))/100 = 889/INSUMO = 11,1125

For nVinc:=1 to Len(acol)
	
	
	
	IF ACOL[NVINC][4]>0       ///PARA CUIDAR...
		
		nQtdv:=acol[nVinc][4]
		nPass1:=nQtdv/nSoma
		nPass2:=nGET2*(nPass1)
		nQtdOP:=nPass2/nQTDV
		
		/*
		OS VINCULADOS
		=============
		BUSCA ESTRUTURA
		QUE TENHA CODIGO DO INSUMO
		E DENTRO O INSUMO = CODIGO DA LINHA
		PEGO QTD DESTE INSUMO
		
		QTD VINCULADO=10
		SOMA =90
		
		QTD VINCULADO/SOMA = 11,1
		
		QTD CABEC*((QTD VINCULADO/SOMA)/100) = 111 / QTD VINCULADO = 11,1
		*/
		
		
		
		////GRAVA VINCULADOS
		////
		cNum:='000'    ///SEQUENCIA DA OP, COMEÇA COM ZERO, POIS VAI SOMAR+1 A CADA LINHA
		cNumeroOP:=GETSX8NUM("SC2","C2_NUM")
		cItemOP  :=Soma1(cNum) //incrementado quando do loop
		cSeqOP   :='01'
		cProduto :=ALLTRIM(cGET1)
		cLocal   :=NwFieldGet(oGetDados1,"B1_LOCPAD",NVINC)  //aCol[nVinc][3]     //ALLTRIM(cGet3)  //'01'
		nQuant   :=nQTDOP
		dDatapri :=dGET5  //DDataBase     ///data inicio da producao
		dDataPrf :=dGET6  //DDataBase     ///data entrega da producao
		dDataEmi :=DDataBase     ///data emissao da producao
		cUn      :="UN"
		cOPMestre:=cNumeroOp
		
		aMata650 := {{'C2_NUM'      ,cNumeroOp            ,NIL},;
		             {'C2_ITEM'     ,cItemOp              ,NIL},;
		             {'C2_SEQUEN'   ,cSeqOP               ,NIL},;
		          {'C2_PRODUTO'  ,cProduto             ,NIL},;
		          {'C2_LOCAL'    ,cLocal               ,NIL},;
		{'C2_DATPRI'   ,dDatapri             ,NIL},;
		{'C2_DATPRF'   ,dDataprf              ,NIL},;
		{'C2_EMISSAO'  ,dDataEmi             ,NIL},;
		{'C2_TPOP'     ,'P'                  ,NIL},;
		{'C2_OPPRINC'  ,cOPMestre            ,NIL},;
		          {'C2_QUANT'    ,nQuant               ,NIL}}
		
		//-- Chamada da rotina automatica para gravar OP Principal
		msExecAuto({|x,Y|Mata650(x,Y)},aMata650,3)
		
	ENDIF
	
Next

If lMSErroAuto
	DisarmTransaction()
	RollBackSX8()
	//MsgStop("Houve erro.")
	Break
endif


End Transaction

If lMsErroAuto
	MostraErro()
	lRet := .f.
Else
	MsgStop("Gerada Op de N.: "+cNumeroOp)
Endif


//////////////
//////////////FIM GRAVACAO VINCULADOS

Return lRet

