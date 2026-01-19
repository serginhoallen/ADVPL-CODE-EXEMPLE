#include "totvs.ch"
#DEFINE CRLF Chr(13)+Chr(10)


/*/{SelectLote.doc} SelecLote
	Função chamada na validacao de usuario do campo C6_QTDVEN.
	Busca os lotes para o produto informado. Conforme regra definida retorna o 
	lote e data de validade e atualiza os campos C6_LOTECTL e C6_DTVALID.
	
	@type  User Function
	@author Samuel Schneider
	@since 01/07/2019
	@version 1.0

	
	/*/
User Function SelecLote()

	Local aArea      as Array
	Local aSb2       as Array	
	Local cLocal     as Char
	Local nQtnVen    as Numeric
	Local lUsaVenc   as Logical
	Local lVldDtLote as Logical
	Local lInfoWms   as Logical
	Local lRet       as Logical
	Local aSldLote   as Array
	Local aLotes     as Array
	Local nPosLote   as Numeric
	Local nPosProd	 as Numeric
	Local nPosDtLot  as Numeric
	Local nPLocal    as Numeric
	Local nPosQtd    as Numeric
	Local nPosPrc    as Numeric
	Local nPosVlr    as Numeric
	Local nX         as Numeric
	Local nAvisOpc   as Numeric
	Local nDifer     as Numeric
	Local nPosQlib   as Numeric
	Local dDataRegra as Date
	Local cTitAvis   as Char
	Local cTextAvis  as Char
	Local a			 as Numeric
	Private _aACols    as Array

	lRet := .T.
	if GetMv("ES_SELLOTE")
	

		aArea      := GetArea()
		aSb2       := SB2->(getArea())
		lUsaVenc   := SuperGetMv('MV_LOTVENC')=='S'
		lVldDtLote := SuperGetMV("MV_VLDLOTE",.F.,.T.)
		lInfoWms   := .F.
		nPosProd   := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO"}) 
		nPosLote   := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_LOTECTL"}) 
		nPosDtLot  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_DTVALID"}) 
		nPLocal    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_LOCAL"})
		nPosQtd    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_QTDVEN"})
		nPosPrc    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRCVEN"})
		nPosVlr    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALOR"})
		nPosQlib    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_QTDLIB"})
		nAvisOpc   := 0

		nX         := 0
		nDifer     := 0
		aLotes     := {}

		cTitAvis  := "Quantidade x Lote"
		cTextAvis := "Saldo do Lote"
		
		dDataRegra := dDataBase// + 3
		aSldLote   := {}

		_aACols := aClone(aCols)
		
		cProd   := _aACols[n][nPosProd]
		cLocal  := _aACols[n][nPLocal]
		nQtnVen := _aACols[n][nPosQtd]

		dbSelectArea("SB2")
		dbSetOrder(1)
		if dbSeek(xFilial("SB2")+cProd+cLocal)
			nStok:= SaldoSb2(,GetNewPar("MV_QEMPV",.T.))

			aSldLote := SldPorLote( cProd,;
									cLocal,;
									SaldoSb2(nil,.F.),;
									0,;
									Nil,;
									Nil,;
									Nil,;
									'',;
									NIL,;
									NIL,;
									NIL,;
									lUsaVenc,;
									,;
									,;
									IIf(lVldDtLote,dDataBase,Nil),;
									lInfoWms)

			if !Empty(aSldLote)
				//Menor para o maior
				Asort(aSldLote,,,{ | x,y | y[7] > x[7] } )

				for a := 1 To len(aSldLote)
					if a == 1
							aadd(aLotes,aSldLote[a])
					elseIf aScan(aLotes,{|x| x[1]==aSldLote[a,1]}) > 0
							nPos := aScan(aLotes,{|x| x[1]==aSldLote[a,1]})
							aLotes[nPos,5] += aSldLote[a,5]
					else
							aadd(aLotes,aSldLote[a])
					endIf
				next a
				
				aSldLote := {}
				aSldLote := aLotes

				for nX := 1 To Len(aSldLote)
					if aSldLote[nX][7] >= dDataRegra
						if aSldLote[nX][5] >= nQtnVen//nStok >= nQtnVen
							
							_aACols[n][nPosLote] := aSldLote[nX][01] //atualiza lotectl
							_aACols[n][nPosDtLot]:= aSldLote[nX][07] //atualiza data de validade
							//U_ValidDtaLote(u_SLDINSUF())
							AtuCols()
							exit 
						else
							If !FWIsInCallStack("CNTA120")
							
								nAvisOpc := AVISO(cTitAvis, "Lote:  "+aSldLote[nX][01]+" "+CRLF;
														+"Saldo: "+Transform(aSldLote[nX][5],PesqPict("SC6","C6_QTDVEN"))+" "+CRLF;
														+"Quantidade informado no Pedido:"+Transform(nQtnVen,PesqPict("SC6","C6_QTDVEN"))+" "+CRLF+" "+CRLF;
														+"Saldo do Lote menor que a quantidade informado para o item "+cProd+" "+CRLF+" "+CRLF;
														+"Utilizar a quantidade total do lote?";
														,{"Confirmar", "Cancelar" },3)
							
							Else
								nAvisOpc := 0
							EndIf

							If nAvisOpc == 1
								
								_aACols[n][nPosLote]  := aSldLote[nX][01] //atualiza lotectl
								_aACols[n][nPosDtLot] := aSldLote[nX][07] //atualiza data de validade
								_aACols[n][nPosQtd]   := aSldLote[nX][05] //atualiza quantidade
								_aACols[n][nPosVlr]   := _aACols[n][nPosQtd]  * _aACols[n][nPosPrc] 
								If MV_PAR01 == 1 
									_aACols[n][nPosQlib] := aSldLote[nX][05]
								endIf 
								//Cria nova linha com os dados da linha que esta posicionada porem com lote 
								//vazio e com a diferenca que sobrou da quantidade
								nDifer        :=  nQtnVen - aSldLote[nX][5]
								aNewLinha     := aClone(_aACols[n])

								aNewLinha[nPosQtd]   := nDifer 
								aNewLinha[nPosVlr]	 := aNewLinha[nPosQtd] * aNewLinha[nPosPrc]
								aNewLinha[nPosLote]  := ''
								aNewLinha[nPosDtLot] := ctod('//')
								aNewLinha[1] := StrZero(Len(_aACols)+1,2)	

								If MV_PAR01 == 1 
									aNewLinha[nPosQlib] := nDifer
								endIf 
								//Adicionar nova Linha
								aadd(_aACols,aNewLinha)
								//U_ValidDtaLote(u_SLDINSUF())
								AtuCols()
								exit
							Else
								If !Empty(_aACols[n][nPosLote]) .and. !Empty(_aACols[n][nPosDtLot])
									_aACols[n][nPosLote]  := ''
									_aACols[n][nPosDtLot] := ctod('//')
									_aACols[n][nPosVlr]   := nQtnVen  * _aACols[n][nPosPrc] 
									//AtuCols()
								endIf
								exit
							endIf
						endIf
					endIf
				next nX

				//Essa função esta no X3_VALID do campo C6_LOTECTL
				//estou prechendo o campo do lote
				//chamo ela para validacao 
				/*If !Empty(_aACols[n][nPosLote])
					//SldAtuEst(cProd,cLocal,nQtnVen,aCols[n][nPosLote])
					lRet := A410LotCTL()
					
					//Caso a função retorne falso , limpo os dados dos campos 
					//de lote e data de validade , pois assim usuario pode manualmente 
					//verificar o que aconteceu, informando o lote ou F4 para seleção.  
			
					if !lRet
						_aACols[n][nPosLote]  := ''
						_aACols[n][nPosDtLot] := ''
					endif

				endif*/
			
			endIf

		endIf
		
		aCols := _aACols
			
		RestArea(aArea)	
		RestArea(aSb2)
	EndIf
Return lRet

/*/{SelectLote.doc} ValidDtaLote

	Altera objeto do getDados padrao da rotina mata410(pedido de venda)
	Define a cor da linha do grid apartir de regra.
    Funcao chamada no ponto de entrada MA410LIOK.prw
	
	@type  User Function
	@author Samuel Schneider
	@since 01/07/2019
	@version 1.0
	
	/*/
User Function ___ValidDtaLote(nCorRet)
		
	oGetDad:oBrowse:lUseDefaultColors := .F.
	oGetDad:oBrowse:SetBlkBackColor({|| TrocaCor(aCols,n,nCorRet) })
	oGetDad:Refresh()
	

return


/*/{SelectLote.doc} ValidDtaLote
	Troca a cor da linha do acols do pedido de venda , quando data de validade do lote for
	menor menor ou igual a 10 dias, apartir da data do dia + 3 dias.

	@type  Static Function
	@author Samuel Schneider
	@since 01/07/2019
	@version 1.0
	@return nRet, Nuemric, Codigo da Cor
	
	/*/

User Function ValidDtaLote(aLinha,nLinha,nCorRet)

	Local nPosDtLot  as Numeric
	Local nPosLote   as Numeric
	Local dDataRegra as date
	Local nCor1      as Numeric 
	Local nCor3      as Numeric
	Local nRet       as Numeric
	Local _C_VERME 	 as Numeric
	Local _C_LARAN 	 as Numeric
	Local _C_AMARA 	 as Numeric
	Local _C_VERDE 	 as Numeric 
	
	nPosDtLot  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_DTVALID"}) 
	nPosLote   := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_LOTECTL"}) 
	nPosDtEnt  := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_ENTREG"}) 
	dDataRegra := acols[n][nPosDtEnt]//dDataBase + 3
	_C_VERME   := RGB(172,11,11)
	_C_AMARA   := RGB(255,255,0)
	_C_VERDE   := RGB(15,146,15) 
	nRet       := nCorRet //RGB(255,255,255)
	
	If !aLinha[nLinha,len(aLinha[nLinha])] //se nao for delete
		if !Empty(acols[n][nPosLote]) .and. !empty(acols[n][nPosDtLot])
			//Se o lote vencer em até 10 dias sinaliza trocando a cor da linha
			if  acols[n][nPosDtLot] <= dDataRegra+30
				nRet := _C_VERME
			elseif  acols[n][nPosDtLot] > (dDataRegra+30) .and. acols[n][nPosDtLot] <= (dDataRegra+60)
				nRet := _C_AMARA
			elseif  acols[n][nPosDtLot] > (dDataRegra+60) .and. acols[n][nPosDtLot] <= (dDataRegra+180)
				nRet := _C_VERDE
			endIf

		endIf
	else
		nRet := CLR_LIGHTGRAY
	endIf
	

Return nRet

Static Function AtuCols()
	
    IF !FwIsInCallStack('CN120GRVPED')
	 	GETDREFRESH()
     	SetFocus(oGetDad:oBrowse:hWnd) // Atualizacao por linha
	 	oGetDad:Refresh()
    endIf
	 
Return 

