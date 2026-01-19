#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_GAT    º Autor ³ Jose Vergani       º Data ³  10/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa que ajusta os campos da movimentacao de conserva- º±±
±±º          ³ doras - Gatilho                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function DV_GAT(_cCampo)

Do Case
	Case _cCampo == "ZK_SUBST"
		M->ZK_TROCA   := "N"
		M->ZK_INICIO  := "N"
		M->ZK_ADICAO  := "N"
		M->ZK_RETIRAD := "N"
	Case _cCampo == "ZK_TROCA"
		M->ZK_SUBST   := "N"
		M->ZK_INICIO  := "N"
		M->ZK_ADICAO  := "N"
		M->ZK_RETIRAD := "N"
	Case _cCampo == "ZK_INICIO"
		M->ZK_SUBST   := "N"
		M->ZK_TROCA   := "N"
		M->ZK_ADICAO  := "N"
		M->ZK_RETIRAD := "N"
	Case _cCampo == "ZK_ADICAO"
		M->ZK_TROCA   := "N"
		M->ZK_SUBST   := "N"
		M->ZK_INICIO  := "N"
		M->ZK_RETIRAD := "N"
	Case _cCampo == "ZK_RETIRAD"
		M->ZK_TROCA  := "N"
		M->ZK_SUBST  := "N"
		M->ZK_ADICAO := "N"
		M->ZK_INICIO := "N"
EndCase

Return