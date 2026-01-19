#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#DEFINE          cEol         CHR(13)+CHR(10)
#DEFINE          cSep         ";"

/*/
============================================================================================================================================================
============================================================================================================================================================
=====================================================================================================================================================ù¬ª====
======Programa  == MDGPEM99 == Autor == Adilson Silva      == Data == 11/02/2019   ======
=====================================================================================================================================================ù¬π====
======Descricao == Modelo Para Integracao do Protheus com Excel.               ======
======          == Gera um Arquivo no Formato XML que Deve Ser Aberto no Excel ======
=====================================================================================================================================================ù¬π====
======Uso       == MP12                                                        ======
=====================================================================================================================================================ù¬º====
============================================================================================================================================================
============================================================================================================================================================
/*/

User Function DADOSFUNC()   // U_DADOSFUNC()

 Local bProcesso := {|oSelf| fProcessa( oSelf )}

 Private cCadastro  := "Integracao Excel"
 Private cPerg       := "DADOSFUNC "
 Private cStartPath := GetSrvProfString("StartPath","")
 Private cDescricao

// fAsrPerg()
 Pergunte(cPerg,.F.)

 cDescricao := "Rotina para Demonstrar Integracao do Protheus com Excel. " + Chr(13) + Chr(10)

 tNewProcess():New( "SRA" , cCadastro , bProcesso , cDescricao , cPerg,,,,,.T.,.F. )    

Return

/*/
==========================================================================================================================================================
==========================================================================================================================================================
===================================================================================================================================================ù¬ª====
======Funcao    == RUNCONT  == Autor == AP5 IDE            == Data ==  28/12/04   ======
===================================================================================================================================================ù¬π====
======Descricaoo == Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  ======
======          == monta a janela com a regua de processamento.               ======
===================================================================================================================================================ù¬π====
======Uso       == Programa principal                                         ======
===================================================================================================================================================ù¬º====
==========================================================================================================================================================
==========================================================================================================================================================
/*/

Static Function fProcessa( oSelf )

Local cTitulo     := "Integracao com Excel"
Local bIntegra    := { || MsgMeter( {|oMeter,oText,oDlg,lEnd| U_fMakeXml(aXmlCabec, aXmlDetail, .T., , , oMeter, oText, oDlg, @lEnd) },"Integrando Planilha ao Excel...",cTitulo,.T.)}
Local lSetCentury := __SetCentury( "on" )
//Local cMesAno     := StrZero(Month(dDataBase),2) + "/" + StrZero(Year(dDataBase),4)
Local nTotReg     := 0
Local aAfast      := {}


// Variaveis para Uso no Excel
Private aXmlCabec  := {}
Private aXmlDetail := {}

Private cFilDe, cFilAte
Private cMatDe, cMatAte
Private cSituac, cCateg

Pergunte(cPerg,.F.)
 cFilDe   := mv_par01
 cFilAte  := mv_par02
 cMatDe   := mv_par03
 cMatAte  := mv_par04
 cSituac  := U_fSqlIN(mv_par05,1)      // U_fSqlIN(StrTran(mv_par07,"D","*"),1)
 cCateg   := U_fSqlIN(mv_par06,1)


RCM->(dbSetOrder( 1 ))   // RCM_FILIAL+RCM_TIPO
SRA->(dbSetOrder( 1 ))   // RA_FILIAL+RA_MAT

Aadd(aXmlCabec,{ "FILIAL", "00" })                        // 01 - 
Aadd(aXmlCabec,{ "MATRICULA", "000000" })                 // 02 - 
Aadd(aXmlCabec,{ "NOME", "" })                            // 03 - 
Aadd(aXmlCabec,{ "NACIONALIDADE", "" })                   // 04 - 
Aadd(aXmlCabec,{ "CPF", "00000000000" })                  // 05 - 
Aadd(aXmlCabec,{ "PIS", "" })                             // 06 - 
Aadd(aXmlCabec,{ "RG", "" })                              // 07 - 
Aadd(aXmlCabec,{ "SEXO", "" })                            // 08 - 
Aadd(aXmlCabec,{ "MAE", "" })                             // 09 - 
Aadd(aXmlCabec,{ "PAI", "" })                             // 10 - 
Aadd(aXmlCabec,{ "ESTADO CIVIL", "" })                    // 11 - 
Aadd(aXmlCabec,{ "DEFIC.FISICO", "" })                    // 12 - 
Aadd(aXmlCabec,{ "TIPO DEFIC.", "" })                     // 13 - 
Aadd(aXmlCabec,{ "ENDERECO", "" })                        // 14 - 
Aadd(aXmlCabec,{ "NUMERO", "" })                          // 15 - 
Aadd(aXmlCabec,{ "BAIRRO", "" })                          // 16 - 
Aadd(aXmlCabec,{ "COD.MUNICIPIO", "00000" })              // 17 - 
Aadd(aXmlCabec,{ "NM.MUNICIPIO", "" })                    // 18 - 
Aadd(aXmlCabec,{ "MUNICIPIO", "" })                       // 19 - 
Aadd(aXmlCabec,{ "ESTADO", "" })                          // 20 - 
Aadd(aXmlCabec,{ "CEP", "00000-000" })                    // 21 - 
Aadd(aXmlCabec,{ "NASCIMENTO",  })                        // 22 - 
Aadd(aXmlCabec,{ "BCO.AG.D.SAL", "" })                    // 23 - 
Aadd(aXmlCabec,{ "CTA.DEP.SAL", "" })                     // 24 - 
Aadd(aXmlCabec,{ "HRS.MENSAIS", "" })                     // 25 - 
Aadd(aXmlCabec,{ "HRS.SEMANAIS", "" })                    // 26 - 
Aadd(aXmlCabec,{ "C.SINDICATO", "00" })                   // 27 - 
Aadd(aXmlCabec,{ "CAT.FUNC", "" })                        // 28 - 
Aadd(aXmlCabec,{ "TIPO PGTO.", "" })                      // 29 - 
Aadd(aXmlCabec,{ "SALARIO", "" })                         // 30 - 
Aadd(aXmlCabec,{ "HRS.PERIC", "" })                       // 31 - 
Aadd(aXmlCabec,{ "CATEG.SEFIP", "00" })                   // 32 - 
Aadd(aXmlCabec,{ "TP.CONT.TRAB", "" })                    // 33 - 
Aadd(aXmlCabec,{ "FUNCAO", "0000" })                      // 34 - 
Aadd(aXmlCabec,{ "DESC.FUNCAO", "" })                     // 35 - 
Aadd(aXmlCabec,{ "CC", "00000" })                         // 36 - 
Aadd(aXmlCabec,{ "DESCRICAO CC", "" })                    // 37 - 
Aadd(aXmlCabec,{ "IC", "" })                              // 38 - 
Aadd(aXmlCabec,{ "DESCRICAO IC", "" })                    // 39 - 
Aadd(aXmlCabec,{ "CLVL", "" })                            // 40 - 
Aadd(aXmlCabec,{ "DESCRICAO CLVL", "" })                  // 41 - 
Aadd(aXmlCabec,{ "ADMISSAO", "" })                        // 42 - 
Aadd(aXmlCabec,{ "DEMISSAO", "" })                        // 43 - 
Aadd(aXmlCabec,{ "MOT.DESL", "00" })                      // 44 - 
Aadd(aXmlCabec,{ "DESLIGAMENTO", "" })                    // 45 - 
Aadd(aXmlCabec,{ "SIT.FOLHA", "" })                       // 46 - 
Aadd(aXmlCabec,{ "TURNO", "000" })                        // 47 - 
Aadd(aXmlCabec,{ "DESCRICAO", "" })                       // 48 - 
Aadd(aXmlCabec,{ "EMAIL", "" })                           // 49 - 
Aadd(aXmlCabec,{ "REGRA APONTAMENTO", "00" })             // 50 - 
Aadd(aXmlCabec,{ "PLANO DE SAUDE", "000" })               // 51 - 
Aadd(aXmlCabec,{ "UF DO RG", "" })                        // 52 - 
Aadd(aXmlCabec,{ "CD.INST.RAIS", "00" })                  // 53 - 
Aadd(aXmlCabec,{ "DT.VENC.ESTABILIDADE", "" })            // 54 - 
Aadd(aXmlCabec,{ "CONT.SINDICAL", "" })                   // 55 - 
Aadd(aXmlCabec,{ "DESC.CONT.SINDICAL", "" })              // 56 - 
Aadd(aXmlCabec,{ "VENC.EXAME.MEDICO", "" })               // 57 - 
Aadd(aXmlCabec,{ "COD.DEPARTAMENTO", "000" })             // 58 - 
Aadd(aXmlCabec,{ "DEPARTAMENTO", "" })                    // 59 - 
Aadd(aXmlCabec,{ "COD.PROCESSO", "00000" })               // 60 - 
Aadd(aXmlCabec,{ "NUM.CRACHA", "" })                      // 61 - 
Aadd(aXmlCabec,{ "CONTR.CONFEDERATIVO", "" })             // 62 - 
Aadd(aXmlCabec,{ "MENSALIDADE SINDICAL", "" })            // 63 - 
Aadd(aXmlCabec,{ "CONTRIB. ASSISTENCIAL", "" })           // 64 - 
Aadd(aXmlCabec,{ "% DE ADIANTAMENTO", "" })               // 65 - 
Aadd(aXmlCabec,{ "VINCULO EMPREGATICIO", "" })            // 66 - 
Aadd(aXmlCabec,{ "POSSUI PERICULOSIDADE?", "" })          // 67 - 
Aadd(aXmlCabec,{ "C.B.O.", "00000" })                     // 68 - 
Aadd(aXmlCabec,{ "C.B.O. 2002", "000000" })               // 69 - 
Aadd(aXmlCabec,{ "CATEGORIA E-SOCIAL", "" })              // 70 - 
Aadd(aXmlCabec,{ "DT.TERMINO CONTRATO", "" })             // 71 - 
Aadd(aXmlCabec,{ "CART.PROFIS.", "" })                    // 72 - 
Aadd(aXmlCabec,{ "SERIE CART.", "" })                     // 73 - 
Aadd(aXmlCabec,{ "DIRETOR", "" })                         // 74 - 
Aadd(aXmlCabec,{ "GERENTE GERAL", "" })                   // 75 - 
Aadd(aXmlCabec,{ "GERENTE", "" })                         // 76 - 
Aadd(aXmlCabec,{ "COORDENADOR", "" })                     // 77 - 
Aadd(aXmlCabec,{ "SUPERVISOR", "" })                      // 78 - 
Aadd(aXmlCabec,{ "DATA DEMISSAO - ONDACOM", "" })         // 79 - 
Aadd(aXmlCabec,{ "DESCRICAO MOTIVO DESLIGAMENTO", "" })   // 80 - 
Aadd(aXmlCabec,{ "DESC. AFASTAMENTO", "" })               // 81 - 
Aadd(aXmlCabec,{ "DATA INICIO AFAST.", "" })              // 82 - 
Aadd(aXmlCabec,{ "DATA FIM AFAST.", "" })                 // 83 - 


// Monta Query Principal
MsAguarde( {|| fMtaQuery()}, "Processando...", "Selecionado Registros no Banco de Dados..." )

dbSelectArea( "WSRA" )
Count To nTotReg
If nTotReg <= 0
   Aviso("ATENCAO","Nao Existem Dados para Este Processamento...",{"Sair"})
   WSRA->(dbCloseArea())
   Return
EndIf
dbGoTop()
oSelf:SetRegua1( nTotReg )
Do While !Eof()
//   WSRA->(dbGoTo( WSRA->RA_RECNO ))
   oSelf:IncRegua1( WSRA->(RA_FILIAL + " - " + RA_MAT + " - " + RA_NOMECMP) )
   If oSelf:lEnd 
      Exit
   EndIf
 
   aAfast := fDetAfast()


   dbSelectArea( "WSRA" )


   Aadd(aXmlDetail,{ WSRA->RA_FILIAL,     ; // 01 - 
                     WSRA->RA_MAT,      ; // 02 - 
                     RA_NOMECMP,         ; // 03 - 
                     RA_NACIONA,        ; // 04 - 
                     RA_CIC,             ; // 05 
                     RA_PIS,             ; // 06
                     RA_RG,           ; //07 
                     RA_SEXO,          ; //08
                     RA_MAE,          ; //09 
                     RA_PAI,          ; //10 
                     RA_ESTCIVI,       ; //11 
                     RA_DEFIFIS,       ; //12
                     RA_TPDEFFI,       ; //13
                     RA_ENDEREC,       ; //14
                     RA_LOGRNUM,       ; //15
                     RA_BAIRRO,          ; //16
                     RA_CODMUN,          ; //17
                     CC2_MUN,          ; //18
                     RA_MUNICIP,       ; //19
                     RA_ESTADO,          ; //20
                     RA_CEP,          ;//21
                     RA_NASC,          ;//22
                     RA_BCDEPSA,       ;//23
                     RA_CTDEPSA,       ;//24
                     RA_HRSMES,        ;//25
                     RA_HRSEMAN,       ;//26
                     RA_SINDICA,       ;//27
                     RA_CATFUNC,       ;//28
                     RA_TIPOPGT,       ;//29
                     RA_SALARIO,       ;//30
                     RA_PERICUL,       ;//31
                     RA_CATEG,          ;//32
                     RA_TPCONTR,       ;//33
                     RA_CODFUNC,       ;//34
                     FDESC("SRJ", RA_CODFUNC, "RJ_DESC" , , RA_FILIAL , NIL , .F.),          ;//35
                     RA_CC,             ;//36
                     FDESC("CTT", RA_CC, "CTT_DESC01" ),            ;//37
                     RA_ITEM,          ;//38
                     FDESC("CTD", RA_ITEM, "CTD_DESC01" ),         ;//39
                     RA_CLVL,          ;//40
                     FDESC("CTH", RA_CLVL, "CTH_DESC01"),          ;//41
                     RA_ADMISSA,       ;//42
                     RA_DEMISSA,       ;//43
                     RA_RESCRAI,       ;//44
                     FDESC("SX5", "27"+RA_RESCRAI, "X5_DESCRI") ,          ;//45
                     RA_SITFOLH,       ;//46
                     RA_TNOTRAB,          ;//47
                     FDESC("SR6", RA_TNOTRAB, "R6_DESC"),         ;// 48
                     RA_EMAIL,          ;//49
                     RA_REGRA,          ;//50
                     RHK_PLANO,          ;//51
                     RA_RGUF,          ;//52
                     FDESC("SX5", "26"+RA_GRINRAI, "X5_DESCRI") ,       ;// 53
                     RA_DTVTEST,       ;//54
                     RA_PGCTSIN,       ;// 55
                     CONT_SINDICAL,       ;//56
                     RA_EXAMEDI,       ;//57
                     RA_DEPTO,       ;//58
                     fDesc("SQB",RA_DEPTO,"QB_DESCRIC") ,       ;// 59
                     RA_PROCES,          ;//60
                     RA_CRACHA,          ;//61
                     RA_CONFED,          ;//62
                     RA_MENSIND,       ;//63
                     RA_ASSIST,          ;//64
                     RA_PERCADT,       ;//65
                     RA_VIEMRAI,       ;//66
                     RA_ADCPERI,       ;//67
                     RA_CBO,          ;//68
                     fDesc("SRJ",RA_CODFUNC,"RJ_CODCBO") ,          ;//69
                     RA_CATEFD,          ;//70
                     RA_DTFIMCT,       ;//71
                     RA_NUMCP,          ;//72
                     RA_SERCP,          ;//73
                     RA_XDIR,       ;//74
                     RA_XGERGER,       ;//75
                     RA_XGERENT,       ;//76
                     RA_XCOORD,       ;//77
                     RA_XSUPERV,       ;//78
                     RA_XDTDEMI,       ;//79
                     SUBS(FDESC("RCC", "S043        0"+RA_XMTDEM2 , "RCC_CONTEU"), 3, 30), ; // 80
                     aAfast[4], ; //81
                     aAfast[1], ; //82
                     aAfast[2]    } )       //83




   dbSelectArea( "WSRA" )
   dbSkip()
EndDo
WSRA->(dbCloseArea())  
If Len( aXmlDetail ) > 0
   Eval( bIntegra )
EndIf

If !lSetCentury
   __SetCentury( "off" )
EndIf

Return

/*
==========================================================================================================================================================
==========================================================================================================================================================
===================================================================================================================================================ù¬ª====
======Programa  ==MDGPEM99  ==Autor  ==Microsiga           == Data ==  04/26/07   ======
===================================================================================================================================================ù¬π====
======Desc.     ==                                                            ======
======          ==                                                            ======
===================================================================================================================================================ù¬π====
======Uso       == MP8                                                        ======
===================================================================================================================================================ù¬º====
==========================================================================================================================================================
========================================================================================================================================================== */
Static Function fMtaQuery()
lOCAL cOrdenar := "order by 3,4"


 IF (MV_PAR21 == 1 .AND. !"D" $ MV_PAR13) .OR. (MV_PAR21 == 4 .AND. "D" $ MV_PAR13 )
 cCond := "%"+cOrdenar+"%"
ELSEIF MV_PAR21 == 2
 cCond := "%AND (RA_XDTDEMI BETWEEN '"+DTOS(MV_PAR19)+"' AND '"+DTOS(MV_PAR20)+"') "+cOrdenar+"%"
ELSEIF MV_PAR21 == 3 .AND. "D" $ MV_PAR13 
 cCond := "%AND (RA_DEMISSA BETWEEN '"+DTOS(mv_par17)+"' AND '"+DTOS(MV_PAR18)+"')"
 cCond += "AND (RA_XDTDEMI BETWEEN '"+DTOS(MV_PAR19)+"' AND '"+DTOS(MV_PAR20)+"') "+cOrdenar+"%"
else
 cCond := "%"+cOrdenar+"%"    
ENDIF
   
BEGINSQL ALIAS "WSRA"
%noparser% 
SELECT RA_RGUF, RA_REGRA, RA_FILIAL, RA_MAT, RA_NOMECMP,
RA_NACIONA, RA_CIC, RA_PIS, RA_RG,
CASE  
WHEN RA_SEXO = 'M' THEN 'MASCULINO'   
WHEN RA_SEXO = 'F' THEN 'FEMININO' ELSE '' END AS RA_SEXO, 
CASE
WHEN RA_DEFIFIS = '1' THEN 'SIM' ELSE 'NAO' END AS RA_DEFIFIS,
CASE 
WHEN RA_TPDEFFI = '1' THEN 'FISICA'
WHEN RA_TPDEFFI = '2' THEN 'AUDITIVA'
WHEN RA_TPDEFFI = '3' THEN 'VISUAL'
WHEN RA_TPDEFFI = '4' THEN 'INTELECTUAL'
WHEN RA_TPDEFFI = '5' THEN 'MULTIPLA'
WHEN RA_TPDEFFI = '6' THEN 'REABILITADO' ELSE '' END AS RA_TPDEFFI,

RA_MAE, RA_PAI , RA_ESTCIVI, RA_ENDEREC, RA_LOGRNUM, RA_BAIRRO, RA_CODMUN, CC2_MUN, RA_MUNICIP, RA_ESTADO,
RA_CEP, RA_NASC, RA_BCDEPSA, RA_CTDEPSA, RA_HRSMES, RA_HRSEMAN, RA_SINDICA, RA_CATFUNC, RA_TIPOPGT, RA_SALARIO,
RA_PERICUL, RA_CATEG,
CASE
WHEN RA_TPCONTR = '1' THEN 'INDETERMINADO'
WHEN RA_TPCONTR = '2' THEN 'DETERMINADO'
WHEN RA_TPCONTR = '3' THEN 'INTERMITENTE' ELSE '' END AS RA_TPCONTR,
RA_CODRET, RA_CODFUNC, RA_CC, RA_ITEM, RA_CLVL, RA_ADMISSA, RA_DEMISSA, RA_XDTDEMI, RA_XMTDEM2,
CASE  
WHEN RA_SITFOLH = ' ' THEN 'NORMAL'  
WHEN RA_SITFOLH = 'A' THEN 'AFASTADO'  
WHEN RA_SITFOLH = 'T' THEN 'TRANSFERIDO' 
WHEN RA_SITFOLH = 'F' THEN 'FERIAS'  
WHEN RA_SITFOLH = 'D' THEN 'DEMITIDO' ELSE '' END AS RA_SITFOLH, 
RA_TNOTRAB, RA_EMAIL, 
RA_GRINRAI, 
RA_DTVTEST, RA_PGCTSIN, RA_RESCRAI, RA_DEPTO,
CASE 
WHEN RA_PGCTSIN = 'D' THEN 'FUNC.ADMITIDO MAS ANTERIOR E DEVE PAGAR IMP.SINDICAL' 
WHEN RA_PGCTSIN = 'N' THEN 'FUNC.NAO PAGA IMPOSTO SINDICAL'  
WHEN RA_PGCTSIN = 'P' THEN 'FUNC.JA PAGOU IMP.SINDICAL NO CORRENTE' 
WHEN RA_PGCTSIN = 'S' THEN 'FUNC.PAGA IMPOSTO SINDICAL' 
WHEN RA_PGCTSIN = 'T' THEN 'FUNC.PAGA IMP.SINDICAL POREM SO 1 MES APOS ADMISSAO' 
END AS 'CONT_SINDICAL',
RA_EXAMEDI,  
RA_PROCES,RA_CRACHA, RA_TNOTRAB,
CASE 
WHEN RA_CONFED = '1' THEN 'SIM' 
WHEN RA_CONFED = '' THEN 'VAZIO' ELSE 'NAO' END AS RA_CONFED, 
CASE 
WHEN RA_ASSIST = '1' THEN 'SIM' 
WHEN RA_ASSIST = '' THEN 'VAZIO' ELSE 'NAO' END AS RA_ASSIST, 
CASE 
WHEN RA_MENSIND = '1' THEN 'SIM' 
WHEN RA_MENSIND = '' THEN 'VAZIO' ELSE 'NAO' END AS RA_MENSIND, 
RA_PERCADT,RA_VIEMRAI, 
CASE 
WHEN RA_ADCPERI = '1' THEN 'NAO' 
WHEN RA_ADCPERI = '' THEN 'VAZIO' 
WHEN RA_ADCPERI = '2' THEN 'SIM' ELSE '' END AS RA_ADCPERI, 
RA_CBO,RA_CATEFD, 
RA_DTFIMCT,RA_ADCCONF,RA_NUMCP,RA_SERCP,RA_XGERENT,RA_XCOORD,RA_XSUPERV,RA_XDIR,RA_XGERGER,
RHK_PLANO 

FROM %table:SRA% AS RA 
//LEFT JOIN %table:SRJ% AS RJ  ON RJ_FILIAL = RA_FILIAL AND RJ_FUNCAO = RA_CODFUNC AND RJ.D_E_L_E_T_ = ''  
//LEFT JOIN %table:SRJ% AS RJ  ON RJ_FUNCAO = RA_CODFUNC AND RJ.D_E_L_E_T_ = ''  
LEFT JOIN %table:CC2% AS CC2 ON CC2_CODMUN = RA_CODMUN AND CC2_EST = RA_ESTADO AND CC2.D_E_L_E_T_ = '' 
//LEFT JOIN %table:SX5% AS X5  ON RA_RESCRAI = X5.X5_CHAVE AND X5.X5_TABELA = '27' AND X5.D_E_L_E_T_ = ''
LEFT JOIN %table:RHK% AS RHK ON '01'+RHK.RHK_FILIAL+RHK.RHK_MAT+RHK.RHK_TPFORN = '01'+RA.RA_FILIAL+RA.RA_MAT+"1" AND RHK.D_E_L_E_T_ = ''  
//LEFT JOIN %table:SR6% AS R6  ON R6_TURNO = RA_TNOTRAB AND R6.D_E_L_E_T_ = '' 

WHERE RA.%notDel%  
 AND (RA_FILIAL BETWEEN    %exp:MV_PAR01% AND %exp:MV_PAR02%)   
 AND (RA_MAT BETWEEN       %exp:MV_PAR03% AND %exp:MV_PAR04%)   
 AND (RA_CC BETWEEN       %exp:MV_PAR05% AND %exp:MV_PAR06%)   
 AND (RA_ITEM BETWEEN        %exp:MV_PAR07% AND %exp:MV_PAR08%)   
 AND (RA_CODFUNC BETWEEN    %exp:MV_PAR09% AND %exp:MV_PAR10%)   
 AND (RA_NOMECMP BETWEEN    %exp:MV_PAR11% AND %exp:MV_PAR12%)   
 AND RA_SITFOLH IN (%exp:SUBSTR(MV_PAR13,1,1)%,%exp:SUBSTR(MV_PAR13,2,1)%,%exp:SUBSTR(MV_PAR13,3,1)%,%exp:SUBSTR(MV_PAR13,4,1)%,%exp:SUBSTR(MV_PAR13,5,1)%)  
 AND RA_CATFUNC IN (%exp:SUBSTR(MV_PAR14,1,1)%,%exp:SUBSTR(MV_PAR14,2,1)%,%exp:SUBSTR(MV_PAR14,3,1)%,%exp:SUBSTR(MV_PAR14,4,1)%,%exp:SUBSTR(MV_PAR14,5,1)%,%exp:SUBSTR(MV_PAR14,6,1)%,%exp:SUBSTR(MV_PAR14,7,1)%,%exp:SUBSTR(MV_PAR14,8,1)%,%exp:SUBSTR(MV_PAR14,9,1)%,%exp:SUBSTR(MV_PAR14,10,1)%,%exp:SUBSTR(MV_PAR14,11,1)%,%exp:SUBSTR(MV_PAR14,12,1)%,%exp:SUBSTR(MV_PAR14,13,1)%,%exp:SUBSTR(MV_PAR14,14,1)%,%exp:SUBSTR(MV_PAR14,15,1)%)
 AND (RA_ADMISSA BETWEEN    %exp:DTOS(MV_PAR15)% AND %exp:DTOS(MV_PAR16)%)   
  %exp:cCond%  
ENDSQL

TCSETFIELD( "WSRA", "RA_NASC"   , "D", 08, 0 )
TCSETFIELD( "WSRA", "RA_ADMISSA", "D", 08, 0 )
TCSETFIELD( "WSRA", "RA_DEMISSA", "D", 08, 0 )
TCSETFIELD( "WSRA", "RA_DTFIMCT" , "D", 08, 0 )
TCSETFIELD( "WSRA", "RA_XDTDEMI" , "D", 08, 0 )


Return


Static Function fDetAfast()

SRA->(DBSEEK (WSRA->RA_FILIAL+WSRA->RA_MAT))

Local aOldAtu := GETAREA()
Local dDtIni  := Stod(MesAno(dDataBase) + "01")
Local dDtFim  := dDataBase
Local aTemp   := {}
Local aRet    := {Ctod(""), Ctod(""), "", ""}   // 1=Inicio Afastamento - 2=TÈrmino Afastamento - 3=CÛdigo Afastamento - 4=DescriÁ„o Afastamento

fRetAfas( dDtIni, dDtFim,,,,, @aTemp )

If Len(aTemp) > 0
   RCM->(dbSeek( xFilial("RCM",WSRA->RA_FILIAL) + aTemp[Len(aTemp),13]))
   aRet[1] := aTemp[Len(aTemp),03]
   aRet[2] := aTemp[Len(aTemp),04]
   aRet[3] := aTemp[Len(aTemp),13]
   aRet[4] := Alltrim(RCM->RCM_DESCRI)
EndIf

RESTAREA( aOldAtu )

Return( aClone(aRet) )

/*
==========================================================================================================================================================
==========================================================================================================================================================
===================================================================================================================================================ù¬ª====
======Programa  ==fAsrPerg  ==Autor  ==Microsiga           == Data ==  11/21/02   ======
===================================================================================================================================================ù¬π====
======Desc.     == Perguntas do Sistema.                                      ======
======          ==                                                            ======
===================================================================================================================================================ù¬π====
======Uso       == AP6                                                        ======
===================================================================================================================================================ù¬º====
==========================================================================================================================================================
========================================================================================================================================================== */
Static Function fAsrPerg()

Local aRegs := {}
Local Fi    := FWSizeFilial()

 aAdd(aRegs,{ cPerg,'01','Filial De ?              ','','','mv_ch1','C',Fi,0,0,'G','           ','mv_par01','               ','','','','','            ','','','','','           ','','','','','            ','','','','','           ','','','','SM0   ','' })
 aAdd(aRegs,{ cPerg,'02','Filial Ate ?             ','','','mv_ch2','C',Fi,0,0,'G','NaoVazio   ','mv_par02','               ','','','','','            ','','','','','           ','','','','','            ','','','','','           ','','','','SM0   ','' })
 aAdd(aRegs,{ cPerg,'03','Matricula De ?           ','','','mv_ch3','C',06,0,0,'G','           ','mv_par03','               ','','','','','            ','','','','','           ','','','','','            ','','','','','           ','','','','SRA   ','' })
 aAdd(aRegs,{ cPerg,'04','Matricula Ate ?          ','','','mv_ch4','C',06,0,0,'G','NaoVazio   ','mv_par04','               ','','','','','            ','','','','','           ','','','','','            ','','','','','           ','','','','SRA   ','' })
 aAdd(aRegs,{ cPerg,'05','Situacoes ?              ','','','mv_ch5','C',05,0,0,'G','fSituacao  ','mv_par05','               ','','','','','            ','','','','','           ','','','','','            ','','','','','           ','','','','      ','' })
 aAdd(aRegs,{ cPerg,'06','Categorias ?             ','','','mv_ch6','C',12,0,0,'G','fCategoria ','mv_par06','               ','','','','','            ','','','','','           ','','','','','            ','','','','','           ','','','','      ','' })

U_fValidPerg(aRegs,cPerg)

Return
