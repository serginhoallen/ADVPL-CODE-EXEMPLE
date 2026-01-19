#INCLUDE "TOTVS.CH"



/*/{Protheus.doc} TM200FIM
Finalização do documento de saida

@type		function
@author		Eurai Rapelli
@since 		2020.09.24

@obs		Atualização 2020.09.24. Eurai Rapelli - #61152 - Logistics - centros de custos CT-e (No 20200605476567)
/*/
User Function TM200FIM()
	Local aArea   := GetArea()
	Local aAreaSF2:= SF2->(GetArea())

	Local cFilDoc := ParamIXB[1]
	Local cDocto  := ParamIXB[2]
	Local cSerie  := ParamIXB[3]
	Local nQtdHor := SuperGetMv('ES_HRVERAO',,0)
	Local nHorCal := 0
	Local dDatEmi := DT6->DT6_DATEMI
	Local cHorEmi := DT6->DT6_HOREMI
	Local dDatNew := Ctod('')
	Local cHorNew := ''

	Private cDT6FILDOC     := ParamIXB[01]
	Private cDT6DOC        := ParamIXB[02]
	Private cDT6SERIE      := ParamIXB[03]


	UpdInfo()


	//-- Preenche Taxa da Moeda para o CRT conforme negociação do Cliente
	If DTC->(FieldPos("DTC_TXMOED")) > 0 .And. DT6->(FieldPos("DT6_TXMOED")) > 0
		DTC->(DbSetOrder(3)) //-- DTC_FILIAL+DTC_DOC+DTC_SERIE+DTC_FILDOC+DTC_NUMNFC+DTC_SERNFC
		If DTC->(MsSeek(xFilial("DTC") + cFilDoc + cDocto + cSerie )) .And. !Empty(DTC->DTC_TXMOED)
			RecLock('DT6',.F.)
			DT6->DT6_TXMOED := DTC->DTC_TXMOED
			MsUnLock()
		EndIf
	EndIf


	RestArea(aAreaSF2)
	RestArea(aArea)
Return( Nil )


/*/{Protheus.doc} UpdInfo
Atualza informação

@type		function
@author		Eurai Rapelli
@since 		2020.09.24

@obs		Atualização 2020.09.24. Eurai Rapelli - #61152 - Logistics - centros de custos CT-e (No 20200605476567) 
@obs        Atualização 2021.02.23. Anderson Fernandes - Correção fechamento de area antes do chkfile
/*/
Static Function UpdInfo()
	Local cD2CLIENTE    := ''
	Local cD2LOJA       := ''
	Local cD2COD        := ''
	Local oAMGENC01     := AMGENC01():New()
	Local cArquivo      := 'TM200FIM'

	Local cMVCLIGEN     := ''

	Local lTemSA7       := .F.
	Local lTemZZD		:= .F.
	
	//DbCloseArea("SD2_ER") //LUcas - 23/02/2021 fechar o alias para abrir no chkfile
    If SELECT("SD2_ER") > 0
	    SD2_ER->(DbCloseArea())
    EndIf 
 

	ChkFile('SD2',.F.,'SD2_ER')


	If !SF2->( MsSeek( xFilial("SF2") + cDT6DOC + cDT6SERIE ) )
		oAMGENC01:ConoutLog( cArquivo, 'Nota não encontrada: ' + xFilial("SF2") + cDT6DOC + cDT6SERIE )
	Endif

	oAMGENC01:ConoutLog( cArquivo, cDT6DOC )
	oAMGENC01:ConoutLog( cArquivo, cDT6SERIE )
	oAMGENC01:ConoutLog( cArquivo, SF2->F2_ESPECIE )



	If Upper(AllTrim(SF2->F2_ESPECIE)) == 'CTE'


		SD2->( dbSetOrder(3) )
		SD2_ER->( dbSetOrder(3) )
		If SD2->( dbSeek( SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE ) )



			Do While SD2->( !EOF() ) ;
					.AND. SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE == SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE

				cD2CLIENTE := SD2->D2_CLIENTE
				cD2LOJA    := SD2->D2_LOJA
				cD2COD     := Posicione('DTC',3,xFilial('DTC')+cFilAnt+SF2->F2_DOC+SF2->F2_SERIE,'DTC_CODPRO')
				cCodSer	   := Posicione('DTC',3,xFilial('DTC')+cFilAnt+SF2->F2_DOC+SF2->F2_SERIE,'DTC_SERVIC')	

				//lTemSA7       := .F.

				IF SF2->F2_TIPO == "C"
					oAMGENC01:ConoutLog( cArquivo, 'Complemento' )
					If SD2_ER->( dbSeek( SF2->F2_FILIAL + SD2->D2_NFORI + SD2->D2_SERIORI + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_COD + SD2->D2_ITEMORI ) )
						cD2CLIENTE := SD2_ER->D2_CLIENTE
						cD2LOJA    := SD2_ER->D2_LOJA
						cD2COD     := Posicione('DTC',3,xFilial('DTC') + cFilAnt + SD2->D2_NFORI + SD2->D2_SERIORI,'DTC_CODPRO')
						cCodSer    := Posicione('DTC',3,xFilial('DTC') + cFilAnt + SD2->D2_NFORI + SD2->D2_SERIORI,'DTC_SERVIC')

					Else
						oAMGENC01:ConoutLog( cArquivo, 'Complemento não encontrado: [SD2]' + SF2->F2_FILIAL + SD2->D2_NFORI + SD2->D2_SERIORI + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_COD + SD2->D2_ITEMORI )
					Endif

				Endif
				oAMGENC01:ConoutLog( cArquivo, "AllTrim(SF2->F2_ESPECIE) == 'CTE'" )
				oAMGENC01:ConoutLog( cArquivo, cD2CLIENTE )
				oAMGENC01:ConoutLog( cArquivo, cD2LOJA )

				/*
				If SA7->(FieldPos('A7_XCC')) > 0
					oAMGENC01:ConoutLog( cArquivo, "SA7->(FieldPos('A7_XCC'))" )
					SA7->(dbSetOrder(1))
					If SA7->(dbSeek(xFilial('SA7')+cD2CLIENTE+cD2LOJA+cD2COD))
						oAMGENC01:ConoutLog( cArquivo, "SA7->(dbSeek(xFilial('SA7')+cD2CLIENTE+cD2LOJA+cD2COD))" )
						lTemSA7 := .T.
					Else
						oAMGENC01:ConoutLog( cArquivo, "cMVCLIGEN  := AllTrim(SuperGetMv('MV_CLIGEN',,''))" )
						cMVCLIGEN  := AllTrim(SuperGetMv('MV_CLIGEN',,''))
						cD2CLIENTE := Substr(cMVCLIGEN,1,Len(SD2->D2_CLIENTE))
						cD2LOJA    := Substr(cMVCLIGEN,Len(SD2->D2_CLIENTE)+1,Len(SD2->D2_LOJA))
						If !Empty(cMVCLIGEN)
							lTemSA7 := SA7->(dbSeek(xFilial('SA7')+cD2CLIENTE+cD2LOJA+cD2COD))
							oAMGENC01:ConoutLog( cArquivo, "SA7->(dbSeek(xFilial('SA7')+cD2CLIENTE+cD2LOJA+cD2COD)) >> " + cValtoChar(lTemSA7) )
						EndIf
					EndIf
					If lTemSA7
						oAMGENC01:ConoutLog( cArquivo, SA7->A7_XCC )
						oAMGENC01:ConoutLog( cArquivo, SA7->A7_XITCTA )
						oAMGENC01:ConoutLog( cArquivo, SA7->A7_XCLVL )

						If Empty(SA7->A7_XCC)
							lTemSA7 := .F.
						Else
							DbSelectArea("SD2")
							Reclock("SD2",.F.)
							SD2->D2_CCUSTO  := SA7->A7_XCC
							SD2->D2_ITEMCC  := SA7->A7_XITCTA
							SD2->D2_CLVL    := SA7->A7_XCLVL
							MsUnLock()
						EndIf

					EndIf
				EndIf
				*/
				
				//Nova alteração para serviço x C Custo 
				//#72055
				If !Empty(cCodSer)
					DbSelectAre("ZZD")
					ZZD->(DbSetOrder(1))
					If ZZD->(dbSeek(xFilial('ZZD')+cCodSer))
						Reclock("SD2",.F.)
							SD2->D2_CCUSTO  := AllTrim(ZZD->ZZD_CC)
							SD2->D2_ITEMCC  := AllTrim(ZZD->ZZD_ITCTA)
							SD2->D2_CLVL    := AllTrim(ZZD->ZZD_CLVL)
						SD2->( MsUnLock() )
						lTemZZD := .T.
					EndIf	
				EndIf 

				//If !lTemSA7
				If !lTemZZD
					If ZZ1->( dbSeek( xFilial('ZZ1') + 'R' ) )

						Reclock("SD2",.F.)
						SD2->D2_CCUSTO  := ZZ1->ZZ1_CCUSTO
						SD2->D2_ITEMCC  := ZZ1->ZZ1_ITEM
						SD2->D2_CLVL    := ZZ1->ZZ1_CLASSE
						SD2->( MsUnLock() )

						oAMGENC01:ConoutLog( cArquivo, "Alterado pelo ZZ1 >> " + xFilial('ZZ1') + 'R' )
					Else
						oAMGENC01:ConoutLog( cArquivo, "Não encontrado ZZ1 >> " + xFilial('ZZ1') + 'R' )
					Endif
				Endif

				SD2->( dbSkip() )
			EndDo

		Endif




	Else
		oAMGENC01:ConoutLog( cArquivo, "cC6XCC := SC6->C6_XCC" )

	EndIf






Return( Nil )

