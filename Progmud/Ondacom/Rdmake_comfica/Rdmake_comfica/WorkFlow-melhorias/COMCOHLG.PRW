#INCLUDE "PROTHEUS.CH"
#Include "RWMAKE.CH"
#INCLUDE "TbiConn.ch"
#INCLUDE "FWMVCDEF.CH"
#Include 'topconn.ch'

/*/{Protheus.doc} COMCOHLG
Consulta Log Alteracao CondPagto e Adiantamento
@author Thabata Castilho
@since 02/08/2023
@version 1.0
/*/

USER Function COMCOHLG()

Local oDlg
Local oListBox
Local aHList     := {}
Local aRet:= {}
private cAliasx := GetNextAlias()

//busca dados do banco pra popular o array
cQuery := " SELECT DISTINCT COH_XNEWVL,COH_NUMSC,COH_ITEM,COH_DOCPED,COH_ITPED,COH_UCLS,COH_XDTALT,COH_XCAMPO,COH_XMOTIV,COH_XANTVL,COH_XDTFLA "
cQuery += " FROM "+ RetSqlName("COH")+ " COH" "
cQuery += " WHERE COH_DOCPED ='" + Alltrim(SCR->CR_NUM) + "' AND COH.D_E_L_E_T_ ='' "
cQuery += " ORDER by COH_XDTALT, COH_XDTFLA "
If Select( cAliasx ) > 0
	(cAliasx)->( dbCloseArea() )
Endif

DbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasx, .T., .T. )
TcSetField( cAliasx, "COH_XDTALT" ,"D", 8,0)
TcSetField( cAliasx, "COH_XDTFLA" ,"D", 8,0)

dbSelectArea(cAliasx)
(cAliasx)->(DbGoTop())

WHILE (cAliasx)->(!EOF())
	
	aAdd(aRet, {(cAliasx)->COH_NUMSC, (cAliasx)->COH_ITEM,(cAliasx)->COH_DOCPED, (cAliasx)->COH_ITPED,  (cAliasx)->COH_UCLS , (cAliasx)->COH_XDTALT ,   (cAliasx)->COH_XCAMPO,  (cAliasx)->COH_XMOTIV, (cAliasx)->COH_XANTVL, (cAliasx)->COH_XNEWVL, (cAliasx)->COH_XDTFLA  }) 
  
	(cAliasx)->(DbSkip())
ENDDO


(cAliasx)->(DbGoTop())

If (cAliasx)->(!Eof())
	
	Define MsDialog oDlg Title "ALTERACOES DO PEDIDO" From 9,0 To 35,150
		
	AAdd( aHList,"Num. SC  ")
	AAdd( aHList,"Item SC  ")
	AAdd( aHList,"Pedido   ")
	AAdd( aHList,"Item Ped ")
	AAdd( aHList,"Usuario  ")
	AAdd( aHList,"Data alt ")
	AAdd( aHList,"Campo    ")
	AAdd( aHList,"Motivo   ")
	AAdd( aHList,"Valor ant")
	AAdd( aHList,"Valor Atu")
	AAdd( aHList,"Data aprv")
	
	
	oListBox := TWBrowse():New(005,005,580,170,,aHList,,oDlg,,,,,,,,,,,,,"ARRAY", .T.)
	oListBox:SetArray( aRet )
	oListBox:bLine := {|| {	Alltrim(aRet[oListBox:nAt,01]),;
						   	Alltrim(aRet[oListBox:nAt,02]),;
							Alltrim(aRet[oListBox:nAt,03]),;
							Alltrim(aRet[oListBox:nAt,04]),;
							Alltrim(aRet[oListBox:nAt,05]),;
							Alltrim(DTOC(aRet[oListBox:nAt,06])),;
							Alltrim(aRet[oListBox:nAt,07]),;                               
							Alltrim(aRet[oListBox:nAt,08]),;
							Alltrim(aRet[oListBox:nAt,09]),;
							Alltrim(aRet[oListBox:nAt,10]),;
							Alltrim(DTOC(aRet[oListBox:nAt,11]))}}
	
	DEFINE SBUTTON FROM 175, 565 TYPE 2 OF oDlg ENABLE ONSTOP "Sair" ACTION (oDlg:End())
	ACTIVATE MSDIALOG oDlg CENTERED
	
Else
	Return
EndIf

Return .T.

//Funcao para criar as colunas do grid
Static Function MCFG006TIT(cCampo,cTitulo,nArrData,cPicture,nAlign,nSize,nDecimal)
Local aColumn
Local bData 	:= {||}
Local amp		:= ("{||" + cCampo +"}")
Default nAlign 	:= 1
Default nSize 	:= 20
Default nDecimal:= 0
Default nArrData:= 0

If nArrData > 0
	bData := &amp 
EndIf

aColumn := {cTitulo,bData,,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return {aColumn}
