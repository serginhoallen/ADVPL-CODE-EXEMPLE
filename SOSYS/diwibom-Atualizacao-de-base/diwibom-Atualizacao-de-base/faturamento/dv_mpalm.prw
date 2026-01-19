
#include "rwmake.ch"
#include "topconn.ch"
//#include "totvs.ch"

//#include "tbiconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ DV_MPALM ≥ Autor ≥ Eleandro Casagrande   ≥ Data ≥ Mar/2004 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Transferencia de Dados entre SIGAADV/PALMTOP               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Observacao≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Utilizacao≥ Especifico para Divibom                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao Efetuada                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥          ≥               ≥                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function DV_MPALM()

Private _inco := .f.
Public _xCONF := 0

@ 100,000 TO 350,540 DIALOG oDlg TITLE "Importacao de Dados - Protheus X SmartPhone"
@ 010,005 TO 060,265
@ 035,035 SAY "Esta Rotina permite a troca de dados entre o Protheus e o SmartPhone."
//@ 070,005 BUTTON "_Exportar  Clientes/Produtos ... "  SIZE 80,20 ACTION U_DV_EPALM()
@ 070,105 BUTTON "_Importar  Pedidos..."              SIZE 70,20 ACTION U_DV_IPALM(.F.)
//@ 070,195 BUTTON "Exportar _Supervisores"             SIZE 70,20 ACTION U_DV_ESUPE()
//@ 100,005 BUTTON "Importar _Supervisores"             SIZE 70,20 ACTION U_DV_ISUPE()
@ 100,105 BUTTON "_Abandonar"                         SIZE 70,20 ACTION oDlg:End()
ACTIVATE DIALOG oDlg Centered

Return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ DV_IPALM ≥ Autor ≥  Eleandro Casagrande  ≥ Data ≥  Mar/2004  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina de importacao dos dados do palmtop                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ DV_IPALM                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
User Function DV_IPALM(lBat)

Local _cCodCli := ""
Local	_cCodCid :=	""        
Local _aFiles  := {}
Local lContinua := .F.
Local aRotas := {}

Private _cVendedor := ""

U_DWATUREG()

//20170622 - melhoria para poder rodar a rotina automaticamente
If lBat == Nil
	lBat := .F.
Endif

If !lBat
	If !MsgBox("Importa dados dos Vendedores ?","Aviso","YESNO")
		Return(.F.)
	EndIf
Endif
aPedRej  := {}
_xEvan   := 0

cPerg :=Padr("DVIPLM",Len(SX1->X1_GRUPO))
_VldImpVen()

If lBat

	Pergunte(cPerg,.F.)
	U_GravaSX1(cPerg, "01", "   " )
	U_GravaSX1(cPerg, "02", "   " )
	U_GravaSX1(cPerg, "03", 1 ) 
	U_GravaSX1(cPerg, "04", 1 )
	U_GravaSX1(cPerg, "05", 1 )
	U_GravaSX1(cPerg, "06", 1 )
	U_GravaSX1(cPerg, "07", 1 )
	U_GravaSX1(cPerg, "08", 1 )
	U_GravaSX1(cPerg, "09", 1 )
	U_GravaSX1(cPerg, "10", 1 )
	U_GravaSX1(cPerg, "11", 1 )
	U_GravaSX1(cPerg, "12", 1 )
	U_GravaSX1(cPerg, "13", 1 )
	U_GravaSX1(cPerg, "14", 1 )
	U_GravaSX1(cPerg, "15", 1 )
	U_GravaSX1(cPerg, "16", 1 )

	lContinua := .T.
	
	_cDir  := "\importa_aut\" //20181009
	aArqDir := DIRECTORY( _cDir +"*.txt*", "D")
	
	For  i:=1 to len(aArqDir)
		If aArqDir[i][5] = "D" .AND. !("." $ aArqDir[i][1]) //20181009 
			aAdd(aRotas, aArqDir[i][1])
		Endif
	Next
	
	_inco := .f. //20181009

Else

	If Pergunte(cPerg,.T.)
		lContinua :=.T.
	Else
		lContinua :=.F.
	Endif
	aAdd(aRotas, mv_par01)
Endif

If lContinua

For ix := 1 to len(aRotas) 

	_cVendedor  := aRotas[ix] //mv_par01	
	
	//20130529 - para Katia vai ser no local padrao (servidor), e para os demais vai ser c:\importa\
	_cUser := UPPER(ALLTRIM(SUBSTR(cUsername,1,15)))//ALLTRIM(SUBSTR(UPPER(cUsername),7,15))  //2013
	if lBat .or. _cUser $ ALLTRIM(GETMV("DW_USRIMPP")) //"FATURAMENTO/ADMINISTRADOR"
		_cDir  := "\IMPORTA\"+Alltrim(_cVendedor)
	/*20190625
	IF lBat //20181009
		_cDir  := "\IMPORTA_AUT\"+Alltrim(_cVendedor)
	ElseIf _cUser $ ALLTRIM(GETMV("DW_USRIMPP")) //"FATURAMENTO/ADMINISTRADOR"
		_cDir  := "\IMPORTA\"+Alltrim(_cVendedor)*/
	else
		_cDir  := "C:\Arquivo FTP\"+Alltrim(_cVendedor)
	endif
	/////////////////////////////////////////////////////////////////////////
		
	if mv_par07 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Cabecalho do pedido de indenizacao   ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "INDP01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "INDP02","C", 06,0 })   // Numero do pedido
		AADD(aCampos, { "INDP03","C", 08,0 })   // Data do pedido
		AADD(aCampos, { "INDP04","C", 15,0 })   // Numero do lote
		AADD(aCampos, { "INDP05","C",120,0 })   // Observacao para o pedido
		AADD(aCampos, { "INDP06","C", 04,0 })   // Horario inicio
		AADD(aCampos, { "INDP07","C", 04,0 })   // Horario fim
		AADD(aCampos, { "INDP08","C", 03,0 })   // Codigo da lista
		AADD(aCampos, { "INDP09","C", 01,0 })   // Com nota S/N
		AADD(aCampos, { "INDP10","C", 06,0 })   // Numero da nota fiscal
	   	//20140512 - campo removido pela Claudia (Full Soft)
	   //Foi tirado do arquivo de indenizaÁ„o INDP o campo motivo de indenizaÁ„o (PosiÁ„o 175, depois tem sÛ o ativo fixo com 6 dÌgitos)
	   //AADD(aCampos, { "INDP11","C", 03,0 })   // Codigo do motivo da indenizacao
		AADD(aCampos, { "INDP11","C", 07,0 })   // Codigo do ativo fixo //era INDOP12
		AADD(aCampos, { "INDP12","C", 06,0 })   // Numero do codigo a ser gravado no siga //era INDP13
		//20180320 - AdiÁ„o da GeolocalizaÁ„o, conforme novo layout da Fullsoft
		AADD(aCampos, { "INDP13","C", 14,0 })    // Data/Hora geolocalizaÁ„o
		AADD(aCampos, { "INDP14","C", 10,0 })    // Latitude
		AADD(aCampos, { "INDP15","C", 10,0 })    // Longitude
		AADD(aCampos, { "INDP16","C", 20,0 })    // Tipo GPS		
		
		cIndp := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cIndp,"INDP",.T.,.F.)
		IndRegua("INDP",cIndp,"INDP01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\INDP*")
      else      
          _aFiles :=  {{"INDP"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   		DbSelectArea("INDP")
	   			Append From &_cArquivo SDF
   				Delete all for empty(INDP->INDP01)
   			EndIf
      next
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Indenizacoes Itens                   ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		//20140512 - campos de descontos removidos, estavam fixos
		/*Itens da indenizacao, arquivo INDI
		Numero 6
		Produto 8
		Quantidade 14
		PreÁo 7
		Valor ST 7
		Motivo indenizaÁ„o 3*/
		
		AADD(aCampos, { "INDI01","C", 06,0 })   // Numero do pedido
		AADD(aCampos, { "INDI02","C", 08,0 })   // Codigo do produto
		AADD(aCampos, { "INDI03","C", 14,0 })   // Quantidade
		AADD(aCampos, { "INDI04","C", 07,0 })   // Preco de venda
		AADD(aCampos, { "INDI05","C", 07,0 })   // Valor substituicao trib
		AADD(aCampos, { "INDI06","C", 03,0 })   // Movito Indenizacao		
		AADD(aCampos, { "INDI07","C", 03,0 })   // SubMovito Indenizacao
		
		//AADD(aCampos, { "INDI05","C", 04,0 })   // Perc. de desconto
		//AADD(aCampos, { "INDI07","C", 04,0 })   // Perc. desc sub-grupo
		//AADD(aCampos, { "INDI08","C", 04,0 })   // Perc. desc grupo
		//AADD(aCampos, { "INDI09","C", 04,0 })   // Perc. desc grupo de clientes

   		
		cIndc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cIndc,"INDI",.T.,.F.)
		IndRegua("INDI",cIndc,"INDI01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\INDI*")
      else      
          _aFiles := {{"INDI"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("INDI")
	   		Append From &_cArquivo SDF
   			Delete all for empty(INDI->INDI01)
   		EndIf
      next
				
	endif
	
	if mv_par03 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Cabecalho de Pedidos                 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "PED01","C", 08,0 })    // Cod. Cliente
		AADD(aCampos, { "PED02","C", 06,0 })    // Num. Pedido
		AADD(aCampos, { "PED03","C", 08,0 })    // Data do Pedido
		AADD(aCampos, { "PED04","C", 15,0 })    // Numero do Pedido de compra do cliente
		AADD(aCampos, { "PED05","C",120,0 })    // Observacao para o pedido
		AADD(aCampos, { "PED06","C", 04,0 })    // Horario que iniciou o pedido
		AADD(aCampos, { "PED07","C", 04,0 })    // Horario que terminou
		AADD(aCampos, { "PED08","C", 01,0 })    // Identificacao da operacao 1=Venda/2=Indenizacao
		AADD(aCampos, { "PED09","C", 08,0 })    // Valor da indenizacao
		AADD(aCampos, { "PED10","C", 03,0 })    // Codigo da lista de preco
		AADD(aCampos, { "PED11","C",120,0 })    // ObservaÁ„o do pedido
		AADD(aCampos, { "PED12","C", 01,0 })    // Mistura ou Figuracao		
		//20140512 - Claudia - Fullsoft- Foi adicionado o campo contrato de bonificaÁ„o no final do arquivo do pedido PED com 6 digitos
		AADD(aCampos, { "PED13","C", 06,0 })    // Contrato de bonificaÁ„o
		//20180320 - AdiÁ„o da GeolocalizaÁ„o, conforme novo layout da Fullsoft
		AADD(aCampos, { "PED14","C", 14,0 })    // Data/Hora geolocalizaÁ„o
		AADD(aCampos, { "PED15","C", 10,0 })    // Latitude
		AADD(aCampos, { "PED16","C", 10,0 })    // Longitude
		AADD(aCampos, { "PED17","C", 20,0 })    // Tipo GPS  
		  
		//campos criados
		AADD(aCampos, { "PED18","C", 05,0 })    // Codigo da Cidade // era PED11
		AADD(aCampos, { "PED19","C", 06,0 })    // Numero do Pedido no Sistema   // era PED12
		//AADD(aCampos, { "PED19","C", 09,0 })    // Numero do Pedido no Sistema   // era PED12   - 20180403 - Pedido com 9 casas
		AADD(aCampos, { "PED20","C", 02,0 })    // Filial   //Era PED13   
			
		cPed := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cPed,"PED",.T.,.F.)
		IndRegua("PED",cPed,"PED02",,,"Selecionando Registros...")	                                            		
      cPed1:=Substr(cPed,1,7)+"1"
	    
	  if empty(mv_par02)
          _aFiles := Directory(_cDir+"\PED*")
      else      
          _aFiles := {{"PED"+Alltrim(_cVendedor)+"."+mv_par02}}
	  endif
     
      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("PED")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(PED->PED01)
   		EndIf
      next
    
      		                  
   	DbSelectArea("PED")
   	DbGoTop()
   	Do While !EOF()     
   	   _cCodCli := SUBSTR(PED->PED01,3,6)
       _cCodCid :=	FbuscaCpo("SA1",1,Xfilial("SA1")+_cCodCli, "A1_COD_MUN")

   		dbselectarea("PED")
    		reclock("PED",.F.)
	   		PED->PED18 := _cCodCid
	   		msunlock("PED")    		   	      	   

   		dbselectarea("PED")
	   	dbskip()   	
   	enddo

   	DbGoTop()
    Index on PED->PED18 to &cPed1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Itens do Pedidos                     ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "ITEM01","C", 06,0 })    // Numero Pedido
		AADD(aCampos, { "ITEM02","C", 08,0 })    // Codigo do Produto
		AADD(aCampos, { "ITEM03","C", 14,0 })    // Quantidade
		AADD(aCampos, { "ITEM04","C", 14,0 })    // Quantidade bonificada
		AADD(aCampos, { "ITEM05","C", 07,0 })    // Preco de venda
		AADD(aCampos, { "ITEM06","C", 04,0 })    // Percentual de desconto
		AADD(aCampos, { "ITEM07","C", 07,0 })    // Valor da substituicao tributaria
		AADD(aCampos, { "ITEM08","C", 04,0 })    // Perc. de desc sub-grupo
		AADD(aCampos, { "ITEM09","C", 04,0 })    // Perc. de desc grupo
		AADD(aCampos, { "ITEM10","C", 04,0 })    // Perc. de desc grupo de clientes
		AADD(aCampos, { "ITEM11","C", 14,0 })    // Estoque do Produto
		AADD(aCampos, { "ITEM12","C", 10,0 })    // Senha digitada para liberaÁ„o se estoque menor
		//20160225
		AADD(aCampos, { "ITEM13","C", 08,0 })    // ID BonificaÁ„o/AÁ„o
				
		//campos que n„o est„o no layout, s„o alimentados pela rotina
		AADD(aCampos, { "ITEM14","C", 06,0 })    // Numero do Pedido no Sistema
		AADD(aCampos, { "ITEM15","C", 02,0 })    // Filial
		
		AADD(aCampos, { "ITEM16","C", 10,0 })    // OrdenaÁ„o
		
		cItem := CriaTrab(aCampos,.T.)	
		DbUseArea(.T.,,cItem,"ITEM",.T.,.F.)
		IndRegua("ITEM",cItem,"ITEM01",,,"Selecionando Registros...")
		cItem1:=Substr(cItem,1,7)+"1"

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\ITEM*")
       else      
          _aFiles :=  {{"ITEM"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

		For n := 1 To Len(_aFiles)
			_cArquivo   := _cDir+"\"+_aFiles[n,1] 

			If File(alltrim(_cArquivo))
				DbSelectArea("ITEM")
				Append From &_cArquivo SDF
				Delete all for empty(ITEM->ITEM01)
			Endif
		next	
		
  	   DbSelectArea("ITEM")
	   DbGoTop()

	   //Marcelo - 20230418 - Diogo pediu para n„o mudar ordenaÁ„o dos itens

	   _contador := "001"
	   Do While !EOF()			
			DbSelectArea("ITEM")
		  	RecLock("ITEM", .F.)
			ITEM->ITEM16 :=  ITEM->ITEM01 + "-" + _contador
			_contador := SOMA1(_contador)
			
			//ITEM->ITEM16 := ITEM->ITEM01
			
			//dbselectarea("SB1")
			//dbsetorder(1)
			//DbSeek(xFilial("SB1")+PalmToProd(ITEM->ITEM02))
			
			//dbselectarea("SX5")
			//dbsetorder(1)
			//if dbseek(xFilial("SX5") + "Z6" + SB1->B1_SUBGPO )
			//	ITEM->ITEM16 := ITEM->ITEM01 + "-" + LEFT(sx5->x5_desceng,2)
			//else
			//	ITEM->ITEM16 := ITEM->ITEM01 + "-99 " 	
			//endif
			
			DbSelectArea("ITEM")		
	   		MsUnlock("ITEM")
	 		DbSkip()
		EndDo

		 Index on ITEM->ITEM16 to ITEM			
		 DbSelectArea("ITEM")
		 DbSetOrder(1) 
		 DbGoTop()
	
	EndIf
	
	if mv_par04 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Mensagens                            ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "MENS01","C", 03,0 })   // Identificacao do Destinatario
		AADD(aCampos, { "MENS02","C", 08,0 })   // Data da Mensagem
		AADD(aCampos, { "MENS03","C", 04,0 })   // Horario da Mensagem
		AADD(aCampos, { "MENS04","C",120,0 })   // Texto da Mensagem
		
		cMens := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMens,"MENS",.T.,.F.)
		IndRegua("MENS",cMens,"MENS01",,,"Selecionando Registros...")
		
	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\MENS*")
      else      
          _aFiles := {{"MENS"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("MENS")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(MENS->MENS01)
   		EndIf
      next

	endif
	
	
	if mv_par05 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Motivos Nao Atendimento              ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "MOTI01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "MOTI02","C", 08,0 })   // Data de Atendimento (AAAAMMDD)
		AADD(aCampos, { "MOTI03","C", 04,0 })   // Hora do Atendimento (HHMM)
		AADD(aCampos, { "MOTI04","C", 02,0 })   // Codigo do Motivo
		//20180320 - AdiÁ„o da GeolocalizaÁ„o, conforme novo layout da Fullsoft
		AADD(aCampos, { "MOTI05","C", 14,0 })    // Data/Hora geolocalizaÁ„o
		AADD(aCampos, { "MOTI06","C", 10,0 })    // Latitude
		AADD(aCampos, { "MOTI07","C", 10,0 })    // Longitude
		AADD(aCampos, { "MOTI08","C", 20,0 })    // Tipo GPS	
				
		cMoti := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMoti,"MOTI",.T.,.F.)
		IndRegua("MOTI",cMoti,"MOTI01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\MOTI*")
       else      
         _aFiles := {{"MOTI"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
      	_cArquivo   := _cDir+"\"+_aFiles[n,1] 
	    If File(alltrim(_cArquivo))
		   	DbSelectArea("MOTI")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(MOTI->MOTI01)
   		EndIf
      next

		//
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Motivos de atendimentos fora do roteiro                      ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "ATEN01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "ATEN02","C", 08,0 })   // Data de Atendimento (AAAAMMDD)
		AADD(aCampos, { "ATEN03","C", 04,0 })   // Hora do Atendimento (HHMM)
		AADD(aCampos, { "ATEN04","C", 50,0 })   // Descricao do motivo do atendimento fora do roteiro
		
		cMotiF := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMotiF,"ATEN",.T.,.F.)
		IndRegua("ATEN",cMotiF,"ATEN01",,,"Selecionando Registros...")
		
	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\MOROT*")
      else      
          _aFiles := {{"MOROT"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("ATEN")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(ATEN->ATEN01)
   		EndIf
      next
		
	endif
	
	
	if mv_par06 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Clientes Alterados                   ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "CLI01","C", 01,0 })   // Tipo (C)oncorrencia, (A)lterado, (K)concorrente convertido p/kibon
		AADD(aCampos, { "CLI02","C", 08,0 })   // Codigo do cliente
		AADD(aCampos, { "CLI03","C", 40,0 })   // Nome do cliente
		AADD(aCampos, { "CLI04","C", 40,0 })   // Nome fantasia
		AADD(aCampos, { "CLI05","C", 40,0 })   // Endereco
		AADD(aCampos, { "CLI06","C", 15,0 })   // Nome do contato
		AADD(aCampos, { "CLI07","C", 20,0 })   // Bairro
		AADD(aCampos, { "CLI08","C", 20,0 })   // Cidade
		AADD(aCampos, { "CLI09","C", 02,0 })   // Estado
		AADD(aCampos, { "CLI10","C", 15,0 })   // Telefone
		AADD(aCampos, { "CLI11","C", 14,0 })   // Inscricao estadual
		AADD(aCampos, { "CLI12","C", 14,0 })   // Inscricao CNPJ
		AADD(aCampos, { "CLI13","C", 03,0 })   // Condicao de pagto
		AADD(aCampos, { "CLI14","N", 08,0 })   // Valor limite de credito
		AADD(aCampos, { "CLI15","C", 30,0 })   // Endereco de e-mail
		AADD(aCampos, { "CLI16","C", 08,0 })   // Cep
		AADD(aCampos, { "CLI17","C", 04,0 })   // Canal
		AADD(aCampos, { "CLI18","C", 15,0 })   // Telefone 2
		AADD(aCampos, { "CLI19","C", 15,0 })   // Telefone 3
		//
		AADD(aCampos, { "CLI20","C", 18,0 })   // inscricao municipal
		AADD(aCampos, { "CLI21","C", 30,0 })   // nome socio 1
		AADD(aCampos, { "CLI22","C", 14,0 })   // cpf socio 1
		AADD(aCampos, { "CLI23","C", 30,0 })   // nome socio 2
		AADD(aCampos, { "CLI24","C", 14,0 })   // cpf socio 2
		AADD(aCampos, { "CLI25","C", 30,0 })   // nome do banco
		AADD(aCampos, { "CLI26","C", 07,0 })   // numero da agencia
		AADD(aCampos, { "CLI27","C", 15,0 })   // numero da conta
		AADD(aCampos, { "CLI28","C", 03,0 })   // codigo da freq visita
		AADD(aCampos, { "CLI29","C", 03,0 })   // codigo do prazo entrega
		AADD(aCampos, { "CLI30","C", 01,0 })   // Entregue copia CNPJ (S/N)
		AADD(aCampos, { "CLI31","C", 01,0 })   // Entregue copia CPF (S/N)
		AADD(aCampos, { "CLI32","C", 01,0 })   // Entregue copia estatuto (S/N)
		AADD(aCampos, { "CLI33","C", 01,0 })   // Entregue copia contrato social (S/N)
		AADD(aCampos, { "CLI34","C", 01,0 })   // Entregue copia rg dos socios (S/N)
		AADD(aCampos, { "CLI35","C", 01,0 })   // Entregue copia declaracao firma indiv (S/N)
		AADD(aCampos, { "CLI36","C", 01,0 })   // Entregue copia comprovante resid (S/N)
		AADD(aCampos, { "CLI37","C", 01,0 })   // Entregue copia outros doctos (S/N)
	
		
		
		cCli := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCli,"CLI",.T.,.F.)
		IndRegua("CLI",cCli,"CLI01",,,"Selecionando Registros...")
		
	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\CLI0*")
      else      
          _aFiles := { {"CLI"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("CLI")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(CLI->CLI01)
   		EndIf
      next
		
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Clientes Novos Prospectados          ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "CLIN01","C", 01,0 })   // Tipo (N)Prospectado   (A)lterado
		AADD(aCampos, { "CLIN02","C", 08,0 })   // Codigo do cliente
		AADD(aCampos, { "CLIN03","C", 40,0 })   // Nome do cliente
		AADD(aCampos, { "CLIN04","C", 40,0 })   // Nome fantasia
		AADD(aCampos, { "CLIN05","C", 40,0 })   // Endereco
		AADD(aCampos, { "CLIN06","C", 15,0 })   // Nome do contato
		AADD(aCampos, { "CLIN07","C", 20,0 })   // Bairro
		AADD(aCampos, { "CLIN08","C", 20,0 })   // Cidade
		AADD(aCampos, { "CLIN09","C", 02,0 })   // Estado
		AADD(aCampos, { "CLIN10","C", 15,0 })   // Telefone
		AADD(aCampos, { "CLIN11","C", 14,0 })   // Inscricao estadual
		AADD(aCampos, { "CLIN12","C", 14,0 })   // Inscricao CNPJ
		AADD(aCampos, { "CLIN13","C", 03,0 })   // Condicao de pagto
		AADD(aCampos, { "CLIN14","N", 08,0 })   // Valor limite de credito
		AADD(aCampos, { "CLIN15","C", 60,0 })   // Endereco de e-mail
		AADD(aCampos, { "CLIN16","C", 08,0 })   // Cep
		AADD(aCampos, { "CLIN17","C", 04,0 })   // Canal
		AADD(aCampos, { "CLIN18","C", 15,0 })   // Telefone 2
		AADD(aCampos, { "CLIN19","C", 15,0 })   // Telefone 3
		AADD(aCampos, { "CLIN20","C", 18,0 })   // Inscricao municipal
		AADD(aCampos, { "CLIN21","C", 30,0 })   // Nome socio 1
		AADD(aCampos, { "CLIN22","C", 14,0 })   // Cpf socio 1
		AADD(aCampos, { "CLIN23","C", 30,0 })   // Nome socio 2
		AADD(aCampos, { "CLIN24","C", 14,0 })   // Cpf socio 2
		AADD(aCampos, { "CLIN25","C", 30,0 })   // Nome do banco
		AADD(aCampos, { "CLIN26","C", 07,0 })   // Nome da agencia
		AADD(aCampos, { "CLIN27","C", 15,0 })   // Numero da conta
		AADD(aCampos, { "CLIN28","C", 03,0 })   // Codigo da frequencia visita
		AADD(aCampos, { "CLIN29","C", 03,0 })   // Codigo do prazo de entrega
		AADD(aCampos, { "CLIN30","C", 01,0 })   // entregue copia cnpj (S/N)
		AADD(aCampos, { "CLIN31","C", 01,0 })   // entregue copia cpf  (S/N)
		AADD(aCampos, { "CLIN32","C", 01,0 })   // entregue copia estatuto/ata (S/N)
		AADD(aCampos, { "CLIN33","C", 01,0 })   // entregue copia contrato social (S/N)
		AADD(aCampos, { "CLIN34","C", 01,0 })   // entregue copia RG dos socios (S/N)
		AADD(aCampos, { "CLIN35","C", 01,0 })   // entregue copia decl firma indiv (S/N)
		AADD(aCampos, { "CLIN36","C", 01,0 })   // entregue copia compr resid (S/N)
		AADD(aCampos, { "CLIN37","C", 30,0 })   // outros documentos entregues

		
		cCli := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCli,"CLIN",.T.,.F.)

		IndRegua("CLIN",cCli,"CLIN02",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\CLIN*")
      else      
         _aFiles := {{"CLIN"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("CLIN")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(CLIN->CLIN01)
   		EndIf
      next
		
	endif
	
	
	if mv_par08 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Ordem de Servico Conservadoras       ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "CONS01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CONS02","C", 07,0 })   // Numero do ativo fixo
		AADD(aCampos, { "CONS03","C", 08,0 })   // Data da OS
		AADD(aCampos, { "CONS04","C", 01,0 })   // As Tampas grudam
		AADD(aCampos, { "CONS05","C", 01,0 })   // Vitrine
		AADD(aCampos, { "CONS06","C", 01,0 })   // Luminoso
		AADD(aCampos, { "CONS07","C", 01,0 })   // Backlight
		AADD(aCampos, { "CONS08","C", 01,0 })   // Rodizio
		AADD(aCampos, { "CONS09","C", 01,0 })   // Moldura tampas
		AADD(aCampos, { "CONS10","C", 01,0 })   // Moldura superior
		AADD(aCampos, { "CONS11","C", 01,0 })   // Moldura inferior
		AADD(aCampos, { "CONS12","C", 01,0 })   // Barulho
		AADD(aCampos, { "CONS13","C", 01,0 })   // Gela muito
		AADD(aCampos, { "CONS14","C", 01,0 })   // Gela pouco
		AADD(aCampos, { "CONS15","C", 01,0 })   // Interruptor
		AADD(aCampos, { "CONS16","C", 01,0 })   // Cabo de forca
		AADD(aCampos, { "CONS17","C", 01,0 })   // Degelo bloqueado
		AADD(aCampos, { "CONS18","C", 01,0 })   // Gelo Cabinete
		AADD(aCampos, { "CONS19","C", 01,0 })   // Flecha
		AADD(aCampos, { "CONS20","C", 01,0 })   // Vazamento
		AADD(aCampos, { "CONS21","C", 01,0 })   // Grade motor
		AADD(aCampos, { "CONS22","C", 01,0 })   // Fechadura tampa
		AADD(aCampos, { "CONS23","C", 01,0 })   // Adesivar
		AADD(aCampos, { "CONS24","C", 01,0 })   // Revisao preventiva
		AADD(aCampos, { "CONS25","C", 01,0 })   // Esticador tampa
		AADD(aCampos, { "CONS26","C", 01,0 })   // Gaxeta
		AADD(aCampos, { "CONS27","C", 01,0 })   // Acrilico
		AADD(aCampos, { "CONS28","C", 01,0 })   // Foto
		AADD(aCampos, { "CONS29","C", 01,0 })   // Lateral backlight
		AADD(aCampos, { "CONS30","C",120,0 })   // Observacao
		AADD(aCampos, { "CONS31","C", 01,0 })   // Situacao A=Aberto, R=Realizado
		AADD(aCampos, { "CONS32","C", 06,0 })   // Numero da OS gerada
		
		cOSc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cOSc,"CONS",.T.,.F.)
		IndRegua("CONS",cOSc,"CONS01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\CONS*")
      else      
          _aFiles := {{"CONS"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("CONS")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(CONS->CONS01)
   		EndIf
      next
		
	endif
	
	if mv_par09 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Concorrente alterado                 ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "CLIAL01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CLIAL02","C", 08,0 })   // Codigo do Concorrente
		AADD(aCampos, { "CLIAL03","C", 08,0 })   // Codigo do Cliente novo/Concorrencia
		
		cCOc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCOc,"CLIAL",.f.,.F.)
		IndRegua("CLIAL",cCOc,"CLIAL01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\COCLI*")
      else      
          _aFiles := {{"COCLI"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("CLIAL")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(CLIAL->CLIAL01)
   		EndIf
      next
		

	   // novo cfe layout	
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Concorrente x Cliente novos ou alter.≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "CCLIP01","C", 08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CCLIP02","C", 14,0 })   // CNPJ/CPF do cliente   
		AADD(aCampos, { "CCLIP03","C", 08,0 })   // Codigo do Concorrente               
		
		cCOc := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cCOc,"CCLIP",.f.,.F.)
		IndRegua("CCLIP",cCOc,"CCLIP01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\CCLIP*")
      else      
          _aFiles := {{"CCLIP"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("CCLIP")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(CCLIP->CCLIP01)
   		EndIf
      next		
		
	endif                    		
	
	
	if mv_par11 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Inventario Conservadora  - Cabecalho ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "INCON01","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "INCON02","C",  07,0 })   // Numero do ativo fixo
		AADD(aCampos, { "INCON03","C",  08,0 })   // Data do inventario
		AADD(aCampos, { "INCON04","C", 120,0 })   // Descricao do inventario
		AADD(aCampos, { "INCON05","C",  06,0 })   // Marca da conservadora
		AADD(aCampos, { "INCON06","C",  06,0 })   // Modelo da conservadora
		AADD(aCampos, { "INCON07","C",  01,0 })   // Inconsistencia Sim ou Nao
		AADD(aCampos, { "INCON08","C",  01,0 })   // Haste Sim ou Nao
		AADD(aCampos, { "INCON09","C", 100,0 })   // Descricao da inconsistencia
		
		
		cInco := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cInco,"INCON",.f.,.F.)
		IndRegua("INCON",cInco,"INCON01",,,"Selecionando Registros...")


	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\INCON*")
      else      
          _aFiles := {{"INCON"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("INCON")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(INCON->INCON01)
   		EndIf
      next
		
	endif
	
	
	if mv_par12 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Inventario Conservadora - Movimento  ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "MOCON01","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "MOCON02","C",  04,0 })   // Numero do movimentacao
		AADD(aCampos, { "MOCON03","C",  01,0 })   // Substitui
		AADD(aCampos, { "MOCON04","C",  01,0 })   // Troca
		AADD(aCampos, { "MOCON05","C",  01,0 })   // Condenada
		AADD(aCampos, { "MOCON06","C",  10,0 })   // Mecanico
		AADD(aCampos, { "MOCON07","C",  01,0 })   // Outros
		AADD(aCampos, { "MOCON08","C",  01,0 })   // Envio ao cliente
		AADD(aCampos, { "MOCON09","C",  01,0 })   // Abertura ponto virgem
		AADD(aCampos, { "MOCON10","C",  01,0 })   // Conquista cliente excl
		AADD(aCampos, { "MOCON11","C",  01,0 })   // Conquista cliente c/div
		AADD(aCampos, { "MOCON12","C",  01,0 })   // Obtencao exclusiv.
		AADD(aCampos, { "MOCON13","C",  01,0 })   // Outros
		AADD(aCampos, { "MOCON14","C",  01,0 })   // Adicao conserv.
		AADD(aCampos, { "MOCON15","C",  01,0 })   // Retirada conserv.
		AADD(aCampos, { "MOCON16","C",  01,0 })   // Reducao na quant
		AADD(aCampos, { "MOCON17","C",  01,0 })   // Retirada
		AADD(aCampos, { "MOCON18","C",  01,0 })   // Cliente encerrado
		AADD(aCampos, { "MOCON19","C",  01,0 })   // Perda de cliente
		AADD(aCampos, { "MOCON20","C",  01,0 })   // Cliente parou trabalhar
		AADD(aCampos, { "MOCON21","C",  01,0 })   // Conserv condenada
		AADD(aCampos, { "MOCON22","C",  01,0 })   // Recolhido p/n ating lit
		AADD(aCampos, { "MOCON23","C",  01,0 })   // Recolhido p/inadimpl
		AADD(aCampos, { "MOCON24","C",  01,0 })   // Melhorar equip
		AADD(aCampos, { "MOCON25","C",  01,0 })   // Transferencia
		AADD(aCampos, { "MOCON26","C",  01,0 })   // Outros
		AADD(aCampos, { "MOCON27","C",  01,0 })   // Envia S/N
		AADD(aCampos, { "MOCON28","C",  01,0 })   // Retira
		AADD(aCampos, { "MOCON29","C",  06,0 })   // Codigo da marca
		AADD(aCampos, { "MOCON30","C",  06,0 })   // Codigo do modelo
		AADD(aCampos, { "MOCON31","C",  01,0 })   // Nova ou Usada
		AADD(aCampos, { "MOCON32","C",  01,0 })   // Localizacao
		AADD(aCampos, { "MOCON33","C",  01,0 })   // Visivel
		AADD(aCampos, { "MOCON34","C",  01,0 })   // Colocar tranca/haste/ambas
		AADD(aCampos, { "MOCON36","C",  01,0 })   // Ativo fixo (substitui / retira)
		AADD(aCampos, { "MOCON37","C",  01,0 })   // Cliente Ciente retirada
		AADD(aCampos, { "MOCON38","C",  01,0 })   // Inativar cliente roteiro
		AADD(aCampos, { "MOCON39","C",  08,0 })   // Data prevista
		AADD(aCampos, { "MOCON40","C", 254,0 })   // Observacoes
		AADD(aCampos, { "MOCON41","C",  07,0 })   // Numero do Ativo fixo
		AADD(aCampos, { "MOCON42","C",  06,0 })   // Codigo que vai ter no siga
		
		cMoco := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cMoco,"MOCON",.f.,.F.)
		IndRegua("MOCON",cMoco,"MOCON01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\MOCON*")
      else      
          _aFiles := {{"MOCON"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("MOCON")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(MOCON->MOCON01)
   		EndIf
      Next
		
	Endif
	
	
	If mv_par13 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Roteiro dos vendedores               ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "ROTEI01","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "ROTEI02","C",  01,0 })   // dia da semana (1=Dom, 2=Seg, 3=Ter, 4=Qua,...)
		AADD(aCampos, { "ROTEI03","C",  03,0 })   // Sequencia de visita no dia
		AADD(aCampos, { "ROTEI04","C",  01,0 })   // Codigo do roteiro
		
		cRote := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cRote,"ROTEI",.f.,.F.)
		//IndRegua("ROTEI",cRote,"ROTEI01",,,"Selecionando Registros...")
		

	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\ROTE*")
      else      
          _aFiles := {{"ROTE"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("ROTEI")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(ROTEI->ROTEI01)
   		EndIf
      next
		
	endif
	
	
	if mv_par14 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - Clientes visitados e atendidos       ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "CVIAT01","C",  08,0 })   // Data do atendimento
		AADD(aCampos, { "CVIAT02","N",  03,0 })   // Total de clientes visitados
		AADD(aCampos, { "CVIAT03","N",  03,0 })   // Total de clientes atendidos
		
		cRote := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cRote,"CVIAT",.f.,.F.)


	   if empty(mv_par02)
          _aFiles := Directory(_cDir+"\CVIAT*")
      else      
          _aFiles := {{"CVIAT"+Alltrim(_cVendedor)+"."+mv_par02}}
	   endif

      For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   	DbSelectArea("CVIAT")
	   		Append From &_cArquivo SDF
	   		Delete all for empty(CVIAT->CVIAT01)
   		EndIf
      next
		
	endif
	
	if mv_par03 == 1
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - HistÛrico                            ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "P01","C",06,0 })   // Num. Pedido - 20180403
		//AADD(aCampos, { "P01","C",09,0 })   // Num. Pedido - 20180403
		AADD(aCampos, { "P02","C",06,0 })   // Cod. Cliente
		AADD(aCampos, { "P03","C",02,0 })   // Loja Cliente
		AADD(aCampos, { "P04","C",40,0 })   // Nome Cliente
		AADD(aCampos, { "P05","C",01,0 })   // Bonificacao (S/N)
		AADD(aCampos, { "P06","D",08,0 })   // Dia Visita
		AADD(aCampos, { "P07","C",05,0 })   // Hora Visita
		AADD(aCampos, { "P08","C",60,0 })   // Mensagem 1
		AADD(aCampos, { "P09","C",60,0 })   // Mensagem 2
		
		cArq := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cArq,"TMP",.F.,.F.)
		
	endif
	
	// 20140509
	//PESQUISAS IMPORTACAO - INICIO
	If mv_par15 == 1		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Cria Arquivo Trabalho - ZZJ - RESPOSTAS DA PESQUISA          ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aCampos := {}
		AADD(aCampos, { "DTPESQ","D",  08,0 })   // Data da Pequisa
		AADD(aCampos, { "CODCLI","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "CDPESQ","C",  03,0 })   // Codigo da Pesquisa
		AADD(aCampos, { "CDPERG","C",  03,0 })   // Codigo da Pergunta
		AADD(aCampos, { "CDRESP","C",  03,0 })   // Codigo da Resposta
		AADD(aCampos, { "OBSRES","C", 200,0 })   // Obs
		
		cPesq := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cPesq,"PQRES",.T.,.F.)
		IndRegua("PQRES",cPesq,"CDPESQ",,,"Selecionando Registros...")
		
	   	if empty(mv_par02)
     		_aFiles := Directory(_cDir+"\PQRES*")
      	else      
       		_aFiles :=  {{"PQRES"+Alltrim(_cVendedor)+"."+mv_par02}}
	   	endif

		For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   		DbSelectArea("PQRES")
	   		   	Append From &_cArquivo SDF
   				Delete all for empty(PQRES->CDPESQ)
   			EndIf
  		next					  		  		
	Endif	
	// PESQUISAS IMPORTA«¬O - FIM
	
	// 20180320
	// GEOLOCALIZA«√O IMPORTACAO - INICIO
	If mv_par17 == 1		
		aCampos := {}
		AADD(aCampos, { "CODCLI","C",  08,0 })   // Codigo do Cliente
		AADD(aCampos, { "GEOLAT","C",  10,6 })   // Latitutde
		AADD(aCampos, { "GEOLON","C",  10,6 })   // Longitude
		
		cGeo := CriaTrab(aCampos,.T.)
		DbUseArea(.T.,,cGeo,"GEO",.T.,.F.)
		IndRegua("GEO",cGeo,"CODCLI",,,"Selecionando Registros...")
		
	   	if empty(mv_par02)
     		_aFiles := Directory(_cDir+"\GEO*")
      	else      
       		_aFiles :=  {{"GEO"+Alltrim(_cVendedor)+"."+mv_par02}}
	   	endif

		For n := 1 To Len(_aFiles)
     	   _cArquivo   := _cDir+"\"+_aFiles[n,1] 
	     	If File(alltrim(_cArquivo))
		   		DbSelectArea("GEO")
	   		   	Append From &_cArquivo SDF
   				Delete all for empty(GEO->CODCLI)
   			EndIf
  		next					  		  		
	Endif	
	
	//U_ShowTrb("PED")
	//U_ShowTrb("ITEM")	
		
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Processa a importacao dos dados gerados pelo palm (vendedor) ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	Processa( {||ImportVen(_cVendedor)} , "Processando importacao dos dados vendedores..." )
	//20190625
	//Processa( {||ImportVen(_cVendedor, lBat)} , "Processando importacao dos dados vendedores..." )
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime relacao das OS conservadoras importadas	              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	//restauro as perguntas
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	if mv_par08==1
		dbselectarea("CONS")
		dbgotop()
		if !eof()
			Rel_OS()	
		endif
	endif
	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime relacao das Indenizacoes importadas    	              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	//restauro as perguntas          
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	If mv_par07==1
		dbselectarea("INDP")
		dbgotop()
		If !(eof())     
			//Rel_IND()
		Else
		   //MsgInfo("Nao foram importadas indenizacoes.")
		EndIf
	endif
	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime movimento das conservadoras importadas 	              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	//restauro as perguntas
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	if mv_par12==1
		dbselectarea("MOCON")
		dbgotop()
		if !eof()
			Rel_MVCON()
		endif
	endif
	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime a relacao dos prospects importados     	              ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	/*
	//restauro as perguntas
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	if mv_par06==1
		dbselectarea("CLIN")
		dbgotop()
		if !eof()
			Rel_PROSP()
		endif
	endif
	*/
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime clientes exclusivos da concorrencia novos, alteados, convertidos em prospectados   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	//restauro as perguntas
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	if mv_par06==1
		dbselectarea("CLI")
		dbgotop()
		if !eof()
			Rel_CONCO()
		endif
	endif
	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime a relacao dos motivos de atendimento fora do roteiro  ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	//if mv_par05 == 1
	//	dbselectarea("ATEN")
	//	dbgotop()
	//	if !eof()
	//		Rel_FROTE()
	//	endif
	//endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime a relacao das inconsistencias das conservadoras       ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	//restauro as perguntas
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	if mv_par11 == 1 .and. _inco
		dbselectarea("INCON")
		dbgotop()
		if !eof()
			Rel_Incon()
		endif
	endif
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Imprime relacao dos pedidos importados                        ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	//restauro as perguntas
	cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
	Pergunte(cPerg,.F.)
	If _xCONF == 1
		DbSelectArea("TMP")
		If !eof()
			Rel_Ped()
		EndIf
	endif
	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	// Deleta as tabelas temporarias                                 ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	Processa( {||DelTabVen()}  , "Deletando tabelas temporarias ...")
	
//20170622
Next




Endif



/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥DV_MPALM  ∫Autor  ≥Microsiga           ∫ Data ≥  07/06/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ImportVen(_cVendedor)
//Static Function ImportVen(_cVendedor, lBat) //20181009

_dDataped := Ctod("")

if mv_par07 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importando indenizacoes        ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	dbSelectArea("INDP")
	dbgotop()
	do while !eof()
		_cPedido  := INDP->INDP02
		_cCliente := Subst(INDP->INDP01,03,06)
		_dDataped := Ctod(Right(INDP->INDP03,02)+"/"+Subst(INDP->INDP03,05,02)+"/"+Left(INDP->INDP03,04))
		
		if _cCliente == "000000"
			if !eof()
				dbskip()
				loop
			endif
		endif
		
		_tInden:=0		// total da indenizacao
		dbSelectArea("INDI")
		dbseek(_cPedido,.F.)
		do while !eof() .AND. _cPedido == INDI->INDI01
			_tInden:=_tInden + Val(INDI->INDI03)/100 * Val(INDI->INDI04)/100
			dbskip()
		enddo
		
		dbselectarea("SZB")
		dbgobottom()
		_cPrxcodi := GETSXENUM("SZB", "ZB_CODIGO")   //strzero(val(SZB->ZB_CODIGO)+1,6)
		
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cLojClie := SA1->A1_LOJA
			_cNomClie := SA1->A1_NOME
		endif
		
		dbselectarea("SZB")
		reclock("SZB",.t.)
		SZB->ZB_CODIGO  := _cPrxcodi
		SZB->ZB_CLIENTE := _cCliente
		SZB->ZB_LOJA    := _cLojClie
		SZB->ZB_NOMCLI  := _cNomClie
		SZB->ZB_DATA    := _dDataped
		SZB->ZB_LOTE    := INDP->INDP04
		SZB->ZB_OBSERV  := INDP->INDP05
		SZB->ZB_LISTA   := INDP->INDP08
		SZB->ZB_COMNF   := INDP->INDP09
		SZB->ZB_NOTA    := INDP->INDP10
		//SZB->ZB_MOTIND  := INDP->INDP11 //~20140522 - n„o vai mais gravar no cabeÁalho, ser· por itens
		//SZB->ZB_STATUS  := "1"    //  1-Nao lib.  2-Liberada
		//SZB->ZB_SITUA   := "1"    //  1-AGUARDANDO IMPRESSAO
		SZB->ZB_SITUA   := "01"   
		
		/*IF SZB->ZB_COMNF == "N"
			// Somente se Nota fiscal=Nao
			//SZB->ZB_STATUS  := IIf(_tInden <= mv_par10 .and. SZB->ZB_MOTIND $ "006/007/008", "2", "1")   //  1-Nao lib.  2-Liberada
			SZB->ZB_SITUA  := IIf(_tInden <= mv_par10 .and. SZB->ZB_MOTIND $ "006/007/008", "6", "1")   
			//IF SZB->ZB_STATUS == "2"
			IF SZB->ZB_SITUA == "6"
				SZB->ZB_VLRLIBE := _tInden
				SZB->ZB_SALDO   := _tInden
				SZB->ZB_TIPO    := "01"
			ENDIF
		ENDIF*/
		
		SZB->ZB_TOTAL  := _tInden
		
		//20140522 - n„o fica mais vinculado ao motivo
		//if szb -> zb_motind == "001" //.or. szb -> zb_motind == "006"
			SZB->ZB_AFIXO   := INDP->INDP11 //"N.ATIVO"
		//endif
		//20180320 - GeolocalizaÁ„o
		//SZB->ZB_GEODATA	:= Ctod(Substr(INDP->INDP13,5,2)+"/"+Substr(INDP->INDP13,7,2)+"/"+Substr(INDP->INDP13,1,4))
		SZB->ZB_GEODATA	:= Ctod(Substr(INDP->INDP13,7,2)+"/"+Substr(INDP->INDP13,5,2)+"/"+Substr(INDP->INDP13,1,4))
		SZB->ZB_GEOHORA	:= Substr(INDP->INDP13,9,6)
		SZB->ZB_GEOLATI	:= VAL(StrTran(INDP->INDP14,",","."))
		SZB->ZB_GEOLONG	:= VAL(StrTran(INDP->INDP15,",","."))
		SZB->ZB_GEOGPS	:= INDP->INDP16
		
		msunlock("SZB")
		
		CONFIRMSX8()
		
		U_AltSituaInd(SZB->ZB_CODIGO, SZB->ZB_SITUA )
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥ Importando itens das indenizacoes  ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		
		_tInden:=0
		dbSelectArea("INDI")
		dbseek(_cPedido,.F.)
		do while !eof() .AND. _cPedido == INDI->INDI01
			_cProduto := PalmToProd(INDI->INDI02)//INDI->INDI02
			
			dbselectarea("SB1")
			dbsetorder(1)
			dbseek(xFilial("SB1")+_cProduto)
			_cDescri:=SB1->B1_DESC
			
			//dbselectarea("DA1")
			//dbsetorder(1)
			//dbseek(xFilial("DA1")+INDP->INDP08+_cProduto)
			//_nPrUnit := DA1->DA1_PRCVEN
			
			dbselectarea("SZC")
			reclock("SZC",.t.)
			SZC->ZC_FILIAL  := xFilial("SZC")
			SZC->ZC_CODIGO  := _cPrxcodi
			SZC->ZC_CLIENTE := _cCliente
			SZC->ZC_LOJA    := _cLojClie
			//SZC->ZC_PRODUTO := INDI->INDI02
			SZC->ZC_PRODUTO := PalmToProd(INDI->INDI02)
			SZC->ZC_DESCRI  := _cDescri
			SZC->ZC_QUANT   := Val(INDI->INDI03)/100
			SZC->ZC_VLRUNI  := Val(INDI->INDI04)/100
			SZC->ZC_TOTAL   := Round(ZC_QUANT * ZC_VLRUNI, 2)
			SZC->ZC_MOTIND  := INDI->INDI06
			//20171221
			SZC->ZC_SBMOTIN  := INDI->INDI07
			msunlock()
			
			_tInden:=_tInden+SZC->ZC_TOTAL
			
			dbselectarea("INDI")
			dbskip()
			                     
		enddo
		
		dbselectarea("INDP")
		reclock("INDP",.F.)
		INDP->INDP12 := _cPrxcodi
		msunlock("INDP")
		
		dbskip()
		
	enddo
	
endif


if mv_par03 == 1
	
	_lErro := .f.
	aPedRej  := {}
	_xEvan   := 0
	_cNumSC5 := ""
	_aCli	 := {} //20181009  Array com os clientes inadimplentes que ser„o enviados via WorkFlow, quando a importaÁ„o for automatica
	_aBlqEst := {}
	
	DbSelectArea("PED")
	DbSetOrder(1) 
	ProcRegua(LastRec())
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importacao do cabecalho pedidos  ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	DbGoTop()
	Do While !EOF()
		DbSelectArea("ITEM")
		DbSetOrder(1) 
		DbGoTop()
		_cPedido := PED->PED02
		DbSeek(LEFT(PED->PED02,6),.F.)
		If Found()
			_cItens   := '00'
			_cEmissao := dDataBase
			_nQtdLT   := _nQtdDig  := _nQtdSeg  := 0.00
			_DiaVisit := Ctod(Right(PED->PED03,02)+"/"+Subst(PED->PED03,05,02)+"/"+Left(PED->PED03,04))
			_HorVisit := Left(PED->PED07,02)+":"+Right(PED->PED07,02)
			_cCliente := Subst(PED->PED01,03,06)
			_cDataVisi:= Ctod(Right(PED->PED03,02)+"/"+Subst(PED->PED03,05,02)+"/"+Left(PED->PED03,04))
			_cHorVisi := Left(PED->PED07,02)+":"+Right(PED->PED07,02)
			
			//20180320
			//_dGeoData := Ctod(Substr(PED->PED14,5,2)+"/"+Substr(PED->PED14,7,2)+"/"+Substr(PED->PED14,1,4))
			_dGeoData := Ctod(Substr(PED->PED14,7,2)+"/"+Substr(PED->PED14,5,2)+"/"+Substr(PED->PED14,1,4))
			_hGeoHora := Substr(PED->PED14,9,6)
			_nGeoLati := VAL(StrTran(PED->PED15,",","."))
			_nGeoLong := VAL(StrTran(PED->PED16,",","."))
			_cGeoGPS  := PED->PED17
			//
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica dados do cliente           ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+_cCliente)  
			_cLojaCli := SA1->A1_LOJA
			_cNomeCli := SA1->A1_NOME
			_cTipoCli := SA1->A1_TIPO
			_cVend    := SA1->A1_VEND
			_cTabela  := SA1->A1_TABELA
			_cBanco   := SA1->A1_BCO1
			_cCondPgt := SA1->A1_COND
			_cFazCob  := SA1->A1_FAZCOB
			_nDescon  := SA1->A1_DESC
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica dados da comissao vendedor ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			_cComiss  := 0
			DbSelectArea("SA3")
			DbSetOrder(1)
			if DbSeek(xFilial("SA3")+_cVend)
				_cComiss  := SA3->A3_COMIS
			endif
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica acrescimo financeiro       ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			_Acresc  := 0.00
			DbSelectArea("SE4")
			DbSetOrder(1)
			If DbSeek(xFilial("SE4")+_cCondPgt)
				_Acresc  := SE4->E4_ACRSFIN
			Endif
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica as indenizacoes do cliente ≥
			//≥ Acumula os valores                  ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			_cQuery := "SELECT SUM(ZB_SALDO) INDENIZA "
			_cQuery += " FROM " + RetSqlName('SZB')
			_cQuery += " WHERE D_E_L_E_T_ = '' "
			_cQuery += " AND ZB_CLIENTE = '" + _cCliente + "' "
			_cQuery += " AND ZB_SALDO > 0 "
			//_cQuery += " AND ZB_STATUS = '2' "        // liberado
			//_cQuery += " AND ZB_SITUA IN ('6','7') "        // liberado 
			_cQuery += " AND ZB_SITUA IN ('11') "        // liberado -- nova 
			_cQuery += " AND ZB_TIPO = '01' "         // indenizacao na nota fiscal
			_cQuery += " AND ZB_RESERV = ' ' "        // reservado = ' '
			_cQuery := ChangeQuery(_cQuery)
			DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TMPIND',.f.,.f.)
			_nIndeniz := 0
			If !eof()
				_nIndeniz := TMPIND->INDENIZA
			EndIf
			
			TMPIND->(DbCloseArea())
			
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica os numeros das indenizacoes≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			_cQuery := "SELECT ZB_CODIGO CODIGO"
			_cQuery += " FROM " + RetSqlName('SZB')
			_cQuery += " WHERE D_E_L_E_T_ = '' "
			_cQuery += " AND ZB_CLIENTE = '" + _cCliente + "' "
			_cQuery += " AND ZB_SALDO > 0 "
			//_cQuery += " AND ZB_STATUS = '2' "        // liberado
			//_cQuery += " AND ZB_SITUA IN ('6','7') "        // liberado
			_cQuery += " AND ZB_SITUA IN ('11') "        // liberad --nova situa
			_cQuery += " AND ZB_TIPO = '01' "         // indenizacao na nota fiscal
			_cQuery := ChangeQuery(_cQuery)
			DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TMPIND',.f.,.f.)
			_cRet := ""
			If !eof()
				do while ! eof()
					_cRet := _cRet + TMPIND->CODIGO + "/"
					// pre-reserva a indenizacao p/nao selecionar a mesma
					dbselectarea("SZE")
					dbsetorder(1)
					if dbseek(xFilial("SZE") + tmpind -> codigo)
						reclock("SZE", .f. )
						SZE -> ZE_RESERV := "S"
						msunlock()
					endif
					dbselectarea("TMPIND")
					dbskip()
				enddo
			EndIf
			

			TMPIND->(DbCloseArea())
			
			
			//20140512 - contrato de bonifica„o selecionado pelo vendedor
			_cContr := PED->PED13
			
			If !Empty(_cContr)   //continuo buscando o contrato para verificar se est· valido
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Verifica saldo em aberto contrato bonificacao   ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				_cQuery := ""
				_cQuery := "SELECT SZR.ZR_CODIGO, "
				_cQuery += "       SUM(SZR.ZR_SALDO) AS SALDO "
				_cQuery += "  FROM "+RetSqlName("SZR")+" SZR "
				_cQuery += " WHERE SZR.D_E_L_E_T_ = '' "
				_cQuery += "   AND SZR.ZR_CLIENTE = '"+_cCliente+"' "
				_cQuery += "   AND SZR.ZR_CODIGO = '"+_cContr+"' "
				
				//_cQuery += "   AND SZR.ZR_SALDO   > 0 "
				//_cQuery += "   AND SZR.ZR_SITUA   IN ('1','3') "
				
				//20140403 - Verifica data da bonificacao
				//_cQuery += "   AND SZR.ZR_DTINI <= '"+DTOS(_cEmissao)+"' "
				//_cQuery += "   AND SZR.ZR_DTFIN >= '"+DTOS(_cEmissao)+"' "
				_cQuery += " GROUP BY SZR.ZR_CODIGO "
			   _cQuery += " ORDER BY SZR.ZR_CODIGO "
				_cQuery := ChangeQuery(_cQuery)
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,_cQuery),'CTRB',.F.,.F.)
				_saldob := 0
				///_cContr := ""                      
				
				if !CTRB->(eof())
				   //	_cContr := ctrb -> zr_codigo
					_saldob := ctrb -> saldo
				endif   
				
				/*20181009 - Conforme alinhado com o Diogo essas mensagens n„o precisam mais ser exibidas
				if _saldob > 0
					MsgInfo(" Contrato de bonificacao com saldo em aberto ! " +chr(13)+chr(13)+;
					" Contrato: " + _cContr + chr(13)+chr(13)+;					
					" Cliente: " + _cCliente+" - "+_cNomeCli+chr(13)+chr(13)+;
					" Saldo R$ " + Str(_saldob,12,2),"Aviso" )
				Else
					//Contrato escolhido n„o possui saldo
					MsgAlert(" Contrato de bonificacao est· com saldo zerado  ! " +chr(13)+chr(13)+;
					" Contrato: " + _cContr + chr(13)+chr(13)+;					
					" Cliente: " + _cCliente+" - "+_cNomeCli+chr(13)+chr(13)+;
					" Saldo R$ " + Str(_saldob,12,2),"Aviso" )					
				endif*/
				
				dbselectarea("CTRB")
			   CTRB->(DbCloseArea())
			Endif
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica se ja existe pedido para o    ≥
			//≥ cliente nesta data e solicita acao     ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			//DbSelectArea("SC5")
			//DbOrderNickName("_PEDCLIDAT")
			//DbSeek(xFilial("SC5")+_cCliente+_cLojaCli+Dtos(_cEmissao))
			//If Found()
			  // _cFlag := 1
			//Else
           //                _cFlag := 0
			//Endif
			
			//If _cFlag == 1
           //                If !MsgBox("JA EXISTE PEDIDO PARA O CLIENTE: "+_cCliente+" - "+_cNomeCli+chr(10)+chr(13)+;
             //                 "GERADO NESTA DATA. DESEJA GERAR NOVAMENTE ?","YESNO")

               //               DbSelectArea("PED")
                 //             DbSkip()
                   //           Loop

                     //      Endif
		 	// Endif
			
			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥ Verifica titulos vencidos e nao pagos  ≥
			//≥ para depois imprimir relatorio         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			_xFlag := 0
			_xCont := 0
			_xVal  := 0
			/*
			DbSelectArea("SE1")
			DbSetOrder(2)
			DbSeek(xFilial("SE1")+_cCliente+_cLojaCli)
			do While SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA == xFilial("SE1")+_cCliente+_cLojaCli .And. !Eof()
				if alltrim(SE1->E1_TIPO)=="NCC"
					dbselectarea("SE1")
					dbskip()
					loop
				endif
				
				If SE1->E1_SALDO > 0 .AND. (Alltrim(SE1->E1_TIPO)=="NF" .OR. Alltrim(SE1->E1_TIPO)=="CH")
					If SE1->E1_VENCTO < _cEmissao
						_xVal  := _xVal + SE1->E1_VALOR
						_xCont := _xCont + 1
						_xFlag := 1                                                              
					Endif
				Endif
				dbselectarea("SE1")
				DbSkip()
			enddo
			*/
			cAliasTmp := GetNextAlias()
			_xVal  := 0
			_xCont := 0
			_xFlag := 0   
			_sQuery := " SELECT COUNT(SE1.E1_NUM) AS TITULOS, SUM(SE1.E1_SALDO) AS VALOR "
			_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
			_sQuery += "        "+RetSqlName("SE1")+" SE1 "
			_sQuery += "  WHERE SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
			_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
			_sQuery += "    AND SE1.E1_CLIENTE = SA1.A1_COD "
			_sQuery += "    AND SE1.E1_LOJA    = SA1.A1_LOJA "
			_sQuery += "    AND SE1.E1_CLIENTE = '"+_cCliente+"' "
			_sQuery += "    AND SE1.E1_LOJA    = '"+_cLojaCli+"' "
			_sQuery += "    AND SE1.E1_SALDO   > 0 "
			//_sQuery += "    AND SE1.E1_VENCTO  < '"+DTOS(DDATABASE)+"'  20191017 - Diogo solicitou troca de campo do vencto
			_sQuery += "    AND SE1.E1_VENCREA  < '"+DTOS(DDATABASE)+"'
			_sQuery += "    AND SE1.E1_TIPO    IN ('NF ','CH ','DP ') " 
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
			

			If !(cAliasTmp)->(Eof())			
				_xVal  := (cAliasTmp)->VALOR
				_xCont := (cAliasTmp)->TITULOS
				_xFlag := 1    
			Endif	
			(cAliasTmp)->(DbCloseArea())
			
			If _xCont > 0 
			/*20190625
			If _xCont > 0 .AND. lBat //20181009 - Se a importaÁ„o for autom·tica n„o ser· exibido a mensagem na tela
				AADD(_aCli,{_cCliente, ""}) //20181009 - Adiciona os cÛdigos do cliente inadimplentes no array a serem enviados no Workflow
			ElseIf _xCont > 0 .AND. !lBat //20181009
				20131107 - para nao parar a importacao e nao cancelar sem importar todos
				If !MsgBox("PEDIDO: " + _cPedido + "  CLIENTE: "+_cCliente+" - "+_cNomeCli+chr(10)+chr(13)+;
				    StrZero(_xCont,3)+" TITULO(S)  VENCIDO(S)  E  NAO  PAGO(S)"+chr(13)+"VALOR TOTAL R$ "+Str(_xVal,12,2),;
				    "Libera Pedido ?","YESNO")
					AADD(aPedRej,{_cCliente,_cNomeCli,_xCont,_xVal })
					_xEvan := 1
				Endif
				
				    */                                               
				Msgalert("PEDIDO: " + _cPedido + "  CLIENTE: "+_cCliente+" - "+_cNomeCli+chr(10)+chr(13)+;
				    StrZero(_xCont,3)+" TITULO(S)  VENCIDO(S)  E  NAO  PAGO(S)"+chr(13)+"VALOR TOTAL R$ "+Str(_xVal,12,2),;
				    " .")
				  //	AADD(aPedRej,{_cCliente,_cNomeCli,_xCont,_xVal })
		  	Endif
			
			If _xEvan == 0
				_aAutoSC5 := {}
				_aAutoSC6 := {}
				
				_cQuery := "SELECT MAX(C5_NUM) PEDIDO "
				_cQuery += " FROM " + RetSqlName('SC5')
				_cQuery += " WHERE D_E_L_E_T_ = '' "
				_cQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "         // indenizacao na nota fiscal
				_cQuery := ChangeQuery(_cQuery)
				DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CONTSC5',.f.,.f.)
				_cNumSC5 := ""
				If !eof()
					_cNumSC5 := Soma1(CONTSC5->PEDIDO,6) 
					//_cNumSC5 := Soma1(CONTSC5->PEDIDO,9) //20180403
				EndIf
				CONTSC5->(DbCloseArea())
         	
				DbSelectArea("PED")
				RecLock("PED", .F.)
				PED->PED19 := _cNumSC5
				PED->PED20 := xfilial("SC5")
				MsUnlock("PED")
				        					
				aAdd(_aAutoSC5, {'C5_NUM' 		   , _cNumSC5        , 	NIL})
				aAdd(_aAutoSC5, {'C5_TIPO' 		, "N"				   , 	NIL})
				aAdd(_aAutoSC5, {'C5_CLIENTE' 	, _cCliente			, 	NIL})
				aAdd(_aAutoSC5, {'C5_LOJACLI' 	, _cLojaCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_LOJAENT' 	, _cLojaCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_NOMCLI'  	, _cNomeCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_TIPOCLI' 	, _cTipoCli			, 	NIL})
				aAdd(_aAutoSC5, {'C5_CONDPAG' 	, _cCondPgt			, 	NIL})
				aAdd(_aAutoSC5, {'C5_TABELA' 	, _cTabela			, 	NIL})
				aAdd(_aAutoSC5, {'C5_VEND1'    	, _cVend		   	, 	NIL})
				aAdd(_aAutoSC5, {'C5_COMIS1' 	   , _cComiss			, 	NIL})
				
				/*20190711
				//20140512 - agora o contrado vem na posiÁ„o "PED13" do arquivo de trabalho
				If !Empty(_cContr)
					aAdd(_aAutoSC5, {'C5_CTRBONI'	   , _cContr        ,  NIL})
				EndIf*/
				aAdd(_aAutoSC5, {'C5_DESC1' 	   , _nDescon			, 	NIL})			
				aAdd(_aAutoSC5, {'C5_BANCO'    	, _cBanco			, 	NIL})
				aAdd(_aAutoSC5, {'C5_EMISSAO'  	, _cEmissao			, 	NIL})
				//aAdd(_aAutoSC5, {'C5_TPFRETE' 	, "C"				   , 	NIL})
				aAdd(_aAutoSC5, {'C5_TPFRETE' 	, "R"				   , 	NIL}) //20160728 - sem frete  "S"
				aAdd(_aAutoSC5, {'C5_TRANSP'  	, "000001"        , 	NIL})
				If _cFazCob == "S" .And. Empty(_cContr)
					aAdd(_aAutoSC5, {'C5_DESPESA' , GetMv("MV_TAXABOL"), 	NIL})
				Else
					aAdd(_aAutoSC5, {'C5_DESPESA' , 0.00 , NIL} )
				Endif
				aAdd(_aAutoSC5, {'C5_MOEDA' 	, 1					, 	NIL})
				aAdd(_aAutoSC5, {'C5_PESOL'  	, 0					,	NIL})
				aAdd(_aAutoSC5, {'C5_PBRUTO' 	, 0					,	NIL})
				aAdd(_aAutoSC5, {'C5_ACRSFIN'	, _Acresc			, 	NIL})
				aAdd(_aAutoSC5, {'C5_MENNOTA' , ALLTRIM(PED->PED05)	   , 	NIL})
				//20140122 - grava o valor do campo de obs do pedido
				aAdd(_aAutoSC5, {'C5_OBSPED' , ALLTRIM(PED->PED11)	   , 	NIL})
				aAdd(_aAutoSC5, {'C5_TIPLIB' 	, "1"				   , 	NIL})
				aAdd(_aAutoSC5, {'C5_TPCARGA'	, "1"		   		, 	NIL})
				aAdd(_aAutoSC5, {'C5_DESCONT'	, _nIndeniz      	, 	NIL})
				aAdd(_aAutoSC5, {'C5_NUMINDE'	, _cRet          	, 	NIL})
				
				//20220111
				//aAdd(_aAutoSC5, {'C5_DESC4' 	 ,0.00			, 	NIL})		
						
				//gravacao da data da visita
				aAdd(_aAutoSC5, {'C5_DDTVISI'	, _cDataVisi       , 	NIL}) 
				aAdd(_aAutoSC5, {'C5_DHORVIS'	, _cHorVisi        , 	NIL})
				
				//20140926 - usu·rio de importaÁ„o    
				If SC5->(FieldPos('C5_USRIMP')) > 0
					aAdd(_aAutoSC5, {'C5_USRIMP'	, __CUSERID        , 	NIL})
				Endif
				
				//20180320
				aAdd(_aAutoSC5, {'C5_GEODATA'	   , _dGeoData      ,  NIL})
				aAdd(_aAutoSC5, {'C5_GEOHORA'	   , _hGeoHora      ,  NIL})
				aAdd(_aAutoSC5, {'C5_GEOLATI'	   , _nGeoLati      ,  NIL})
				aAdd(_aAutoSC5, {'C5_GEOLONG'	   , _nGeoLong      ,  NIL})
				aAdd(_aAutoSC5, {'C5_GEOGPS'	   , _cGeoGPS       ,  NIL})
				
				/*20190625
				//20181017 - Se cliente for inadimplente, sinaliza para ser exibido com status diferente, aguardando an·lise do financeiro
				If lBat .AND. aScan(_aCli, {|x| AllTrim(x[1])== _cCliente}) > 0
					nPosaCli := aScan(_aCli, {|x| AllTrim(x[1])== _cCliente})
					_aCli[nPosaCli][2] := SC5->C5_NUM
					aAdd(_aAutoSC5, {'C5_BLOQFIN'   , "P"			,  NIL})
				EndIf
			
				DbSelectArea("SC9")
				SC9->(DbSeek(xFilial('SC9')+SC5->C5_NUM))
				While (!SC9->(Eof())) .AND. (SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_PEDIDO  == SC5->C5_NUM)
					If !Empty(SC9->C9_BLEST)
						aadd(_aBlqEst, SC5->C5_NUM)
					EndIf
					SC9->(DbSkip())
				End*/

				
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Importacao ITENS do pedidos de venda     ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				_dpromoc  := .f.
				_nItens   := 0
				_nTotIte  := 0
				_nTotVol  := 0
				_nPesBTot := 0
				_nPesLTot := 0 
				nTotVlBon := 0
				nTotQtBon := 0
				_aInfBon  := {}
				_lPedComp   := .T.//FBuscaCpo("SA1",1,xFilial("SA1")+_cCliente+_cLojaCli,"A1_GRPVEN") == "000120" // grupo Peruzzo
				
				DbSelectArea("ITEM")
				
				_sMsgBonif := ""
				_sErroBonif := ""
				_lTemVenda := .F. 
				_lTemBonif	:= .F.	//20190423
				aItemBonif	:= {}	//20190423
				nItemBonif	:= "00"	//20190423
				Do While !EOF() .And. ITEM->ITEM01 == PED->PED02
					
					_aQuant     := Val(ITEM->ITEM03)/100
					_aQtBonif   := Val(ITEM->ITEM04)/100
					
					//20170911 - Tem cÛdigo de aÁ„o, mas n„o est· como quantidade bonificada
					If !Empty(Alltrim(ITEM->ITEM13)) .and. (_aQuant > 0 .and. _aQtBonif = 0)
						_sErroBonif += PalmToProd(ITEM->ITEM02) +"- AÁ„o " + Alltrim(ITEM->ITEM13) + chr(13)
						_aQtBonif := _aQuant // considera como quantidade bonificada
						_aQuant := 0 						
					Endif
					
					// Existe quantidade vendida apenas
					if _aQuant > 0  .and. _aQtBonif == 0
						_cItens := Soma1(_cItens)
						_lTemVenda := .T. // tem item com venda 
						_ItemNorma(_cItens,@_nPesBTot,@_nPesLTot,_lPedComp)
						//20190625
						//_ItemNorma(_cItens,@_nPesBTot,@_nPesLTot,_lPedComp,lBat) //20181018
					endif
					
										
					// Existe quantidade bonificada apenas
					if _aQuant == 0 .and. _aQtBonif > 0
						/*MsgInfo(" Pedido com quantidade bonificada ! " +chr(13)+chr(13)+;
						" Cliente: " + _cCliente+" - "+_cNomeCli ,"Aviso" )*/						
						_cItens := Soma1(_cItens)
						_ItemBonif(_cItens, _cNumSC5, @_nPesBTot, @_nPesLTot, @_aInfBon,_lPedComp,_aQtBonif)
						_sMsgBonif += PalmToProd(ITEM->ITEM02)  + chr(13)
						
						//20190423 - Ser· gerado um segundo pedido para a bonificaÁ„o
						_lTemBonif := .T.
						
						/*nItemBonif := Soma1(nItemBonif)
						aadd(aItemBonif, nItemBonif)
						aadd(aItemBonif, PalmToProd(ITEM->ITEM02))
						aadd(aItemBonif, _lPedComp)
						aadd(aItemBonif, _aQtBonif)*/
						
					endif
					
					//20141212 - Validar se n„o tem quantidade nem quantidade bonficada
					
					// Existe quantidade vendida e quantidade bonificada
					if _aQuant > 0  .and. _aQtBonif > 0
						/*MsgInfo(" Pedido com quantidade bonificada ! " +chr(13)+chr(13)+;
						" Cliente: " + _cCliente+" - "+_cNomeCli ,"Aviso" )*/
						For _x:=1 to 2
							_cItens := Soma1(_cItens)
							_Item2Case(_x, _cItens, _cNumSC5, @_nPesBTot, @_nPesLTot, @_aInfBon,_lPedComp)
						Next _x
						_sMsgBonif +=  PalmToProd(ITEM->ITEM02)  + chr(13)
					endif
					
					DbSelectArea("ITEM")
    				RecLock("ITEM", .F.)
	    				ITEM->ITEM14 := _cNumSC5 //
		    			ITEM->ITEM15 := xfilial("SC5")
			   		MsUnlock("ITEM")
			 		DbSkip()
					
				EndDo
				
				//20170727
				If (_nIndeniz > 0 .and. !Empty(_cContr)) .and. !_lTemVenda // tem indenizaÁ„o e contrato, verifica se tem venda na nota
					//remove idenizaÁ„o
					_nPosInde :=  aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_NUMINDE"})
					_nPosDesc :=  aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_DESCONT"})
					
					_aAutoSC5[_nPosInde][2] := ""
					_aAutoSC5[_nPosDesc][2] := 0

					//MsgAlert("IndenizaÁ„o foi retirada do pedido pois n„o tem Cfop de venda para dar desconto","IndenizaÁ„o")
					
				Endif
						
				//AJUSTA AS INFORMACOES DE PROMOCAO DO PEDIDO
				If _dpromoc
					aAdd(_aAutoSC5, {"C5_PARTBKB",SZ3->Z3_PARTKB,NIL})
					aAdd(_aAutoSC5, {"C5_PARTBDT",SZ3->Z3_PARTDT,NIL})
				Endif
				
				//AJUSTA AS INFORMACOES DE PESO BRUTO E PESO LIQUIDO DO PEDIDO
				_nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO" })
				_nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"  })
				_nContr  := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_CTRBONI"})
				
				_aAutoSC5[_nPBruto, 2] := _nPesBTot
				_aAutoSC5[_nPLiqui, 2] := _nPesLTot
				
				lMsHelpAuto := .t.
				lMsErroAuto := .f.
				
				DbSelectArea('SC5')
				DbSetOrder(1)
				DbGoBottom()
				_cPedAnt := SC5->C5_NUM
				
				// 20190310 - separa bonificaÁ„o
				_aSC5Ori := aClone(_aAutoSC5)
				_aSC6Ori := aClone(_aAutoSC6)
				
				_aSC5Bon := aClone(_aAutoSC5)
				if Len(_aSC5Bon) > 0
					//_aSC5Bon[1][2] := soma1(_aSC5Bon[1][2])	//20220126 - Marchi - Melhoria para n„o coincidir n˙meros de pedidos com B2B	
					_aSC5Bon[8][2] := '002'
					//_aSC5Bon[9][2] := '354'		
					_aSC5Bon[11][2] := 0		
					_aSC5Bon[12][2] := 0		
					_aSC5Bon[17][2] := 0	
					_aSC5Bon[26][2] := 0		
					aAdd(_aSC5Bon, {'C5_DESC4' 	 ,0.00			, 	NIL})				

					//_nPosDesc4 :=  aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_DESC4"})					
					//_aAutoSC5[_nPosDesc4][2] := 0
				endif
				
				_tembonif := .F.	
				_sobonif := '1' // 2- SÛ BonificaÁ„o 3- Tem BonificaÁ„o e venda.
				For n := 1 To Len(_aAutoSC6)
					//nTes := aScan(_aAutoSC6, {|x| AllTrim(n[2])=="C6_TES"})
					
			       	//If _aAutoSC6[n][8][2] = '504'  
					
					If _aAutoSC6[n][7][1] = 'C6_TES'
						nTes := 7
					else
						nTes := 8
					EndIf

					If _aAutoSC6[n][nTes][2] = '504'  .OR. _aAutoSC6[n][nTes][2] = '636'
						_tembonif := .T.
						If _sobonif = '1'
							_sobonif  := '2'
						Endif  
					Else
						_sobonif  := '3'
					Endif
				next

				If _sobonif  = '2' // Se tiver sÛ bonificaÁ„o n„o precisa separar pedidos. Importa sÛ original
				 	_tembonif := .F.
				  	_aAutoSC5[8][2] := '002'
					//_aSC5Bon[9][2] := '354'		
					_aAutoSC5[11][2] := 0		
					_aAutoSC5[17][2] := 0	
					aAdd(_aAutoSC5, {'C5_DESC4' 	 ,0.00			, 	NIL})				

					//_nPosDesc4 :=  aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_DESC4"})					
					//_aAutoSC5[_nPosDesc4][2] := 0
					
					If !Empty(_cContr)
						aAdd(_aAutoSC5, {'C5_CTRBONI'	   , _cContr    ,   NIL})
						
						//U_montabon(_cContr)
						
					Endif
					
				Endif 
				
				If _tembonif 
				
					_aSC6Bon := aClone(_aAutoSC6)
				 	 nCont := 1
				     //'Ordena os Itens do Array
				     aSort(_aSC6Bon)
				     
				     _nPesBTotR := 0
				     _nPesLTotR := 0 
				   
				     While !Empty(_aSC6Bon[nCont])
				     				     			     
					    DbSelectArea("SB1")
						DbSetOrder(1)						
						DbSeek(xFilial("SB1")+_aSC6Bon[nCont][2][2])

						If _aSC6Bon[nCont][7][1] = 'C6_TES'
							nTes := 7
						else
							nTes := 8
						EndIf
				     
				    	If _aSC6Bon[nCont][nTes][2] <> '504' .AND. _aSC6Bon[nCont][nTes][2] <> '636' //_aSC6Bon[nCont][8][2] <> '504' 
							ADEL(_aSC6Bon,nCont) 
				    	    aSize(_aSC6Bon,iif(nCont=len(_aSC6Bon),len(_aSC6Bon),len(_aSC6Bon)-1))
						Else 
							_nPesBTotR += (SB1->B1_PESBRU * _aSC6Bon[nCont][5][2])
							_nPesLTotR += (SB1->B1_PESO * _aSC6Bon[nCont][5][2])
							
							If nCont = len(_aSC6Bon)
								Exit
							Endif
							
							nCont++	
						Endif	
						
						If nCont = len(_aSC6Bon)
							Exit
						Endif
					
				     EndDo
				     
					_nPBruto := aScan(_aSC5Bon,{|x| Alltrim(x[1]) == "C5_PBRUTO" })
					_nPLiqui := aScan(_aSC5Bon,{|x| Alltrim(x[1]) == "C5_PESOL"  })
					
					_aSC5Bon[_nPBruto, 2] := _nPesBTotR
					_aSC5Bon[_nPLiqui, 2] := _nPesLTotR
					
					 //'Redimensiona o tamanho do Array
					 
					If _aSC6Bon[nCont][7][1] = 'C6_TES'
						nTes := 7
					else
						nTes := 8
					EndIf

				     If len(_aSC6Bon) > 1 .AND. _aSC6Bon[nCont][nTes][2] <> '504' .AND. _aSC6Bon[nCont][nTes][2] <> '636' //_aSC6Bon[nCont][8][2] <> '504'
				     	aSize(_aSC6Bon,nCont-1)
					 Endif
					 	
					_nPesBTotR := 0
					_nPesLTotR := 0													
				     nCont := 1
				     //'Ordena os Itens do Array
				     aSort(_aAutoSC6)
				     _continuar := .T.
				     While _continuar //!Empty(_aAutoSC6[nCont])
				     
					   DbSelectArea("SB1")
						DbSetOrder(1)						
						DbSeek(xFilial("SB1")+_aAutoSC6[nCont][2][2])

						If _aAutoSC6[nCont][7][1] = 'C6_TES'
							nTes := 7
						else
							nTes := 8
						EndIf

						If _aAutoSC6[nCont][nTes][2] = '504' .OR. _aAutoSC6[nCont][nTes][2] = '636'
							ADEL(_aAutoSC6,nCont) 
							If len(_aAutoSC6) > 1
								aSize(_aAutoSC6,len(_aAutoSC6)-1)
							Else
								aSize(_aAutoSC6,iif(nCont=len(_aAutoSC6),len(_aAutoSC6),len(_aAutoSC6)-1))
							Endif	
						Else 	
							_nPesBTotR += (SB1->B1_PESBRU * _aAutoSC6[nCont][5][2])
							_nPesLTotR += (SB1->B1_PESO * _aAutoSC6[nCont][5][2])			
							nCont++					
						Endif
	
					  	 If nCont > len(_aAutoSC6) .or. Empty(_aAutoSC6[nCont])
							_continuar := .F.
					     EndIf	
				     EndDo
				     
				     _nPBruto := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PBRUTO" })
					 _nPLiqui := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_PESOL"  })
					
					 _aAutoSC5[_nPBruto, 2] := _nPesBTotR
				  	 _aAutoSC5[_nPLiqui, 2] := _nPesLTotR				     
			     
				     //'Redimensiona o tamanho do Array
				     //aSize(_aAutoSC6,nCont-1)
				Endif
				
				for _x := 1 to 3 //20220126 - Marchi - Melhoria para n„o coincidir n˙meros de pedidos com B2B
					MsExecAuto({|x,y,z|MATA410(x,y,z)},_aAutoSC5,_aAutoSC6,3)
					
					//If !lMsErroAuto
					//	U_DW_DESC(_aAutoSC5[1][2])
					//Endif

					If lMsErroAuto
						MostraErro()

						//20220126 - Marchi - Melhoria para n„o coincidir n˙meros de pedidos com B2B
						_sQuery := "SELECT MAX(C5_NUM) PEDIDO "
						_sQuery += " FROM " + RetSqlName("SC5")
						_sQuery += " WHERE D_E_L_E_T_ = '' "
						_sQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "
						_sQuery := ChangeQuery(_sQuery)
						DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),'CONTSC5',.f.,.f.)
						
						If !EOF()
							_sNumPed := Soma1(CONTSC5->PEDIDO,6) 
						EndIf
						CONTSC5->(DbCloseArea())

						DbSelectArea("PED")
						RecLock("PED", .F.)
						PED->PED19 := _cNumSC5
						//PED->PED20 := xfilial("SC5")
						MsUnlock("PED")

						DbSelectArea("ITEM")
						
						Do While !EOF() .And. ITEM->ITEM01 == PED->PED02
							RecLock("ITEM", .F.)
								ITEM->ITEM14 := _cNumSC5 
								//ITEM->ITEM15 := xfilial("SC5")
								MsUnlock("ITEM")
							DbSkip()							
						EndDo

						_nPosNumPed := aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_NUM" })
						_aAutoSC5[_nPosNumPed][2] := _sNumPed
					
					Else			
						Exit						
					EndIf
					_x++
				Next
				

				
				If _tembonif 

					//20220126 - Marchi - Melhoria para n„o coincidir n˙meros de pedidos com B2B
					_aSC5Bon[1][2] := soma1(_aAutoSC5[1][2])	

					U_montabon(aScan(_aAutoSC5,{|x| Alltrim(x[1]) == "C5_CTRBONI" }))
	
					lMsErroAuto := .F.
					
					MsExecAuto({|x,y,z|MATA410(x,y,z)},_aSC5Bon,_aSC6Bon,3)
	
					If lMsErroAuto
					   MostraErro()
					EndIf

				     nCont := 1
				     //'Ordena os Itens do Array
				     aSort(_aAutoSC6)
				     While !Empty(_aAutoSC6[nCont])
						ADEL(_aAutoSC6,nCont) 
				     EndDo
				     //'Redimensiona o tamanho do Array
				     aSize(_aAutoSC6,nCont-1)	
				     //_aAutoSC6 := aClone(_aSC6Bon)							
				     _aAutoSC6 := aClone(_aSC6Ori)
									
				     nCont := 1
				     //'Ordena os Itens do Array
				     aSort(_aAutoSC5)
				     While !Empty(_aAutoSC5[nCont])
						ADEL(_aAutoSC5,nCont) 
				     EndDo
				     //'Redimensiona o tamanho do Array
				     aSize(_aAutoSC5,nCont-1)	
				     _aAutoSC5 := aClone(_aSC5Bon)		
				     //_aAutoSC5 := aClone(_aSC5Ori)
			     				     									
				Endif 


				
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥Tratamento para Descontos concedidos ao cliente, ≥
				//≥descontos promocionais, descontos de indenizacoes≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				_ultped := strzero(val(_cPedAnt)+1,6)
				
				DbSelectArea('SC5')
				DbSetOrder(1)
				DbGoBottom()
				_cOriginal := SC5->C5_NUM
				
				if _nIndeniz > _nTotIte
					
					msginfo("Indenizacao MAIOR que o TOTAL !", "ATENCAO, Pedido -> "+ _cOriginal )
					
					dbselectarea("SC5")
					RecLock("SC5",.F.)
					SC5->C5_LIBEROK := ""
					MsUnlock("SC5")
					
				endif

				/*20190625
				//20181017 - Se cliente for inadimplente, remove o status de liberado
				If lBat .AND. aScan(_aCli, {|x| AllTrim(x[1])== _cCliente}) > 0
					DbSelectArea("SC5")
					RecLock("SC5",.F.)
					SC5->C5_LIBEROK := ""
					MsUnlock("SC5")
					U_DWEstorna(SC5->C5_NUM)
					nPosaCli := 0
				EndIf*/			
				
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Verifica a quantidade minima de venda  ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				//if _nTotVol < GETMV("ML_TVOLUME")
				//   msginfo("Total de volumes inferior ao minimo!", "ATENCAO, Pedido -> "+ _cOriginal )
				//endif
				
				dbselectarea("SC5")
				dbsetorder(1)
				dbseek(xFilial("SC5")+_cOriginal) //_ultped)
				
				dbselectarea("SC6")
				dbsetorder(1)
				dbseek(xFilial("SC6")+_cOriginal) //_ultped)
				
				do while ! eof() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_cOriginal   //_ultped
					
					//NAO APLICA OS DESCONTOS AOS ITENS BONIFICADOS
				   If ALLTRIM(SC6->C6_CF) != "5910"
				   
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥Desconto concedido ao CLIENTE≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						if SC5->C5_DESC1 > 0
							//_nVDesCli := (SC6->C6_PRUNIT - SC6->C6_PRCVEN)
							//dbselectarea("SC6")
							//reclock("SC6",.F.)
							//replace SC6->C6_DESCLI with _nVDesCli
							//msunlock()
							_nVDesCli := (SC6->C6_PRUNIT - SC6->C6_PRCVEN)						
							DbSelectArea("SC6")
							Reclock("SC6",.F.)
							SC6->C6_DESCLI := _nVDesCli
							MsUnlock("SC6")
						endif
						
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥Desconto PROMOCIONAL concedido ≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						/*
						if SC6->C6_DESCONT > 0
							dbselectarea("SC6")
							reclock("SC6",.F.)
							replace SC6->C6_DESPRM with SC6->C6_VALDESC
							msunlock()
						endif
						
						
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥Desconto de INDENIZACAO concedido  ≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						if SC5->C5_DESCONT > 0
							dbselectarea("SC6")
							reclock("SC6",.F.)
							replace C6_DESIND With Round(SC5->C5_DESCONT/_nItens,4) //20180125 - Alterado de 2 casas para 4.
							msunlock()
						endif
						*/

						if SC5->C5_DESC4 > 0
							//_nVDesCli := (SC6->C6_PRUNIT - SC6->C6_PRCVEN)
							//dbselectarea("SC6")
							//reclock("SC6",.F.)
							//replace SC6->C6_DESCLI with _nVDesCli
							DbSelectArea("SC6")
							Reclock("SC6",.F.)
							SC6->C6_DESCLI := ROUND((C6_QTDVEN*C6_PRUNIT)*(SC5->C5_DESC4/100),2)
							MsUnlock("SC6")
							//msunlock()
						endif	

						//DESCONTO - PROMOCIONAL
						If SC6->C6_DESCONT > 0
							DbSelectArea("SC6")
							Reclock("SC6",.F.)
							SC6->C6_DESPRM := SC6->C6_VALDESC
							Msunlock("SC6")
						EndIf
						
						//DESCONTO - INDENIZACAO
						If SC5->C5_DESCONT > 0 
							DbSelectArea("SC6")
							Reclock("SC6",.F.)
							SC6->C6_DESIND := Round(SC5->C5_DESCONT/_nItens,2)
							Msunlock("SC6")
						EndIf


					EndIf
					
					dbselectarea("SC6")
					dbskip()
					
				enddo
				
				//End Transaction
				
				
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Fim  rotina  ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				
				//DbSelectArea('SC5')
				//DbSetOrder(1)
				//DbGoBottom()
								
				//If lMsErroAuto .and. SC5->C5_NUM == _cPedAnt
				//_lErro := .t.
				//EndIf''

				If lMsErroAuto .and. PED->PED19 == _cPedAnt
					_lErro := .t.
				EndIf
				
				//Pergunte(cPerg,.f.)
				
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥ Grava Arquivo Trabalho - (para impressao)                    ≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

				DbSelectArea("TMP")

				RecLock("TMP",.T.)
				//TMP->P01 := SC5->C5_NUM
				TMP->P01 := PED->PED19
				TMP->P02 := _cCliente
				TMP->P03 := _cLojaCli
				TMP->P04 := _cNomeCli
				TMP->P05 := PED->PED08
				TMP->P06 := _DiaVisit
				TMP->P07 := _HorVisit
				MsUnlock("TMP")

				If _tembonif 
					DbSelectArea("TMP")
	
					RecLock("TMP",.T.)
					TMP->P01 := SC5->C5_NUM
					//TMP->P01 := PED->PED19
					TMP->P02 := _cCliente
					TMP->P03 := _cLojaCli
					TMP->P04 := _cNomeCli
					TMP->P05 := "S" //PED->PED08
					TMP->P06 := _DiaVisit
					TMP->P07 := _HorVisit
					MsUnlock("TMP")
				EndIf
				
				//20190627
				//Rotina inclusao bonificacao p/cliente                         
				//se n„o tem contrato, mas tem produtos bonificados
	
				//20191029 - Refeito essa parte
				
				// If .F. //_lTemBonif
				// 	_aAutoSC5 := {}
				// 	_aAutoSC6 := {}
					
				// 	_cQuery := "SELECT MAX(C5_NUM) PEDIDO "
				// 	_cQuery += " FROM " + RetSqlName('SC5')
				// 	_cQuery += " WHERE D_E_L_E_T_ = '' "
				// 	_cQuery += "   AND C5_FILIAL  = '"+xFilial("SC5")+"' "         // indenizacao na nota fiscal
				// 	_cQuery := ChangeQuery(_cQuery)
				// 	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'CONTSC5',.f.,.f.)
				// 	_cNumSC5 := ""
				// 	If !eof()
				// 		_cNumSC5 := Soma1(CONTSC5->PEDIDO,6) 
				// 	EndIf
				// 	CONTSC5->(DbCloseArea())
	         // 		DbSelectArea("PED")
	         // 		/*
				// 	RecLock("PED", .F.)
				// 	PED->PED19 := _cNumSC5
				// 	PED->PED20 := xfilial("SC5")
				// 	MsUnlock("PED")*/
					   					
				// 	aAdd(_aAutoSC5, {'C5_NUM' 		, _cNumSC5          , 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_TIPO' 		, "N"				, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_CLIENTE' 	, _cCliente			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_LOJACLI' 	, _cLojaCli			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_LOJAENT' 	, _cLojaCli			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_NOMCLI'  	, _cNomeCli			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_TIPOCLI' 	, _cTipoCli			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_CONDPAG' 	, _cCondPgt			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_TABELA' 	, _cTabela			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_VEND1'    	, _cVend		   	, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_COMIS1' 	, _cComiss			, 	NIL})
				// 	If !Empty(_cContr)
				// 		aAdd(_aAutoSC5, {'C5_CTRBONI'	   , _cContr    ,   NIL})
				// 	EndIf
				// 	aAdd(_aAutoSC5, {'C5_DESC1' 	   , _nDescon		, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_BANCO'    	, _cBanco			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_EMISSAO'  	, _cEmissao			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_TPFRETE' 	, "S"				, 	NIL})  
				// 	aAdd(_aAutoSC5, {'C5_TRANSP'  	, "000001"        , 	NIL})
				// 	If _cFazCob == "S" .And. Empty(_cContr)
				// 		aAdd(_aAutoSC5, {'C5_DESPESA' , GetMv("MV_TAXABOL"), 	NIL})
				// 	Else
				// 		aAdd(_aAutoSC5, {'C5_DESPESA' , 0.00 , NIL} )
				// 	Endif
				// 	aAdd(_aAutoSC5, {'C5_MOEDA' 	, 1					, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_PESOL'  	, 0					,	NIL})
				// 	aAdd(_aAutoSC5, {'C5_PBRUTO' 	, 0					,	NIL})
				// 	aAdd(_aAutoSC5, {'C5_ACRSFIN'	, _Acresc			, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_MENNOTA' , ALLTRIM(PED->PED05)	, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_OBSPED' , ALLTRIM(PED->PED11)	, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_TIPLIB' 	, "1"				, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_TPCARGA'	, "1"		   		, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_DESCONT'	, _nIndeniz      	, 	NIL})
				// 	aAdd(_aAutoSC5, {'C5_NUMINDE'	, _cRet          	, 	NIL})
					
				// 	//20220111
				// 	//aAdd(_aAutoSC5, {'C5_DESC4' 	   , 0.00			, 	NIL})							
					
				// 	aAdd(_aAutoSC5, {'C5_DDTVISI'	, _cDataVisi       , 	NIL}) 
				// 	aAdd(_aAutoSC5, {'C5_DHORVIS'	, _cHorVisi        , 	NIL})
				// 	If SC5->(FieldPos('C5_USRIMP')) > 0
				// 		aAdd(_aAutoSC5, {'C5_USRIMP'	, __CUSERID        , 	NIL})
				// 	Endif
				// 	aAdd(_aAutoSC5, {'C5_GEODATA'	   , _dGeoData      ,  NIL})
				// 	aAdd(_aAutoSC5, {'C5_GEOHORA'	   , _hGeoHora      ,  NIL})
				// 	aAdd(_aAutoSC5, {'C5_GEOLATI'	   , _nGeoLati      ,  NIL})
				// 	aAdd(_aAutoSC5, {'C5_GEOLONG'	   , _nGeoLong      ,  NIL})
				// 	aAdd(_aAutoSC5, {'C5_GEOGPS'	   , _cGeoGPS       ,  NIL})				
				   
				//    //GUARDA EM VARIAVEIS OS TOTAIS
				//    For _nC:=1 To Len(_aInfBon)
				// 	   nTotVlBon += _aInfBon[_nC,4]
				// 	   nTotQtBon += _aInfBon[_nC,1]
				// 	   If !Empty(_aInfBon[_nC,1])
				// 	   		cCodBoni  := _aInfBon[_nC,5] //20160519
				// 	   Endif
				//    Next _nC
				
				// 	//INCLUI O CONTRATO DE BONIFICACAO
				// 	DbSelectArea("SZZ")
				// 	DbSetOrder(2)
				// 	If !(DbSeek(xFilial("SZZ")+_cCliente+_cLojaCli+DTOS(date())))
				// 	   _cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
				// 		RecLock("SZZ", .T.)
				// 		SZZ->ZZ_FILIAL  := xfilial("SZZ")
				// 		SZZ->ZZ_CODIGO  := _cPrxSZZ
				// 		SZZ->ZZ_CLIENTE := _cCliente
				// 		SZZ->ZZ_LOJA    := _cLojaCli
				// 		SZZ->ZZ_NOMCLI  := _cNomeCli
				// 		SZZ->ZZ_DTBONIF := date()
				// 		SZZ->ZZ_PEDIDO  := _cNumSC5 
				// 		SZZ->ZZ_QTBONIF := nTotQtBon
				// 		SZZ->ZZ_PRODUTO := _aInfBon[1,2]
				// 		SZZ->ZZ_NOMPRO  := _aInfBon[1,3]
				// 		SZZ->ZZ_VALOR   := nTotVlBon
				// 		SZZ->ZZ_TES     := "504"
				// 		MsUnlock("SZZ")
				// 		ConfirmSX8()
				// 	EndIf
					
				//    //GRAVA A INFORMACAO NO CADASTRO DE PLANOS DE PERMANENCIA
				//    _cPrxSZR := GETSXENUM("SZR", "ZR_CODIGO")
				//    DbSelectArea("SZR")
				//    DbSetOrder(2)
				//    If !(DbSeek(xFilial("SZR")+_cCliente+_cLojaCli+_cPrxSZR))
				   
				//     	//20141218 N„o tem contrato de bonificaÁ„o, busca descriÁ„o do contrato por quantidade d
				//         _cMotivo := ""           
				//    		_sQuery  := ""
				//    		_cContrat:= "" //20190606 - Contrato unilever
				//    		//20160519
				// 		If Empty(_aInfBon[1,5]) //codigo bonificacao
				// 			//_sQuery := "SELECT SZI.ZI_DESCRI AS MOTIVO " //20190606 AcrÈscimo do campo de contrato unilever
				// 			_sQuery := "SELECT SZI.ZI_DESCRI AS MOTIVO, SZI.ZI_CONTRAT "
				// 			_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
				// 			_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
				// 			_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
				// 			_sQuery += "   AND SZI.ZI_DTINI <= '"+DTOS(DDATABASE)+"' "
				// 			_sQuery += "   AND SZI.ZI_DTFIM >= '"+DTOS(DDATABASE)+"' "
				// 			_sQuery += " UNION ALL "
				// 			_sQuery += "SELECT SZP.ZP_DESCRI AS MOTIVO, '' ZI_CONTRAT "
				// 			_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
				// 			_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
				// 			_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
				// 			_sQuery += "   AND SZP.ZP_DTINI <= '"+DTOS(DDATABASE)+"' "
				// 			_sQuery += "   AND SZP.ZP_DTFIN >= '"+DTOS(DDATABASE)+"' "
				// 		Else//20160519
				// 			//_sQuery := "SELECT SZI.ZI_DESCRI AS MOTIVO " //20190606 AcrÈscimo do campo de contrato unilever
				// 			_sQuery := "SELECT SZI.ZI_DESCRI AS MOTIVO, SZI.ZI_CONTRAT "
				// 			_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
				// 			_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
				// 			_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
				// 			_sQuery += "   AND SZI.ZI_CODIGO = '"+Right(_aInfBon[1,5],6)+"' "
				// 			_sQuery += " UNION ALL "
				// 			_sQuery += "SELECT SZP.ZP_DESCRI AS MOTIVO, '' ZI_CONTRAT "
				// 			_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
				// 			_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
				// 			_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
				// 			_sQuery += "   AND SZP.ZP_CODIGO = '"+Right(_aInfBon[1,5],6)+"' "
						
				// 		Endif
						
				// 		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"DSCR",.F.,.T.)
				// 		Do While !DSCR->(EOF())
				// 			_cMotivo := DSCR->MOTIVO
				// 			_cContrat:= DSCR->ZI_CONTRAT
				// 			DSCR->(DbSkip())
				// 		Enddo 
				// 		DSCR->(DbCloseArea())
				   	
				// 	   RecLock("SZR", .T.)
				// 	   SZR->ZR_FILIAL  := xFilial("SZR")
				// 	   SZR->ZR_CODIGO  := _cPrxSZR
				// 	   SZR->ZR_CLIENTE := _cCliente
				// 	   SZR->ZR_LOJA    := "01"
				// 	   SZR->ZR_NOMCLI  := _cNomeCli
				// 	   SZR->ZR_DTINI   := DDATABASE
				// 	   SZR->ZR_DTFIN   := DDATABASE + 7 //20201202 - Solicitado pelo Diogo somar 7 dias
				// 	   SZR->ZR_TOTAL   := nTotVlBon
				// 	   SZR->ZR_SALDO   := ntotVlBon
				// 	   SZR->ZR_SITUA   := "1"       
				// 	   If Empty(_cMotivo)
				// 	   	  SZR->ZR_MOTIVO  := "CONTRATO PARA CONTROLE DE PLANO DE PERMANENCIA"//+ALLTRIM(_cPrxSZZ)
				// 	   Else
				// 		  SZR->ZR_MOTIVO  := _cMotivo				   
				// 	   Endif
				// 	   SZR->ZR_EXCLUS  := "N"
				// 	   SZR->ZR_COMPR   := "N"
				// 	   SZR->ZR_ADESAO  := "N"
				// 	   SZR->ZR_OUTROS  := "N"
				// 	   SZR->ZR_IMPORTA := "S"
				// 	   SZR->ZR_CONTRAT := _cContrat //20190606
				// 	   MsUnlock("SZR")
				// 	   CONFIRMSX8()
					   
				// 	   /*//avisa que foi criado um contrato de bonificaÁ„o por plano de permanencia
				// 	   U_TSendMail(alltrim(GETMV("DW_EMCADAS")),"", "Contrato de bonificaÁ„o cadastrado", ;
				// 					   "Contrato de bonificaÁ„o de plano de permanencia cadastrado :"+CHR(13)+CHR(13)+;
				// 	   				_cPrxSZR+" - "+_cNomeCli+" - "+ Transform(nTotVlBon, "@E 999,999.99"))*/ 
				// 	EndIf
					
				// 	//AJUSTA O ARRAY DE PEDIDO PARA CONSTAR O CONTRATO
				// 	aAdd(_aAutoSC5, {'C5_CTRBONI'	   , _cPrxSZR       ,  NIL})
					
				// 	_aAutoSC5 := U_OrdAuto(_aAutoSC5)
				  
				// EndIf				
				
			Endif
			
		EndIf
		
		DbSelectArea("PED")
		DbSkip()
		
		IncProc()
		
		_xCONF := 1
		
	EndDo
	
	If _lErro
		MostraErro()
	EndIf
	/*20190625
	//20181009 - Chama o workflow que faz o envio de e-mail com as pendÍncias
	If len(_aCli) > 0
		U_DW_TITVE(_aCli)
	EndIf
	IF len(_aBlqEst) > 0
		U_DWWFAT01(_aBlqEst)
	EndIf*/
endif
                       
cPerg :=Padr("DVIPLM", Len(SX1->X1_GRUPO))
Pergunte(cPerg,.F.)

if mv_par04 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importando mensagens   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	dbSelectArea("MENS")
	DbGoTop()
	Do WHile (!EOF())
		If Empty(MENS->MENS01)
			DbSelectArea("MENS")
			DbSkip()
		EndIf
		DbSelectArea("SZ0")
		RecLock("SZ0",.T.)
		SZ0->Z0_VEND   := _cVendedor
		SZ0->Z0_CODIGO := MENS01
		SZ0->Z0_DATA   := Ctod(Right(MENS->MENS03,02)+"/"+Subst(MENS->MENS03,05,02)+"/"+Left(MENS->MENS03,04))
		SZ0->Z0_HORA   := SUBSTR(MENS->MENS03,1,2)+":"+SUBSTR(MENS->MENS03,3,2)+":"+"00"
		SZ0->Z0_MENS   :=	MENS->MENS04
		MsUnlock()
		DbSelectArea("MENS")
		DbSkip()
	EndDo
	
endif

If mv_par05 == 1

	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importando motivos de nao atendimento ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	dbSelectArea("MOTI")
	DbGoTop()
	Do WHile !EOF()
		DbSelectArea("SZT")
		RecLock("SZT",.T.)
		SZT->ZT_FILIAL  := xFilial("SZT")
		SZT->ZT_VEND    := _cVendedor
		SZT->ZT_CLIENTE := SubStr(MOTI->MOTI01,3,6)    //SubStr(MOTI->MOTI01,2,6)
		SZT->ZT_LOJA    := "01"
		SZT->ZT_DATA    := Ctod(Right(MOTI->MOTI02,02)+"/"+Subst(MOTI->MOTI02,05,02)+"/"+Left(MOTI->MOTI02,04))
		SZT->ZT_HORA    := Left(MOTI->MOTI03,02)+":"+Right(MOTI->MOTI03,02)
		SZT->ZT_MOTIVO  := MOTI->MOTI04
		//20180320 - GeolocalizaÁ„o
		//SZT->ZT_GEODATA	:= Ctod(Substr(MOTI->MOTI05,5,2)+"/"+Substr(MOTI->MOTI05,7,2)+"/"+Substr(MOTI->MOTI05,1,4))
		SZT->ZT_GEODATA	:= Ctod(Substr(MOTI->MOTI05,7,2)+"/"+Substr(MOTI->MOTI05,5,2)+"/"+Substr(MOTI->MOTI05,1,4))
		SZT->ZT_GEOHORA	:= Substr(MOTI->MOTI05,9,6)
		SZT->ZT_GEOLATI	:= VAL(StrTran(MOTI->MOTI06,",","."))
		SZT->ZT_GEOLONG	:= VAL(StrTran(MOTI->MOTI07,",","."))
		SZT->ZT_GEOGPS	:= MOTI->MOTI08		
		MsUnlock("SZT")
		DbSelectArea("MOTI")
		DbSkip()
	 EndDo   
	
		
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importando motivos atendimento fora roteiro ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	dbSelectArea("ATEN")
	dbgotop()
	do while !eof()
		dbselectarea("SZV")
		RecLock("SZV",.T.)
		SZV->ZV_FILIAL  := xFilial("SZV")
		SZV->ZV_VEND    := _cVendedor
		SZV->ZV_CLIENTE := SubStr(ATEN->ATEN01,3,6)
		SZV->ZV_LOJA    := "01"
		SZV->ZV_DATA    := Ctod(Right(ATEN->ATEN02,02)+"/"+Subst(ATEN->ATEN02,05,02)+"/"+Left(ATEN->ATEN02,04))
		SZV->ZV_HORA    := Left(ATEN->ATEN03,02)+":"+Right(ATEN->ATEN03,02)
		SZV->ZV_DESCRMV := ATEN->ATEN04
		MsUnlock("SZV")
		dbselectarea("ATEN")
		dbskip()
	endDo

endif

if mv_par06 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Clientes exclusivos da concorrencia novos, alterados, convertidos em prospects ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	_Novo := .f.
	dbSelectArea("CLI")
	dbgotop()
	do while !eof()
		
		If CLI->CLI01 == "C"
			// Concorrencia
			_cPrxcodi := GETSXENUM("SZH", "ZH_CODIGO")
			               
         // cnpj da divibom
			If alltrim(CLI->CLI12) == "87831020000192"
		
				_Novo := .t.
				dbselectarea("SZH")
				reclock("SZH",.t.)
				SZH->ZH_CODIGO  := _cPrxcodi

         Else
						
				dbselectarea("SZH")
				dbsetorder(3)
				if dbseek(xFilial("SZH")+CLI->CLI12)
					_Novo := .f.
					dbselectarea("SZH")
					reclock("SZH",.f.)
				else
					_Novo := .t.
					dbselectarea("SZH")
					reclock("SZH",.t.)
					SZH->ZH_CODIGO  := _cPrxcodi
				endif
			      
         endif
 
			if !empty(CLI->CLI03)
				SZH->ZH_NOME    := CLI->CLI03
			endif
			if !empty(CLI->CLI04)
				SZH->ZH_NREDUZ  := CLI->CLI04
			endif
			if !empty(CLI->CLI05)
				SZH->ZH_END     := CLI->CLI05
			endif
			if !empty(CLI->CLI06)
				SZH->ZH_CONTATO := CLI->CLI06
			endif
			if !empty(CLI->CLI07)
				SZH->ZH_BAIRRO  := CLI->CLI07
			endif
			if !empty(CLI->CLI08)
				SZH->ZH_MUN     := CLI->CLI08
			endif
			if !empty(CLI->CLI09)
				SZH->ZH_UF      := CLI->CLI09
			endif
			if !empty(CLI->CLI10)
				SZH->ZH_TEL     := CLI->CLI10
			endif
			if !empty(CLI->CLI11)
				SZH->ZH_INSCR   := CLI->CLI11
			endif
			if !empty(CLI->CLI12)
				SZH->ZH_CGC     := CLI->CLI12
			endif
			if !empty(CLI->CLI13)
				SZH->ZH_COND    := CLI->CLI13
			endif
			if !empty(CLI->CLI15)
				SZH->ZH_EMAIL   := CLI->CLI15
			endif
			if !empty(CLI->CLI16) .and. CLI->CLI16<>"00000000"
				SZH->ZH_CEP     := CLI->CLI16
			endif
			if !empty(CLI->CLI18)
				SZH->ZH_TEL1    := CLI->CLI18
			endif
			if !empty(CLI->CLI19)
				SZH->ZH_TEL2    := CLI->CLI19
			endif
			SZH->ZH_LC      :=CLI->CLI14
			SZH->ZH_VEND    := _cVendedor
			//
			if !empty(CLI->CLI20)
				szh -> zh_inscrm  := cli->cli20
			endif
			if !empty(CLI->CLI21)
				szh -> zh_socio1  := cli->cli21
			endif
			if !empty(CLI->CLI22)
				szh -> zh_cpfsoc1 := cli->cli22
			endif
			if !empty(CLI->CLI23)
				szh -> zh_socio2  := cli->cli23
			endif
			if !empty(CLI->CLI24)
				szh -> zh_cpfsoc2 := cli->cli24
			endif
			if !empty(CLI->CLI25)
				szh -> zh_nombco  := cli->cli25
			endif
			if !empty(CLI->CLI26)
				szh -> zh_numage  := cli->cli26
			endif
			if !empty(CLI->CLI27)
				szh -> zh_numcta  := cli->cli27
			endif
			if !empty(CLI->CLI28)
				szh -> zh_frequen := right(cli->cli28, 1)
			endif
			if !empty(CLI->CLI29)
				szh -> zh_prazo   := strzero(val(cli->cli29) , 6)
			endif
			if !empty(CLI->CLI30)
				szh -> zh_cpcnpj  := cli->cli30
			endif
			if !empty(CLI->CLI31)
				szh -> zh_cpcpf   := cli->cli31
			endif
			if !empty(CLI->CLI32)
				szh -> zh_cpata   := cli->cli32
			endif
			if !empty(CLI->CLI33)
				szh -> zh_cpcontr := cli->cli33
			endif
			if !empty(CLI->CLI34)
				szh -> zh_cprg    := cli->cli34
			endif
			if !empty(CLI->CLI35)
				szh -> zh_cpind   := cli->cli35
			endif
			if !empty(CLI->CLI36)
				szh -> zh_cpres   := cli->cli36
			endif
			if !empty(CLI->CLI37)
				szh -> zh_cpoutr  := cli->cli37
			endif
			
			Msunlock()
			
			if _Novo
				CONFIRMSX8()
			endif
			
		elseif CLI->CLI01 == "A"
			
			// Alterado
			dbselectarea("SZH")
			dbsetorder(3)
			if dbseek(xFilial("SZH")+CLI->CLI12)
				
				reclock("SZH",.f.)
				if !empty(CLI->CLI03)
					SZH->ZH_NOME    := CLI->CLI03
				endif
				if !empty(CLI->CLI04)
					SZH->ZH_NREDUZ  := CLI->CLI04
				endif
				if !empty(CLI->CLI05)
					SZH->ZH_END     := CLI->CLI05
				endif
				if !empty(CLI->CLI06)
					SZH->ZH_CONTATO := CLI->CLI06
				endif
				if !empty(CLI->CLI07)
					SZH->ZH_BAIRRO  := CLI->CLI07
				endif
				if !empty(CLI->CLI08)
					SZH->ZH_MUN     := CLI->CLI08
				endif
				if !empty(CLI->CLI09)
					SZH->ZH_UF      := CLI->CLI09
				endif
				if !empty(CLI->CLI10)
					SZH->ZH_TEL     := CLI->CLI10
				endif
				if !empty(CLI->CLI11)
					SZH->ZH_INSCR   := CLI->CLI11
				endif
				if !empty(CLI->CLI12)
					SZH->ZH_CGC     := CLI->CLI12
				endif
				if !empty(CLI->CLI13)
					SZH->ZH_COND    := CLI->CLI13
				endif
				if !empty(CLI->CLI15)
					SZH->ZH_EMAIL   := CLI->CLI15
				endif
				if !empty(CLI->CLI16) .and. CLI->CLI16<>"00000000"
					SZH->ZH_CEP     := CLI->CLI16
				endif
				if !empty(CLI->CLI18)
					SZH->ZH_TEL1    := CLI->CLI18
				endif
				if !empty(CLI->CLI19)
					SZH->ZH_TEL2    := CLI->CLI19
				endif
				SZH->ZH_LC         :=CLI->CLI14
				SZH->ZH_VEND       := _cVendedor
				//
				if !empty(CLI->CLI20)
					szh -> zh_inscrm  := cli->cli20
				endif
				if !empty(CLI->CLI21)
					szh -> zh_socio1  := cli->cli21
				endif
				if !empty(CLI->CLI22)
					szh -> zh_cpfsoc1 := cli->cli22
				endif
				if !empty(CLI->CLI23)
					szh -> zh_socio2  := cli->cli23
				endif
				if !empty(CLI->CLI24)
					szh -> zh_cpfsoc2 := cli->cli24
				endif
				if !empty(CLI->CLI25)
					szh -> zh_nombco  := cli->cli25
				endif
				if !empty(CLI->CLI26)
					szh -> zh_numage  := cli->cli26
				endif
				if !empty(CLI->CLI27)
					szh -> zh_numcta  := cli->cli27
				endif
				if !empty(CLI->CLI28)
					szh -> zh_frequen := right(cli->cli28,1)
				endif
				if !empty(CLI->CLI29)
					szh -> zh_prazo   := strzero(val(cli->cli29) , 6 )
				endif
				if !empty(CLI->CLI30)
					szh -> zh_cpcnpj  := cli->cli30
				endif
				if !empty(CLI->CLI31)
					szh -> zh_cpcpf   := cli->cli31
				endif
				if !empty(CLI->CLI32)
					szh -> zh_cpata   := cli->cli32
				endif
				if !empty(CLI->CLI33)
					szh -> zh_cpcontr := cli->cli33
				endif
				if !empty(CLI->CLI34)
					szh -> zh_cprg    := cli->cli34
				endif
				if !empty(CLI->CLI35)
					szh -> zh_cpind   := cli->cli35
				endif
				if !empty(CLI->CLI36)
					szh -> zh_cpres   := cli->cli36
				endif
				if !empty(CLI->CLI37)
					szh -> zh_cpoutr  := cli->cli37
				endif
				
				Msunlock()
				
			endif
			
			
		elseif CLI->CLI01 == "K"

         // cnpj da divibom nao consiste inclui registros
			if alltrim(CLI->CLI12) == "87831020000192"

      
         else 
		
				dbselectarea("SUS")
				dbsetorder(4)
				if dbseek(xFilial("SUS") + cli->cli12 )
					dbSelectArea("CLI")
					dbskip()
					loop
				endif
				dbselectarea("SUS")
				dbsetorder(1)
			
			endif
			
			// Concorrente convertido para kibon (inclui no prospect)
			_cPrxcodi := GETSXENUM("SUS", "US_COD")
			
			dbselectarea("SUS")
			reclock("SUS",.t.)
			SUS->US_COD     := _cPrxcodi
			SUS->US_LOJA    := "01"
			SUS->US_NOME    := CLI->CLI03
			SUS->US_NREDUZ  := CLI->CLI04
			SUS->US_TIPO    := "R"
			SUS->US_END     := CLI->CLI05
			SUS->US_MUN     := CLI->CLI08
			SUS->US_BAIRRO  := CLI->CLI07
			SUS->US_CEP     := CLI->CLI16
			SUS->US_EST     := CLI->CLI09
			SUS->US_TEL     := CLI->CLI10
			SUS->US_EMAIL   := CLI->CLI15
			SUS->US_CGC     := CLI->CLI12
			SUS->US_INSCR   := CLI->CLI11
			SUS->US_CONTATO := CLI->CLI06
			SUS->US_COND    := CLI->CLI13
			SUS->US_CANAL   := CLI->CLI17
			SUS->US_TEL1    := CLI->CLI18
			SUS->US_TEL2    := CLI->CLI19
			SUS->US_LC      := CLI->CLI14
			SUS->US_VEND    := _cVendedor
			//
			SUS->US_INSCRM  := cli->cli20
			SUS->US_SOCIO1  := cli->cli21
			SUS->US_CPF1    := cli->cli22
			SUS->US_SOCIO2  := cli->cli23
			SUS->US_CPF2    := cli->cli24
			SUS->US_NOMBCO  := cli->cli25
			SUS->US_NUMAGE  := cli->cli26
			SUS->US_NUMCTA  := cli->cli27
			SUS->US_FREQUEN := right(clin->clin28,1)
			SUS->US_PRAZO   := " " //strzero(val(clin->clin29), 6)
			SUS->US_CPCNPJ  := cli->cli30
			SUS->US_CPCPF   := cli->cli31
			SUS->US_CPATA   := cli->cli32
			SUS->US_CPCONTR := cli->cli33
			SUS->US_CPRG    := cli->cli34
			SUS->US_CPIND   := cli->cli35
			SUS->US_CPRES   := cli->cli36
			SUS->US_CPOUTR  := cli->cli37
			
			Msunlock()
			
			CONFIRMSX8()
			
		endif
		
		dbselectarea("CLI")
		dbskip()
		
	enddo
	
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Clientes novos prospectados, clientes alterados ja cadastrados  ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	dbSelectArea("CLIN")
	dbgotop()
	do while !eof()
		
		If CLIN->CLIN01 == "N"
			
			dbselectarea("SUS")
			dbsetorder(4)
			if dbseek(xFilial("SUS") + clin->clin12 )
				dbSelectArea("CLIN")
				dbskip()
				loop
			endif
			dbselectarea("SUS")
			dbsetorder(1)
			
			// Clientes novos (prospectados)
			_cPrxcodi := GETSXENUM("SUS", "US_COD")
			
			dbselectarea("SUS")
			reclock("SUS",.t.)
			SUS->US_COD     := _cPrxcodi
			SUS->US_LOJA    := "01"
			SUS->US_NOME    := CLIN->CLIN03
			SUS->US_NREDUZ  := CLIN->CLIN04
			SUS->US_TIPO    := "R"
			SUS->US_END     := CLIN->CLIN05
			SUS->US_MUN     := CLIN->CLIN08
			SUS->US_BAIRRO  := CLIN->CLIN07
			SUS->US_CEP     := CLIN->CLIN16
			SUS->US_EST     := CLIN->CLIN09
			SUS->US_TEL     := CLIN->CLIN10
			SUS->US_EMAIL   := CLIN->CLIN15
			SUS->US_CGC     := CLIN->CLIN12
			SUS->US_INSCR   := CLIN->CLIN11
			SUS->US_CONTATO := CLIN->CLIN06
			SUS->US_COND    := CLIN->CLIN13
			SUS->US_CANAL   := CLIN->CLIN17
			SUS->US_TEL1    := CLIN->CLIN18
			SUS->US_TEL2    := CLIN->CLIN19
			SUS->US_LC      := CLIN->CLIN14
			SUS->US_VEND    := _cVendedor
			//
			SUS->US_INSCRM  := CLIN->CLIN20
			SUS->US_SOCIO1  := CLIN->CLIN21
			SUS->US_CPF1    := CLIN->CLIN22
			SUS->US_SOCIO2  := CLIN->CLIN23
			SUS->US_CPF2    := CLIN->CLIN24
			SUS->US_NOMBCO  := CLIN->CLIN25
			SUS->US_NUMAGE  := CLIN->CLIN26
			SUS->US_NUMCTA  := CLIN->CLIN27
			SUS->US_FREQUEN := RIGHT(CLIN->CLIN28,1)
			SUS->US_PRAZO   := " " //STRZERO(VAL(CLIN->CLIN29), 6)
			SUS->US_CPCNPJ  := CLIN->CLIN30
			SUS->US_CPCPF   := CLIN->CLIN31
			SUS->US_CPATA   := CLIN->CLIN32
			SUS->US_CPCONTR := CLIN->CLIN33
			SUS->US_CPRG    := CLIN->CLIN34
			SUS->US_CPIND   := CLIN->CLIN35
			SUS->US_CPRES   := CLIN->CLIN36
			SUS->US_CPOUTR  := CLIN->CLIN37
			Msunlock()
			
			CONFIRMSX8()
			
		endif
		
		if CLIN->CLIN01 == "A"
			// Cliente Alterado
			_cCliente := Subst(CLIN->CLIN02,03,06)
			dbselectarea("SA1")
			dbsetorder(1)
			if dbseek(xFilial("SA1")+_cCliente)
				DbSelectArea("SA1")
				RecLock("SA1",.F.)
				if !empty(CLIN->CLIN04)
					SA1->A1_NREDUZ  := CLIN->CLIN04
				endif
				if !empty(CLIN->CLIN06)
					SA1->A1_CONTATO := CLIN->CLIN06
				endif
				if !empty(CLIN->CLIN07)
					SA1->A1_BAIRRO  := CLIN->CLIN07
				endif
				if !empty(CLIN->CLIN10)
					SA1->A1_TEL     := CLIN->CLIN10
				endif
				if !empty(CLIN->CLIN15)
					SA1->A1_EMAIL   := CLIN->CLIN15
				endif
				if !empty(CLIN->CLIN16)
					SA1->A1_CEP     := CLIN->CLIN16
				endif
				if !empty(CLIN->CLIN17)        
			  		SA1->A1_CODCAN   := CLIN->CLIN17
				  //	SA1->A1_CANAL   := CLIN->CLIN17
				endif
				if !empty(CLIN->CLIN18)
					SA1->A1_TEL1    := CLIN->CLIN18
				endif
				if !empty(CLIN->CLIN19)
					SA1->A1_TEL2    := CLIN->CLIN19
				endif
				//
				if !empty(CLIN->CLIN20)
					SA1->A1_INSCRM  := CLIN->CLIN20
				endif
				if !empty(CLIN->CLIN21)
					SA1->A1_SOCIO1  := CLIN->CLIN21
				endif
				if !empty(CLIN->CLIN22)
					SA1->A1_CPFSOC1 := CLIN->CLIN22
				endif
				if !empty(CLIN->CLIN23)
					SA1->A1_SOCIO2  := CLIN->CLIN23
				endif
				if !empty(CLIN->CLIN24)
					SA1->A1_CPFSOC2 := CLIN->CLIN24
				endif
				if !empty(CLIN->CLIN25)
					SA1->A1_NOMBCO  := CLIN->CLIN25
				endif
				if !empty(CLIN->CLIN26)
					SA1->A1_NUMAGE  := CLIN->CLIN26
				endif
				if !empty(CLIN->CLIN27)
					SA1->A1_NUMCTA  := CLIN->CLIN27
				endif
				if !empty(CLIN->CLIN28)
					SA1->A1_FREQUEN := Right(CLIN->CLIN28,1)
					do case
						case SA1->A1_FREQUEN == "1"
							SA1->A1_DFREQUE := "SEMANAL"
						case SA1->A1_FREQUEN == "2"
							SA1->A1_DFREQUE := "BISEMANAL"
						case SA1->A1_FREQUEN == "3"
							SA1->A1_DFREQUE := "QUINZENAL 0"
						case SA1->A1_FREQUEN == "4"
							SA1->A1_DFREQUE := "QUINZENAL 1"
						case SA1->A1_FREQUEN == "7" //20180510
							SA1->A1_DFREQUE := "MENSAL"							
					endcase
				endif   
				  //	if !empty(CLIN->CLIN29)
				//SA1 -> A1_PRAZO    := strzero(val(clin->clin29) , 3)
			   //endif
				MsUnlock()
			endif
			
		endif
		
		dbselectarea("CLIN")
		dbskip()
		
	enddo
	
	
endif


if mv_par08 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importando ordens de servico conservadoras ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	
	dbSelectArea("CONS")
	dbgotop()
	do while !eof()
		
		// Se ja existir ordem de servico pendente para o cliente nao importa
		_cCliente := Substr(CONS->CONS01,03,06)
		dbselectarea("STJ")
		dbsetorder(16)
		if dbseek(xFilial("STJ")+_cCliente)
			if STJ->TJ_SITUACA=="P"
				dbSelectArea("CONS")
				dbskip()
				loop
			endif
		endif
		
		dbselectarea("STJ")
		dbsetorder(1)
		dbgobottom()
		_cPrxcodi := GETSXENUM("STJ", "TJ_ORDEM")   //strzero(val(STJ->TJ_ORDEM)+1,6)
		dbSelectArea("CONS")
		_cAfixo   := CONS->CONS02
		_cDescri  := ""
		_cCCusto  := ""
		dbselectarea("ST9")
		dbsetorder(1)
		if dbseek(xFilial("ST9")+_cAfixo)
			_cDescri  := ALLTRIM(ST9->T9_NOME)
			_cCCusto  := ST9->T9_CCUSTO
		else
			_cAfixo := SUBSTR(_cAfixo, 2, 6) //tira o primeiro caracter
			if dbseek(xFilial("ST9")+_cAfixo)
				_cDescri  := ALLTRIM(ST9->T9_NOME)
				_cCCusto  := ST9->T9_CCUSTO
			ENDIF			
		endif
		_cCliente := Substr(CONS->CONS01,03,06)
		_cNomCli  := ""
		_cLojCli  := ""
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cNomCli := SA1->A1_NOME
			_cLojCli := SA1->A1_LOJA
		endif
		
		_cObserva := iif(CONS->CONS04 == 'S','As tampas grudam/nao abrem' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS05 == 'S','Lampada VEK vitrine' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS06 == 'S','Lampada VEK luminoso' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS07 == 'S','Lampada Backlight' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS08 == 'S','Rodizios' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS09 == 'S','Moldura do Gabinete Inferior'+ chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS10 == 'S','Puxador Superior da Tampa' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS11 == 'S','Puxador Inferior da Tampa' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS12 == 'S','Barulho no equipamento' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS13 == 'S','Gela muito' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS14 == 'S','Gela pouco' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS15 == 'S','Interruptor da lampada' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS16 == 'S','Cabo de forca' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS17 == 'S','Degelo bloqueado' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS18 == 'S','Gelo no gabinete' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS19 == 'S','Flecha' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS20 == 'S','Vazamento de agua' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS21 == 'S','Grade do motor' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS22 == 'S','Fechadura das tampas' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS23 == 'S','Adesivar' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS24 == 'S','Revisao Preventiva' + chr(13) + chr(10), '')
		_cObserva += iif(CONS->CONS25 == 'S','Esticador de tampa' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS26 == 'S','Gaxeta' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS27 == 'S','Acrilico do Backlight' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS28 == 'S','Moldura Gabinete Superior' + chr(13) + chr(10),'')
		_cObserva += iif(CONS->CONS29 == 'S','Lateral do Backlight' + chr(13) + chr(10),'')
		_cObserva += CONS->CONS30  + chr(13) + chr(10)
		
		dbselectarea("STJ")
		recLock("STJ",.T.)
		STJ->TJ_FILIAL  := xFilial('STJ')
		STJ->TJ_TIPO    := iif(CONS->CONS24 == 'S','003','C03')
		STJ->TJ_ORDEM   := _cPrxcodi
		STJ->TJ_DTORIGI := stod(CONS->CONS03)
		STJ->TJ_CODBEM  := _cAfixo //CONS->CONS02
		STJ->TJ_CLIENTE := _cCliente
		STJ->TJ_LOJA    := _cLojCli
		STJ->TJ_CCUSTO  := _cCCusto
		STJ->TJ_SITUACA := 'L'
		STJ->TJ_TERMINO := 'N'
		STJ->TJ_USUARIO := substr(cUsuario,7,15)
		STJ->TJ_PRIORID := 'ZZZ'
		//STJ->TJ_PLANO   := iif(CONS->CONS24 == 'S','000001','000000')
		//STJ->TJ_SERVICO := GetMv(iif(CONS->CONS24 == 'S','ML_OSPREVE','ML_OSCORRE'))
		STJ->TJ_SEQRELA := '0'
		STJ->TJ_PLANO   := '000000'
		STJ->TJ_SERVICO := GetMv('ML_OSCORRE')
		STJ->TJ_CODAREA := "500000"
		STJ->TJ_HORACO1 := "08:00"
		STJ->TJ_DTMPINI := STOD(CONS->CONS03)
		STJ->TJ_HOMPINI := "08:00"
		STJ->TJ_DTMPFIM := STOD(CONS->CONS03)
		STJ->TJ_HOMPFIM := "08:00"
		STJ->TJ_OBSERVA := _cObserva
		STJ->TJ_TIPOOS  := "B"
		STJ->TJ_SITPALM := CONS->CONS31
		STJ->TJ_ORIINCL := "V"
		msunlock()
		
		CONFIRMSX8()
		
		//
		dbselectarea("SC2")
		dbsetorder(1)
		dbgobottom()
		recLock("SC2",.T.)
		SC2->C2_FILIAL  := xFilial('STJ')
		SC2->C2_NUM     := _cPrxcodi
		SC2->C2_ITEM    := "OS"
		SC2->C2_SEQUEN  := "001"
		SC2->C2_PRODUTO := "MANUTENCAO"
		SC2->C2_LOCAL   := "01"
		SC2->C2_CC      := _cCCusto
		SC2->C2_QUANT   := 1.00
		SC2->C2_UM      := "UN"
		SC2->C2_DATPRI  := DDATABASE
		SC2->C2_DATPRF  := STOD(CONS->CONS03)
		SC2->C2_OBS     := "PLANO "+iif(CONS->CONS24 == 'S','000001','000000')
		SC2->C2_EMISSAO := DDATABASE
		SC2->C2_PRIOR   := "500"
		SC2->C2_STATUS  := "U"
		SC2->C2_DESTINA := "E"
		SC2->C2_DATAJI  := DDATABASE
		SC2->C2_DATAJF  := DDATABASE
		SC2->C2_TPOP    := "F"
		SC2->C2_SEQPAI  := "000"
		msunlock()
		
		//
		dbselectarea("CONS")
		recLock("CONS",.F.)
		CONS->CONS32 := _cPrxcodi   // grava o numero da OS para impressao
		msunlock()
		//
		
		dbskip()
	enddo
	
endif



if mv_par09 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Concorrentes alterados do cliente          ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	dbSelectArea("CLIAL")
	dbgotop()
	do while !eof()
		_cCliente := Substr(CLIAL->CLIAL01,03,06)
		_cConcorr := Substr(CLIAL->CLIAL02,03,06)
		_cNomconc := ""
		dbselectarea("AC3")
		dbsetorder(1)
		if dbseek(xFilial("AC3")+_cConcorr)
			_cNomConc := AC3_NOME
		endif
		//
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			reclock("SA1",.F.)
			SA1->A1_CODCONC  := _cConcorr
			SA1->A1_CONCOR   := _cNomConc
			msunlock()
		endif
		dbselectarea("CLIAL")
		dbskip()
	enddo
	

   // novo cfe layout
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Concorrentes alterados do cliente          ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	dbSelectArea("CCLIP")
	dbgotop()
	do while !eof()
		_cCliente := Substr(CCLIP->CCLIP01 ,03,06)
		_cConcorr := Substr(CCLIP->CCLIP03 ,03,06)
		_cNomconc := ""
		dbselectarea("AC3")
		dbsetorder(1)
		if dbseek(xFilial("AC3")+_cConcorr)
			_cNomConc := AC3_NOME
		endif
		//
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			reclock("SA1",.F.)
			SA1->A1_CODCONC  := _cConcorr
			SA1->A1_CONCOR   := _cNomConc
			msunlock()
		endif
		dbselectarea("CCLIP")
		dbskip()
	enddo
   
endif


if mv_par11 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Inventario da conservadora - cabecalho     ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	_inco := .f.
	dbSelectArea("INCON")
	dbgotop()
	do while !eof()
		
		_cCliente := Substr(INCON->INCON01,03,06)
		_cAfixo   := INCON->INCON02
		_cData    := Ctod(Right(INCON->INCON03,02)+"/"+Subst(INCON->INCON03,05,02)+"/"+Left(INCON->INCON03,04))
		_cDescri  := INCON->INCON04
		_cCodMar  := INCON->INCON05
		_cCodMod  := INCON->INCON06
		_cHaste   := INCON->INCON08
		
		_cNomcli:=""
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1")+_cCliente)
			_cNomCli := SA1->A1_NOME
		endif
		
		_cDesMod := ""
		dbselectarea("SX5")
		dbsetorder(1)
		if dbseek(xFilial("SX5") + "ZC" + _cCodMod )
			_cDesMod := sx5 -> x5_descri
		endif
		
		dbselectarea("SZJ")
		reclock("SZJ",.T.)
		SZJ->ZJ_CODCLI := _cCliente
		SZJ->ZJ_NOMCLI := _cNomCli
		SZJ->ZJ_AFIXO  := _cAfixo
		SZJ->ZJ_DATA   := _cData
		SZJ->ZJ_DESCRI := _cDescri
		SZJ->ZJ_CODMAR := _cCodMar
		SZJ->ZJ_DESMAR := posicione("ST7",1,xFilial("ST7")+_cCodMar,"T7_NOME")
		SZJ->ZJ_MODKIB := _cCodMod
		SZJ->ZJ_DESKIB := _cDesMod
		msunlock()
		
		dbselectarea("ST9")
		dbsetorder(1)
		if dbseek(xFilial("ST9") + _cAfixo )
			If szj -> zj_codmar <> st9 -> t9_fabrica
				_inco :=.t.
				dbSelectArea("INCON")
				reclock("INCON", .f. )
				replace INCON07 with "S"
				replace INCON09 with "MARCA NAO CONFERE COM CADASTRO, "
				msunlock()
			Endif
			If szj -> zj_modkib <> st9 -> t9_codmod
				_inco := .t.
				dbSelectArea("INCON")
				_cIncon := alltrim(INCON09)
				reclock("INCON", .f. )
				replace INCON07 with "S"
				replace INCON09 with _cIncon + "MODELO NAO CONFERE COM CADASTRO, "
				msunlock()
			Endif
			If szj -> zj_codcli <> st9 -> t9_cliente
				_inco := .t.
				dbSelectArea("INCON")
				_cIncon := alltrim(INCON09)
				reclock("INCON", .f. )
				replace INCON07 with "S"
				replace INCON09 with _cIncon + "CLIENTE NAO CONFERE COM CADASTRO " + iif(empty(incon04),", CONSERVADORA ENCONTRADA NO CLIENTE", "" )
				msunlock()
			Endif
			// grava informacoes no ST9, data ultimo inventario e vendedor que fez o inventario
			dbselectarea("ST9")
			reclock("ST9",.F.)
			st9 -> t9_ultinv := _cData
			st9 -> t9_veninv := Alltrim(_cVendedor)
			st9 -> t9_haste  := _cHaste
			msunlock()
		endif
		
		// faz tratamento de obrigatoriedade para o inventario do cliente
		dbselectarea("SA3")
		dbsetorder(1)
		dbseek(xFilial("SA3")+alltrim(_cVendedor))
		
		dbselectarea("SA1")
		dbsetorder(1)
		if dbseek(xFilial("SA1") + _cCliente)
			if szj -> zj_data >= sa3 -> a3_dtinii .and. szj -> zj_data <= sa3 -> a3_dtfini
				// se a data da importacao estiver entre a data do periodo de inventario, obrigatorio = N
				reclock("SA1",.f.)
				sa1 -> a1_obrinve := "N"
				msunlock()
			endif
		endif
		
		dbselectarea("INCON")
		dbskip()
		
	enddo
	
endif


If mv_par12 == 1
	
	//Inventario da conservadora - itens
	dbSelectArea("MOCON")
	dbgotop()
	do while !eof()
		
		DbSelectArea("SZK")
		RecLock("SZK",.T.)
		
		_cPrxcodi := GETSXENUM("SZK", "ZK_NUMERO")
		
		SZK->ZK_FILIAL  := xFilial("SZK")
		SZK->ZK_NUMERO  := _cPrxCodi
		SZK->ZK_STATUS  := "1"
		SZK->ZK_CLIENTE := RIGHT(MOCON->MOCON01,06)
		SZK->ZK_LOJACLI := "01"
		SZK->ZK_NOMECLI := ALLTRIM(fBuscaCPO("SA1",1,xFilial("SA1")+RIGHT(MOCON->MOCON01,06)+"01","A1_NOME"))
		SZK->ZK_SUBST   := MOCON->MOCON03
		SZK->ZK_TROCA   := MOCON->MOCON04
		SZK->ZK_CONDREF := MOCON->MOCON05
		SZK->ZK_MECANIC := MOCON->MOCON06
		SZK->ZK_OUTROS1 := MOCON->MOCON07
		SZK->ZK_INICIO  := MOCON->MOCON08
		SZK->ZK_ABERTUR := MOCON->MOCON09
		SZK->ZK_CONQUIS := MOCON->MOCON10
		SZK->ZK_DIVISAO := MOCON->MOCON11
		SZK->ZK_EXCLUSI := MOCON->MOCON12
		SZK->ZK_OUTROS2 := MOCON->MOCON13
		SZK->ZK_ADICAO  := MOCON->MOCON14
		SZK->ZK_RETIRAD := MOCON->MOCON15
		SZK->ZK_REDUCAO := MOCON->MOCON16
		SZK->ZK_CONCERT := MOCON->MOCON17
		SZK->ZK_ENCERRA := MOCON->MOCON18
		SZK->ZK_PERDA   := MOCON->MOCON19
		SZK->ZK_PAROU   := MOCON->MOCON20
		SZK->ZK_CONDENA := MOCON->MOCON21
		SZK->ZK_LITRAGE := MOCON->MOCON22
		SZK->ZK_INADIMP := MOCON->MOCON23
		SZK->ZK_MELEQUI := MOCON->MOCON24
		SZK->ZK_TRANSF  := MOCON->MOCON25
		SZK->ZK_OUTROS3 := MOCON->MOCON26
		SZK->ZK_ENVIA   := MOCON->MOCON27
		SZK->ZK_RETIRA  := MOCON->MOCON28
		SZK->ZK_CODMARC := MOCON->MOCON29
		SZK->ZK_DESMARC := fBuscaCPO("ST7",1,XFILIAL("ST7")+MOCON->MOCON29,"T7_NOME")
		SZK->ZK_CODMODE := MOCON->MOCON30
		SZK->ZK_DESMODE := fBuscaCPO("SX5",1,XFILIAL("SX5")+"ZC"+MOCON->MOCON30,"X5_DESCRI")
		SZK->ZK_ESTCONS := MOCON->MOCON31
		SZK->ZK_LOCALIZ := MOCON->MOCON32
		SZK->ZK_VISIBIL := MOCON->MOCON33
		SZK->ZK_MATPROM := MOCON->MOCON34
		SZK->ZK_NUMAFIX := MOCON->MOCON36
		SZK->ZK_CIENCIA := MOCON->MOCON37
		SZK->ZK_INATIVA := MOCON->MOCON38
		SZK->ZK_DTPREVI := STOD(MOCON->MOCON39)
		SZK->ZK_CODAFIX := MOCON->MOCON41
		SZK->ZK_DTIMPOR := DDATABASE		
		
		//20141204 - grava se a movimentaÁ„o foi feita por importaÁ„o ou pelo sistema
		SZK->ZK_INCLUSA := "V" //incluido pelo vendedor		
		
		MsUnlock("SZK")
		
		CONFIRMSX8()
		
		//GRAVACAO DAS OBSERVACOES
		//SZK->ZK_OBS    := MOCON->MOCON40		
		MSMM(,,, ALLTRIM(MOCON->MOCON40), 1,,, "SZK", "ZK_DOCMEMO")
		
		DbSelectArea("MOCON")
		RecLock("MOCON",.F.)
		MOCON42 := _cPrxCodi
		MsUnlock("MOCON")
		
		DbSkip()
		
	enddo
	
endif


if mv_par13 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Roteiro dos vendedodores                   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	_deleta := 1
	dbSelectArea("ROTEI")
	dbgotop()
	do while ! eof()
		_cCliente := substr(ROTEI01,3,6)     // Codigo do cliente
		_cDiaSema := ROTEI02                 // dia da semana (1=Dom, 2=Seg, 3=Ter, 4=Qua,...)
		_cSequenc := ROTEI03                 // sequencia de visita
		_cCodRote := ROTEI04                 // codigo do roteiro 0,1,2,3
		_dia      := ""
		
		do case
			case _cDiaSema == "2"    // seg
				if _cCodRote == "0"
					_dia := "0"
				elseIF _cCodRote == "1"
					_dia := "5"
				elseIF _cCodrote == "2"
					_dia := "A"
				elseIF _cCodrote == "3"
					_dia := "F"
				endif
				
			case _cDiaSema == "3"    // ter
				if _cCodRote == "0"
					_dia := "1"
				elseIF _cCodRote == "1"
					_dia := "6"
				elseIF _cCodrote == "2"
					_dia := "B"
				elseIF _cCodrote == "3"
					_dia := "G"
				endif
				
				
			case _cDiaSema == "4"    // qua
				if _cCodRote == "0"
					_dia := "2"
				elseIF _cCodRote == "1"
					_dia := "7"
				elseIF _cCodrote == "2"
					_dia := "C"
				elseIF _cCodrote == "3"
					_dia := "H"
				endif
				
				
			case _cDiaSema == "5"    // qui
				if _cCodRote == "0"
					_dia := "3"
				elseIF _cCodRote == "1"
					_dia := "8"
				elseIF _cCodrote == "2"
					_dia := "D"
				elseIF _cCodrote == "3"
					_dia := "I"
				endif
				
				
			case _cDiaSema == "6"    // sex
				if _cCodRote == "0"
					_dia := "4"
				elseIF _cCodRote == "1"
					_dia := "9"
				elseIF _cCodrote == "2"
					_dia := "E"
				elseIF _cCodrote == "3"
					_dia := "J"
				endif
				
				
		endcase
		
		if _deleta == 1
			// deleta o roteiro atual
			dbselectarea("DA7")
			dbsetorder(1)
			dbseek(xFilial("DA7") + alltrim(_cVendedor) + _dia )
			do while ! eof () .and. xFilial("DA7") + trim(alltrim(_cVendedor) + _dia) == DA7_FILIAL+trim(DA7_PERCUR)
				reclock("DA7",.f.)
				dbdelete()
				msunlock()
				dbskip()
			enddo
			_deleta := 2
		endif
		
		
		// cria nova sequencia do roteiro enviada pelo vendedor
		dbselectarea("DA7")
		reclock("DA7",.t.)
		DA7->DA7_FILIAL := xFilial("DA7")
		DA7->DA7_PERCUR := trim(alltrim(_cVendedor) + _dia)
		DA7->DA7_ROTA   := trim(alltrim(_cVendedor) + _dia)
		DA7->DA7_SEQUEN := strzero( val(_cSequenc) , 6)
		DA7->DA7_CLIENT := _cCliente
		DA7->DA7_LOJA   := "01"
		msunlock()
		
		dbSelectArea("ROTEI")
		dbskip()
		
	enddo
	
endif



if mv_par14 == 1
	
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importacao do clientes visitados e atendidos   ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	dbSelectArea("CVIAT")
	dbgotop()
	do while ! eof ()
		
		_data := Ctod(Right(CVIAT->CVIAT01,02)+"/"+Subst(CVIAT->CVIAT01,05,02)+"/"+Left(CVIAT->CVIAT01,04))
		dbselectarea("SZX")
		dbsetorder(1)
		if dbseek(xFilial("SZX") + _cVendedor + dtos(_data) )
			reclock("SZX", .f. )
		else
			reclock("SZX", .t. )
		endif
		szx -> zx_filial := xFilial("SZX")
		szx -> zx_vend   := _cVendedor
		szx -> zx_data   := _data
		szx -> zx_clivis := szx -> zx_clivis + CVIAT->CVIAT02
		szx -> zx_cliate := szx -> zx_cliate + CVIAT->CVIAT03
		msunlock("SZX")
		
		dbSelectArea("CVIAT")
		dbskip()
		
	enddo
	
endif               


	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Importacao dos Resultados das pesquisas        ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
if mv_par15 == 1	
	dbSelectArea("PQRES")
	dbGoTop()
	While ! EOF()
  		If RecLock("ZZJ",.T.)  			
  			ZZJ->ZZJ_DTPESQ := PQRES->DTPESQ
  			ZZJ->ZZJ_CODCLI := SubStr(PQRES->CODCLI,3,6)+'01'
			ZZJ->ZZJ_CDPESQ := PQRES->CDPESQ
			ZZJ->ZZJ_CDPERG := PQRES->CDPERG
			ZZJ->ZZJ_CDRESP := PQRES->CDRESP
			ZZJ->ZZJ_OBSRES := PQRES->OBSRES  				
  			MsUnlock()         

			//Alimenta e-mail na tabela auxiliar de clientes
			If PQRES->CDPERG = '081' .AND. !EMPTY(PQRES->OBSRES)  //Atualiza email do comodato

				_sCodCli := SubStr(PQRES->CODCLI,3,6)
				_sLojaCli:= '01'

				DbSelectArea("PA1")
				DbSetOrder(1)
				If DbSeek(Xfilial("ZZJ") + _sCodCli + _sLojaCli)
					Reclock("PA1",.F.)
					PA1->PA1_EMAILC := ALLTRIM(PQRES->OBSRES)
					PA1->PA1_DATAE  := PQRES->DTPESQ
				Else
					Reclock("PA1",.T.)
					PA1->PA1_FILIAL := Xfilial("ZZJ")
					PA1->PA1_COD    := _sCodCli
					PA1->PA1_LOJA   := _sLojaCli
					PA1->PA1_EMAILC := ALLTRIM(PQRES->OBSRES)
					PA1->PA1_DATAE  := PQRES->DTPESQ
					
					// DWT Luciano Souza - 20230110
					If PA1->(FieldPos("PA1_ROTINA")) > 0

						PA1->PA1_ROTINA := ProcName()
					EndIf
					PA1->PA1_CADOK  := "S"
				EndIf

				MsUnlock()
				PA1->(DbCloseArea())

			ENDIF

			//Alimenta e-mail na tabela auxiliar de clientes
			If PQRES->CDPERG = '071' .AND. !EMPTY(PQRES->OBSRES)  //Atualiza email do comodato

				_sCodCli := SubStr(PQRES->CODCLI,3,6)
				_sLojaCli:= '01'

				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(Xfilial("ZZJ") + _sCodCli + _sLojaCli)
					Reclock("SA1",.F.)
					SA1->A1_EMAIL := ALLTRIM(PQRES->OBSRES)
					MsUnlock()
				ENDIF
				
			EndIf

  		EndIf  			
		  
		dbSelectArea("PQRES")
		dbSkip()

	EndDo  		
endif  


//20180320 - ImportaÁ„o da geolocalizaÁ„o no cadastro de clientes
if mv_par17 == 1	
	dbSelectArea("GEO")
	dbGoTop()
	While ! EOF()
		DbSelectArea("SA1")
		If DbSeek(xFilial("SA1")+Substr(GEO->CODCLI,3,6))
			If (Empty(SA1->A1_LATIVEN) .AND. Empty(SA1->A1_LONGVEN))
			/*If (Empty(SA1->A1_LATIVEN) .OR. Empty(SA1->A1_LONGVEN)) - 20180503 - Ajuste tempor·rio para reimportar os clientes que estavam com a rota errada.
				While Left(GEO->GEOLAT,1) == "0" 
					Reclock("GEO", .F.)
					GEO->GEOLAT := SubStr(GEO->GEOLAT,2,10) + "0"
					MsUnlock()
				EndDo
				While Left(GEO->GEOLON,1) == "0" 
					Reclock("GEO", .F.)
					GEO->GEOLON := SubStr(GEO->GEOLON,2,10) + "0"
					MsUnlock()
				EndDo */		
		  		If RecLock("SA1",.F.)  			
		  			SA1->A1_LATIVEN := Val(StrTran(GEO->GEOLAT,",","."))
		  			SA1->A1_LONGVEN := Val(StrTran(GEO->GEOLON,",","."))			
		  			MsUnlock()                        				
		  		EndIf
	  		EndIf
  		EndIf  			
  	dbSelectArea("GEO")
	dbSkip()
	EndDo  		
endif  		

//20190625
//If !lBat //20181009
msginfo("Importacao concluida!","Aviso")
//EndIf

Return .T.



***********************
Static Function Rel_Ped
***********************

cString :="TMP"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="pedidos gerados pelo PALMTOP"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Pedidos PalmTop"
wnrel   :="REL_PED"+_cVendedor
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return



***************************
Static Function RptDetail()
***************************

SetRegua(LastRec())

_cArq:= StrTran("\relato\faturamento\"+Alltrim(MV_PAR01)+"_"+Alltrim(MV_PAR02)+"_"+DtoS(dDataBase)+Time()+".txt", ":", "")

_nHandle:= FCREATE(_cArq)
If _nHandle == -1
	Alert("Erro ao criar arquivo - ferror " + Str(Ferror()))
EndIf

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1
_nCli := 0
_nCliB := 0

li := 60
DbSelectArea("TMP")
DbGoTop()

_cPedIni := TMP->P01

Do While !Eof()
	If li>55
		li := 2
		@ li, 000 PSAY Replicate("*",80)
		FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle, ""+Chr(13)+Chr(10))
		@ li, 000 PSAY "* PEDIDO  C L I E N T E"+Space(56)+"*"
		FWrite(_nHandle, "* PEDIDO  C L I E N T E"+Space(56)+"*"+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle, ""+Space(56)+"*"+Chr(13)+Chr(10))
		@ li, 000 PSAY Replicate("*",80)
		FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle, ""+Chr(13)+Chr(10))
		@ li, 002 PSAY "R O T A :  " + _cVendedor + "               DATA IMPORTACAO : "+ DTOC(DATE())
		FWrite(_nHandle, "R O T A :  " + _cVendedor+ "               DATA IMPORTACAO : "+ DTOC(DATE())+Chr(13)+Chr(10))
		li := li + 2
	Endif
	//20180403
	If !Empty(TMP->P01)
		
		If TMP->P05 = 'S'
			@ li, 002 PSAY ALLTRIM(TMP->P01) + " (B)"
		Else
			@ li, 002 PSAY TMP->P01
		Endif
			 
		@ li, 013/*010*/ PSAY TMP->P02
		@ li, 020/*017*/ PSAY TMP->P03
		@ li, 023/*020*/ PSAY Substr(TMP->P04,1,35)
		@ Li, 060/*057*/ Psay Left(Posicione("SA1",1,xFilial("SA1")+TMP->P02+TMP->P03,"A1_MUN"),15)
		@ li, 075/*072*/ psay TMP->P06
		FWrite(_nHandle,  cValToChar(TMP->P01)+Space(5)+cValToChar(TMP->P02)+Space(5)+cValToChar(TMP->P03)+Space(5)+Substr(TMP->P04,1,39)+Space(5)+Left(Posicione("SA1",1,xFilial("SA1")+TMP->P02+TMP->P03,"A1_MUN"),15)+Space(5)+cValToChar(TMP->P06)+Space(5)+Chr(13)+Chr(10))
	Else
		If !Empty(TMP->P02)
			LI := LI + 1
			FWrite(_nHandle,  ""+Chr(13)+Chr(10))
			@ li, 001 PSAY TMP->P02
			@ li, 008 PSAY TMP->P08
			FWrite(_nHandle, cValToChar(TMP->P02)+SPace(5)+cValToChar(TMP->P08)+Chr(13)+Chr(10))
		EndIf
		If !Empty(TMP->P09)
			LI := LI + 1
			FWrite(_nHandle,  ""+Chr(13)+Chr(10))
			@ li, 008 PSAY TMP->P09
			FWrite(_nHandle, cValToChar(TMP->P09)+Chr(13)+Chr(10))
		EndIf
	EndIf
	li := li + 1
	FWrite(_nHandle,  ""+Chr(13)+Chr(10))
	
	//_nCli := _nCli + 1
	If TMP->P05 = 'S'
		_nCliB := _nCliB + 1
	Else
		_nCli := _nCli + 1
	Endif
	
	_cPedFim := TMP->P01 
	DbSelectArea("TMP")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."
FWrite(_nHandle,  "."+Chr(13)+Chr(10))

nInit := 1

If Len(aPedRej) > 0
	li := li + 1
	FWrite(_nHandle,  ""+Chr(13)+Chr(10))
	@ li,000 pSay "Pedidos recusados por motivo de pagamento "
	FWrite(_nHandle,  "Pedidos recusados por motivo de pagamento "+Chr(13)+Chr(10))
	li := li + 1
	FWrite(_nHandle,  ""+Chr(13)+Chr(10))
	For nInit := 1  to Len(aPedRej)
		@ li, 010 PSAY aPedRej[nInit][1]
		@ li, 017 PSAY aPedRej[nInit][2]
		@ li, 040 PSAY aPedRej[nInit][3] Picture "@E 999,999"
		@ li, 050 PSAY aPedRej[nInit][4] Picture "@E 999,999,999.99"
		FWrite(_nHandle, cValToChar(aPedRej[nInit][1])+Space(5)+cValToChar(aPedRej[nInit][2])+Space(5)+Transform(aPedRej[nInit][3], "@E 999,999")+Space(5)+Transform(aPedRej[nInit][4], "@E 999,999,999.99")+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle,  ""+Chr(13)+Chr(10))
	Next
Endif
li++
FWrite(_nHandle,  ""+Chr(13)+Chr(10))
@ li, 000 psay "Total de pedidos ---------------> " + transform(_nCli , "@E 99999" ) +Chr(13)+Chr(10)
FWrite(_nHandle,  "Total de pedidos ---------------> " + transform(_nCli , "@E 99999" )+Chr(13)+Chr(10))

li++

FWrite(_nHandle,  ""+Chr(13)+Chr(10))
@ li, 000 psay "Total de pedidos Bonificados---------------> " + transform(_nCliB , "@E 99999" ) +Chr(13)+Chr(10)
FWrite(_nHandle,  "Total de pedidos Bonificados ---------------> " + transform(_nCliB , "@E 99999" )+Chr(13)+Chr(10))


//20131219
	li++
    li++

//20140113 - Inclus„o de subtotais por cidade******************************************************************	
	
	@ li, 45 pSay '------------- VOLUMES -------------'
	li++
	//****************QNT. DE PEDIDOS LIBERADOS******************
	
	@ li, 00 pSay 'Cidade'
	@ li, 30 pSay 'Qtd.Ped.'
	@ li, 40 pSay 'Total  Impulse  Take_Home  Scooping'
	//@ li, 40 pSay   'Impulse  Take_Home  Scooping  Total'
	li++
	@ li, 00 pSay '___________________________________________________________________________'
	li++
	li++  
	
	cQuery2:= " SELECT A1.A1_MUN, A1_EST,COUNT(DISTINCT C5_NUM)  AS PEDIDOS, SUM (C6_QTDVEN) AS VOLUME   "
	cQuery2+= " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SC5") + " C5, " + RetSqlName("SC6") + " C6 "
	cQuery2+= " WHERE  A1.A1_COD = C5.C5_CLIENTE "
	cQuery2+= " AND A1.A1_LOJA = C5.C5_LOJACLI "
	cQuery2+= " AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
	cQuery2+= " AND C5.C5_FILIAL = '"+xFilial("SC5")+"'"
	cQuery2+= " AND C6.C6_FILIAL = '"+xFilial("SC6")+"'"
	cQuery2+= " AND A1.D_E_L_E_T_ =' ' "
	cQuery2+= " AND C5.D_E_L_E_T_ =' ' "
	cQuery2+= " AND C6.D_E_L_E_T_ =' ' "
	cQuery2+= " AND C6.C6_NUM=C5.C5_NUM "
	cQuery2+= " AND C6.C6_CLI = C5.C5_CLIENTE "
	cQuery2+= " AND C6.C6_LOJA =C5.C5_LOJACLI " 
	cQuery2+= " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
	cQuery2+= " GROUP BY A1.A1_MUN, A1_EST "
	cQuery2+= " ORDER BY  A1.A1_MUN "
	PEDIDOS = U_Qry2Array(cQuery2)

	 _total := 0
	//VARIAVEIS DOS TOTAIS RODAPE 
	nImpulseTot	:=0
	n_Take		:=0
	nTotGer		:=0
	nScooping	:=0
	nPed			:=0
	
	For i:=1 to len(PEDIDOS)
	   If li>55
		li := 2
		@ li, 000 PSAY Replicate("*",80)
		FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle, ""+Chr(13)+Chr(10))
		@ li, 000 PSAY "* PEDIDO  C L I E N T E"+Space(56)+"*"
		FWrite(_nHandle, "* PEDIDO  C L I E N T E"+Space(56)+"*"+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle, ""+Space(56)+"*"+Chr(13)+Chr(10))
		@ li, 000 PSAY Replicate("*",80)
		FWrite(_nHandle, Replicate("*",80)+Chr(13)+Chr(10))
		li := li + 1
		FWrite(_nHandle, ""+Chr(13)+Chr(10))
		@ li, 002 PSAY "R O T A :  " + _cVendedor
		FWrite(_nHandle, "R O T A :  " + _cVendedor+Chr(13)+Chr(10))
		li := li + 2
	   Endif
	
	  	@ li,00 pSay AllTrim(PEDIDOS[i,1]) + ' - ' +AllTrim(PEDIDOS[i,2])                                               	
		@ li,30 pSay PEDIDOS[i,3]

		nPed:= nPed + PEDIDOS[i,3]    
		
		_nTotal := 0
		
	//TMP5 = Impulse
	cQuery3 := "SELECT SUM(C6_QTDVEN) AS C6_QTDVEN "
	cQuery3 += "FROM SA1010 A1,SC6010 C6, SC5010 C5, SB1010 B1 "
	cQuery3 += "WHERE A1.D_E_L_E_T_ = '' "
	cQuery3 += "AND C6.D_E_L_E_T_ = '' "
	cQuery3 += "AND C5.D_E_L_E_T_ = '' "
	cQuery3 += "AND B1.D_E_L_E_T_ = '' " 
	cQuery3 += "AND C5.C5_FILIAL = '00' "
	cQuery3 += "AND C6.C6_FILIAL = '00' " 
	cQuery3 += "AND B1_COD=C6_PRODUTO "
	cQuery3 += "AND C6.C6_NUM=C5.C5_NUM  "
	cQuery3 += "AND C6.C6_CLI = C5.C5_CLIENTE " 
	cQuery3 += "AND C6.C6_LOJA =C5.C5_LOJACLI "
	cQuery3 += "AND A1_COD = C6_CLI  "
	cQuery3 += "AND A1_LOJA = C6_LOJA "
	cQuery3 += "AND A1_MUN = '" + PEDIDOS[i,1] + "' "
	cQuery3 += "AND B1_GRUPO = '0001' "
	cQuery3 += " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
	cQuery3 += "GROUP BY A1.A1_MUN, A1_EST "

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery3),"TMP5",.f.,.f.)
			
		
	//TMP6 - Take Home
	cQuery4 := "SELECT SUM(C6_QTDVEN) AS C6_QTDVEN "
	cQuery4 += "FROM SA1010 A1, SC6010 C6,SC5010 C5, SB1010 B1 "
	cQuery4 += "WHERE A1.D_E_L_E_T_ = '' "
	cQuery4 += "AND C6.D_E_L_E_T_ = '' "
	cQuery4 += "AND C5.D_E_L_E_T_ = '' "
	cQuery4 += "AND B1.D_E_L_E_T_ = '' " 
	cQuery4 += "AND C5.C5_FILIAL = '00' "
	cQuery4 += "AND C6.C6_FILIAL = '00' " 
	cQuery4 += "AND B1_COD=C6_PRODUTO "
	cQuery4 += "AND C6.C6_NUM=C5.C5_NUM  "
	cQuery4 += "AND C6.C6_CLI = C5.C5_CLIENTE " 
	cQuery4 += "AND C6.C6_LOJA =C5.C5_LOJACLI "
	cQuery4 += "AND A1_COD = C6_CLI  "
	cQuery4 += "AND A1_LOJA = C6_LOJA "
	cQuery4 += "AND A1_MUN = '" + PEDIDOS[i,1] + "' "
	cQuery4 += "AND B1_GRUPO = '0002' " 
	cQuery4 += " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
	cQuery4 += "GROUP BY A1.A1_MUN, A1_EST "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery4),"TMP6",.f.,.f.)
		
	
		
	//TMP6 - Scooping
	cQuery5 := "SELECT SUM(C6_QTDVEN) AS C6_QTDVEN "
	cQuery5 += "FROM SA1010 A1, SC6010 C6,SC5010 C5, SB1010 B1 "
	cQuery5 += "WHERE A1.D_E_L_E_T_ = '' "
	cQuery5 += "AND C6.D_E_L_E_T_ = '' "
	cQuery5 += "AND C5.D_E_L_E_T_ = '' "
	cQuery5 += "AND B1.D_E_L_E_T_ = '' " 
	cQuery5 += "AND C5.C5_FILIAL = '00' "
	cQuery5 += "AND C6.C6_FILIAL = '00' " 
	cQuery5 += "AND B1_COD=C6_PRODUTO "
	cQuery5 += "AND C6.C6_NUM=C5.C5_NUM  "
	cQuery5 += "AND C6.C6_CLI = C5.C5_CLIENTE " 
	cQuery5 += "AND C6.C6_LOJA =C5.C5_LOJACLI "
	cQuery5 += "AND A1_COD = C6_CLI  "
	cQuery5 += "AND A1_LOJA = C6_LOJA "
	cQuery5 += "AND A1_MUN = '" + PEDIDOS[i,1] + "' "
	cQuery5 += "AND B1_GRUPO = '0003' " 
	cQuery5 += " AND ((C5.C5_NUM BETWEEN '"+ _cPedIni +"' AND '"+_cPedFim+"')OR (C5.C5_NUM BETWEEN '"+_cPedIni+"' AND '"+_cPedFim+"')) "
	cQuery5 += "GROUP BY A1.A1_MUN, A1_EST "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery5),"TMP7",.f.,.f.)
      nTMP5:=0
      nTMP6:=0
      nTMP7:=0
		IF TMP5->C6_QTDVEN > 0
			nTMP5:=TMP5->C6_QTDVEN
		ELSE
			nTMP5:= 0
		endif
		nImpulseTot:= nImpulseTot+TMP5->C6_QTDVEN
		_nTotal += TMP5->C6_QTDVEN 

		IF TMP6->C6_QTDVEN > 0
			nTMP6:=TMP6->C6_QTDVEN
		ELSE
			nTMP6:=0
		endif
		n_Take:= n_Take+TMP6->C6_QTDVEN
		_nTotal += TMP6->C6_QTDVEN

		
		IF TMP7->C6_QTDVEN > 0
			nTMP7:=TMP7->C6_QTDVEN
		ELSE
			nTMP7:=0
		endif
		
		nScooping := nScooping+TMP7->C6_QTDVEN
		_nTotal += TMP7->C6_QTDVEN
		
		if _nTotal <= 0
			_nTotal := 1
		endif
		

		@ li,40 pSay _nTotal
		@ li,50 pSay nTMP5
		@ li,60 pSay nTMP6
		@ li,70 pSay nTMP7

		nTotGer := nTotGer+_nTotal
		
		dbselectarea("TMP5")
		dbclosearea()
		dbselectarea("TMP6")
		dbclosearea()
		dbselectarea("TMP7")
		dbclosearea()
		
		_total += _nTotal
		
		li++	
	Next

	
	@ li++
	@ li, 00 pSay '__________________________________________________________________________'
	li++ 
	
	// TOTAIS GERAIS
	@ li, 00 pSay 'TOTAIS:'
	@ li, 30 psay nPed  
	@ li, 40 pSay nTotGer 
	@ li, 50 pSay nImpulseTot
	@ li, 60 pSay n_Take
	@ li, 70 pSay nScooping
	
//20140113 - Fim Inclus„o de subtotais por cidade******************************************************************	
   ////////////////////////////////////////
   
li:=60
//20131219 @ 00,00 psay "."
//20131219 FWrite(_nHandle,  ""+Chr(13)+Chr(10))

FClose(_nHandle)

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return





***********************
Static Function Rel_OS
***********************

cString :="CONS"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="ordens de servico para conservadoras gerados pelo PALMTOP"
cDesc3  :=""
Tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Ordens de Servico PalmTop"
NomeProg :="REL_OS"
lAbortPrint := .F.
nTipo   :=0
nLin    :=0
nTamNf  :=32

//wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)
//wnrel:=SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.F.)
wnrel:=SetPrint(cString,NomeProg,"",@titulo,cDesc1, cDesc2, cDesc3,.F.,.F.,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail1()})
Return


***************************
Static Function RptDetail1()
***************************

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea("CONS")
DbGoTop()

Do While !Eof()
	
	If li>55
		li := 2
		@ li, 000 PSAY Replicate("*",82)
		li := li + 1
		@ li, 000 PSAY PADR("* ROTA "+MV_PAR01,81)+"*"				
		li := li + 1		
		@ li, 000 PSAY Replicate("*",82)
		li := li + 1
		@ li, 000 PSAY "* ORD SERVICO   CLIENTE      NOME DO CLIENTE                    DATA ABERTURA OS *"
		li := li + 1
		@ li, 000 PSAY Replicate("*",82)
		li := li + 2
	Endif
	
	_cNomCli:=""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+Substr(CONS->CONS01,03,06))
	_cNomcli := SA1->A1_NOME
	
	@ li, 003 PSAY CONS->CONS32
	@ li, 016 PSAY Substr(CONS->CONS01,03,06)
	@ li, 029 PSAY left(_cNomCli,35)
	@ li, 069 PSAY Ctod(Right(CONS->CONS03,02)+"/"+Subst(CONS->CONS03,05,02)+"/"+Left(CONS->CONS03,04))
	li:=li+1
	
	_cObserva := iif(CONS->CONS04 == 'S','As tampas grudam/nao abrem  |' ,'')
	_cObserva += iif(CONS->CONS05 == 'S','Lampada VEK vitrine  |' ,'')
	_cObserva += iif(CONS->CONS06 == 'S','Lampada VEK luminoso  |' ,'')
	_cObserva += iif(CONS->CONS07 == 'S','Lampada Backlight  |' ,'')
	_cObserva += iif(CONS->CONS08 == 'S','Rodizios  |' ,'')
	_cObserva += iif(CONS->CONS09 == 'S','Moldura das tampas  |' ,'')
	_cObserva += iif(CONS->CONS10 == 'S','Puxador superior da tampa  |' ,'')
	_cObserva += iif(CONS->CONS11 == 'S','Puxador inferior da tampa  |' ,'')
	_cObserva += iif(CONS->CONS12 == 'S','Barulho no equipamento  |' ,'')
	_cObserva += iif(CONS->CONS13 == 'S','Gela muito  |' ,'')
	_cObserva += iif(CONS->CONS14 == 'S','Gela pouco  |' ,'')
	_cObserva += iif(CONS->CONS15 == 'S','Interruptor da lampada  |' ,'')
	_cObserva += iif(CONS->CONS16 == 'S','Cabo de forca  |' ,'')
	_cObserva += iif(CONS->CONS17 == 'S','Degelo bloqueado  |' ,'')
	_cObserva += iif(CONS->CONS18 == 'S','Gelo no gabinete  |' ,'')
	_cObserva += iif(CONS->CONS19 == 'S','Flecha  |' ,'')
	_cObserva += iif(CONS->CONS10 == 'S','Vazamento de agua  |' ,'')
	_cObserva += iif(CONS->CONS21 == 'S','Grade do motor  |' ,'')
	_cObserva += iif(CONS->CONS22 == 'S','Fechadura das tampas  |' ,'')
	_cObserva += iif(CONS->CONS23 == 'S','Adesivar  |' ,'')
	_cObserva += iif(CONS->CONS24 == 'S','Revisao Preventiva |', '')
	_cObserva += iif(CONS->CONS25 == 'S','Esticador de tampa  |' ,'')
	_cObserva += iif(CONS->CONS26 == 'S','Gaxeta  |' ,'')
	_cObserva += iif(CONS->CONS27 == 'S','Acrilico do Backlight  |' ,'')
	_cObserva += iif(CONS->CONS28 == 'S','Moldura Gabinete Superior  |' ,'')
	_cObserva += iif(CONS->CONS29 == 'S','Lateral do Backlight  |' ,'')
	_cObserva += CONS->CONS30  + chr(13) + chr(10)
	
	@ li, 003 psay "Problemas: " + _cObserva
	li++
	
	DbSelectArea("CONS")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥Rel_INDE  ∫Autor  ≥Jose Vergani        ∫ Data ≥  07/10/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Funcao que imprime relatorio das indenizaÁıes importadas    ∫±±
±±∫          ≥                                                            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Rel_IND()

Private cString  :="INDP"
Private cDesc1   :="Este programa tem como objetivo, Imprimir o relatorio das "
Private cDesc2   :="indenizacoes importadas do palm"
Private cDesc3   :=""
Private tamanho  :="M"
Private aReturn  :={"Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
Private aLinha   :={}
Private nLastKey :=0
Private cPerg    :=""
Private titulo   :="Indenizacoes a pagar"
Private wnrel    :="REL_INDE"
Private nTipo    :=0
Private nLin     :=0
Private nTamNf   :=32
Private nomeprog := "REL_INDE"

//                  10        20        30        40        50        60        70        80        90       100       110       
//          0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
Cabec1  := "Indeniz. Cliente                                             Dt.Ped.   Motivo                                   Rota   "
Cabec2  := ""

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDtInd()})

Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao de impressao                                                    ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function RptDtInd()

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea("INDP")
DbGoTop()
Do While !Eof()
	
	If li>55
	   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	_cNomCli := ""
	_cVenCli := ""
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+Substr(INDP->INDP01,03,06))
	   _cNomcli := SA1->A1_NOME
	   _cVenCli := SA1->A1_VEND
	EndIf
	
	@ li,000 PSAY INDP->INDP12
	@ li,009 PSAY Substr(INDP->INDP01,03,06)+"-"+ALLTRIM(_cNomCli)
	@ li,061 PSAY DTOC(STOD(INDP->INDP03))
	@ li,071 PSAY ALLTRIM(fBuscaCpo("SZ4",1,xFilial("SZ4")+INDP->INDP11,"Z4_DESCRI"))
	@ li,113 PSAY _cVenCli
	li:=li+1
	
	DbSelectArea("INDP")
	DbSkip()
	
Enddo

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return





*************************
Static Function Rel_MVCON()
*************************

cString :="MOCON"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="movimentacoes das conservadoras importadas do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Movimentacoes das conservadoras"
wnrel   :="REL_MVCON"
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptMvCon()})

Return




/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥DV_MPALM  ∫Autor  ≥Microsiga           ∫ Data ≥  07/06/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function RptMvCon()

SetRegua(LastRec())

nTipo := 15 //IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

li := 60
DbSelectArea("MOCON")
DbGoTop()

//@ 001, 000 PSAY Chr(27)+"0"                    // 1/8 Matricial ( 1/6 = chr(27)+"2"
//@ 001, 000 PSAY Chr(15)                        // Compressao de Impressao

Do While !Eof()
	
	If li>55
		li := 1
		@ li, 000 PSAY "- MOVIMENTACAO DAS CONSERVADORAS -"
		li := li + 1
		@ li, 000 PSAY Replicate("*",82)
		li := li + 1
		@ li, 000 PSAY padr("* ROTA "+MV_PAR01,81)+'*'
		li := li + 1
		@ li, 000 PSAY Replicate("*",82)
		li := li + 1                                                                                        
//		                          1         2         3         4         5         6         7         8         9         
//		                01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		@ li, 000 PSAY "* CLIENTE   NOME DO CLIENTE                             NUMERO    DATA IMPORTACAO *"
		li := li + 1
		@ li, 000 PSAY Replicate("*",82)
		li := li + 2
	Endif
	
	_cNomCli:=""
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+Substr(MOCON->MOCON01,03,06))
	_cNomcli := SA1->A1_NOME
	
	@ li, 002 PSAY Substr(MOCON->MOCON01,03,06)
	@ li, 012 PSAY left(_cNomCli,40)
	@ li, 056 PSAY MOCON->MOCON42
	@ li, 066 PSAY DDATABASE
	li:=li+1
	
	DbSelectArea("MOCON")
	DbSkip()
	
Enddo

//@ li, 00 PSAY "."

//li:=60
//@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)




//


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥DV_MPALM  ∫Autor  ≥Microsiga           ∫ Data ≥  07/06/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function Rel_PROSP()

cString :="CLIN"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="prospects importados do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Prospects"
wnrel   :="REL_PROSP"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptMvPros()})

Return





*************************
Static Function Rel_CONCO
*************************

cString :="CLI"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="clientes exclusivos da concorrencia, alteados, convertidos importados do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Exclus Concorrencia, Alterados ou Convertidos"
wnrel   :="REL_CONCO"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptMvCONC()})

Return




***************************
Static Function RptMvCONC()
***************************

SetRegua(LastRec())
 
tamanho:= "P"
nTipo  := IIF(aReturn[4]==1,15,18)
li     := 0
m_pag  := 1

cabec1 := "* RAZAO SOCIAL                                                                      *"
cabec2 := ""

li := 60
DbSelectArea("CLI")
DbGoTop()

Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	@ li, 001 PSAY CLI->CLI01
	@ li, 003 psay CLI->CLI03
	li:=li+1
	
	DbSelectArea("CLI")
	DbSkip()
	
Enddo

li++
@ li, 000 psay " Legenda "
li++
@ li, 000 psay " (C) Concorrencia "
li++
@ li, 000 psay " (A) Alterado"
li++
@ li, 000 psay " (K) Concorrente convertido para Kibon"
li++

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)


***************************
Static Function RptMvPros()
***************************

SetRegua(LastRec())

tamanho:= "M"
nTipo  := IIF(aReturn[4]==1,15,18)
li     := 0
m_pag  := 1

cabec1 := "*   RAZAO SOCIAL DO PROSPECT                            CNPJ                    INSCRICAO              DT.IMPORT. *               "
cabec2 := ""

li := 60
DbSelectArea("CLIN")
DbGoTop()

Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	@ li, 000 PSAY "("+CLIN->CLIN01+") " + "("+SUBSTR(CLIN->CLIN02,3,6)+") " + CLIN->CLIN03
	@ li, 054 PSAY CLIN->CLIN12
	@ li, 078 PSAY CLIN->CLIN11
	@ li, 102 PSAY DDATABASE
	li:=li+1
	
	DbSelectArea("CLIN")
	DbSkip()
	
Enddo

li++
@ li, 000 psay " Legenda "
li++
@ li, 000 psay " (N) Prospectado  "
li++
@ li, 000 psay " (A) Cliente Alterado ja cadastrado"
li++
@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

DbSelectArea("CLIN")
USE

Return(.T.)


//


***************************
Static Function RptFRote()
***************************

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "* CODIGO  NOME DO CLIENTE                  MOTIVO DO NAO ATENDIMENTO"
cabec2 := ""

li := 60
DbSelectArea("ATEN")
DbGoTop()

Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	@ li, 002 PSAY SubStr(ATEN->ATEN01,3,6)
	@ li, 010 PSAY LEFT(posicione("SA1",1,xFilial("SA1") + SubStr(ATEN->ATEN01,3,6), "A1_NOME" ) , 30 )
	@ li, 042 PSAY LEFT(ATEN->ATEN04 , 38)
	li:=li+1
	@ li, 011 psay LEFT(posicione("SA1",1,xFilial("SA1") + SubStr(ATEN->ATEN01,3,6), "A1_MUN" ) , 30 )
	li:=li+1
	
	DbSelectArea("ATEN")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)



//
***************************
Static Function RptFProd()
***************************

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "CODIGO     DESCRICAO DO PRODUTO              QPALM    QEST     QPC  QVEN    QTNF"
cabec2 := "Periodo p/nf de venda: " + SUBSTR(DTOS(_D1),7,2) + "/" + SUBSTR(DTOS(_D1),5,2) + "/" + SUBSTR(DTOS(_D1),3,2) +;
                        " ate "  + SUBSTR(DTOS(_D2),7,2) + "/" + SUBSTR(DTOS(_D2),5,2) + "/" + SUBSTR(DTOS(_D2),3,2) 
li := 60
DbSelectArea("_TRB")
DbGoTop()
Do While !Eof()
	
	If li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	@ li, 000 psay _trb -> trb_codpro   picture "@!"
	@ li, 012 PSAY substr(_trb -> trb_descri,1,28)   picture "@!"
	@ li, 041 PSAY _trb -> trb_qtdisp   picture "@E 999,999.99"
	@ li, 052 PSAY _trb -> trb_qest   picture "@E 999,999"
	@ li, 060 PSAY _trb -> trb_qpedc   picture "@E 999,999"
	@ li, 067 PSAY _trb -> trb_qvend   picture "@E 99,999"
	@ li, 073 PSAY _trb -> trb_qnota   picture "@E 9999,999"
	li++
	
	DbSelectArea("_TRB")
	DbSkip()
	
Enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()


Return(.T.)


//

***************************
Static Function RptFCons()
***************************

SetRegua(LastRec())

nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

cabec1 := "SIT  CODIGO  NOME DO CLIENTE              ATIVO     MARCA      MODELO                            "
cabec2 := ""

li := 60
dbselectarea("INCON")
dbgotop()

do while ! eof()
	
	if li >= 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
	
	_cDesMod := ""
	dbselectarea("SX5")
	dbsetorder(1)
	if dbseek(xFilial("SX5") + "ZC" + incon -> incon06 )
		_cDesMod := sx5 -> x5_descri
	endif
	dbselectarea("INCON")
	
	if incon -> incon07 == "S"
		@ li, 000 psay "ERR"
	else
		@ li, 000 psay "OK"
	endif
	
	@ li, 005 psay substr(incon -> incon01,3,6)
	@ li, 013 psay left(posicione("SA1",1,xFilial("SA1")+Substr(INCON->INCON01,03,06), "A1_NOME"),25)
	@ li, 042 psay incon -> incon02
	@ li, 052 psay left( posicione("ST7",1,xFilial("ST7") + incon -> incon05, "T7_NOME") , 10 )
	@ li, 064 psay _cDesMod
	if incon -> incon07 == "S"
		li++
		@ li, 005 psay "INCONSISTENCIA(S): " + incon -> incon09
		if ! empty( incon -> incon04 )
			li++
			@ li, 005 psay "OBSERVACAO GERAL : " + left( incon -> incon04, 100)
		endif
	endif
	
	li:=li+1
	
	dbselectarea("INCON")
	dbskip()
	
enddo

@ li, 00 PSAY "."

li:=60
@ 00,00 psay "."

//eject
Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return(.T.)


//


*************************
Static Function Rel_FROTE
*************************

cString :="ATEN"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio dos "
cDesc2  :="atendimentos fora do roteiro importados do palm"
cDesc3  :=""
tamanho :="P"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Atendimentos fora do roteiro"
wnrel   :="REL_FROTE"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFRote()})

Return



//

*************************
Static Function Rel_INCON
*************************

cString :="INCON"
cDesc1  :="Este programa tem como objetivo, Imprimir o relatorio das "
cDesc2  :="inconsistencias das conservadoras importadas do palm"
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
aLinha  :={ }
nLastKey:=0
cPerg   :=Padr("KD1703",Len(SX1->X1_GRUPO))
titulo  :="Inconsistencias das Conservadoras - "+"Rota: "+alltrim(_cVendedor)
wnrel   :="REL_INCON"
nomeprog:= wnrel
nTipo   :=0
nLin    :=0
nTamNf  :=32

wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptFCons()})

Return

**************************
Static Function DelTabVen
**************************

if mv_par03==1
	ProcRegua(5)
	DbSelectArea("PED")
	DbCloseArea()
	Ferase(cPed+".DBF")
	Ferase(cPed+".IDX")
	IncProc()
	
	DbSelectArea("ITEM")
	DbCloseArea()
	Ferase(cItem+".DBF")
	Ferase(cItem+".IDX")
	IncProc()
	
	DbSelectArea("TMP")
	DbCloseArea()
	Ferase(cArq+".DBF")
	IncProc()
	
endif

if mv_par04==1
	DbSelectArea("MENS")
	DbCloseArea()
	Ferase(cMens+".DBF")
	Ferase(cMens+".IDX")
	IncProc()
	//dbselectarea("_TRB")
	//dbclosearea()
	//Ferase(cArqTRB+".DBF")
endif

if mv_par05==1
	DbSelectArea("MOTI")
	DbCloseArea()
	Ferase(cMoti+".DBF")
	Ferase(cMoti+".IDX")
	IncProc()
	
	DbSelectArea("ATEN")
	DbCloseArea()
	Ferase(cMotiF+".DBF")
	Ferase(cMotiF+".IDX")
	IncProc()
	
endif

if mv_par06==1
	DbSelectArea("CLI")
	DbCloseArea()
	Ferase(cCli+".DBF")
	Ferase(cCli+".IDX")
	IncProc()
	
	DbSelectArea("CLIN")
	DbCloseArea()
	Ferase(cCli+".DBF")
	Ferase(cCli+".IDX")
	IncProc()	
endif

if mv_par07==1
	DbSelectArea("INDP")
	DbCloseArea()
	Ferase(cIndP+".DBF")
	Ferase(cIndP+".IDX")
	IncProc()
	
	DbSelectArea("INDI")
	DbCloseArea()
	Ferase(cIndC+".DBF")
	Ferase(cIndC+".IDX")
	IncProc()
endif

if mv_par08==1
	DbSelectArea("CONS")
	DbCloseArea()
	Ferase(cOSc+".DBF")
	Ferase(cOSc+".IDX")
	IncProc()
endif

if mv_par09==1
	DbSelectArea("CLIAL")
	DbCloseArea()
	Ferase(cCoc+".DBF")
	Ferase(cCoc+".IDX")
	IncProc()
   // 
	DbSelectArea("CCLIP")
	DbCloseArea()
	Ferase(cCoc+".DBF")
	Ferase(cCoc+".IDX")
	IncProc()
endif

if mv_par11==1
	DbSelectArea("INCON")
	DbCloseArea()
	Ferase(cInco+".DBF")
	Ferase(cInco+".IDX")
	IncProc()
endif

if mv_par12==1
	DbSelectArea("MOCON")
	DbCloseArea()
	Ferase(cMoco+".DBF")
	Ferase(cMoco+".IDX")
	IncProc()
endif

if mv_par13==1
	DbSelectArea("ROTEI")  //2013
	DbCloseArea()
	Ferase(cRote+".DBF")
	//Ferase(cRote+".IDX")
	IncProc()
endif

if mv_par14==1
	DbSelectArea("CVIAT")
	DbCloseArea()
	Ferase(cRote+".DBF")
	IncProc()
endif

// Pesquisas PQRESXXX
if mv_par15==1
	DbSelectArea("PQRES")
	DbCloseArea()
	Ferase(cPesq+".DBF")
	IncProc()
endif

// GeolocalizaÁ„o GEOXXX
if mv_par17==1
	DbSelectArea("GEO")
	DbCloseArea()
	Ferase(cGeo+".DBF")
	IncProc()
endif


return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ DV_ESUPE ≥ Autor ≥  Eleandro Casagrande  ≥ Data ≥  Mar/2004  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ R otina de exportacao dos dados do supervisor para o palm     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ DV_ESUPE                                                     ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
User Function DV_ESUPE()

_xFIM    := chr(13)+chr(10)

If !MsgBox("Exporta dados p/ Palm Supervisor ?","Aviso","YESNO")
	Return(.F.)
EndIf

cPerg1 := "DVEXSU"
VldExpSup()
IF Pergunte(cPerg1,.t.)
	
	_aCodSup := {}
	_aNomSup := {}
	
	VetSup()
	
	If empty(_aCodSup)
		MsgBox("Verifique supervisores selecionados nos parametros","ATENCAO!!!","STOP")
		Return
	EndIf
	
	MsAguarde({ |lEnd| ExpSuper() },"Aguarde","Processando...",.T.)
	
Endif


//ANALISAR
VetSup()

_cLinhaBat := 'SET COPYCMD=/Y ' + Chr( 13 ) + Chr( 10 )

For _nJ := 2 to len(_aCodSup)
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "SUPERV.TXT \EXPORTA\SUPERV\"   + _aCodSup[_nJ] + "SUPERV.TXT"   + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "CLIENTES.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "CLIENTES.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "VENDEDOR.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "VENDEDOR.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "CONSERV.TXT \EXPORTA\SUPERV\"  + _aCodSup[_nJ] + "CONSERV.TXT"  + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "TITULOS.TXT \EXPORTA\SUPERV\"  + _aCodSup[_nJ] + "TITULOS.TXT"  + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "LITRAGEM.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "LITRAGEM.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "CONDIC.TXT \EXPORTA\SUPERV\"   + _aCodSup[_nJ] + "CONDIC.TXT"   + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "CONTATOS.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "CONTATOS.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "MENSAGEM.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "MENSAGEM.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "GRUPOS.TXT \EXPORTA\SUPERV\"   + _aCodSup[_nJ] + "GRUPOS.TXT"   + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "PRODUTOS.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "PRODUTOS.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "VENDASEM.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "VENDASEM.TXT" + Chr( 13 ) + Chr( 10 )
	_cLinhaBat := _cLinhaBat + "COPY \EXPORTA\SUPERV\" + _aCodSup[1] + "CONTRATO.TXT \EXPORTA\SUPERV\" + _aCodSup[_nJ] + "CONTRATO.TXT" + Chr( 13 ) + Chr( 10 )
Next

For _nJ := 1 to len(_aCodSup)
	_cLinhaBat := _cLinhaBat + "PKZIP P:\" + _aCodSup[_nJ] +"REM.ZIP \EXPORTA\SUPERV\"+ _aCodSup[_nJ] +"*.TXT" + Chr( 13 ) + Chr( 10 )
Next

_cLinhaBat := _cLinhaBat + "CLS " + Chr( 13 ) + Chr( 10 )
_cLinhaBat := _cLinhaBat + "@ECHO Arquivos gerados com sucesso - Feche esta janela p/continuar o processo" + Chr( 13 ) + Chr( 10 )

MemoWrit( "ZIPASUP.BAT", _cLinhaBat )

WinExec( "ZIPASUP.BAT" )

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Cria Perguntas no SX1                                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _VldImpVen()
	
	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
   AADD(_aRegs,{cPerg, "01", "Codigo do vendedor           ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", "", ""})
   AADD(_aRegs,{cPerg, "02", "Sequencia Import             ?", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "03", "Importa pedidos              ?", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",   "mv_par03", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "04", "Importa mensagens            ?", "",    "",    "mv_ch4", "N", 01, 0,  0,     "C", "",   "mv_par04", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "05", "Importa Mot/N.Atend          ?", "",    "",    "mv_ch5", "N", 01, 0,  0,     "C", "",   "mv_par05", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "06", "Importa Cli Alterad          ?", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "07", "Importa Indenizacao          ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",   "mv_par07", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "08", "Importa OS Conserv           ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "09", "Importa Cli X Conc           ?", "",    "",    "mv_ch9", "N", 01, 0,  0,     "C", "",   "mv_par09", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "10", "Vlr Indeniz Liberad          ?", "",    "",    "mv_cha", "N", 05, 2,  0,     "G", "",   "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "11", "Importa Invent Cons.         ?", "",    "",    "mv_chb", "N", 01, 0,  0,     "C", "",   "mv_par11", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "12", "Importa Movim. Cons.         ?", "",    "",    "mv_chc", "N", 01, 0,  0,     "C", "",   "mv_par12", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "13", "Importa roteiros             ?", "",    "",    "mv_chd", "N", 01, 0,  0,     "C", "",   "mv_par13", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "14", "Importa Cli Vis/Ate          ?", "",    "",    "mv_che", "N", 01, 0,  0,     "C", "",   "mv_par14", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   
   //20140509 - importa resultados das pesquisas
   AADD(_aRegs,{cPerg, "15", "Importa Pesquisas            ?", "",    "",    "mv_chf", "N", 01, 0,  0,     "C", "",   "mv_par15", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "16", "Tipo Faturamento             ?", "",    "",    "mv_chg", "N", 01, 0,  1,     "C", "",   "mv_par16", "Venda",        "",           "",           "",   "",   "Venda Futura",        "",           "",           "",   "",   "Entr. Futura",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
   AADD(_aRegs,{cPerg, "17", "Importa localizaÁ„o clientes ?", "",    "",    "mv_chi", "N", 01, 0,  0,     "C", "",   "mv_par17", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    "", ""})
      

   DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)

Return

//----------------------------------------
// Item de venda normal do pedido de venda
//static function _ItemNorma(_cItens,_nPesBTot,_nPesLTot,_lPedComp,lBat)
static function _ItemNorma(_cItens,_nPesBTot,_nPesLTot,_lPedComp)

Local _aAreaQry := ""
Local cTmpAlias := ""
Local _sQuery   := ""
Local _cCf      := ""

//_cProduto := ITEM->ITEM02
_cProduto := PalmToProd(ITEM->ITEM02)
_nQuant   := Val(ITEM->ITEM03)/100
_nPrUnit  := 0.00
_nQtdDig  := _nQtdDig + _nQuant
_nQtdDisp := 0
_nQtdLib  := 0
_cCodAlm  := "01"
DbSelectArea("SB1")
DbSetOrder(1)   
DbSeek(xFilial("SB1")+_cProduto)
_cCodProd := SB1->B1_COD
If Empty(_cCodProd)
	msgAlert("N„o Encontrou produto " +ITEM->ITEM02)
Endif
_cNomProd := SB1->B1_DESC

If mv_par16 == 1
	_cTES := SB1->B1_TS
Elseif mv_par16 == 2 //venda futura
	_cTES := "591"
Elseif mv_par16 == 3 //entrega futura
	_cTES := "592"
Else
	_cTES := SB1->B1_TS
Endif

_cUm      := SB1->B1_UM
_cSegUnM  := SB1->B1_SEGUM

If SB1->B1_TIPCONV == "M"
	_nQtdSeg := ( _nQuant * SB1->B1_CONV ) 
Elseif SB1->B1_TIPCONV == "D"
	_nQtdSeg := ( _nQuant / SB1->B1_CONV ) 
else
	_nQtdSeg := 0
Endif
_nQtdLT   := _nQtdLT + _nQtdSeg


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica dados do tes                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DbSelectArea("SF4")
DbSetOrder(1)
If DbSeek(xFilial('SF4')+_cTES)
   _cCf := SF4->F4_CF
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica preco unitario na tabela preco  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+_cTabela+_cProduto)
	_nPrUnit := DA1->DA1_PRCVEN
endif

_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit,_cTES})

if _nDescont > 0
	_dpromoc := .t.
endif

//busca saldo disponivel do item 28/12/06 - Adelar
_aAreaQry := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SB2.B2_QATU "
_sQuery += "   FROM "+RetSqlName("SB2")+" SB2 "
_sQuery += "  WHERE SB2.D_E_L_E_T_ = '' "
_sQuery += "    AND SB2.B2_FILIAL  = '"+xFilial("SB2")+"' "
_sQuery += "    AND SB2.B2_COD = '"+_cCodProd+"' "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.f.,.f.)
If !(cTmpAlias)->(Eof())
   _nQtdDisp := (cTmpAlias)->B2_QATU
Else
   _nQtdDisp := 0
EndIf
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

If _nQtdDisp > 0
   If _nQuant > _nQtdDisp
	   _nQtdLib := _nQtdDisp
   Else
	   _nQtdLib := _nQuant
   EndIf
Else
   _nQtdLib := 0
EndIf

_aLinha := {}
aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		    	, NIL})
aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
aAdd(_aLinha, {'C6_UM'      , _cUm					   , NIL})
aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant				   , NIL})
//20190625
//If lBat //20181018 - Se a importaÁ„o for autom·tica coloca a quantidade total do pedido como liberada, justamente para bloquear o estoque
//	aAdd(_aLinha, {'C6_QTDLIB'  , _nQuant 		    	, NIL})
//Else
	aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib 		    	, NIL})
//EndIf
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_TES'     , _cTES				    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm 		    	, NIL})
aAdd(_aLinha, {'C6_CF'      , _cCf				    	, NIL})
aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			  	, NIL})
aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			    , NIL})
aAdd(_aLinha, {'C6_PEDCLI'  , ALLTRIM(PED->PED04)   , NIL})
If _lPedComp
aAdd(_aLinha, {'C6_ITEMPC'  , _cItens   , NIL})
aAdd(_aLinha, {'C6_NUMPCOM'  , ALLTRIM(PED->PED04)   , NIL})
Endif


aAdd(_aAutoSC6, aClone(_aLinha))

_nItens++
_nTotIte += (_nQuant * _nPrUnit)
_nTotVol += _nQuant

_nPesBTot += (SB1->B1_PESBRU * _nQuant)
_nPesLTot += (SB1->B1_PESO * _nQuant)

return(_cItens)



//-----------------------------------
// Item bonificado do pedido de venda
//Static Function _itembonif (_cItens, _cNumSC5,_nPesBTot,_nPesLTot, _aInfBon,_lPedComp,_nQtBonif, lBat)
Static Function _itembonif (_cItens, _cNumSC5,_nPesBTot,_nPesLTot, _aInfBon,_lPedComp,_nQtBonif)

Local _aAreaQry := ""
Local cTmpAlias := ""
Local _sQuery   := ""
Local _cCf      := ""
Local _nContr   := 0

//_cProduto := ITEM->ITEM02
_cProduto := PalmToProd(ITEM->ITEM02)


//_nQtBonif := Val(ITEM->ITEM04)/100
_nQuant   := _nQtBonif


_nPrUnit  := 0.00
_nQtdDig  := _nQtdDig + _nQuant
_nQtdDisp := 0
_nQtdLib  := 0
_cCodAlm  := "01"

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica dados do produto                ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+_cProduto)
_cCodProd := SB1->B1_COD
_cNomProd := SB1->B1_DESC
//_cTES     := "504" SOSYS
_cTES     := "636"
_cUm      := SB1->B1_UM
_cSegUnM  := SB1->B1_SEGUM

If SB1->B1_SUBGPO = "66" .or. SB1->B1_SUBGPO = "67"
	_cTES     := "636"
EndIf 

If SB1->B1_TIPCONV == "M"
	_nQtdSeg := ( _nQuant * SB1->B1_CONV ) 
Elseif SB1->B1_TIPCONV == "D"
	_nQtdSeg := ( _nQuant / SB1->B1_CONV ) 
ELSE
	_nQtdSeg := 0	
Endif
_nQtdLT   := _nQtdLT + _nQtdSeg

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica dados do tes                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial('SF4')+_cTES)
If Found()
   _cCf := SF4->F4_CF
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica preco unitario na tabela preco  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+_cTabela+_cProduto)
	_nPrUnit := DA1->DA1_PRCVEN
endif

//_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit})

//if _nDescont > 0
//	_dpromoc := .t.
//endif

//busca saldo disponivel do item 28/12/06 - Adelar
_aAreaQry := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SB2.B2_QATU "
_sQuery += "   FROM "+RetSqlName("SB2")+" SB2 "
_sQuery += "  WHERE SB2.D_E_L_E_T_ = '' "
_sQuery += "    AND SB2.B2_FILIAL  = '"+xFilial("SB2")+"' "
_sQuery += "    AND SB2.B2_COD = '"+_cCodProd+"' "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.f.,.f.)
If !(cTmpAlias)->(Eof())
   _nQtdDisp := (cTmpAlias)->B2_QATU
Else
   _nQtdDisp := 0
EndIf
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

If _nQtdDisp > 0
   If _nQuant > _nQtdDisp
	   _nQtdLib := _nQtdDisp
   Else
	   _nQtdLib := _nQuant
   EndIf
Else
   _nQtdLib := 0
EndIf

_aLinha := {}
aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		    	, NIL})
aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
aAdd(_aLinha, {'C6_UM'      , _cUm					   , NIL})
aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant				   , NIL})
//20190625
//If lBat //20181018 - Se a importaÁ„o for autom·tica coloca a quantidade total do pedido como liberada, justamente para bloquear o estoque
	//aAdd(_aLinha, {'C6_QTDLIB'  , _nQuant 		    	, NIL})
//Else
aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib			    	, NIL})
//EndIf
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_TES'     , _cTES				    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			    	, NIL})
aAdd(_aLinha, {'C6_CF'      , _cCf				    	, NIL})
aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})

//aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})

aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			  	, NIL})
aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			    	, NIL})
aAdd(_aLinha, {'C6_PEDCLI'  , ALLTRIM(PED->PED04)   , NIL})
If _lPedComp
aAdd(_aLinha, {'C6_ITEMPC'  , _cItens   , NIL})
aAdd(_aLinha, {'C6_NUMPCOM'  , ALLTRIM(PED->PED04)   , NIL})
Endif

//20160225
If !Empty(ALLTRIM(ITEM->ITEM13))
	aAdd(_aLinha, {'C6_CODBONI'  , Right(ALLTRIM(ITEM->ITEM13),6)   , NIL}) // AÁıs promocional
Endif

aAdd(_aAutoSC6, aClone(_aLinha))

//ALIMENTA ARRAY DE CONTROLE DE PRODUTOS BONIFICADOS
AADD(_aInfBon, {_nQuant,;
                _cCodProd,;
                _cNomProd,;
                (_nQuant * _nPrUnit),;
                ITEM->ITEM13})//20160519 - cÛdigo da bonificaÁ„o para buscar a descriÁ„o

_nTotIte += (_nQuant * _nPrUnit)
_nTotVol += _nQuant

_nPesBTot += (SB1->B1_PESBRU * _nQuant)
_nPesLTot += (SB1->B1_PESO * _nQuant)

return (_cItens)



//-------------------------------------------
// Item com venda normal e produto bonificado
Static Function _item2case(_x, _cItens, _cNumSC5,_nPesBTot,_nPesLTot, _aInfBon,_lPedComp)

Local _aAreaQry := ""
Local cTmpAlias := ""
Local _sQuery   := ""
Local _cCf      := ""

//_cProduto := ITEM->ITEM02
_cProduto := PalmToProd(ITEM->ITEM02)
_cCodAlm  := "01"
if _x == 1
	// venda normal
	_nQuant   := Val(ITEM->ITEM03)/100
else
	// venda com bonificacao
	_nQtBonif := Val(ITEM->ITEM04)/100
	_nQuant   := _nQtBonif
endif
_nPrUnit  := 0.00
_nQtdDig  := _nQtdDig + _nQuant


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica dados do produto                ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+_cProduto)
_cCodProd := SB1->B1_COD
_cNomProd := SB1->B1_DESC
if _x == 1 // venda normal
	//_cTES := SB1->B1_TS
	If mv_par16 == 1
		_cTES := SB1->B1_TS
	Elseif mv_par16 == 2 //venda futura
		_cTES := "591"
	Elseif mv_par16 == 3 //entrega futura
		_cTES := "592"
	Else
		_cTES := SB1->B1_TS
	Endif
else // venda com bonificacao
	//_cTES := "504" SOSYS
	_cTES := "636"
	If SB1->B1_SUBGPO = "66" .or. SB1->B1_SUBGPO = "67"
		_cTES     := "636"
	EndIf 
endif

_cUm      := SB1->B1_UM
_cSegUnM  := SB1->B1_SEGUM


If SB1->B1_TIPCONV == "M"
	_nQtdSeg := ( _nQuant * SB1->B1_CONV ) 
Elseif SB1->B1_TIPCONV == "D"
	_nQtdSeg := ( _nQuant / SB1->B1_CONV ) 
else
	_nQtdSeg := 0	
Endif
_nQtdLT   := _nQtdLT + _nQtdSeg

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica dados do tes                    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
DbSelectArea("SF4")
DbSetOrder(1)
If DbSeek(xFilial('SF4')+_cTES)
   _cCf := SF4->F4_CF
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Verifica preco unitario na tabela preco  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+_cTabela+_cProduto)
	_nPrUnit := DA1->DA1_PRCVEN
endif

If _x == 1
	_nDescont := ExecBlock('ML_DESC',.F.,.F.,{1,_cCodProd, _nQuant, _nPrUnit,_cTES})
	
	If _nDescont > 0
	   _dpromoc := .t.
	endif
EndIf

//busca saldo disponivel do item 28/12/06 - Adelar
//20140206 - Definido liberar sempre a quantidade total do pedido para ficar bloqueado de estoque, o que faltar
/*
_aAreaQry := GetArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SB2.B2_QATU "
_sQuery += "   FROM "+RetSqlName("SB2")+" SB2 "
_sQuery += "  WHERE SB2.D_E_L_E_T_ = '' "
_sQuery += "    AND SB2.B2_FILIAL  = '"+xFilial("SB2")+"' "
_sQuery += "    AND SB2.B2_COD = '"+_cCodProd+"' "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.f.,.f.)
If !(cTmpAlias)->(Eof())
   _nQtdDisp := (cTmpAlias)->B2_QATU
Else
   _nQtdDisp := 0
EndIf
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

If _nQtdDisp > 0
   If _nQuant > _nQtdDisp
	   _nQtdLib := _nQtdDisp
   Else
	   _nQtdLib := _nQuant
   EndIf
Else
   _nQtdLib := 0
EndIf       
*/  

_nQtdLib := _nQuant

_aLinha := {}
aAdd(_aLinha, {'C6_ITEM' 	 , _cItens	  		    	, NIL})
aAdd(_aLinha, {'C6_PRODUTO' , _cCodProd	  		   , NIL})
aAdd(_aLinha, {'C6_DESCRI'  , _cNomProd			   , NIL})
aAdd(_aLinha, {'C6_UM'      , _cUm					   , NIL})
aAdd(_aLinha, {'C6_QTDVEN'  , _nQuant				   , NIL})
aAdd(_aLinha, {'C6_QTDLIB'  , _nQtdLib			    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_SEGUM'   , _cSegUnM			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_TES'     , _cTES				    	, NIL})
If _nQtdSeg <> 0
	aAdd(_aLinha, {'C6_UNSVEN'  , _nQtdSeg			    	, NIL})
EndIf
aAdd(_aLinha, {'C6_LOCAL'   , _cCodAlm			    	, NIL})
aAdd(_aLinha, {'C6_CF'      , _cCf				    	, NIL})
aAdd(_aLinha, {'C6_CLI'     , _cCliente			  	, NIL})
If _x == 1
	aAdd(_aLinha, {'C6_DESCONT' , _nDescont			  	, NIL})
EndIf
aAdd(_aLinha, {'C6_LOJA'    , _cLojaCli			  	, NIL})
aAdd(_aLinha, {'C6_ENTREG'  , _cEmissao			  	, NIL})
aAdd(_aLinha, {'C6_PRUNIT'  , _nPrUnit			    	, NIL})
If _lPedComp
aAdd(_aLinha, {'C6_ITEMPC'  , _cItens   , NIL})
aAdd(_aLinha, {'C6_NUMPCOM'  , ALLTRIM(PED->PED04)   , NIL})
Endif

if _x == 2 //linha da bonificaÁ„o
	//20160225
	If !Empty(ALLTRIM(ITEM->ITEM13))
		aAdd(_aLinha, {'C6_CODBONI'  , Right(ALLTRIM(ITEM->ITEM13),6)   , NIL}) // AÁıs promocional
	Endif
Endif

//ALIMENTA ARRAY DE CONTROLE DE PRODUTOS BONIFICADOS
If _x == 2
  AADD(_aInfBon, {_nQuant,;
                _cCodProd,;
                _cNomProd,;
                (_nQuant * _nPrUnit),;
               	ITEM->ITEM13})//20160519 - cÛdigo da bonificaÁ„o para buscar a descriÁ„o
EndIf

aAdd(_aAutoSC6, aClone(_aLinha))

If _x == 1
	_nItens++
EndIf
_nTotIte += (_nQuant * _nPrUnit)
_nTotVol += _nQuant

_nPesBTot += (SB1->B1_PESBRU * _nQuant)
_nPesLTot += (SB1->B1_PESO * _nQuant)

return (_cItens)


static function PalmToProd(_cCodigo)
      
/*Tratamento para produtos da DIwibom com mais de 6 caracteres
84138538 - 138538
84138539 - 138539
84138540 - 138540                                  
84138239 - 138239
*/

//If Alltrim(_cCodigo) $ "138538/138539/138540/138239" /*	
/*If Alltrim(_cCodigo) $ "84138239/84138538/84138539/84138540/84139901/84139968/84146211/84146213/84146215"
	Return Alltrim(_cCodigo)
Else
	Return Right(Alltrim(_cCodigo),6)
Endif*/
  

If Substr(_cCodigo,1,2) == '00' // cÛdigos antigos com 6 caracteres
	Return Right(Alltrim(_cCodigo),6)
Else
	Return Alltrim(_cCodigo)
Endif                        

Return


User Function montabon(_contra)
lretorno := .T.

If empty(_contra)

	dbselectarea("SA1")
	dbsetorder(1)
	if dbseek(xFilial("SA1")+_cCliente)
		_cLojClie := SA1->A1_LOJA
		_cNomClie := SA1->A1_NOME
	endif
		     
 	 //INCLUI O CONTRATO DE BONIFICACAO
	 DbSelectArea("SZZ")
	 DbSetOrder(2)
	 If !(DbSeek(xFilial("SZZ")+_cCliente+_cLojaCli+DTOS(date())))
	    _cPrxSZZ := GETSXENUM("SZZ", "ZZ_CODIGO")
		RecLock("SZZ", .T.)
		
		nSC6B_QTD := 0
		nSC6B_VLR := 0 
		for nAux := 1 to len(_aSC6Bon)
			nSC6B_QTD += _aSC6Bon[nAux][5][2]

			If _aSC6Bon[nAux][7][1] = 'C6_TES'
				nW := 13
			else
				nW := 15
			EndIf

			nSC6B_VLR += _aSC6Bon[nAux][nW][2] * _aSC6Bon[nAux][5][2] //_aSC6Bon[nAux][15][2] * _aSC6Bon[nAux][5][2]
		next nAux
		
		SZZ->ZZ_FILIAL  := xfilial("SZZ")
		SZZ->ZZ_CODIGO  := _cPrxSZZ
		SZZ->ZZ_CLIENTE := _cCliente
		SZZ->ZZ_LOJA    := _cLojClie
		SZZ->ZZ_NOMCLI  := _cNomClie
		SZZ->ZZ_DTBONIF := date()
		SZZ->ZZ_PEDIDO  := _aSC5Bon[1][2] 
		SZZ->ZZ_QTBONIF := nSC6B_QTD //_aSC6Bon[1][5][2]
		SZZ->ZZ_PRODUTO := _aSC6Bon[1][2][2]
		SZZ->ZZ_NOMPRO  := _aSC6Bon[1][3][2]
		SZZ->ZZ_VALOR   := nSC6B_VLR //_aSC6Bon[1][15][2] * _aSC6Bon[1][5][2]

		If _aSC6Bon[1][7][1] = 'C6_TES'
			nTes := 7
		else
			nTes := 8
		EndIf

		SZZ->ZZ_TES     := _aSC6Bon[1][nTes][2]
		MsUnlock("SZZ")
		ConfirmSX8()
	 EndIf
 

    //GRAVA A INFORMACAO NO CADASTRO DE PLANOS DE PERMANENCIA
    _cPrxSZR := GETSXENUM("SZR", "ZR_CODIGO")
    DbSelectArea("SZR")
    DbSetOrder(2)
    If !(DbSeek(xFilial("SZR")+_cCliente+_cLojaCli+_cPrxSZR))
   
        _cMotivo := ""           
   		_sQuery  := ""
   		_cContrat:= "" //20190606 - Contrato unilever

		_sQuery := "SELECT SZI.ZI_DESCRI AS MOTIVO, SZI.ZI_CONTRAT "
		_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
		_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
		_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
		_sQuery += "   AND SZI.ZI_CODIGO = '"+Right(_aInfBon[1,5],6)+"' "
		_sQuery += " UNION ALL "
		_sQuery += "SELECT SZP.ZP_DESCRI AS MOTIVO, '' ZIh_CONTRAT "
		_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
		_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
		_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
		_sQuery += "   AND SZP.ZP_CODIGO = '"+Right(_aInfBon[1,5],6)+"' "
		
		
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"DSCR",.F.,.T.)
		Do While !DSCR->(EOF())
			_cMotivo := DSCR->MOTIVO
			_cContrat:= DSCR->ZI_CONTRAT
			DSCR->(DbSkip())
		Enddo 
		DSCR->(DbCloseArea())
   	
		nSC6B_VLR := 0 
		for nAux := 1 to len(_aSC6Bon)
		
			If _aSC6Bon[nAux][7][1] = 'C6_TES'
				nW := 13
			else
				nW := 15
			EndIf

			nSC6B_VLR += _aSC6Bon[nAux][nW][2] * _aSC6Bon[nAux][5][2] //_aSC6Bon[nAux][15][2] * _aSC6Bon[nAux][5][2]
		next nAux
   	
	    RecLock("SZR", .T.)
	    SZR->ZR_FILIAL  := xFilial("SZR")
	    SZR->ZR_CODIGO  := _cPrxSZR
	    SZR->ZR_CLIENTE := _cCliente
	    SZR->ZR_LOJA    := "01"
	    SZR->ZR_NOMCLI  := _cNomClie
	    SZR->ZR_DTINI   := DDATABASE
	    SZR->ZR_DTFIN   := DDATABASE + 7 //20201202 - Solicitado pelo Diogo somar 7 dias
	    SZR->ZR_TOTAL   := nSC6B_VLR //_aSC6Bon[1][15][2] * _aSC6Bon[1][5][2] 
	    SZR->ZR_SALDO   := nSC6B_VLR // _aSC6Bon[1][15][2] * _aSC6Bon[1][5][2]
	    SZR->ZR_SITUA   := "1"       
	    If Empty(_cMotivo)
	    	SZR->ZR_MOTIVO  := "CONTRATO PARA CONTROLE DE PLANO DE PERMANENCIA"//+ALLTRIM(_cPrxSZZ)
	    Else
	    	SZR->ZR_MOTIVO  := _cMotivo				   
	    Endif
	    SZR->ZR_EXCLUS  := "N"
	    SZR->ZR_COMPR   := "N"
	    SZR->ZR_ADESAO  := "N"
	    SZR->ZR_OUTROS  := "N"
	    SZR->ZR_IMPORTA := "S"
	    SZR->ZR_CONTRAT := _cContrat //20190606
	    MsUnlock("SZR")
	    CONFIRMSX8()
	 
	EndIf
	
	//AJUSTA O ARRAY DE PEDIDO PARA CONSTAR O CONTRATO
	aAdd(_aSC5Bon, {'C5_CTRBONI'	   , _cPrxSZR       ,  NIL})

EndIf

return lretorno
