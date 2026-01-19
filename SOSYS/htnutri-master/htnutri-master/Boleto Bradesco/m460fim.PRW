#INCLUDE "RWMAKE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPROGRAMA  ³ M460FIM  º AUTOR ³ AP6 IDE            º DATA ³  18/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDESCRICAO ³ PONTO DE ENTRADA APOS A GRAVAÇAO DA NF DE SAIDA E FORA DA  º±±
±±º          ³ TRANSAÇAO                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUSO       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍAÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function M460FIM()
Local lCDL := .F., _aBoleto := {}
Local aSF2 := SF2->( GetArea() )
Local aSD2 := SD2->( GetArea() )

//if Aviso("ATENCAO","Deseja imprimir o aviso de faturamento ?",{"SIM","NÃO"}) == 1
//	U_RFIN03(sf2->f2_doc,sf2->f2_serie,sf2->f2_cliente) //Impressao do aviso de faturamento
//endif

RestArea(aSF2)
RestArea(aSD2)

//*********************************************
// Gerar Automatico Dados SPED Exportação
//*********************************************
_nordsc5:=sc5->(indexord())
_nregsc5:=sc5->(recno())
_nordsd2:=sd2->(indexord())
_nregsd2:=sd2->(recno())

SD2->(dbsetorder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
cChaveSD2:=SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)
/*If SD2->(dbseek(cChaveSD2))
	SC5->( DbSetOrder(1), DbSeek( xFilial("SC5") + SD2->D2_PEDIDO ) )
	//Inicio alteração 14/06/2016
	//Verifica se existe contratação cadastrada no pedido de venda
	If !Empty(sc5->c5_codcont)
		Reclock("SF2")
		SF2->F2_CODCONT := SC5->C5_CODCONT
		SF2->( msunlock() )
		//muda o status do cadastro de contratação para carregado
		Dbselectarea("ZAM")
		Dbsetorder(3)
		If zam->(dbseek(xFilial("ZAM")+sc5->c5_codcont))
			ZAM->(reclock("ZAM",.f.))
			ZAM->ZAM_STATUS := "C" //Carregado
			If Empty(ZAM->ZAM_DANFE)
				ZAM->ZAM_DANFE  := SF2->F2_DOC
			Else
				ZAM->ZAM_DANFE  := Alltrim(ZAM->ZAM_DANFE)+"/"+SF2->F2_DOC
			Endif
			ZAM->( msunlock() )
		Endif
	Endif
Endif */
sc5->(dbsetorder(_nordsc5))
sc5->(dbgoto(_nregsc5))
sd2->(dbsetorder(_nordsd2))
sd2->(dbgoto(_nregsd2))
//Fim
If SF2->F2_EST == "EX"
	
	SD2->(dbsetorder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	cChaveSD2:=SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)
	If SD2->(dbseek(cChaveSD2))
		While !SD2->(eof()) .and. cChaveSD2 == SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA)
			lCDL := CDL->( DbSetOrder(2),DbSeek( xFilial("CDL") + SD2->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_ITEM) ) )
			
			RecLock("CDL",!lCDL)
			
			CDL->CDL_FILIAL := SF2->F2_FILIAL
			CDL->CDL_DOC	:= SF2->F2_DOC
			CDL->CDL_SERIE	:= SF2->F2_SERIE
			CDL->CDL_ESPEC	:= SF2->F2_ESPECIE
			CDL->CDL_CLIENT	:= SF2->F2_CLIENTE
			CDL->CDL_LOJA	:= SF2->F2_LOJA
			CDL->CDL_EMIEXP	:= SF2->F2_EMISSAO
			CDL->CDL_DTDE	:= SF2->F2_EMISSAO
			CDL->CDL_DTAVB	:= SF2->F2_EMISSAO
			CDL->CDL_UFEMB	:= SC5->C5_UFEMB
			CDL->CDL_LOCEMB	:= SC5->C5_LOCEMB
			CDL->CDL_PRODNF := SD2->D2_COD
			CDL->CDL_ITEMNF := SD2->D2_ITEM
			
			CDL->( DbUnLock() )
			
			SD2->(dbskip())
		Enddo
	Endif
	
Endif


//***************************************************
// Caso seja Boleto a venda chama tela de impress?o
//***************************************************
//SD2->( DbSetOrder(8), DbSeek( xFilial("SD2") + SE1->E1_PEDIDO ) ) //SD2->D2_PEDIDO //RETIRADO, POIS O SD2 NÃO ESTAVA POSICIONADO
//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
SD2->( DbSetOrder(3), DbSeek( xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA ) )
SCV->( DbSeek( xFilial("SCV")+SD2->D2_PEDIDO) )
//if (AllTrim( Upper(SCV->CV_FORMAPG) ) $ 'BOL/BK/BL/') //.and. .F. //cEmpAnt == '01' .and.
//_cBanco := space(3)
if (AllTrim( Upper(SCV->CV_FORMAPG) ) == 'BOL') //.and. sm0->m0_codfil <> '02' //.and. .F. //cEmpAnt == '01' .and.
	/*
	@ 200,001 to 330,220 dialog odlg5 title "Boleto - Banco"
	@ 010,010 SAY "Banco"
	@ 010,055 get _cBanco size 050,000 picture F3 "SA6" valid !Empty(_cBanco)
	@ 040,040 bmpbutton type 01 action close(odlg5)
	
	activate dialog odlg5 centered
	*/
	aadd( _aBoleto, SF2->F2_SERIE )	// 01
	aadd( _aBoleto, SF2->F2_SERIE )	// 02
	
	aadd( _aBoleto, SF2->F2_DOC )	// 03
	aadd( _aBoleto, SF2->F2_DOC )	// 04
	
	aadd( _aBoleto, Space( Len(SE1->E1_PARCELA) )  )		// 05
	aadd( _aBoleto, Replicate("Z",Len(SE1->E1_PARCELA) ) )  // 06
	
	aadd( _aBoleto, Space( Len(SE1->E1_PORTADO) )  )		// 07
	aadd( _aBoleto, Replicate("Z",Len(SE1->E1_PORTADO) ) )	// 08
	
	aadd( _aBoleto, SF2->F2_CLIENTE )	// 09
	aadd( _aBoleto, SF2->F2_CLIENTE )	// 10
	
	aadd( _aBoleto, SF2->F2_LOJA )		// 11
	aadd( _aBoleto, SF2->F2_LOJA )		// 12
	
	aadd( _aBoleto, SF2->F2_EMISSAO )	// 13
	aadd( _aBoleto, SF2->F2_EMISSAO )	// 14
	
	aadd( _aBoleto, stod('20100101') )	// 15
	aadd( _aBoleto, stod('20250101') )	// 16
	
	aadd( _aBoleto, Space( Len(SE1->E1_NUMBOR) )  )			// 17
	aadd( _aBoleto, Replicate("Z",Len(SE1->E1_NUMBOR) ) )	// 18
	
	aadd( _aBoleto, Space( Len(SF2->F2_CARGA) )  )			// 19
	aadd( _aBoleto, Replicate("Z",Len(SF2->F2_CARGA) ) )	// 20
	
	aadd( _aBoleto, "" )	// 21
	aadd( _aBoleto, "" )	// 22
	
	u_RFINR013(_aBoleto)
	
	RestArea(aSF2)
	RestArea(aSD2)
	
endif
Return
