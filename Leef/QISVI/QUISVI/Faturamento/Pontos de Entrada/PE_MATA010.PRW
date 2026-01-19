#Include "Protheus.ch"
#Include "Topconn.ch"
#Include "Tbiconn.ch"        
#Include "TOTVS.ch"

/*/{Protheus.doc} PE_MATA010
Pontos de Entrada da Rotina MATA010 (Cadastro de Produtos)
@author Lucas Moresco - Sosys
@since 25/08/2015
@version 1.0
/*/

/*/{Protheus.doc} MT010BRW 
Ponto de entrada disparado antes da abertura do Browse. Utilizado para inserir novas opções no array aRotina. 
@author Lucas Moresco - Sosys
@since 25/07/2015
@version 1.0
/*/
User Function MT010BRW()

	Aadd(aRotina,{"Disp. Venda","U_DispVen()" ,0,3,0,Nil})  
	
Return()

/*/{Protheus.doc} DispVen
Rotina responsável pela abertura da tela de consulta de Disponibilidade de Venda do Produto seleciona.
Exibi as quantidade em Pedido de Venda, quantidade em estoque e quantidade empenhada.
@author Lucas Moresco - Sosys
@since 25/08/2015
@version 1.0

/*/
User Function DispVen()

Local aArea       := GetArea()
Local aAreaSC5    := SC5->(GetArea())
Local aAreaSC6    := SC6->(GetArea())
Local aAreaSA1    := SA1->(GetArea())
Local aAreaSB2    := SB2->(GetArea())

Private cNumProd  := ""
Private cDescProd := ""
Private cLocal    := "01"
Private oFont1    := TFont():New("Arial Narrow",,020,,.F.,,,,,.F.,.F.)
Private oFont1N   := TFont():New("Arial Narrow",,020,,.T.,,,,,.F.,.F.)

	cNumProd  := SB1->B1_COD
	cDescProd := SB1->B1_DESC
	DisplayScreen()	
			
	RestArea(aArea)
	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
	RestArea(aAreaSA1)
	RestArea(aAreaSB2)

Return()

/*/{Protheus.doc} DisplayScreen
Rotina auxiliar que exibe a tela com as informações da consulta.
@author Lucas Moresco - Sosys
@since 26/08/2015
@version 1.0 
/*/
Static Function DisplayScreen()

Local aItens    := {}
Local aSldProd  := {}
Local nVlrTotal := 0
Private oDlg
Private oBtnSair
Private oSay1
Private oSay2
Private oSay3
Private oSay4
Private oSay5
Private oSay6
Private oSay7
Private oSay8
Private oSay9
Private oSay10
Private oSay11
Private oSay12
Private oSay13
Private oSay14
Private oListBox

	aItens   := GetPed()
	aSldProd := GetSalDisp(cNumProd,cLocal)
		
	DEFINE MSDIALOG oDlg TITLE "Consulta Disponibilidade de Venda" FROM 0,0  TO 500, 700 PIXEL
		
		@ 005, 004 SAY oSay1  PROMPT "Cod. Produto:"  			    SIZE 045, 011 OF oDlg FONT oFont1   COLORS 0, 16777215 PIXEL
    	@ 005, 098 SAY oSay2  PROMPT cNumProd         			    SIZE 145, 011 OF oDlg FONT oFont1N  COLORS 0, 16777215 PIXEL
    	@ 020, 004 SAY oSay3  PROMPT "Desc. Produto:" 			    SIZE 045, 011 OF oDlg FONT oFont1   COLORS 0, 16777215 PIXEL
    	@ 020, 098 SAY oSay4  PROMPT cDescProd        			    SIZE 294, 010 OF oDlg FONT oFont1N  COLORS 0, 16777215 PIXEL
    	@ 035, 004 SAY oSay5  PROMPT "Qtd. Disp. em Estoque:"       SIZE 150, 011 OF oDlg FONT oFont1   COLORS 0, 16777215 PIXEL
    	@ 035, 090 SAY oSay6  PROMPT aSldProd[1][1]                 SIZE 050, 010 OF oDlg PICTURE "@E 9,999,999.99"  FONT oFont1N  COLORS 0, 16777215 PIXEL
    	@ 050, 004 SAY oSay7  PROMPT "Previsão de Produção Diária:" SIZE 150, 011 OF oDlg FONT oFont1   COLORS 0, 16777215 PIXEL
    	@ 050, 090 SAY oSay8  PROMPT aSldProd[1][2]                 SIZE 045, 011 OF oDlg PICTURE "@E 9,999,999.99"  FONT oFont1N  COLORS 0, 16777215 PIXEL
    	
    	@ 065, 004 LISTBOX oListBox VAR cVar Fields Header "Pedido de Venda / Item","Cliente","Saldo em P.V. a Faturar","Data de Entrega" SIZE 342, 125 OF oDlg PIXEL;
   		
    	oListBox:SetArray(aItens)
		oListBox:bLine := {|| {AllTrim(aItens[oListBox:nAt,1]),;
   		AllTrim(aItens[oListBox:nAt,2]),;
   		AllTrim(Transform(aItens[oListBox:nAt,3],"@E 9,999,999.99")),;
   	   	AllTrim(DtoC(StoD(aItens[oListBox:nAt,4])))}}
   	   		
   		oListBox:Refresh()

		For iy := 1 To Len(aItens)
			nVlrTotal += aItens[iy][3]
		Next
				
		@ 195, 004 SAY oSay9  PROMPT "Total Pedido a Faturar:" SIZE 150, 011 OF oDlg                             FONT oFont1 COLORS 0, 16777215 PIXEL
    	@ 195, 120 SAY oSay10 PROMPT nVlrTotal                 SIZE 060, 010 OF oDlg PICTURE "@E 999,999,999.99" FONT oFont1N COLORS 0, 16777215 PIXEL
   		@ 210, 004 SAY oSay11 PROMPT "Saldo Estim. (Sld Atual + Prev. de Prod.):"      SIZE 150, 011 OF oDlg                             FONT oFont1 COLORS 0, 16777215 PIXEL
    	@ 210, 120 SAY oSay12 PROMPT (aSldProd[1][1] + aSldProd[1][2])                 SIZE 060, 010 OF oDlg PICTURE "@E 999,999,999.99" FONT oFont1N COLORS 0, 16777215 PIXEL
   		@ 225, 004 SAY oSay13 PROMPT "Saldo Disponível para Venda:"                    SIZE 150, 011 OF oDlg                             FONT oFont1 COLORS 0, 16777215 PIXEL
    	@ 225, 120 SAY oSay14 PROMPT ((aSldProd[1][1] + aSldProd[1][2]) - nVlrTotal)  SIZE 060, 010 OF oDlg PICTURE "@E 999,999,999.99" FONT oFont1N COLORS 0, 16777215 PIXEL
   
    	@ 226, 307 BUTTON oBtnSair PROMPT "Sair" ACTION (oDlg:End()) SIZE 037, 012 OF oDlg PIXEL
    	
	ACTIVATE MSDIALOG oDlg
	
	
Return()

/*/{Protheus.doc} GetSalDisp
Rotina auxiliar que consulta o saldo disponível e previsão de entrada.
@author Lucas Moresco - Sosys
@since 26/08/2015
@version 1.0 
/*/
Static Function GetSalDisp(cNumPrd,cLocProd)

Local aRet := {}

	DbSelectArea("SB2");DbSetOrder(1)

	If (DbSeek(xFilial("SB2")+cNumPrd+cLocProd))
		Aadd(aRet,{SaldoSB2(),SB2->B2_SALPEDI})	
	Else
		Aadd(aRet,{0,0})	
	EndIf
		
Return(aRet)

/*/{Protheus.doc} GetPed
Rotina auxiliar que realiza a consulta dos pedidos de venda e seus saldos.
@author Lucas Moresco - Sosys
@since 26/08/2015
@version 1.0 
/*/
Static Function GetPed()

Local aItens := {}
Local cQry   := {}

	If (Select("TMPPED")) > 0
		TMPPED->(DbCloseArea())
	EndIf

	cQry := "SELECT SC5.C5_NUM, SC6.C6_ITEM, SA1.A1_NOME, (SC6.C6_QTDVEN - SC6.C6_QTDENT) AS SALDOPED, SC6.C6_ENTREG FROM "+RetSqlName("SC5")+" SC5(NOLOCK) "+chr(13)
	cQry +=  "INNER JOIN "+chr(13)
	cQry +=  "	"+RetSqlName("SC6")+" SC6(NOLOCK) "+chr(13)
	cQry +=  "      ON (SC5.C5_NUM = SC6.C6_NUM AND SC6.C6_FILIAL = '"+xFilial("SC6")+"' AND SC6.D_E_L_E_T_ <> '*') "+chr(13)
	cQry +=  "  INNER JOIN "+chr(13)
	cQry +=  "	"+RetSqlName("SA1")+" SA1(NOLOCK) "+chr(13)
	cQry +=  "     ON (SA1.A1_COD = SC5.C5_CLIENTE AND SA1.A1_LOJA = SC5.C5_LOJACLI AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND SA1.D_E_L_E_T_ <> '*') "+chr(13)
	cQry +=  "  INNER JOIN "+chr(13) 
	cQry +=  "  "+RetSqlName("SF4")+" SF4(NOLOCK) "+chr(13) 
	cQry +=  "     ON (SF4.F4_CODIGO = SC6.C6_TES AND SF4.F4_FILIAL = '"+xFilial("SF4")+"' AND SF4.D_E_L_E_T_ <> '*') "+chr(13)
	cQry +=  "WHERE "+chr(13)
	cQry +=  " SC6.C6_PRODUTO = '"+cNumProd+"' AND "+chr(13)
	cQry +=  " SC6.C6_LOCAL = '"+cLocal+"' AND "+chr(13)
	cQry +=  " SC6.C6_BLQ <> 'R' AND "+chr(13)
	cQry +=  " (SC6.C6_QTDVEN - SC6.C6_QTDENT > 0) AND "+chr(13)
	cQry +=  " SF4.F4_DUPLIC = 'S' AND "+chr(13)
	cQry +=  " SC5.C5_FILIAL = '"+xFilial("SC5")+"' AND "+chr(13)
	cQry +=  " SC5.D_E_L_E_T_ <> '*' "+chr(13)
	cQry +=  "ORDER BY SC5.C5_NUM "
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TMPPED",.T.,.T.)
	
	DbSelectArea("TMPPED");DbGoTop()
	
	While !Eof()
		Aadd(aItens,{ TMPPED->C5_NUM+"/"+TMPPED->C6_ITEM, TMPPED->A1_NOME, TMPPED->SALDOPED, TMPPED->C6_ENTREG })
		DbSkip()
	EndDo
	
	If (Empty(aItens))
		Aadd(aItens,{"", "", 0, ""})
	EndIf
	
	
	If (Select("TMPPED")) > 0
		TMPPED->(DbCloseArea())
	EndIf

Return(aItens)