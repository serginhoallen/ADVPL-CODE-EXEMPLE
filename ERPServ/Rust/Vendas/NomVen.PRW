#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOMVEN    º Autor ³George S Rodrigues  º Data ³  16/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para exibir nome do Vendedor                        º±±
±±º          ³ em campo virtual no pedido de vendas (SC5)                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function NOMVEN()

Private cNomVen
cNomVen := ""

If INCLUI
	   //	cnomclifor := POSICIONE("SA2",1,XFILIAL("SA2")+M->C5_CLIENTE+M->C5_LOJACLI,"A2_NOME")   
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+M->C5_VEND1,"A3_NREDUZ")
	 /*	  
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+M->C5_VEND2,"A3_NREDUZ")
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+M->C5_VEND3,"A3_NREDUZ")
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+M->C5_VEND4,"A3_NREDUZ")
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+M->C5_VEND5,"A3_NREDUZ")
*/
Else
	//	cnomclifor := POSICIONE("SA2",1,XFILIAL("SA2")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A2_NOME")  
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND1,"A3_NREDUZ")   
  /*
   		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND2,"A3_NREDUZ")  
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND3,"A3_NREDUZ")  
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND4,"A3_NREDUZ")  
		cNomVen    := POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND5,"A3_NREDUZ")  
  */
Endif

Return(cNomVen)