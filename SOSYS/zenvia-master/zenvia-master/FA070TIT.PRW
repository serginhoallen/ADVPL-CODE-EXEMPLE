#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "topconn.ch"
#include "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA070TIT  ºAutor ³Pietro Lopes        º Data ³  02/20/19    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envia as baixas manuais para o Webservice de desbloqueio   º±±
±±º          ³ Editado por Guilherme Barrios. Adicionado validações		  º±±
±±º 		   diferentes, taxas e selects a pedido do cliente            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FA070TIT()

	Local aAreaSE1   := GetArea()
	Local lParcial   := .F.
	Local lFA070TIT  := .F.
	Local nCRM       := 0
	Local oDetPagamento 
    Local aTabBaixa  := {}
    Local nContar    := 0
	Local _SiglaMot  := ""

	Private aHeadOut := {}
	Private cUniJson := ''
	Private oRest := FWRest():New("https://protheus-service.zenvia.com") 
 	
    // Captura os motivos da baixa para capturar a sigla para gravação no campo E1_ZENMTBX
    aTabBaixa := ReadMotBx()

	For nContar = 1 to Len(aTabBaixa)
	    If Upper(Alltrim(Substr(aTabBaixa[nContar],07,10))) == Alltrim(Upper(cMotBx))
           _SiglaMot := Alltrim(Upper(Substr(aTabBaixa[nContar],01,05)))
		   Exit
		Endif
	Next nContar	

	ConOut("Baixa manual - Inicio")

    // Atualiza o campo E1_ZENMTBX com a sigla do motivo da baixa
   	DbSelectArea("SE1")	
    RecLock("SE1",.F.)
    SE1->E1_ZENMTBX := _SiglaMot
    MsUnLock() 

	lFA070TIT := .T.
	IIF(ExistBlock("ENVFAT"),U_ENVFAT(lFA070TIT,.F.),lFA070TIT := .F.) // Verifica se é Faturamento com Invoice
	lFA070TIT := .F.
		
	If (SE1->E1_PREFIXO == 'SVA' .OR. SE1->E1_PREFIXO == 'RSP' .OR. SE1->E1_PREFIXO == 'RPS') .AND. _SIGLAMOT <> 'RDE' // Não deixa baixas dedutíveis enviar ao cliente
		dbSelectArea("SC5") // Verifica se é CRM ou Chargify
		dbSetOrder(1) // C5_FILIAL + C5_NUM
		If dbSeek( xFilial("SC5") + SE1->E1_PEDIDO )
			If SC5->C5_ZENCHVU <> 0 
				nCRM := SC5->C5_ZENCHVU
				oDetPagamento := detectarPagamentoCRM():new(SE1->E1_NUM ,;
														 SE1->E1_PREFIXO,;
														 SE1->E1_ZENCTRO,;
														 SE1->E1_VENCTO ,;
														 nCRM           ,;
														 lParcial	    ,;
														 M->NVALREC     ,;
														 SE1->E1_LINKBOL,;
														 SE1->E1_LINKFAT,;
														 SE1->E1_LINKNOT,;
														 SE1->E1_LINKXML )
				oDetPagamento:buscarFaturas()
				oDetPagamento:montarJson(oDetPagamento:aFaturas)
				freeobj(oDetPagamento)
			EndIf 
		EndIf
	EndIf 
	RestArea(aAreaSE1)
Return .T.
