#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED311   บAutor  ณWillian Wamser    บ Data ณ  07/10/19      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImporta novos fatores de importa็ใo do Narwal para tabela   บฑฑ
ฑฑบ          ณZ010                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED311()
***********************
    Local cPerg:="VED311"

    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)
        MsgRun("Aguarde, processando os dados..",,{|| fProcessa()})
    Endif

Return

Static Function fProcessa()
***************************
    Local cQuery:=""
    //Local cQueryIST:=""
    Local nFatImport:=0
    Local nProxCod:=0
    //Local nStatus

    cQuery+=" SELECT "
    cQuery+="  COD_FORN, "
    cQuery+="  NOME_FORN, "
    cQuery+="  A2_LOJA, "
   // cQuery+="  SUM(VALORCIF) VALORCIF, "
   // cQuery+="  SUM(VALORII) VALORII, "
   //cQuery+="  SUM(VLDESP) VLDESP, "
    cQuery+="  SUM(VLME) VLME, "
    cQuery+="  SUM(VLTOTENTD) VLTOTENTD, "
    cQuery+="  CHAVEMOEDA "
    cQuery+="FROM "
    cQuery+="  NW_ITENS_PROCESSO "
    cQuery+="WHERE "
    cQuery+="  NM_NOT_ENT IS NOT NULL "
    cQuery+="  AND DATAREGDI BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="  AND COD_FORN BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    cQuery+="  AND A2_LOJA BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    cQuery+="  AND B1_TIPO<>'AM' "
    cQuery+="GROUP BY COD_FORN,NOME_FORN,A2_LOJA,CHAVEMOEDA "

    If Select("QRY") > 0
            dbSelectARea("QRY")
            dbCloseArea()
    Endif
        
    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRY"

    While QRY->(!Eof())
        nProxCod:=GetSxeNum("Z10","Z10_CODTAB")
    //    nFatImport:=ROUND(((QRY->VALORCIF+QRY->VALORII+QRY->VLDESP)/QRY->VALORCIF),2)
          nFatImport:=ROUND(((QRY->VLTOTENTD)/QRY->VLME),2)
          //ALERT(nFatImport)
        Reclock("Z10" , .T.)
            Z10->Z10_CODTAB:=cValToChar(nProxCod)
            Z10->Z10_DESC:=QRY->NOME_FORN
            Z10->Z10_FORN:=QRY->COD_FORN
            Z10->Z10_LOJA:=cValToChar(QRY->A2_LOJA)
            Z10->Z10_DESCFO:=QRY->NOME_FORN
            Z10->Z10_DATAIN:=mv_par01
            Z10->Z10_DATAFI:=mv_par02
            Z10->Z10_FATOR:=nFatImport
            Z10->Z10_FILIAL:=xFilial()
            Z10->Z10_MOEDA:=val(QRY->CHAVEMOEDA)

            IF val(QRY->CHAVEMOEDA)=1
                Z10->Z10_DESCMO:="Real"
                ElseIF val(QRY->CHAVEMOEDA)=2
                    Z10->Z10_DESCMO:="Dolar"
                ElseIF val(QRY->CHAVEMOEDA)=5
                    Z10->Z10_DESCMO:="Euro"
                ElseIF val(QRY->CHAVEMOEDA)=6
                    Z10->Z10_DESCMO:="China Yuan"
                ElseIF val(QRY->CHAVEMOEDA)=7
                    Z10->Z10_DESCMO:="Franco Suico"
                ElseIF val(QRY->CHAVEMOEDA)=8
                    Z10->Z10_DESCMO:="Iene"
            EndIf
        Z10->(MSUnlock())

        QRY->(dbSkip())
        nFatImport:=0
        
    EndDo

    Aviso("Processamento","Importa็ใo de fatores de importa็ใo realizado com sucesso!",{"Ok"})

Return

Static function fAjusSX1(cPerg)
*******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Dt. Inicial do Processamento"	    ,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data inicial para processamento"},{""},{""})
    U_XPutSx1(cPerg,"02","Dt. Final do Processamento"		,"","","mv_ch2","D",08,0,1,"G","",""	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento"},{""},{""})
    U_XPutSx1(cPerg,"03","Fornecedor Inicial"	            ,"","","mv_ch3","C",06,0,1,"G","","SA2"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o fornecedor inicial para processamento"},{""},{""})
    U_XPutSx1(cPerg,"04","Fornecedor Final"		            ,"","","mv_ch4","C",06,0,1,"G","","SA2"	,"","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o fornecedor final para processamento"},{""},{""})
    U_XPutSx1(cPerg,"05","Loja Inicial"	                    ,"","","mv_ch5","C",06,0,1,"G","",""	,"","","mv_par05","","","","","","","","","","","","","","","","",{"Informe a loja inicial para processamento"},{""},{""})
    U_XPutSx1(cPerg,"06","Loja Final"		                ,"","","mv_ch6","C",06,0,1,"G","",""	,"","","mv_par06","","","","","","","","","","","","","","","","",{"Informe a loja final para processamento"},{""},{""})


    RestArea(aArea)

Return
