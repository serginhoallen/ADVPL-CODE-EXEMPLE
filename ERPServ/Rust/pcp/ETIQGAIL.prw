#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ETIQgail บAutor  ณ Paulo  บ Data ณ  10/09/2015 			  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Etiquetas ZEBRA, tamanhos Pequeno e Grande                 บฑฑ
ฑฑบ          ณ para produtos Gail ALUMINOSO                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rust Engenharia e Resinar Materiais Compostos              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ETIQGAIL(_CTIPO,_NOPINI,_NOPFIM,_CPRODINI,_CPRODFIM,_CREIMP,_CQUANTREIMP)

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

/* 																			26/09/12 - GSR
aadd(aEmp,"GAIL GUARULHOS INDUSTRIA E COMERCIO LTDA")
aadd(aEmp,"Rua Cavadas, 988 | Guarulhos | Sao Paulo | Brasil")
aadd(aEmp,"Fone (+55)11 2423-2600 | Fax (+55)11 2423-2669")
aadd(aEmp,"SAC (+55)11 2423-2645 | Industria Brasileira")
aadd(aEmp,"CNPJ: 62.708.862/0001-20")
aadd(aEmp,"Fabricado por: CNPJ: 68.271.717/0001-03")
aadd(aEmp,"Quimico Responsavel do Fabricante")
aadd(aEmp,"CRQ 01103757 1a Regiao")
aadd(aEmp,"WWW.GAIL.COM.BR")
*/                          
aadd(aEmp,"GRESSIT REVESTIMENTOS INDUSTRIA E COMERCIO LTDA")   //aadd(aEmp,"GAIL GUARULHOS INDUSTRIA E COMERCIO LTDA")  25/02/14 GEORGE
aadd(aEmp,"Rua Cavadas, 988 | Guarulhos | Sao Paulo | Brasil")
aadd(aEmp,"Fone (+55)11 2423-2600 | Fax (+55)11 2423-2669")
aadd(aEmp,"SAC(+55)2423-2600 - Industria Brasileira | CNPJ: 62.708.862/0001-20")
aadd(aEmp,"Fabricado por: CNPJ: 68.271.717/0001-01")
aadd(aEmp,"Quimico Responsavel do fabricante - CRQ 01103757 1a Regiao")
aadd(aEmp,"WWW.GAIL.COM.BR")
aadd(aEmp,"")
aadd(aEmp,"")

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
				/*                                 26/09/12 - GSR
				MSCBSAY(67,53,aEmp[1],"R","0","016,019")
				MSCBSAY(65,55,aEmp[2],"R","0","016,017")
				MSCBSAY(63,54,aEmp[3],"R","0","016,017")
				MSCBSAY(61,57,aEmp[4],"R","0","016,017")
				MSCBSAY(59,65,aEmp[5],"R","0","016,017")
				MSCBSAY(57,58,aEmp[6],"R","0","016,017")
				MSCBSAY(55,61,aEmp[7],"R","0","016,017")
				MSCBSAY(53,66,aEmp[8],"R","0","016,017")
				MSCBSAY(51,67,aEmp[9],"R","0","016,020")
				*/
								
				MSCBSAY(67,45,aEmp[1],"R","0","016,019")
				MSCBSAY(65,45,aEmp[2],"R","0","016,017")
				MSCBSAY(63,45,aEmp[3],"R","0","016,017")
				MSCBSAY(61,45,aEmp[4],"R","0","016,017")
				MSCBSAY(59,45,aEmp[5],"R","0","016,017")
				MSCBSAY(57,45,aEmp[6],"R","0","016,017")
				MSCBSAY(55,45,aEmp[7],"R","0","016,017")
				MSCBSAY(53,45,aEmp[8],"R","0","016,017")
				MSCBSAY(51,45,aEmp[9],"R","0","016,020")					
				
				
	    		MSCBSAY(59,05,SB1->B1_ESPECIF,"R","0","024,033")  // teste paulo 11-01-2017
				MSCBSAY(40,10,SB1->B1_ESPECIF,"R","0","024,033")
				
				MSCBSAY(35,05,"Codigo:","R","0","021,025")
				MSCBSAY(35,15,_CPROD,"R","0","019,020")
				
				MSCBSAY(32,05,"Quantidade:","R","0","021,025")
				MSCBSAY(32,21,STR(_NQTD,9,3)+" "+_UN,"R","0","019,020")
				
				MSCBSAY(29,05,"Grupo Embalagem:","R","0","021,025")
				MSCBSAY(29,30,SB1->B1_XGREMB,"R","0","019,020")
				
				MSCBSAY(35,40,"Fabricacao:","R","0","021,025")
				MSCBSAY(35,55,dtoc(_FABRIC),"R","0","019,020")
				
				MSCBSAY(32,40,"Validade:","R","0","021,025")
				MSCBSAY(32,55,DTOC(_valid),"R","0","019,020")
				
				MSCBSAY(29,40,"Classe de Risco:","R","0","021,025")
				MSCBSAY(29,61,SB1->B1_CLARISC,"R","0","019,020")
				
				If !EMPTY(_LOTE_A)
					MSCBSAY(35,75,"Lote:","R","0","021,025")
					MSCBSAY(35,83,_LOTE_A,"R","0","019,020")
				Endif
				
				If !EMPTY(_LOTE_B)
					MSCBSAY(32,72,"Lote:","R","0","021,025")
					MSCBSAY(32,83,_LOTE_B,"R","0","019,020")
				Endif
				
				If !EMPTY(_LOTE_C)
					//MSCBSAY(29,72,"Lote:","R","0","021,025")
					MSCBSAY(29,83,_LOTE_C,"R","0","019,020")
				Endif
				
				MSCBSAY(22,19,"NAO TRANSPORTAR JUNTO A ALIMENTOS E MEDICAMENTOS","R","0","021,025")
				MSCBSAY(05,14,RTRIM(SB1->B1_XNEMB)+" "+RTRIM(SB1->B1_XDCLASS)+" "+RTRIM(SB1->B1_ONU),"R","0","019,023")
				
				MSCBSAY(15,07,"Composicao:","R","0","019,023")
				MSCBSAY(15,30,SB1->B1_COMPOSI,"R","0","020,019")
				
	
				MSCBSAY(10,07,"Preparacao e Uso:","R","0","019,023")
				MSCBSAY(10,30,"Conforme descrito na embalagem do produto ou Boletim Tecnico","R","0","020,019")      // Paulo Cesar 16/10/2014
				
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
			
				MSCBSAY(132,92,aEmp[1],"R","0","028,029")
				MSCBSAY(129,92,aEmp[2],"R","0","019,020")
				MSCBSAY(126,92,aEmp[3],"R","0","019,020")
				MSCBSAY(123,92,aEmp[4],"R","0","019,020")
				MSCBSAY(120,92,aEmp[5],"R","0","019,020")
				MSCBSAY(117,92,aEmp[6],"R","0","019,020")
				MSCBSAY(114,92,aEmp[7],"R","0","019,020")
				MSCBSAY(117,92,aEmp[8],"R","0","019,020")
				MSCBSAY(115,92,aEmp[9],"R","0","022,022")         
			
				MSCBSAY(107,0,SB1->B1_ESPECIF,"R","0","034,045")
	   	 //     MSCBSAY(110,(10-len(RTRIM(SB1->B1_ESPECIF))/2),SB1->B1_ESPECIF,"R","0","034,045")
				
				MSCBSAY(102,5,"Codigo:","R","0","027,031")
				MSCBSAY(102,20,_CPROD,"R","0","022,027")
				
				MSCBSAY(97,5,"Quantidade:","R","0","027,031")
				MSCBSAY(97,27,STR(_NQTD,9,3)+" "+_UN,"R","0","022,027")
				
			//	MSCBSAY(74,15,"Grupo Embalagem:","R","0","027,031")
			//	MSCBSAY(74,46,SB1->B1_XGREMB,"R","0","022,027")
				
				MSCBSAY(102,65,"Fabricacao:","R","0","027,031")
				MSCBSAY(102,85,dtoc(_FABRIC),"R","0","022,027")
				
				MSCBSAY(97,65,"Validade:","R","0","027,031")
				MSCBSAY(97,85,dtoc(_valid),"R","0","022,027")
				
			//	MSCBSAY(74,75,"Classe de Risco:","R","0","027,031")
			//	MSCBSAY(74,102,SB1->B1_CLARISC,"R","0","022,027")
				
				If !EMPTY(_LOTE_A)
					MSCBSAY(102,122,"Lote:","R","0","027,031")
					MSCBSAY(102,134,_LOTE_A,"R","0","022,027")
				Endif
				
				If !EMPTY(_LOTE_B)
					MSCBSAY(97,122,"Lote:","R","0","027,031")
					MSCBSAY(97,134,_LOTE_B,"R","0","022,027")
				Endif
				
				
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
