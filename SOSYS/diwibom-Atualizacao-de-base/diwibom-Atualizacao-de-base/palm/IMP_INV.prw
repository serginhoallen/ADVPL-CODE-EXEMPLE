#INCLUDE "RWMAKE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMP_INV   ºAutor  ³Jose Luis Vergani   º Data ³  30/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que realiza a importacao do inventario de conserva-º±±
±±º          ³doras realizado pelos vendedores                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Utilizacao                                                 º±±
±±º_cVendedor³ Codigo do vendedor referente a importacao                  º±±
±±º_cSequen  ³ Sequencia que define o arquivo a ser importado             º±±
±±º_aArqTrb  ³ Array com relacao de arquivos temporarios                  º±±
±±º_cDir     ³ Endereco dos arquivos a serem importados                   º±±
±±º_lImpInv  ³ Variavel booleana que define se o relatorio sera impresso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Imp_INV(_cVendedor, _cSequen, _aArqTrb, _cDir, _lImpInv)

Local _aArea     := GetArea()
Local _aAreaTrbB := {}
Local _aAreaTrb  := {}

Private cArqTrb11 := GetNextAlias()

//Cria Arquivo Trabalho - Inventario Conservadora
u_ArqTrb ("Cria", cArqTrb11, {{"INCON01","C",  08,0}, ; // Codigo do Cliente
									  {"INCON02","C",  06,0}, ; // Numero do ativo fixo
									  {"INCON03","C",  08,0}, ; // Data do inventario
									  {"INCON04","C", 120,0}, ; // Descricao do inventario
									  {"INCON05","C",  06,0}, ; // Marca da conservadora
									  {"INCON06","C",  06,0}, ; // Modelo da conservadora
									  {"INCON08","C",  01,0}, ; // Haste Sim ou Nao
									  {"INCON10","C",  03,0}, ; // Localização da Conservadora 
									  {"INCON07","C",  01,0}, ; // Inconsistencia Sim ou Nao
									  {"INCON09","C", 100,0}}, ;// Descricao da inconsistencia
                              {"INCON01"}, ;
                              _aArqTrb)

_cArquivo   := _cDir+"\INCON"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	DbSelectArea(cArqTrb11)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
Endif

//Inventario da conservadora
_aAreaTrbB := GetArea()
_inco := .f.
dbSelectArea(cArqTrb11)
(cArqTrb11)->(dbgotop())
do while !(cArqTrb11)->(eof())
	
	_cCliente := RIGHT((cArqTrb11)->INCON01,06)
	_cAfixo   := (cArqTrb11)->INCON02
	_dData    := STOD(INCON->INCON03)
	_cDescri  := (cArqTrb11)->INCON04
	_cCodMar  := (cArqTrb11)->INCON05
	_cCodMod  := (cArqTrb11)->INCON06
	_cHaste   := (cArqTrb11)->INCON08
	_cNomcli  := ""
	_cLocali	 := (cArqTrb11)->INCON10
	
	IncProc("Importando Inventario de Conservadoras... cliente:"+_cCliente)
	
	_aAreaTmp := GetArea()
	dbselectarea("SA1")
	dbsetorder(1)
	if dbseek(xFilial("SA1")+_cCliente)
		_cNomCli := SA1->A1_NOME
	endif
	RestArea(_aAreaTmp)
	
	_cDesMod := ""
	_cDesMod := TABELA("ZC", _cCodMod)
	
	_aAreaTmp := GetArea()
	Dbselectarea("SZJ")
	Reclock("SZJ",.T.)
	SZJ->ZJ_CODCLI := _cCliente
	SZJ->ZJ_NOMCLI := _cNomCli
	SZJ->ZJ_AFIXO  := _cAfixo
	SZJ->ZJ_DATA   := _cData
	SZJ->ZJ_DESCRI := _cDescri
	SZJ->ZJ_CODMAR := _cCodMar
	DbSelectArea(ST7)
	DbSetOrder(1)
	If (DbSeek(xFilial("ST7")+_cCodMar))
	   SZJ->ZJ_DESMAR := "T7_NOME"
	EndIf
	SZJ->ZJ_MODKIB := _cCodMod
	SZJ->ZJ_DESKIB := _cDesMod
	Msunlock("SZJ")
	RestArea(_aAreaTmp)
	
	_aAreaTmp := GetArea()
	DbSelectArea("ST9")
	DbSetOrder(1)
	If DbSeek(xFilial("ST9")+_cAfixo)
		
		//CONSISTE MARCA DA CONSERVADORA
		If ST9->T9_FABRICA != _cCodMar
			
			_aAreaTmp2 := GetArea()
			
			dbSelectArea(cArqTrb11)
			Reclock(cArqTrb11,.F.)
			(cArqTrb11)->INCON07 := "S"
			(cArqTrb11)->INCON09 := "MARCA NAO CONFERE COM CADASTRO, "
			Msunlock(cArqTrb11)
			
			RestArea(_aAreaTmp2)
		EndIf
		
		//CONSISTE MODELO DA CONSERVADORA
		If ST9->T9_CODMOD != _cCodMod
			
			_aAreaTmp2 := GetArea()
			
			DbSelectArea(cArqTrb11)
			_cIncon := alltrim((cArqTrb11)->INCON09)
			Reclock(cArqTrb11, .f. )
			(cArqTrb11)->INCON07 := "S"
			(cArqTrb11)->INCON09 := _cIncon + "MODELO NAO CONFERE COM CADASTRO, "
			Msunlock(cArqTrb11)
			
			RestArea(_aAreaTmp2)
			
		Endif
		
		//CONSISTE O CLIENTE EM QUE A CONSERVADORA ESTA
		If ST9->T9_CLIENTE != _cCliente

			_aAreaTmp2 := GetArea()
						
			DbSelectArea(cArqTrb11)
			_cIncon := alltrim((cArqTrb11)->INCON09)
			Reclock(cArqTrb11,.F.)
			(cArqTrb11)->INCON07 := "S"
			(cArqTrb11)->INCON09 := _cIncon + "CLIENTE NAO CONFERE COM CADASTRO " + IIf(empty((cArqTrb11)->incon04),", CONSERVADORA ENCONTRADA NO CLIENTE", "" )
			Msunlock(cArqTrb11)
			
			RestArea(_aAreaTmp2)
		EndIf
		
		// grava informacoes no ST9, data ultimo inventario e vendedor que fez o inventario
		dbselectarea("ST9")
		RecLock("ST9",.F.)
		st9->t9_ultinv := _dData
		st9->t9_veninv := _cVendedor
		st9->t9_haste  := _cHaste 
		st9->t9_wlocali := _cLocali    //Por Gustavo Cornelli 29/12/11
		MsUnlock("ST9")
	endif
	RestArea(_aAreaTmp)
	
	//Faz tratamento de obrigatoriedade para o inventario do cliente
	_aAreaTmp := GetArea()
	DbSelectArea("SA3")
	DbSetOrder(1)
	If Dbseek(xFilial("SA3")+_cVendedor)
	    _aAreaTmp2 := GetArea()
		DbSelectArea("SA1")
		DbSetOrder(1)
		If DbSeek(xFilial("SA1")+_cCliente+"01")
			//Se a data da importacao estiver entre a data do periodo de inventario, obrigatorio = N
			If _cData >= sa3->a3_dtinii .and. _cData <= sa3->a3_dtfini
				Reclock("SA1",.F.)
				SA1->A1_OBRINVE := "N"
				MsUnlock("SA1")
			EndIf
		EndIf
		RestArea(_aAreaTmp2)
	EndIf
	RestArea(_aAreaTrb)
	
	(cArqTrb11)->(dbskip())
	
End Do
RestArea(_aAreaTrbB)

RestArea(_aArea)

_lImpInv := .T.

Return