
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GFAT001   ºAutor  ³Marcelo Colvero     º Data ³  13/01/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição para retornar o nome do cliente/ fornecedor      º±±
±±º          ³ corretamente conforme o tipo do Pedido de Venda e Doc Saidaº±± 
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


#Include "Totvs.ch"
#Include "RwMake.ch"
#Include "Protheus.ch"

/*/{Protheus.doc} GFAT001
Definição para retornar o nome do cliente/ fornecedor corretamente conforme o tipo do Pedido de Venda e Doc Saida
@author Marcelo Colvero
@since 13/01/2015
@version 1.0
@return cNome,Nome do cliente 
/*/User Function GFAT001()

Local cNome := ""

If FunName() == "MATA410" .Or. FunName() == "MATA440"
	If SC5->C5_TIPO $ "B*D"
		cNome := Posicione( "SA2", 1, xFilial( "SA2" ) + SC5->( C5_CLIENTE + C5_LOJACLI ), "A2_NOME" )
	Else
		cNome := Posicione( "SA1", 1, xFilial( "SA1" ) + SC5->( C5_CLIENTE + C5_LOJACLI ), "A1_NOME" )
	EndIf
Else
	If FunName() == "MATA450" .Or. FunName() == "MATA455" .Or. FunName() == "MATA456" .Or. FunName() == "MATA460A"
		cNome := Posicione( "SA1", 1, xFilial( "SA1" ) + SC9->( C9_CLIENTE + C9_LOJA ), "A1_NOME" )
	Else
		If SF2->F2_TIPO $ "B*D"
			cNome := Posicione( "SA2", 1, xFilial( "SA2" ) + SF2->( F2_CLIENTE + F2_LOJA ), "A2_NOME" )
		Else
			cNome := Posicione( "SA1", 1, xFilial( "SA1" ) + SF2->( F2_CLIENTE + F2_LOJA ), "A1_NOME" )
		EndIf
	EndIf
EndIf

Return cNome