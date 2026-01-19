#INCLUDE "rwmake.ch"

User Function VED012

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED012 บ Autor ณ Leonardo J Koerich Jr บ Data ณ  17/07/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Importacao do Arquivo de Contas a Receber                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaadv                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑObservacao ณ Criar uma Naturera Financeira "999"                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cPerg       := "VED012"
Private oLeTxt

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de processamento.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

@ 200,1 TO 380,490 DIALOG oLeTxt TITLE OemToAnsi("Leitura de Arquivo Texto")
@ 10,018 Say " Este programa ira ler o conteudo de um arquivo texto, conforme"
@ 18,018 Say " os parametros definidos pelo usuario, com os registros do arquivo"
@ 26,018 Say " Contas a Receber                                                 "

@ 70,128 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 70,158 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)
@ 70,188 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)

ValidPerg()

Activate Dialog oLeTxt Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OKLETXT  บ Autor ณ AP5 IDE            บ Data ณ  16/07/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao chamada pelo botao OK na tela inicial de processamenบฑฑ
ฑฑบ          ณ to. Executa a leitura do arquivo texto.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function OkLeTxt

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Abertura do arquivo texto                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private nHdl    := fOpen(mv_par01,68)

Private cEOL    := "CHR(13)+CHR(10)"
If Empty(cEOL)
	cEOL := CHR(13)+CHR(10)
Else
	cEOL := Trim(cEOL)
	cEOL := &cEOL
Endif

If nHdl == -1
	MsgAlert("O arquivo de nome "+AllTrim(mv_par01)+" nao pode ser aberto! Verifique os parametros.","Atencao!")
	Return
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa a regua de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunCont() },"Processando Arquivo de Contas a Receber...")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ RUNCONT  บ Autor ณ AP5 IDE            บ Data ณ  16/07/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunCont

Local nTamFile, nTamLin, cBuffer, nBtLidos

nTamFile := fSeek(nHdl,0,2)
fSeek(nHdl,0,0)
nTamLin  := 194+Len(cEOL)
cBuffer  := Space(nTamLin) // Variavel para criacao da linha do registro para leitura

nBtLidos := fRead(nHdl,@cBuffer,nTamLin) // Leitura da primeira linha do arquivo texto

ProcRegua(nTamFile) // Numero de registros a processar

While nBtLidos >= nTamLin
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Incrementa a regua                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	IncProc("Titulo: "+Substr(cBuffer,7,6))
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava os campos obtendo os valores da linha lida do arquivo texto.  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	dbSelectArea("SE1")
	RecLock("SE1",.T.)
	
	SE1->E1_FILIAL	:= xFilial("SE1")         			//	C	2	0	Filial do Sistema
	SE1->E1_PREFIXO	:= Substr(cBuffer,14,3)   			//	C	3	0	Prefixo do titulo
	SE1->E1_NUM	    := Substr(cBuffer,7,6)    			//	C	6	0	Numero do Titulo
	SE1->E1_PARCELA	:= Substr(cBuffer,13,1)   			//	C	1	0	Parcela do Titulo
	SE1->E1_TIPO	:= Substr(cBuffer,183,3)  			//	C	3	0	Tipo do titulo
	SE1->E1_NATUREZ	:= "999"                  			//	C	10	0	Codigo da natureza
	If Substr(cBuffer,152,3) == "50 "
		SE1->E1_PORTADO	:= "001"		
	Else
		SE1->E1_PORTADO	:= Substr(cBuffer,152,3)  		//	C	3	0	Codigo do portador
	Endif
	SE1->E1_AGEDEP	:= Posicione("SA6",1,xFilial("SA6")+Substr(cBuffer,152,3),"A6_AGENCIA")  //	C	5	0	Agencia Depositaria
	SE1->E1_CLIENTE	:= Substr(cBuffer,1,6)    			//	C	6	0	Codigo do Cliente
	SE1->E1_LOJA	:= "01"                   			//	C	2	0	Loja do Cliente
	SE1->E1_NOMCLI	:= Posicione("SA1",1,xFilial("SA1")+Substr(cBuffer,1,6)+"01","A1_NOME")  //	C	20	0	Nome Reduzido do Cliente
	SE1->E1_EMISSAO	:= STOD(Substr(cBuffer,19,8))       //	D	8	0	Data de Emissao do Titulo
	SE1->E1_VENCTO	:= STOD(Substr(cBuffer,27,8))       //	D	8	0	Vencimento do Titulo
	SE1->E1_VENCREA	:= DATAVALIDA(SE1->E1_VENCTO)       //	D	8	0	Vencimento real do Titulo
	SE1->E1_VALOR	:= Val(Substr(cBuffer,43,17)) /100  //	N	17	2	Valor do Titulo
	SE1->E1_IRRF	:= 0.00  							//	N	14	2	Valor do IRRF
	SE1->E1_ISS	    := 0.00  							//	N	14	2	Valor do ISS
	SE1->E1_NUMBCO	:= Substr(cBuffer,161,15)  			//	C	15	0	No. do Titulo no Banco
	SE1->E1_INDICE	:= Space(3)  						//	C	3	0	Cod da Tabela de Reajuste
	SE1->E1_BAIXA	:= STOD(Substr(cBuffer,186,8))  	//	D	8	0	Data de Baixa do Titulo
	SE1->E1_NUMBOR	:= Space(6)  						//	C	6	0	Numero do Bordero
	SE1->E1_DATABOR	:= CTOD("  /  /  ") 				//	D	8	0	Data do Bordero
	SE1->E1_EMIS1	:= dDataBase  						//	D	8	0	Data de Contabilizacao
	SE1->E1_HIST	:= "IMP./CONVERSAO DE DADOS"  		//	C	25	0	Historico do Tํtulo
	SE1->E1_LA	    := " "        						//	C	1	0	Identificador de LA
	SE1->E1_LOTE	:= Space(4)   						//	C	4	0	Lote Contabil
	SE1->E1_MOTIVO	:= Space(20)  						//	C	20	0	Motivo do nao pagamento
	SE1->E1_MOVIMEN	:= STOD(Substr(cBuffer,144,8))  	//	D	8	0	Data da ultima movimentac
	SE1->E1_OP	    := Space(11)  						//	C	11	0	Ordem de producao
	If Substr(cBuffer,17,1) # "9"
		SE1->E1_SITUACA	:= Substr(cBuffer,17,1)  		//	C	1	0	Situacao do titulo
	Else
		SE1->E1_SITUACA	:= "1"
	Endif
	SE1->E1_CONTRAT	:= Space(15)  						//	C	15	0	Contrato com banco
	SE1->E1_SUPERVI	:= Space(6)   						//	C	6	0	Codigo do Supervisor
	SE1->E1_VEND1	:= Substr(cBuffer,155,6)  			//	C	6	0	Codigo do Vendedor 1
	SE1->E1_VEND2	:= Space(6)  						//	C	6	0	Codigo do Vendedor 2
	SE1->E1_VEND3	:= Space(6)  						//	C	6	0	Codigo do Vendedor 3
	SE1->E1_VEND4	:= Space(6)  						//	C	6	0	Codigo do Vendedor 4
	SE1->E1_VEND5	:= Space(6)  						//	C	6	0	Codigo do Vendedor 5
	SE1->E1_COMIS1	:= 0.00  	 						//	N	6	2	% da Comissao 1
	SE1->E1_COMIS2	:= 0.00  							//	N	6	2	% da Comissao 2
	SE1->E1_COMIS3	:= 0.00  							//	N	6	2	% da Comissao 3
	SE1->E1_COMIS4	:= 0.00  							//	N	6	2	% da Comissao 4
	SE1->E1_COMIS5	:= 0.00  							//	N	6	2	% da Comissao 5
	SE1->E1_DESCONT	:= Val(Substr(cBuffer,77,17))/100  	//	N	17	2	Desconto concedido
	SE1->E1_MULTA	:= 0.00  							//	N	17	2	Valor da Multa
	SE1->E1_JUROS	:= Val(Substr(cBuffer,111,17))/100  //	N	17	2	Valor do Juros
	SE1->E1_CORREC	:= 0.00  							//	N	17	2	Valor da Correcao
	SE1->E1_VENCORI	:= STOD(Substr(cBuffer,35,8))      	//	D	8	0	Vencimento Original
	SE1->E1_CONTA	:= Posicione("SA6",1,xFilial("SA6")+Substr(cBuffer,152,3),"A6_NUMCON")  //	C	10	0	Numero da Conta Corrente
	SE1->E1_VALJUR	:= 0.00  							//	N	14	2	Taxa Permanencia Diaria
	SE1->E1_PORCJUR	:= 0.00  							//	N	5	2	Porcentual Juros Diario
	SE1->E1_MOEDA	:= Val(Substr(cBuffer,176,2))  		//	N	2	0	Moeda do Titulo
	SE1->E1_BASCOM1 := 0.00      						//	N	17	2	Base da Comis. do Vend. 1
	SE1->E1_BASCOM2	:= 0.00      						//	N	17	2	Base da Comis. do Vend. 2
	SE1->E1_BASCOM3	:= 0.00      						//	N	17	2	Base da Comis. do Vend. 3
	SE1->E1_BASCOM4	:= 0.00      						//	N	17	2	Base da Comis. do Vend. 4
	SE1->E1_BASCOM5	:= 0.00      						//	N	17	2	Base da Comis. do Vend. 5
	SE1->E1_FATPREF	:= Space(3)  						//	C	3	0	Prefixo da Fatura gerada
	SE1->E1_FATURA	:= Space(6)  						//	C	6	0	Numero da Fatura
	If !Empty(Substr(cBuffer,144,8))  	 				//	C	2	0	Identificador de Selecao
		SE1->E1_OK	    := "0W"
	Else
		SE1->E1_OK	    := Space(2)
	Endif
	SE1->E1_PROJETO	:= Space(6)  						//	C	6	0	Codigo do Projeto
	SE1->E1_CLASCON	:= Space(5)  						//	C	5	0	Classificacao
	SE1->E1_VALCOM1	:= Val(Substr(cBuffer,128,16))/100  //	N	16	2	Valor comissao vend. 1
	SE1->E1_VALCOM2	:= 0.00        						//	N	16	2	Valor comissao vend. 2
	SE1->E1_VALCOM3	:= 0.00        						//	N	16	2	Valor comissao vend. 3
	SE1->E1_VALCOM4	:= 0.00        						//	N	16	2	Valor comissao vend. 4
	SE1->E1_VALCOM5	:= 0.00        						//	N	16	2	Valor comissao vend. 5
	SE1->E1_OCORREN	:= Space(2)    						//	C	2	0	Codigo Ocorrencia CNAB
	SE1->E1_INSTR1	:= Space(2)    						//	C	2	0	Instrucao primaria CNAB
	SE1->E1_INSTR2	:= Space(2)    						//	C	2	0	Instrucao secundaria CNAB
	SE1->E1_PEDIDO	:= Space(6)    						//	C	6	0	Numero do Pedido
	SE1->E1_DTVARIA	:= CTOD("  /  /  ") 				//	D	8	0	Data da ultima variacao
	SE1->E1_VARURV	:= 0.00        						//	N	16	2	Valor da Variacao Apurada
	SE1->E1_VLCRUZ	:= Val(Substr(cBuffer,43,17)) /100  //	N	17	2	Valor na moeda nacional
	SE1->E1_DTFATUR	:= CTOD("  /  /  ")        			//	D	8	0	Data Faturamento
	SE1->E1_NUMNOTA	:= Substr(cBuffer,7,6)  			//	C	6	0	Numero da Nota Fiscal
	SE1->E1_SERIE	:= Substr(cBuffer,14,3) 			//	C	3	0	Serie da Nota Fiscal
    if SE1->E1_BAIXA > ctod("01/01/80")
    	SE1->E1_STATUS	:= "B"         						//	C	1	0	Status
   		SE1->E1_VALLIQ	:= Val(Substr(cBuffer,94,17))/100  	//	N	17	2	Valor Liquido da Baixa
		SE1->E1_SALDO	:= 0.00       						//	N	17	2	Saldo a Receber
    Else
    	SE1->E1_STATUS	:= "A"         						//	C	1	0	Status
   		SE1->E1_VALLIQ	:= 0.00                         	//	N	17	2	Valor Liquido da Baixa
		SE1->E1_SALDO	:= SE1->E1_VALOR     				//	N	17	2	Saldo a Receber
    EndIf
	SE1->E1_ORIGEM	:= "MATA460"   						//	C	8	0	Origem do Tํtulo
	SE1->E1_IDENTEE	:= Space(6)    						//	C	6	0	Ident da Comp entre Cart
	SE1->E1_NUMCART	:= Space(19)   						//	C	19	0	N๚mero do Cartไo
	SE1->E1_FLUXO	:= Space(1)    						//	C	1	0	Fluxo de Caixa
	SE1->E1_DESCFIN	:= 0.00        						//	N	5	2	Desconto Financeiro
	SE1->E1_DIADESC	:= 0           						//	N	2	0	Dias para Desconto
	SE1->E1_CARTAO	:= Space(16)   						//	C	16	0	Nro. Cartao de Credito
	SE1->E1_CARTVAL	:= CTOD("  /  /  ")    				//	D	8	0	Data de Validade do CC
	SE1->E1_CARTAUT	:= Space(6) 						//	C	6	0	Autoriza็ฆo do CC
	SE1->E1_ADM	    := Space(6) 						//	C	3	0	Adm. de Cartao de Credito
	SE1->E1_VLRREAL	:= 0.00     						//	N	17	2	Valor Real do Titulo
	SE1->E1_TRANSF	:= Space(15)						//	C	15	0	Numero do docto. transf.
	SE1->E1_BCOCHQ	:= Space(3)							//	C	3	0	Banco Cheque Liquidacao
	SE1->E1_AGECHQ	:= Space(5) 						//	C	5	0	Agencia Cheque Liquidacao
	SE1->E1_CTACHQ	:= Space(10)						//	C	10	0	Conta Cheque Liquidacao
	SE1->E1_NUMLIQ	:= Space(6) 						//	C	6	0	Numero da Liquidacao
	SE1->E1_ORDPAGO	:= Space(6) 						//	C	6	0	Campo para Localiza็๖es
	SE1->E1_INSS	:= 0.00     						//	N	14	2	Valor INSS
	SE1->E1_FILORIG	:= "01"     						//	C	2	0	Filial de Origem
	SE1->E1_TIPOFAT	:= Space(3) 						//	C	3	0	Tipo da Fatura
	SE1->E1_TIPOLIQ	:= Space(3) 						//	C	3	0	Tipo gerado p/Liquidacao
	SE1->E1_CSLL	:= 0.00     						//	N	14	2	Valor CSLL
	SE1->E1_COFINS	:= 0.00     						//	N	14	2	Valor COFINS
	SE1->E1_PIS	    := 0.00     						//	N	14	2	Valor PIS
	
	MSUnLock("SE1")
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Leitura da proxima linha do arquivo texto.                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	nBtLidos := fRead(nHdl,@cBuffer,nTamLin) // Leitura da proxima linha do arquivo texto
	
	dbSkip()
EndDo

MsgBox("Importacao de Dados Realizado com Sucesso!!!","Informacao","INFO")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ O arquivo texto deve ser fechado, bem como o dialogo criado na fun- ณ
//ณ cao anterior.                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

fClose(nHdl)
Close(oLeTxt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณVALIDPERG บ Autor ณ AP5 IDE            บ Data ณ  16/07/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Verifica a existencia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessario (caso nao existam).                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

aAdd(aRegs,{cPerg,"01","Caminho ?","","","mv_ch1","C",30,0,0,"G","","mv_par01","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
