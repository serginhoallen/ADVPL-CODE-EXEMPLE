#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "FWMVCDEF.ch"

/*/{Protheus.doc} MT410LIOK
Faz o ajuste de campos WMS
Faz ajuste do campo de Pedido e Item do cliente - vai pro XML 

3 - Inclusão
4 - Alteração
5 - Exclusão
6 - Cópia
7 - Devolução de Compras

@type function
@author Rafael Scheibler
@since 03/12/2020
@version P12.1.25

@return lRet
/*/

User Function M410STTS()

	Local _nOper := PARAMIXB[1]
	Local nPosServ := Ascan(aHeader,{|x| AllTrim(x[2]) == "C6_SERVIC" })
	Local i

	Local cAliAtu     := Alias()
	Local cLog        := ""
	Local aArea       := GetArea()
	Local aAreaF3K    := F3K->( GetArea() )
	Local aParam      := GetParametros()
	Local aErro       := {}
	Local cFilS3K     := xFilial("F3K")
	Local nLin        := 0
	Local nLinGrid    := 0
	Local nTmK3CodAju := TamSX3("F3K_CODAJU")[1]
	Local nTmK3CST    := TamSX3("F3K_CST")[1]
	Local nTmK3CFOP   := TamSX3("F3K_CFOP")[1]
	Local oModel
	Local oGrid
	
	If _nOper == 3 .or. _nOper == 4 .or. _nOper == 6

		For i:=1 to len(aCols)

			if !EMPTY(aCols[i,nPosServ]) .AND. SC5->C5_GERAWMS <> '1'
				Reclock("SC5",.f.)
				SC5->C5_GERAWMS := '1'
				MsUnlock()
			endif
            
			DbSelectArea("SC6")
			DbSetOrder(1)
			If DbSeek(xFilial("SC6") + SC5->C5_NUM)

				While !SC6->(EOF()) .and. SC6->C6_NUM == M->C5_NUM

					If Right( AllTrim( SC6->C6_CLASFIS ), 2 ) <> "00" .And. Right( AllTrim( SC6->C6_CF ), 2 ) <> "00"

						For nLin := 1 To Len( aParam )

							If aParam[nLin,1] == AllTrim( SC6->C6_CF ) .And. aParam[nLin,3] == Right( AllTrim( SC6->C6_CLASFIS ), 2 )

								DbSelectArea("F3K")   // Prod. X Cod. V. Decl.
								DbSetOrder(1) // F3K_FILIAL + F3K_PROD + F3K_CFOP + F3K_CODAJU + F3K_CST
								If .NOT. DbSeek( cFilS3K + Alltrim(SC6->C6_PRODUTO) + PadR(aParam[nLin,1],nTmK3CFOP) + PadR(aParam[nLin,2], nTmK3CodAju) + PadR(aParam[nLin,3], nTmK3CST) )
									nModulo := 9
									SETFUNNAME("FISA140")
									oModel := FwLoadModel("FISA140")
									oGrid  := oModel:GetModel("F3KDETAIL")
									oModel:SetOperation(MODEL_OPERATION_INSERT)
									oModel:Activate()
									oModel:SetValue( "MODEL_F3K", "F3K_FILIAL", cFilS3K )
									oModel:SetValue( "MODEL_F3K", "F3K_PROD"  , SC6->C6_PRODUTO )

									nLinGrid := oGrid:ADDLine()
									oGrid:SetLine( nLinGrid )
									oGrid:SetValue( "F3K_CFOP"  , aParam[nLin,1] )
									oGrid:SetValue( "F3K_CODAJU", aParam[nLin,2] )
									oGrid:SetValue( "F3K_CST"   , aParam[nLin,3] )
									oGrid:SetValue( "F3K_CODREF", aParam[nLin,4] )

									If oModel:VldData()
										oModel:CommitData()

										cLog := "Incluído corretamente no cadastro de 'Prod. X Cod. V. Decl.' os dados do Produto: " + SC6->C6_PRODUTO +;
											" CFOP: " + aParam[nLin,1] +;
											" CodAju: " + aParam[nLin,2] +;
											" CST: " +aParam[nLin,3] +;
											" CodRef: " + aParam[nLin,4]

									Else

										aErro   := oModel:GetErrorMessage()

										cLog := "Erro na inclusão no cadastro de 'Prod. X Cod. V. Decl.'" + CRLF
										cLog += "Id do formulário de origem:" + ' [ ' + AllToChar( aErro[1]  ) + ' ]' + CRLF
										cLog += "Id do campo de origem:"      + ' [ ' + AllToChar( aErro[2]  ) + ' ]' + CRLF
										cLog += "Id do formulário de erro:"   + ' [ ' + AllToChar( aErro[3]  ) + ' ]' + CRLF
										cLog += "Id do campo de erro:"        + ' [ ' + AllToChar( aErro[4]  ) + ' ]' + CRLF
										cLog += "Id do erro:"                 + ' [ ' + AllToChar( aErro[5]  ) + ' ]' + CRLF
										cLog += "Mensagem do erro:"           + ' [ ' + AllToChar( aErro[6]  ) + ' ]' + CRLF
										cLog += "Mensagem da solução:"        + ' [ ' + AllToChar( aErro[7]  ) + ' ]' + CRLF
										cLog += "Valor atribuido:"            + ' [ ' + AllToChar( aErro[8]  ) + ' ]' + CRLF
										cLog += "Valor anterior:"             + ' [ ' + AllToChar( aErro[9]  ) + ' ]' + CRLF

									EndIf
									nModulo := 5
									SETFUNNAME("MATA410")

									//U_xConout( cLog )

									oModel:DeActivate()
									oModel:Destroy()
									FreeObj( oModel )
									oModel := NIL

									Exit // Sai do Loop dando erro ou não.

								EndIf
							EndIf
						Next
					EndIf
					DbSelectArea("SC6")
					DbSkip()
				End

			ENDIF
			If .NOT. Empty( cAliAtu )
				DbSelectArea( cAliAtu )
			EndIf
			RestArea( aAreaF3K )
			RestArea( aArea )
		Next i

	EndIf

Return

/*/{Protheus.doc} GetParametros
Carrega um array com os parâmetros a serem validados e gravados na F3K
@type function
@version 12.1.27
@author Jorge Alberto
@since 10/27/2021
@return array, Dados a serem validados e gravados
/*/
Static Function GetParametros()

	Local aDados := {}

	//              CFOP    CodAdJu     CST   CODREF
	AADD( aDados, {'5401', 'RS052427', '10', '0000180'} )
	AADD( aDados, {'5914', 'RS051005', '40', '0000185'} )
	AADD( aDados, {'5915', 'RS051505', '40', '0000183'} )
	AADD( aDados, {'5920', 'RS051011', '40', '0000185'} )
	AADD( aDados, {'5921', 'RS051012', '40', '0000185'} )
	AADD( aDados, {'6920', 'RS051011', '40', '0000185'} )
	AADD( aDados, {'6921', 'RS051012', '40', '0000185'} )
	AADD( aDados, {'5912', 'RS052999', '50', '0000182'} )
	AADD( aDados, {'6901', 'RS052002', '51', '0000170'} )
	AADD( aDados, {'5101', 'RS052139', '51', '0000182'} )
	AADD( aDados, {'5224', 'RS052002', '51', '0000182'} )
	AADD( aDados, {'5949', 'RS052019', '51', '0000170'} )
	AADD( aDados, {'5901', 'RS052002', '51', '0000182'} )
	AADD( aDados, {'5901', 'RS051012', '51', '0000182'} )
	AADD( aDados, {'5902', 'RS052002', '51', '0000182'} )
	AADD( aDados, {'5410', 'RS052003', '60', '0000184'} )
	AADD( aDados, {'6949', 'RS052999', '90', '0000182'} )
	AADD( aDados, {'6925', 'RS052999', '90', '0000182'} )
	AADD( aDados, {'5949', 'RS052999', '90', '0000182'} )
	AADD( aDados, {'5909', 'RS051514', '90', '0000182'} )
	AADD( aDados, {'5909', 'RS051514', '90', '0000182'} )
	AADD( aDados, {'6924', 'RS052300', '90', '0000182'} )
	AADD( aDados, {'6924', 'RS052999', '90', '0000182'} )
	AADD( aDados, {'6501', 'RS051504', '41', '0000188'} )
	AADD( aDados, {'7127', 'RS051504', '41', '0000188'} )
	AADD( aDados, {'6552', 'RS051506', '41', '0000182'} )
	AADD( aDados, {'7101', 'RS051504', '41', '0000188'} )
	AADD( aDados, {'6557', 'RS051506', '41', '0000185'} )
	AADD( aDados, {'5915', 'RS051505', '41', '0000183'} )
	AADD( aDados, {'7949', 'RS051504', '41', '0000182'} )

Return( aDados )
