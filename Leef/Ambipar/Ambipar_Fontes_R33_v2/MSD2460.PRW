#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MSD2460   º Autor ³Tiago Filho         º Data ³  18/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto Entrada apos a Gravacao do Item da NFS para tratamentoº±±
±±º          ³ das entidades contabeis                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Grupo Ambipar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/          
//Atualização 2020.09.17. Eurai Rapelli - 61152 - Logistics - centros de custos CT-e (No 20200605476567) 
//Atualização 2021.02.10. Eurai Rapelli - #62782 - Debugar PE TM200FIM - Ambipar
User Function MSD2460()
Local _nArea    := GetArea()
Local _cCusto   := ''
Local _cItCta   := ''                                                        
Local _cClVl    := ''
Local _cCliente := SD2->D2_CLIENTE
Local _cLoja    := SD2->D2_LOJA
Local _cCodPro  := SD2->D2_COD
Local _cCliGen  := ''
Local oAMGENC01 := AMGENC01():New()
Local cArquivo	:= 'MSD2460'
Local lTemSA7	:= .F.

Local aAreaSC6 	:= SC6->( GetArea() )



SC6->( dbSetOrder(01) )
SC6->( dbSeek( xFilial('SC6') + SD2->D2_PEDIDO + SD2->D2_ITEMPV ) )

oAMGENC01:ConoutLog( cArquivo, 'D2_DOC: ' + SF2->F2_DOC )	
oAMGENC01:ConoutLog( cArquivo, _cCliente )	
oAMGENC01:ConoutLog( cArquivo, _cLoja )	
oAMGENC01:ConoutLog( cArquivo, _cCodPro )	
oAMGENC01:ConoutLog( cArquivo, SF2->F2_ESPECIE )	





If Upper(AllTrim(SF2->F2_ESPECIE)) == 'CTE' 
	oAMGENC01:ConoutLog( cArquivo, "AllTrim(SF2->F2_ESPECIE) == 'CTE'" )
	/*If SA7->(FieldPos('A7_XCC')) > 0
		oAMGENC01:ConoutLog( cArquivo, "SA7->(FieldPos('A7_XCC'))" )
		SA7->(dbSetOrder(1))
		If SA7->(dbSeek(xFilial('SA7')+_cCliente+_cLoja+_cCodPro))
			oAMGENC01:ConoutLog( cArquivo, "SA7->(dbSeek(xFilial('SA7')+_cCliente+_cLoja+_cCodPro)) >> " + xFilial('SA7')+_cCliente+_cLoja+_cCodPro )
			lTemSA7 := .T.
		Else
			oAMGENC01:ConoutLog( cArquivo, "_cCliGen  := AllTrim(SuperGetMv('MV_CLIGEN',,''))" )
			_cCliGen  := AllTrim(SuperGetMv('MV_CLIGEN',,''))
			_cCliente := Substr(_cCliGen,1,Len(SD2->D2_CLIENTE))
			_cLoja    := Substr(_cCliGen,Len(SD2->D2_CLIENTE)+1,Len(SD2->D2_LOJA))
			If !Empty(_cCliGen)
				lTemSA7 := SA7->(dbSeek(xFilial('SA7')+_cCliente+_cLoja+_cCodPro))
				oAMGENC01:ConoutLog( cArquivo, "SA7->(dbSeek(xFilial('SA7')+_cCliente+_cLoja+_cCodPro)) >> " + cValtoChar(lTemSA7) )
			EndIf
		EndIf
		If lTemSA7
			oAMGENC01:ConoutLog( cArquivo, SA7->A7_XCC )	
			oAMGENC01:ConoutLog( cArquivo, SA7->A7_XITCTA )	
			oAMGENC01:ConoutLog( cArquivo, SA7->A7_XCLVL )	
			_cCusto := SA7->A7_XCC
			_cItCta := SA7->A7_XITCTA
			_cClVl  := SA7->A7_XCLVL
		EndIf
	EndIf	*/

	//Nova alteração para serviço x C Custo 
	//#72055	
	//cCodSer	   := Posicione('DTC',3,xFilial('DTC')+cFilAnt+SF2->F2_DOC+SF2->F2_SERIE,'DTC_SERVIC')	
	cCodSer	   := ADOCTO[1][1]

	If !Empty(cCodSer)
		DbSelectAre("ZZD")
		ZZD->(DbSetOrder(1))
		If ZZD->(dbSeek(xFilial('ZZD')+cCodSer))
			_cCusto  := AllTrim(ZZD->ZZD_CC)
			_cItCta  := AllTrim(ZZD->ZZD_ITCTA)
			_cClVl   := AllTrim(ZZD->ZZD_CLVL)

			lTemZZD := .T.
		EndIf	
	EndIf  

Else
	oAMGENC01:ConoutLog( cArquivo, "_cCusto := SC6->C6_XCC" )
	_cCusto := SC6->C6_XCC
	_cItCta := SC6->C6_XITCTA
	_cClVl  := SC6->C6_XCLVL
EndIf

If !Empty(_cCusto)
	Reclock("SD2",.F.)
		SD2->D2_CCUSTO := _cCusto
		SD2->D2_ITEMCC := _cItCta
		SD2->D2_CLVL   := _cClVl
	SD2->( MsUnLock() )

Else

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

EndIf


	




RestArea(_nArea)
RestArea(aAreaSC6)
Return( Nil )


