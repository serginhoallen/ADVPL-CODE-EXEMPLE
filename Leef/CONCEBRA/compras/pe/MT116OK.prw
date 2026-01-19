#INCLUDE "PROTHEUS.CH"

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  MT116OK    ºAutor  ³ Diego Bueno       º Data ³  16/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³ Ponto de entrada na validacao da Confirmacao do Doc. De	  º±±
±±º          ³ Conhecimento de Frete.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA103                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT116OK()
Local lExclusao := PARAMIXB[1]
Local lRet :=  .T.
Local nPosD1_ITNF
Local nPosD1_CLVL
Local nPosD1_CC
Local nPosD1_ITEMCTA
Local nPosD1_CONTA
Local nPosD1_PEDIDO
Local nPosD1_cc
Local nPosD1_CLVL

if !( AllTrim(FunName()) $ "MATA116"  ) .Or. lExclusao
	Return(lRet)
endif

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
				
				IF GetMV("MV_XPCCTE",,.F.) .And. (!alltrim(aCols[i1,nPosD1_cc]) $ GETMV("CV_LIBPC") .and. cEmpAnt == "01" ) .and. ;
					(!alltrim(aCols[i1,nPosD1_CLVL]) $ "2001001/2001002/2001003/8001001/8001002/8001003/8002001" .and. Empty(aCols[i1,nPosD1_PEDIDO]) .and. cEmpAnt == "01")
					lRet := .f.
					MsgAlert("Pedido de Compra obrigatorio nos itens de lançamento!")
					Exit
					
				endif
				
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
			endif
			
			/*
			**		NO MATA116, nao carregar o aColsSDE e nem aBackColsSDE
					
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
			
			*/	
						
			/*
			Adicionado em: 27/09/2016
			Autor: Diego Bueno
			Chamado: 14885 - obrigar o Centro de Custo independente da Conta Contábil, Item e Classe Valor
			*/
			if GetMv( "MV_XMT116T" , , .T.)  .And. nPosD1_Rateio > 0 .And. nPosD1_CC > 0 .And. nPosD1_ITNF > 0 .And. nPosD1_Prod > 0 .And. ;
				Empty(aCols[i1,nPosD1_CC]) .And. aCols[i1,nPosD1_Rateio] <> '1'
				
				MsgInfo("Por favor informe o Centro de Custo do item " + AllTrim(aCols[i1,nPosD1_ITNF]) + " - " + AllTrim(aCols[i1,nPosD1_Prod]) + " " + ;
				AllTrim( Posicione("SB1",1, xFilial("SB1") + aCols[i1,nPosD1_Prod],"B1_DESC" ) ),"CENTRO DE CUSTO")
				lRet := .f.
				exit
				
			endif
			
		Endif
		
	Next
Endif
CT1->( RestArea( aCT1 ))
RestArea(aArea)
Return lRet