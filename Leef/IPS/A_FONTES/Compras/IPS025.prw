#include "rwmake.ch"
#INCLUDE "TOTVS.Ch"
/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Funcao    |IPS025    | Autor | Paola              | Data |  28/06/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa tem como objetivo Marcar pedido de compras         ||
||           | a serem enviadas para o fornecedor.                         ||
||-----------+-------------------------------------------------------------||
|| Parametros| Nenhum                                                      ||
||-----------+-------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       | Especifico IPS                                              ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
===========================================================================/
*/

user Function IPS025()

//Private aNum     := {}
cCond    := " "
cCond += "SC7->C7_FILIAL= XFILIAL('SC7').AND. (SC7->C7_QUJE < SC7->C7_QUANT) .and. EMPTY(SC7->C7_RESIDUO) "
private lMarca
cMarca    := GetMark()
private aCampos:={{"C7_OK",,},{"C7_NUM",NIL,"Pedido",SPACE(6)},{"C7_ITEM",NIL,"Item",SPACE(3)},{"C7_PRODUTO",NIL,"Produto",SPACE(6)},{"C7_DESCRI",NIL,"Descrição",SPACE(20)},{"C7_PRECO",NIL,"Preço","@E 999,999,999.99"},{"C7_TOTAL",NIL,"Total","@E 999,999,999.99"},{"C7_FORNECE",NIL,"Fornecedor",,},{"C7_EMISSAO",NIL,"Emissão",,},{"C7_NUMSC",NIL,"Solicitação",,},{"C7_OBS",NIL,"OBS",,}}
DbSelectArea( 'SC7' )
MsFilter(cCond)
cCadastro := "Envio de email ao Fornecedor"
aRotina   := {{"Pesquisar  "    ,"AXPESQUI"   ,0,1},;
{"Enviar email"   ,"U_Ips025a(cMarca)",0,4}}

DbSelectArea( 'SC7' )
DbSetOrder( 1 )
MarkBrowse( 'SC7', 'C7_OK',,aCampos ,lMarca ,cMarca )
DbGotop()

Return

//====================================================================================\\
user function ips025a(xMarca)
//====================================================================================\\

Local cNumPv := ""

Private nLinha        := 0 // Contador
Private oDlg		  := NIL
Private nX			  := 0
Private cAcessaSC7    := &( " { || " + ChkRH( "IPS025" , "SC7" , "1" ) + " } " )
Private cPerg		  := PADR("IPS055",10)
Private _area


If Pergunte(cPerg,.t.)

	DbSelectArea('SC7')  
	MsFilter(cCond)
	dbgotop()

	Do While !Eof()      
		
		_area:=getarea()
		
		If Marked( 'C7_OK' )

			If cNumPV != SC7->C7_NUM
				
				cNumPV := SC7->C7_NUM
				
				IF MV_PAR01 = 1
					U_IPS026()
					DbSelectarea("SC7")
					RestAREA(_Area)
				ELSEIF MV_PAR01 = 2
					U_IPS055()
					DbSelectarea("SC7")
					RestAREA(_Area)
				ENDIF   
				
			EndIf
		Endif
		
		DbSelectArea("SC7")
		Dbskip()
		
	Enddo
	
EndIf

Return
