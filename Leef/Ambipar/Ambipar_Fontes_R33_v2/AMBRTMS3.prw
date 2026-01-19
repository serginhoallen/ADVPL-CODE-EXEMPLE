#include "protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AMBRTMS3 ºAutor  ³Ricardo Rey         º Data ³  27/01/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de frete                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Ambipar                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function AMBRTMS3()
Local oReport
Private cPerg := "AMBRTMS3"       
Private cTitulo := "Tabela de Frete Agregado / Terceiro"

If TRepInUse()

	AjustaSX1()
	Pergunte(cPerg,.F.)

	oReport := ReportDef()
	oReport:PrintDialog()
	
	
EndIf
Return

Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2

//New(cReport,cTitle,uParam,bAction,cDescription,lLandscape,uTotalText,lTotalInLine,cPageTText,lPageTInLine,lTPageBreak,nColSpace)

oReport := TReport():New(cPerg,cTitulo,cPerg,{|oReport| PrintReport(oReport)},cTitulo,.t.,/*"Total de Compras"*/,.f.,/*cPageTText*/,/*lPageTInLine*/,/*lTPageBreak*/,/*nColSpace*/)

oSection1 := TRSection():New(oReport,"Cliente","TMP")
oSection1:SetAutoSize(.F.)

TRCell():New(oSection1,"ZT1_CLIENT"	,"ZT1","Cliente")
TRCell():New(oSection1,"ZT1_LOJA" 	,"ZT1")
TRCell():New(oSection1,"ZT1_NOMECL"	,"ZT1")           

oSection1:Cell("ZT1_CLIENT"):lBold := .T.
oSection1:Cell("ZT1_LOJA"):lBold := .T.
oSection1:Cell("ZT1_NOMECL"):lBold := .T.
                                                  
oSection2 := TRSection():New(oSection1,"Frete","TMP")
oSection2:SetAutoSize(.T.)

TRCell():New(oSection2,"ORIGEM","TMP","Origem","@!",100)
TRCell():New(oSection2,"DESTINO","TMP","Destino","@!",100)
TRCell():New(oSection2,"TIPVEI","TMP","Tipo Veiculo","@!",50)
TRCell():New(oSection2,"ZT1_VALOR" ,"ZT1")
TRCell():New(oSection2,"ZT1_PORCEN","ZT1")
TRCell():New(oSection2,"ZT1_FRACPE","ZT1")
TRCell():New(oSection2,"FROTA"     ,"TMP","Frota")
TRCell():New(oSection2,"VIAGEM"    ,"TMP","Tp Viagem")
TRCell():New(oSection2,"RETCAR"    ,"TMP","Ret Carreg")


Return oReport



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintReport  ³Autor ³                      ³Data³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Relatorio                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PrintReport(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)

Local cClienteDe 	:= MV_PAR01 //cliente de 
Local cLojaDe 		:= MV_PAR02 //loja de
Local cClienteAte := MV_PAR03 //cliente ate
Local cLojaAte 	:= MV_PAR04 //loja ate
Local cRotaODe		:= MV_PAR05 //Rota Origem de
Local cRotaOAte	:= MV_PAR06 //Rota Origem ate
Local cRotaDDe		:= MV_PAR07 //Rota Destino de
Local cRotaDAte	:= MV_PAR08 //Rota Destino ate
Local cTipoVDe		:= MV_PAR09 //Tipo Veiculo de
Local cTipoVAte	:= MV_PAR10 //Tipo Veiculo ate


oSection1:BeginQuery()

	BeginSql alias "TMP"

		SELECT *,
		ZT1_CDRORI + ' - ' + DUYORI.DUY_DESCRI AS ORIGEM,
		ZT1_CDRDES + ' - ' + DUYDES.DUY_DESCRI AS DESTINO,
		ZT1_TIPVEI + ' - ' + DUT_DESCRI AS TIPVEI,
		CASE WHEN ZT1_FROTA = '1' THEN '1-Propria' 	ELSE
		CASE WHEN ZT1_FROTA = '2' THEN '2-Terceiro' 	ELSE
		CASE WHEN ZT1_FROTA = '3' THEN '3-Agregado' 	ELSE '' END END END FROTA,

		CASE WHEN ZT1_TIPVIA = 'C' THEN 'C-Carregada' 	ELSE
		CASE WHEN ZT1_TIPVIA = 'V' THEN 'C-Vazia' 		ELSE
		CASE WHEN ZT1_TIPVIA = 'E' THEN 'C-Estadia' 		ELSE '' END END END VIAGEM,

		CASE WHEN ZT1_RETCAR = 'S' THEN 'Sim' 	ELSE 'Não' END RETCAR
		
		FROM %table:ZT1% ZT1
			INNER JOIN %table:DUY% DUYORI ON DUYORI.%NOTDEL% AND DUYORI.DUY_FILIAL = ZT1_FILIAL  AND DUYORI.DUY_GRPVEN = ZT1_CDRORI
			INNER JOIN %table:DUY% DUYDES ON DUYDES.%NOTDEL% AND DUYDES.DUY_FILIAL = ZT1_FILIAL  AND DUYDES.DUY_GRPVEN = ZT1_CDRDES 
			INNER JOIN %table:DUT% DUT ON DUT.%NOTDEL% AND DUT_FILIAL = %XFILIAL:DUT% AND DUT_TIPVEI = ZT1_TIPVEI
		WHERE ZT1.%notDel% AND
		ZT1_FILIAL = %xfilial:ZT1% AND
		ZT1_CLIENT BETWEEN %exp:cClienteDe% AND %exp:cClienteAte% AND
		ZT1_LOJA BETWEEN %exp:cLojaDe% AND %exp:cLojaAte% AND
		ZT1_CDRORI BETWEEN %exp:cRotaODe% AND %exp:cRotaOAte% AND
		ZT1_CDRDES BETWEEN %exp:cRotaDDe% AND %exp:cRotaDAte% AND
		ZT1_TIPVEI BETWEEN %exp:cTipoVDe% AND %exp:cTipoVAte%
		ORDER BY ZT1_FILIAL, ZT1_CLIENT, ZT1_LOJA, ZT1_CDRORI, ZT1_CDRDES, ZT1_TIPVEI

	EndSql

	oSection1:EndQuery()

	oSection2:SetParentQuery()
//	oSection2:SetParentFilter({|| ZT1_CLIENT >= cClienteDe .AND. ZT1_CLIENT <= cClienteAte .AND. ZT1_LOJA BETWEEN >= cLojaDe .AND. ZT1_LOJA <= cLojaAte})
	oSection2:SetParentFilter({|cParam1| (cAlias)->ZT1_CLIENT = cParam1},{|| (cAlias)->ZT1_CLIENT})


oSection1:Print()

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³                      ³Data³ 28/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
PutSx1(cPerg,"01","Cliente de       "		,"","","mv_ch1" ,"C",TAMSX3("ZT1_CLIENT")[1],0,0,"G","","SA1","","","mv_par01" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"02","Loja de 	      "		,"","","mv_ch2" ,"C",TAMSX3("ZT1_LOJA"  )[1],0,0,"G","",""   ,"","","mv_par02" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"03","Cliente ate      "		,"","","mv_ch3" ,"C",TAMSX3("ZT1_CLIENT")[1],0,0,"G","","SA1","","","mv_par03" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"04","Loja ate      	"		,"","","mv_ch4" ,"C",TAMSX3("ZT1_LOJA"  )[1],0,0,"G","",""   ,"","","mv_par04" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"05","Rota Origem de   "		,"","","mv_ch5" ,"C",TAMSX3("DUY_GRPVEN")[1],0,0,"G","","DUY","","","mv_par05" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"06","Rota Origem ate  "		,"","","mv_ch6" ,"C",TAMSX3("DUY_GRPVEN")[1],0,0,"G","","DUY","","","mv_par06" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"07","Rota Destino de  "		,"","","mv_ch7" ,"C",TAMSX3("DUY_GRPVEN")[1],0,0,"G","","DUY","","","mv_par07" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"08","Rota Destino ate "		,"","","mv_ch8" ,"C",TAMSX3("DUY_GRPVEN")[1],0,0,"G","","DUY","","","mv_par08" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"09","Tipo Veiculo de  "		,"","","mv_ch9" ,"C",TAMSX3("DUT_TIPVEI")[1],0,0,"G","","DUT","","","mv_par09" ,,,,,,,,,,,,,,,,,{""},{""},{""})
PutSx1(cPerg,"10","Tipo Veiculo ate "		,"","","mv_ch10","C",TAMSX3("DUT_TIPVEI")[1],0,0,"G","","DUT","","","mv_par010",,,,,,,,,,,,,,,,,{""},{""},{""})

Return NIL



