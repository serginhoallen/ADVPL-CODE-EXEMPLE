#include "Protheus.ch"                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB103CTB  บAutor  ณLucas Rodrigues     บ Data ณ  08/17/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para realizar a limpeza dos flags de contabiliza-บฑฑ
ฑฑบ          ณ cao das contas a receber                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FB103CTB                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FB103CTB()

Local cGetTit:= Space(9)
Local cGetPar:= Space(2)
Local nX := 0 
Local cTitulo := "Nบ Titulo:"
Local cParcela := "Parcela:"
Local cPrefixo := "Prefixo:"
Local LCHECKMARCA:= .F.
Local LCHECKINV:= .F.
Local dGetDT:= CtoD("")          
Local cData    := "Data Emissใo:" 
local _sFiltro := ""
Private aDados:= {}     
Private cGetPre := UPPER(Space(3))
Private oDlg  := Nil
Private oBrw  := Nil
Private oGetTit:= Nil
Private oGetPar:= Nil
Private oNo   := LoadBitmap(GetResources(), "LBNO")
Private oOk   := LoadBitmap(GetResources(), "LBTIK")
Private nopc  := 0 


AADD(aDados, {.T., '', '', '', '', '', '', '', 0})
                                         	
DEFINE MSDIALOG oDlg FROM 0,0 TO 300,567 PIXEL TITLE 'Limpeza Flags Contabiliza็ใo (Contas a receber)'
@ 0.1, 01 SAY cPrefixo OF oDlg
@ 0.7, 01 GET cGetPre OF oDlg
@ 0.1, 05 SAY cTitulo OF oDlg
@ 0.7, 05 GET oGetTit VAR cGetTit OF oDlg
@ 0.1, 12 SAY cParcela OF oDlg
@ 0.7, 12 GET oGetPar VAR cGetPar VALID BuscaDupli(@aDados,cGetPre, cGetTit, cGetPar, dGetDT, @_sFiltro) OF oDlg
@ 0.1, 15 SAY cData of oDlg
@ 0.7, 15 GET oGetDt VAR dGetDT VALID BuscaDupli(@aDados,cGetPre, cGetTit, cGetPar, dGetDT, @_sFiltro) OF oDlg

oBrw:= TCBrowse():New(20, 01, 285, 115, , {'', 'Dt Emissใo','Prefixo','N๚mero', 'Parcela', 'Cliente', 'Loja', 'Valor', 'Recno'}, {15, 30, 25, 20, 20, 15, 20, 20}, oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,,)
oBrw:SetArray(aDados)
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06],;
						aDados[oBrw:nAt, 07],;
						Transform(aDados[oBrw:nAt, 08],"@e 999,999,999,999.99"),;
						aDados[oBrw:nAt, 09]}}
			                                                                                          
			  
TButton():New(006, 170, "Marcar Todos" 		, oDlg,{|| MarkAll(@aDados,.T.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(006, 230, "Desmarcar Todos"	, oDlg,{|| MarkAll(@aDados,.F.) },50,010,,,.F.,.T.,.F.,,.F.,,,.F. )
                                                                                     
TButton():New(138, 050, "Filtro" , oDlg,{|| _Filtro(@aDados,cGetPre, cGetTit, cGetPar, dGetDT, @_sFiltro) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(138, 190, "Confirmar" , oDlg,{|| nOpc:= 1, oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
TButton():New(138, 240, "Cancelar"	, oDlg,{|| nOpc:= 0, oDlg:End()},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )


// Evento de duplo click na celula
oBrw:bLDblClick   := {|| AcaoOnClick()}
                               
ACTIVATE MSDIALOG oDlg CENTERED

		IF nOpc == 1
			  cGetPre := UPPER(cGetPre)
			  
			  FOR nX := 1 TO Len(aDados)	
			  	
			  	IF aDados[nX , 1] == .T. //para todos os dados do array ele testa se esta marcado o checkbox para deletar do banco
			  		
			  		dbSelectArea("SE1")
			  		DbGoTo(aDados[nX,09])
	  		
				  		RecLock("SE1",.F.)
						SE1->E1_LA := "N"
						SE1->(MsUnLock())
				  		
				  		//MsgInfo("Inclusใo do Tํtulo "+aDados[nX, 3]+" "+aDados[nX, 4]+" "+aDados[nX, 5]+" liberada para recontabiliza็ใo")
				    
			  	ENDIF
			  	
			  NEXT nX
		ENDIF        
Return                    

// --------------------------------------------------------------------------
// Filtra registros no markbrowse
Static Function _Filtro (aDados,cGetPre, cGetTit, cGetPar, dGetDT, _sFiltro)

SE1->(_sFiltro := BuildExpr("SE1",oDlg))

BuscaDupli(@aDados,cGetPre, cGetTit, cGetPar, dGetDT, _sFiltro)

Return

Static Function MarkAll(_aMark,_lMark)

For _i := 1 to Len(_aMark)
	_aMark[_i,01] := _lMark
next

// Seta vetor para a browse
oBrw:SetArray(_aMark)

// Monta a linha a ser exibina no Browse
oBrw:bLine:= {|| {IIF(_aMark[oBrw:nAt, 01], oOk, oNo),;
							_aMark[oBrw:nAt, 02],;
							_aMark[oBrw:nAt, 03],;
							_aMark[oBrw:nAt, 04],;
							_aMark[oBrw:nAt, 05],;
							_aMark[oBrw:nAt, 06],;
							_aMark[oBrw:nAt, 07],;
							Transform(_aMark[oBrw:nAt, 08],"@e 999,999,999,999.99"),;
							_aMark[oBrw:nAt, 09]}}

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB103CTB  บAutor  ณLucas Rodrigues บ Data ณ  08/17/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  confere se a duplicata informada pelo o usuario existe  บฑฑ
ฑฑบ          ณ  no banco de dados                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function BuscaDupli(aDados,cGetPre, cGetTit, cGetPar, dGetDT, _sFiltro)
Local lRet:= .T.
Local _lContinua	:= .F.
Local _cFilTel 		:= "E1_FILIAL == '"+xFilial("SE1")+"' "
cGetPre := UPPER(cGetPre)                       

IF !empty(cGetPre+cGetTit+cGetPar)
	_cFilTel += " .and. E1_PREFIXO == '"+cGetPre+"' "
	_cFilTel += " .and. E1_NUM == '"+cGetTit+"' "
	IF !empty(cGetPar)
		_cFilTel += " .and. E1_PARCELA == '"+cGetPar+"' "
	endif
	_lContinua	:= .T.
endif

IF !empty(dGetDT)
	_cFilTel += " .and. DtoS(E1_EMISSAO) == '"+DtoS(dGetDT)+"' "
	_lContinua	:= .T.
endif

IF !empty(_sFiltro)
	_cFilTel += " .and. " + _sFiltro
	_lContinua	:= .T.
endif

IF _lContinua
	// Aplica o filtro
	dbselectarea ("SE1")
	set filter to &(_cFilTel)
	SE1->(dbGoTop ())
	aDados:= {}
	Do While !EOF()
		AADD(aDados, {.T., SE1->E1_EMISSAO, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_VALOR, SE1->(RecNo()) })
		SE1->(dbSkip())
	EndDo
	
	dbselectarea ("SE1")
	set filter to
	
endif

IF Len(aDados)==0
	AADD(aDados, {.T., '', '', '', '', '', '', '', 0})
endif 

oBrw:SetArray(aDados)                   
oBrw:bLine:= {|| {IIF(	aDados[oBrw:nAt, 01], oOk, oNo),;
						aDados[oBrw:nAt, 02],;
						aDados[oBrw:nAt, 03],;
						aDados[oBrw:nAt, 04],;
						aDados[oBrw:nAt, 05],;
						aDados[oBrw:nAt, 06],;
						aDados[oBrw:nAt, 07],;
						Transform(aDados[oBrw:nAt, 08],"@e 999,999,999,999.99"),;
						aDados[oBrw:nAt, 09]}}
						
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
ฑฑณUso       ณ FB103CTB                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AcaoOnClick()

Do Case
	Case oBrw:ColPos() == 1
			aDados[oBrw:nAt][1] := !aDados[oBrw:nAt][1]
	EndCase
	
Return
