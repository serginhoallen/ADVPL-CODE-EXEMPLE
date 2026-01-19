#INCLUDE "PROTHEUS.CH"

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : MT120LOK - Ponto de Entrada para validar acols (MATA120)
<Data>		 : 04/10/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function  MT120LOK()

	Local nPosPrd     := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_PRODUTO'})
	Local nPosItem    := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_ITEM'})
	Local nPosCc      := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_CC'})
	Local nPosCcRat   := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_XCCRATE'})
	Local nPosCAp     := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_CONAPRO'})
	Local nPosClas    := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_XCODCLA"})
	Local nPosIC      := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_ITEMCTA"})
	Local nPosQtd     := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_QUANT"})
	Local nPosicta    := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_ITEMCTA"})
	Local nPosPrc     := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_PRECO"})
	Local lValido     := .T.
	Local aValid      := {}



	///////////////   Alterado

	public xLConta:=1
	public xLChave1:=1
	public _lAltQtd := .F.
	public _lAltPgt := .F.
	public _lAltPrc := .F.

	///////////////   Atribui alÁada
	///if val(aCols[n][nPosItem])=1 .and. (Inclui .or. Altera)


	//if 	SC7->C7_EMISSAO<=CTOD('14/03/2024')



	//if (Inclui .or. Altera)

		 /*
	                if !empty(aCols[n][nPosClas])
	                   DBSelectArea('ZA1')
		               dbsetorder(1)
		               wChave:=xfilial('ZA1')+aCols[n][nPosClas]
		               if dbseek(wchave,.f.) 
						  aCols[n][nPosCAp]:=ZA1->ZA1_GRUPO
                       endif
					   DBSelectArea('SC7')
                    Endif 
         */
	//Endif




	///////////////////////////////////////

	//dbSelectArea('SC7')
	//dbSetOrder(4)
	//If MsSeek(xFilial('SC7')+aCols[n][nPosPrd]+cA120Num+aCols[n][nPosItem])
	//ajuste no fonte



	If EMPTY(aCols[n][nPosCcRat]) .and. IIF(INCLUI,LEN(ACPISCH) > 0,LEN(ABACKCOLSSCH) > 0)

		IF  IIF(INCLUI,LEN(ACPISCH[1][2]) > 0,LEN(ABACKCOLSSCH[1][2]) > 0)

			//	lValido := .F.

			//	Help(" ", 1,"MT120LOK",, "Pedido de Compra possui rateio, Campo CC Rateio ObrigatÛrio!", 3, 1)

		ElseIf EMPTY(aCols[n][nPosCc])

			lValido := .F.

			Help(" ", 1,"MT120LOK",, "Pedido de Compra n„o possui rateio, Campo Centro Custo ObrigatÛrio!", 3, 1)

		EndIf

	ElseIf EMPTY(aCols[n][nPosCc]) .and.  IIF(INCLUI,LEN(ACPISCH) == 0,LEN(ABACKCOLSSCH) == 0)

		lValido := .F.

		Help(" ", 1,"MT120LOK",, "Pedido de Compra n„o possui rateio, Campo Centro Custo ObrigatÛrio!", 3, 1)

	ElseIf EMPTY(aCols[n][nPosIC]) .and.  IIF(INCLUI,LEN(ACPISCH) == 0,LEN(ABACKCOLSSCH) == 0)

		lValido := .F.

		Help(" ", 1,"MT120LOK",, "Pedido de Compra n„o possui rateio, Campo Item Cont·bil ObrigatÛrio!", 3, 1)


	EndIf



	If Empty(cXVenc1)

		Help(" ", 1,"MT120LOK",, "Aba Duplicatas Vencimento 1 em branco, favor preencher!", 3, 1)
		lValido := .F.
	EndIf

	If ALTERA

		dbSelectArea('SC7')
		dbSetOrder(4)
		If MsSeek(xFilial('SC7')+aCols[n][nPosPrd]+cA120Num+aCols[n][nPosItem])

			If SC7->C7_CONAPRO <> "B"

				If aCols[n][nPosQtd] <> SC7->C7_QUANT .or. cCondicao <> SC7->C7_COND .or. aCols[n][nPosPrc] <> SC7->C7_PRECO

					_lAltQtd := .T.
					_lAltPgt := .T.
					_lAltPrc := .T.

				EndIf

			Else

				_lAltQtd := .T.
				_lAltPgt := .T.
				_lAltPrc := .T.

			EndIf

		EndIf

	Endif

//EndIf

Return(lValido)

