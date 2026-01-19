#include "protheus.ch"    
#include "shell.ch"
#DEFINE DEFAULT_FTP 21    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPURGACO   บAutor  ณJosue Valente       บ Data ณ 03/NOV/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para preparo de documentos Anexos para Compras      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SCHALTER Ltda.                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function TSTFTP()

	Local aRetDir	:= {}

	// CONECTA NO FTP de Fornecedores Schalter
	If .not. ftpconnect("170.246.0.121",21,"suprimentos","Sch@3435##")
		msgalert("Nao foi possivel conectar ao FTP de Fornecedores")
		Return .f.
	Endif

	// MUDA PARA O DIRETORIO DESEJADO NO SERVIDOR REMOTO
//	If .not. ftpdirchange("/menno") 
//		msgalert("Nao foi possivel mudar para a pasta do Fornecedor Menno")
//		ftpdisconnect()
//		Return .f.
//	Endif

//	'T:\Pedidos\HTML\' + _cPedido + '_' + _cItem + '.ZIP '
//	"/" + _cPastaFTP + "/" + _cPedido + '_' + _cItem + '.ZIP '

//	aRetDir := FTPDIRECTORY( "*.*" , "D" )

	// UPLOAD DO(S) ARQUIVO(S)
	If .not. ftpupload("\DANFES\danfe_00000120180704095515.pdf","/menno/danfe_00000120180704095515.pdf")
		msgalert("Nao foi possivel transferir o arquivo para o FTP do Forncedor menno")
		ftpdisconnect()
		Return .f.
	Endif

	// DESCONECTA FTP
	ftpdisconnect()

Return()