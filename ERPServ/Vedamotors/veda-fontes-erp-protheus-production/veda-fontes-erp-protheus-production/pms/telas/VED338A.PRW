#include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338A    บAutor  ณWillian Wamser Rosa    บ Data ณ  22/05/20บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFonte criado para copiar os dados do projeto modelo passado บฑฑ
ฑฑบ          ณcomo parโmetro da Z15010.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED338A()
***********************
    Local cPerg:="VED338A"
    Local nRecno:=0
    Local cCodProj:= ""
    
    Private nLoop:=1

    	dbSelectArea("Z15")

    Aviso("Projeto - C๓pia","ATENวรO: A funcionalidade de c๓pia funciona at้ tr๊s nํveis, caso o projeto desejado foi montado com uma estrutura de nํveis maior que tr๊s, o restante serแ ignorado.",{"Ok"})

    fAjusSX1(cPerg)

    If Pergunte(cPerg,.T.)
        cCodProj:= AllTrim(mv_par01)
        If(fConProj(cCodProj))

            If(fVerProMod(cCodProj))
        
                MsgRun("Aguarde, copiando os dados do projeto modelo "+cCodProj+"..",,{|| nRecno:=fInsere(cCodProj)})
                Aviso("Projeto - C๓pia","Registro cadastrado com sucesso!",{"Ok"})
                U_VED338("",nRecno,7)
        
            Else
                Alert("Por favor, verifique o c๓digo do projeto digitado, este c๓digo nใo ้ um projeto modelo.")
            EndIf
        Else
            Alert("Por favor, verifique o c๓digo do projeto modelo digitado, este c๓digo nใo ้ valido.")
        EndIf
    EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo responsavel por validar se o projeto digitado existe บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConProj(cCodProj)
	
	Local lRetorno:=.F.

	DBSelectArea("Z15")
	DbSetOrder(1)
	lRetorno:=DBSeek(xFilial("Z15")+cCodProj)
	DBCloseArea("Z15")

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED336      บAutor  Willian Wamser    บ Data ณ  28/05/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por verificar se o projeto ้ modelo     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fVerProMod(cCodProj)

	Local cQuery:=""
    Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+=" 	Z15_MODELO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" " 
	cQuery+=" WHERE "
	cQuery+=" 	Z15_CODPRO = '"+cCodProj+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "
    cQuery+=" 	AND "
	cQuery+=" 	Z15_FILIAL = '"+xFilial("Z15")+"' "

		
	If Select("QRYZ15") <> 0
		QRYZ15->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ15"

	IF (QRYZ15->(!Eof()))
	    If(QRYZ15->Z15_MODELO=="1")
			lRetorno:=.T.
		EndIf
	End

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338A      บAutor  Willian Wamser    บ Data ณ  22/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z15010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsere(cProjCopy)

    /*
    ATENวรO: Essa fun็ใo ้ recursiva, por isso muito cuidado ao mexer nela.

    Essa fun็ใo chama a fInsereZ17 que novamente chama essa fun็ใo (fInsere)
    */
    Local cQuery:=""
    Local cProjNew:=U_NxZ15Num()


    If (nLoop=5)
        Alert("O Protheus copiou at้ o terceiro nํvel.")
        Return
    EndIf

	cQuery+=" SELECT "
	cQuery+=" 	Z15_CODPRO, "
	cQuery+=" 	Z15_DESCRI, "
	cQuery+=" 	Z15_TIPO, "
    cQuery+=" 	Z15_GRPTIP, "
	cQuery+=" 	Z15_OBSERV, "
	cQuery+=" 	Z15_DTINI, "
	cQuery+=" 	Z15_COORDE, "
	cQuery+=" 	Z15_MODELO, "
	cQuery+=" 	Z15_DEMAND, "
    cQuery+=" 	Z15_PRCOBJ, "
	cQuery+=" 	Z15_CLIENT, "
	cQuery+=" 	Z15_LOJACL, "
    cQuery+=" 	Z15_GRUVEN, "
    cQuery+=" 	Z15_ORIGEM, "
    cQuery+=" 	Z15_MERCAD, "
    cQuery+=" 	Z15_SETOR "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z15")+" " 
	cQuery+=" WHERE "
	cQuery+=" 	Z15_CODPRO = '"+cProjCopy+"' "
	cQuery+=" 	AND "
	cQuery+=" 	D_E_L_E_T_<>'*' "

		
	If Select("QRYZ15") <> 0
		QRYZ15->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ15"

	IF (QRYZ15->(!Eof()))


        Reclock("Z15" , .T.)

            Z15->Z15_CODPRO:=cProjNew
            Z15->Z15_DESCRI:= QRYZ15->Z15_DESCRI
            Z15->Z15_DTINI:= Date()
            Z15->Z15_COORDE:= QRYZ15->Z15_COORDE
            Z15->Z15_MODELO:= "0"
            Z15->Z15_TIPO:= QRYZ15->Z15_TIPO
            Z15->Z15_GRPTIP:= QRYZ15->Z15_GRPTIP
            Z15->Z15_OBSERV:="Este projeto foi copiado do projeto "+QRYZ15->Z15_CODPRO+"."
            Z15->Z15_DTCADA:=Date()
            Z15->Z15_HRCADA:=Time()
            Z15->Z15_NUSUCA:=UsrRetName(RetCodUsr())
            Z15->Z15_DTALTE:=Date()
            Z15->Z15_HRALTE:=Time()
            Z15->Z15_NUSUAL:=UsrRetName(RetCodUsr())
            Z15->Z15_FILIAL:= xFilial("Z15")
            Z15->Z15_DEMAND:=0
            Z15->Z15_PRCOBJ:=0
            Z15->Z15_STATUS:=0
            Z15->Z15_CLIENT:=QRYZ15->Z15_CLIENT
            Z15->Z15_LOJACL:=QRYZ15->Z15_LOJACL    
            Z15->Z15_DTPREV:=Date()
            Z15->Z15_GRUVEN:=QRYZ15->Z15_GRUVEN
            Z15->Z15_ORIGEM:=QRYZ15->Z15_ORIGEM
            Z15->Z15_MERCAD:=QRYZ15->Z15_MERCAD
            Z15->Z15_SETOR:=QRYZ15->Z15_SETOR

        Z15->(MSUnlock())
        
        fInsereZ17(QRYZ15->Z15_CODPRO,cProjNew,Date())
    EndIf

Return  U_338RTREC(cProjNew)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338A      บAutor  Willian Wamser    บ Data ณ  22/05/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na Z17010.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ17(cProjCopy,cProjNew,dDtPrevIni)

	Local cQuery:=""
    Local nRecno:=0
    Local cNewSubPro:=""
    Local cEtapa:=""
    Local cRecurso:=""
    Local cSequencia:=""
    Local cSegSeq:=""
    Local cDepApr:=""
    Local lTemSubPro:=.F.
    Local dDataPrev:=Date()
    Local dDtPrevAnt:=Date()
    Local nDiasUteis:=0
    Local i:=1
    Local cIdEtapa:=Space(8)
    Local cUsuNome:=""
    Local (cNomeQry):= ""
        
    cUsuNome:=UsrRetName(RetCodUsr())
	
    (cNomeQry):="QRYZ17"+cValToChar(nLoop)
    
    nLoop+=1
    
 	cQuery+=" SELECT "
    cQuery+=" 	Z17.Z17_SEQUEN, "
	cQuery+=" 	Z17.Z17_ETAPA, "
	cQuery+=" 	Z17.Z17_RECURS, "
    cQuery+=" 	Z17.Z17_COSUPR, "
    cQuery+=" 	Z17.Z17_SEGSEQ, "
    cQuery+=" 	Z17.Z17_DEPAPR, "
    cQuery+=" 	Z17.Z17_DIAUTE "
    cQuery+=" FROM "
	cQuery+=" 	"+RetSqlName("Z17")+" Z17 " 
	cQuery+=" WHERE "
	cQuery+=" 	Z17.Z17_CODPRO = '"+cProjCopy+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z17.D_E_L_E_T_<>'*' "
    cQuery+=" ORDER BY "
    cQuery+=" 	CAST(Z17.Z17_SEQUEN AS INT) "
		
	If Select((cNomeQry)) <> 0
		(cNomeQry)->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS ((cNomeQry))

	While (cNomeQry)->(!Eof())

        cEtapa:=((cNomeQry))->Z17_ETAPA
        cRecurso:=(cNomeQry)->Z17_RECURS
        cSequencia:=(cNomeQry)->Z17_SEQUEN
        cSegSeq:=(cNomeQry)->Z17_SEGSEQ
        cDepApr:=(cNomeQry)->Z17_DEPAPR
        lTemSubPro:= ((cNomeQry)->Z17_COSUPR<>"" .and. !Empty((cNomeQry)->Z17_COSUPR))
        
        dDataPrev:= U_338CDtPr(dDataPrev,((cNomeQry))->Z17_ETAPA)

        If(Val((cNomeQry)->Z17_SEQUEN)>fRetSeqMen(cProjCopy)/*1*/ .AND. AllTrim((cNomeQry)->Z17_SEGSEQ)=='1') //data de previsใo de entrega conforme a quantidade de dias da etapa.
		
        	dDataPrev:= U_ClDtUtil(dDtPrevAnt,Val((cNomeQry)->Z17_DIAUTE)) 
		
        ElseIf(Val((cNomeQry)->Z17_SEQUEN)=fRetSeqMen(cProjCopy) .or. AllTrim((cNomeQry)->Z17_SEGSEQ)=='0')
		
        	dDataPrev:= U_ClDtUtil(dDtPrevIni,Val((cNomeQry)->Z17_DIAUTE))
		
        EndIf
        
        dDtPrevAnt:=dDataPrev
        
        nDiasUteis:=cValToChar((cNomeQry)->Z17_DIAUTE)

        cIdEtapa:= U_grIDZ17()
        
        //CAMPOS QUE TEM QUE PEGAR DA CONSULTA COLOCAR EM UMA VARIAVEL AQUI EM CIMA, POIS A RECURSIVIDADE ATRAPALHA AS CONSULTAS.
        
        If((!Empty((cNomeQry)->Z17_COSUPR)).AND.((cNomeQry)->Z17_COSUPR<>""))
            nRecno:=fInsere((cNomeQry)->Z17_COSUPR)
            If(!Empty(nRecno))
                cNewSubPro:=fRetCodPro(nRecno)
            EndIf
        EndIf

	    Reclock("Z17" , .T.)	
            
            Z17->Z17_IDENTI:=cIdEtapa
            Z17->Z17_SEQUEN:=cSequencia
            Z17->Z17_CODPRO:=cProjNew
            Z17->Z17_ETAPA:=cEtapa
            Z17->Z17_RECURS:=cRecurso
            Z17->Z17_STATUS:=0
            Z17->Z17_DTCADA:=Date()
            Z17->Z17_HRCADA:=Time()
            Z17->Z17_NUSUCA:=cUsuNome
            Z17->Z17_DTALTE:=Date()
            Z17->Z17_HRALTE:=Time()
            Z17->Z17_NUSUAL:=cUsuNome
            Z17->Z17_FILIAL:= xFilial("Z17")
            Z17->Z17_DTPREN:= dDataPrev
            Z17->Z17_DIAUTE:= nDiasUteis
            
            If(lTemSubPro .and.(!Empty(cNewSubPro).and. cNewSubPro<>""))
                Z17->Z17_COSUPR:=cNewSubPro
            EndIf
            
            Z17->Z17_SEGSEQ:=cSegSeq
            Z17->Z17_DEPAPR:=cDepApr

		Z17->(MSUnlock())
        cNewSubPro:=""
        (cNomeQry)->(Dbskip())
        cIdEtapa:=Space(8)
        i+=1

	EndDo

Return

Static Function fRetSeqMen(cProjeto)

    Local cQuery:=""
    Local nRetorno:=0

    cQuery+=" SELECT TOP 1 "
    cQuery+="  	Z17.Z17_SEQUEN "
    cQuery+=" FROM "
    cQuery+="  	"+RetSqlName("Z17")+" Z17 "
    cQuery+=" WHERE "
    cQuery+="  	Z17.Z17_CODPRO = '"+cProjeto+"' "
    cQuery+="  	AND  "
    cQuery+="  	Z17.D_E_L_E_T_<>'*' "
    cQuery+=" 	AND "
    cQuery+=" 	Z17.Z17_SEGSEQ='1' "
    cQuery+=" ORDER BY "
    cQuery+=" 	CAST(Z17.Z17_SEQUEN AS INT) "

    If Select("QRYZ17SEQ") <> 0
		QRYZ17SEQ->(dbCloseArea())
	End

  	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ17SEQ"

	If (QRYZ17SEQ->(!Eof()))
        nRetorno:=Val(QRYZ17SEQ->Z17_SEQUEN)
    EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338A      บAutor  Willian Wamser    บ Data ณ  15/06/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por consultar o projeto pelo recno e    บฑฑ
ฑฑบDesc.     ณ retornar o c๓digo do projeto.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fRetCodPro(nRecno)

    Local cRetorno:=""

    DBSelectArea("Z15")
    DBGoTo(nRecno)
    cRetorno:=Z15->Z15_CODPRO
    DBCloseArea("Z15")

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED338A      บAutor  Willian Wamser    บ Data ณ  22/05/20    บฑฑ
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

    U_XPutSx1(cPerg,"01","C๓digo Projeto","","","mv_ch1","C",08,0,1,"G","","Z15M","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe o c๓digo do projeto que deseja copiar"},{""},{""})
    
    RestArea(aArea)

Return
