#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED326    บAutor  ณWillian Wamser Rosa    บ Data ณ  19/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir os produtos nใo cadastrados       บฑฑ
ฑฑบ          ณna CFD010                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED326()
***********************
    Local cPerg:="VED326"
    Local oReport
    Local cPergRel:= 'VED327'

    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)
        MsgRun("Aguarde, processando os produtos com FCI..",,{|| VED326PR(mv_par01)})
        Aviso("Processamento","Processamento realizado com sucesso!",{"Ok"})
        Pergunte(cPergRel,.F.)
		oReport:= U_VED327PR()
		oReport:PrintDialog()
    EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED326PR    บAutor  ณWillian Wamser Rosa  บ Data ณ  19/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir os produtos nใo cadastrados       บฑฑ
ฑฑบ          ณna CFD010                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED326PR(cPerCalc)
    
    Local cQuery:=''
    Local cQuery2:=''
    Local cPeriodo:=SubStr(cPerCalc,3,4)+SubStr(cPerCalc,1,2)+'01'
    Local aCFD:={}
    Local cPerVen:=''

    If len(cValToChar(month(MonthSub(STOD(cPeriodo),2))))=1
        cPerVen:='0'+cValToChar(month(MonthSub(STOD(cPeriodo),2)))+cValToChar(year(MonthSub(STOD(cPeriodo),2)))
    Else
        cPerVen:=cValToChar(month(MonthSub(STOD(cPeriodo),2)))+cValToChar(year(MonthSub(STOD(cPeriodo),2)))
    EndIf

    cQuery+=" SELECT "
	cQuery+="   dbo.REMOVEESPACO(CFD_COD) CFD_COD "
    cQuery+=" FROM "
	cQuery+="   "+RetSqlName("CFD")+" CFD "
    cQuery+="    INNER JOIN "+RetSqlName("SB1")+" B1 ON "
	cQuery+="        B1.B1_COD = CFD_COD AND B1.B1_FILIAL = '"+xFilial("SB1")+"' AND B1.D_E_L_E_T_<>'*' "
    cQuery+=" WHERE "
	cQuery+="   CFD.D_E_L_E_T_<>'*' "
	cQuery+="   AND "
	cQuery+="   CFD_PERCAL NOT LIKE '%;%' "
	cQuery+="   AND "
	cQuery+="   CFD_PERCAL NOT LIKE '%D_FILI%' "
	cQuery+="   AND "
	cQuery+="   CAST(SUBSTRING(CFD_PERCAL,3,4)+SUBSTRING(CFD_PERCAL,1,2)+'01' AS DATE) < '"+cPeriodo+"' "
	cQuery+="   AND  "
	cQuery+="   (CFD_FCICOD IS NOT NULL AND CFD_FCICOD<>'') "
    cQuery+="   AND  "
    cQuery+="   CFD_PERCAL NOT LIKE '%02202%' "
    cQuery+="   AND "
    cQuery+="   CFD_FILIAL = '"+xFilial("CFD")+"' "
    cQuery+="   AND  "
    cQuery+="   B1.B1_TIPO NOT IN ('ME','PX') "
    /*cQuery+="   AND  "
    cQuery+="   B1.B1_MSBLQL<>'1' "*/
    cQuery+=" GROUP BY "
	cQuery+="   dbo.REMOVEESPACO(CFD_COD) "
    cQuery+=" ORDER BY "
	cQuery+="   dbo.REMOVEESPACO(CFD_COD) " 
    
    If Select("QRYCFD") > 0
	    dbSelectARea("QRYCFD")
	    dbCloseArea()
	Endif

	//cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYCFD"

    While (QRYCFD->(!Eof()))

        DbSelectArea("CFD")
        DbSetOrder(1) //CFD_FILIAL+CFD_PERCAL+CFD_PERVEN+CFD_COD

        If (!DbSeek(xFilial("CFD")+cPerCalc+cPerVen+QRYCFD->CFD_COD) .AND. !DbSeek(xFilial("CFD")+cPerCalc+''+QRYCFD->CFD_COD))
                    
            cQuery2+=" SELECT TOP 1 "
            cQuery2+="  CAST(SUBSTRING(CFD_PERCAL,3,4)+SUBSTRING(CFD_PERCAL,1,2)+'01' AS DATE) CFD_PERCAL, "
            cQuery2+="  LTRIM(RTRIM(CFD_COD)) CFD_COD, "
            cQuery2+="  CFD_PERVEN, "
            cQuery2+="  CFD_VPARIM, "
            cQuery2+="  CFD_VSAIIE, "
            cQuery2+="  CFD_CONIMP, "
            cQuery2+="  CFD_FCICOD, "
            cQuery2+="  CFD_ORIGEM, "
            cQuery2+="  CFD_FILOP, "
            cQuery2+="  CFD_OP "
            cQuery2+=" FROM "
            cQuery2+="  "+RetSqlName("CFD")+" "
            cQuery2+=" WHERE "
            cQuery2+="  D_E_L_E_T_<>'*' "
            cQuery2+="  AND "
            cQuery2+="  CFD_PERCAL NOT LIKE '%;%' "
            cQuery2+="  AND "
            cQuery2+="  CFD_PERCAL NOT LIKE '%D_FILI%' "
            cQuery2+="  AND "
            cQuery2+="  LTRIM(RTRIM(CFD_COD)) NOT LIKE '%19	%' "
            cQuery2+="  AND "
            cQuery2+="  CAST(SUBSTRING(CFD_PERCAL,3,4)+SUBSTRING(CFD_PERCAL,1,2)+'01' AS DATE) < '"+cPeriodo+"' "
            cQuery2+="  AND  "
            cQuery2+="  (CFD_FCICOD IS NOT NULL AND CFD_FCICOD<>'') "
            cQuery2+="  AND "
            cQuery2+="  LTRIM(RTRIM(CFD_COD)) = ('"+QRYCFD->CFD_COD+"') "
            cQuery2+="  AND "
            cQuery2+="  CFD_FILIAL = '"+xFilial("CFD")+"' "
            cQuery2+=" ORDER BY  " 
            cQuery2+="  CAST(SUBSTRING(CFD_PERCAL,3,4)+SUBSTRING(CFD_PERCAL,1,2)+'01' AS DATE) DESC "
                    
            If Select("QRYCFD2") > 0
                dbSelectARea("QRYCFD2")
                dbCloseArea()
            Endif

            cQuery2 := ChangeQuery(cQuery2)
            TCQUERY cQuery2 NEW ALIAS "QRYCFD2"

            //AAdd(aCFD,{QRYCFD2->CFD_FCICOD,QRYCFD2->CFD_VPARIM,QRYCFD2->CFD_VSAIIE,QRYCFD2->CFD_CONIMP,QRYCFD2->CFD_COD,QRYCFD2->CFD_ORIGEM,cPerCalc,cPerVen,''})
            Reclock("CFD" , .T.)
                
                CFD->CFD_FCICOD:=QRYCFD2->CFD_FCICOD
                CFD->CFD_VPARIM:= QRYCFD2->CFD_VPARIM
                CFD->CFD_VSAIIE:=QRYCFD2->CFD_VSAIIE
                CFD->CFD_CONIMP:=QRYCFD2->CFD_CONIMP
                CFD->CFD_COD:=QRYCFD2->CFD_COD
                CFD->CFD_ORIGEM:=QRYCFD2->CFD_ORIGEM
                CFD->CFD_PERCAL:=cPerCalc
                CFD->CFD_PERVEN:=cPerVen
                CFD->CFD_OP:=QRYCFD2->CFD_OP
                CFD->CFD_FILIAL:=xFilial("CFD")
                CFD->CFD_FILOP:=QRYCFD2->CFD_FILOP
                CFD->CFD_GERROT:= 'S'
                
            CFD->(MSUnlock())
            cQuery2:=''
            //cPerVen:=''
            
        EndIf
        QRYCFD->(DBSkip())
    EndDo
    
Return 

Static function fAjusSX1(cPerg)
*******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Perํodo de Cแlculo"	            ,"","","mv_ch1","C",06,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o periodo do cแlculo, exemplo: 022020"},{""},{""})
    //U_XPutSx1(cPerg,"03","Pedido Inicial"	                ,"","","mv_ch3","C",06,0,1,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","",{"Informe o pedido inicial para processamento"},{""},{""})
    //U_XPutSx1(cPerg,"04","Pedido Final"		            ,"","","mv_ch4","C",06,0,1,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","",{"Informe o pedido final para processamento"},{""},{""})

    RestArea(aArea)

Return
