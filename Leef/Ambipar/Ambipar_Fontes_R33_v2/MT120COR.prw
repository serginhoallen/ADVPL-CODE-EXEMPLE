#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT120COR  ºAutor  ³ Experfite          º Data ³  12/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para exibir legenda especifica            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AMBIPAR                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT120COR()

Local nI      := 0
Local aCorUsr := ParamIXB[1]		//Array com as legendas

SCR->( DbSetOrder(3))
SCR->( DbSeek("02020PC"+ PADR("000275",50)+"0204"))
SCR->( DbSetOrder(1))

l1:= SCR->(DbSetOrder(3), DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0104" ) )
l2:= SCR->(DbSetOrder(3), DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0204" ) )
l3:= SCR->(DbSetOrder(3), DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0304" ) )
l4:= SCR->(DbSetOrder(3), DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0404" ) )

c5:= '( '+ ; 
	'SCR->(DbSetOrder(3),'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0104" ).AND.'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0204" ).AND.'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0304" ).AND.'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0404" ) ) )'
l5=&c5

c6 := 'SCR->(DbSetOrder(3), '+ ;
		'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0104" ).OR.' + ;
		'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0204" ).OR.' + ;
		'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0304" ).OR.' + ;
		'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0404" ) )'
l6 := &c6

For nI := 1 To Len(aCorUsr)                             
	aCorUsr[nI,1] := aCorUsr[nI,1]+'.And. ( '+ ; 
	'SCR->(DbSetOrder(3),'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0104" ).AND.'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0204" ).AND.'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0304" ).AND.'+;
	'!DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0404" ) ) )'
Next nI

Aadd( aCorUsr,{'SCR->(DbSetOrder(3), '+ ;
					'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0104" ).OR.' + ;
					'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0204" ).OR.' + ;
					'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0304" ).OR.' + ;
					'DbSeek( SC7->C7_FILIAL+"PC"+PADR(SC7->C7_NUM,50)+"0404" ) )', "BR_MARRON" } )
 
Return (aCorUsr)