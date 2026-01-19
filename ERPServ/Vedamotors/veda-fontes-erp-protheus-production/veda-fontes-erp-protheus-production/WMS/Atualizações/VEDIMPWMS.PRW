#include "protheus.ch"

User Function VEDIMPWMS()
*************************
Local cPerg:="VEDIMPWMS"

fAjusteSx1(cPerg)

If Pergunte(cPerg,.T.)
    Processa({|| fImporta() },"Importando cadastros...")
Endif 

Return  

Static Function fImporta()
**************************
Local cQuery
Local cEstrPulmao:="000002"
Local cEstrPicUN:="000004"
Local cEstrPicCX:="000001"
Local cNorma:=""
Local lContinua:=.T.

Private aErros:={}

cQuery:=" SELECT DISTINCT ZWM_COD  FROM "+RetSqlTab("ZWM")+" WHERE "+RetSqlCond("ZWM")+" AND ZWM_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND NOT EXISTS (SELECT DC3_CODPRO FROM "+RetSqlTab("DC3")+" WHERE DC3_FILIAL=' ' AND DC3_CODPRO=ZWM_COD AND DC3.D_E_L_E_T_<>'*') ORDER BY ZWM_COD "

If Select("QWMS") != 0
    QWMS->(dbCloseArea())
End

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QWMS",.T.,.T.)

While QWMS->(!Eof())
    /// Cria Picking Avulso
	IncProc("Processando Produto: " + QWMS->ZWM_COD )

    ZWM->(DBSetOrder(2))  /// Filial + Cod + Estrutura
    lPicking :=ZWM->(DBSeek(xFilial("ZWM")+QWMS->ZWM_COD+cEstrPicUN))
    lPulmao  :=ZWM->(DBSeek(xFilial("ZWM")+QWMS->ZWM_COD+cEstrPulmao)) 

    SB1->(DBSetOrder(1))
    SB1->(DBSeek(xFilial("SB1")+QWMS->ZWM_COD))

    If (lPulmao.and. SB1->B1_CONV==0 .and.ZWM->ZWM_QTDCX==0) .or. !lPicking
        aadd(aErros,{QWMS->ZWM_COD,lPicking, lPulmao,If(SB1->B1_CONV==0,"Produto sem quantidade de caixa informado","")})
    Else 
        lContinua:=.T.
        Begin Transaction 

        If SB1->B1_CONV==0 .and. ZWM->ZWM_QTDCX<>0
            Reclock("SB1",.f.)
		    SB1->B1_SEGUM:="CX"
		    SB1->B1_CONV:=ZWM->ZWM_QTDCX
		    SB1->B1_TIPCONV:="D" 
		    SB1->(MSUnlock())
        Endif 



        cQuery:=" SELECT R_E_C_N_O_ REG  FROM "+RetSqlTab("ZWM")+" WHERE "+RetSqlCond("ZWM")+" AND ZWM_COD='"+QWMS->ZWM_COD+"' AND ZWM_ESTRUT='"+cEstrPicUN+"' "

        If Select("QWMS2") != 0
            QWMS2->(dbCloseArea())
        End

        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QWMS2",.T.,.T.)

        If QWMS2->(!Eof())

            ZWM->(DBGoto(QWMS2->REG))

            cNorma:=fVerNorma()

            If Empty(cNorma)
                DisarmTransaction()
                aadd(aErros,{QWMS->ZWM_COD,lPicking, lPulmao,"Norma Picking Unitario Invalida (Altura ou lastro zerados)"})
                lContinua:=.F.
            End
            
            If lContinua 
                Reclock("DC3",.T.)
                DC3->DC3_CODPRO:=ZWM->ZWM_COD
                DC3->DC3_TPESTR:=cEstrPicUN
                DC3->DC3_CODNOR:=cNorma
                DC3->DC3_LOCAL:="01"
                DC3->DC3_ORDEM:="01"
                DC3->DC3_QTDUNI:=1
                DC3->DC3_EMBDES:="1"
                DC3->DC3_REABAS:="017"
                DC3->DC3_NUNITI:=1
                DC3->DC3_TIPSEP:="3"
                DC3->DC3_TIPEND:="2"
                DC3->DC3_PRIEND:="1"
                DC3->DC3_UMMOV:="1"
                DC3->(MSUnlock())
             Endif    

        Endif 

        If lContinua
            /// Cria Picking Caixa

            cQuery:=" SELECT R_E_C_N_O_ REG  FROM "+RetSqlTab("ZWM")+" WHERE "+RetSqlCond("ZWM")+" AND ZWM_COD='"+QWMS->ZWM_COD+"' AND ZWM_ESTRUT='"+cEstrPicCX+"' "

            If Select("QWMS2") != 0
                QWMS2->(dbCloseArea())
            End

            dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QWMS2",.T.,.T.)

            If QWMS2->(!Eof())

                ZWM->(DBGoto(QWMS2->REG))

                cNorma:=fVerNorma()

                If Empty(cNorma)
                    DisarmTransaction()
                    aadd(aErros,{QWMS->ZWM_COD,lPicking, lPulmao,"Norma Picking Caixa Invalida (Altura ou lastro zerados)"})
                    lContinua:=.F.
                End
             
                If lContinua 

                    Reclock("DC3",.T.)
                    DC3->DC3_CODPRO:=ZWM->ZWM_COD
                    DC3->DC3_TPESTR:=cEstrPicCX
                    DC3->DC3_CODNOR:=cNorma
                    DC3->DC3_LOCAL:="01"
                    DC3->DC3_ORDEM:="02"
                    DC3->DC3_QTDUNI:=1    //// Apos inventario buscar do campo B1_CONV
                    DC3->DC3_EMBDES:="1"
                    DC3->DC3_REABAS:="017"
                    DC3->DC3_NUNITI:=1
                    DC3->DC3_TIPSEP:="3"
                    DC3->DC3_TIPEND:="2"
                    DC3->DC3_PRIEND:="1"
                    DC3->DC3_UMMOV:="2"
                    DC3->(MSUnlock())

                Endif 

            Endif 

            If lContinua 
                /// Cria Pulmão 

                cQuery:=" SELECT R_E_C_N_O_ REG  FROM "+RetSqlTab("ZWM")+" WHERE "+RetSqlCond("ZWM")+" AND ZWM_COD='"+QWMS->ZWM_COD+"' AND ZWM_ESTRUT='"+cEstrPulmao+"' "

                If Select("QWMS2") != 0
                    QWMS2->(dbCloseArea())
                End

                dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QWMS2",.T.,.T.)

                If QWMS2->(!Eof())

                    ZWM->(DBGoto(QWMS2->REG))

                    cNorma:=fVerNorma()

                    If Empty(cNorma)
                        DisarmTransaction()
                        aadd(aErros,{QWMS->ZWM_COD,lPicking, lPulmao,"Norma Pulmão Invalida (Altura ou lastro zerados)"})
                        lContinua:=.F.
                    End

                    If lContinua 
                        Reclock("DC3",.T.)
                        DC3->DC3_CODPRO:=ZWM->ZWM_COD
                        DC3->DC3_TPESTR:=cEstrPulmao
                        DC3->DC3_CODNOR:=cNorma
                        DC3->DC3_LOCAL:="01"
                        DC3->DC3_ORDEM:="03"
                        DC3->DC3_QTDUNI:=1  
                        DC3->DC3_EMBDES:="1"
                        DC3->DC3_REABAS:="017"
                        DC3->DC3_NUNITI:=1
                        DC3->DC3_TIPSEP:="1"
                        DC3->DC3_TIPEND:="1"
                        DC3->DC3_PRIEND:="1"
                        DC3->DC3_UMMOV:="2"
                        DC3->(MSUnlock())
                    Endif 

                Endif 

                ///Cria BOXDOCA

                If lContinua 

                    Reclock("DC3",.T.)
                    DC3->DC3_CODPRO:=QWMS->ZWM_COD 
                    DC3->DC3_TPESTR:="000003"
                    DC3->DC3_CODNOR:="000009"
                    DC3->DC3_LOCAL:="01"
                    DC3->DC3_ORDEM:="04"
                    DC3->DC3_QTDUNI:=0
                    DC3->DC3_EMBDES:="2"
                    DC3->DC3_REABAS:="017"
                    DC3->DC3_NUNITI:=1
                    DC3->DC3_TIPSEP:="3"
                    DC3->DC3_TIPEND:="1"
                    DC3->DC3_PRIEND:="1"
                    DC3->DC3_UMMOV:="2"
                    DC3->(MSUnlock())

                Endif 

            Endif 
        Endif 

        End Transaction 
    Endif 

    QWMS->(DBSkip())
End

If len(aErros)>0 .and. Aviso("Atenção","Foram localizados erros de cadastro que precisam ser corrigidos. Deseja imprimir o relatório de inconsistências?",{"Sim","Não"})==1
    fImprime()
Endif 


Return 


Static Function fAjusteSx1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","Produto De"	   	,"","","mv_ch1","C",15,0,1,"G","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})
U_XPutSx1(cPerg,"02","Produto Ate"	   	,"","","mv_ch2","C",15,0,1,"G","","SB1","","","mv_par02","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})

Return 


Static Function fVerNorma()
****************************
Local cQuery:="SELECT DC2_CODNOR FROM "+RetSqlTab("DC2")+" WHERE "+RetSqlCond("DC2")+" AND DC2_LASTRO="+STR(ZWM->ZWM_LASTRO)+" AND DC2_CAMADA="+STR(ZWM->ZWM_ALTURA)
Local cNorma:=" "

If ZWM->ZWM_LASTRO<>0 .or. ZWM->ZWM_ALTURA<>0

    If Select("QWMS2") != 0
        QWMS2->(dbCloseArea())
    End

    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QWMS2",.T.,.T.)

    If QWMS2->(Eof())  
        
        cQuery:="SELECT MAX(DC2_CODNOR) DC2_CODNOR FROM "+RetSqlTab("DC2")+" WHERE "+RetSqlCond("DC2")
        
        QWMS2->(dbCloseArea())
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QWMS2",.T.,.T.)

        Reclock("DC2",.T.)
        DC2->DC2_FILIAL:=xFilial("DC2")
        DC2->DC2_CODNOR:=Soma1(QWMS2->DC2_CODNOR)
        DC2->DC2_DESNOR:="NORMA "+Alltrim(STR(ZWM->ZWM_LASTRO))+" X "+Alltrim(STR(ZWM->ZWM_ALTURA))
        DC2->DC2_LASTRO:=ZWM->ZWM_LASTRO
        DC2->DC2_CAMADA:=ZWM->ZWM_ALTURA
        DC2->DC2_CODUNI:="000001"
        DC2->(MSUnlock())

        cNorma:=DC2->DC2_CODNOR

    else
        cNorma:=QWMS2->DC2_CODNOR
    Endif 

Endif 

Return cNorma



Static Function fImprime(aErros)
******************************
Local oReport

oReport := ReportDef()
oReport:PrintDialog()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED183    ºAutor  ³Fabricio Cargnin    º Data ³  03/30/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()
Local oReport
Local oSection2

oReport := TReport():New('VEDIMPWMS',"Relatorio de inconsistências na importação dos cadastros WMS",'VEDIMPWMS',{|oReport| PrintReport(oReport)},"Inconsistencias Cadastro WMS")
oReport:SetLandscape()	
oReport:SetTotalInLine(.F.)
oSection2 := TRSection():New(oReport,"Sessao")
oSection2:SetHeaderBreak()
oSection2:SetReadOnly()

TRCell():New(oSection2,"B1_COD"		    ,"SB1"  ,"Produto"	   		    ,    ,15,.F.,{|| cProduto   })
TRCell():New(oSection2,"TR_PICKING"		,""     ,"Picking Avulso"      	,"@!",20,.F.,{|| cMensagem1 })
TRCell():New(oSection2,"TR_PULMAO"		,""     ,"Pulmao"	         	,"@!",20,.F.,{|| cMensagem2 })
TRCell():New(oSection2,"TR_MSG"		,""     ,"Mensagem"	         	    ,"@!",50,.F.,{|| cMensagem3 })

oSection2:SetTotalInLine(.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED183    ºAutor  ³Fabricio Cargnin    º Data ³  03/30/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera relatório                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
    cMensagem1:=If(!aErros[i][2],"Não Informado","OK")
    cMensagem2:=If(!aErros[i][3],"Não Informado","OK")
    cMensagem3:=aErros[i][4]
////    cMensagem3:=aErros[i][3]
	oSection2:PrintLine()
	
Next i

oSection2:Finish()

oReport:IncMeter()

Return


User Function VEDCADWMS
***********************

dbSelectArea("ZWM")
dbSetOrder(1)

AxCadastro("ZWM","Pre-Cadastro WMS",".T.",".T.")

Return


User Function VEDLIBWMS()
*************************
Local cPerg:="VEDLIBWMS"

f2AjusteSx1(cPerg)

If Pergunte(cPerg,.T.)
    Processa({|| fLibera() },"Liberando Pedidos cadastros...")
Endif 

Return 


Static Function fLibera
***********************
Local cQuery:=" " 

cQuery:=" SELECT SC9.R_E_C_N_O_ REGSC9, SC6.R_E_C_N_O_ REGSC6, SB1.R_E_C_N_O_ REGSB1 FROM "+RetSqlTab("SC9") 
cQuery+=" INNER JOIN "+RetSqlTab("SB1") +" ON "+RetSqlCond("SB1") +" AND B1_COD=C9_PRODUTO AND B1_LOCALIZ='S' "
cQuery+=" INNER JOIN "+RetSqlTab("SC6") +" ON "+RetSqlCond("SC6") +" AND C6_NUM=C9_PEDIDO AND C6_ITEM=C9_ITEM "

cQuery+=" WHERE "
cQuery+= RetSqlCond("SC9")
cQuery+= " AND C9_PEDIDO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery+= " AND  C9_BLEST=' ' AND  "
cQuery+= " C9_NFISCAL=' ' AND "
cQuery+= " C9_DATALIB>'2022'  "
//// cQuery+= " AND  C9_SERVIC=' '  "
cQuery+= " ORDER BY C9_PEDIDO, C9_ITEM "

If Select("QSC9") != 0
    QSC9->(dbCloseArea())
End

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QSC9",.T.,.T.)


While QSC9->(!Eof())

	SC9->(DBGoto(QSC9->REGSC9))
	SC6->(DBGoto(QSC9->REGSC6))
	SB1->(DBGoto(QSC9->REGSB1))

	If IntWms()
        Reclock("SC9",.F.)
        SC9->C9_SERVIC:="001"
        SC9->C9_ENDPAD:="BOXSAIDA"
        SC9->C9_BLWMS:="01"
        SC9->(MsUnlock())
        WmsIntPed(SC9->(Recno()))
        WmsAvalExe()
	EndIf

    QSC9->(DBSkip())

End 


Return 

Static Function f2AjusteSx1(cPerg)
**********************************

U_XPutSx1(cPerg,"01","Pedido De"	   	,"","","mv_ch1","C",6,0,1,"G","","SC5","","","mv_par01","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})
U_XPutSx1(cPerg,"02","Pedido Ate"	   	,"","","mv_ch2","C",6,0,1,"G","","SC5","","","mv_par02","","","","","","","","","","","","","","","","",{"Tabela Ate"},{""},{""})

Return 
