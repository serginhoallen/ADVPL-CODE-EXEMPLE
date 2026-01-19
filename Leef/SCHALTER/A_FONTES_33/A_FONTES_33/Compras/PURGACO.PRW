#include "protheus.ch"
#include "totvs.ch"
#include "shell.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PURGACO   ºAutor  ³Josue Valente       º Data ³ 03/NOV/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para preparo de documentos Anexos para Compras      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PURGACO(_cProduto,_cPedido,_cItem,_cFornece,_cLoja)

	Private _lDocProd	:= .F.
	Private _cDocProd	:= ""
	Private _cDocTXT	:= ""
	Private _cArqGen	:= ""
	Private _cPastaFTP	:= ""
	
	// 1 - Localiza documentos na tabela ZD1
	// 2 - Monta lista com documentos do produto
	// 3 - Cria TXT contendo registros da ZD1 do tipo PRODUTO
	// 4 - Prepara arquivo ZIP nomeado PEDIDO_ITEM.ZIP contendo documentos listados acima + extensoes complementares .X_B / .DWG / .CDR + .TXT
	// 5 - Salva arquivo ZIP na mesma pasta Pedidos HTML.

	//Localiza documentos na tabela ZD1
	dbSelectArea("ZD1")
	dbSetOrder(1)
	If dbSeek( xFilial("ZD1") + _cProduto )
	
		_lDocProd := .T.
	
		Do While ZD1->ZD1_CODIGO == _cProduto .and. ZD1->ZD1_FILIAL == xFilial("ZD1") .and. !Eof()
		
			//monta lista com documentos existentes
			_cDocProd := AllTrim( _cDocProd + " " + AllTrim(ZD1->ZD1_DOC) )
			
			//adiciona arquivos complementares das extensoes .X_B / .DWG / .CDR

			_cArqGen := SubStr(ZD1->ZD1_DOC  , 1 , RAT(".",ZD1->ZD1_DOC)-1 )
			
			//.X_B
			If File(_cArqGen + ".X_B")
				_cDocProd := AllTrim( _cDocProd + " " + _cArqGen + ".X_B" )
			Endif

			//.DWG
			If File(_cArqGen + ".DWG")
				_cDocProd := AllTrim( _cDocProd + " " + _cArqGen + ".DWG" )
			Endif
	
			If File(_cArqGen + ".X_T")  // Assis em 150721 - 55277 
				_cDocProd := AllTrim( _cDocProd + " " + _cArqGen + ".X_T" )
			Endif
			
			//.CDR
			If File(_cArqGen + ".CDR")
				_cDocProd := AllTrim( _cDocProd + " " + _cArqGen + ".CDR" )
			Endif			
			
			//cria conteudo para TXT
			If ZD1->ZD1_TPDOC = "P"

				_cDocTXT := _cDocTXT + CHR(13) + CHR(10) + AllTrim(ZD1->ZD1_CODIGO) + " - " + SubStr( ZD1->ZD1_DOC , RAT("\",ZD1->ZD1_DOC) + 1 , LEN(AllTrim(ZD1->ZD1_DOC)) - RAT("\",ZD1->ZD1_DOC) )
			
			Endif			

			dbSkip()
		
		EndDo	
	
	Endif

    //cria TXT com registros tipo Produto
	If !Empty(_cDocTXT)

//OK	_cDocProd := AllTrim( _cDocProd + ' ' + 'D:\"totvs 11"\Microsiga\Protheus_Data\Pedidos\HTML\Listas\LISTA_' + _cPedido + '_' + _cItem + '.TXT')

		MemoWrit("T:\Pedidos\HTML\Listas\LISTA_" + _cPedido + "_" + _cItem + ".TXT", _cDocTXT)		
		_cDocProd := AllTrim( _cDocProd + ' ' + 'T:\Pedidos\HTML\Listas\LISTA_' + _cPedido + '_' + _cItem + '.TXT')

	EndiF

	//Preparar ZIP
	If !Empty(_cDocProd)

		//OK- Ex.: WaitRun('T:\COMPAC\RAR a -ep -inul \\192.168.1.15\' + '"totvs 11"' + '\Microsiga\' + _cPedido + '_' + _cItem + '.ZIP ' + _cDocProd , SW_NORMAL )
		WaitRun('T:\COMPAC\RAR a -ep -inul ' + 'T:\Pedidos\HTML\' + _cPedido + '_' + _cItem + '.ZIP ' + _cDocProd , SW_NORMAL )
		
		//Copia p o Servidor		
		CpyT2S( 'T:\Pedidos\HTML\' + _cPedido + '_' + _cItem + '.ZIP ', "\dirdoc\zipcom", .F. )

		//---------------------------------------------------------

		//If _cFornece + _cLoja == "00018401"	//Menno
		//	_cPastaFTP := "menno"                                     chamado leef 48971
		//Endif                                                       christian informa que nao usam mais FTP
		//If _cFornece + _cLoja == "00099601"	//Automabras          pede para desabilitar : 
		//	_cPastaFTP := "automabras"
		//Endif
		//If _cFornece + _cLoja == "00136901"	//Metalgava
		//	_cPastaFTP := "metalgava"
		//Endif
        _cPastaFTP:=""
		If _cPastaFTP <> ""

			// CONECTA NO FTP de Fornecedores Schalter
			If .not. ftpconnect("170.246.0.121",21,"suprimentos","Sch@3435##")
				msgalert("Nao foi possivel conectar ao FTP do Fornecedor " + Upper(_cPastaFTP))
				Return .f.
			Endif

			// MUDA PARA O DIRETORIO DESEJADO NO SERVIDOR REMOTO
//			If .not. ftpdirchange("/" + _cPastaFTP)
//				msgalert("Nao foi possivel mudar para a pasta do Fornecedor " + Upper(_cPastaFTP))
//				ftpdisconnect()
//				Return .f.
//			Endif

			// UPLOAD DO(S) ARQUIVO(S)
			If .not. ftpupload("\dirdoc\zipcom\" + _cPedido + "_" + _cItem + ".ZIP","/" + _cPastaFTP + "/" + _cPedido + "_" + _cItem + ".ZIP")
				msgalert("Nao foi possivel transferir o arquivo para o FTP do Forncedor " + Upper(_cPastaFTP))
				ftpdisconnect()
				Return .f.
			Endif

			// DESCONECTA FTP
			ftpdisconnect()

		Endif

		//---------------------------------------------------------

	Endif

Return(_lDocProd)
