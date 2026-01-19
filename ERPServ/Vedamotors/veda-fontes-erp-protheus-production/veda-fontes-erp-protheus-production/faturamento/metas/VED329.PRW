#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED329    บAutor  ณWillian Wamser Rosa    บ Data ณ  25/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir os produtos nใo cadastrados       บฑฑ
ฑฑบ          ณna CFD010                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED329()
***********************
    Local cPerg:="VED329"

    	dbSelectArea("Z13")

    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)
        MsgRun("Aguarde, criando as metas do ano "+mv_par01+"..",,{|| fValRegAno(mv_par01)})
        Aviso("Inclusใo","Processamento realizado com sucesso!",{"Ok"})
    EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED329PR    บAutor  ณWillian Wamser Rosa  บ Data ณ  27/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir os produtos nใo cadastrados       บฑฑ
ฑฑบ          ณna CFD010                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValRegAno(cAno)

    Local cQryZ13:=""
    Local cQryDel:=""
    Local nStatusDel:=0

    cQryZ13+=" SELECT "
    cQryZ13+="  Z13_ANO "
    cQryZ13+=" FROM "
    cQryZ13+="  "+RetSqlName("Z13")+" "
    cQryZ13+=" WHERE "
    cQryZ13+="  D_E_L_E_T_<>'*' "
    cQryZ13+="  AND "
    cQryZ13+="  Z13_ANO='"+cAno+"' "
    cQryZ13+="  AND "
    cQryZ13+="  Z13_FILIAL='"+xFilial("Z13")+"' "

    If Select("QRYZ13") > 0
	    dbSelectARea("QRYZ13")
	    dbCloseArea()
	Endif

    cQryZ13 := ChangeQuery(cQryZ13)
    TCQUERY cQryZ13 NEW ALIAS "QRYZ13"
    
    If(QRYZ13->(!Eof()))
        If (Aviso("Criar Metas "+cAno+"","Jแ existe registros com o ano de "+cAno+", deseja apagar todos os registros do ano de "+cAno+" jแ cadastrados e recriar tudo novamente?",{"Sim","Nใo"})==1)

            cQryDel+=" UPDATE "
	        cQryDel+="    "+RetSqlName("Z13")+" "
            cQryDel+=" SET "
    	    cQryDel+="    D_E_L_E_T_='*', "
	        cQryDel+="    R_E_C_D_E_L_ = R_E_C_N_O_ "
            cQryDel+=" WHERE "
            cQryDel+="    Z13_ANO='"+cAno+"' "
	        cQryDel+="    AND Z13_FILIAL='"+xFilial("Z13")+"' "
	        cQryDel+="    AND D_E_L_E_T_<>'*' "

            //cQryDel+="    AND Z13_CSUPER IN ('08') " sanderson

            nStatusDel := TCSqlExec(cQryDel)
   
            If (nStatusDel < 0)
                conout("TCSQLError() " + TCSQLError())
            Else
                fInsereZ13(cAno)
            endif
        EndIf
    Else
        fInsereZ13(cAno)
    EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED329PR    บAutor  ณWillian Wamser Rosa  บ Data ณ  25/03/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para inserir os produtos nใo cadastrados       บฑฑ
ฑฑบ          ณna CFD010                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ13(cAno)
    
    Local cQryClient:=""
    Local cQryGru:=""
    Local cQryAgrupa:=""
       
    Local aMes:={}
    Local aAgru:={}
    
    Local cAgruDesc:=""

    Local nCMes:=1
    Local cDtEmissao:=""

    If(DTOS(SuperGetMV("VD329DTEMI",.F.,"/C/D/")))<>""
        cDtEmissao:=DTOS(SuperGetMV("VD329DTEMI",.F.,"/C/D/"))
    Else
        cDtEmissao:="20180101"
    EndIf
        
    //Local nCMerc:=1

    /*3101300001	VENDA AFTER MARKET                      	Alexandre Dias
    3101300001	VENDA AFTER MARKET                      	Rubens Junior
    3101300001	VENDA AFTER MARKET                      	Giovane Sborz
    3101300001	VENDA AFTER MARKET                      	Clayton Kohl
    3101300002	VENDA EXPORTACAO ATHENA                 	Luiz Zafalon
    3101300003	VENDA EXPORTACAO AFTER MARKET           	Marcio Farias
    3101300004	VENDA INDUSTRIA                         	Luiz Zafalon
    3101300005	VENDA E-COMMERCE                        	Mariana Wehmuth
    3101300006	VENDA EXPORTACAO INDUSTRIA              	Luiz Zafalon
    3101300007	VENDA EXPORT. MOTOCIC./ACES.            	OUTROS
    3120100007	VENDA DE SUCATAS                        	OUTROS
    3120200001	VENDA DE VEICULOS                       	OUTROS

    01    	EXPORTACAO                                             
    03    	CLAYTON KOHL                                           
    04    	GIOVANE SBORZ                                          
    05    	INDUSTRIA                                              
    06    	MARIANA WEHMUTH                                        
    07    	RUBENS JUNIOR             */

    AAdd(aMes,{'1','Janeiro'})
    AAdd(aMes,{'2','Fevereiro'})
    AAdd(aMes,{'3','Mar็o'})
    AAdd(aMes,{'4','Abril'})
    AAdd(aMes,{'5','Maio'})
    AAdd(aMes,{'6','Junho'})
    AAdd(aMes,{'7','Julho'})
    AAdd(aMes,{'8','Agosto'})
    AAdd(aMes,{'9','Setembro'})
    AAdd(aMes,{'10','Outubro'})
    AAdd(aMes,{'11','Novembro'})
    AAdd(aMes,{'12','Dezembro'})
   
    cQryClient+=" SELECT "
    cQryClient+="   F2.F2_CLIENTE,F2.F2_LOJA,A1.A1_NOME "
    cQryClient+=" FROM  "
    cQryClient+="   SF2010 F2 "
    cQryClient+="   INNER JOIN SA1010 A1 ON "
	cQryClient+="       A1.A1_COD = F2.F2_CLIENT AND A1.A1_LOJA = F2.F2_LOJA AND A1.D_E_L_E_T_<>'*' AND A1.A1_FILIAL='"+xFilial("SA1")+"' "
    cQryClient+=" WHERE "
    cQryClient+="  F2.F2_EMISSAO >='"+cDtEmissao+"' "
    cQryClient+="  AND "
    cQryClient+="  F2.D_E_L_E_T_<>'*' "
    cQryClient+="  AND "
    cQryClient+="  F2.F2_FILIAL='"+xFilial("SF2")+"' "
    cQryClient+=" GROUP BY "
    cQryClient+=" 	F2.F2_CLIENTE,F2.F2_LOJA,A1.A1_NOME "

    If Select("QRYCLI") > 0
	    dbSelectARea("QRYCLI")
	    dbCloseArea()
	Endif

    cQryClient := ChangeQuery(cQryClient)
    TCQUERY cQryClient NEW ALIAS "QRYCLI"

    //AGRUPAMENTO    
    cQryAgrupa+=" SELECT "
    cQryAgrupa+="  ZV_GRUPO, "
    cQryAgrupa+="  X5_DESCRI "
    cQryAgrupa+=" FROM "
    cQryAgrupa+="  "+RetSqlName("SZV")+" SZV "
    cQryAgrupa+="   Inner join "+RetSqlName("SX5")+" X5 ON "
    cQryAgrupa+="       X5.X5_CHAVE=SZV.ZV_FAMILIA AND X5_TABELA='ZV' "
    cQryAgrupa+=" where "
    cQryAgrupa+="  SZV.D_E_L_E_T_<>'*' "
    cQryAgrupa+="  AND "
    cQryAgrupa+="  X5.D_E_L_E_T_<>'*' "
    cQryAgrupa+="  AND "
    cQryAgrupa+="  X5.X5_FILIAL='"+xFilial("SX5")+"' "

    If Select("QRYAGRUPA") > 0
	    dbSelectARea("cQryAgrupa")
	    dbCloseArea()
	Endif

    cQryAgrupa := ChangeQuery(cQryAgrupa)
    TCQUERY cQryAgrupa NEW ALIAS "QRYAGRUPA"
    
    while (QRYAGRUPA->(!Eof())) 

        AAdd(aAgru,{QRYAGRUPA->ZV_GRUPO,QRYAGRUPA->X5_DESCRI})

        QRYAGRUPA->(DBSkip())

    EndDo
  
    cQryGru+=" SELECT "
    cQryGru+="    ZV_GRUPO, "
    cQryGru+="    ZV_DESC,  "
    cQryGru+="    ZV_FAMILIA  "
    cQryGru+=" FROM "
    cQryGru+="   "+RetSqlName("SZV")+" "
    cQryGru+=" WHERE "
    cQryGru+="    ZV_FILIAL ='' "
    cQryGru+="    AND "
    cQryGru+="    D_E_L_E_T_ <> '*' "
    
    If Select("QRYGRU") > 0
	    dbSelectARea("QRYGRU")
	    dbCloseArea()
	Endif

    cQryGru := ChangeQuery(cQryGru)
    TCQUERY cQryGru NEW ALIAS "QRYGRU"
    
    While (nCMes<=len(aMes))
        QRYGRU->(DBGoTop())
        while (QRYGRU->(!Eof()))                     
            
            If( AScan(aAgru, {|x| AllTrim(x[1]) ==(AllTrim(QRYGRU->ZV_GRUPO))})>0)
                cAgruDesc:=aAgru[AScan(aAgru, {|x| AllTrim(x[1]) ==(AllTrim(QRYGRU->ZV_GRUPO))})][2]
            Else
                cAgruDesc:=""
            EndIf

            QRYCLI->(DBGoTop())
                        
            while (QRYCLI->(!Eof()))             
                           
                Reclock("Z13" , .T.)

                    Z13->Z13_ANO:=cAno
                    Z13->Z13_CMES:=aMes[nCMes][1]
                    Z13->Z13_NMES:=aMes[nCMes][2]
                    //Z13->Z13_UF:= QRYEST->X5_CHAVE
                    Z13->Z13_CGRUPO:=QRYGRU->ZV_GRUPO
                    Z13->Z13_DGRUPO:=QRYGRU->ZV_DESC
                    Z13->Z13_AGRUPA:=cAgruDesc
                    //Z13->Z13_CMERCA:=aSuperMerc[nCSuperMer][2]
                    //Z13->Z13_DMERCA:=aSuperMerc[nCSuperMer][3]
                    //Z13->Z13_CSUPER:=aSuperviso[i][1]//QRYSPV->X5_CHAVE
                    //Z13->Z13_NSUPER:=aSuperviso[i][2]//QRYSPV->X5_DESCRI
                    Z13->Z13_QTD:=0
                    Z13->Z13_VALOR:=0
                    //Z13->Z13_CSGPRO:=QRYZ36->Z36_CODIGO
                    //Z13->Z13_DSGPRO:=QRYZ36->Z36_DESCRI

                    Z13_CLIENT:=QRYCLI->F2_CLIENTE
                    Z13_LOJA:=QRYCLI->F2_LOJA
                    Z13_NOMCLI:=QRYCLI->A1_NOME

                    Z13->Z13_FILIAL:=xFilial("Z13")
                    Z13->Z13_DTCADA:=Date()
                    Z13->Z13_HRCADA:=TIME()
                    Z13->Z13_NUSUCA:=UsrRetName(RetCodUsr())
                    Z13->Z13_DTALTE:=Date()
                    Z13->Z13_HRALTE:=TIME()
                    Z13->Z13_NUSUAL:=UsrRetName(RetCodUsr())

                Z13->(MSUnlock())
                QRYCLI->(DBSkip())                               
            EndDo
            QRYGRU->(DBSkip())     
        EndDo
        cAgruDesc:="" 
        nCMes+=1
    EndDo
Return 

Static function fAjusSX1(cPerg)
*******************************
    Local aArea := GetArea()

    U_XPutSx1(cPerg,"01","Ano de Cแlculo","","","mv_ch1","C",04,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o ano que deseja calcular"},{""},{""})
    
    RestArea(aArea)

Return
