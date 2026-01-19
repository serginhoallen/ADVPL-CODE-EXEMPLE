#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA410MNU º Autor ³Cesar Chena         º Data ³ 21/10/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada inclusao de novo item de menu para        º±±
±±º          ³ Pedidos de Venda.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 Rust / Resinar                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MA410MNU

Local _aArea    := GetArea()
Local _aAreaSC5 := SC5->(GetArea())
Local _aAreaSC6 := SC6->(GetArea())

//msgstop(_aRotina)														George 08/05/2012

If SM0->M0_CODIGO == "01" 											// Rust
	aadd(aRotina,{"Pre-Nota Rust","MATR730",0,2,0,NIL})
ElseIf SM0->M0_CODIGO == "02" 	                                   	// Resinar 
	aadd(aRotina,{"Entrada Pedidos","U_TMTR730A",0,2,0,NIL`}) 
	aadd(aRotina,{"Pre-Nota Resinar","U_TMTR730",0,2,0,NIL})  
ElseIf SM0->M0_CODIGO == "04" 										// Ananse    
	aadd(aRotina,{"Pre-Nota Ananse","MATR730",0,2,0,NIL})    
ElseIf SM0->M0_CODIGO == "05" 										// Ananse    
	aadd(aRotina,{"Pre-Nota Yan","MATR730",0,2,0,NIL})	
Endif

SC5->(RestArea(_aAreaSC5))
SC6->(RestArea(_aAreaSC6))
RestArea(_aArea)

Return(NIL)
