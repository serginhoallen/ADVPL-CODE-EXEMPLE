#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ETIQZEBXIบAutor  ณCesar Chena/ Paulo  บ Data ณ  01/11/2011 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Etiquetas ZEBRA, tamanhos Pequeno e Grande                 บฑฑ
ฑฑบ          ณ para produtos Gail e Resinar   (INGLES)                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rust Engenharia e Resinar Materiais Compostos              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ETIQZEBI(_CTIPO,_NOPINI,_NOPFIM,_CPRODINI,_CPRODFIM,_CREIMP,_CQUANTREIMP)

Local aEmp := {}

Set Century on

If !Pergunte("ETQZEB",.T.)
	Return
Endif

_CTIPO   := MV_PAR01 // GRANDE OU PEQUENA
_NQTDETQ := MV_PAR02 // QTDE DE ETIQUETAS A IMPRIMIR
_NQTD    := MV_PAR03 // QTDE DO PRODUTO NA ETIQUETA
_UN      := MV_PAR04 // UNID. MEDIDA DO PRODUTO NA ETIQUETA
_NOP     := MV_PAR05 // NUM OP
_CPROD   := MV_PAR06 // COD.PRODUTO
_FABRIC  := MV_PAR07 // DATA FABRICACAO
_VALID   := MV_PAR08 // DATA VALIDADE
_LOTE_A  := MV_PAR09 // LOTE COMP A
_LOTE_B  := MV_PAR10 // LOTE COMP B
_LOTE_C  := MV_PAR11 // LOTE COMP C

_NIMP    := 0    // ACUMULADOR DE ETIQUETAS JA IMPRESSAS

aadd(aEmp,"GAIL GUARULHOS INDUSTRIA E COMERCIO LTDA")
aadd(aEmp,"Rua Cavadas, 988 | Guarulhos | Sao Paulo | Brasil")
aadd(aEmp,"Fone (+55)11 2423-2600 | Fax (+55)11 2423-2669")
aadd(aEmp,"SAC (+55)11 2423-2645 | Industria Brasileira")
aadd(aEmp,"CNPJ: 62.708.862/0001-20")
aadd(aEmp,"Fabricado por: CNPJ: 68.271.717/0001-01")
aadd(aEmp,"Quimico Responsavel do Fabricante")
aadd(aEmp,"CRQ 01103757 1a Regiao")
aadd(aEmp,"WWW.GAIL.COM.BR")

If MsgYesNo(oemtoansi("Impressora estแ pronta?"))
	
	dbselectarea("SB1")
	DBSETORDER(1)
	If DBSEEK(XFILIAL("SB1")+_CPROD,.f.)
		
		While _NIMP < _NQTDETQ
			
			dbselectarea("SAH")
			DBSETORDER(1)
			If !DBSEEK(XFILIAL("SAH")+SB1->B1_UM,.f.)
				msgstop(oemtoansi("Unid.Medida nใo encontrada!"))
			Endif
			
					
			IF  _CTIPO=1 ///.and. SAH->AH_TAMETIQ="P" 	////////////////////// ETIQUETA PEQUENA  //////////////////////////////////////////////////////////
				
	
				cPorta:="LPT1"
				
				MSCBPRINTER("ZEBRA",cPorta, , ,.F., , , , , ,.T.)
				MSCBBEGIN(1,6,)
				
				MSCBSAY(67,53,aEmp[1],"R","0","016,019")
				MSCBSAY(65,55,aEmp[2],"R","0","016,017")
				MSCBSAY(63,54,aEmp[3],"R","0","016,017")
				MSCBSAY(61,57,aEmp[4],"R","0","016,017")
				MSCBSAY(59,65,aEmp[5],"R","0","016,017")
				MSCBSAY(57,58,aEmp[6],"R","0","016,017")
				MSCBSAY(55,61,aEmp[7],"R","0","016,017")
				MSCBSAY(53,66,aEmp[8],"R","0","016,017")
				MSCBSAY(51,67,aEmp[9],"R","0","016,020")
								
	
				MSCBSAY(40,10,SB1->B1_ESPECIF,"R","0","024,033")
				
				MSCBSAY(35,05,"Code :","R","0","021,025")
				MSCBSAY(35,15,_CPROD,"R","0","019,020")
				
				MSCBSAY(32,05,"Quantity :","R","0","021,025")
				MSCBSAY(32,21,STR(_NQTD,9,3)+" "+_UN,"R","0","019,020")
				
				MSCBSAY(29,05,"Packaging Group:","R","0","021,025")
				MSCBSAY(29,30,SB1->B1_XGREMB,"R","0","019,020")
				               
				MSCBSAY(35,38,"Manufacture Date:","R","0","021,025")
				MSCBSAY(35,62,dtoc(_FABRIC),"R","0","019,020")
				
				MSCBSAY(32,38,"Validaty:","R","0","021,025")
				MSCBSAY(32,53,DTOC(_valid),"R","0","019,020")
				
				MSCBSAY(29,38,"Risk Class  :","R","0","021,025")
				MSCBSAY(29,59,SB1->B1_CLARISC,"R","0","019,020")
				
				If !EMPTY(_LOTE_A)
					MSCBSAY(35,75,"Batch n.:","R","0","021,025")
					MSCBSAY(35,86,_LOTE_A,"R","0","019,020")
				Endif
				
				If !EMPTY(_LOTE_B)
					//MSCBSAY(32,72,"Lote:","R","0","021,025")
					MSCBSAY(32,86,_LOTE_B,"R","0","019,020")
				Endif
				
				If !EMPTY(_LOTE_C)
					//MSCBSAY(29,72,"Lote:","R","0","021,025")
					MSCBSAY(29,86,_LOTE_C,"R","0","019,020")
				Endif
				               
				MSCBSAY(22,19,"KEEP AWAY FROM FOODS AND MEDICINES","R","0","021,025")
				MSCBSAY(05,14,RTRIM(SB1->B1_XNEMBI)+" "+RTRIM(SB1->B1_XDCLASI)+" "+RTRIM(SB1->B1_ONU),"R","0","019,023")
			
				MSCBSAY(15,07,"Coumpounds:","R","0","019,023")
				MSCBSAY(15,30,SB1->B1_COPMSII,"R","0","020,019")
				
	
				MSCBSAY(10,07,"Preparation:","R","0","019,023")
				MSCBSAY(10,30,"As per description in the packing of the component A","R","0","020,019")
				
				MSCBBOX(04,04,27,103)
				MSCBLineV(09,04,103,3)
				MSCBLineV(20,04,103,3)
				MSCBLineH(09,29,20,3)
				
				MSCBEND()
				MSCBCLOSEPRINTER()
				
			ELSEIF _CTIPO=2 //.and. SAH->AH_TAMETIQ="G"    ////////////////////// ETIQUETA GRANDE  /////////////////////////////////////////////////////////////////
				
				cPorta:="LPT2"
				MSCBPRINTER("ZEBRA","LPT2", , ,.F., , , , , ,.T.)
				MSCBBEGIN(1,6,)
				
				MSCBSAY(130,095,aEmp[1],"R","0","028,029")
				MSCBSAY(127,106,aEmp[2],"R","0","019,020")
				MSCBSAY(124,105,aEmp[3],"R","0","019,020")
				MSCBSAY(121,109,aEmp[4],"R","0","019,020")
				MSCBSAY(118,119,aEmp[5],"R","0","019,020")
				MSCBSAY(115,112,aEmp[6],"R","0","019,020")
				MSCBSAY(112,116,aEmp[7],"R","0","019,020")
				MSCBSAY(109,122,aEmp[8],"R","0","019,020")
				MSCBSAY(105,122,aEmp[9],"R","0","022,022")
				
			
				MSCBSAY(93,(55-len(RTRIM(SB1->B1_ESPECIF))/2),SB1->B1_ESPECIF,"R","0","034,045")
				
				MSCBSAY(86,15,"Code  :","R","0","027,031")
				MSCBSAY(86,30,_CPROD,"R","0","022,027")
				
				MSCBSAY(80,15,"Quantity  :","R","0","027,031")
				MSCBSAY(80,37,STR(_NQTD,9,3)+" "+_UN,"R","0","022,027")
				
				MSCBSAY(74,15,"Packaging Group:","R","0","027,031")
				MSCBSAY(74,46,SB1->B1_XGREMB,"R","0","022,027")
				
				MSCBSAY(86,75,"Manufacture Date:","R","0","027,031")
				MSCBSAY(86,105,dtoc(_FABRIC),"R","0","022,027")
				
				MSCBSAY(80,75,"Validaty:","R","0","027,031")
				MSCBSAY(80,95,dtoc(_valid),"R","0","022,027")
				
				MSCBSAY(74,75,"Risk Class  :","R","0","027,031")
				MSCBSAY(74,102,SB1->B1_CLARISC,"R","0","022,027")
				
				If !EMPTY(_LOTE_A)
					MSCBSAY(86,132,"Batch n.:","R","0","027,031")
					MSCBSAY(86,149,_LOTE_A,"R","0","022,027")
				Endif
				
				If !EMPTY(_LOTE_B)
					//MSCBSAY(80,132,"Lote:","R","0","027,031")
					MSCBSAY(80,149,_LOTE_B,"R","0","022,027")
				Endif
				
				If !EMPTY(_LOTE_C)
					//MSCBSAY(74,132,"Lote:","R","0","027,031")
					MSCBSAY(74,149,_LOTE_C,"R","0","022,027")
				Endif
				
				MSCBSAY(65,53,"KEEP AWAY FROM FOODS AND MEDICINES","R","0","030,030")
				
				MSCBSAY(60,50,SB1->B1_XNEMBI+"    "+ SB1->B1_XDCLASI+"    "+SB1->B1_ONU,"R","0","027,026")
				
				MSCBSAY(53,13,"Mix Ratio  :","R","0","027,031")
				
				MSCBSAY(53,47,SB1->B1_REMISTI,"R","0","022,027")
				
				
				MSCBSAY(46,13,"Coumpounds:","R","0","027,031")
				MSCBSAY(46,47,SB1->B1_COMPOSI,"R","0","021,027")
				
				MSCBSAY(29,13,"Preparation:","R","0","027,031")
				
				cMemo     := SB1->B1_MODOPRI
				nMemCount := MlCount(cMemo,90)
				If nMemCount > 0
					Li:=39
					For nLoop := 1 To 5
						cLinha := MemoLine( OEMTOANSI(cMemo), 90,nLoop,,.T.)
						// retira acentos e cedilha do texto
						cLinha := STRTRAN(cLinha,"ใ","a")
						cLinha := STRTRAN(cLinha,"๕","o")
						cLinha := STRTRAN(cLinha,"็","c")
						cLinha := STRTRAN(cLinha,"แ","a")
						cLinha := STRTRAN(cLinha,"้","e")
						cLinha := STRTRAN(cLinha,"โ","a")
						cLinha := STRTRAN(cLinha,"ํ","i")
						cLinha := STRTRAN(cLinha,"๓","o")
						cLinha := STRTRAN(cLinha,"๚","u")
					
						MSCBSAY(Li,47,cLinha,"R","0","021,026")
						Li:=Li-5
					Next nLoop
				EndIf
				
				MSCBSAY(12,13,"Recommended Use:","R","0","027,032")
				MSCBSAY(14,47,"Please follow guide lines from product data sheet. Any further question do not hesitate to contact  ","R","0","021,024")
				MSCBSAY(10,47,"the technical dept of Gail Arquitetura em Ceramica Ltda. ","R","0","021,024")
				
				MSCBBOX(08,12,71,180)
				MSCBLineH(08,45,59,3)    // y x y
				MSCBLineV(59,12,180,3)
				MSCBLineV(50,12,180,3)
				MSCBLineV(44,12,180,3)
				MSCBLineV(18,12,180,3)   // y x x
				
				MSCBEND()
				MSCBCLOSEPRINTER()
				
			ENDIF
			
			// IMPRIME AS ETIQS DOS COMPONENTES DO KIT
			//	Estrutura(SZ9->Z9_PRODUTO)
			
			dbselectarea("SB1")
			_NIMP++
			
		END
		
	Else
		
		msgstop(oemtoansi("Produto nใo encontrado!"))
		
	End
	
End

Set Century Off

dbselectarea("SB1")
dbclosearea()

dbselectarea("SAH")
dbclosearea()

dbselectarea("SC2")
dbclosearea()

dbselectarea("SZ2")
dbclosearea()

Return
