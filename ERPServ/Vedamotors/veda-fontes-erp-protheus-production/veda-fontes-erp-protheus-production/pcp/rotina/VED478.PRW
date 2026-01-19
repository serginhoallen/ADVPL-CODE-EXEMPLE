#include "protheus.ch"
#include "topconn.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED478 บ Autor ณ Willian Wamser        บ Data ณ  13/11/20    บฑฑ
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

User Function VED478()

	Aviso("Importa็ใo de dados","Ao criar a planilha crie as seguintes colunas em sequ๊ncia, conforme a lista abaixo. Caso desejar que determinado campo nใo seja alterado coloque '-' no valor do campo. Al้m disso, o arquivo deve ser do tipo de extensใo .CSV ."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+;
		"C๓digo do produto (B1_COD)"+Chr(13)+Chr(10)+;
		"Pre็o de venda (B1_PRV1)"+Chr(13)+Chr(10)+;
		"Percentual FCI (B1_YPERFCI)"+Chr(13)+Chr(10)+;
		"Custo Standard (B1_CUSTD)"+Chr(13)+Chr(10)+;
		"Origem do produto (B1_ORIGEM)"+Chr(13)+Chr(10)+;
		"Grupo de Tributa็ใo (B1_GRTRIB)"+Chr(13)+Chr(10)+;
		"Imp.Z.Franca (B1_IMPZFRC)"+Chr(13)+Chr(10)+;
		"Grupo de venda (B1_GRVENDA)"+Chr(13)+Chr(10)+;
		"Alํquota de IPI (B1_IPI)"+Chr(13)+Chr(10)+;
		"TE Padrใo (B1_TE)"+Chr(13)+Chr(10)+;
		"POS.IPI/NCM (B1_POSIPI)"+Chr(13)+Chr(10);
	,{"Ok"})
			
	MsgRun("Aguarde, validando os dados da planilha..",,{|| fImpExcel()})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED478  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida dados que vieram da planilha.                         ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fImpExcel()
	**************************
	Local aRecnos:={}
	Local lOK:=.T.
	Local i:=2
    Local lErro:=.F.
	Local cMensagem:=""
	Local j:=0
	
	MsgRun("Aguarde, lendo arquivo .CSV",,{|| aRecnos:=fLeArqu()})
	aProds:={}
	If len(aRecnos)>0

		If(lOk)

			SB1->(DBSetOrder(1))
			while (i<=len(aRecnos))
				/*
				1-B1_COD
				2-B1_PRV1
				3-B1_YPERFCI
				4-B1_CUSTD
				5-B1_ORIGEM
				6-B1_GRTRIB
				7-B1_IMPZFRC
				8-B1_GRVENDA
				9-B1_IPI
				10-B1_TE
				11-B1_POSIPI
				*/
				If(Len(aRecnos[i])<11)
					cMensagem+="A linha "+cValToChar(i)+" tem menos de 11 campos."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf (aRecnos[i][1]=='' .or. Empty(aRecnos[i][1]))
					cMensagem+="O c๓digo do produto da linha "+cValToChar(i)+" estแ vazio."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf (!U_ConsProd(aRecnos[i][1]))
					cMensagem+="O c๓digo "+aRecnos[i][1]+" da linha "+cValToChar(i)+" nใo existe no cadastro de produtos do Protheus."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][2]<>'-' .and. aRecnos[i][2]<>'' .and. !Empty(aRecnos[i][2]) .and. VAL(STRTRAN(aRecnos[i][2],',','.'))<0)
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'Pre็o de venda' menor que zero na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][3]<>'-' .and. aRecnos[i][3]<>'' .and. !Empty(aRecnos[i][3]) .and. VAL(STRTRAN(aRecnos[i][3],',','.'))<0)
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'Percentual FCI' menor que zero na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][4]<>'-' .and. aRecnos[i][4]<>'' .and. !Empty(aRecnos[i][4]) .and. VAL(STRTRAN(aRecnos[i][4],',','.'))<0)
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'Custo Standard' menor que zero na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][5]<>'-' .and. aRecnos[i][5]<>'' .and. !Empty(aRecnos[i][5]) .and. !U_ConSX5S0(aRecnos[i][5]))
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com a 'Origem' invแlida na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][6]<>'-' .and. aRecnos[i][6]<>'' .and. !Empty(aRecnos[i][6]) .and. !U_ConSX521(aRecnos[i][6]))
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'Grupo de tributa็ใo' invแlido na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][7]<>'-' .and. aRecnos[i][7]<>'' .and. !Empty(aRecnos[i][7]) .and. UPPER(aRecnos[i][7])<>'S' .and. UPPER(aRecnos[i][7])<>'N')
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com  'Imp.Z.Franca' invแlida na planilha, s๓ ้ aceito 'S' ou 'N'."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][8]<>'-' .and. aRecnos[i][8]<>'' .and. !Empty(aRecnos[i][8]) .and. !U_ConSZV(aRecnos[i][8]))
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'Grupo de venda' invแlido na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][9]<>'-' .and. aRecnos[i][9]<>'' .and. !Empty(aRecnos[i][9]) .and. VAL(STRTRAN(aRecnos[i][9],',','.'))<0)
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'Alํquota de IPI' menor que zero na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1
				ElseIf(aRecnos[i][10]<>'-' .and. aRecnos[i][10]<>'' .and. !Empty(aRecnos[i][10]) .and. !ExistCpo("SF4",aRecnos[i][10]))
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'TE Padrใo' invแlido na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1			
				ElseIf(aRecnos[i][11]<>'-' .and. aRecnos[i][11]<>'' .and. !Empty(aRecnos[i][11]) .and. !ExistCpo("SYD",aRecnos[i][11]))
					cMensagem+="Produto "+aRecnos[i][1]+" da linha "+cValToChar(i)+" estแ com o 'POS.IPI/NCM' invแlido na planilha."+Chr(13)+Chr(10)
					lOK:=.F.
					j+=1					
				Else	
						aadd(aProds,{aRecnos[i][1],;
						Iif(aRecnos[i][2]<>'-',Val(StrTran(aRecnos[i][2],",",".")),aRecnos[i][2]),;
						Iif(aRecnos[i][3]<>'-',Val(StrTran(aRecnos[i][3],",",".")),aRecnos[i][3]),;
						Iif(aRecnos[i][4]<>'-',Val(StrTran(aRecnos[i][4],",",".")),aRecnos[i][4]),;
						aRecnos[i][5],;
						aRecnos[i][6],;
						aRecnos[i][7],;
						aRecnos[i][8],;
						Iif(aRecnos[i][9]<>'-',Val(StrTran(aRecnos[i][9],",",".")),aRecnos[i][9]),;
						aRecnos[i][10],;
						aRecnos[i][11]})
				EndIf
				i+=1
			EndDo
		EndIf

		If(!lOk)
			Aviso("Importa็ใo de dados","O arquivo utilizado tem "+cValToChar(j)+" inconsist๊ncia(s). Por favor, verifique!"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem,{"Ok"},3)
			Aviso("Importa็ใo de dados","Opera็ใo abortada.",{"Ok"})
		Else
				i:=1
				If Aviso("Importa็ใo de dados","Encontrado(s) "+cValToChar(Len(aProds))+" produto(s) para atualizar. Deseja continuar?",{"Sim","Nao"})==1
					
					While(i<=Len(aProds))
						MsgRun("Aguarde, importando os dados do produto "+aProds[i][1],,{|| lErro:=AlteraSB1(aProds[i])})
						i+=1
					EndDo

					If(!lErro)
                		Aviso("Importa็ใo de dados","Dados importados com sucesso!",{"Ok"})				
                	Else
	                    Aviso("Importa็ใo de dados","Opera็ใo abortada.",{"Ok"})
					EndIf

				Else
					Aviso("Importa็ใo de dados","Opera็ใo abortada.",{"Ok"})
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
ฑฑบPrograma  VED478  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para gerenciar a inser็ใo na tabela AIA.			   ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static FUnction AlteraSB1(aProds)
		
    Local lErro:=.F.

    DbSelectArea("SB1")
    DBSetOrder(1)
    DbSeek(xFilial("SB1")+aProds[1])

    Begin Transaction
	
	    Reclock("SB1",.F.)
						
			/*
			2-B1_PRV1
			3-B1_YPERFCI
			4-B1_CUSTD
			5-B1_ORIGEM
			6-B1_GRTRIB
			7-B1_IMPZFRC
			8-B1_GRVENDA
			9-B1_IPI
			10-B1_TE
			11-B1_POSIPI
			*/

			If(cValToChar(aProds[2])<>'-' .and. cValToChar(aProds[2])<>'' .AND. !Empty(aProds[2]))
				SB1->B1_PRV1:=aProds[2]
			EndIf

			If(cValToChar(aProds[3])<>'-' .and. cValToChar(aProds[3])<>'' /*.AND. !Empty(aProds[3])*/)
				SB1->B1_YPERFCI:=aProds[3]
			EndIf

			If(cValToChar(aProds[4])<>'-' .and. cValToChar(aProds[4])<>'' .AND. !Empty(aProds[4]))
				SB1->B1_CUSTD:=aProds[4]
			EndIf
			
			If(aProds[5]<>'-' .and. aProds[5]<>'' .AND. !Empty(aProds[5]))
				SB1->B1_ORIGEM:=aProds[5]
			EndIf

			If(aProds[6]<>'-' .and. aProds[6]<>'' .AND. !Empty(aProds[6]))
				SB1->B1_GRTRIB:=aProds[6]
			EndIf

			If(aProds[7]<>'-' .and. aProds[7]<>'' .AND. !Empty(aProds[7]))
				SB1->B1_IMPZFRC:=aProds[7]
			EndIf

			If(aProds[8]<>'-' .and. aProds[8]<>'' .AND. !Empty(aProds[8]))
				SB1->B1_GRVENDA:=aProds[8]
			EndIf

			If(cValToChar(aProds[9])<>'-' .and. cValToChar(aProds[9])<>'' .AND. !Empty(aProds[9]))
				SB1->B1_IPI:=aProds[9]
			EndIf

			If(aProds[10]<>'-' .and. aProds[10]<>'' .AND. !Empty(aProds[10]))
				SB1->B1_TE:=aProds[10]
			EndIf

			If(aProds[11]<>'-' .and. aProds[11]<>'' .AND. !Empty(aProds[11]))
				SB1->B1_POSIPI:=aProds[11]
			EndIf
			
		SB1->(MSUnlock())
        
        If lErro
            DisarmTransaction()
        EndIf
    
    End Transaction 

Return lErro

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED478  บAutor  ณWillian Wamser    บ Data ณ  06/11/2020    บฑฑ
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
