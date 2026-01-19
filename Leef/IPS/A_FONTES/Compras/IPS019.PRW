#include "rwmake.ch"
#INCLUDE "Protheus.Ch"
/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Funcao    |IPS019    | Autor | Paola              | Data |  28/06/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa tem como objetivo Marcar cotacoes de compras       ||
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
\===========================================================================/
*/

user Function IPS019()
Private cCond    := ''                                                                                                                                                      
cCond += 'SC8->C8_FILIAL = xFilial("SC8").and. EMPTY(SC8->C8_NUMPED)'
private lMarca   
cMarca    := GetMark()
private aCampos:={{"C8_OK",,},{"C8_NUM",NIL,"Cotação",SPACE(6)},{"C8_ITEM",NIL,"Item",SPACE(3)},{"C8_PRODUTO",NIL,"Produto",SPACE(6)},{"C8_FORNECE",NIL,"Fornecedor",SPACE(15)} ,{"C8_TOTAL",NIL,"Total","@E 999,999,999.99"},{"C8_QUANT",NIL,"Quantidade","@E 999999999.99"},{"C8_PRECO",NIL,"Preço","@E 999,999,999.99"},{"C8_NUMSC",NIL,"Solicitação",SPACE(6)},{"C8_OBS",NIL,"OBS",,}}
DbSelectArea( 'SC8' )
MsFilter(cCond)     

cCadastro := "Envio de email ao Fornecedor"
aRotina   := {{"Pesquisar  "    ,"AXPESQUI"   ,0,1},;
			    {"Enviar email"   ,"U_IPS019a(cMarca)",0,4}}

DbSelectArea( 'SC8' )
DbSetOrder(1)

MarkBrowse( 'SC8', 'C8_OK',,aCampos, lMarca,cMarca )
Dbgotop()

Return

//====================================================================================\\
User Function Ips019a(xMarca)
//====================================================================================\\

Processa( {|| Envia_email(xMarca) }, "Enviando", "Enviando Email..." )
Return


//====================================================================================\\
Static Function Envia_email(xMarca)
//====================================================================================\\
Private nLinha        := 0 // Contador
Private oDlg		  := NIL
Private nX			  := 0
Private cAcessaSC8    := &( " { || " + ChkRH( "IPS019" , "SC8" , "1" ) + " } " )
Private _area
DbSelectArea("SC8")
DbSetorder(1)
MsFilter(cCond)     
Dbgotop()
Do While !Eof() 
	_area:=getarea() 
	If !Marked( 'C8_OK' )
   		DbSkip()
	    DbSelectArea("SC8")
        RestArea(_area)
    Else
      U_IPS018()
      DbSelectArea("SC8")
      RestArea(_area)
   Endif
	DbSelectArea("SC8")
	DbSetorder(1)
	Dbskip()
Enddo
Return