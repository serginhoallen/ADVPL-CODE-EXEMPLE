#include "protheus.ch"
#include "topconn.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED367 บ Autor ณ Willian Wamser        บ Data ณ  13/11/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fonte criado para importar os produtos de uma planilha     บฑฑ
ฑฑบ          ณ CSV e gerando um novo pedido de compra, conforme os dados  บฑฑ
ฑฑบ          ณ dos parโmetros e planilha.								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VED367()

	Local aCabecalho:={}
	Local cPerg	:= 'VED367'
	
	fAjusteSx1(cPerg)
	If(Pergunte(cPerg,.T.))
		
		If(Empty(mv_par01) .or. mv_par01=='')
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo fornecedor.",{"Ok"})
			U_VED367()
		ElseIf(Empty(mv_par02) .or. mv_par02=='')
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo loja.",{"Ok"})
			U_VED367()
		ElseIf(!U_fConForn(mv_par01,mv_par02))
			Aviso("Importa็ใo de Planilha - Excel","O fornecedor mencionado nใo ้ valido. Por favor, verifique.",{"Ok"})
			U_VED367()
		ElseIf(Empty(mv_par03) .or. mv_par03=='')
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo condi็ใo de pagamento.",{"Ok"})
			U_VED367()
		ElseIf(!U_fCsConPg(mv_par03))
			Aviso("Importa็ใo de Planilha - Excel","A condi็ใo de pagamento mencionada nใo ้ vแlida. Por favor, verifique.",{"Ok"})
			U_VED367()
		ElseIf(Empty(mv_par04) .or. (mv_par04<>1 .AND. mv_par04<>2 .AND. mv_par04<>5 .AND. mv_par04<>6 .AND. mv_par04<>7 .AND. mv_par04<>8))
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo moeda com uma moeda vแlida.",{"Ok"})
			U_VED367()
		ElseIf(Empty(mv_par05))
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo data valida inicial.",{"Ok"})
			U_VED367()
        ElseIf(Empty(mv_par06))
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo data valida final.",{"Ok"})
			U_VED367()
        ElseIf(mv_par05>mv_par06)
			Aviso("Importa็ใo de Planilha - Excel","A data valida inicial nใo pode ser maior que a data valida final. Por favor, verifique.",{"Ok"})
			U_VED367()
        ElseIf(Empty(mv_par07) .or. mv_par07=='')
			Aviso("Importa็ใo de Planilha - Excel","Por favor, preencha o campo c๓digo da tabela.",{"Ok"})
			U_VED367()
		ElseIf(fConTabAIA(mv_par07,mv_par01,mv_par02))
			Aviso("Importa็ใo de Planilha - Excel","Por favor, verifique o c๓digo de tabela mencionado, ele jแ existe para este fornecedor.",{"Ok"})
			U_VED367()
        Else

			Aviso("Importa็ใo de Planilha - Excel","Ao criar a planilha coloque a primeira coluna como c๓digo do produto e com o cabe็alho chamado 'Produto', a segunda coluna coloque a quantidade necessแria e com o cabe็alho chamado 'Qtde', a terceira coluna deverแ ser criada com o nome 'Valor'. Al้m disso, o arquivo deve ser do tipo de extensใo .CSV .",{"Ok"})

			//Alimenta aCabecalho com os dados do cabe็alho.
			
			AAdd(aCabecalho,mv_par01)
			AAdd(aCabecalho,mv_par02)
			AAdd(aCabecalho,mv_par03)
			AAdd(aCabecalho,mv_par04)
            AAdd(aCabecalho,mv_par05)
            AAdd(aCabecalho,mv_par06)
            AAdd(aCabecalho,mv_par07)
						
			MsgRun("Aguarde, importando a lista de pre็o para o sistema..",,{|| fImpExcel(aCabecalho)})

		EndIf
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED366      บAutor  Willian Wamser    บ Data ณ  09/11/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria็ใo dos parโmetros dentro da SX1.                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAjusteSx1(cPerg)
**********************************

	U_xPutSx1(cPerg,"01","Fornecedor"		    ,"","","mv_ch1","C",6,0,1,"C","","FOR","","","mv_par01","","","","","","","","","","","","","","","","")
	U_xPutSx1(cPerg,"02","Loja"		    	    ,"","","mv_ch2","C",2,0,1,"C","","","","","mv_par02","","","","","","","","","","","","","","","","")
	U_xPutSx1(cPerg,"03","Cond. Pagamento"	    ,"","","mv_ch3","C",3,0,1,"C","","SE4VED","","","mv_par03","","","","","","","","","","","","","","","","")
	U_xPutSx1(cPerg,"04","Moeda"		        ,"","","mv_ch4","N",2,0,1,"C","","","","","mv_par04","","","","","","","","","","","","","","","","")
    U_xPutSx1(cPerg,"05","Dt. Vld. Inicial"		,"","","mv_ch5","D",8,0,1,"C","","","","","mv_par05","","","","","","","","","","","","","","","","")
    U_xPutSx1(cPerg,"06","Dt. Vld. Final"		,"","","mv_ch6","D",8,0,1,"C","","","","","mv_par06","","","","","","","","","","","","","","","","")
    U_xPutSx1(cPerg,"07","C๓d. Nova Tabela"		,"","","mv_ch7","C",3,0,1,"C","","","","","mv_par07","","","","","","","","","","","","","","","","")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED367  บAutor  ณWillian Wamser    บ Data ณ  13/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica sigla da tabela jแ existe na AIA010.                ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConTabAIA(cSigla,cCodForn,cLoja)
	
	Local cQuery:=""
	Local lRetorno:=.F.

    cQuery+=" SELECT "
    cQuery+="    AIA_CODTAB "
    cQuery+=" FROM "
    cQuery+="   "+RetSqlName("AIA")+" AIA "
    cQuery+=" WHERE "
    cQuery+="   AIA.AIA_CODTAB='"+cSigla+"' "
    cQuery+="   AND "
    cQuery+="   AIA.AIA_CODFOR='"+cCodForn+"' "
    cQuery+="   AND "
    cQuery+="   AIA.AIA_LOJFOR='"+cLoja+"' "
    cQuery+="   AND "
    cQuery+="   AIA.AIA_FILIAL='"+xFilial("AIA")+"' "
    cQuery+="   AND "
    cQuery+="   AIA.D_E_L_E_T_<>'*' "

	If Select("QRYAIA") <> 0
		QRYAIA->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYAIA"

	If(QRYAIA->(!Eof()))
		lRetorno:=.T.
	EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED367  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados que vieram da planilha.                         ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImpExcel(aCabecalho)
	**************************
	Local aRecnos:={}
	Local lOK:=.T.
	Local i:=2
    Local lErro:=.F.
	Local cMensagem:=""
	Local j:=0
	
	aRecnos:=fLeArqu()
	aProds:={}
	If len(aRecnos)>0

		DA1->(DBSetOrder(1))
		SB1->(DBSetOrder(1))
	
    	/// Valida็ใo dos dados importados

		while (i<=len(aRecnos))
			
			If (!U_ConsProd(aRecnos[i][1]))
				cMensagem+="O c๓digo "+aRecnos[i][1]+" da linha "+cValToChar(i)+" nใo existe como um produto no Protheus."+Chr(13)+Chr(10)
				lOK:=.F.
				j+=1
			ElseIf(Len(aRecnos[i])=1) 
				cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" nใo tem a coluna de quantidade e valor na planilha."+Chr(13)+Chr(10)
				lOK:=.F.
				j+=1
			ElseIf(Len(aRecnos[i])=2) 
				cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" nใo tem a coluna de valor na planilha."+Chr(13)+Chr(10)
				lOK:=.F.
				j+=1
			ElseIf(VAL(STRTRAN(aRecnos[i][3],',','.'))<=0)
				cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o valor menor ou igual a zero na planilha."+Chr(13)+Chr(10)
				lOK:=.F.
				j+=1
			Endif		

			If(Len(aRecnos[i])=3)
				aadd(aProds,{aRecnos[i][1],Val(StrTran(aRecnos[i][2],",",".")),Val(StrTran(aRecnos[i][3],",","."))})
            ElseIf(Len(aRecnos[i])=2)
                aadd(aProds,{aRecnos[i][1],Val(StrTran(aRecnos[i][2],",","."))})
            ElseIf(Len(aRecnos[i])=1)
                aadd(aProds,{aRecnos[i][1]})
			EndIf

			i+=1
		EndDo

		If(!lOk)

			Aviso("Importa็ใo de Planilha - Excel","O arquivo utilizado tem "+cValToChar(j)+" inconsist๊ncia(s). Por favor, verifique!"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem,{"Ok"},3)

			Aviso("Importa็ใo de Planilha - Excel","Opera็ใo abortada.",{"Ok"})
						
		EndIf

		If (lOK)

				lErro:=fInsereAIA(aProds,aCabecalho)
				
                If(!lErro)
                	Aviso("Importa็ใo de Planilha - Excel","Produtos importados com sucesso!",{"Ok"})
					
					DbSelectArea("AIA")
					dbSetOrder(1)
					DbSeek(xFilial("AIA")+aCabecalho[1]+aCabecalho[2]+aCabecalho[7])//AIA_FILIAL+AIA_CODFOR+AIA_LOJFOR+AIA_CODTAB
			 
					Com010Tab(,,2)
                Else
                    Aviso("Importa็ใo de Planilha - Excel","Opera็ใo abortada.",{"Ok"})
				EndIf
		Endif
	Else
		Alert("Falha na leitura do arquivo CSV!")
		Return .F.
		
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED367  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerenciar a inser็ใo na tabela AIA.			   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static FUnction fInsereAIA(aProds,aCabecalho)
		
    Local cNomeForne:=""
    Local lErro:=.F.

    DbSelectArea("SA2")
    DBSetOrder(1)
    DbSeek(xFilial("SA2")+aCabecalho[1]+aCabecalho[2])
    cNomeForne:= AllTrim(SUBSTR(SA2->A2_NOME,1,11))

    Begin Transaction
	
	    Reclock("AIA",.T.)
						
            AIA->AIA_CODFOR:=aCabecalho[1]
            AIA->AIA_LOJFOR:=aCabecalho[2]
            AIA->AIA_CONDPG:=aCabecalho[3]
            AIA->AIA_CODTAB:=aCabecalho[7]
            AIA->AIA_DESCRI:= cNomeForne+" "+DtoC(aCabecalho[5])+">"+DtoC(aCabecalho[6])// 13/11/20>27/11/20
            AIA->AIA_DATDE:=aCabecalho[5]
            AIA->AIA_DATATE:=aCabecalho[6]
            AIA->AIA_FILIAL:=xFilial("AIA")
			
		AIA->(MSUnlock())

        lErro:=fInsereAIB(aProds,aCabecalho)
        If lErro
            DisarmTransaction()
        EndIf
    
    End Transaction 

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED367  บAutor  ณWillian Wamser    บ Data ณ  13/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerenciar a inser็ใo na tabela AIB.			   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static FUnction fInsereAIB(aProds,aCabecalho)

    Local i:=1
	Local cItem:="0001"
    Local lErro:=.F.
		
    Begin Transaction
	
	while (i<=Len(aProds))

        /*If(Len(aProds[i])=3)    
            If(aProds[i][3]>0)    */
                Reclock("AIB",.T.)
                
                    AIB->AIB_ITEM:=cItem
                    AIB->AIB_FILIAL:=xFilial("AIB")
                    AIB->AIB_CODFOR:=aCabecalho[1]
                    AIB->AIB_LOJFOR:=aCabecalho[2]
                    AIB->AIB_CODTAB:=aCabecalho[7]
                    AIB->AIB_CODPRO:=aProds[i][1]
                    AIB->AIB_PRCCOM:=aProds[i][3]
                    AIB->AIB_QTDLOT:=aProds[i][2]//999999.99
                    AIB->AIB_INDLOT:='000000000999999.99'
                    AIB->AIB_MOEDA:=aCabecalho[4]
                    AIB->AIB_DATVIG:=DataValida(DaySum(date(), 1))
                    AIB->AIB_FRETE:=0
                    
                AIB->(MSUnlock())
            /*Else
                Aviso("Importa็ใo de Planilha - Excel","Produto "+aProds[i][1]+" esta com o valor valor 0 na planilha. Por favor, verifique.",{"Ok"})
                lErro:=.T.
                DisarmTransaction()
                Exit
            EndIf
        Else
            Aviso("Importa็ใo de Planilha - Excel","Produto "+aProds[i][1]+" nใo tem a coluna de valor na planilha. Por favor, verifique.",{"Ok"})	
            lErro:=.T.
            DisarmTransaction()
            Exit
        EndIF*/
        
        i+=1
		cItem:=Soma1(cItem)

	EndDo

    End Transaction 

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED367  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa importa็ใo de dados da planilha e retorna.          ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fLeArqu()
	*************************

	Local cMascara  := "*.csv"
	Local cTitulo   := "Escolha a planilha CSV"
	Local nMascpad  := 0
	Local cDirini   := "\"
	Local lSalvar   := .T. /*.fabriF. = Salva || .T. = Abre*/
	Local nOpcoes   := GETF_LOCALHARD
	Local lArvore   := .F. /*.T. = apresenta o แrvore do servidor || .F. = nใo apresenta*/
	Local aLinha
	Local aRecnos	:={}

	targetDir := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes, lArvore)

	nHandle:=FT_FUSE(targetDir)  //abrir

	If nHandle==-1
		Aviso("Erro de abertura","Falha na abertura do arquivo selecionado!",{"Voltar"})
		Return aRecnos
	Endif

	FT_FGOTOP() //vai para o topo

	Procregua(FT_FLASTREC())  //quantos registros para ler

	While !FT_FEOF()
		IncProc()

		//Capturar dados
		cLinha := AllTrim(Upper(FT_FREADLN()))  //lendo a linha

		aLinha := StrTokArr(cLinha,";")

		aadd(aRecnos,aLinha)

		FT_FSKIP()   //proximo registro no arquivo txt
	End

	FT_FUSE()  //fecha o arquivo txt

Return aRecnos
