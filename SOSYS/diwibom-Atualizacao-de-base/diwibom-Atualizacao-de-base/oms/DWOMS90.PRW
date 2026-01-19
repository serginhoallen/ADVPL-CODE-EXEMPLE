#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMSA090  ³ Autor ³ Henry Fila            ³ Data ³ 17.06.99   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nome Orig.³ DFATA09  ³                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Pontos por Setor                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ APDL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DWOMS90()()
Private cCadastro := OemToAnsi("Cadastro de Pontos por Zona e Setor")	//"Cadastro de Pontos por Zona e Setor"
Private aRotina   := MenuDef()

dbSelectArea("DA7")
dbSetOrder(1) //DA7_FILIAL+DA7_PERCUR+DA7_ROTA+DA7_SEQUEN
dbGoTop()

mBrowse(06,01,22,75,"DA7")

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms090Mnt ºAutor  ³Henry Fila          º Data ³  02/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Manutencao do cadastro de Pontos por Setor                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function Oms090Mnt(cAlias, nReg, nOpc)
Local aGet      := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := MsAdvSize( .F. )
Local aAux      := {}
Local aTravas	:= {}
Local aRecno1   := {}
Local aRecno2   := {}
Local aTitles   := {OemtoAnsi("Clientes"),OemToAnsi("Codigos de Enderecamento Postal")} //"Clientes"###"Codigos de Enderecamento Postal"
Local aPages    := {"HEADER"}
Local aNavID    := {}
Local aButtons  := {{"WEB",{|| MsgRun("Mapa da Rota"+"...",,{|| U_Oms090TOk(cZona,cSetor),aAux:=Oms090Mapa(aHeader1,aCols1,aHeader2,aCols2) }),fGeoMapCli(aAux)},"Mapa da Rota", "Geo" }}//"Mapa da Rota"
Local cCpoEdit  := "DA7_PERCUR|DA7_ROTA"
Local nOpca	 	:= 0
Local nPosCod   := 0
Local nSaveSx8  := GetSx8Len()
Local nCntFor   := 0
Local lTrava    := .T.
Local oDlg
Local oDesc
Local aNoFields := {}
Local cSeek     := ""
Local cwhile    := ""
Local nFolder   := 1
Local bCond     := {|| .T.}													// Se bCond .T. executa bAction1, senao executa bAction2
Local bAction1  := {|| Oms090Loc(nOpc,@lTrava,nFolder,@aRecno1,@aRecno2) }	// Retornar .T. para considerar o registro e .F. para desconsiderar
Local bAction2  := {|| .F. }												// Retornar .T. para considerar o registro e .F. para desconsiderar

Private cZona    := IIf (!Inclui,DA7->DA7_PERCUR,CriaVar("DA7_PERCUR"))
Private cSetor   := IIf (!Inclui,DA7->DA7_ROTA  ,CriaVar("DA7_ROTA"))
Private aHeader  := {}
Private aCols	 := {}
Private aCols1   := {}
Private aHeader1 := {}
Private aCols2   := {}
Private aHeader2 := {}
Private cDescSetor:= ""
Private oFolder

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("DA7_PERCUR")
aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("DA7_ROTA")
aadd(aGet,{X3Titulo(),SX3->X3_PICTURE,SX3->X3_F3})

//-- Retorna descricao do Setor.
dbSelectArea("DA6")
dbSetOrder(1)
If !Inclui .And. MsSeek(xFilial("DA6")+cZona+cSetor)
	cDescSetor := DA6->DA6_REF
Endif

//-- Inicializa variaveis para montagem do aCols.
dbSelectArea("DA7")
cSeek  := xFilial("DA7")+cZona+cSetor
cWhile := "DA7_FILIAL+DA7_PERCUR+DA7_ROTA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader e aCols da Folder "Clientes"      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aNoFields := {"DA7_PERCUR","DA7_ROTA","DA7_CEPDE","DA7_CEPATE"}
FillGetDados(nOPc,cAlias,1,cSeek,{|| &cWhile },{{bCond,bAction1,bAction2}},aNoFields,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,Inclui,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/,/*bBeforeCols*/)
aCols1   := aClone(aCols)
aHeader1 := aClone(aHeader)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader e aCols da Folder "CEP"           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nFolder := 2
aCols   := {}
aHeader := {}
aNoFields := {"DA7_PERCUR","DA7_ROTA","DA7_CLIENT","DA7_LOJA","DA7_NOME"}
FillGetDados(nOPc,cAlias,1,cSeek,{|| &cWhile },{{bCond,bAction1,bAction2}},aNoFields,/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,Inclui,/*aHeaderAux*/,/*aColsAux*/,/*bAfterCols*/,/*bBeforeCols*/)
aCols2   := aClone(aCols)
aHeader2 := aClone(aHeader)

AAdd(aObjects, {100,  32, .t., .F.})
AAdd(aObjects, {100, 100, .t., .t.})
aInfo   := {aSize[1], aSize[2], aSize[3], aSize[4], 3, 2}
aPosObj := MsObjSize( aInfo, aObjects )
aPosObj[2,1] += 20

If (lTrava)

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 to aSize[6],aSize[5] Of oMainWnd PIXEL

		@ 41,005 SAY aGet[1][1] SIZE 50,7 OF oDlg PIXEL
		@ 41,030 MsGet cZona PICTURE aGet[1][2] F3 "DA6" WHEN Inclui SIZE 30,7 OF oDlg PIXEL
		@ 41,075 SAY aGet[2][1] SIZE 50,7 OF oDlg PIXEL
		@ 41,090 MsGet cSetor PICTURE aGet[2][2] Valid U_Oms090Vld(oDesc) WHEN Inclui SIZE 30,7 OF oDlg PIXEL
		@ 41,140 MsGet oDesc Var cDescSetor	PICTURE "@!" WHEN .F. SIZE 80,7 OF oDlg PIXEL

		oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlg,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])
		dbSelectArea("DA7")
		//-- Folder -> 2. Codigos de Enderecamento Postal
		aCols   := aClone(aCols2)
		aHeader := aClone(aHeader2)
		oGetD2  := MsGetDados():New(5,5,aPosObj[2,3]-aPosObj[2,1]-30,aPosObj[2,4]-aPosObj[2,2]-10,nOpc,"U_Oms090LOk()","AllWaysTrue()",,.T.,,,,999999,,,,,oFolder:aDialogs[2])
		oGetD2:oBrowse:lDisablePaint := .T.
		//-- Folder -> 1. Clientes
		aCols   := aClone(aCols1)
		aHeader := aClone(aHeader1)
		oGetD1  := MsGetDados():New(5,5,aPosObj[2,3]-aPosObj[2,1]-30,aPosObj[2,4]-aPosObj[2,2]-10,nOpc,"U_Oms090LOk()","AllWaysTrue()",,.T.,,,,999999,,,,,oFolder:aDialogs[1])
		oGetD1:oBrowse:lDisablePaint := .T.
		//-- Selecionar Folder 1.
		oFolder:SetOption(1)
		oFolder:bSetOption := {|nAtu|Oms090Fld(nAtu,oFolder:nOption,oFolder,{oGetD1,oGetD2}) }

	ACTIVATE MSDIALOG oDlg ON INIT (Oms090Ref( { oGetD1, oGetD2 } ),;
									EnchoiceBar(oDlg,{|| nOpcA := 1, If(oGetD1:TudoOk().And.oGetD2:TudoOk().And.U_Oms090TOk(cZona,cSetor),oDlg:End(),nOpcA := 0)},{||oDlg:End()},,aButtons) )

	Do Case
	Case (nOpcA == 1) .And. (nOpc == 3 .Or. nOpc == 4 .Or. nOpc == 5)
		Begin Transaction
			If	U_Oms090Grv(nOpc-2,aRecno1,aRecno2)

				If ExistBlock("OM090GRV")
					ExecBlock("OM090GRV",.F.,.F.,{nOpc-2})
				EndIf

				EvalTrigger()
				While (GetSx8Len() > nSaveSx8)
					ConfirmSx8()
				EndDo
			EndIf
		End Transaction
	Case nOpcA == 0
		While ( GetSx8Len() > nSaveSx8 )
			RollBackSx8()
		EndDo
	EndCase

EndIf

MsUnlockAll()

dbSelectArea("DA7")
dbSetOrder(1) //DA7_FILIAL+DA7_PERCUR+DA7_ROTA+DA7_SEQUEN
Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Dl090LOk   ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 24.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida‡Æo de Linha da GetDados                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Dl090Lok()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ DFata10 - Espec¡fico (DISTRIBUIDORES)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Almir Bandina³14.08.99³XXXXXX³Transforma‡Æo de RdMake para Fonte        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Oms090LOk()
Local aArea    := GetArea()
Local cAlocPer := SuperGetMv("MV_ALOCPER",.F.,"N")
Local cCliente := ""
Local cLoja    := ""
Local cCepDe   := ""
Local cCepAte  := ""
Local lRet     := .T.

If	oFolder:nOption == 1
	//-- Nao avalia linhas deletadas
	If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
		//-- Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey({"DA7_CLIENT","DA7_LOJA"},4)
		//-- Validar campos
		cCliente := GdFieldGet("DA7_CLIENT")
		cLoja    := GdFieldGet("DA7_LOJA")
		If	lRet .And. Empty(cCliente) .Or. Empty(cLoja)
			Help(" ",1,"OBRIGAT")
			lRet := .F.
		EndIf
		//-- Verifica se permite alocacao de cliente em mais de um percurso.
		If	lRet
			If	cAlocPer == "N"
				DA7->(dbSetOrder(2)) //DA7_FILIAL+DA7_CLIENT+DA7_LOJA+DA7_PERCUR+DA7_ROTA
				DA7->(dbSeek(xFilial("DA7")+cCliente+cLoja))
				While DA7->(!Eof() .And. DA7_FILIAL+DA7_CLIENT+DA7_LOJA == xFilial("DA7")+cCliente+cLoja)
					If	DA6->DA6_PERCUR == DA7->DA7_PERCUR .And. DA6->DA6_ROTA <> DA7->DA7_ROTA
						Help(" ",1,"DS8301042",,DA7->DA7_ROTA,05,30) //"Cliente/Loja já cadastrados neste Setor em outra Zona."
						lRet := .F.
						Exit
					EndIf
					DA7->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
Else
	//-- Nao avalia linhas deletadas
	If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
		//-- Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey({"DA7_CEPDE"},4) .And. GDCheckKey({"DA7_CEPATE"},4)
		//-- Validar campos
		cCepDe  := GdFieldGet("DA7_CEPDE")
		cCepAte := GdFieldGet("DA7_CEPATE")
		If	lRet .And. Empty(cCepDe)
			Help(" ",1,"OBRIGAT")
			lRet := .F.
		EndIf
		If	lRet .And. cCepDe > cCepAte
			Help(" ",1,"OMS090CEPM") //"Cep final deve ser maior que o inicial. "
			lRet := .F.
		EndIf
	EndIf
EndIf

If	lRet .And. !GDdeleted(n)
	//-- Reordena a sequencia de entrega de todos os Pontos
	D090Reord()
EndIf

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Oms090Cep   ³ Autor ³ Henry Fila            ³ Data ³ 24.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida‡ao do Cep                             	   		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Dl090Lok()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. ou .F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Almir Bandina³14.08.99³XXXXXX³Transforma‡Æo de RdMake para Fonte        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Oms090Cep()
Local aArea       := GetArea()
Local aAreaDA7    := DA7->(GetArea())
Local cQuery      := ""
Local cConteudo   := &(ReadVar())
Local cCampo      := ReadVar()
Local lRet        := .T.
Local nPosCepDe   := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CEPDE"})
Local nPosCepAte  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CEPATE"})
Local nX          := 0

If	cCampo == 'M->DA7_CEPDE'
	If	Len(AllTrim(cConteudo)) <> Len(DA7->DA7_CEPDE)
		Return (.F.)
	EndIf
Else
	If	Len(AllTrim(cConteudo)) <> Len(DA7->DA7_CEPATE)
		Return (.F.)
	EndIf
EndIf

For nX := 1 to Len(aCols)
	If	nX != n .And. !aCols[nX][Len(aCols[nX])]
		If	cConteudo >= aCols[nx][nPosCepDe] .And. cConteudo <= aCols[nx][nPosCepAte]
			Help(" ",1,"OMS090CEPF") //"Cep já cadastrado em um intervalo."
			lRet := .F.
			Exit
		EndIf
	EndIf
Next

If	lRet
	#IFDEF TOP
		If	.F. //TcSrvType() <> "AS/400"
			cQuery := "SELECT COUNT(*) QTDDA7 FROM "
			cQuery += RetSQlName("DA7") + " DA7 "
			cQuery += "WHERE "
			cQuery += "DA7_FILIAL = '"+xFilial("DA7")+"' AND "
			cQuery += "DA7_CEPDE >= '"+cConteudo+"' AND "
			cQuery += "DA7_CEPATE <= '"+cConteudo+"' AND "
			cQuery += "DA7.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QRYDA7",.F.,.T.)
			If	QRYDA7->QTDDA7 > 0
				Help(" ",1,"OMS090CEPF") //"Cep já cadastrado em um intervalo."
				lRet := .F.
			EndIf
			QRYDA7->(dbCloseArea())
			dbSelectArea("DA7")
		Else
	#ENDIF
			dbSelectArea("DA7")
			dbSetOrder(3)
			MsSeek(xFilial("DA7")+cConteudo,.T.)
			dbSkip(-1)
			While !Eof() .And. DA7->DA7_FILIAL == xFilial("DA7") .And. ;
								DA7->DA7_CEPATE >= cConteudo
				If	cConteudo >=DA7->DA7_CEPDE .And. cConteudo <= DA7->DA7_CEPATE .And. ;
					cZona <> DA7->DA7_PERCUR .And. cSetor <> DA7->DA7_ROTA
					Help(" ",1,"OMS090CEPF") //"Cep já cadastrado em um intervalo."
					lRet := .F.
					Exit
				EndIf
				dbSkip()
			EndDo
	#IFDEF TOP
		EndIf
	#ENDIF
EndIf
RestArea(aAreaDA7)
RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms090Grv ³ Autor ³ Henry Fila            ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Pontos por Setor                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Egydio  ³27.01.00³      ³Conversao PROTHEUS ( OMSA090 )            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function Oms090Grv(nOpcao,aRecno1,aRecno2)
Local nCntFor     := 0
Local nCntFor2    := 0
Local nX          := 0
Local nUsado      := 0
Local aRecno      := {}
Local lGravou     := .F.

//-- Exclusao dos itens dos aCols. Sempre excluir, pois em caso de alteracao da sequencia causara chave duplicada.
For nX := 1 to 2
	aRecno := Iif(nX == 1, aClone(aRecno1), aClone(aRecno2))
	For nCntFor := 1 To Len(aRecno)
		dbGoto(aRecno[nCntFor])
		RecLock("DA7")
		dbDelete()
		MsUnlock()
	Next nCntFor
Next nX
If	nOpcao <> 3
	If (!Empty(cZona) .And. !Empty(cSetor))
		For nX := 1 to 2
			aCols   := Iif(nX == 1, aClone(aCols1)  , aClone(aCols2))
			aHeader := Iif(nX == 1, aClone(aHeader1), aClone(aHeader2))
			nUsado  := Len(aHeader)
			For nCntFor := 1 To Len(aCols)
				If !GDDeleted(nCntFor) .And. Oms090Cols(nX,aHeader,aCols,nCntFor)
					RecLock("DA7",.T.)
					For nCntFor2 := 1 To nUsado
						If (aHeader[nCntFor2][10] != "V")
							DA7->(FieldPut(FieldPos(aHeader[nCntFor2][2]),aCols[nCntFor][nCntFor2]))
						EndIf
					Next nCntFor2
					DA7->DA7_FILIAL := xFilial("DA7")
					DA7->DA7_PERCUR := cZona
					DA7->DA7_ROTA   := cSetor
					MsUnlock()
					lGravou := .T.
				EndIf
			Next nCntFor
		Next nX
	EndIf
EndIf
Return(lGravou)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ D090Cli    ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 21.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida‡ao do Campo DA7_LOJA na GetDados            		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ D090Cli()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ .T. - loja v lida                                            ³±±
±±³          ³ .F. - loja inv lida                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function D090Cli()
Local lRet      := .T.
Local aArea     := GetArea()
Local cCliente  := Space(Len(SA1->A1_COD))
Local cLoja     := Space(Len(SA1->A1_LOJA))
Local cGrpVen   := Space(Len(SA1->A1_GRPVEN))
Local nPosNome  := aScan(aHeader,{|x| Alltrim(x[2]) == "DA7_NOME"})
Local nPosLoja  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_LOJA"})
Local nPosCepDe := aScan(aHeader,{|x| Alltrim(x[2]) == "DA7_CEPDE"})

dbSelectArea("SA1")
Do Case
Case ReadVar() == "M->DA7_CLIENT"
	cCliente := M->DA7_CLIENT
	cLoja    := GdFieldGet("DA7_LOJA")
	SA1->(dbSetOrder(1))
	If	SA1->(!MsSeek(xFilial("SA1")+cCliente)) .And. Empty(cLoja)
		Help(" ",1,"REGNOIS")
		lRet := .F.
	Else
		If !Empty(cLoja)
			If	SA1->(MsSeek(xFilial("SA1")+cCliente+cLoja))
				lRet := RegistroOk("SA1")
				If	lRet
					If	nPosNome > 0
						aCols[n][nPosNome] := SA1->A1_NOME
					EndIf
				EndIf
			EndIf
		Else
			If	nPosNome > 0
				aCols[n][nPosNome] := SA1->A1_NOME
				aCols[n][nPosLoja] := SA1->A1_LOJA
			EndIf
		EndIf
	EndIf

Case ReadVar() == "M->DA7_LOJA"
	cCliente := GdFieldGet("DA7_CLIENT")
	cLoja    := M->DA7_LOJA
	SA1->(dbSetOrder(1))
	If	SA1->(!MsSeek(xFilial("SA1")+cCliente+cLoja))
		lRet := .F.
		Help(" ",1,"REGNOIS")
	Else
		lRet := RegistroOk("SA1")
		If	lRet
			If	nPosNome > 0
				aCols[n][nPosNome] := SA1->A1_NOME
			EndIf
		EndIf
	EndIf

EndCase

//-- Verifica se o cep esta preechido.
If	nPosCepDe > 0
	If !Empty(aCols[n][nPosCepDe]) .And. (!Empty(cCliente) .Or. !Empty(cLoja) )
		Help(" ",1,"OMS090CLI") //"Cliente já incluido nos itens."
		lRet := .F.
	EndIf
EndIf

If	lRet
	//-- Busca o setor do cliente cadastrado.
	DA6->(dbSetOrder(1))
	If	DA6->(MsSeek(xFilial("DA6")+cZona+cSetor))
		If !Empty(DA6->DA6_CODCAL)
			//-- Busca se existe regras de entrega com calendario para o cliente.
			DAD->(dbSetOrder(2))
			If	DAD->(!MsSeek(xFilial("DAD")+Space(Len(cGrpVen))+cCliente+cLoja))
				DAD->(MsSeek(xFilial("DAD")+SA1->A1_GRPVEN+Space(Len(SA1->A1_COD))+Space(Len(SA1->A1_LOJA))))
			EndIf
			If	DAD->(Found())
				DAE->(dbSetOrder(1))
				If	DAE->(MsSeek(xFilial("DAE")+DAD->DAD_CODIGO))
					While DAE->(!Eof()) .And.	DAE->DAE_FILIAL == xFilial("DAE") .And.;
												DAE->DAE_CODIGO == DAD->DAD_CODIGO .And. lRet
						//-- Nao valida caso o calendario do setor seja incompativel.
						lRet := OmsVldCal(DA6->DA6_CODCAL,DAE->DAE_CODCAL)
						If !lRet
							Help(" ",1,"OMS080CAL") //"Existem dias incompatíveis com o calendário associado a zona."
							Exit
						EndIf
						DAE->(dbSkip())
					EndDo
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ D090Seq    ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 21.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador Padrao do N£mero da sequencia Entrega          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ D090Seq()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ nNumSeq - n£mero da pr¢xima sequencia de entrega             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function D090Seq()
Local nTamCpo := TamSx3("DA7_SEQUEN")[1]
Local nPosSeq := aScan(aHeader,{|x| Alltrim(x[2]) == "DA7_SEQUEN"})
Local nNumSeq := 0
Local nY      := 0

For nY := 1 to Len(aCols)
	If	nY != Len(aCols)
		If !aCols[nY][Len(aCols[nY])]
			If	Val(aCols[nY][nPosSeq]) > nNumSeq
				nNumSeq := Val(aCols[nY][nPosSeq])
			EndIf
		EndIf
	EndIf
Next nY
Return(StrZero(nNumSeq+1,nTamCpo))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ D090Ordem  ³ Autor ³ Marcos Cesar        ³ Data ³ 21/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gatilho do campo N£mero da sequencia Entrega                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA090 - Pontor por Setor                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function D090Ordem()
Local nTamCpo := TamSx3("DA7_SEQUEN")[1]
Local nPosSeq := aScan(aHeader,{|x| Alltrim(x[2]) == "DA7_SEQUEN"})
Local cNumSeq := &(ReadVar())
Local nNumSeq := 0
//-- Verifica tamanho do campo Sequencia
If	Len(Trim(cNumSeq)) < nTamCpo
	nNumSeq := Val(cNumSeq)
	cNumSeq := StrZero(nNumSeq,nTamCpo)
	//-- Grava no Array o Numero informado pelo usuario.
	aCols[n][nPosSeq] := cNumSeq
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ D090Ordem  ³ Autor ³ Vicco               ³ Data ³ 25/03/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Reordena a sequencia de entrega de todos os Pontos, caso     ³±±
±±³          ³ a sequencia informada coincida com a de outro cliente.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA090 - Pontor por Setor                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function D090Reord()
Local aArea      := GetArea()
Local nTamSequen := TamSx3("DA7_SEQUEN")[1]
Local aColsTrab  := Aclone(aCols)
Local aColsTemp  := {}
Local nUsado     := 0
Local nInicio    := 0
Local nElem      := 0
Local nPosCepDe  := 0
Local nPosCepAte := 0
Local nPosSequen := 0
Local nPosCliente:= 0
Local nPosLoja   := 0
Local nA         := 0
Local nNewSequen := 0
Local cNewSequen := ""
Local cSequencia := ""
Local cCliente   := ""
Local cLoja      := ""
Local cCepDe     := ""
Local cCepAte    := ""

If oFolder:nOption == 1
	//-- Verifica a Posicao dos Campos no aCols.
	nPosSequen := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_SEQUEN"})
	nPosCliente:= Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CLIENT"})
	nPosLoja   := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_LOJA"})
	//-- Armazena o Cliente/Loja do Elemento do aCols. Sera usado p/
	//-- identificar qual o elemento que teve a Sequencia alterada.
	cCliente   := GdFieldGet("DA7_CLIENT")
	cLoja      := GdFieldGet("DA7_LOJA")
	nUsado     := Len(aHeader1)
Else
	nPosSequen := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_SEQUEN"})
	nPosCepDe  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CEPDE"})
	nPosCepAte := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CEPATE"})
	cCepDe     := GdFieldGet("DA7_CEPDE")
	cCepAte    := GdFieldGet("DA7_CEPATE")
	nUsado     := Len(aHeader2)
EndIf

//-- Sequencia alterada.
cSequencia := GdFieldGet("DA7_SEQUEN")

//-- Ordena o Array de Trabalho pela Sequencia.
Asort(aColsTrab,,, {|x,y| x[nPosSequen] < y[nPosSequen]})

//-- Altera o Numero da Sequencia, se necessario.
For nA := 1 To Len(aColsTrab)

	If	oFolder:nOption == 1

		//-- Verifica se ‚ o Elemento que teve a Sequencia alterada.
		If	!aColsTrab[nA][nUsado+1] .And.;
			(aColsTrab[nA][nPosCliente] <> cCliente .Or.;
			 aColsTrab[nA][nPosLoja]    <> cLoja)
			
			cSequenPesq := aColsTrab[nA][nPosSequen]
			nInicio     := 1
			//-- Verifica se ja existe o Numero da Sequencia no Array.
			While .T.
				nElem := aScan(aColsTrab, {|x| x[nPosSequen] == cSequenPesq .And. !x[nUsado+1]}, nInicio)
				If	nElem > 0
					If	nElem <> nA .And. (nElem < nA .Or. cSequenPesq == cSequencia)
						nNewSequen := Val(cSequenPesq) + 1
						cNewSequen := StrZero(nNewSequen,nTamSequen)
						aColsTrab[nA][nPosSequen] := cNewSequen
					Else
						nInicio := nElem + 1
						Loop
					EndIf
				EndIf
				Exit
			EndDo
		EndIf
		//-- Grava o Elemento no Array Temporario.
		aAdd(aColsTemp, aClone(aColsTrab[nA]))
	Else
		//-- Verifica se ‚ o Elemento que teve a Sequencia alterada.
		If	!aColsTrab[nA][nUsado+1] .And.;
			(aColsTrab[nA][nPosCepDe]  <> cCepDe .Or.;
			 aColsTrab[nA][nPosCepAte] <> cCepAte)
			cSequenPesq := aColsTrab[nA][nPosSequen]
			nInicio     := 1
			//-- Verifica se ja existe o Numero da Sequencia no Array.
			While .T.
				nElem := Ascan(aColsTrab, {|x| x[nPosSequen] == cSequenPesq .And. !x[nUsado+1]}, nInicio)
				If	nElem > 0
					If	nElem <> nA .And. (nElem < nA .Or. cSequenPesq == cSequencia)
						nNewSequen := Val(cSequenPesq) + 1
						cNewSequen := StrZero(nNewSequen,nTamSequen)
						aColsTrab[nA][nPosSequen] := cNewSequen
					Else
	 					nInicio := nElem + 1
						Loop
					EndIf
				EndIf
				Exit
			End
		EndIf
		//-- Grava o Elemento no Array Temporario.
		aAdd(aColsTemp, aClone(aColsTrab[nA]))
	EndIf
Next nA

//-- Ordena novamente o Array pela Sequencia.
aSort(aColsTemp,,, {|x,y| x[nPosSequen] < y[nPosSequen]})

//-- Atualiza o Array.
aCols := aClone(aColsTemp)

//-- Atualiza a variavel n.
If	oFolder:nOption == 1
	oGetD1:Refresh()
Else
	oGetD2:Refresh()
EndIf
RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMSA090VLD ºAutor  ³Microsiga           º Data ³  04/24/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o setor digitado                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 := Zona                                              º±±
±±º          ³ ExpC2 := Setor                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function Oms090Vld(oDesc)
Local lRet  := .T.
Local aArea := GetArea()

//-- Verifica a zona e setor ja estao cadastrados no DA7.
If	Empty(cZona) .And. !Empty(cSetor)
	Help(" ",1,"OBRIGAT")
	lRet := .F.
EndIf

If	lRet .And. !Empty(cZona) .And. !Empty(cSetor)
	dbSelectArea("DA7")
	dbSetOrder(1) //DA7_FILIAL+DA7_PERCUR+DA7_ROTA+DA7_SEQUEN
	If	MsSeek(xFilial("DA7")+cZona+cSetor)
		Help(" ",1,"OMS090ZONA") //"Zona ja existe no cadastro de clientes por setor."
		lRet := .F.
	EndIf
EndIf

//-- Verifica se zona e setor sao correspondentes.
If	lRet .And. !Empty(cZona) .And. !Empty(cSetor)
	dbSelectArea("DA6")
	dbSetOrder(1)
	If	MsSeek(xFilial("DA6")+cZona+cSetor)
		cDescSetor := DA6->DA6_REF
		oDesc:Refresh()
	Else
		Help(" ",1,"OMS090SETO") //"Zona e setores nao correspondentes."
		lRet := .F.
	EndIf
EndIf

RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Oms341TOk ºAutor  ³Henry Fila          º Data ³  09/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida os campos obrigtorios                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cExp1 : Setor                                              º±±
±±º          ³ cExp2 := Zona                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Oms090TOk()
Local lRet   := .T.
Local lRetPe := .T.

If	ExistBlock("OM090TOK")
	lRetPE := ExecBlock("OM090TOK",.F.,.F.)
	lRet   := If(ValType(lRetPE)=="L",lRetPE,lRet)
EndIf

If	lRet .And. Empty(cZona).Or. Empty(cSetor)
	Help(" ",1,"OBRIGAT")
	lRet := .F.
EndIf

If	lRet
	If	oFolder:nOption == 1
		aCols1 := aClone(aCols)
	Else
		aCols2 := aClone(aCols)
	EndIf
EndIf

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS090REF ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Efetua o refresh quando e trocada a getdados de acordo com   ³±±
±±³          ³o folder escolhido                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com a Getdados                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nemhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar o refresh no objeto da ³±±
±±³          ³getdados na troca dos folders                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms090Ref( aGetDad )
Local nLoop := 1

aGetDad[nLoop]:oBrowse:lDisablePaint := .F.
aGetDad[nLoop]:oBrowse:Refresh(.T.)

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS090FLD ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Efetua o tratamento dos acols na troca de folders            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Folder de destino                                    ³±±
±±³          ³ExpN2 : Folder atual                                         ³±±
±±³          ³ExpO3 : Objeto folder                                        ³±±
±±³          ³ExpA4 : Array com a Getdados                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nemhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms090Fld(nFldDest,nFldAtu,oFolder,aGetDad)

Do Case
	Case nFldDest == 1 .And. nFldAtu == 2

		aCols2   := aClone(aCols)
		aHeader2 := aClone(aHeader)

		n := Max(aGetDad[nFldDest]:oBrowse:nAt,1)

		aCols    := aClone(aCols1)
		aHeader  := aClone(aHeader1)
		aGetDad[nFldDest]:oBrowse:lDisablePaint := .F.
		aGetDad[nFldDest]:oBrowse:Refresh(.T.)

	Case nFldDest == 2 .And. nFldAtu == 1

		aCols1   := aClone(aCols)
		aHeader1 := aClone(aHeader)

		n := Max(aGetDad[nFldDest]:oBrowse:nAt,1)

		aCols    := aClone(aCols2)
		aHeader  := aClone(aHeader2)
		aGetDad[nFldDest]:oBrowse:lDisablePaint := .F.
		aGetDad[nFldDest]:oBrowse:Refresh(.T.)

EndCase

n := Max(aGetDad[nFldDest]:oBrowse:nAt,1)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS090COLS³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Valida se o acols esta preenchido ou nao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Acols do folder                                      ³±±
±±³          ³ExpA2 : aHeader corrente                                     ³±±
±±³          ³ExpA3 : aCols corrente                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. ou .F.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms090Cols(nCols,aHeader,aCols,nItem)
Local lRet     := .T.
Local nPosCli  := 0
Local nPosLoja := 0
Local nPosCepDe:= 0
Do Case
	Case nCols == 1
		nPosCli  := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CLIENT"})
		nPosLoja := Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_LOJA"})
		If	(Empty(aCols[nItem][nPosCli]) .And. Empty(aCols[nItem][nPosLoja]))
			lRet := .F.
		EndIf
	Case nCols == 2
		nPosCepDe:= Ascan(aHeader,{|x| Alltrim(x[2]) == "DA7_CEPDE"})
		If	Empty(aCols[nItem][nPosCepDe])
			lRet := .F.
		EndIf
EndCase

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms090Mapa³ Autor ³ Eduardo Riera         ³ Data ³26.02.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina Geoprocessamento dos pontos na rota                   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: aHeader da getdados de clientes                       ³±±
±±³          ³ExpA2: aCols da getdados de clientes                         ³±±
±±³          ³ExpA3: aHeader da getdados de CEP                            ³±±
±±³          ³ExpA4: aCols da getdados de CEP                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA5: Array com os códigos dos clientes                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo verificar os clientes que estao³±±
±±³          ³geocodificados.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms090Mapa(aHeader,aCols,aHeader2,aCols2)
Local aArea    := GetArea()
Local aAreaSA1 := SA1->(GetArea())
Local aCodCli  := {}
Local nX       := 0
Local nUsado1  := Len(aHeader)
Local nUsado2  := Len(aHeader2)
Local nPCli    := aScan(aHeader ,{|x| AllTrim(x[2]) == "DA7_CLIENT"})
Local nPLoja   := aScan(aHeader ,{|x| AllTrim(x[2]) == "DA7_LOJA"})
Local nPCep1   := aScan(aHeader2,{|x| AllTrim(x[2]) == "DA7_CEPDE"})
Local nPCep2   := aScan(aHeader2,{|x| AllTrim(x[2]) == "DA7_CEPATE"})
Local cArquivo := ""
Local cQuery   := ""
Local cAux     := ""
Local cAliasSA1:= "SA1"
//-- Verifica os clientes assinalados como ptos de entrega.
If	nPCli <> 0 .And. nPLoja <> 0
	For nX := 1 To Len(aCols)
		If !aCols[nX][nUsado1+1]
			aadd(aCodCli,{aCols[nX][nPCli],aCols[nX][nPLoja]})
		EndIf
	Next nX
EndIf
//-- Verifica os clientes assinalados por CEP
dbSelectArea("SA1")
dbSetOrder(1)
#IFDEF TOP
	cAliasSA1 := "OMSA090"
	cQuery    := "SELECT A1_COD,A1_LOJA "
	cQuery    += "FROM "+RetSqlName("SA1")+" SA1 "
	cQuery    += "WHERE SA1.A1_FILIAL='"+xFilial("SA1")+"' AND "
	For nX := 1 To Len(aCols2)
		If !aCols2[nX][nUsado2+1]
			cAux += "OR (SA1.A1_CEP >= '"+aCols2[nX][nPCep1]+"' AND SA1.A1_CEP <= '"+aCols2[nX][nPCep2]+"') "
		EndIf
	Next nX
	If Len(cAux)>0
		cQuery += "("+SubStr(cAux,3)+") AND "
		cQuery += "SA1.D_E_L_E_T_ = ' ' "
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSA1)
		While !Eof()
			If aScan(aCodCli,{|x| x[1] == (cAliasSA1)->A1_COD .And. x[2]==(cAliasSA1)->A1_LOJA})==0
				aadd(aCodCli,{(cAliasSA1)->A1_COD,(cAliasSA1)->A1_LOJA})
			EndIf
			dbSkip()
		EndDo
		(cAliasSA1)->(dbCloseArea())
		dbSelectArea("SA1")
	EndIf
#ELSE
	For nX := 1 To Len(aCols2)
		If !aCols2[nX][nUsado2+1] .And. !Empty(aCols2[nX][nPCep2])
			If	Empty(cArquivo)
				cArquivo := CriaTrab(,.F.)
				cQuery   := "A1_FILIAL='"+xFilial("SA1")+"' "
				IndRegua("SA1",cArquivo,"A1_FILIAL+A1_CEP",,cQuery)
				dbGotop()
			EndIf
			dbSelectArea("SA1")
			MsSeek(xFilial("SA1")+aCols2[nX][nPCep1],.T.)
			While !Eof() .And. xFilial("SA1") == SA1->A1_FILIAL .And. SA1->A1_CEP <= aCols2[nX][nPCep2]
				If	aScan(aCodCli,{|x| x[1] == SA1->A1_COD .And. x[2]==SA1->A1_LOJA})==0
					aAdd(aCodCli,{SA1->A1_COD,SA1->A1_LOJA})
				EndIf
				dbSkip()
			EndDo
		EndIf
	Next nX
	If !Empty(cArquivo)
		RetIndex("SA1")
		FErase(cArquivo+OrdBagExt())
	EndIf
#ENDIF
RestArea(aAreaSA1)
RestArea(aArea)
Return(aCodCli)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ OemToAnsi("Pesquisar"), "AxPesqui"	, 0, 1 ,0,.F.},; //"Pesquisar"
						{ OemToAnsi("Visualizar"), "U_Oms090Mnt"	, 0, 2 ,0,NIL},; //"Visualizar"
						{ OemToAnsi("Incluir"), "U_Oms090Mnt"	, 0, 3 ,0,NIL},; //"Incluir"
						{ OemToAnsi("Alterar"), "U_Oms090Mnt"	, 0, 4 ,0,NIL},; //"Alterar"
						{ OemToAnsi("Excluir"), "U_Oms090Mnt"	, 0, 5 ,0,NIL} } //"Excluir"


Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Oms080Loc ³ Autor ³ Marco Bianchi         ³ Data ³15/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao disparada para validar cada registro da tabela      ³±±
±±³          ³ DA7 e verificar se conseguiu travar DA7.                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Tipo de operacao (inclusao, alteracao, etc)          ³±±
±±³          ³ExpL2: Verifica se travou DA7                               ³±±
±±³          ³ExpN3: 1=Folder Clientes   2=Folder CEP                     ³±±
±±³          ³ExpA4: Array com registros da Folder "Clientes"             ³±±
±±³          ³ExpA5: Array com registros da Folder "CEP"                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Oms090Loc(nOpc,lTrava,nFolder,aRecNo1,aRecNo2)
Local lRet := .F.

//-- Se nao for visualizacao ou inclusao dou o softlock
If	nOpc != 2
	If !(SoftLock("DA7"))
		lTrava := .F.
	EndIf
EndIf

If	nFolder == 1 .And. !Empty(DA7_CLIENT)
	aAdd(aRecno1,Recno())
	lRet := .T.
ElseIf	nFolder == 2 .And. Empty(DA7_CLIENT)
	aadd(aRecno2,Recno())
	lRet := .T.
EndIf

Return(lRet)
