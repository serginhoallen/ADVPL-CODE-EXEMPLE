#INCLUDE "RWMAKE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMP_IND   ºAutor  ³Jose Luis Vergani   º Data ³  30/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que realiza a importacao das indenizacoes de pro-  º±±
±±º          ³dutos                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Utilizacao                                                 º±±
±±º_cVendedor³ Codigo do vendedor referente a importacao                  º±±
±±º_cSequen  ³ Sequencia que define o arquivo a ser importado             º±±
±±º_aArqTrb  ³ Array com relacao de arquivos temporarios                  º±±
±±º_cDir     ³ Endereco dos arquivos a serem importados                   º±±
±±º_lImpInd  ³ Variavel booleana que define se o relatorio sera impresso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER FUNCTION IMP_IND(_cVendedor, _cSequen, _aArqTrb, _cDir, _lImpInd)

Local _aArea     := GetArea()
Local _cArquivo  := ""
Local _aAreaTmp  := {}
Local _aAreaTrb1 := {}
Local _aAreaTrb2 := {}

cArqTrb01 := GetNextAlias()
cArqTrb02 := GetNextAlias()

//Cria Arquivo Trabalho - Cabecalho do pedido de indenizacao
_cArquivo   := _cDir+"\INDP"+Alltrim(_cVendedor)+"."+_cSequen
u_ArqTrb ("Cria", cArqTrb01, {{"INDP01","C",008,0},;   // Codigo do Cliente
									   {"INDP02","C",006,0},;   // Numero do pedido
									   {"INDP03","C",008,0},;   // Data do pedido
									   {"INDP04","C",015,0},;   // Numero do lote
									   {"INDP05","C",120,0},;   // Observacao para o pedido
									   {"INDP06","C",004,0},;   // Horario inicio
									   {"INDP07","C",004,0},;   // Horario fim
									   {"INDP08","C",003,0},;   // Codigo da lista
									   {"INDP09","C",001,0},;   // Com nota S/N
									   {"INDP10","C",006,0},;   // Numero da nota fiscal
									   {"INDP11","C",003,0},;   // Codigo do motivo da indenizacao
									   {"INDP12","C",006,0},;   // Codigo do ativo fixo
									   {"INDP13","C",007,0}},;  // Numero do codigo a ser gravado no siga
									   {"INDP02"}, ;            //INDICE -> Numero do Pedido
									   _aArqTrb)
DbSelectArea(cArqTrb01)
Append From &_cArquivo SDF
fErase(_cArquivo)

DbSelectArea(cArqTrb01)
(cArqTrb01)->(DbGoTop())
	
//Cria Arquivo Trabalho - Indenizacoes Itens
_cArquivo   := _cDir+"\INDI"+Alltrim(_cVendedor)+"."+_cSequen
u_ArqTrb ("Cria", cArqTrb02, {{"INDI01","C",006,0},;  // Numero do pedido
									   {"INDI02","C",006,0},;  // Codigo do produto
									   {"INDI03","C",014,0},;  // Quantidade
									   {"INDI04","C",007,0},;  // Preco de venda
									   {"INDI05","C",004,0},;  // Perc. de desconto
									   {"INDI06","C",007,0},;  // Valor substituicao trib
									   {"INDI07","C",004,0},;  // Perc. desc sub-grupo
									   {"INDI08","C",004,0},;  // Perc. desc grupo
									   {"INDI09","C",004,0}},; // Perc. desc grupo de clientes
									   {"INDI01"},;            //INDICE -> NUMERO DO PEDIDO
									   _aArqTrb)

DbSelectArea(cArqTrb02)
Append From &_cArquivo SDF
fErase(_cArquivo)

DbSelectArea(cArqTrb02)
(cArqTrb02)->(DbGoTop())
	
////////////////////////////////////////////////// INICIO DA IMPORTACAO /////////////////////////////////////////////////////

_aAreaTrb1 := GetArea()
DbSelectArea(cArqTrb01)
(cArqTrb01)->(DbGoTop())
Do while !(cArqTrb01)->(eof())
	
	_cCliente := RIGHT((cArqTrb01)->INDP01,06)
	_dDataped := STOD((cArqTrb01)->INDP03)
	
	IncProc("Importando Indenizacoes... "+ALLTRIM(_cCliente))
	
	If _cCliente == "000000"
		If !(cArqTrb01)->(EOF())
			(cArqTrb01)->(DbSkip())
			LOOP
		EndIf
	EndIf
	
	_tInden := 0 // total da indenizacao
	_cPrxcodi := GETSXENUM("SZB", "ZB_CODIGO") //PEGA O PROXIMO NUMERO DE INDENIZACAO
	
	//BUSCA O NOME DO CLIENTE
	_aAreaTmp := GetArea()
	DbSelectArea("SA1")
	DbSetOrder(1)
	If (DbSeek(xFilial("SA1")+_cCliente+"01"))
		_cNomClie := SA1->A1_NOME
	EndIf
	RestArea(_aAreaTmp)
	
	_aAreaSZB := GetArea()
	Dbselectarea("SZB")
	DbSetOrder(2)
	If Dbseek(xFilial("SZB")+_cCliente+"01"+DTOS(_dDataped))
		
		//IMPORTACAO DOS ITENS DAS INDENIZACOES
		_tInden:=0
		
		_aAreaTrb2 := GetArea()
		DbSelectArea(cArqTrb02)
		(cArqTrb02)->(DbSetOrder(1))
		(cArqTrb02)->(dbseek((cArqTrb01)->INDP02))
		Do While !(cArqTrb02)->(Eof()) .AND. (cArqTrb01)->INDP02 == (cArqTrb02)->INDI01
			
			//DESCRICAO DO PRODUTO
			_aAreaTmp := GetArea()
			DbSelectArea("SB1")
			DbSetOrder(1)
			If (DbSeek(xFilial("SB1")+(cArqTrb02)->INDI02))
				_cDescri := SB1->B1_DESC
			EndIf
			RestArea(_aAreaTmp)
			
			//GRAVA OS ITENS DA INDENIZACAO
			_aAreaSZC := GetArea()
			DbSelectArea("SZC")
			DbSetOrder(1)
			If !(DbSeek(xFilial("SZC")+_cCliente+"01"+DTOS(_dDataped)))
				RecLock("SZC",.T.)
				SZC->ZC_FILIAL  := xFilial("SZC")
				SZC->ZC_CODIGO  := _cPrxcodi
				SZC->ZC_CLIENTE := _cCliente
				SZC->ZC_DATAPED := _dDataped
				SZC->ZC_LOJA    := "01"
				SZC->ZC_PRODUTO := (cArqTrb02)->INDI02
				SZC->ZC_DESCRI  := _cDescri
				SZC->ZC_QUANT   := VAL((cArqTrb02)->INDI03)/100
				SZC->ZC_VLRUNI  := VAL((cArqTrb02)->INDI04)/100
				SZC->ZC_TOTAL   := ROUND((ZC_QUANT*ZC_VLRUNI), 2)
				
				_tInden += Val((cArqTrb02)->INDI03)/100 * Val((cArqTrb02)->INDI04)/100
				
				MsUnlock("SZC")
			EndIf
			RestArea(_aAreaSZC)
			(cArqTrb02)->(DbSkip())
			
			RecLock("SZB",.T.)
			SZB->ZB_CODIGO  := _cPrxcodi
			SZB->ZB_CLIENTE := _cCliente
			SZB->ZB_LOJA    := "01"
			SZB->ZB_NOMCLI  := _cNomClie
			SZB->ZB_DATA    := _dDataped
			SZB->ZB_LOTE    := (cArqTrb01)->INDP04
			SZB->ZB_OBSERV  := (cArqTrb01)->INDP05
			SZB->ZB_LISTA   := (cArqTrb01)->INDP08
			SZB->ZB_COMNF   := (cArqTrb01)->INDP09
			SZB->ZB_NOTA    := (cArqTrb01)->INDP10
			SZB->ZB_MOTIND  := (cArqTrb01)->INDP11
			//SZB->ZB_STATUS  := "1" //  1-Nao lib.  2-Liberada
			//SZB->ZB_SITUA  := "1" //  1-Aguardando Impressao
			SZB->ZB_SITUA  := "01" //  1-Aguardando Impressao
			
			//SOMENTE SE NOTA FISCAL == NAO
			IF SZB->ZB_COMNF == "N"
				//  4-Aguardando Impressao 6-Liberada
				//SZB->ZB_STATUS  := IIf( (_tInden <= mv_par07) .And. (SZB->ZB_MOTIND $ "006/007/008"), "2", "1")
				SZB->ZB_SITUA  := IIf( (_tInden <= mv_par07) .And. (SZB->ZB_MOTIND $ "006/007/008"), "6", "1")
				//IF SZB->ZB_STATUS == "2"
				IF SZB->ZB_SITUA == "6"
					SZB->ZB_VLRLIBE := _tInden
					SZB->ZB_SALDO   := _tInden
					SZB->ZB_TIPO    := "01"
				ENDIF
			ENDIF
			
			//1=AGUARDANDO IMPRESSAO
			//SZB->ZB_SITUA   := "1"
			SZB->ZB_TOTAL   := _tInden
			If SZB->ZB_MOTIND == "001" .or. SZB->ZB_MOTIND == "006"
				SZB->ZB_AFIXO   := (cArqTrb01)->INDP12 //"N.ATIVO"
			EndIf
			MsUnlock("SZB")
			
			CONFIRMSX8() //GRAVA O NUMERO DO REGISTRO UTILIZADO
			
		EndDo
		RestArea(_aAreaTrb2)
		
	EndIf
	RestArea(_aAreaSZB)
	
	//GRAVA OS CODIGOS NO ARQUIVO TEMPORARIO
	DbSelectArea(cArqTrb01)
	RecLock(cArqTrb01,.F.)
	(cArqTrb01)->INDP13 := _cPrxcodi
	MsUnlock(cArqTrb01)
	
	(cArqTrb01)->(DbSkip())
EndDo
RestArea(_aAreaTrb1)

RestArea(_aArea)

_lImpInd := .T.

Return