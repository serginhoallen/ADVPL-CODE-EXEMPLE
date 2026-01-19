#INCLUDE "PROTHEUS.ch"
#INCLUDE "TOTVS.ch"
#INCLUDE "TOPCONN.ch"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWCOMMAND.CH"

#DEFINE  ENTER CHR(13)+CHR(10)

/*/{Protheus.doc} KLLTI002
Função para gerar o arquivo PDF dos resultados de atendimento TI KLL
@type function
@version 12.1.25
@author Rafael Scheibler
@since 01/07/2021
@param lAbre, logical, .T. irá abrir o arquivo ou .F. para que não seja aberto
/*/
User Function KLLTI002()

Local cQuery0       := ""
Local cQuery1       := ""
Local cQuery2       := ""
Local cQuery3       := ""

Local cFonte := "COURIER"
Local _cLogo := "\logos\logo_kll2.bmp"
Local nLLogo := 188
Local nALogo := nLLogo * 0.2427

Local i

Private aDados0     := {}
Private aDados1     := {}
Private aDados2     := {}
Private aDados3     := {}

Private cFilePrint		:= FUNNAME() + dtos(date()) + "_" + StrTran(TIME(),":","")
Private cPathInServer	:= "\spool\"
Private cSession		:= GetPrinterSession()
Private aDevice			:= {}
Private lOk				:= .F.
Private lExec			:= .F.

Private oPrinter	  	:= Nil
Private oSetup  		:= Nil

Private lRefresh 		:= .T.

//Fontes usadas pelo relatório
Private oFont08    	:= TFont():New(cFonte	,,08,,.F.,,,,,.F.,.F.)
Private oFont08N    := TFont():New(cFonte	,,08,,.T.,,,,,.F.,.F.)

Private oFont10    	:= TFont():New(cFonte	,,10,,.F.,,,,,.F.,.F.)
Private oFont10n   	:= TFont():New(cFonte	,,10,,.T.,,,,,.F.,.F.)

Private oFont11    	:= TFont():New(cFonte	,,11,,.F.,,,,,.F.,.F.)

Private oFont12    	:= TFont():New(cFonte	,,12,,.F.,,,,,.F.,.F.)
Private oFont12n   	:= TFont():New(cFonte	,,12,,.T.,,,,,.F.,.F.)

Private oFont13n   	:= TFont():New(cFonte	,,13,,.T.,,,,,.F.,.F.)

Private oFont14n   	:= TFont():New(cFonte	,,14,,.T.,,,,,.F.,.F.)

Private oFont16n   	:= TFont():New(cFonte	,,16,,.T.,,,,,.F.,.F.)

Private oFont25n   	:= TFont():New(cFonte	,,25,,.T.,,,,,.F.,.F.)

If !Pergunte("KLLTI002",.T.)
    Return()
Endif

//Elimina as temporárias, caso existam
//Se o alias estiver aberto, fechar para evitar erros com alias aberto

    If (Select("TMP0") <> 0)
    dbSelectArea("TMP0")
    TMP0->(dbCloseArea ())
Endif

If (Select("TMP1") <> 0)
    dbSelectArea("TMP1")
    TMP1->(dbCloseArea ())
Endif

If (Select("TMP2") <> 0)
    dbSelectArea("TMP2")
    TMP2->(dbCloseArea ())
Endif

If (Select("TMP3") <> 0)
    dbSelectArea("TMP3")
    TMP3->(dbCloseArea ())
Endif

_cPeriodo := " AND ZZT_DATA LIKE '"+MV_PAR02+MV_PAR01+"%' "
_cPeriodoG := " AND ZZT_DATA >= '19800101' AND ZZT_DATA <= '20491231' "

//Query GERAL DE DADOS DO SISTEMA
cQuery0 := "SELECT DISTINCT ZZT_STATUS,count(*) QTDE, "
cQuery0 += "   ROUND((count(*) / (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" WHERE D_E_L_E_T_ <> '*' "+_cPeriodoG+") * 100),3) AS PRC "
cQuery0 += "FROM "+RetSqlName("ZZT")+" "
cQuery0 += "WHERE D_E_L_E_T_ <> '*' "+_cPeriodoG+" "
cQuery0 += "GROUP BY ZZT_STATUS "
cQuery0 += "ORDER BY ZZT_STATUS "

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery0), "TMP0", .T., .T. )

//Query PERÍODO SELECIONADO
cQuery1 := "SELECT DISTINCT ZZT_STATUS,count(*) QTDE, "
cQuery1 += "   ROUND((count(*) / (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" WHERE D_E_L_E_T_ <> '*' "+_cPeriodo+") * 100),3) AS PRC "
cQuery1 += "FROM "+RetSqlName("ZZT")+" "
cQuery1 += "WHERE D_E_L_E_T_ <> '*' "+_cPeriodo+" "
cQuery1 += "GROUP BY ZZT_STATUS "
cQuery1 += "ORDER BY ZZT_STATUS "

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery1), "TMP1", .T., .T. )

_cAnoSelec := MV_PAR02

//Query DO ANO CORRENTE
cQuery2 := "SELECT ZZT.ZZT_STATUS, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT01 WHERE ZZT01.D_E_L_E_T_ <> '*' AND ZZT01.ZZT_DATA LIKE '"+_cAnoSelec+"01%' AND ZZT01.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M01, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT02 WHERE ZZT02.D_E_L_E_T_ <> '*' AND ZZT02.ZZT_DATA LIKE '"+_cAnoSelec+"02%' AND ZZT02.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M02, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT03 WHERE ZZT03.D_E_L_E_T_ <> '*' AND ZZT03.ZZT_DATA LIKE '"+_cAnoSelec+"03%' AND ZZT03.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M03, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT04 WHERE ZZT04.D_E_L_E_T_ <> '*' AND ZZT04.ZZT_DATA LIKE '"+_cAnoSelec+"04%' AND ZZT04.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M04, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT05 WHERE ZZT05.D_E_L_E_T_ <> '*' AND ZZT05.ZZT_DATA LIKE '"+_cAnoSelec+"05%' AND ZZT05.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M05, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT06 WHERE ZZT06.D_E_L_E_T_ <> '*' AND ZZT06.ZZT_DATA LIKE '"+_cAnoSelec+"06%' AND ZZT06.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M06, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT07 WHERE ZZT07.D_E_L_E_T_ <> '*' AND ZZT07.ZZT_DATA LIKE '"+_cAnoSelec+"07%' AND ZZT07.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M07, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT08 WHERE ZZT08.D_E_L_E_T_ <> '*' AND ZZT08.ZZT_DATA LIKE '"+_cAnoSelec+"08%' AND ZZT08.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M08, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT09 WHERE ZZT09.D_E_L_E_T_ <> '*' AND ZZT09.ZZT_DATA LIKE '"+_cAnoSelec+"09%' AND ZZT09.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M09, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT10 WHERE ZZT10.D_E_L_E_T_ <> '*' AND ZZT10.ZZT_DATA LIKE '"+_cAnoSelec+"10%' AND ZZT10.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M10, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT11 WHERE ZZT11.D_E_L_E_T_ <> '*' AND ZZT11.ZZT_DATA LIKE '"+_cAnoSelec+"11%' AND ZZT11.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M11, "
cQuery2 += "  (SELECT COUNT(*) FROM "+RetSqlName("ZZT")+" ZZT12 WHERE ZZT12.D_E_L_E_T_ <> '*' AND ZZT12.ZZT_DATA LIKE '"+_cAnoSelec+"12%' AND ZZT12.ZZT_STATUS = ZZT.ZZT_STATUS ) AS M12 "
cQuery2 += "FROM "+RetSqlName("ZZT")+" ZZT  "
cQuery2 += "WHERE D_E_L_E_T_ <> '*'  "
cQuery2 += "  AND ZZT_DATA LIKE '"+_cAnoSelec+"%'  "
cQuery2 += "GROUP BY ZZT_STATUS  "
cQuery2 += "ORDER BY ZZT_STATUS "

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery2), "TMP2", .T., .T. )

//Query TOP10
cQuery3 := "SELECT ZZT_SOLIC,COUNT(*) COUNT "
cQuery3 += "FROM "+RetSqlName("ZZT")+"  "
cQuery3 += "WHERE ZZT_SOLIC <> 'RAFAEL PERES' AND ZZT_SOLIC <> 'RAFAEL SCHEIBLER' AND ZZT_SOLIC <> 'LUCAS MACHADO' "+_cPeriodo+" "
cQuery3 += "GROUP BY ZZT_SOLIC "
cQuery3 += "ORDER BY COUNT DESC "    

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery3), "TMP3", .T., .T. )

//Contagens GLOBAIS - KLL
_nTotal0  := 0 //total geral 0
_nDesc0   := 0 //total - status que não entram na contagem
_NFEC0 := 0 //total encerrado
_nEfeti0  := 0 //efetividade calculada

DBSelectArea("TMP0")
TMP0->(DBGoTop())

While TMP0->(!EOF())
    _nTotal0 += TMP0->QTDE
    if !TMP0->ZZT_STATUS $ GETMV("ES_TIKLL01") .and. TMP0->ZZT_STATUS <> "02"
        _nDesc0 += TMP0->QTDE
    elseif TMP0->ZZT_STATUS == "02"
        _NFEC0 := TMP0->QTDE
    endif
    aadd(aDados0,{TMP0->ZZT_STATUS,TMP0->QTDE,TMP0->PRC})
    TMP0->(DBSkip())
EndDo

TMP0->(dbCloseArea())

_nEfeti0 := Round(_NFEC0/(_nTotal0-_nDesc0) * 100,2)
//FIM CONTAGENS GLOBAIS 

//CONTAGENS DO PERÍODO
_nTGeral1 := 0 //total geral 0
_nDesc1   := 0 //total - status que não entram na contagem
_NFEC1 := 0 //total encerrado
_nEfeti1  := 0 //efetividade calculada

DBSelectArea("TMP1")
TMP1->(DBGoTop())

While TMP1->(!EOF())
    _nTGeral1 += TMP1->QTDE
    if !TMP1->ZZT_STATUS $ GETMV("ES_TIKLL01") .and. TMP1->ZZT_STATUS <> "02"
        _nDesc1 += TMP1->QTDE
    elseif TMP1->ZZT_STATUS == "02"
        _NFEC1 := TMP1->QTDE
    endif
    aadd(aDados1,{TMP1->ZZT_STATUS,TMP1->QTDE,TMP1->PRC})
    TMP1->(DBSkip())
EndDo

TMP1->(dbCloseArea())

_nEfeti1 := Round(_NFEC1/(_nTGeral1-_nDesc1) * 100,2)

//Carga de dados do ano selecionado em parâmetro
_NTGJAN := 0
_NTGFEV := 0
_NTGMAR := 0
_NTGABR := 0
_NTGMAI := 0
_NTGJUN := 0
_NTGJUL := 0
_NTGAGO := 0
_NTGSET := 0
_NTGOUT := 0
_NTGNOV := 0
_NTGDEZ := 0

_NDJAN := 0
_NDFEV := 0
_NDMAR := 0
_NDABR := 0
_NDMAI := 0
_NDJUN := 0
_NDJUL := 0
_NDAGO := 0
_NDSET := 0
_NDOUT := 0
_NDNOV := 0
_NDDEZ := 0

_NFECJAN := 0
_NFECFEV := 0
_NFECMAR := 0
_NFECABR := 0
_NFECMAI := 0
_NFECJUN := 0
_NFECJUL := 0
_NFECAGO := 0
_NFECSET := 0
_NFECOUT := 0
_NFECNOV := 0
_NFECDEZ := 0

_NEFEJAN := 0
_NEFEFEV := 0
_NEFEMAR := 0
_NEFEABR := 0
_NEFEMAI := 0
_NEFEJUN := 0
_NEFEJUL := 0
_NEFEAGO := 0
_NEFESET := 0
_NEFEOUT := 0
_NEFENOV := 0
_NEFEDEZ := 0

DBSelectArea("TMP2")
TMP2->(DBGoTop())

While TMP2->(!EOF())

    //Soma cada item da coluna 
    _NTGJAN += TMP2->M01
    _NTGFEV += TMP2->M02
    _NTGMAR += TMP2->M03
    _NTGABR += TMP2->M04
    _NTGMAI += TMP2->M05
    _NTGJUN += TMP2->M06
    _NTGJUL += TMP2->M07
    _NTGAGO += TMP2->M08
    _NTGSET += TMP2->M09
    _NTGOUT += TMP2->M10
    _NTGNOV += TMP2->M11
    _NTGDEZ += TMP2->M12

    if !TMP2->ZZT_STATUS $ GETMV("ES_TIKLL01") .and. TMP2->ZZT_STATUS <> "02"

        _NDJAN += TMP2->M01
        _NDFEV += TMP2->M02
        _NDMAR += TMP2->M03
        _NDABR += TMP2->M04
        _NDMAI += TMP2->M05
        _NDJUN += TMP2->M06
        _NDJUL += TMP2->M07
        _NDAGO += TMP2->M08
        _NDSET += TMP2->M09
        _NDOUT += TMP2->M10
        _NDNOV += TMP2->M11
        _NDDEZ += TMP2->M12

    elseif TMP2->ZZT_STATUS == "02" //Passa somente 1x nesse ponto

        _NFECJAN := TMP2->M01
        _NFECFEV := TMP2->M02
        _NFECMAR := TMP2->M03
        _NFECABR := TMP2->M04
        _NFECMAI := TMP2->M05
        _NFECJUN := TMP2->M06
        _NFECJUL := TMP2->M07
        _NFECAGO := TMP2->M08
        _NFECSET := TMP2->M09
        _NFECOUT := TMP2->M10
        _NFECNOV := TMP2->M11
        _NFECDEZ := TMP2->M12
        
    endif

    aadd(aDados2,{TMP2->ZZT_STATUS,TMP2->M01,TMP2->M02,TMP2->M03,TMP2->M04,TMP2->M05,TMP2->M06,TMP2->M07,TMP2->M08,TMP2->M09,TMP2->M10,TMP2->M11,TMP2->M12})

    TMP2->(DBSkip())
EndDo

_NEFEJAN := Round(_NFECJAN/(_NTGJAN-_NDJAN) * 100,2)
_NEFEFEV := Round(_NFECFEV/(_NTGFEV-_NDFEV) * 100,2)
_NEFEMAR := Round(_NFECMAR/(_NTGMAR-_NDMAR) * 100,2)
_NEFEABR := Round(_NFECABR/(_NTGABR-_NDABR) * 100,2)
_NEFEMAI := Round(_NFECMAI/(_NTGMAI-_NDMAI) * 100,2)
_NEFEJUN := Round(_NFECJUN/(_NTGJUN-_NDJUN) * 100,2)
_NEFEJUL := Round(_NFECJUL/(_NTGJUL-_NDJUL) * 100,2)
_NEFEAGO := Round(_NFECAGO/(_NTGAGO-_NDAGO) * 100,2)
_NEFESET := Round(_NFECSET/(_NTGSET-_NDSET) * 100,2)
_NEFEOUT := Round(_NFECOUT/(_NTGOUT-_NDOUT) * 100,2)
_NEFENOV := Round(_NFECNOV/(_NTGNOV-_NDNOV) * 100,2)
_NEFEDEZ := Round(_NFECDEZ/(_NTGDEZ-_NDDEZ) * 100,2)

aadd(aDados2,{"",_NEFEJAN,_NEFEFEV,_NEFEMAR,_NEFEABR,_NEFEMAI,_NEFEJUN,_NEFEJUL,_NEFEAGO,_NEFESET,_NEFEOUT,_NEFENOV,_NEFEDEZ})

//EFETIVIDADE DO ANO
_nTotGeral := _NTGJAN + _NTGFEV + _NTGMAR + _NTGABR + _NTGMAI + _NTGJUN + _NTGJUL + _NTGAGO + _NTGSET + _NTGOUT + _NTGNOV + _NTGDEZ
_nTotFEGer := _NFECJAN + _NFECFEV + _NFECMAR + _NFECABR + _NFECMAI + _NFECJUN + _NFECJUL + _NFECAGO + _NFECSET + _NFECOUT + _NFECNOV + _NFECDEZ
_nTotDGer  := _NDJAN + _NDFEV + _NDMAR + _NDABR + _NDMAI + _NDJUN + _NDJUL + _NDAGO + _NDSET + _NDOUT + _NDNOV + _NDNOV
_nEfetiGer := Round(_nTotFEGer/(_nTotGeral-_nTotDGer)*100,2)

TMP2->( dbCloseArea() )

//Carrega os TOP10
aDados3 := {}
_nCount := 0

While TMP3->(!EOF()) .and. LEN(aDados3) < 10
    aadd(aDados3,{TMP3->ZZT_SOLIC,TMP3->COUNT})
    TMP3->(DBSkip())
EndDo

TMP3->(dbCloseArea())

//INICIALIZAÇÃO PARA OBJETO FWMSPRINTER
aAdd(aDevice,"DISCO") // 1
aAdd(aDevice,"SPOOL") // 2
aAdd(aDevice,"EMAIL") // 3
aAdd(aDevice,"EXCEL") // 4
aAdd(aDevice,"HTML" ) // 5
aAdd(aDevice,"PDF"  ) // 6

nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
oSetup := FWPrintSetup():New( nFlags , cFilePrint )

oSetup:SetPropert(PD_PRINTTYPE   , IMP_PDF)
oSetup:SetPropert(PD_ORIENTATION , nOrientation)
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
oSetup:SetPropert(PD_PAPERSIZE   , 2)

lAdjustToLegacy := .F.
lDisableSetup   := .T.
lViewPDF        := .T.
lPdfAsPng       := .T.

oPrinter := FWMSPrinter():New( cFilePrint ,IMP_PDF , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )
oPrinter:cPathPDF  := GetTempPath()
oPrinter:SetLandscape() //Paisagem

nCopias := 1

For i:=1 to nCopias

    
    oPrinter:StartPage() // Inicia uma nova pagina

        nLin := 050
        nCol := 345

        //Cabeçalho
        oPrinter:SayBitmap( 020 , 020 ,_cLogo,nLLogo,nALogo) //Linha, Coluna, Largura, Altura
        oPrinter:Say( nLin , nCol , "RESULTADOS TI KLL - ATENDIMENTOS", oFont25n )

        nLin := nLin + 035
        nCol := 020
        oPrinter:Say( nLin , nCol , "Relatório emitido em: " + DTOC(DATE()) + " " +TIME() , oFont12n )
        nLin := nLin + 10
        oPrinter:Say( nLin , nCol , "Resultado de " + MesExtenso(val(MV_PAR01)) + " - " + MV_PAR02 , oFont12n )

        nLin := nLin + 25
        nLinIni := nLin
        
        //Resultado Geral
        oPrinter:Say( nLin , nCol , "CONSOLIDADO GERAL " , oFont14n )
        nLin := nLin + 15

        //Cabeçalho
        oPrinter:Say( nLin , nCol , "STATUS" , oFont08 )
        nCol := nCol + 100
        oPrinter:Say( nLin , nCol , "QUANT" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "PERCENTUAL" , oFont08 )
        nCol := 020
        nLin := nLin + 15

        For i:=1 to len(aDados0)

            oPrinter:Say( nLin , nCol , xBuscaD(aDados0[i,1]) , oFont08 )
            nCol := nCol + 100
            oPrinter:Say( nLin , nCol , TRANSFORM(aDados0[i,2], "@E 999999") , oFont08 )
            nCol := nCol + 30
            oPrinter:Say( nLin , nCol , TRANSFORM(aDados0[i,3], "@E 999.99") + "%" , oFont08 )

            nLin := nLin + 8
            nCol := 020

        Next i

        if len(aDados0) < 16
            nLin := nLin + (8 * (16-len(aDados0)))
        endif
        oPrinter:Say( nLin , nCol , "Efetividade: " + TRANSFORM(_nEfeti0, "@E 999.99") + "%" , oFont08 )
        nLin := nLin + 8
        oPrinter:Say( nLin , nCol , "Total Geral: " + TRANSFORM(_nTotal0, "@E 999999") , oFont08 )
        nLin := nLin + 18

        nLinFim := nLin

        //RESULTADO MES ATUAL
        nLin := nLinIni
        nCol := 300

        //Resultado Geral
        oPrinter:Say( nLin , nCol , UPPER(MesExtenso(val(MV_PAR01))) + " - " + MV_PAR02, oFont14n )
        nLin := nLin + 15

        //Cabeçalho
        oPrinter:Say( nLin , nCol , "STATUS" , oFont08 )
        nCol := nCol + 100
        oPrinter:Say( nLin , nCol , "QUANT" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "PERCENTUAL" , oFont08 )
        nCol := 300
        nLin := nLin + 15

        For i:=1 to len(aDados1)

            oPrinter:Say( nLin , nCol , xBuscaD(aDados1[i,1]) , oFont08 )
            nCol := nCol + 100
            oPrinter:Say( nLin , nCol , TRANSFORM(aDados1[i,2], "@E 999999") , oFont08 )
            nCol := nCol + 30
            oPrinter:Say( nLin , nCol , TRANSFORM(aDados1[i,3], "@E 999.99") + "%" , oFont08 )

            nLin := nLin + 8
            nCol := 300

        Next i

        if len(aDados1) < 16
            nLin := nLin + (8 * (16-len(aDados1)))
        endif
        oPrinter:Say( nLin , nCol , "Efetividade: " + TRANSFORM(_nEfeti1, "@E 999.99") + "%" , oFont08 )
        nLin := nLin + 8
        oPrinter:Say( nLin , nCol , "Total Geral: " + TRANSFORM(_nTGeral1, "@E 999999") , oFont08 )
        nLin := nLin + 18

        //TOP10 USERS
        nLin := nLinIni
        nCol := 600

        //Resultado Geral
        oPrinter:Say( nLin , nCol , "TOP10 - USERS", oFont14n )
        nLin := nLin + 15

        //Cabeçalho
        oPrinter:Say( nLin , nCol , "STATUS" , oFont08 )
        nCol := nCol + 100
        oPrinter:Say( nLin , nCol , "QUANT" , oFont08 )
        nCol := 600
        nLin := nLin + 15

        For i:=1 to len(aDados3)

            oPrinter:Say( nLin , nCol , aDados3[i,1] , oFont08 )
            nCol := nCol + 100
            oPrinter:Say( nLin , nCol , TRANSFORM(aDados3[i,2], "@E 999999") , oFont08 )

            nLin := nLin + 8
            nCol := 600

        Next i


        //Resultado do Ano Corrente
        nLin := nLinFim + 40
        nCol := 035

        oPrinter:Say( nLin , nCol , "ANO " + MV_PAR02, oFont14n )
        nLinIni := nLin
        nLin := nLin + 15

        //Cabeçalho
        oPrinter:Say( nLin , nCol , "STATUS" , oFont08 )
        nCol := nCol + 100
        oPrinter:Say( nLin , nCol , "JAN" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "FEV" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "MAR" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "ABR" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "MAI" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "JUN" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "JUL" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "AGO" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "SET" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "OUT" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "NOV" , oFont08 )
        nCol := nCol + 30
        oPrinter:Say( nLin , nCol , "DEZ" , oFont08 )
        nCol := nCol + 30
        
        nLin := nLin + 15
        nCol := 020

        For i:=1 to len(aDados2)

            if i < len(aDados2)

                oPrinter:Say( nLin , nCol , xBuscaD(aDados2[i,1]) , oFont08 )
                nCol := nCol + 100
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,2], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,3], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,4], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,5], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,6], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,7], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,8], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,9], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,10], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,11], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,12], "@E 999999") , oFont08 )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,13], "@E 999999") , oFont08 )

                nLin := nLin + 8
                nCol := 020

            else
                
                nLin := nLin + 5 
                oPrinter:Say( nLin , nCol , "EFETIVIDADE (%)" , oFont08N )
                nCol := nCol + 100
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,2], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,3], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,4], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,5], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,6], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,7], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,8], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,9], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,10], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,11], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,12], "@E 999.99") , oFont08N )
                nCol := nCol + 30
                oPrinter:Say( nLin , nCol , TRANSFORM(aDados2[i,13], "@E 999.99") , oFont08N )
            
            endif

        Next i


        //Observações
        nLin := nLinIni
        nCol := 550

        oPrinter:Say( nLin , nCol , "OBSERVAÇÕES", oFont14n )
        nLin := nLin + 15

        _cObs := "1. Implementação SysAid - Brasil: 01/06/2021" + ENTER
        _cObs += "2. Até o mês 5 (Maio) de 2021 os registros não encontram-se no SysAid. Controle KLL " + ENTER
        _cObs += "3. Meta Mensal TI KLL = 80% de efetividade nos atendimentos " + ENTER
        _cObs += "4. Do total de atendimentos, são descontados: " + ENTER
        _cObs += "  a. Chamados pendentes com o usuário" + ENTER
        _cObs += "  b. Chamados pendentes de aprovação" + ENTER
        _cObs += "  c. Chamados cancelados ou rejeitados" + ENTER
        _cObs += "  d. Chamados em atendimento" + ENTER
        _cObs += "5. Fórmula: (FECHADOS / (TOTAL VÁLIDO)) " + ENTER
        _cObs += "  a. TOTAL VÁLIDO = CANCELADOS - PENDENTES USUÁRIO - PENDENTES APROVAÇÃO - EM ATENDIMENTO" + ENTER

        nMaxC := 50 //para a fonte 8
	    nLind := mlcount(_cObs,nMaxC,,.t.)

        For i:=1 to nLind
            nLin := nLin + 10
            oPrinter:Say(nLin,nCol, memoline(_cObs,nMaxC,i,,.t.) ,oFont08)
        Next i

    oPrinter:EndPage()

Next i

oPrinter:Preview() // Abre preview

FreeObj( oPrinter )
FreeObj( oSetup )
oPrinter	:= Nil
oSetup		:= Nil

Return()


//Busca Descrição
Static Function xBuscaD(cNum)

Local cRet := ""

DO CASE

	CASE "01" $ cNum
		cRet := "NOVO"
	CASE "02" $ cNum
		cRet := "FECHADO"
	CASE "03" $ cNum
		cRet := "EM ANÁLISE"
	CASE "04" $ cNum
		cRet := "REABERTO"
	CASE "05" $ cNum
		cRet := "RESP. USUÁRIO"
	CASE "06" $ cNum
		cRet := "AGUARDA USUÁRIO"
	CASE "07" $ cNum
		cRet := "PAUSADO"
	CASE "08" $ cNum
		cRet := "EM ATENDIMENTO"
	CASE "09" $ cNum
		cRet := "NA FILA"
	CASE "MERGE D" $ cNum
		cRet := "10"
	CASE "MERGE C" $ cNum
		cRet := "11"
	CASE "12" $ cNum 
		cRet := "FECHADO (VIA PHONE)"
	CASE "13" $ cNum
		cRet := "EM ESPERA"
	CASE "14" $ cNum
		cRet := "REJEITADO"
	CASE "15" $ cNum
		cRet := "EM APROVAÇÃO"
	OTHERWISE
		cRet := "OUTROS"

ENDCASE

Return cRet
