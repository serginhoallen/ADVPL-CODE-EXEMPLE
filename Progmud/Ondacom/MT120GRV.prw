#include 'protheus.ch'
#include 'parmtype.ch'
#include 'totvs.ch'



/*/{Protheus.doc} MT120GRV
Ponto de entrada gravar log de alteracao.
@author Thabata Castilho
@since 02/08/2023
@version 1.0
/*/

User Function MT120GRV()

	Local aArea		:= GetArea()
	Local cAliasc7  := GetNextAlias()
	Local nPos      := 0
	Local x         := 0
	Local lRet      := .T.
	Local nPos      := 0  

	Local nPosqtd    := Ascan(aHeader,{|x| "C7_QUANT"  $ x[2]})
	Local nPosprc    := Ascan(aHeader,{|x| "C7_PRECO"  $ x[2]})
	Local nPosprd    := Ascan(aHeader,{|x| "C7_PRODUTO"  $ x[2]})
	Local nPosIPI    := Ascan(aHeader,{|x| "C7_IPI"  $ x[2]})
	Local nPosCCLA   := Ascan(aHeader,{|x| "C7_XCODCLA"  $ x[2]})
	Local nPosCC     := Ascan(aHeader,{|x| "C7_CC"  $ x[2]})
	Local nPosCONTA  := Ascan(aHeader,{|x| "C7_CONTA"  $ x[2]})
	Local nPosVLDESC := Ascan(aHeader,{|x| "C7_VLDESC"  $ x[2]})
	Local nPosVLIPI  := Ascan(aHeader,{|x| "C7_VALIPI"  $ x[2]})
	Local nPosVLICM  := Ascan(aHeader,{|x| "C7_VALICM"  $ x[2]})
	Local nPosVLIMP5 := Ascan(aHeader,{|x| "C7_VALIMP5"  $ x[2]})
	Local nPosVLIMP6 := Ascan(aHeader,{|x| "C7_VALIMP6"  $ x[2]})
	Local nPosVLISS  := Ascan(aHeader,{|x| "C7_VALISS"  $ x[2]})
	Local nPosVLPIS  := Ascan(aHeader,{|x| "C7_VALPIS"  $ x[2]})
	Local nPosVLCOF  := Ascan(aHeader,{|x| "C7_VALCOF"  $ x[2]})
	Local nPosItem   := Ascan(aHeader,{|x| "C7_ITEM"  $ x[2]})
	Local nCont      := 0

	Private	cCampo   := ' '
	Private	cMotivo  := ' '
	Private	cAntvlr  := ' '
	Private	cNewvlr  := ' '
	Private	cNumsc   := ' '
	Private cItemsc  := ' '
	Private	cDocped  := ' '
	Private cItped   := ' '

	IF INCLUI .OR. ALTERA
		
		RestArea(aArea)
		
		//Verifica se houve alteracao dos campos no pedido de compras
		IF Select( cAliasc7 ) > 0
			dbSelectArea( cAliasc7 )
			dbCloseArea()
		EndIf

		BEGINSQL ALIAS cAliasc7
			
			SELECT *
			FROM %Table:SC7% SC7
			WHERE  SC7.C7_FILIAL  = %xFilial:SC7% AND
			SC7.C7_NUM     = (%exp:cA120Num%) AND
			SC7.%notDel%
			ORDER BY C7_FILIAL , C7_NUM, C7_ITEM
			
		ENDSQL
		
		DbSelectArea(cAliasc7)
		DBGOTOP()
		DO WHILE (cAliasc7)->(!Eof())
			
			++nCont
			nPos     := Ascan(acols,{|x| (cAliasc7)->C7_ITEM $ x[2] })
			cNumsc   :=  (cAliasc7)->C7_NUMSC
			cItemsc  :=  (cAliasc7)->C7_ITEMSC
			cDocped  :=  (cAliasc7)->C7_NUM
			cItped   :=  (cAliasc7)->C7_ITEM

			If (cAliasc7)->C7_ITEM = acols[nPos][nPosItem]
				/* ALTERAR CONDI??O DE PAGAMENTO N?O GERA NOVA FILA DE APROVA??O
				IF (cAliasc7)->C7_COND <> cCondicao
					cCampo  := 'C7_COND'
					cMotivo := 'ALTERACAO DA CONDICAO PAGTO'
					cAntvlr := (cAliasc7)->C7_COND
					cNewvlr := cCondicao
					lRet := .T.
					MT12LOG()			
				ENDIF*/

				IF (cAliasc7)->C7_QUANT <>  acols[nPos][nPosqtd]
					cCampo  := 'C7_QUANT'
					cMotivo := 'ALTERACAO DA QUANTIDADE SOLICITADA'
					cAntvlr := TRANSFORM((cAliasc7)->C7_QUANT,"@E 999,999,999.99")
					cNewvlr := TRANSFORM(acols[nPOS][nPosqtd],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_PRECO <>  acols[nPos][nPosprc]
					cCampo  := 'C7_PRECO'
					cMotivo:= 'ALTERACAO DE PRECO UNITARIO'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_PRECO,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosprc],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_PRODUTO <>  acols[nPos][nPosprd]
					cCampo  := 'C7_PRODUTO'
					cMotivo:= 'ALTERACAO DO PRODUTO'
					cAntvlr :=  (cAliasc7)->C7_PRODUTO
					cNewvlr :=  acols[nPOS][nPosprd]
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_XCODCLA <>  acols[nPos][nPosCCLA]
					cCampo  := 'C7_XCODCLA'
					cMotivo:= 'ALTERACAO DA CLASSE'
					cAntvlr :=  (cAliasc7)->C7_XCODCLA
					cNewvlr :=  acols[nPOS][nPosCCLA]
					lRet := .T.
					MT12LOG()
				ENDIF
				
				IF (cAliasc7)->C7_CC <>  acols[nPos][nPosCC]
					cCampo  := 'C7_CC'
					cMotivo:= 'ALTERACAO DO CENTRO DE CUSTO'
					cAntvlr :=  (cAliasc7)->C7_CC
					cNewvlr :=  acols[nPOS][nPosCC]
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_CONTA <>  acols[nPos][nPosCONTA]
					cCampo  := 'C7_CONTA'
					cMotivo:= 'ALTERACAO DA CONTA CONTABIL'
					cAntvlr :=  (cAliasc7)->C7_CONTA
					cNewvlr :=  acols[nPOS][nPosCONTA]
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_IPI <>  acols[nPos][nPosIPI]
					cCampo  := 'C7_IPI'
					cMotivo:= 'ALTERACAO DE IPI'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_IPI,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosIPI],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VLDESC <>  acols[nPos][nPosVLDESC]
					cCampo  := 'C7_VLDESC'
					cMotivo:= 'ALTERACAO DE DESCONTO'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VLDESC,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLDESC],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALIPI <>  acols[nPos][nPosVLIPI]
					cCampo  := 'C7_VALIPI'
					cMotivo:= 'ALTERACAO DE IPI'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALIPI,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLIPI],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALICM <>  acols[nPos][nPosVLICM]
					cCampo  := 'C7_VALICM'
					cMotivo:= 'ALTERACAO DE ICMS'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALICM,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLICM],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALIMP5 <>  acols[nPos][nPosVLIMP5]
					cCampo  := 'C7_VALIMP5'
					cMotivo:= 'ALTERACAO DE IMPOSTO'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALIMP5,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLIMP5],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALIMP6 <>  acols[nPos][nPosVLIMP6]
					cCampo  := 'C7_VALIMP6'
					cMotivo:= 'ALTERACAO DE IMPOSTO'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALIMP6,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLIMP6],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALISS <>  acols[nPos][nPosVLISS]
					cCampo  := 'C7_VALISS'
					cMotivo:= 'ALTERACAO DE ISS'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALISS,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLISS],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALPIS <>  acols[nPos][nPosVLPIS]
					cCampo  := 'C7_VALPIS'
					cMotivo:= 'ALTERACAO DE PIS'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALPIS,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLPIS],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF

				IF (cAliasc7)->C7_VALCOF <>  acols[nPos][nPosVLCOF]
					cCampo  := 'C7_VALCOF'
					cMotivo:= 'ALTERACAO DE COFINS'
					cAntvlr :=  TRANSFORM((cAliasc7)->C7_VALCOF,"@E 999,999,999,999.99")
					cNewvlr :=  TRANSFORM(acols[nPOS][nPosVLCOF],"@E 999,999,999.99")
					lRet := .T.
					MT12LOG()
				ENDIF
			ENDIF
			DbSelectArea(cAliasc7)
			DBSKIP()
		ENDDO

		If nCont > 0 .and. nCont < Len(aCols)
			cCampo  := 'C7_ITEM'
			cMotivo := 'INCLUSAO DE ITEM '
			cAntvlr := "N\A"
			cNewvlr := "N\A."
			lRet := .T.
			MT12LOG()
		EndIf

	EndIf

Return lRet



/*/{Protheus.doc} MT12LOG
	Function para gravar Log de Alteração (TABELA COH - padrão)
	@author Thabata Castilho
	@since 02/08/2023
	@version 1.0
/*/

STATIC FUNCTION MT12LOG()
	LOCAL nProx       := 1
	LOCAL cAliascoh   := GetNextAlias()

	IF Select( cAliascoh ) > 0
		dbSelectArea(cAliascoh)
		dbCloseArea()
	EndIf

	/* UTILIZEI O CAMPO COH_PNCHAV PARA DIFERENCIAR A ALTERACAO ATRIBUINDO UM VALOR SEQUENCIAL PARA O MESMO  */

	BEGINSQL ALIAS cAliascoh
		
		SELECT MAX(COH_PNCHAV) ULTNUM
		FROM  %Table:COH% COH
		WHERE COH.COH_FILIAL  = %xFilial:COH% AND
		COH.COH_DOCPED = (%exp:cDocped%) AND
		COH.%notDel%
			
	ENDSQL
	//COH.COH_ITPED  = (%exp:cItped%) AND

	DbSelectArea(cAliascoh)
	DBGOTOP()
	DO WHILE (cAliascoh)->(!Eof())
		
		nProx := VAL((cAliascoh)->ULTNUM)+ 1
		DbSelectArea(cAliascoh)
		DBSKIP()
		
	ENDDO

	DBSELECTAREA("COH")
	//COH_FILIAL+COH_NUMSC+COH_ITEM+COH_DOCPED+COH_ITPED+COH_PNCHAV
	DBSETORDER(1)

	RecLock("COH",.T.)
	COH->COH_FILIAL  := XFILIAL("COH")
	COH->COH_NUMSC   := cNumsc
	COH->COH_ITEM    := cItemsc
	COH->COH_DOCPED  := cDocped
	COH->COH_ITPED   := cItped
	COH->COH_PNCHAV  := STRZERO(nProx,8)
	COH->COH_UCLS    := Subs(cUsuario,7,15)

	//CAMPOS CUSTOMIZADOS
	COH->COH_XDTALT  := DDATABASE
	COH->COH_XCAMPO  := cCampo
	COH->COH_XMOTIV  := cMotivo
	COH->COH_XANTVL  := cAntvlr
	COH->COH_XNEWVL  := cNewvlr
	//COH_XDTFLA
	MsUnLOCK()


RETURN

