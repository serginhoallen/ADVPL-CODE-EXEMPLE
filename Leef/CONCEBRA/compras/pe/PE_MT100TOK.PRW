#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PE_MT100OKºAutor  ³Carlos Galimberti   º Data ³  05/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para validacao NFe                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA103                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT100TOK()
	local cDataApro := ""
	Local lRet :=  .T.
	Local nPosD1_ITNF   
	Local nPosD1_CLVL   
	Local nPosD1_CC   	
	Local nPosD1_ITEMCTA
	Local nPosD1_CONTA  
	Local nPosD1_PEDIDO 
	Local nPosD1_cc     
	Local nPosD1_CLVL   
	local nPosFilial
	local nPosEmi
	local lDtApro 
	local gwFornece 
	local gwLoja 
	Local cTipoCR
	local lSCR
	
	if !( AllTrim(FunName()) $ "MATA103"  ) // se a mata103 for a função executada no menu, executa.
		Return(lRet)
	endif
	
	lDtApro := getMv("MV_XDTAPR",,.F.)
	gwFornece := CA100FOR
	gwLoja := CLOJA
	cTipoCR:= iif( GetMv("MV_APRPCEC",,.F.),"IP" , "PC" )
	lSCR := GetMv("MV_XVSCR",,.F.)
	
	nPosEmi 	  :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_EMISSAO"})

	nPosD1_ITNF   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEM"})
	nPosD1_CLVL   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CLVL"})
	nPosD1_CC     :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CC"})
	nPosD1_ITEMCTA:=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEMCTA"})
	nPosD1_CONTA  :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})
	nPosD1_PEDIDO :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_PEDIDO"})
	nPosD1_cc     :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CC"})
	nPosD1_CLVL   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CLVL"})
	nPosD1_Rateio :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_RATEIO"})
	nPosD1_Prod   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_COD"})

	// Rafael - 08/03/16 
	//Local nPosDE_CC     :=  ascan(aBackSDE,{|x|Alltrim(x[2])=="DE_CC"})       VARIAVEIS NAO ESTAO SENDO UTILIZADAS
	//Local nPosDE_Conta  :=  ascan(aBackSDE,{|x|Alltrim(x[2])=="DE_CONTA"})    VARIAVEIS NAO ESTAO SENDO UTILIZADAS

	aArea :=  GetArea()
	aCT1 := CT1->( GetArea() )

	if cEmpAnt <> "03" //VESSEL

		For i1 := 1 to Len(aCols)

			IF !aCols[i1,Len(aHeader)+1] // Se nao esta deletado.

				DBSelectArea("CT1")
				DBSetOrder(1)
				IF DBSeek( xFilial() + aCols[I1, nPosD1_CONTA])
					IF CT1->CT1_CCOBRG == "1" .and. empty(aCols[i1,nPosD1_CC]) .or.;
					CT1->CT1_CLOBRG == "1" .and. empty(aCols[i1,nPosD1_CLVL]) .or.;
					CT1->CT1_ITOBRG == "1" .and. empty(aCols[i1,nPosD1_ITEMCTA])
						lRet := .f.
						MsgAlert("Há contas contábeis que exigem informar centro de custo, item de conta e/ou classe de valor no documento")
						Exit
					ENDIF

					/*** Diego Bueno - 11/08/2017 - Qualitor 34798 - faltava este EndIf*/
				Endif

				IF (! Alltrim(aCols[i1,nPosD1_cc]) $ GETMV("CV_LIBPC") .and. cEmpAnt == "01" ) .and.;
				(! Alltrim(aCols[i1,nPosD1_CLVL]) $ "2001001/2001002/2001003/8001001/8001002/8001003/8002001" .and. Empty(aCols[i1,nPosD1_PEDIDO]) .and. cEmpAnt == "01")
					lRet := .f.
					MsgAlert("Pedido de Compra obrigatorio nos itens de lançamento!","MT100TOK - Pedido de Compras") 
					Exit
				endif
				/**/


				IF Posicione("CT1",1,xFilial("CT1")+ aCols[i1,nPosD1_CONTA],"CT1_ITOBRG") == "1" .and. Empty(aCols[i1,nPosD1_ITEMCTA])
					lRet := .f.
					MsgAlert("Campo item de conta obrigatorio para esta conta contabil no item: " + aCols[i1,nPosD1_ITNF] + " . Revise a conta contábil com a controladoria.")
					Exit

				ENDIF

				IF Posicione("CT1",1,xFilial("CT1")+ aCols[i1,nPosD1_CONTA],"CT1_CLOBRG") == "1" .and. Empty(aCols[i1,nPosD1_CLVL])
					lRet := .f.
					MsgAlert("Campo 'classe de valor' é obrigatorio para esta conta contabil no item: " + aCols[i1,nPosD1_ITNF] + " . Revise a conta contábil com a controladoria.")
					Exit

				ENDIF
				//				endif /*** Diego Bueno - 11/08/2017 - Qualitor 34798 

				/*
				Modificado em: 21/06/2016
				Autor: Carlos Galimberti
				Chamado: 114142 - controlar obrigatoriedade dos campos centro de custo e conta contabil em NF de entrada
				*/ 

				if (empty(aCols[i1,nPosD1_cc]) .or. empty(aCols[i1,nPosD1_conta])) .and. len(aBackColsSDE) > 0
					nSDEPos := ascan(aBackColsSDE,{|x|alltrim(x[1]) == alltrim(aCols[i1,nPosD1_ITNF])})
					if nSDEPos == 0
						MsgAlert("Nao ha centro de custo vinculado no item: " +aCols[i1,nPosD1_ITNF] + "  e/ou rateios por CC.")
						lRet := .f.
						Exit
					endif
					For i2 :=  1 to Len(aBackColsSDE[nSdePos,2])
						if empty(aBackColsSDE[nSDEPos,2,i2,3]) .or. empty(aBackColsSDE[nSDEPos,2,i2,4])
							MsgAlert("Centro de custo e/ou conta contabil nao esta preenchido")
							lret := .f.
							exit
						elseif Posicione("CT1",1,xFilial("CT1")+ aBackColsSDE[nSDEPos,2,i2,4],"CT1_ITOBRG") == "1"
							if empty(aBackColsSDE[nSDEPos,2,i2,5])
								lret := .f.
								MsgAlert("Item de conta na tela de rateio esta com o campo 'Item de Conta' vazio no item do documento: " + aBackColsSDE[nSDEPos,1] + " e na sequencia: " + aBackColsSDE[nSDEPos,2,i2,1])
								Exit
							endif
						elseif Posicione("CT1",1,xFilial("CT1")+ aBackColsSDE[nSDEPos,2,i2,4],"CT1_CLOBRG") == "1"
							if empty(aBackColsSDE[nSDEPos,2,i2,6])
								lret := .f.
								MsgAlert("Item de conta na tela de rateio esta com o campo 'Classe de Valor' vazio no item do documento: " + aBackColsSDE[nSDEPos,1] + " e na sequencia: " + aBackColsSDE[nSDEPos,2,i2,1])
								Exit
							endif
						endif
					Next
				elseif len(aBackColsSDE) == 0

					IF Empty(aCols[i1,nPosD1_CC]) .or. Empty(aCols[i1,nPosD1_Conta])
						lRet := .f.
						MsgAlert("Campo conta contabil e/ou centro custo obrigatorio.")
						Exit

					ENDIF

				endif

				/*
				Adicionado em: 27/09/2016
				Autor: Diego Bueno
				Chamado: 14885 - obrigar o Centro de Custo independente da Conta Contábil, Item e Classe Valor
				*/
				if GetMv( "MV_XMT100T" , , .T.)  .And. nPosD1_Rateio > 0 .And. nPosD1_CC > 0 .And. nPosD1_ITNF > 0 .And. nPosD1_Prod > 0 .And. ;
				Empty(aCols[i1,nPosD1_CC]) .And. aCols[i1,nPosD1_Rateio] <> '1'

					MsgInfo("Por favor informe o Centro de Custo do item " + AllTrim(aCols[i1,nPosD1_ITNF]) + " - " + AllTrim(aCols[i1,nPosD1_Prod]) + " " + ;
					AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[i1,nPosD1_Prod],"B1_DESC" ) ),"CENTRO DE CUSTO")
					lRet := .f.
					exit

				endif

			Endif

			DbSelectArea("SA2")
			SA2->(DbSetOrder(1))//A2_FILIAL, A2_COD, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_


			//Rotina para verificar se data de emissao da nota fiscal e menor que a data de aprovacao do pedido
			if !Empty(aCols[i1,nPosD1_PEDIDO]) .AND. lDtApro .AND. SA2->(DbSeek(xFilial("SA2") + gwFornece + gwLoja)) .And. SA2->A2_XNFEMIS <> 'S'
				DbSelectArea("SCR")
				SCR->(DbSetOrder(2)) //CR_FILIAL, CR_TIPO, CR_NUM, CR_USER, R_E_C_N_O_, D_E_L_E_T_

				if SCR->(DbSeek(xFilial("SCR") + cTipoCR + aCols[i1,nPosD1_PEDIDO]))
					cDataApro := SCR->CR_DATALIB
					if dToS(dDEmissao) < dToS(cDataApro)
						MsgStop("Data de emissao da nota fiscal: "+substr(dToS(dDEmissao),7,2)+"/"+substr(dToS(dDEmissao),5,2)+"/"+substr(dToS(dDEmissao),1,4)+" menor que a data de aprovacao: "+substr(dToS(cDataApro),7,2)+"/"+substr(dToS(cDataApro),5,2)+"/"+substr(dToS(cDataApro),1,4)+" do pedido: "+aCols[i1,nPosD1_PEDIDO]+", por favor verifique a data de emissao.","Data de emissao inferior a data de aprovacao (MT100TOK)")
						lRet := .F.
					endif
				else
					MsgStop("Filial: " +aCols[i1,nPosFilial]+ " Pedido: "+aCols[i1,nPosD1_PEDIDO]+" nao encontrado na SCR.","Erro registro nao encontrado(MT100TOK)")
					lRet := .F.
				endif
			endif
			
			if lSCR .AND. !Empty(aCols[i1,nPosD1_PEDIDO])
				// Para verificar se o pedido foi aprovado em todos os niveis, independente de C7_CONAPRO
				DbSelectArea("SCR")
				SCR->(DbSetOrder(2)) //CR_FILIAL, CR_TIPO, CR_NUM, CR_USER, R_E_C_N_O_, D_E_L_E_T_
				if SCR->(DbSeek(xFilial("SCR") + cTipoCR + aCols[i1,nPosD1_PEDIDO]))

					While ! SCR->(EOF()) .And. alltrim(xFilial("SCR") + cTipoCR + aCols[i1,nPosD1_PEDIDO]) == alltrim(SCR->( CR_FILIAL + CR_TIPO + CR_NUM))
						if ! ( SCR->CR_STATUS $ "03/05" )
							MsgStop("Pedido de Compras " + aCols[i1,nPosD1_PEDIDO]+" ainda não aprovado por " + alltrim(UsrRetName( SCR->CR_USER)),"Aprovação SCR")
							lRet := .F.
						endif

						SCR->(DbSkip()) 	
					End

				else
					MsgStop("Pedido de Compras " + aCols[i1,nPosD1_PEDIDO]+" sem processo de Aprovação!","Aprovação SCR")
					lRet := .F.
				endif
			endif	
		Next
	Endif
	CT1->( RestArea( aCT1 ))



	RestArea(aArea)

Return lRet
