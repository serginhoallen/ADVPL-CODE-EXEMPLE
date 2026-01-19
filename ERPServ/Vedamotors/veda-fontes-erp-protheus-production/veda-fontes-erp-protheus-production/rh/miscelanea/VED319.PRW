#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED319   บAutor  ณWillian Wamser    บ Data ณ  07/10/19      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImporta e recalcula horas do ponto                          บฑฑ
ฑฑบ          ณZ010                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED319()
***********************
    Local cPerg:="VED319"

    fAjusteSx1(cPerg)

    If Pergunte(cPerg,.T.)
        MsgRun("Aguarde, processando os dados..",,{|| fProcessa()})
    Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED319   บAutor  ณWillian Wamser    บ Data ณ  07/10/19      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que faz o processo de tratamento e cadastramento     บฑฑ
ฑฑบ          ณZ012                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fProcessa()
***************************
    Local cQuery:=""
    Local cQueryDia:=""
    Local aHorario:={}  
    Local aHrsTotais:={}
    Local cTotDiario:="0"
    Local cTotPrd:="0"
    Local i:=1
    Local j:=1

    dbselectarea("Z12")

    fDelete()//Verifico se tem registro no mesmo periodo, se ter excluo.

    cQuery+=" SELECT "
    cQuery+=" MATRICULA, "
    cQuery+=" DATAAPO "
    cQuery+=" from "
    cQuery+=" V_BI_PONTO_FUNCIONARIO "
    cQuery+=" WHERE "
    cQuery+=" MATRICULA BETWEEN '"+mv_par01+"'  AND '"+mv_par02+"'
    cQuery+=" AND "
    cQuery+=" DATAAPO BETWEEN '"+DTOS(mv_par03)+"'AND '"+DTOS(mv_par04)+"' "
    cQuery+=" Group by "
    cQuery+=" MATRICULA, "
    cQuery+=" DATAAPO "
    cQuery+=" ORDER BY DATAAPO,MATRICULA"

    If Select("QRY") > 0
            dbSelectARea("QRY")
            dbCloseArea()
    Endif
        
    cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRY"

    While QRY->(!Eof())

        cQueryDia+=" SELECT "
        cQueryDia+=" MATRICULA, "
        cQueryDia+=" DATAAPO, "
        cQueryDia+=" DATAREG, "
        cQueryDia+=" HORA "
        cQueryDia+=" from "
        cQueryDia+=" V_BI_PONTO_FUNCIONARIO "
        cQueryDia+=" WHERE "
        cQueryDia+=" MATRICULA BETWEEN '"+QRY->MATRICULA+"'  AND '"+QRY->MATRICULA+"'
        cQueryDia+=" AND "
        cQueryDia+=" DATAAPO BETWEEN '"+QRY->DATAAPO+"'AND '"+QRY->DATAAPO+"' "
        cQueryDia+=" ORDER BY DATAREG,HORAFLOAT "

        If Select("QRYDIA") > 0
            dbSelectARea("QRYDIA")
            dbCloseArea()
        Endif
        
        cQueryDia := ChangeQuery(cQueryDia)
        TCQUERY cQueryDia NEW ALIAS "QRYDIA"

        //Obtenho os pontos do posicionado no sql e gravo no array.
        While QRYDIA->(!Eof())

            If(QRYDIA->DATAAPO<QRYDIA->DATAREG)
                aadd(aHorario,fconv24(QRYDIA->DATAAPO,QRYDIA->DATAREG,QRYDIA->HORA))
            Else
                aadd(aHorario,QRYDIA->HORA)
            EndIf
            QRYDIA->(dbSkip())  
        EndDo

        //Se ter um n๚mero impar de registros de horas, ou seja, algum periodo nใo teve saida, eu excluo este registro do array.
        IF(len(aHorario)%2<>0)
            adel(aHorario,len(aHorario))
            aSize(aHorario,len(aHorario)-1)
        EndIf

        //Aqui ้ feita a subtra็ใo entre a posi็ใo 2 e 1 e depois sใo excluidos do array, reposiciono o array para a proxima subtra็ใo.
        while(i<=len(aHorario))
            
            cTotPrd:=SubHoras(aHorario[2],aHorario[1])
            
            //se o resultado do periodo for menor que 0 eu multiplico por -1 para ficar positivo.
            if(cTotPrd<0)
                cTotPrd:=cTotPrd*-1
            EndIf

            aadd(aHrsTotais,cTotPrd)

            adel(aHorario,2)
            adel(aHorario,1)    
            cTotPrd:="0"
            i:=i+2
        EndDo

        //Somo os periodos que foram subtraidos para obter o total do dia.
        while(j<=len(aHrsTotais))
            
            cTotDiario:=SomaHoras(cTotDiario,aHrsTotais[1])

            adel(aHrsTotais,1)
            j:=j+1    

        EndDo

        If(cTotDiario>0)
        
            //Gravo o registro na Z12.
            Reclock("Z12" , .T.)

                Z12->Z12_MAT:=QRY->MATRICULA
                Z12->Z12_DATA:=STOD(QRY->DATAAPO)
                Z12->Z12_HORA:=U_fMascHr(cTotDiario)
                Z12->Z12_FILIAL:=xFilial("Z12")
        
            Z12->(MSUnlock())

        EndIf
        
        //Limpo todas as variaveis para o pr๓ximo ciclo.
        aSize(aHrsTotais,0)
        aSize(aHorario,0)
        i:=1
        j:=1
        cTotDiario:=0
   
        cQueryDia:=""
        QRY->(dbSkip())        
    EndDo

    Aviso("Processamento","Importa็ใo concluํda com sucesso!",{"Ok"})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED319   บAutor  ณWillian Wamser    บ Data ณ  12/02/20      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que verifica se tem registro nos filtros e exclui    บฑฑ
ฑฑบ          ณ da tabela Z12.                                             บฑฑ
ฑฑบ          ณZ012                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fDelete()
    
    Local cQueryCon:= ""
    Local cqueryDel:= ""
    Local nStatusDel:=0

    //Consulto para ver se existe registro nos parametros informados.
    cQueryCon+=" SELECT "
	cQueryCon+="    Z12_MAT, "
	cQueryCon+="    Z12_DATA, "
	cQueryCon+="    Z12_HORA, "
	cQueryCon+="    D_E_L_E_T_ "
    cQueryCon+=" FROM "
	cQueryCon+="    Z12010 "
    cQueryCon+=" WHERE "
	cQueryCon+="    Z12_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQueryCon+="    AND Z12_DATA BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	cQueryCon+="    AND D_E_L_E_T_<>'*' "

    If Select("QRYCON") > 0
        dbSelectARea("QRYCON")
        dbCloseArea()
    Endif
        
    cQueryCon := ChangeQuery(cQueryCon)
    TCQUERY cQueryCon NEW ALIAS "QRYCON"

    //Se tem registro realizo a exclusใo l๓gica.
    If (QRYCON->(!Eof()))

        cqueryDel+=" UPDATE "
	    cqueryDel+="    Z12010 "
        cqueryDel+=" SET "
    	cqueryDel+="    D_E_L_E_T_='*', "
	    cqueryDel+="    R_E_C_D_E_L_ = R_E_C_N_O_ "
        cqueryDel+=" WHERE "
        cqueryDel+="    Z12_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	    cqueryDel+="    AND Z12_DATA BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	    cqueryDel+="    AND D_E_L_E_T_<>'*' "

        nStatusDel := TCSqlExec(cqueryDel)
   
        if (nStatusDel < 0)
            conout("TCSQLError() " + TCSQLError())
        endif

    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED319   บAutor  ณWillian Wamser    บ Data ณ  13/02/20      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo que troca os numeros da hora rel๓gio 24              บฑฑ
ฑฑบ          ณ por horas a mais                                           บฑฑ
ฑฑบ          ณZ012                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fconv24(dDataApo,dDataReg,cHora)

    Local cHoraRet
    
    If(SubStr(cHora,1,at(':',cHora,1,)-1)=='0')
        
        cHoraRet:= '24'+SubStr(cHora,at(':',cHora,1,),len(cHora))

        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='1')
            cHoraRet:= '25'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='2')
            cHoraRet:= '26'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='3')
            cHoraRet:= '27'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='4')
            cHoraRet:= '28'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='5')
            cHoraRet:= '29'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='6')
            cHoraRet:= '30'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='7')
            cHoraRet:= '31'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='8')
            cHoraRet:= '32'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='9')
            cHoraRet:= '33'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='10')
            cHoraRet:= '34'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='11')
            cHoraRet:= '35'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='12')
            cHoraRet:= '36'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='13')
            cHoraRet:= '37'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='14')
            cHoraRet:= '38'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='15')
            cHoraRet:= '39'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='16')
            cHoraRet:= '40'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='17')
            cHoraRet:= '41'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='18')
            cHoraRet:= '42'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='19')
            cHoraRet:= '43'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='20')
            cHoraRet:= '44'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='21')
            cHoraRet:= '45'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='22')
            cHoraRet:= '46'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='23')
            cHoraRet:= '47'+SubStr(cHora,at(':',cHora,1,),len(cHora))
        ElseIf(SubStr(cHora,1,at(':',cHora,1,)-1)=='24')
            cHoraRet:= '48'+SubStr(cHora,at(':',cHora,1,),len(cHora))
    EndIf
   
Return cHoraRet

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Matricula de"	 	 	 			 ,"","","mv_ch1","C",6,0,1,"G","","SRA","","","mv_par01","","","","","","","","","","","","","","","","",{"Matric๚la inicial de funcionแrio"},{""},{""})
    U_XPutSx1(cPerg,"02","Matricula at้"	 	 			 ,"","","mv_ch2","C",6,0,1,"G","","SRA","","","mv_par02","","","","","","","","","","","","","","","","",{"Matric๚la final de funcionแrio"},{""},{""})
    U_XPutSx1(cPerg,"03","Data Inicial"	         			 ,"","","mv_ch3","D",8,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Data Emissใo Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Data Final"	         			 ,"","","mv_ch4","D",8,0,1,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"Data Emissใo Final"},{""},{""})
    
Return