#INCLUDE "RWMAKE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMP_CLI   ºAutor  ³Jose Luis Vergani   º Data ³  30/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que realiza a importacao das informacoes dos cadas-º±±
±±º          ³tros de clientes (prospects, concorrencia, alteracao de cli-º±±
±±º          ³entes de base e informacoes relacionadas)                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Utilizacao                                                 º±±
±±º_cVendedor³ Codigo do vendedor referente a importacao                  º±±
±±º_cSequen  ³ Sequencia que define o arquivo a ser importado             º±±
±±º_aArqTrb  ³ Array com relacao de arquivos temporarios                  º±±
±±º_cDir     ³ Endereco dos arquivos a serem importados                   º±±
±±º_lImpCli  ³ Variavel booleana que define se o relatorio sera impresso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³IMPORTACAO DAS INFORMACOES DE CLIENTES         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
USER FUNCTION Imp_CLI(_cVendedor, _cSequen, _aArqTrb, _cDir, _lImpCli, _xMailCoord, _lImpProsp, _lImpConc)

Local _aArea     := GetArea()
Local _aAreaTmp  := {}
Local _aAreaTrb3 := {}
Local _aAreaTrb4 := {}
Local _aAreaTrb5 := {}
Local _aAreaTrb6 := {}
Local _aAreaTrb7 := {}
Local _aAreaTrb8 := {}
Local _aAreaTrb9 := {}
Local _aAreaTrbA := {}
Local _tmpCod    := ""
Local _cCliente  := "######"

Private _aItens  := {}

/*
ARQUIVOS TRATADOS NESTA ROTINA:

XXXCCLIP.SEQ --- Concorrentes Alterados do Cliente
MCLIXXX.SEQ  --- Itens de Merchandisign X Cliente
MOROTXXX.SEQ --- Motivos de Atendimento Fora do Roteiro
CLINXXX.SEQ  --- Clientes Novos (Prospectados), Alteracao de Clientes e Alteracao de Prospectados ja Cadastrados
CONTEXXX.SEQ --- Contrato de Cliente da Concorrencia
CLIXXX.SEQ   --- Clientes Exclusivos da Concorrencia Novos, Alterados ou Convertidos em Prospectados
CONPRXXX.SEQ --- Conservadora para Prospectado ?
VIPRXXX.SEQ  --- Visita a Cliente Prospectado ?
*/

//Cria Arquivo Trabalho - Concorrentes do Cliente
_cArquivo   := _cDir+"\"+Alltrim(_cVendedor)+"CCLIP."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb05 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb05, {{"CCLIP01","C", 08,0}, ;  // Codigo do Cliente
	{"CCLIP02","C", 14,0}, ;  // CNPJ/CPF do cliente
	{"CCLIP03","C", 08,0}}, ; // Codigo do Concorrente
	{"CCLIP01"}, ;            //INDICE -> Codigo do Cliente
	_aArqTrb)
	
	DbSelectArea(cArqTrb05)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
	
	//CONCORRENTES ALTERADOS DO CLIENTE
	_aAreaTrb5 := GetArea()
	DbSelectArea(cArqTrb05)
	
	(cArqTrb5)->(DbGoTop())
	Do While !(cArqTrb05)->(EOF())
		
		_cNomConc := ""
		
		//BUSCA O NOME DO CONCORRENTE
		DbSelectArea("AC3")
		DbSetOrder(1)
		If DbSeek(xFilial("AC3")+(cArqTrb05)->CCLIP03)
			_cNomConc := SA3->AC3_NOME
		End If
		
		Incproc("Importando concorrentes dos clientes..."+ALLTRIM(_cNomConc))
		
		//ATUALIZA O CADASTRO DO CLIENTE
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+RIGHT((cArqTrb05)->CCLIP01,6))
			Reclock("SA1",.F.)
			SA1->A1_CODCONC  := RIGHT((cArqTrb05)->CCLIP03,6)
			SA1->A1_CONCOR   := _cNomConc
			MsUnlock("SA1")
		End If
		
		(cArqTrb05)->(DbSkip())
	End Do
	RestArea(_aAreaTrb5)
End If

//Cria Arquivo Trabalho - Itens Merchandising x Cliente
_cArquivo   := _cDir+"\MCLI"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb07 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb07, {{"MCLI01","C", 08,0}, ;  //Codigo do Cliente
											{"MCLI02","N", 04,0}, ;  //Quantidade Excluida
											{"MCLI03","C", 06,0}, ;  //Codigo do Item de Merchandising
											{"MCLI04","C", 08,0}, ;  //Data da Inclusao do Item
											{"MCLI05","C", 08,0}}, ; //Data da Exclusao do Item
											{"MCLI01"}, ;            //INDICE -> Codigo do Cliente
											_aArqTrb)
	
	DbSelectArea(cArqTrb07)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
	
	//ITENS DE MERCHANDISING X CLIENTES
	_aAreaTrb7 := GetArea()
	DbSelectArea(cArqTrb07)
	(cArqTrb07)->(DbGoTop())
	
	DbSelectArea(cArqTrb07)
	DbSetOrder(1)
	Do While !(cArqTrb07)->(EOF())
		
		IncProc("Importando Itens de Merchandising X Clientes.....")
		
		_cCliente := RIGHT((cArqTrb07)->MCLI01,6)
		
		DbSelectArea("SZO")
		DbSetOrder(1)
		If !(DbSeek(xFilial("SZO")+RIGHT((cArqTrb07)->MCLI01,6)+(cArqTrb07)->MCLI03))
			If !Empty((cArqTrb07)->MCLI05) .And. (cArqTrb07)->MCLI05 != "00000000" //EXCLUSAO DO ITEM
				If (cArqTrb07)->MCLI02 == SZO->ZO_QUANT //SE A QUANTIDADE A EXCLUIR FOR IGUAL A CADASTRADA ELIMINA O REGISTRO
					
					//PRODUTO             DESCRICAO       TIPO DA OPERACAO    QUANTIDADE            DATA DA OPERACAO
					AADD(_aItens, {(cArqTrb07)->MCLI03, SZO->ZO_DESCRI, "EXCLUSAO",         (cArqTrb07)->MCLI02  ,STOD((cArqTrb07)->MCLI05)})
					
					RecLock("SZO",.F.)
					DbDelete()
					MsUnlock("SZO")
				ElseIf (cArqTrb07)->MCLI02 < SZO->ZO_QUANT //SE A QUANTIDADE A EXCLUIR FOR MENOR QUE A CADASTRADA DIMINUI DO TOTAL
					
					//PRODUTO             DESCRICAO       TIPO DA OPERACAO    QUANTIDADE            DATA DA OPERACAO
					AADD(_aItens, {(cArqTrb07)->MCLI03, SZO->ZO_DESCRI, "EXCLUSAO",         (cArqTrb07)->MCLI02  ,STOD((cArqTrb07)->MCLI05)})
					
					RecLock("SZO",.F.)
					SZO->ZO_QUANT -= (cArqTrb07)->MCLI02
					MsUnlock("SZO")
				Else //SE A QUANTIDADE A EXCLUIR FOR MAIOR QUE A CADASTRADA EMITE UM E-MAIL DE ALERTA
					//PRODUTO             DESCRICAO       TIPO DA OPERACAO    QUANTIDADE           DATA DA OPERACAO
					AADD(_aItens, {(cArqTrb07)->MCLI03, SZO->ZO_DESCRI, "PROBLEMA",         (cArqTrb07)->MCLI02, STOD((cArqTrb07)->MCLI05)})
				End If
				
			Else
				RecLock("SZO",.T.)
				SZO->ZO_FILIAL  := xFilial("SZO")
				SZO->ZO_CLIENTE := RIGHT((cArqTrb07)->MCLI01,6)
				SZO->ZO_LOJA    := "01"
				SZO->ZO_NOME    := fBuscaCpo("SA1", 1, xFilial("SA1")+RIGHT((cArqTrb07)->MCLI01,6)+"01", "A1_NOME")
				SZO->ZO_PRODUTO := (cArqTrb07)->MCLI03
				SZO->ZO_DESCRI  := fBuscaCpo("SB1",1,xFilial("SB1")+(cArqTrb07)->MCLI03,"B1_DESC")
				SZO->ZO_QUANT   := (cArqTrb07)->MCLI02
				SZO->ZO_DATA    := IIF(EMPTY(STOD((cArqTrb07)->MCLI04)) .Or. (cArqTrb07)->MCLI04 == "00000000", dDataBase, STOD((cArqTrb07)->MCLI04) )
				MsUnlock("SZO")
				
				//PRODUTO             DESCRICAO       TIPO DA OPERACAO    QUANTIDADE            DATA DA OPERACAO
				AADD(_aItens, {(cArqTrb07)->MCLI03, SZO->ZO_DESCRI, "INCLUSAO"       ,  (cArqTrb07)->MCLI02,  STOD((cArqTrb07)->MCLI04)})
			End If
		End If
		
		(cArqTrb07)->(DbSkip())
		
		//TRATAMENTO PARA MAIS DE UM CLIENTE
		If _cCliente <> RIGHT((cArqTrb07)->MCLI01,6)
			_MercMail(_cCliente, _aItens, _xMailCoord)
			_aItens := {}
			_cCliente := RIGHT((cArqTrb07)->MCLI01,6)
		End If
		
	End Do
	RestArea(_aAreaTrb7)
	
	If !Empty(_aItens)
		_MercMail(_cCliente, _aItens, _xMailCoord) //ENVIA PARA O ULTIMO CLIENTE DO ARQUIVO
	End If
End If

//Cria Arquivo Trabalho - Motivos de Atendimento Fora do Roteiro
_cArquivo   := _cDir+"\MOROT"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb08 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb08, {{"ATEN01","C", 08,0}, ;  // Codigo do Cliente
											{"ATEN02","C", 08,0}, ;  // Data de Atendimento (AAAAMMDD)
											{"ATEN03","C", 04,0}, ;  // Hora do Atendimento (HHMM)
											{"ATEN04","C", 50,0}}, ; // Descricao do motivo do atendimento fora do roteiro
											{"ATEN01"}, ;            //INDICE -> Codigo do cliente
	_aArqTrb)
	DbSelectArea(cArqTrb08)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
End If

//Cria Arquivo Trabalho - Contratos por Clientes da Concorrencia
_cArquivo   := _cDir+"\CONTE"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb09 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb09, {{"CONTE01","C", 08,0}, ;  //Codigo do Cliente
											{"CONTE02","C", 30,0}, ;  //Tipo do Contrato
											{"CONTE03","C", 10,0}, ;  //Tempo de Contrato
											{"CONTE04","C", 08,0}, ;  //Data Inicial do Contrato
											{"CONTE05","C", 08,0}, ;  //Data Final do Contrato
											{"CONTE06","N", 11,0}, ;  //Valor Bonificado
											{"CONTE07","N", 16,0}, ;  //Meta/Litros do Contrato
											{"CONTE08","C", 08,0}}, ; //Codigo do Concorrente
											{"CONTE01"}, ;            //INDICE -> CODIGO DO CLINTE
											_aArqTrb)
	
	DbSelectArea(cArqTrb09)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
End If

//Cria Arquivo Trabalho - Conservadora para Prospectado
_cArquivo   := _cDir+"\CONPR"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb10 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb10, {{"CONPR01","C", 08,0}, ;  //Codigo do Cliente
											{"CONPR02","C", 06,0}, ;  //Marca da Conservadora
											{"CONPR03","C", 06,0}, ;  //Modelo da Conservadora
											{"CONPR04","C", 01,0}, ;  //Haste - S=Sim ou N=Nao
											{"CONPR05","C", 01,0}, ;  //N=Nova ou U=Usada
											{"CONPR06","C",120,0}}, ; //Observacoes
											{"CONPR01"}, ;            //INDICE -> CODIGO DO PROSPECT
											_aArqTrb)
	
	DbSelectArea(cArqTrb10)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
EndIf

//Cria Arquivo Trabalho - Visita para Prospect
_cArquivo   := _cDir+"\VIPR"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb11 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb11, {{"VIPR01","C", 08,0}, ;  //Data da visita(AAAAMMDD)
											{"VIPR02","C", 06,0}, ;  //Codigo do cliente prospectado
											{"VIPR03","C", 06,0}, ;  //Codigo do status
											{"VIPR04","C",120,0}}, ; //Observacoes
											{"VIPR01"}, ;            //INDICE -> DATA DA VISITA
											_aArqTrb)
	
	DbSelectArea(cArqTrb11)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
EndIf

//Cria Arquivo Trabalho - Solicitacao de Itens de Merchandising
_cArquivo   := _cDir+"\SOME"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb12 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb12, {{"SOME01","C", 08,0}, ;   //Codigo do cliente
											{"SOME02","C", 06,0}, ;   //Quantidade
											{"SOME03","C", 06,0}}, ;  //Codigo do item de merchandising
											{"SOME01"}, ;             //INDICE -> CODIGO DO CLIENTE
											_aArqTrb)
	
	DbSelectArea(cArqTrb12)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
EndIf

//CLIENTES EXCLUSIVOS DA CONCORRENCIA
_cArquivo   := _cDir+"\CLI"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	
	cArqTrb03 := GetNextAlias()
	
	u_ArqTrb ("Cria", cArqTrb03, {{"CLI01","C", 01,0}, ;// Tipo (C)oncorrencia, (A)lterado, (K)concorrente convertido p/kibon
											{"CLI02","C", 08,0}, ;// Codigo do cliente
											{"CLI03","C", 40,0}, ;// Nome do cliente
											{"CLI04","C", 40,0}, ;// Nome fantasia
											{"CLI05","C", 40,0}, ;// Endereco
											{"CLI06","C", 15,0}, ;// Nome do contato
											{"CLI07","C", 20,0}, ;// Bairro
											{"CLI08","C", 20,0}, ;// Cidade
											{"CLI09","C", 02,0}, ;// Estado
											{"CLI10","C", 15,0}, ;// Telefone
											{"CLI11","C", 14,0}, ;// Inscricao estadual
											{"CLI12","C", 14,0}, ;// Inscricao CNPJ
											{"CLI13","C", 03,0}, ;// Condicao de pagto
											{"CLI14","N", 08,0}, ;// Valor limite de credito
											{"CLI15","C", 60,0}, ;// Endereco de e-mail
											{"CLI16","C", 08,0}, ;// Cep
											{"CLI17","C", 04,0}, ;// Canal
											{"CLI18","C", 15,0}, ;// Telefone 2
											{"CLI19","C", 15,0}, ;// Telefone 3
											{"CLI20","C", 18,0}, ;// inscricao municipal
											{"CLI21","C", 30,0}, ;// nome socio 1
											{"CLI22","C", 14,0}, ;// cpf socio 1
											{"CLI23","C", 30,0}, ;// nome socio 2
											{"CLI24","C", 14,0}, ;// cpf socio 2
											{"CLI25","C", 30,0}, ;// nome do banco
											{"CLI26","C", 07,0}, ;// numero da agencia
											{"CLI27","C", 15,0}, ;// numero da conta
											{"CLI28","C", 03,0}, ;// codigo da freq visita
											{"CLI29","C", 03,0}, ;// codigo do prazo entrega
											{"CLI30","C", 01,0}, ;// Entregue copia CNPJ (S/N)
											{"CLI31","C", 01,0}, ;// Entregue copia CPF (S/N)
											{"CLI32","C", 01,0}, ;// Entregue copia estatuto (S/N)
											{"CLI33","C", 01,0}, ;// Entregue copia contrato social (S/N)
											{"CLI34","C", 01,0}, ;// Entregue copia rg dos socios (S/N)
											{"CLI35","C", 01,0}, ;// Entregue copia declaracao firma indiv (S/N)
											{"CLI36","C", 01,0}, ;// Entregue copia comprovante resid (S/N)
											{"CLI37","C", 30,0}, ;// Entregue copia outros doctos
											{"CLI38","C", 01,0}, ;// Potencial (A/B/C/D/E)
											{"CLI39","C", 08,0}, ;// Data de aniversario do contato
											{"CLI40","C", 01,0}, ;// Possibilidade de conquista
											{"CLI41","C", 20,0}, ;// Acao de vendas
											{"CLI42","N", 08,0}, ;// Valor do contrato para conquista
											{"CLI43","N", 05,0}, ;// Faixa de volume
											{"CLI44","C", 08,0}}, ;//FLAG PARA IMPRESSAO
											{"CLI01"}, ; //INDICE -> CLIENTE
											_aArqTrb)
											
	DbSelectArea(cArqTrb03)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
	
	_aAreaTrb3 := GetArea()
	DbSelectArea(cArqTrb03)
	(cArqTrb03)->(DbGoTop())
	
	DbSelectArea(cArqTrb03)
	DbSetOrder(1)
	Do While !(cArqTrb03)->(EOF())
		
		Incproc("Importando clientes da concorrencia...")
		
		DO CASE
			
			CASE (cArqTrb03)->CLI01 == "C" //CADASTRO DE CLIENTE DA CONCORRENCIA
				
				//CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO
				If alltrim((cArqTrb03)->CLI12) == "87831020000192"
					(cArqTrb03)->(DbSkip())
					Loop
				End If
				
				_aAreaTmp := GetArea()
				DbSelectArea("SZH")
				DbSetOrder(3)
				If !(DbSeek(xFilial("SZH")+(cArqTrb03)->CLI12))
					Dbselectarea("SZH")
					RecLock("SZH",.T.)
					SZH->ZH_FILIAL  := xFilial("SZH")
					SZH->ZH_CODIGO  := GETSXENUM("SZH", "ZH_CODIGO")
					_tmpCod := SZH->ZH_CODIGO
					If !Empty((cArqTrb03)->CLI03)
						SZH->ZH_NOME    := (cArqTrb03)->CLI03
					EndIf
					If !Empty((cArqTrb03)->CLI04)
						SZH->ZH_NREDUZ  := (cArqTrb03)->CLI04
					EndIf
					If !Empty((cArqTrb03)->CLI05)
						SZH->ZH_END     := (cArqTrb03)->CLI05
					EndIf
					If !Empty((cArqTrb03)->CLI06)
						SZH->ZH_CONTATO := (cArqTrb03)->CLI06
					EndIf
					If !Empty((cArqTrb03)->CLI07)
						SZH->ZH_BAIRRO  := (cArqTrb03)->CLI07
					EndIf
					If !Empty((cArqTrb03)->CLI08)
						SZH->ZH_MUN     := (cArqTrb03)->CLI08
					EndIf
					If !Empty((cArqTrb03)->CLI09)
						SZH->ZH_UF      := (cArqTrb03)->CLI09
					EndIf
					If !Empty((cArqTrb03)->CLI10)
						SZH->ZH_TEL     := (cArqTrb03)->CLI10
					EndIf
					If !Empty((cArqTrb03)->CLI11)
						SZH->ZH_INSCR   := (cArqTrb03)->CLI11
					EndIf
					If !Empty((cArqTrb03)->CLI12)
						SZH->ZH_CGC     := (cArqTrb03)->CLI12
					EndIf
					If !Empty((cArqTrb03)->CLI13)
						SZH->ZH_COND    := (cArqTrb03)->CLI13
					EndIf
					If !Empty((cArqTrb03)->CLI14)
						SZH->ZH_LC      := (cArqTrb03)->CLI14
					EndIf
					If !Empty((cArqTrb03)->CLI15)
						SZH->ZH_EMAIL   := (cArqTrb03)->CLI15
					EndIf
					If !Empty((cArqTrb03)->CLI16) .And. (cArqTrb03)->CLI16 != "00000000"
						SZH->ZH_CEP     := (cArqTrb03)->CLI16
					EndIf
					If !Empty((cArqTrb03)->CLI17)
						SZH->ZH_CANAL   := (cArqTrb03)->CLI17
					EndIf
					If !Empty((cArqTrb03)->CLI18)
						SZH->ZH_TEL1    := (cArqTrb03)->CLI18
					EndIf
					If !Empty((cArqTrb03)->CLI19)
						SZH->ZH_TEL2    := (cArqTrb03)->CLI19
					EndIf
					If !Empty((cArqTrb03)->CLI20)
						SZH->zh_inscrm  := (cArqTrb03)->cli20
					EndIf
					If !Empty((cArqTrb03)->CLI21)
						SZH-> zh_socio1  := (cArqTrb03)->cli21
					EndIf
					If !Empty((cArqTrb03)->CLI22)
						SZH-> zh_cpfsoc1 := (cArqTrb03)->cli22
					EndIf
					If !Empty((cArqTrb03)->CLI23)
						SZH-> zh_socio2  := (cArqTrb03)->cli23
					EndIf
					If !Empty((cArqTrb03)->CLI24)
						SZH-> zh_cpfsoc2 := (cArqTrb03)->cli24
					EndIf
					If !Empty((cArqTrb03)->CLI25)
						SZH-> zh_nombco  := (cArqTrb03)->cli25
					EndIf
					If !Empty((cArqTrb03)->CLI26)
						SZH-> zh_numage  := (cArqTrb03)->cli26
					EndIf
					If !Empty((cArqTrb03)->CLI27)
						SZH-> zh_numcta  := (cArqTrb03)->cli27
					EndIf
					If !Empty((cArqTrb03)->CLI28)
						SZH-> zh_frequen := right((cArqTrb03)->cli28, 1)
					EndIf
					If !Empty((cArqTrb03)->CLI29)
						SZH-> zh_prazo   := strzero(val((cArqTrb03)->cli29) , 6)
					EndIf
					If !Empty((cArqTrb03)->CLI30)
						SZH-> zh_cpcnpj  := (cArqTrb03)->cli30
					EndIf
					If !Empty((cArqTrb03)->CLI31)
						SZH-> zh_cpcpf   := (cArqTrb03)->cli31
					EndIf
					If !Empty((cArqTrb03)->CLI32)
						SZH-> zh_cpata   := (cArqTrb03)->cli32
					EndIf
					If !Empty((cArqTrb03)->CLI33)
						SZH-> zh_cpcontr := (cArqTrb03)->cli33
					EndIf
					If !Empty((cArqTrb03)->CLI34)
						SZH-> zh_cprg    := (cArqTrb03)->cli34
					EndIf
					If !Empty((cArqTrb03)->CLI35)
						SZH-> zh_cpind   := (cArqTrb03)->cli35
					EndIf
					If !Empty((cArqTrb03)->CLI36)
						SZH-> zh_cpres   := (cArqTrb03)->cli36
					EndIf
					If !Empty((cArqTrb03)->CLI37)
						SZH-> zh_cpoutr  := (cArqTrb03)->cli37
					EndIf
					If !Empty((cArqTrb03)->CLI38)
						SZH-> zh_potenci  := (cArqTrb03)->cli38
					EndIf
					If !Empty((cArqTrb03)->CLI39)
						SZH-> zh_aniver   := STOD((cArqTrb03)->cli39)
					EndIf
					If !Empty((cArqTrb03)->CLI40)
						SZH-> zh_posscnq  := (cArqTrb03)->cli40
					EndIf
					If !Empty((cArqTrb03)->CLI41)
						SZH-> zh_actvend  := (cArqTrb03)->cli41
					EndIf
					If !Empty((cArqTrb03)->CLI42)
						SZH-> zh_vlctrcq  := (cArqTrb03)->cli42
					EndIf
					If !Empty((cArqTrb03)->CLI43)
						SZH-> zh_faixavl  := (cArqTrb03)->cli43
					EndIf
					SZH->ZH_VEND         := _cVendedor
					MsUnlock("SZH")
					CONFIRMSX8()
					
					//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
					RecLock(cArqTrb03,.T.)
					(cArqTrb03)->CLI44 := _tmpCod+SPACE(1)+"C"
					MsUnlock(cArqTrb03)
					
				Else
					
					//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
					RecLock(cArqTrb03,.T.)
					(cArqTrb03)->CLI44 := _tmpCod+SPACE(1)+"V"
					MsUnlock(cArqTrb03)
					
				End If
				
				RestArea(_aAreaTmp)
				
			CASE (cArqTrb03)->CLI01 == "A" //ALTERACAO DE CADASTRO DE CLIENTE DA CONCORRENCIA
				
				If alltrim((cArqTrb03)->CLI12) == "87831020000192"
					(cArqTrb03)->(DbSkip())
					Loop
				End If
				
				_aAreaTmp := GetArea()
				Dbselectarea("SZH")
				Dbsetorder(3)
				If DbSeek(xFilial("SZH")+(cArqTrb03)->CLI12)
					RecLock("SZH",.F.)
					_tmpCod := SZH->ZH_CODIGO
					If !Empty((cArqTrb03)->CLI03)
						SZH->ZH_NOME    := (cArqTrb03)->CLI03
					End If
					If !Empty((cArqTrb03)->CLI04)
						SZH->ZH_NREDUZ  := (cArqTrb03)->CLI04
					End If
					If !Empty((cArqTrb03)->CLI05)
						SZH->ZH_END     := (cArqTrb03)->CLI05
					End If
					If !Empty((cArqTrb03)->CLI06)
						SZH->ZH_CONTATO := (cArqTrb03)->CLI06
					End If
					If !Empty((cArqTrb03)->CLI07)
						SZH->ZH_BAIRRO  := (cArqTrb03)->CLI07
					End If
					If !Empty((cArqTrb03)->CLI08)
						SZH->ZH_MUN     := (cArqTrb03)->CLI08
					End If
					If !Empty((cArqTrb03)->CLI09)
						SZH->ZH_UF      := (cArqTrb03)->CLI09
					End If
					If !Empty((cArqTrb03)->CLI10)
						SZH->ZH_TEL     := (cArqTrb03)->CLI10
					End If
					If !Empty((cArqTrb03)->CLI13)
						SZH->ZH_COND    := (cArqTrb03)->CLI13
					End If
					If !Empty((cArqTrb03)->CLI14)
						SZH->ZH_LC      := (cArqTrb03)->CLI14
					End If
					If !Empty((cArqTrb03)->CLI15)
						SZH->ZH_EMAIL   := (cArqTrb03)->CLI15
					End If
					If !Empty((cArqTrb03)->CLI16) .And. (cArqTrb03)->CLI16 != "00000000"
						SZH->ZH_CEP     := (cArqTrb03)->CLI16
					End If
					If !Empty((cArqTrb03)->CLI17)
						SZH->ZH_CANAL   := (cArqTrb03)->CLI17
					End If
					If !Empty((cArqTrb03)->CLI18)
						SZH->ZH_TEL1    := (cArqTrb03)->CLI18
					End If
					If !Empty((cArqTrb03)->CLI19)
						SZH->ZH_TEL2    := (cArqTrb03)->CLI19
					End If
					If !Empty((cArqTrb03)->CLI20)
						SZH->ZH_INSCRM  := (cArqTrb03)->cli20
					End If
					If !Empty((cArqTrb03)->CLI21)
						SZH->ZH_SOCIO1  := (cArqTrb03)->cli21
					End If
					If !Empty((cArqTrb03)->CLI22)
						SZH->ZH_CPFSOC1 := (cArqTrb03)->cli22
					End If
					If !Empty((cArqTrb03)->CLI23)
						SZH->ZH_SOCIO2  := (cArqTrb03)->cli23
					End If
					If !Empty((cArqTrb03)->CLI24)
						SZH->ZH_CPFSOC2 := (cArqTrb03)->cli24
					End If
					If !Empty((cArqTrb03)->CLI25)
						SZH->ZH_NOMBCO  := (cArqTrb03)->cli25
					End If
					If !Empty((cArqTrb03)->CLI26)
						SZH->ZH_NUMAGE  := (cArqTrb03)->cli26
					End If
					If !Empty((cArqTrb03)->CLI27)
						SZH->ZH_NUMCTA  := (cArqTrb03)->cli27
					End If
					If !Empty((cArqTrb03)->CLI28)
						SZH->ZH_FREQUEN := right((cArqTrb03)->cli28, 1)
					End If
					If !Empty((cArqTrb03)->CLI29)
						SZH->ZH_PRAZO   := strzero(val((cArqTrb03)->cli29) , 6)
					End If
					If !Empty((cArqTrb03)->CLI30)
						SZH->ZH_CPCNPJ  := (cArqTrb03)->cli30
					End If
					If !Empty((cArqTrb03)->CLI31)
						SZH->ZH_CPCPF   := (cArqTrb03)->cli31
					End If
					If !Empty((cArqTrb03)->CLI32)
						SZH->ZH_CPATA   := (cArqTrb03)->cli32
					End If
					If !Empty((cArqTrb03)->CLI33)
						SZH->ZH_CPCONTR := (cArqTrb03)->cli33
					End If
					If !Empty((cArqTrb03)->CLI34)
						SZH->ZH_CPRG    := (cArqTrb03)->cli34
					End If
					If !Empty((cArqTrb03)->CLI35)
						SZH->ZH_CPIND   := (cArqTrb03)->cli35
					End If
					If !Empty((cArqTrb03)->CLI36)
						SZH->ZH_CPRES   := (cArqTrb03)->cli36
					End If
					If !Empty((cArqTrb03)->CLI37)
						SZH->ZH_CPOUTR  := (cArqTrb03)->cli37
					End If
					If !Empty((cArqTrb03)->CLI38)
						SZH->ZH_POTENCI  := (cArqTrb03)->cli38
					End If
					If !Empty((cArqTrb03)->CLI39)
						SZH->ZH_ANIVER   := STOD((cArqTrb03)->cli39)
					End If
					If !Empty((cArqTrb03)->CLI40)
						SZH->ZH_POSSCNQ  := (cArqTrb03)->cli40
					End If
					If !Empty((cArqTrb03)->CLI41)
						SZH->ZH_ACTVEND  := (cArqTrb03)->cli41
					End If
					If !Empty((cArqTrb03)->CLI42)
						SZH->ZH_VLCTCRQ  := (cArqTrb03)->cli42
					End If
					If !Empty((cArqTrb03)->CLI43)
						SZH->ZH_FAIXAVL  := (cArqTrb03)->cli43
					End If
					SZH->ZH_VEND       := _cVendedor
					
					Msunlock("SZH")
					
					//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
					RecLock(cArqTrb03,.T.)
					(cArqTrb03)->CLI44 := _tmpCod+SPACE(1)+"A"
					MsUnlock(cArqTrb03)
					
				End If
				
				RestArea(_aAreaTmp)
				
			CASE (cArqTrb03)->CLI01 == "K" //CONCORRENTE CONVERTIDO PARA A KIBON
				
				//CNPJ DA DIWIBOM - NAO CONSISTE O REGISTRO
				If alltrim((cArqTrb03)->CLI12) == "87831020000192"
					(cArqTrb03)->(DbSkip())
					LOOP
				End If
				
				//QUANDO CONVERTER CLIENTE RETIRAR DO CADASTRO
				//DE CLIENTES DA CONCORRENCIA
				_aAreaTmp2 := GetArea()
				Dbselectarea("SZH")
				Dbsetorder(1)
				If DbSeek(xFilial("SZH")+(cArqTrb03)->CLI02)
					RecLock("SZH",.F.)
					DbDelete()
					MsUnlock("SZH")
				End If
				RestArea(_aAreaTmp2)
				
				// CONCORRENTE CONVERTIDO PARA KIBON (INCLUIR NO CADASTRO DE PROSPECT)
				_aAreaTmp := GetArea()
				DbSelectArea("SUS")
				DbSetOrder(4)
				If !(DbSeek(xFilial("SUS")+(cArqTrb03)->cli12))
					RecLock("SUS",.T.)
					SUS->US_FILIAL  := xFilial("SUS")
					SUS->US_COD     := GETSXENUM("SUS", "US_COD")
					_tmpCod         := SUS->US_COD
					SUS->US_LOJA    := "01"
					SUS->US_NOME    := (cArqTrb03)->CLI03
					SUS->US_NREDUZ  := (cArqTrb03)->CLI04
					SUS->US_TIPO    := "R"
					SUS->US_END     := (cArqTrb03)->CLI05
					SUS->US_CONTATO := (cArqTrb03)->CLI06
					SUS->US_BAIRRO  := (cArqTrb03)->CLI07
					SUS->US_MUN     := (cArqTrb03)->CLI08
					SUS->US_EST     := (cArqTrb03)->CLI09
					SUS->US_TEL     := (cArqTrb03)->CLI10
					SUS->US_INSCR   := (cArqTrb03)->CLI11
					SUS->US_CGC     := (cArqTrb03)->CLI12
					SUS->US_COND    := (cArqTrb03)->CLI13
					SUS->US_LC      := (cArqTrb03)->CLI14
					SUS->US_EMAIL   := (cArqTrb03)->CLI15
					SUS->US_CEP     := (cArqTrb03)->CLI16
					SUS->US_CANAL   := (cArqTrb03)->CLI17
					SUS->US_TEL1    := (cArqTrb03)->CLI18
					SUS->US_TEL2    := (cArqTrb03)->CLI19
					SUS->US_INSCRM  := (cArqTrb03)->cli20
					SUS->US_SOCIO1  := (cArqTrb03)->cli21
					SUS->US_CPF1    := (cArqTrb03)->cli22
					SUS->US_SOCIO2  := (cArqTrb03)->cli23
					SUS->US_CPF2    := (cArqTrb03)->cli24
					SUS->US_NOMBCO  := (cArqTrb03)->cli25
					SUS->US_NUMAGE  := (cArqTrb03)->cli26
					SUS->US_NUMCTA  := (cArqTrb03)->cli27
					SUS->US_FREQUEN := RIGHT((cArqTrb03)->cli28,1)
					SUS->US_PRAZO   := STRZERO(VAL((cArqTrb03)->cli29), 6)
					SUS->US_CPCNPJ  := (cArqTrb03)->cli30
					SUS->US_CPCPF   := (cArqTrb03)->cli31
					SUS->US_CPATA   := (cArqTrb03)->cli32
					SUS->US_CPCONTR := (cArqTrb03)->cli33
					SUS->US_CPRG    := (cArqTrb03)->cli34
					SUS->US_CPIND   := (cArqTrb03)->cli35
					SUS->US_CPRES   := (cArqTrb03)->cli36
					SUS->US_CPOUTR  := (cArqTrb03)->cli37
					SUS->US_POTENCI := (cArqTrb03)->cli38
					SUS->US_DTANIVE := STOD((cArqTrb03)->cli39)
					SUS->US_VEND    := _cVendedor
					Msunlock("SUS")
					
					CONFIRMSX8()
					
					//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
					RecLock(cArqTrb03,.T.)
					(cArqTrb03)->CLI44 := _tmpCod+SPACE(1)+"K"
					MsUnlock(cArqTrb03)
					
				End If
				
				RestArea(_aAreaTmp)
				
			END CASE
			(cArqTrb03)->(DbSkip())
			_lImpConc := .T.
		End Do
		RestArea(_aAreaTrb3)
		
	End If
	
	//Cria Arquivo Trabalho - Prospects
	_cArquivo   := _cDir+"\CLIN"+Alltrim(_cVendedor)+"."+_cSequen
	If File(alltrim(_cArquivo))
		
		cArqTrb04 := GetNextAlias()
		
		u_ArqTrb ("Cria", cArqTrb04, {{"CLIN01","C", 01,0}, ; // Tipo (N)Prospectado (A)lterado (P)Alteracao de Prospectado
												{"CLIN02","C", 08,0}, ; // Codigo do cliente
												{"CLIN03","C", 40,0}, ; // Nome do cliente
												{"CLIN04","C", 40,0}, ; // Nome fantasia
												{"CLIN05","C", 40,0}, ; // Endereco
												{"CLIN06","C", 15,0}, ; // Nome do contato
												{"CLIN07","C", 20,0}, ; // Bairro
												{"CLIN08","C", 20,0}, ; // Cidade
												{"CLIN09","C", 02,0}, ; // Estado
												{"CLIN10","C", 15,0}, ; // Telefone
												{"CLIN11","C", 14,0}, ; // Inscricao estadual
												{"CLIN12","C", 14,0}, ; // Inscricao CNPJ
												{"CLIN13","C", 03,0}, ; // Condicao de pagto
												{"CLIN14","N", 08,0}, ; // Valor limite de credito
												{"CLIN15","C", 60,0}, ; // Endereco de e-mail
												{"CLIN16","C", 08,0}, ; // Cep
												{"CLIN17","C", 04,0}, ; // Canal
												{"CLIN18","C", 15,0}, ; // Telefone 2
												{"CLIN19","C", 15,0}, ; // Telefone 3
												{"CLIN20","C", 18,0}, ; // Inscricao municipal
												{"CLIN21","C", 30,0}, ; // Nome socio 1
												{"CLIN22","C", 14,0}, ; // Cpf socio 1
												{"CLIN23","C", 30,0}, ; // Nome socio 2
												{"CLIN24","C", 14,0}, ; // Cpf socio 2
												{"CLIN25","C", 30,0}, ; // Nome do banco
												{"CLIN26","C", 07,0}, ; // Nome da agencia
												{"CLIN27","C", 15,0}, ; // Numero da conta
												{"CLIN28","C", 03,0}, ; // Codigo da frequencia visita
												{"CLIN29","C", 03,0}, ; // Codigo do prazo de entrega
												{"CLIN30","C", 01,0}, ; // entregue copia cnpj (S/N)
												{"CLIN31","C", 01,0}, ; // entregue copia cpf  (S/N)
												{"CLIN32","C", 01,0}, ; // entregue copia estatuto/ata (S/N)
												{"CLIN33","C", 01,0}, ; // entregue copia contrato social (S/N)
												{"CLIN34","C", 01,0}, ; // entregue copia RG dos socios (S/N)
												{"CLIN35","C", 01,0}, ; // entregue copia decl firma indiv (S/N)
												{"CLIN36","C", 01,0}, ; // entregue copia compr resid (S/N)
												{"CLIN37","C", 30,0}, ; // outros documentos entregues
												{"CLIN38","C", 01,0}, ; // potencial (A/B/C/D/E)
												{"CLIN39","C", 08,0}, ; // data de aniversario do contato
												{"CLIN40","C", 08,0}}, ;//FLAG PARA IMPRESSAO
												{"CLIN01"}, ;           //INDICE -> TIPO DO REGISTRO
												_aArqTrb)
		
		DbSelectArea(cArqTrb04)
		Append From &_cArquivo SDF
		fErase(_cArquivo)
		
		_aAreaTrb4 := GetArea()
		DbSelectArea(cArqTrb04)
		(cArqTrb04)->(DbGoTop())
		
		DbSelectArea(cArqTrb04)
		(cArqTrb04)->(DbSetOrder(1))
		Do While !(cArqTrb04)->(Eof())
			
			Incproc("Importando Dados dos Clientes...")
			
			DO CASE
				CASE (cArqTrb04)->CLIN01 == "N" //CLIENTE NOVO - PROSPECT
					
					_aAreaTmp := GetArea()
					
					DbSelectArea("SUS")
					DbSetOrder(4)
					If !(DbSeek(xFilial("SUS")+(cArqTrb04)->clin12))
						RecLock("SUS",.T.)
						SUS->US_FILIAL  := xFilial("SUS")                          //FILIAL
						SUS->US_COD     := GETSXENUM("SUS", "US_COD")              //CODIGO
						_tmpCod         := SUS->US_COD
						SUS->US_LOJA    := "01"                                    //LOJA
						SUS->US_NOME    := ALLTRIM((cArqTrb04)->CLIN03)            //NOME
						SUS->US_NREDUZ  := ALLTRIM((cArqTrb04)->CLIN04)            //NOME FANTASIA
						SUS->US_TIPO    := "R"                                     //TIPO DE CLIENTE
						SUS->US_END     := ALLTRIM((cArqTrb04)->CLIN05)            //ENDERECO
						SUS->US_CONTATO := ALLTRIM((cArqTrb04)->CLIN06)            //NOME DO CONTATO
						SUS->US_BAIRRO  := ALLTRIM((cArqTrb04)->CLIN07)            //BAIRRO
						SUS->US_MUN     := ALLTRIM((cArqTrb04)->CLIN08)            //MUNICIPIO
						SUS->US_EST     := (cArqTrb04)->CLIN09                     //ESTADO
						SUS->US_TEL     := (cArqTrb04)->CLIN10                     //TELEFONE
						SUS->US_INSCR   := (cArqTrb04)->CLIN11                     //INSCRICAO ESTADUAL
						SUS->US_CGC     := (cArqTrb04)->CLIN12                     //CNPJ
						SUS->US_COND    := (cArqTrb04)->CLIN13                     //CONDICAO DE PAGAMENTO
						SUS->US_LC      := (cArqTrb04)->CLIN14                     //LIMITE DE CREDITO
						SUS->US_EMAIL   := ALLTRIM((cArqTrb04)->CLIN15)            //ENDERECO DE E-MAIL
						SUS->US_CEP     := (cArqTrb04)->CLIN16                     //CEP
						SUS->US_CANAL   := (cArqTrb04)->CLIN17                     //CANAL DE DISTRIBUICAO
						SUS->US_TEL1    := (cArqTrb04)->CLIN18                     //TELEFONE 1
						SUS->US_TEL2    := (cArqTrb04)->CLIN19                     //TELEFONE 2
						SUS->US_INSCRM  := (cArqTrb04)->CLIN20                     //INSCRICAO MUNICIPAL
						SUS->US_SOCIO1  := ALLTRIM((cArqTrb04)->CLIN21)            //NOME DO SOCIO 1
						SUS->US_CPF1    := (cArqTrb04)->CLIN22                     //CPF DO SOCIO 1
						SUS->US_SOCIO2  := ALLTRIM((cArqTrb04)->CLIN23)            //NOME DO SOCIO 2
						SUS->US_CPF2    := (cArqTrb04)->CLIN24                     //CPF DO SOCIO 2
						SUS->US_NOMBCO  := ALLTRIM((cArqTrb04)->CLIN25)            //NOME DO BANCO
						SUS->US_NUMAGE  := (cArqTrb04)->CLIN26                     //NUMERO DA AGENCIA
						SUS->US_NUMCTA  := (cArqTrb04)->CLIN27                     //NUMERO DA CONTA
						SUS->US_FREQUEN := RIGHT((cArqTrb04)->CLIN28,1)            //FREQUENCIA DE ATENDIMENTO
						SUS->US_PRAZO   := STRZERO(VAL((cArqTrb04)->CLIN29), 6)    //PRAZO
						SUS->US_CPCNPJ  := (cArqTrb04)->CLIN30                     //COPIA DO CNPJ
						SUS->US_CPCPF   := (cArqTrb04)->CLIN31                     //COPIA DO CPF
						SUS->US_CPATA   := (cArqTrb04)->CLIN32                     //COPIA DA ATA
						SUS->US_CPCONTR := (cArqTrb04)->CLIN33                     //COPIA DO CONTRATO
						SUS->US_CPRG    := (cArqTrb04)->CLIN34                     //COPIA DO RG
						SUS->US_CPIND   := (cArqTrb04)->CLIN35                     //COPIA DO
						SUS->US_CPRES   := (cArqTrb04)->CLIN36                     //COPIA DO
						SUS->US_CPOUTR  := (cArqTrb04)->CLIN37                     //COPIA DE OUTROS DOCUMENTOS
						SUS->US_POTENCI := (cArqTrb04)->CLIN38                     //POTENCIAL
						SUS->US_DTANIVE := STOD((cArqTrb04)->CLIN39)               //DATA DO ANIVERSARIO DO CONTATO
						SUS->US_VEND    := _cVendedor                              //CODIGO DO VENDEDOR
						Msunlock("SUS")
						CONFIRMSX8()
						
						//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
						RecLock(cArqTrb04,.T.)
						(cArqTrb04)->CLIN40 := _tmpCod+SPACE(1)+"N"
						MsUnlock(cArqTrb04)
						
					Else //Caso o prospect ja tenha sido importado ou seja cliente da empresa grava e imprime a informacao
						
						RecLock(cArqTrb04,.T.)
						(cArqTrb04)->CLIN40 := _tmpCod+SPACE(1)+"V"
						MsUnlock(cArqTrb04)
						
					EndIf
					
					RestArea(_aAreaTmp)
					
				CASE (cArqTrb04)->CLIN01 == "P" //ALTERACAO DE CADASTRO DE PROSPECT
					
					_aAreaTmp := GetArea()
					
					DbSelectArea("SUS")
					DbSetOrder(1)
					If DbSeek(xFilial("SUS")+(cArqTrb04)->CLIN02)
						
						RecLock("SUS",.F.)
						If !Empty((cArqTrb04)->CLIN04)                 //NOME FANTASIA
							SUS->US_NREDUZ  := ALLTRIM((cArqTrb04)->CLIN04)
						End If
						If !Empty((cArqTrb04)->CLIN05)                 //ENDERECO
							SUS->US_END     := ALLTRIM((cArqTrb04)->CLIN05)
						End If
						If !Empty((cArqTrb04)->CLIN06)                 //NOME DO CONTATO
							SUS->US_CONTATO := ALLTRIM((cArqTrb04)->CLIN06)
						End If
						If !Empty((cArqTrb04)->CLIN07)                 //BAIRRO
							SUS->US_BAIRRO  := ALLTRIM((cArqTrb04)->CLIN07)
						End If
						If !Empty((cArqTrb04)->CLIN10)                 //TELEFONE 1
							SUS->US_TEL     := (cArqTrb04)->CLIN10
						End If
						If !Empty((cArqTrb04)->CLIN13)                 //CONDICAO DE PAGAMENTO
							SUS->US_COND    := (cArqTrb04)->CLIN13
						End If
						If !Empty((cArqTrb04)->CLIN14)                 //LIMITE DE CREDITO
							SUS->US_LC      := (cArqTrb04)->CLIN14
						End If
						If !Empty((cArqTrb04)->CLIN15)                 //ENDERECO DE E-MAIL
							SUS->US_EMAIL   := ALLTRIM((cArqTrb04)->CLIN15)
						End If
						If !Empty((cArqTrb04)->CLIN16)                 //CEP
							SUS->US_CEP     := (cArqTrb04)->CLIN16
						End If
						If !Empty((cArqTrb04)->CLIN17)                 //CANAL DE DISTRIBUICAO
							SUS->US_CANAL   := (cArqTrb04)->CLIN17
						End If
						If !Empty((cArqTrb04)->CLIN18)                 //TELEFONE 2
							SUS->US_TEL1    := (cArqTrb04)->CLIN18
						End If
						If !Empty((cArqTrb04)->CLIN19)                 //TELEFONE 3
							SUS->US_TEL2    := (cArqTrb04)->CLIN19
						End If
						If !Empty((cArqTrb04)->CLIN21)                 //NOME DO SOCIO 1
							SUS->US_SOCIO1  := ALLTRIM((cArqTrb04)->CLIN21)
						End If
						If !Empty((cArqTrb04)->CLIN22)                 //CPF DO SOCIO 1
							SUS->US_CPF1    := (cArqTrb04)->CLIN22
						End If
						If !Empty((cArqTrb04)->CLIN23)                 //NOME DO SOCIO 2
							SUS->US_SOCIO2  := ALLTRIM((cArqTrb04)->CLIN23)
						End If
						If !Empty((cArqTrb04)->CLIN24)                 //CPF DO SOCIO 2
							SUS->US_CPF2    := (cArqTrb04)->CLIN24
						End If
						If !Empty((cArqTrb04)->CLIN25)                 //NOME DO BANCO
							SUS->US_NOMBCO  := ALLTRIM((cArqTrb04)->CLIN25)
						End If
						If !Empty((cArqTrb04)->CLIN26)                 //NUMERO DA AGENCIA
							SUS->US_NUMAGE  := (cArqTrb04)->CLIN26
						End If
						If !Empty((cArqTrb04)->CLIN27)                 //NUMERO DA CONTA
							SUS->US_NUMCTA  := (cArqTrb04)->CLIN27
						End If
						If !Empty((cArqTrb04)->CLIN28)                 //FREQUENCIA DE ATENDIMENTO
							SUS->US_FREQUEN := RIGHT((cArqTrb04)->CLIN28,1)
						End If
						If !Empty((cArqTrb04)->CLIN29)                 //PRAZO DE ENTREGA
							SUS->US_PRAZO   := STRZERO(VAL((cArqTrb04)->CLIN29), 6)
						End If
						If !Empty((cArqTrb04)->CLIN30)                 //COPIA DO CNPJ
							SUS->US_CPCNPJ  := (cArqTrb04)->CLIN30
						End If
						If !Empty((cArqTrb04)->CLIN31)                 //COPIA DO CPF
							SUS->US_CPCPF   := (cArqTrb04)->CLIN31
						End If
						If !Empty((cArqTrb04)->CLIN32)                 //COPIA DA ATA
							SUS->US_CPATA   := (cArqTrb04)->CLIN32
						End If
						If !Empty((cArqTrb04)->CLIN33)                 //COPIA DO CONTRATO
							SUS->US_CPCONTR := (cArqTrb04)->CLIN33
						End If
						If !Empty((cArqTrb04)->CLIN34)                 //COPIA DO RG
							SUS->US_CPRG    := (cArqTrb04)->CLIN34
						End If
						If !Empty((cArqTrb04)->CLIN35)                 //COPIA DE DECLARACAO DE FIRMA INDIVIDUAL
							SUS->US_CPIND   := (cArqTrb04)->CLIN35
						End If
						If !Empty((cArqTrb04)->CLIN36)                 //COPIA DO COMPROVANTE DE RESIDENCIA
							SUS->US_CPRES   := (cArqTrb04)->CLIN36
						End If
						If !Empty((cArqTrb04)->CLIN37)                 //COPIA DE OUTROS DOCUMENTOS
							SUS->US_CPOUTR  := (cArqTrb04)->CLIN37
						End If
						If !Empty((cArqTrb04)->CLIN38)                 //POTENCIAL DO CLIENTE
							SUS->US_POTENCI := (cArqTrb04)->CLIN38
						End If
						If !Empty((cArqTrb04)->CLIN39)                 //DATA DE ANIVERSARIO DO CONTATO
							SUS->US_DTANIVE := STOD((cArqTrb04)->CLIN39)
						End If
						MsUnlock("SUS")
						
						//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
						RecLock(cArqTrb04,.T.)
						(cArqTrb04)->CLIN40 := _tmpCod+SPACE(1)+"P"
						MsUnlock(cArqTrb04)
						
					End If
					
					RestArea(_aAreaTmp)
					
				CASE (cArqTrb04)->CLIN01 == "A" //ALTERACAO DE CADASTRO DE CLIENTE
					
					_aAreaTmp := GetArea()
					
					// Cliente Alterado
					_cCliente := RIGHT((cArqTrb04)->CLIN02,06)
					
					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(xFilial("SA1")+_cCliente+"01")
						
						DbSelectArea("SA1")
						RecLock("SA1",.F.)
						If !Empty((cArqTrb04)->CLIN04)                  //NOME FANTASIA
							SA1->A1_NREDUZ  := ALLTRIM((cArqTrb04)->CLIN04)
						End If
						If !Empty((cArqTrb04)->CLIN06)                  //NOME DO CONTATO
							SA1->A1_CONTATO := ALLTRIM((cArqTrb04)->CLIN06)
						End If
						If !Empty((cArqTrb04)->CLIN07)                  //BAIRRO
							SA1->A1_BAIRRO  := ALLTRIM((cArqTrb04)->CLIN07)
						End If
						If !Empty((cArqTrb04)->CLIN10)                  //TELEFONE 1
							SA1->A1_TEL     := (cArqTrb04)->CLIN10
						End If
						If !Empty((cArqTrb04)->CLIN15)                  //ENDERECO DE E-MAIL
							SA1->A1_EMAIL   := ALLTRIM((cArqTrb04)->CLIN15)
						End If
						If !Empty((cArqTrb04)->CLIN16)                  //CEP
							SA1->A1_CEP     := (cArqTrb04)->CLIN16
						End If
						If !Empty((cArqTrb04)->CLIN17)                  //CANAL DE DISTRIBUICAO
							SA1->A1_CODCAN   := (cArqTrb04)->CLIN17
						End If
						If !Empty((cArqTrb04)->CLIN18)                  //TELEFONE 1
							SA1->A1_TEL1    := (cArqTrb04)->CLIN18
						End If
						If !Empty((cArqTrb04)->CLIN19)                  //TELEFONE 2
							SA1->A1_TEL2    := (cArqTrb04)->CLIN19
						End If
						If !Empty((cArqTrb04)->CLIN20)                  //
							SA1->A1_INSCRM  := (cArqTrb04)->CLIN20
						End If
						If !Empty((cArqTrb04)->CLIN21)                  //NOME DO SOCIO 1
							SA1->A1_SOCIO1  := ALLTRIM((cArqTrb04)->CLIN21)
						End If
						If !Empty((cArqTrb04)->CLIN22)                  //CPF DO SOCIO 1
							SA1->A1_CPFSOC1 := (cArqTrb04)->CLIN22
						End If
						If !Empty((cArqTrb04)->CLIN23)                  //NOME DO SOCIO 2
							SA1->A1_SOCIO2  := (cArqTrb04)->CLIN23
						End If
						If !Empty((cArqTrb04)->CLIN24)                  //CPF DO SOCIO 2
							SA1->A1_CPFSOC2 := (cArqTrb04)->CLIN24
						End If
						If !Empty((cArqTrb04)->CLIN25)                  //NOME DO BANCO
							SA1->A1_NOMBCO  := ALLTRIM((cArqTrb04)->CLIN25)
						End If
						If !Empty((cArqTrb04)->CLIN26)                  //NUMERO DA AGENCIA
							SA1->A1_NUMAGE  := (cArqTrb04)->CLIN26
						End If
						If !Empty((cArqTrb04)->CLIN27)                  //NUMERO DA CONTA
							SA1->A1_NUMCTA  := (cArqTrb04)->CLIN27
						End If
						If !Empty((cArqTrb04)->CLIN28)                  //FREQUENCIA DE ATENDIMENTO
							SA1->A1_FREQUEN := RIGHT((cArqTrb04)->CLIN28,1)
							DO CASE
								CASE SA1->A1_FREQUEN == "1"
									SA1->A1_DFREQUE := "SEMANAL"
								CASE SA1->A1_FREQUEN == "2"
									SA1->A1_DFREQUE := "BISEMANAL"
								CASE SA1->A1_FREQUEN == "3"
									SA1->A1_DFREQUE := "QUINZENAL 0"
								CASE SA1->A1_FREQUEN == "4"
									SA1->A1_DFREQUE := "QUINZENAL 1"
								CASE SA1->A1_FREQUEN == "7" //20180510
									SA1->A1_DFREQUE := "MENSAL"									
								END CASE
							End If
							If !Empty((cArqTrb04)->CLIN39)                 //DATA DE ANIVERSARIO DO CONTATO
								SA1->A1_DTANCNT := STOD((cArqTrb04)->CLIN39)
							End If
							MsUnlock("SA1")
							
							//SE CORREU TUDO COMO DEVERIA MARCA O REGISTRO PARA A IMPRESSAO
							RecLock(cArqTrb04,.T.)
							(cArqTrb04)->CLIN40 := _tmpCod+SPACE(1)+"A"
							MsUnlock(cArqTrb04)
							
						End If
						
						RestArea(_aAreaTmp)
						
				END CASE
			(cArqTrb04)->(dbskip())
			_lImpProsp := .T.
		End Do
		RestArea(_aAreaTrb4)
				
		_lImpCli := .T.
				
End If
			
RestArea(_aArea)
			
Return(.T.)
			
// ENVIA MENSAGEM DE E-MAIL PARA O RESPONSAVEL DO MATERIAL DE
// MERCHANDISING PARA QUE ELE VERIFIQUE A OPERACAO QUE ESTA
// SENDO EXECUTADA PELO VENDEDOR
Static Function _MercMail(_cCliente, _aItens,_xMailCoord)

_aArea := GetArea()

oProcess := NIL
oProcess := TWFProcess():New( "MERCHANDISING", "MANUTENCAO DE MATERIAL DE MERCHANDISING" )
oProcess:NewTask( "Merchandising", "\FONTES\HTML\MERCHANDISING.HTM" )
oProcess:cSubject := "Manutenção de Material de Merchandising de Cliente"
oHTML := oProcess:oHTML

//CABECALHO
oHtml:ValByName( "xCliente" , _cCliente)  //CODIGO DO CLIENTE

DbSelectArea("SA1")
DbSetOrder(1)
If DbSeek(xFilial("SA1")+_cCliente+"01")
	oHtml:ValByName( "xNome", ALLTRIM(SA1->A1_NOME))  //NOME DO CLIENTE
EndIf

//ITENS
For _nX:=1 To Len(_aItens)
	AADD((oHtml:ValByName("IT.XCODPROD")), _aItens[_nX,1])  //CODIGO DO PRODUTO
	AADD((oHtml:ValByName("IT.XDESCPRO")), _aItens[_nX,2])  //DESCRICAO DO PRODUTO
	AADD((oHtml:ValByName("IT.XTIPOP"))  , _aItens[_nX,3])  //TIPO DA OPERACAO
	AADD((oHtml:ValByName("IT.XQTDIMP")) , _aItens[_nX,4])  //QUANTIDADE MOVIMENTADA
	//AADD((oHtml:ValByName("IT.XDATA"))   , _aItens[_nX,5])  //DATA DA OPERACAO
Next _nX

oProcess:cTo := "leandro.guasso@diwibom.com.br;jones.giacomin@diwibom.com.br"//elano@diwibom.com.br"
//oProcess:cCC := _xMailCoord
oProcess:Start()
oProcess:Free()

RestArea(_aArea)
Return
