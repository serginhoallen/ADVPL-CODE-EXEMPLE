#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ETIQZEBX บAutor  ณPaulo / George      บ Data ณ  16/09/2014 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Etiquetas ZEBRA, tamanhos Pequeno e Grande                 บฑฑ
ฑฑบ          ณ para produtos ARCADE                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ANANSE                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ETIQZEBB()

Local aEmp := {}

Local _cQry		:= ""
Local _cAlias	:= ""
Local _cA7Cod	:= ""
Local _cXIdSup	:= ""
Local _cContBAR	:= ""

Local _lTemCli	:= .F.

Private cPerg  := "ETQZEBA"
Set Century on 

VALIDPERG()

If !Pergunte("ETQZEBA",.T.)
	Return
Endif

_nTipo   	:= MV_PAR01 	// GRANDE OU PEQUENA
_cLote   	:= MV_PAR02 	// LOTE COMP A
_nQtdetq 	:= MV_PAR03 	// QTDE DE ETIQUETAS A IMPRIMIR
_nQtdKG  	:= MV_PAR04 	// QTDE DO PRODUTO NA ETIQUETA
_nQtdL   	:= MV_PAR05 	// QTDE DO PRODUTO NA ETIQUETA
_cCliCod	:= MV_PAR06		// 
_cCliLoj	:= MV_PAR07		// 

_nImp    	:= 0    		// ACUMULADOR DE ETIQUETAS JA IMPRESSAS

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVariavel de controle da selecao do clienteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_lTemCli	:= ((!Empty(_cCliCod)) .And. (!Empty(_cCliLoj)))


aadd(aEmp,"Razao Social: ARCADE LATAM ")
aadd(aEmp,"CNPJ: 13.368.319/0001-16       Inscr.Estadual: 147.886.655.114")
aadd(aEmp,"Avenida das Nacoes Unidas, numero 12399, Andar 9, CJ 98B e 99B Edif. LANDMARK")
aadd(aEmp,"Telefone/Fax: 011-5505-0714")
aadd(aEmp,"Site: www.arcadelatam.com")


If MsgYesNo(oemtoansi("Impressora estแ pronta?"))
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDefinir Alias para Qryณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If (_lTemCli)
		_cAlias := GetNextAlias()
	EndIf
	
	cQuery := "SELECT Z2.Z2_NUM OP, Z2.Z2_PRODUTO PROD,Z2.Z2_LOTE LOTE, C2.C2_EMISSAO DTFAB, Z2.Z2_VALIDAD DTVAL, Z2.Z2_QUANT PESO, "
	cQuery += "       C2.C2_OBS CLIENTE, "
	cQuery += "       B1.B1_ESPECIF DESCPRO, B1.B1_UM UM, B1.B1_CLARISC CLRISC, B1.B1_XNEMB EMB, B1.B1_ONU ONU , B1.B1_XGREMB REMB, "
	cQuery += "       B1.B1_COMPOSI COMP, B1.B1_FRAGRAN FRAGRAN "
	cQuery += "FROM " + retsqlname("SZ2") + " Z2 ," + retsqlname("SC2") + " C2 ," +  retsqlname("SB1")+ " B1 "
	cQuery += "WHERE Z2.Z2_LOTE = '" + _cLote + "' AND Z2.Z2_NUM = C2.C2_NUM AND Z2.Z2_FILIAL = C2.C2_FILIAL AND Z2.Z2_SEQUEN = C2.C2_SEQUEN AND "
	cQuery += "  C2.C2_PRODUTO = B1.B1_COD AND Z2.D_E_L_E_T_ <> '*' AND C2.D_E_L_E_T_ <> '*' AND B1.D_E_L_E_T_ <> '*'  "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'SQ1',.T.,.T.) 
	
	dbselectarea("SQ1")
	SQ1->(dbgotop())
	
	While _nImp < _nQtdetq
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe escolheu cliente validar com Cliente x Produtoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (_lTemCli)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta pesquisa de relacao: Produto X Clienteณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			_cQry := "SELECT A7_CODCLI, (SELECT A1_XIDSUP"										+ CRLF
			_cQry += " 						FROM " +  RetSqlName("SA1") + " SA1"				+ CRLF
			_cQry += " 						WHERE A1_FILIAL = '" + xFilial("SA1") + "'"			+ CRLF
			_cQry += " 								AND A1_COD = A7_CLIENTE"					+ CRLF
			_cQry += " 								AND A1_LOJA = A7_LOJA"						+ CRLF
			_cQry += " 								AND A1_MSBLQL <> '1'"						+ CRLF
			_cQry += " 								AND SA1.D_E_L_E_T_ = '') AS 'A1_XIDSUP'"	+ CRLF
			_cQry += " FROM " +  RetSqlName("SA7") + " SA7"										+ CRLF
			_cQry += " WHERE A7_FILIAL = '" 	+ xFilial("SA7") 	+ "'"						+ CRLF
			_cQry += "		AND A7_CLIENTE = '" + _cCliCod 			+ "'"						+ CRLF
			_cQry += "		AND A7_LOJA = '" 	+ _cCliLoj			+ "'"						+ CRLF
			_cQry += "		AND A7_PRODUTO = '" + PROD 				+ "'"						+ CRLF
			_cQry += "		AND SA7.D_E_L_E_T_ = ''"
		
			_cQry := ChangeQuery(_cQry)
			DbUseArea(.T.,"TOPCONN", TcGenQry(,,_cQry),_cAlias,.T.,.T.)
			
			_cA7Cod 	:= AllTrim((_cAlias)->(A7_CODCLI))
			_cXIdSup	:= (_cAlias)->(A1_XIDSUP)
			(_cAlias)->(DbCloseArea())
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso o codigo seja menor 8 caracteres complemnetar com 0ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			_cA7Cod		:= PADR(_cA7Cod,8,"0") 
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVoltar o foco no alias correnteณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DbSelectArea("SQ1")
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCarrega o conteudo do Codigo de Barras em Variavelณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			_cContBAR 	:= _cA7Cod		   		//Codigo do cliente
			_cContBAR 	+= "."			   		//Digito separador
			_cContBAR 	+= _cXIdSup		   		//Suplier ID
			_cContBAR 	+= "."					//Digito separador
			_cContBAR 	+= LOTE			   		//LOTE
			_cContBAR 	+= "."			   		//Digito separador
			_cContBAR 	+= SUBSTR(DTFAB,7,2)+""+SUBSTR(DTFAB,5,2)+""+SUBSTR(DTFAB,3,2)		   		//Data de Fabricacao
			_cContBAR 	+= "."					//Digito separador
			_cContBAR 	+= SUBSTR(DTVAL,7,2)+""+SUBSTR(DTVAL,5,2)+""+SUBSTR(DTVAL,3,2)		   		//Data de Exp.
			_cContBAR 	+= "."					//Digito separador
			If (!Empty(_nQtdKG))
				_cContBAR += Alltrim(STR(_nQtdKG,9,2))	//Peso
			Else
				_cContBAR += Alltrim(STR(PESO,9,2))		//Peso
			EndIf
		EndIf

	
		IF  _nTipo = 1 ///.and. SAH->AH_TAMETIQ="P" 	////////////////////// ETIQUETA PEQUENA  //////////////////////////////////////////////////////////
			cPorta:="LPT1"
  				
				MSCBPRINTER("ZEBRA",cPorta, , ,.F., , , , , ,.T.)
				MSCBBEGIN(1,6,)
				
				MSCBSAY(69,43,aEmp[1],"R","0","017,021")
				MSCBSAY(67,43,aEmp[2],"R","0","016,017")
				MSCBSAY(65,43,aEmp[3],"R","0","016,017")
				MSCBSAY(63,43,aEmp[4],"R","0","016,017")
				MSCBSAY(61,43,aEmp[5],"R","0","016,017")
				
				MSCBSAY(52,05,"Produto:","R","0","021,025")
				MSCBSAY(48,05,SUBSTR(DESCPRO,1,40),"R","0","025,034")             // 29->38
				MSCBSAY(44,05,FRAGRAN,"R","0","024,033")                          // PAULO 13/11/2012
				
   //			MSCBSAY(38,05,"Cliente:","R","0","021,025")
   //			MSCBSAY(34,05,SUBSTR(Cliente,1,29),"R","0","025,034")
				
				MSCBSAY(52,67,"N. Lote:","R","0","022,026")
				MSCBSAY(52,86,lote,"R","0","020,024")
				
				MSCBSAY(46,67,"Fabricacao:","R","0","022,026")
				MSCBSAY(46,86,SUBSTR(DTFAB,7,2)+"/"+SUBSTR(DTFAB,5,2)+"/"+SUBSTR(DTFAB,1,4),"R","0","020,024")
				
				MSCBSAY(40,67,"Vencimento:","R","0","022,026")
				MSCBSAY(40,86,SUBSTR(DTVAL,7,2)+"/"+SUBSTR(DTVAL,5,2)+"/"+SUBSTR(DTVAL,1,4),"R","0","020,024")
				
				MSCBSAY(34,67,"Peso Liquido:","R","0","021,026")
			    IF !EMPTY(_nQtdKG) 
					MSCBSAY(34,86,STR(_nQtdKG,9,2)+" "+UM,"R","0","020,024")
				ELSE
					MSCBSAY(34,86,STR(PESO,9,2)+" "+UM,"R","0","020,024")
				ENDIF
				
				MSCBBOX(13,04,30,103)
				MSCBLineV(27,04,103,3)
				MSCBLineV(17,04,103,3)
				MSCBLineH(17,25,27,3)
				
				MSCBSAY(27,35,"INFORMACOES DE SEGURANCA","R","0","019,023")
				
				MSCBSAY(23,06,"Manipulacao:","R","0","019,023")
				MSCBSAY(23,26,"Verificar os procedimentos em sua ficha de seguranca (FISPQ)","R","0","020,019")
				
				MSCBSAY(19,06,"Embalagens:","R","0","019,023")
				MSCBSAY(19,26,"Nao reutilizar as embalagens.","R","0","020,019")
				
				MSCBSAY(14,06,"Classe de Risco:","R","0","019,023")
				MSCBSAY(14,26,CLRISC,"R","0","020,019")
				
				MSCBSAY(14,40,"Descricao:","R","0","019,023")
				MSCBSAY(14,52,EMB,"R","0","020,019")
				
				MSCBSAY(14,72,"Numero ONU:","R","0","019,023")
				MSCBSAY(14,90,ONU,"R","0","020,019")
				
				
				MSCBSAY(06,05,"Quimica Responsavel:","R","0","019,023")
				//MSCBSAY(06,32,"Izabel C. L. Galvao","R","0","020,019")
				//MSCBSAY(06,70,"CRQ:","R","0","019,023")
				//MSCBSAY(06,77,"004243935  /  4-Regiao","R","0","020,019")
		      	MSCBSAY(06,32,"Valery Lopes","R","0","020,019")
				MSCBSAY(06,70,"CRQ:","R","0","019,023")
				MSCBSAY(06,77,"04365077  /  4-Regiao","R","0","020,019")	
				MSCBEND()
				MSCBCLOSEPRINTER()
  		
		ELSEIF _nTipo = 2 //.and. SAH->AH_TAMETIQ="G"    ////////////////////// ETIQUETA GRANDE  /////////////////////////////////////////////////////////////////
			cPorta:="LPT2"
				
				MSCBPRINTER("ZEBRA","LPT2", , ,.F., , , , , ,.T.)
				MSCBBEGIN(1,6,)
				
				MSCBSAY(122,110,aEmp[1],"R","0","028,029")
				MSCBSAY(118,110,aEmp[2],"R","0","021,024")
				MSCBSAY(114,110,aEmp[3],"R","0","021,024")
				MSCBSAY(110,110,aEmp[4],"R","0","021,024")
				MSCBSAY(106,110,aEmp[5],"R","0","021,024")
				
				MSCBSAY(95,15,"Produto:","R","0","027,031")
				MSCBSAY(90,15,DESCPRO,"R","0","034,045")
				MSCBSAY(85,15,FRAGRAN,"R","0","034,045")               								 //   GSR  05/09/12
				
				MSCBSAY(79,15,"Numero do Lote:","R","0","027,031")
				MSCBSAY(74,15,LOTE,"R","0","034,045")
				
	 //			MSCBSAY(86,100,"Cliente:","R","0","034,045")
   	//			MSCBSAY(81,100,CLIENTE,"R","0","034,045")
				
				MSCBSAY(91,215,"Classe de Risco:","R","0","027,031")
				MSCBSAY(91,255,CLRISC,"R","0","027,031")
				
				MSCBSAY(86,215,"Descricao:","R","0","027,031")
				MSCBSAY(86,255,EMB,"R","0","027,031")
				
				MSCBSAY(81,215,"Numero ONU::","R","0","027,031")
				MSCBSAY(81,255,ONU,"R","0","027,031")
				
				MSCBSAY(76,215,"Grupo de embalagem:","R","0","027,031")
				MSCBSAY(76,255,REMB,"R","0","027,031")
				
				MSCBBOX(72,205,98,290)
				MSCBBOX(30,12,71,290)
				MSCBLineH(30,57,66,3)    // y x y
				MSCBLineV(66,12,290,3)   // y x x
				
				MSCBSAY(66,127,"INFORMACOES DE SEGURANCA","R","0","030,030")
				
				MSCBSAY(62,14,"Precaucoes pessoais:","R","0","021,027")
				MSCBSAY(62,59,"Ventilar a area de vazamento. Usar equipamento de protecao pessoal apropriado (EPI'S). Evitar:  inalacao, contato com a pele, com mucosas e olhos.","R","0","021,024")
				
				MSCBSAY(57,14,"Precaucoes ao meio ambiente:","R","0","021,027")
				MSCBSAY(57,59,"Isolar o local: somente pessoas autorizadas e com equipamentos apropriados devem permanecer no local. Utilizar valas ou barreiras de contencao utilizando materiais absorventes como:","R","0","021,024")
				MSCBSAY(54,59,"areia, argila, terra e etc.","R","0","021,024")
				
				MSCBSAY(50,14,"Pequenos vazamentos:","R","0","021,027")
				MSCBSAY(50,59,"Remover o produto por meios mecanicos, transferindo-o para embalagens apropriadas, de modo que o produto nao atinja esgotos, bueiros,  solos e cursos de agua.","R","0","021,024")
				
				MSCBSAY(46,14,"Procedimentos de emergencia:","R","0","021,027")
				MSCBSAY(46,59,"Em caso de incendio, utilizar meios de extincao apropriado: Extintor de CO2, po quimico ou espuma.","R","0","021,024")
				
				MSCBSAY(42,14,"Metodos de limpeza:","R","0","021,027")
				MSCBSAY(42,59,"Fazer a remocao do produto com material absorvente, recolhendo em embalagens apropriadas para posterior descarte. Apos toda a coleta do residuo, o local podera ser lavado com agua","R","0","021,024")
				MSCBSAY(39,59,"em abundancia.","R","0","021,024")
				
				MSCBSAY(35,14,"Embalagens:","R","0","021,027")
				MSCBSAY(35,59,"As embalagens nใo devem ser reutilizadas e devem ser inutilizadas apos descontaminacao de acordo com a legislacao vigente. A recuperacao desta embalagem","R","0","021,024")
				MSCBSAY(32,59,"somente podera ser realizada por empresas recicladoras legalizadas e certificadas seguindo os procedimentos adequados e orientados pelos orgaos ambientais responsaveis.","R","0","021,024")
				
				MSCBSAY(26,14,"Quimica Responsavel:","R","0","021,027")
				MSCBSAY(26,46,"Valery Lopes            CRQ: 04365077  /  4-Regiao","R","0","021,027")
				

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe nao tem cliente imprimir como antigo, se tem imprimi codigo de barrasณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If (!_lTemCli)			
					MSCBSAY(17,30,"Data de Fabricacao:","R","0","027,032")
					MSCBSAY(10,35,SUBSTR(DTFAB,7,2)+"/"+SUBSTR(DTFAB,5,2)+"/"+SUBSTR(DTFAB,1,4),"R","0","027,032")
				
					MSCBSAY(17,85,"Data de Vencimento:","R","0","027,032")
					MSCBSAY(10,91,SUBSTR(DTVAL,7,2)+"/"+SUBSTR(DTVAL,5,2)+"/"+SUBSTR(DTVAL,1,4),"R","0","027,032")
				
					MSCBSAY(17,140,"Peso Liquido:","R","0","027,032")
	                IF !EMPTY(_nQtdKG) 
						MSCBSAY(10,145,STR(_nQtdKG,9,2)+" "+UM,"R","0","027,032")
					ELSE
						MSCBSAY(10,145,STR(PESO,9,2)+" "+UM,"R","0","027,032")
					ENDIF
				
					MSCBSAY(17,210,"Peso Bruto:","R","0","027,032")  
			    	IF !EMPTY(_nQtdL) 
						MSCBSAY(10,215,STR(_nQtdL,9,2)+" "+UM,"R","0","027,032")
					ELSE
						MSCBSAY(10,215,STR(PESO,9,2)+" "+UM,"R","0","027,032")
					ENDIF 
				Else
					MSCBSAY(20,14,"Data de Fabricacao:","R","0","027,032")
					MSCBSAY(20,48,SUBSTR(DTFAB,7,2)+"/"+SUBSTR(DTFAB,5,2)+"/"+SUBSTR(DTFAB,1,4),"R","0","027,032")
				
					MSCBSAY(15,14,"Data de Vencimento:","R","0","027,032")
					MSCBSAY(15,48,SUBSTR(DTVAL,7,2)+"/"+SUBSTR(DTVAL,5,2)+"/"+SUBSTR(DTVAL,1,4),"R","0","027,032")
				
					MSCBSAY(10,14,"Peso Liquido:","R","0","027,032")
	                IF !EMPTY(_nQtdKG) 
						MSCBSAY(10,48,STR(_nQtdKG,9,2)+" "+UM,"R","0","027,032")
					ELSE
						MSCBSAY(10,48,STR(PESO,9,2)+" "+UM,"R","0","027,032")
					ENDIF
					
					MSCBSAY(05,14,"Peso Bruto:","R","0","027,032")  
			    	IF !EMPTY(_nQtdL) 
						MSCBSAY(05,48,STR(_nQtdL,9,2)+" "+UM,"R","0","027,032")
					ELSE
						MSCBSAY(05,48,STR(PESO,9,2)+" "+UM,"R","0","027,032")
					ENDIF 
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณImprimissao do codigo de barrasณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					//MSCBSAYBAR(nXmm,nYmm,cConteudo,cRota็ใo,cTypePrt,nAltura)
					MSCBSAYBAR(08,70,_cContBAR,"R","MB07", 13)
				EndIf
				
				MSCBEND()
				MSCBCLOSEPRINTER()

		ENDIF
		_nImp++ 
	Enddo
Else
	msgstop(oemtoansi("Produto nใo encontrado!"))
EndIF

Set Century Off       

SQ1->( dbCloseArea() )

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VALPERG  บ Autor ณ George             บ Data ณ 04/01/2012  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a exist๊ncia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessแrio                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProjeto   ณ ANANSE                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION VALIDPERG()

Local aArea := GetArea()
PutSx1(cPerg,"01"	,"Tipo de Etiqueta   ?","Tipo de Etiqueta   ?","Tipo de Etiqueta    ?","mv_ch1"	,"N",01,00,02,"C","(MV_PAR01>0.AND.MV_PAR01<3)","","","","mv_par01","Pequena","Grande","Pequena","Pequena"	,"Grande","Grande","Grande","","","","","","","",{"Tipo Etiqueta"},{""},{""})
PutSx1(cPerg,"02"	,"N. Lote  	         ?","N. Lote 	     	?","N. Lote 			?","mv_ch2"	,"C",13,00,00,"G","" ,"","","","mv_par02",""	    ,""		 ,""   		,""	,""	      ,""		,""			  ,""       ,""       ,"","","","","","","",{"Informe o Lote"},{""},{""})
PutSx1(cPerg,"03"	,"Qtde Etiquetas 	 ?","Qtde Etiquetas 	?","Qtde Etiquetas 		?","mv_ch3"	,"N",06,00,00,"G","" ,"","","","mv_par03",""		,""		 ,""   		,""	," "	  ,""		,""			  ,""       ,""       ,"","","","","","","",{"Qtd de Etiquetas"},{""},{""})
PutSx1(cPerg,"04"	,"Peso Liquido       ?","Peso Liquido    	?","Peso Liquido     	?","mv_ch4"	,"N",13,03,00,"G","" ,"","","","mv_par04",""		,""		 ,""   		,"" ," "	  ,""		,""			  ,""       ,""       ,"","","","","","","",{"Qtd em KG"},{""},{""})
PutSx1(cPerg,"05"	,"Peso Bruto		 ?","Peso Bruto	    	?","Peso Bruto		    ?","mv_ch5"	,"N",13,03,00,"G","" ,"","","","mv_par05",""		,""		 ,""   		,"" ," "	  ,""		,""			  ,""       ,""       ,"","","","","","","",{"Qtd em Litros"},{""},{""})

RestArea(aArea)
RETURN


