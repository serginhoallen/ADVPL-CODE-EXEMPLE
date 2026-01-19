#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#Include "protheus.ch"
#Include "FWPrintSetup.ch"
#include "Totvs.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED351    บAutor  ณWillian Wamser Rosa    บ Data ณ  19/08/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para copiar os dados do projeto modelo passado บฑฑ
ฑฑบ          ณcomo parโmetro da Z15010.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED351()
    ***********************
    Local cPerg:="VED351"
    Local cNumNota:= ""
    Local cNumSerie:= ""
    Local aRetorno:={}
    Local aBancos:={}
    
    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)

        cNumNota:= mv_par01
        cNumSerie:= mv_par02

        If(fRetNotaVl(cNumNota,cNumSerie))
            
            aRetorno:=fVlNota(cNumNota,cNumSerie)
            
            If(aRetorno[1][1])
                aBancos:=fVlPedido(aRetorno)
                If(Len(aBancos)>0)

                   fImprimir(aBancos,cNumNota,cNumSerie)

                Else
                    Alert("O pedido referente a nota selecionada nใo esta com o c๓digo do banco preenchido. Por favor, verifique.")
                EndIf
            Else
                Alert("A nota e s้rie informada nใo possuem pedido vinculado. Por favor, verifique.") 
            EndIf
        Else
            Alert("Por favor, verifique o n๚mero de nota e s้rie digitado, nใo foi encontrado registros com esses dados.")
        EndIf
    EndIF

Return

Static Function fImprimir(aBancos,cNumNota,cNumSerie)
   
    If aBancos[1] == "001"
        MsAguarde({|| U_bol005a(cNumSerie,cNumNota,cNumNota,5,"",1,"",.T./*,oDanfe1*/)},"Aguarde, imprimindo Boleto B.Brasil..")
    ElseIf aBancos[1] == "237"
        MsAguarde({|| U_bol005BA(cNumSerie,cNumNota,cNumNota,5,"",1,"",.T./*,oDanfe1*/)},"Aguarde, imprimindo Boleto Bradesco..")
    ElseIf aBancos[1] == "341"
        MsAguarde({|| U_bol005IA(cNumSerie,cNumNota,cNumNota,5,"",1,"",.T./*,oDanfe1*/)},"Aguarde, imprimindo Boleto Ita๚..")
    EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED351      บAutor  Willian Wamser    บ Data ณ  19/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que processa e gera a impressใo de boletos.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVlPedido (aPedido)

    Local i:=2
    Local aBanco:={}

    While(i<=Len(aPedido))
        
        DBSelectArea("SC5")
        DBSetOrder(1)
        DBSeek(xFilial("SC5")+aPedido[i][1])
        
        IF(!Empty(SC5->C5_BANCO) .and. (SC5->C5_BANCO<>""))
            AAdd(aBanco,SC5->C5_BANCO)
        EndIf
        
        DBCloseArea("SC5")

        i+=1
    EndDo

Return aBanco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED351      บAutor  Willian Wamser    บ Data ณ  19/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que processa e gera a impressใo de boletos.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVlNota(cNumNota,cNumSerie)

    Local cQuery:=""
    Local lRetorno:=.F.
    Local aRetorno:={}
   
    cQuery+="   SELECT  "
    cQuery+="       D2_PEDIDO  "
    cQuery+="   FROM  "
    cQuery+="       "+RetSqlName("SD2")+"  "
    cQuery+="   WHERE  "
    cQuery+="       D2_DOC = '"+cNumNota+"'  "
    cQuery+="       AND  "
    cQuery+="       D2_SERIE = '"+cNumSerie+"'  "
    cQuery+="       AND  "
    cQuery+="       D_E_L_E_T_<>'*'  "
    cQuery+="       AND  "
    cQuery+="       D2_FILIAL='"+xFilial("SD2")+"'  "
    cQuery+="   GROUP BY  "
    cQuery+="       D2_PEDIDO  "

    If Select("QRYSD2") <> 0
		QRYSD2->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSD2"
	
	lRetorno:=(QRYSD2->(!Eof()))
    AAdd(aRetorno,{lRetorno})
    
    While(QRYSD2->(!Eof()))

        AAdd(aRetorno,{QRYSD2->D2_PEDIDO})
        QRYSD2->(Dbskip())
    
    EndDo
        
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED351      บAutor  Willian Wamser    บ Data ณ  19/08/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar nota fiscal na SF2 e      บฑฑ
ฑฑบDesc.     ณ retornar se existe ou nใo.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fRetNotaVl(cNumNota,cNumSerie)

    Local lRetorno:=.F.
    Local cQuery:=""
       
    cQuery+="   SELECT "
    cQuery+="       F2_DOC "
    cQuery+="   FROM "
    cQuery+="       "+RetSqlName("SF2")+" "
    cQuery+="   WHERE "
    cQuery+="        D_E_L_E_T_<>'*' "
    cQuery+="        AND "
    cQuery+="        F2_DOC = '"+cNumNota+"'  "
    cQuery+="        AND  "
    cQuery+="        F2_SERIE = '"+cNumSerie+"'  "
    cQuery+="        AND "
    cQuery+="        F2_FILIAL='"+xFilial("SF2")+"' "
    cQuery+="   ORDER BY F2_DOC "


    If Select("QRYSF2") <> 0
		QRYSF2->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSF2"
	
	lRetorno:=(QRYSF2->(!Eof()))
    
Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED351      บAutor  Willian Wamser    บ Data ณ  19/08/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Parโmetros                                       	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fAjusSX1(cPerg)
    *******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","N๚mero Nota","","","mv_ch1","C",09,0,1,"G","","SF202","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o n๚mero da nota"},{""},{""})
    U_XPutSx1(cPerg,"02","S้rie","","","mv_ch2","C",03,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a s้rie da nota"},{""},{""})

    RestArea(aArea)

Return
