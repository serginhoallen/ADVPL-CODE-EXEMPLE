#include "protheus.ch"
#include "topconn.ch"

/*/{Protheus.doc} User Function VED486
    (Relat๓rio para mostrar as inconsist๊ncias dos cadastros de sequencia de abastecimento via coletor)
    @type User Function
    @author Willian Wamser
    @since 18/09/2023
    @version 1.0.0
/*/
User Function VED486(aDados)
	**********************
	Local oReport
	//Local cPerg:= 'VED486'

	Private aErros:={}

	aErros:=aDados

	oReport:= ReportDef()
	oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria estrutura do relat๓rio                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()
	Local oReport
	Local oSection2

	oReport := TReport():New('VED486',"S๊quencia de abastecimento - Inconsist๊ncias",'VED486',{|oReport| PrintReport(oReport)},"Inconsistencias Cadastro WMS")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)
	oSection2 := TRSection():New(oReport,"S๊quencia de abastecimento - Inconsist๊ncias")
	oSection2:SetHeaderBreak()
	oSection2:SetReadOnly()

	TRCell():New(oSection2,"PRODUTO"		,"SB1"  ,"Produto"	   		    ,    ,25,.F.,{|| cProduto   })
	TRCell():New(oSection2,"LOCALIZACAO"	,""     ,"Localiza็ใo"      	,"@!",20,.F.,{|| cMensagem1 })
	//TRCell():New(oSection2,"USUARIO"		,""     ,"Usuแrio"	         	,"@!",20,.F.,{|| cMensagem2 })
	TRCell():New(oSection2,"MENSAGEM"		,""     ,"Mensagem"	         	    ,"@!",200,.F.,{|| cMensagem2 })

	oSection2:SetTotalInLine(.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED183    บAutor  ณFabricio Cargnin    บ Data ณ  03/30/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera relat๓rio                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)
	Local oSection2 := oReport:Section(1)
	Local i

	Private cProduto, cMensagem1, cMensagem2 , cMensagem3

	oReport:SetMeter(len(aErros))

	oSection2:Init()

	For i:=1 to len(aErros)

		If oReport:Cancel()
			Exit
		EndIf

		cProduto:=aErros[i][1]
		cMensagem1:=aErros[i][2]
		cMensagem2:=aErros[i][3]
		//cMensagem3:=aErros[i][4]

		oSection2:PrintLine()

	Next i

	oSection2:Finish()

	oReport:IncMeter()

Return


/*User Function VEDCADWMS
	***********************

	dbSelectArea("ZWM")
	dbSetOrder(1)

	AxCadastro("ZWM","Pre-Cadastro WMS",".T.",".T.")

Return
*/
