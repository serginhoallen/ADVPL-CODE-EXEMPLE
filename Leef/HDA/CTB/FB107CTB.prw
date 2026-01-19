#include "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB107CTB ³ Autor ³ Felipe S. Raota              ³ Data ³ 28/03/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Limpeza flags contabilização tabela SEF.                          ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Faros                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB107CTB()

Local cGetNF := Space(15)
Local dGetDT := CtoD("")
Local nX := 0
Local cCheque  := "Nº Cheque:"
Local cData    := "Data Emissão:" 
local _sFiltro := ""

Private aDados := {}
Private oDlg   := Nil
Private oBrw   := Nil
Private oGetNF := Nil
Private oGetDt := Nil
Private oNo    := LoadBitmap(GetResources(), "LBNO")
Private oOk    := LoadBitmap(GetResources(), "LBTIK")
Private nopc   := 0

AADD(aDados, {.T., '', '','','','', 0, 0, '', 0})

DEFINE MSDIALOG oDlg FROM 0,0 TO 300,567 PIXEL TITLE 'Limpeza Flags Contabilização (Cheques)'

@ 0.1, 01 SAY cCheque of oDlg
@ 0.6, 01 GET oGetNF VAR cGetNF OF oDlg
@ 0.1, 12 SAY cData of oDlg
@ 0.6, 12 GET oGetDt VAR dGetDT VALID Nota(@aDados, cGetNF, dGetDT, @_sFiltro) OF oDlg

oBrw:= TCBrowse():New(20, 01, 285, 115, , {'', 'Dt Emissão', 'Número', 'Banco', 'Agencia', 'Conta' ,'Valor', 'ValorBx', 'Beneficiario'}, {10, 30, 25, 20, 20, 15, 20}, oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,,)
oBrw:SetArray(aDados)
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06],;
						Transform(aDados[oBrw:nAt, 07],"@e 999,999,999,999.99"),;
						Transform(aDados[oBrw:nAt, 08],"@e 999,999,999,999.99"),;
						aDados[oBrw:nAt, 09]}}

TButton():New(006, 170, "Marcar Todos" 		, oDlg,{|| MarkAll(@aDados,.T.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(006, 230, "Desmarcar Todos"	, oDlg,{|| MarkAll(@aDados,.F.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
                                                                                                       
TButton():New(138, 050, "Filtro" , oDlg,{|| _Filtro(@aDados, cGetNF, dGetDT, @_sFiltro) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(138, 190, "Confirmar" , oDlg,{|| nOpc:= 1, oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(138, 240, "Cancelar"	, oDlg,{|| nOpc:= 0, oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )

// Evento de duplo click na celula
oBrw:bLDblClick   := {|| AcaoOnClick()}

ACTIVATE MSDIALOG oDlg CENTERED

IF nOpc == 1
	FOR nX := 1 TO Len(aDados)
		
		IF aDados[nX , 1] == .T. //para todos os dados do array ele testa se esta marcado o checkbox para deletar do banco
			
			dbSelectArea("SEF")
			
			SEF->(dbGoTo(aDados[nX, 9]))
			
			If aDados[nX, 9] == SEF->(RecNo()) 
			
				RecLock("SEF",.F.)
					SEF->EF_LA := " "
				SEF->(MsUnLock())
				
				//MsgInfo("Cheque: "+aDados[nx,3]+"liberada para recontabilização")
			ENDIF
		ENDIF
		
	NEXT nX
ELSE
	return(.F.)
ENDIF

Return        

// --------------------------------------------------------------------------
// Filtra registros no markbrowse
Static Function _Filtro (aDados,cGetNF, dGetDT, _sFiltro)

SF2->(_sFiltro := BuildExpr("SEF",oDlg))

Nota(@aDados,cGetNF, dGetDT, _sFiltro)

Return


Static Function MarkAll(_aMark,_lMark)

For _i := 1 to Len(_aMark)
	_aMark[_i,01] := _lMark
next

// Seta vetor para a browse
oBrw:SetArray(_aMark)

// Monta a linha a ser exibida no Browse
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06],;
						aDados[oBrw:nAt, 07],;
						aDados[oBrw:nAt, 08],;
						aDados[oBrw:nAt, 09]}}
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB101CTB  ºAutor  ³Lucas Rodrigues       º Data ³  08/17/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  confere se a nota fiscal informada pelo o usuario existe  º±±
±±º          ³  no banco de dados                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Nota(aDados, cGetNF, dGetDT, _sFiltro)

Local lRet:= .T.      
Local _lContinua	:= .F.
Local _cFilTel 		:= "EF_FILIAL == '"+xFilial("SEF")+"' "

IF !empty(cGetNF)
	_cFilTel += " .and. EF_NUM == '"+cGetNF+"' "
	_lContinua	:= .T.
endif

IF !empty(dGetDT)
	_cFilTel += " .and. DtoS(EF_DATA) == '"+DtoS(dGetDT)+"' "
	_lContinua	:= .T.
endif

IF !empty(_sFiltro)
	_cFilTel += " .and. " + _sFiltro
	_lContinua	:= .T.
endif

IF _lContinua
	// Aplica o filtro
	dbselectarea ("SEF")
	set filter to &(_cFilTel)
	SEF->(dbGoTop ())
	aDados:= {}
	Do While !EOF()
		AADD(aDados, {.T., SEF->EF_DATA, SEF->EF_NUM, SEF->EF_BANCO, SEF->EF_AGENCIA, SEF->EF_CONTA, SEF->EF_VALOR, SEF->EF_VALORBX, SEF->(RecNo()) })
		SEF->(dbSkip())
	EndDo
	
	dbselectarea ("SEF")
	set filter to
	
endif

IF Len(aDados)==0
	AADD(aDados, {.T., '', '','','','', 0, 0, '', 0})
endif  

oBrw:SetArray(aDados)
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06],;
						Transform(aDados[oBrw:nAt, 07],"@e 999,999,999,999.99")}}

oBrw:Refresh()

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AcaoOnClick() ³ Autor ³ Lucas Rodrigues   ³ Data ³17/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função do duplo clique na linha. Atualiza a opção de edição³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB101CTB                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaoOnClick()

IF oBrw:ColPos() == 1
	aDados[oBrw:nAt][1] := !aDados[oBrw:nAt][1]
endif

Return

