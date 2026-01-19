#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB106CTB  บAutor  ณGUSTAVO CORNELLI    บ Data ณ  22/08/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para realizar a limpeza dos flags de contabiliza-บฑฑ
ฑฑบ          ณ cao das REDUวีES Z.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FB106CTB                                                  บฑฑ
ฑฑบ          ณ BASEADO-SE NO FONTE FB101CTB                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB106CTB()

Local dGetDT:= CtoD("")
Local nX := 0
Local cData    := "Data Emissใo:" 
local _sFiltro := ""
Private aDados:= {}
Private oDlg  := Nil
Private oBrw  := Nil
Private oGetDt:= Nil
Private oNo   := LoadBitmap(GetResources(), "LBNO")
Private oOk   := LoadBitmap(GetResources(), "LBTIK")
Private nopc  := 0

AADD(aDados, {.T., '', '', '', '', ''})

DEFINE MSDIALOG oDlg FROM 0,0 TO 300,567 PIXEL TITLE 'Limpeza Flags Contabiliza็ใo (Redu็ใo Z)'

@ 0.1, 01 SAY cData of oDlg
@ 0.6, 01 GET oGetDt VAR dGetDT VALID _redz(@aDados, dGetDT, @_sFiltro) OF oDlg

oBrw:= TCBrowse():New(20, 01, 285, 115, , {'', 'Numero Red. Z', 'Data', 'PDV', 'Cupom Inicial', 'Cupom Final'}, {10, 30, 30, 20, 30, 30}, oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,,)
oBrw:SetArray(aDados)
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06]}}

TButton():New(006, 170, "Marcar Todos" 		, oDlg,{|| MarkAll(@aDados,.T.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(006, 230, "Desmarcar Todos"	, oDlg,{|| MarkAll(@aDados,.F.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
                                                                                                       
TButton():New(138, 050, "Filtro" , oDlg,{|| _Filtro(@aDados, dGetDT, @_sFiltro) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(138, 190, "Confirmar" , oDlg,{|| nOpc:= 1, oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(138, 240, "Cancelar"	, oDlg,{|| nOpc:= 0, oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )


// Evento de duplo click na celula
oBrw:bLDblClick   := {|| AcaoOnClick()}

ACTIVATE MSDIALOG oDlg CENTERED

IF nOpc == 1
	FOR nX := 1 TO Len(aDados)
		
		IF aDados[nX , 1] == .T. //para todos os dados do array ele testa se esta marcado o checkbox para deletar do banco
			
			dbSelectArea("SFI")
			dbSetOrder(1)
			dbSeek(XFilial("SFI")+DTOS(CTOD(aDados[nx,3]))+aDados[nx,4]+aDados[nx,2])
			
			IF found()
				
				RecLock("SFI",.F.)
				SFI->FI_FDTLANC := StoD('')
				SFI->(MsUnLock())
				
				//MsgInfo("Redu็ใo / PDV: "+aDados[nx,2]+" / "+aDados[nx,4]+" liberada para recontabiliza็ใo")
			ENDIF
		ENDIF
		
	NEXT nX
ELSE
	return(.F.)
ENDIF

Return        

// --------------------------------------------------------------------------
// Filtra registros no markbrowse
Static Function _Filtro (aDados,dGetDT, _sFiltro)

SFI->(_sFiltro := BuildExpr("SFI",oDlg))

_redz(@aDados, dGetDT, _sFiltro)

Return


Static Function MarkAll(_aMark,_lMark)

For _i := 1 to Len(_aMark)
	_aMark[_i,01] := _lMark
next

// Seta vetor para a browse
oBrw:SetArray(_aMark)

// Monta a linha a ser exibina no Browse
oBrw:bLine:= {|| {IIF(	_aMark[oBrw:nAt, 01], oOk, oNo),;
						_aMark[oBrw:nAt, 02],;
						_aMark[oBrw:nAt, 03],;
						_aMark[oBrw:nAt, 04],;
						_aMark[oBrw:nAt, 05],;
						_aMark[oBrw:nAt, 06]}}

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB101CTB  บAutor  ณLucas Rodrigues       บ Data ณ  08/17/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  confere se a nota fiscal informada pelo o usuario existe  บฑฑ
ฑฑบ          ณ  no banco de dados                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _redz(aDados, dGetDT, _sFiltro)
Local lRet:= .T.      
Local _lContinua	:= .F.
Local _cFilTel 		:= "FI_FILIAL == '"+xFilial("SFI")+"' "

IF !empty(dGetDT)
	_cFilTel += " .and. DtoS(FI_DTMOVTO) == '"+DtoS(dGetDT)+"' "
	_lContinua	:= .T.
endif

IF !empty(_sFiltro)
	_cFilTel += " .and. " + _sFiltro
	_lContinua	:= .T.
endif

IF _lContinua
	// Aplica o filtro
	dbselectarea ("SFI")
	set filter to &(_cFilTel)
	SFI->(dbGoTop ())
	aDados:= {}
	Do While !EOF()
		AADD(aDados, {.T., SFI->FI_NUMREDZ, DTOC(SFI->FI_DTMOVTO), SFI->FI_PDV, SFI->FI_NUMINI, SFI->FI_NUMFIM})
		SFI->(dbSkip())
	EndDo
	
	dbselectarea ("SFI")
	set filter to
	
endif

IF Len(aDados)==0
	AADD(aDados, {.T., '', '', '', '', ''})
endif  

oBrw:SetArray(aDados)
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06]}}

oBrw:Refresh()

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณAcaoOnClick() ณ Autor ณ Lucas Rodrigues   ณ Data ณ17/08/2010ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Fun็ใo do duplo clique na linha. Atualiza a op็ใo de edi็ใoณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ FB101CTB                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AcaoOnClick()

IF oBrw:ColPos() == 1
	aDados[oBrw:nAt][1] := !aDados[oBrw:nAt][1]
endif

Return
