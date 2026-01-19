#include "rwmake.ch"

User Function IPS003()
/*
SetPrvt("CPERG,_CPORTA,CCODP,PRODUTO,NOTA,_SALIAS")
SetPrvt("AREGS,I,J,")

/*
IPS003   : Autor   : Paola       Data  22.05.07
Descrição : Rotina de impressao de etiquetas codigo de Barras
: do cadastro de produtos
*/

/*
IPS003   : Autor   : Viviane       Data  03.04.19
Descrição : Adicionados os parametros IP_QUIM e IP_CRQ para controle do
Engenheiro responsavel
*/
cPerg      := PADR("IPS003",10)  // Nome da Pergunte

/*
Verifica as perguntas selecionadas
mv_par01 == Codigo do Produto
mv_par02 == Quantidade de etiquetas
mv_par03 == Porta de saida COM1 / COM2 / LPT1 / LPT2
*/
ValidPerg()

IF ! Pergunte(cPerg,.T.)               // Pergunta no SX1
	Return
Endif
Processa({|| _Eti() })
Return

Static Function _Eti()

Local cNome2   := ""
Local nEspacos := 0
Local cQuim := AllTrim(GetNewPar("IP_QUIM"))
Local cCrq := AllTrim(GetNewPar("IP_CRQ"))


If     mv_par03 == 1
	_cPorta   := "COM1:9600,E,8,2" //"COM1:9600,e,7,2"  // Default
ElseIf mv_par03 == 2
	_cPorta    := "COM2:9600,e,7,2"
ElseIf mv_par03 == 3
	_cPorta    := "LPT1"
ElseIf mv_par03 == 4
	_cPorta    := "LPT2"
EndIf
// BUSCA CODIGO DE BARRAS DO PRODUTO NO SB1
cValid:=""
cCodP := mv_par01 + space(4)
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cCodP)

	PRODUTO:=LEFT(SB1->B1_CODBAR,13)//jeferson dambros - 12
	//NOME   := PADC(Sb1->b1_desc,40)  
	
  
	DbSelectArea("ZZA")
	DbSetOrder(1)
	DbSeek(xFilial("ZZA")+SB1->B1_EMBALAG)

    cEmbala:=ZZA->ZZA_DESCRI 
	
	DbSelectArea("SB5")
	DbSetOrder(1)
	DbSeek(xFilial("SB5")+cCodP)
	NOME    := LEFT( alltrim(Sb5->b5_ceme), 40 )
	//cAnp     := SB5->B5_ANP
   	cDataBase:= GravaData(DdataBase,.f.)
	cFab     := substr(cDataBase,1,2) +"/" +substr(cDataBase,3,2) +"/" +substr(cDataBase,5,2)
    
	IF empty(Sb5->b5_prazo)
		cano:=year(ddataBase) + 5
	 
	Else
		cano:=year(ddataBase) + Val(SB5->B5_Prazo)
	Endif
   	
	cValid   := substr(cDatabase,1,2) +"/" +substr(cDatabase,3,2) +"/" +substr(alltrim(str(cano)),3,2)
   	
	MSCBPRINTER("S300",_cPorta,NIL,45,.f.,,,,,,.T.) //Seta tipo de impressora no padrao ZPL
	
	// 1      2     3   4  5   6    7   8   9   10
	MSCBCHKSTATUS(.F.)
	MSCBBEGIN(val(mv_par02),3 , 45 )
	  //linha ,coluna
//	MSCBSAY(04,10,NOME ,"N","D","080,011",.T., ,,.F.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)


	cNome2   := Padc(Trim(NOME),40)

	nEspacos := 0
	While .t.
		If Left(cNome2,1) == Space(1)
			nEspacos ++
			cNome2 := Substr(cNome2,2)
		Else
			Exit
		EndIf
	EndDo
	If nEspacos > 0
		nEspacos := nEspacos * 1.5
	EndIf
   
    MSCBSAY(45,08,cCodP ,"N","C","018,010",.t.) //CH62159

    nTNome := 0
    nTNome := 56 - Len(AllTrim(NOME)) 
    nTNome := nTNome/2
    	
   // If Len( nome ) < 22        
		//MSCBSAY(04,12, NOME ,"N","C","80,12",.T., ,,.F.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)
	MSCBSAY(nTNome,12,  alltrim(NOME) ,"N","C","80,12",.T.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)
   // Else
	//MSCBSAY(04,12, NOME ,"N","C","80,12",.T., ,,.F.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)    
//	MSCBSAY(nTNome,12,  alltrim(NOME) ,"N","C","80,12",.T.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)    
 //   EndIf
   
    /*                                  
	If Len( nome ) < 22        
		
		MSCBSAY(04,12,NOME ,"N","C","100,16",.T., ,,.F.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)
    Else
		MSCBSAY(04,12,NOME ,"N","D","80,11",.T., ,,.F.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.) 
		   
    EndIf
	*/		
//	
    //MSCBSAY(04,12,NOME ,"N","D","80,15",.T., ,,.F.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)
           //1  2  3     4   5    6  7     8  9 10
	//Leef - chamdo 35237 - koliveira - 25/10/2018 09:00: 
	//	alterado o Quimico responsável de Juliano Julião para José Armando Mainieri 
	//  e CRM de 05303208 para 05302095
	//==============================================================================
	//MSCBSAY(08,20,"Quimico Responsavel Eng.José Mainieri","N","C","018,010",.t.)
	//MSCBSAY(15,24,"CRQ n. 05302095 - 5 Regiao","N","C","018,010",.t.)
	//MSCBSAY(20,28,"CNPJ:92678432/0001-74","N","C","018,010",.t.) 
	
	//MSCBSAY(08,20,"Quimico Resp. Eng." + cQuim,"N","C","018,010",.t.)
	MSCBSAY(08,20,"Quimico Resp." + cQuim,"N","C","018,010",.t.) // CH52159
	MSCBSAY(15,24,"CRQ n. "+cCRQ+" - 5 Regiao","N","C","018,010",.t.)
	MSCBSAY(20,28,"CNPJ:92678432/0001-74","N","C","018,010",.t.) 
	
	//MSCBSAY(08,20,"Quimico Responsavel Eng.Fernando Pozza","N","C","018,010",.t.)
	//MSCBSAY(15,24,"CRQ n. 05302092 - 5 Regiao","N","C","018,010",.t.)
	//MSCBSAY(20,28,"CNPJ:92678432/0001-74","N","C","018,010",.t.)
	
	MSCBSAY(26,35,cEmbala         ,"N","C","020,012",.t.)
	                                                  
	
	If !Empty(MV_PAR04 )
		MSCBSAY(20,39,"Lote :     " ,"N","C","020,012",.t.)
		MSCBSAY(40,39,MV_PAR04      ,"N","C","020,012",.t.)
	EndIf
		                                                          
	MSCBSAY(20,42,"Fabricacao:" ,"N","C","020,012",.t.)
	MSCBSAY(40,42,cfab          ,"N","C","020,012",.t.)

    // Bloqueado por solicitacao em 11/12/08 (Valerio)
	//MSCBSAY(20,42,"Validade:"   ,"N","C","020,012",.t.)
	//MSCBSAY(40,42,cValid         ,"N","C","020,012",.t.)
	
//	MSCBSAYBAR(20,45,PRODUTO,"MB07","C",8.36,.f.,.t.,.f.,,2,1,.f.,.f.,"0",.f.)
//	MSCBSAYBAR(15,46,PRODUTO,"MB07","C",8.36,.t.,.t.,.f.,,2,2,.t.,.f.,"0",.f.)

	//MSCBSAYBAR(17,46,PRODUTO,"N","C",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.) // Jeferson Dambros - 19/02/12 
	//MSCBSAYBAR(nXmm, nYmm, cConteudo, cRotacao, cTypePrt, nAltura, lDigVer, lLinha, lLinBaixo, cSubSetIni, nLargura, nRelacao, lCompacta, lSerial, cIncr, lZerosL)
	MSCBSAYBAR	( 17, 46, PRODUTO ,"N"      ,"MB04"   ,10      ,.T.     ,.T.    ,.F.       ,           ,3        ,2    ,          ,      ,      ,     )	

//	MSCBSAYBAR(23,22,Strzero(nX,10),"MB07","C",8.36,.F.,.T.,.F.,,2,1)
	MSCBEND() //Fim da Imagem da Etiquet
	MSCBCLOSEPRINTER()

Return

/*
Funcao      : VALIDPERG    Autor : Fernando Alves         Data : 05/04/99
Descrição   : Verifica as perguntas incluindo-as caso não existam
Modificacoes: Julio Jacovenko, 10/12/99
Motivo      : Para que a funcao fique generica
*/

Static Function ValidPerg()
local j
local i
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR("IPS003",10)
aRegs :={}
aAdd(aRegs,{cPerg,"01","Produto                 ?","mv_cha","C",11,0,0,"G","","mv_par01","","ZZZZZZZZZZZzzzz","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Quantidade de etiquetas ?","mv_chb","C",3,0,0,"G","","mv_par02","","001","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Qual a Porta            ?","mv_chc","N",1,0,0,"C","","mv_par03","COM1","" ,"","COM2","","","LPT1","","","LPT2","","","",""})
//aAdd(aRegs,{cPerg,"04","Lote                    ?","mv_chd","C",10,0,0,"G","","mv_par04","","ZZZZZZZZZZZzzzz","","","","","","","","","","","","",""})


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


