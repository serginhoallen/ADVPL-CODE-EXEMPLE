#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "REPORT.CH"

#DEFINE pFILIAL  01
#DEFINE pMAT     02
#DEFINE pNOME    03
#DEFINE pADMISSA 04
#DEFINE pdEMISSA 05
#DEFINE pDTBAIX	 06
#DEFINE pFS050	 07
#DEFINE pFS100	 08
#DEFINE pFDES	 09
#DEFINE pTOTAL	 10
#DEFINE pDIF     11	
#DEFINE pHR_POS	 12
#DEFINE pHR_NEG	 13
#DEFINE pHR_TOT  14
#DEFINE pHBX_POS 15
#DEFINE pHBX_NEG 16
#DEFINE pHBX_TOT 17
#DEFINE nTamDad  17

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³igper001  º Autor ³ Valeria Neves      º Data ³  15/09/20   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Admitidos e Demitido                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Iguaçu                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function rPonr002()
//³ Declaracao de Variaveis                                             ³
Private cTitulo  := "Retatorio Conferencia de BH - Tabla ZZD e SPI"
Private cSPI     := getNextAlias()
Private aInfo    := {}
Private _aGrpSx1 := {}
Private cPerg    := Padr("RPONR002",10) 
Private c_FilCus := If(Empty(xFilial("CTT")),xFilial("CTT"), SRA->RA_FILIAL)

dbSelectArea("SRA")
dbSetOrder(1)

aadd(_agrpsx1,{cperg, "01", "Filial             ?  ", "mv_ch1","C", 99 , 0, 0, "R", space(60)  , "mv_par01", space(15)  ,"PI_FILIAL", space(15), space(15)  , space(30), space(15), space(15) , space(30), space(15), space(15), space(30), space(15), space(15), space(30), "XM0",""})
aadd(_agrpsx1,{cperg, "02", "Matricula          ?  ", "mv_ch2","C", 99 , 0, 0, "R", space(60)  , "mv_par02", space(15)  ,"PI_MAT"   , space(15), space(15)  , space(30), space(15), space(15) , space(30), space(15), space(15), space(30), space(15), space(15), space(30), "SRA",""})
aadd(_agrpsx1,{cperg, "03", "C.Custo            ?  ", "mv_ch3","C", 99 , 0, 0, "R", space(60)  , "mv_par03", space(15)  ,"RA_CC"    , space(15), space(15)  , space(30), space(15), space(15) , space(30), space(15), space(15), space(30), space(15), space(15), space(30), "CTT",""})
aadd(_agrpsx1,{cperg, "04", "Periodo Inicio     ?  ", "mv_ch4","D", 08 , 0, 0, "G", space(60)  , "mv_par04", space(15)  , space(30) , space(15), space(15)  , space(30), space(15), space(15) , space(30), space(15), space(15), space(30), space(15), space(15), space(30), ""   ,""})
aadd(_agrpsx1,{cperg, "05", "Periodo Fim        ?  ", "mv_ch5","D", 08 , 0, 0, "G", space(60)  , "mv_par05", space(15)  , space(30) , space(15), space(15)  , space(30), space(15), space(15) , space(30), space(15), space(15), space(30), space(15), space(15), space(30), ""   ,""})

_pCRIASX1(_aGrpSx1)
Pergunte(cPerg,.f.)

oReport := ReportDef() //Chama a funcao personalizado onde deve buscar as informacoes
oReport:PrintDialog()  //Cria a tela de parametros no modo personalizado apos buscar as informacoes
Return

Static Function ReportDef()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³ Valeria Novaes     º Data ³  16/12/2016 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³A funcao estatica ReportDef devera ser criada para todos os º±±
±±º          ³relatorios que poderao ser agendados pelo usuario.          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Local oReport, oSection
oReport := TReport():New("rPONR002",cTitulo,cPerg,{|oReport| PrintReport(oReport)},cTitulo)
oReport:SetTotalInLine(.F.) // Totaliza em linha
oSection := TRSection():New(oReport,"Relatório Comparativo tabela ZZD com SPI ",{"SPI"}, {"Matricula"} )

oSection:SetTotalInLine(.F.)
oSection:SetHeaderBreak(.F.)

TRCell():New(oSection,"RA_FILIAL"  ,"SRA", "Filial"         , /*Picture*/,/*Tamanho*/,/*lPixel*/, /* Formula*/)
TRCell():New(oSection,"RA_MAT"     ,"SRA", "Matricula"      , /*Picture*/,/*Tamanho*/,/*lPixel*/, /* Formula*/)
TRCell():New(oSection,"RA_NOME"    ,"SRA", "Nome"           ,  /*Picture*/,/*Tamanho*/,/*lPixel*/, /* Formula*/)
TRCell():New(oSection,"RA_ADMISSA" ,"SRA", "Admissa"        , /*Picture*/,/*Tamanho*/,/*lPixel*/, /* Formula*/)
TRCell():New(oSection,"RA_DEMISSA" ,"SRA", "Demissão "      , /*Picture*/,/*Tamanho*/,/*lPixel*/, /* Formula*/)
TRCell():New(oSection,"ZZD_DTBAIX" ,"ZZD", "Dt. Baixa"      , /*Picture*/,/*Tamanho*/,/*lPixel*/, /* Formula*/)
TRCell():New(oSection,"SldHE050"   ,"   ", "Sld. HE  50%"   , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Falta
TRCell():New(oSection,"SldHE100"   ,"   ", "Sld. HE 100%"   , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Horas Extras Maior que 2 horas
TRCell():New(oSection,"SldDesc"    ,"   ", "Sld. Atraso"    , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Interjornada
TRCell():New(oSection,"TotZZD"	   ,"   ", "Total ZZD"      , "@E 999,999.99", 10 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Atraso
TRCell():New(oSection,"Diferen"	   ,"   ", "Dif ZZD-SPI"    , "@E 999,999.99", 10 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Atraso
TRCell():New(oSection,"HR_POS"     ,"   ", "Horas (+) "     , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Horas Extras Maior que 2 horas
TRCell():New(oSection,"HR_NEG"     ,"   ", "Horas (-) "     , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Interjornada
TRCell():New(oSection,"TOT_HR"	   ,"   ", "Total Horas"    , "@E 999,999.99", 10 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Atraso
TRCell():New(oSection,"HR_BX_POS"  ,"   ", "Horas Bx. (+)"  , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Horas Extras Maior que 2 horas
TRCell():New(oSection,"HR_BX_NEG"  ,"   ", "Horas Bx. (-)"  , "@E  99,999.99", 09 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Interjornada
TRCell():New(oSection,"TOT_BX_HR"  ,"   ", "Total Horas Bx.", "@E 999,999.99", 10 , /*lPixel*/ , /* Formula*/,"RIGHT",,"RIGHT") // Atraso

oReport:SetLandscape() // Paisagem
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³ Valeria Novaes    º Data ³  16/12/2016 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³A funcao estatica PrintReport realiza a impressao do relato-º±±
±±º          ³rio                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)
Local oSection := oReport:Section(1)
//Local nOrdem   := oSection:GetOrder()
Local aDados[nTamDad]
Local cFiltroSPI := ""
Private lPage  := .t.
Private cOrdem := cFilter := cTitulo := ""
Private dDtRefIni
Private dDtRefFim

If !Empty(MV_PAR01)	//PI_FILIAL
    If at(";", MV_PAR01) > 0 
	    cFiltroSPI := "PI_FILIAL in (" + StrTran(Alltrim(MV_PAR01),";",",") + " )"
    Else
	    cFiltroSPI := "PI_FILIAL = '" + Alltrim(MV_PAR01) + "' "
    EndIf
EndIf  

If !Empty(MV_PAR02) //PI_MAT
	cFiltroSPI += Iif(!Empty(cFiltroSPI)," .AND. ","")

    If at(";", MV_PAR02) > 0 
	    cFiltroSPI += "PI_MAT in (" + StrTran(Alltrim(MV_PAR02),";",",") + " )"
    Else
	    cFiltroSPI += "PI_MAT = '" + Alltrim(MV_PAR02) + "' "
    EndIf
EndIf


If !Empty(MV_PAR03)	//RA_CC
	cFiltroSPI += Iif(!Empty(cFiltroSPI)," .AND. ","")

    If at(";", MV_PAR03) > 0 
	    cFiltroSPI += "RA_CC in (" + StrTran(Alltrim(MV_PAR03),";",",") + " )"
    Else
	    cFiltroSPI += "RA_CC = '" + Alltrim(MV_PAR03) + "' "
    EndIf
EndIf  

dDtRefIni := mv_par04
dDtRefFim := mv_par05
cPeriodo  := AnoMes(MV_PAR05)

If Empty(cFiltroSPI)
    cFiltroSPI := "% (RA_DEMISSA = '' OR RA_DEMISSA >= '" + dtos(dDtRefIni) + "' ) %"
Else
    cFiltroSPI := "% " + cFiltroSPI + " AND (RA_DEMISSA = '' OR RA_DEMISSA >= '" + dtos(dDtRefIni) + "' ) %"
EndIf
// Alert( cFiltroSPI)

BeginSql Alias cSPI
	%NoParser%

SELECT PI_FILIAL, PI_MAT, RA_NOME, RA_NOMECMP, RA_CC, RA_ADMISSA, RA_DEMISSA, ZZD_DTBAIX, 
       FLOOR(ZZD_FS050) + ROUND((CONVERT (INT, RIGHT(ZZD_FS050*100,2)) / 0.6) /100,4) AS FS050, 
	   FLOOR(ZZD_FS100) + ROUND((CONVERT (INT, RIGHT(ZZD_FS100*100,2)) / 0.6) /100,4) AS FS100, 
	   FLOOR(ZZD_FDES)  + ROUND((CONVERT (INT, RIGHT(ZZD_FDES *100,2)) / 0.6) /100,4) AS FDES , 
       SUM(CASE WHEN (P9_TIPOCOD = '1' OR P9_TIPOCOD = '3') AND PI_DATA <= %Exp:dDtRefFim% AND PI_DTBAIX = ' ' THEN FLOOR(PI_QUANT)+ROUND((CONVERT (INT,RIGHT(PI_QUANT*100,2)) / 0.6) /100,4) ELSE 0 END) HR_POS, 
       SUM(CASE WHEN (P9_TIPOCOD = '2' OR P9_TIPOCOD = '4') AND PI_DATA <= %Exp:dDtRefFim% AND PI_DTBAIX = ' ' THEN FLOOR(PI_QUANT)+ROUND((CONVERT (INT,RIGHT(PI_QUANT*100,2)) / 0.6) /100,4) ELSE 0 END) HR_NEG, 
       SUM(CASE WHEN (P9_TIPOCOD = '1' OR P9_TIPOCOD = '3') AND PI_DATA <= %Exp:dDtRefFim% AND PI_DTBAIX = %Exp:dDtRefFim% THEN FLOOR(PI_QUANT) +ROUND((CONVERT (INT,RIGHT(PI_QUANT*100,2)) / 0.6) /100,4) ELSE 0 END) HR_BX_POS, 
       SUM(CASE WHEN (P9_TIPOCOD = '2' OR P9_TIPOCOD = '4') AND PI_DATA <= %Exp:dDtRefFim% AND PI_DTBAIX = %Exp:dDtRefFim% THEN FLOOR(PI_QUANT) +ROUND((CONVERT (INT,RIGHT(PI_QUANT*100,2)) / 0.6) /100,4) ELSE 0 END) HR_BX_NEG 
	FROM %Table:SPI% SPI, %Table:SP9% SP9, %Table:SRA% SRA, %Table:ZZD% ZZD
    WHERE SPI.%notDel% AND 
          SP9.%notDel% AND 
          SRA.%notDel% AND 
          ZZD.%notDel% AND 
          PI_PD      = P9_CODIGO AND 
          PI_FILIAL  = RA_FILIAL AND
          PI_MAT     = RA_MAT    AND
          ZZD_FILIAL = PI_FILIAL AND
          ZZD_MAT    = PI_MAT    AND
          ZZD_PERIOD = %Exp:cPeriodo%  AND
          PI_DATA   <= %Exp:dDtRefFim% AND 
          (PI_DTBAIX >= %Exp:dDtRefIni% OR PI_DTBAIX = ' ') AND
          %Exp:cFiltroSPI%

        GROUP BY PI_FILIAL, PI_MAT, RA_NOME, RA_NOMECMP, RA_CC, RA_ADMISSA, RA_DEMISSA, ZZD_DTBAIX, ZZD_FS050, ZZD_FS100, ZZD_FDES
        ORDER BY PI_FILIAL, PI_MAT
EndSQL
// MemoWrit("gper001.sql", GetLastQuery()[2])

oSection:Cell("RA_FILIAL"  ):SetBlock( { || aDados[pFILIAL  ] })
oSection:Cell("RA_MAT"     ):SetBlock( { || aDados[pMAT     ] })
oSection:Cell("RA_NOME"    ):SetBlock( { || aDados[pNOME    ] })
oSection:Cell("RA_ADMISSA" ):SetBlock( { || aDados[pADMISSA ] })
oSection:Cell("RA_DEMISSA" ):SetBlock( { || aDados[pdEMISSA ] })
oSection:Cell("ZZD_DTBAIX" ):SetBlock( { || aDados[pDTBAIX  ] })
oSection:Cell("SldHE050"   ):SetBlock( { || aDados[pFS050   ] })
oSection:Cell("SldHE100"   ):SetBlock( { || aDados[pFS100   ] })
oSection:Cell("SldDesc"    ):SetBlock( { || aDados[pFDES    ] })
oSection:Cell("TotZZD"	   ):SetBlock( { || aDados[pTOTAL   ] })
oSection:Cell("Diferen"	   ):SetBlock( { || aDados[pDIF     ] })
oSection:Cell("HR_POS"     ):SetBlock( { || aDados[pHR_POS  ] })
oSection:Cell("HR_NEG"     ):SetBlock( { || aDados[pHR_NEG  ] })
oSection:Cell("TOT_HR"	   ):SetBlock( { || aDados[pHR_TOT  ] })
oSection:Cell("HR_BX_POS"  ):SetBlock( { || aDados[pHBX_POS ] })
oSection:Cell("HR_BX_NEG"  ):SetBlock( { || aDados[pHBX_NEG ] })
oSection:Cell("TOT_BX_HR"  ):SetBlock( { || aDados[pHBX_TOT ] })


//If nOrdem > 2
//	oBreakCC := TRBreak():New(oSection, oSection:Cell("RA_CC"), {|| "Total do " + fDescTot(4) }, .F.)
//	TRFunction():New(oSection:Cell("RA_MAT"),,"COUNT",oBreakCC,"",,,.F.,.F.,.F.)
//	oBreakCC:SetPageBreak(.t.)
//Else
	//oBreak := TRBreak():New(oSection, oSection:Cell("PI_FILIAL"), {|| "Total da " + fDescTot(1) + " - " + fDescTot(2) }, .F.)
	//TRFunction():New(oSection:Cell("RA_MAT"),,"COUNT",oBreak,"",,,.F.,.F.,.F.)
	//oBreak:SetPageBreak(lPage)
//EndIf

// oSection:Cell("RA_FILIAL"):Disable()
oSection:SetLineBreak()

oReport:IncMeter()
oReport:NoUserFilter()
aFill(aDados,nil)
oSection:Init()

cTitulo   := "Relatorio Comparativo das tabelas ZZD e SPI - Período de: "  + dtoc(dDtRefIni) + " a " + dtoc(dDtRefFim)
oReport:SetTitle(cTitulo )

While !(cSPI)->(EOF())
	If oReport:Cancel()
		Exit
	EndIf               
	
	// oReport:SkipLine()
	aDados[pFILIAL  ] := Alltrim((cSPI)->PI_FILIAL) 
	aDados[pMAT     ] := Alltrim((cSPI)->PI_MAT)    
	aDados[pNOME    ] := Alltrim((cSPI)->RA_NOMECMP)
	aDados[pADMISSA ] := stod((cSPI)->RA_ADMISSA)
    aDados[pdEMISSA ] := stod((cSPI)->RA_DEMISSA) 
    aDados[pDTBAIX  ] := stod((cSPI)->ZZD_DTBAIX)
    aDados[pFS050   ] := (cSPI)->FS050
    aDados[pFS100   ] := (cSPI)->FS100
    aDados[pFDES    ] := (cSPI)->FDES
    aDados[pTOTAL   ] := (cSPI)->(FS050 +  FS100 - FDES )
    aDados[pDIF     ] := (cSPI)->(FS050 +  FS100 - FDES )  - (cSPI)->(HR_POS - HR_NEG)
    aDados[pHR_POS  ] := (cSPI)->HR_POS
    aDados[pHR_NEG  ] := (cSPI)->HR_NEG
    aDados[pHR_TOT  ] := (cSPI)->HR_POS - (cSPI)->HR_NEG
    aDados[pHBX_POS ] := (cSPI)->HR_BX_POS
    aDados[pHBX_NEG ] := (cSPI)->HR_BX_NEG
    aDados[pHBX_TOT ] := (cSPI)->HR_BX_POS - (cSPI)->HR_BX_NEG
 
	oSection:PrintLine() // Imprime linha
	// aFill(aDados,nil)    // Limpa o array a dados
	(cSPI)->(dbSkip())
EndDo
oSection:Finish()
(cSPI)->(dbCloseArea())
Return


// Criar asperguntas dos relatórios
Static Function _pCRIASX1(_aGrpSx1)
// O array _aGrpSx1 é enviado na chamada da função
Local _I

	FOR _I:=1 TO LEN(_aGrpSx1)                                                                                
		IF !SX1->(DBSEEK(_aGrpSx1[_I,1]+_aGrpSx1[_I,2]))
			SX1->(RECLOCK("SX1",.T.))
			SX1->X1_GRUPO  :=_aGrpSx1[_I,01]
			SX1->X1_ORDEM  :=_aGrpSx1[_I,02]
			SX1->X1_PERGUNT:=_aGrpSx1[_I,03]
			SX1->X1_PERSPA :=_aGrpSx1[_I,03]
			SX1->X1_PERENG :=_aGrpSx1[_I,03]
			SX1->X1_VARIAVL:=_aGrpSx1[_I,04]
			SX1->X1_TIPO   :=_aGrpSx1[_I,05]
			SX1->X1_TAMANHO:=_aGrpSx1[_I,06]
			SX1->X1_DECIMAL:=_aGrpSx1[_I,07]
			SX1->X1_PRESEL :=_aGrpSx1[_I,08]
			SX1->X1_GSC    :=_aGrpSx1[_I,09]
			SX1->X1_VALID  :=_aGrpSx1[_I,10]
			SX1->X1_VAR01  :=_aGrpSx1[_I,11]
			SX1->X1_DEF01  :=_aGrpSx1[_I,12]
			SX1->X1_CNT01  :=_aGrpSx1[_I,13]
			SX1->X1_VAR02  :=_aGrpSx1[_I,14]
			SX1->X1_DEF02  :=_aGrpSx1[_I,15]
			SX1->X1_CNT02  :=_aGrpSx1[_I,16]
			SX1->X1_VAR03  :=_aGrpSx1[_I,17]
			SX1->X1_DEF03  :=_aGrpSx1[_I,18]
			SX1->X1_CNT03  :=_aGrpSx1[_I,19]
			SX1->X1_VAR04  :=_aGrpSx1[_I,20]
			SX1->X1_DEF04  :=_aGrpSx1[_I,21]
			SX1->X1_CNT04  :=_aGrpSx1[_I,22]
			SX1->X1_VAR05  :=_aGrpSx1[_I,23]
			SX1->X1_DEF05  :=_aGrpSx1[_I,24]
			SX1->X1_CNT05  :=_aGrpSx1[_I,25]
			SX1->X1_F3     :=_aGrpSx1[_I,26]
			SX1->X1_GRPSXG :=_aGrpSx1[_I,27]
		Endif
		SX1->(MSUNLOCK())
	Next
RETURN NIL
