#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE  cEol  Chr(13)+Chr(10)

/*
##################################################################################
##Programa    # BNGPER53        |Autor  | Adilson Silva      |Data | 18/08/2025 ##
##################################################################################
##Desc.       # Relatorio de Valores dos Pedidos de Compras Efetivados          ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPER53()  // U_BNGPER53()

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio com "
Local cDesc2         := "o cadastro das verbas informadas nos parametros."
Local Titulo         := "Valores dos Pedidos dos Benefícios"
Local nLin           := 80
Local Cabec1         := " FI  MATRIC  NOME                            CAT  ----- AFASTAMENTO -----  DIAS  -- DIAS A PAGAR --  --- DIAS PAGOS --- SALDO PAGAR"
Local Cabec2         := "                                                                                 SISTEMA  RELATORIO  SISTEMA  RELATORIO "

Private aOrd         := { "Matricula" , "Nome" }
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private Limite       := 132
Private Tamanho      := "M"
Private nomeprog     := "BNGPER53"
Private nTipo        := 15
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPict        := ""
Private imprime      := .T.
Private cPerg        := "BNGPER53"
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "BNGPER53"
Private cString      := "SRA"

fAsrPerg()
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,,.F.,aOrd,.T.,Tamanho,,.T.)
If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*
##################################################################################
##Programa    # RUNREPORT       |Autor  | Adilson Silva      |Data | 08/04/2022 ##
##################################################################################
##Desc.       # Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS      ##
##            # monta a janela com a regua de processamento                     ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local bIntegra  := { || MsgMeter( {|oMeter,oText,oDlg,lEnd| U_fMakeXml(aXmlCabec, aXmlDetail, .T., , , oMeter, oText, oDlg, @lEnd, , , ) },"Integrando Planilha ao Excel...","Aguarde",.T.)}
Local lCentury  := __SetCentury( "on" )
Local nTotReg   := 0

// Variaveis para Uso no Excel
Private aXmlCabec  := {}
Private aXmlDetail := {}

Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cCateg, cNumPed
Private cTipoBen

Pergunte(cPerg,.F.)
 cFilDe   := mv_par01
 cFilAte  := mv_par02
 cMatDe   := mv_par03
 cMatAte  := mv_par04
 cCateg   := U_fSqlIN(mv_par05,1)
 cNumPed  := mv_par06
 cTipoBen := Str(mv_par07,1)      // 1=Vale Transporte - 2=Vale Combustível - 3=Vale Refeição - 4=Vale Alimentação

SRA->(dbSetOrder( 1 ))     // RA_FILIAL+RA_MAT+RA_NOME
ZVC->(dbSetOrder( 1 ))     // 

// Cabecalho da Planilha
fCabec()

// Monta Query Principal
MsAguarde( {|| fMtaQuery( @nTotReg )}, "Aguarde", "Selecionando Registros no Servidor... Aguarde!" )

dbSelectArea( "WZVC" )
dbGoTop()
SetRegua( nTotReg )

Do While !Eof()
   SRA->(dbSeek( WZVC->(ZVC_FILIAL + ZVC_MAT) ))
   IncRegua()

   // Alimenta a Planilha do Excel
   Aadd(aXmlDetail,{ WZVC->ZVC_FILIAL,      ; // 01-Filial
                     WZVC->ZVC_MAT,         ; // 02-Matricula
                     WZVC->ZVC_NOME,        ; // 03-Nome
                     WZVC->ZVC_CODIGO,      ; // 04-Código do Benefício
                     WZVC->ZVC_DESC,        ; // 05-Descrição do Benefício
                     WZVC->ZVC_DATARQ,      ; // 06-Período do Cálculo
                     WZVC->ZVC_NUMPED,      ; // 07-Número do Pedido
                     WZVC->ZVC_DIACAL,      ; // 08-Dias Calculados
                     WZVC->ZVC_QDEVAL,      ; // 09-Quantidade Calculada
                     WZVC->ZVC_VLVALE,      ; // 10-Valor Unitário
                     WZVC->ZVC_TTVALE,      ; // 11-Valor Total Calculado
                     WZVC->ZVC_ADIC,        ; // 12-Valor dos Adicionais
                     WZVC->ZVC_DIADIF,      ; // 13-Dias de Diferença
                     WZVC->ZVC_VLDIFE,      ; // 14-Valor das Diferenças
                     WZVC->ZVC_DTPED}       ) // 15-Data do Pedido

   dbSelectArea( "WZVC" )
   dbSkip()
EndDo
WZVC->(dbCloseArea())

If Len(aXmlDetail) > 0
   If Aviso("ATENCAO","Deseja Integrar o Relatório ao Excel?",{"Sim","Nao"}) == 1
      Eval( bIntegra )
   EndIf
   If 1 == 2
      fPrint(Cabec1,Cabec2,Titulo,nLin,aXmlDetail)
   EndIf
EndIf

If !lCentury
   __SetCentury( "off" )
EndIf

Return

/*
##################################################################################
##Programa    # fPrint          |Autor  | Adilson Silva      |Data | 08/04/2022 ##
##################################################################################
##Desc.       # Impressao do Relatorio Geral                                    ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fPrint(Cabec1,Cabec2,Titulo,nLin,aPrint)

Local nX

nLin   := 80

For nX := 1 To Len(aPrint)
    If nLin > 61
       Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
       nLin := 9
    EndIf
    @ nLin,001 PSAY aPrint[nX,01]
    @ nLin,005 PSAY aPrint[nX,02]
    @ nLin,013 PSAY PadR(aPrint[nX,03],30)
    @ nLin,046 PSAY aPrint[nX,04]
    @ nLin,050 PSAY U_fPrintData(aPrint[nX,05])
    @ nLin,063 PSAY U_fPrintData(aPrint[nX,06])
    @ nLin,075 PSAY Str(aPrint[nX,07],4)
    @ nLin,083 PSAY Str(aPrint[nX,08],5)
    @ nLin,092 PSAY Str(aPrint[nX,09],5)
    @ nLin,102 PSAY Str(aPrint[nX,10],6)
    @ nLin,112 PSAY Str(aPrint[nX,11],5)
    @ nLin,123 PSAY Str(aPrint[nX,12],6)
    nLin++
Next nX

//         1         2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//FI  MATRIC  NOME                            CAT  ----- AFASTAMENTO -----  DIAS  -- DIAS A PAGAR --  --- DIAS PAGOS --- SALDO PAGAR
//                                                                                SISTEMA  RELATORIO  SISTEMA  RELATORIO 
//00  000000  123456789012345678901234567890   X   00/00/0000 a 00/00/0000  0000    00000    00000     000000    00000      000000

SET DEVICE TO SCREEN
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
EndIf
MS_FLUSH()

Return

/*
##################################################################################
##Programa    # fCabec          |Autor  | Adilson Silva      |Data | 17/01/2022 ##
##################################################################################
##Desc.       # Monta o Cabecalho do Excel                                      ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fCabec()

Aadd(aXmlCabec,{ "Filial"              , "", "", .T. })     // 01 - Filial
Aadd(aXmlCabec,{ "Matricula"           , "", "", .T. })     // 02 - Matricula
Aadd(aXmlCabec,{ "Nome"                , "", "", .T. })     // 03 - Nome
Aadd(aXmlCabec,{ "Código"              , "", "", .T. })     // 04 - Código do Benefício
Aadd(aXmlCabec,{ "Descrição"           , "", "", .T. })     // 05 - Descrição do Benefício
Aadd(aXmlCabec,{ "Período"             , "", "", .T. })     // 06 - Período do Cálculo
Aadd(aXmlCabec,{ "Número Pedido"       , "", "", .T. })     // 07 - Número do Pedido
Aadd(aXmlCabec,{ "Dias Calculados"     , "", "", .F. })     // 08 - Dias Calculados
Aadd(aXmlCabec,{ "Quantidade Benefício", "", "", .F. })     // 09 - Quantidade Calculada
Aadd(aXmlCabec,{ "Valor Unitário"      , "", "", .F. })     // 10 - Valor Unitário
Aadd(aXmlCabec,{ "Valor Total"         , "", "", .F. })     // 11 - Valor Total Calculado
Aadd(aXmlCabec,{ "Valor Adicionais"    , "", "", .F. })     // 12 - Valor dos Adicionais
Aadd(aXmlCabec,{ "Dias Diferença"      , "", "", .F. })     // 13 - Dias de Diferença
Aadd(aXmlCabec,{ "Valor Diferenças"    , "", "", .F. })     // 14 - Valor das Diferenças
Aadd(aXmlCabec,{ "Data do Pedido"      , "", "", .F. })     // 15 - Data do Pedido

Return

/*
##################################################################################
##Programa    # fMtaQuery       |Autor  | Adilson Silva      |Data | 13/09/2022 ##
##################################################################################
##Desc.       # Monta a Query Principal da Rotina                               ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fMtaQuery( nTotReg )

Local cQuery := ""

cQuery += " SELECT ZVC.ZVC_FILIAL," + cEol
cQuery += "        ZVC.ZVC_MAT," + cEol
cQuery += "        SRA.RA_NOME AS ZVC_NOME," + cEol
cQuery += "        ZVC.ZVC_CODIGO," + cEol
cQuery += "        ZVC.ZVC_DESC," + cEol
cQuery += "        ZVC.ZVC_DATARQ," + cEol
cQuery += "        ZVC.ZVC_NUMPED," + cEol
cQuery += "        ZVC.ZVC_DIACAL," + cEol
cQuery += "        ZVC.ZVC_QDEVAL," + cEol
cQuery += "        ZVC.ZVC_VLVALE," + cEol
cQuery += "        ZVC.ZVC_TTVALE," + cEol
cQuery += "        ZVC.ZVC_ADIC," + cEol
cQuery += "        ZVC.ZVC_DIADIF," + cEol
cQuery += "        ZVC.ZVC_VLDIFE," + cEol
cQuery += "        ZVC.ZVC_DTPED" + cEol
cQuery += " FROM " + RetSqlName( "ZVC" ) + " ZVC" + cEol
cQuery += " LEFT OUTER JOIN " + RetSqlName( "SRA" ) + " SRA ON SRA.RA_FILIAL = ZVC.ZVC_FILIAL AND SRA.RA_MAT = ZVC.ZVC_MAT" + cEol
cQuery += " WHERE ZVC.D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND SRA.D_E_L_E_T_ <> '*'" + cEol
cQuery += "   AND SRA.RA_CATFUNC IN (" + cCateg + ")" + cEol
cQuery += "   AND ZVC.ZVC_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "'" + cEol
cQuery += "   AND ZVC.ZVC_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'" + cEol
cQuery += "   AND ZVC.ZVC_NUMPED = '" + cNumPed + "'" + cEol
cQuery += "   AND ZVC.ZVC_TIPO = '" + cTipoBen + "'" + cEol
cQuery += " ORDER BY ZVC.ZVC_FILIAL, ZVC.ZVC_MAT, ZVC.ZVC_CODIGO" + cEol

cQuery := ChangeQuery( cQuery )
TCQuery cQuery New Alias "WZVC"
TcSetField( "WZVC" , "ZVC_DIACAL" , "N", 03, 0 )
TcSetField( "WZVC" , "ZVC_QDEVAL" , "N", 03, 0 )
TcSetField( "WZVC" , "ZVC_VLVALE" , "N", 12, 2 )
TcSetField( "WZVC" , "ZVC_TTVALE" , "N", 12, 2 )
TcSetField( "WZVC" , "ZVC_ADIC"   , "N", 12, 2 )
TcSetField( "WZVC" , "ZVC_DIADIF" , "N", 03, 0 )
TcSetField( "WZVC" , "ZVC_VLDIFE" , "N", 12, 2 )
TcSetField( "WZVC" , "ZVC_DTPED"  , "D", 08, 0 )

dbSelectArea( "WZVC" )
Count To nTotReg

Return

/*
##################################################################################
##Programa    # fAsrPerg        |Autor  | Adilson Silva      |Data | 08/04/2022 ##
##################################################################################
##            # Perguntas da Rotina                                             ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAsrPerg()

Local Fi    := FWSizeFilial()
Local aRegs := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{cPerg,'01','Filial De ?                   ','','','mv_ch1','C',Fi,0,0,'G','            ','mv_par01','                ','','','','','                ','','','','','               ','','','','','                 ','','','','','               ','','','','XM0   ',''})
aAdd(aRegs,{cPerg,'02','Filial Ate ?                  ','','','mv_ch2','C',Fi,0,0,'G','NaoVazio    ','mv_par02','                ','','','','','                ','','','','','               ','','','','','                 ','','','','','               ','','','','XM0   ',''})
aAdd(aRegs,{cPerg,'03','Matricula De ?                ','','','mv_ch3','C',06,0,0,'G','            ','mv_par03','                ','','','','','                ','','','','','               ','','','','','                 ','','','','','               ','','','','SRA   ',''})
aAdd(aRegs,{cPerg,'04','Matricula Ate ?               ','','','mv_ch4','C',06,0,0,'G','NaoVazio    ','mv_par04','                ','','','','','                ','','','','','               ','','','','','                 ','','','','','               ','','','','SRA   ',''})
aAdd(aRegs,{cPerg,'05','Categorias ?                  ','','','mv_ch5','C',15,0,0,'G','fCategoria  ','mv_par05','                ','','','','','                ','','','','','               ','','','','','                 ','','','','','               ','','','','      ',''})
aAdd(aRegs,{cPerg,'06','Pedido a Reprocessar ?        ','','','mv_ch6','C',12,0,0,'G','            ','mv_par06','                ','','','','','                ','','','','','               ','','','','',''                 ,'','','','','               ','','','','ZVCPED',''})
aAdd(aRegs,{cPerg,'07','Beneficio a Imprimir ?        ','','','mv_ch7','N',01,0,0,'C','            ','mv_par07','Vale Transporte ','','','','','Vale Combustivel','','','','','Vale Refeicao  ','','','','','Vale Alimentacao' ,'','','','','               ','','','','      ',''})
U_fAsrDelSx1( cPerg, "08" )

U_fValidPerg(aRegs,cPerg)

Return
