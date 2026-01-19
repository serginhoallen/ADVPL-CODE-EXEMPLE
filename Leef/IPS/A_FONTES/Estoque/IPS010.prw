#include "rwmake.ch"

User Function IPS010()
/*
SetPrvt("CPERG,_CPORTA,CCODP,PRODUTO,NOTA,_SALIAS")
SetPrvt("AREGS,I,J,")

/*
IPS003   : Autor   : Paola       Data  22.05.07
Descrição : Rotina de impressao de etiquetas codigo de Barras
: do cadastro de produtos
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
cCodP := mv_par01 + space(4)


	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+cCodP)
	cPRODUTO:=LEFT(SB1->B1_CODBAR,12)
	cUni    :=Sb1->b1_UM
	cCodigo :=alltrim(Sb1->b1_cod)
	
	
	
	DbSelectArea("SB5")
	DbSetOrder(1)
	DbSeek(xFilial("SB5")+cCodP)
	cNOME    :=Padc(alltrim(Sb5->b5_ceme),50)  // ERA 30
	CNOME    :=SUBSTR(SB5->B5_CEME,1,44)
	
	cNome2   := Padc(cNome,30)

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
		nEspacos := nEspacos * 3
	EndIf
	
	cAnp     := SB5->B5_ANP
	cDataBase:= GravaData(DdataBase,.f.)
	cFab     := substr(cDataBase,1,2) +"/" +substr(cDataBase,3,2) +"/" +substr(cDataBase,5,2)
    
	IF empty(Sb5->b5_prazo)
		cano:=year(ddataBase) + 5
	 
	Else
		cano:=year(ddataBase) + Val(SB5->B5_Prazo)
	Endif
   	
	cValid   := substr(cDatabase,1,2) +"/" +substr(cDatabase,3,2) +"/" +substr(alltrim(str(cano)),3,2)

	cDescTe  := alltrim(Sb5->b5_DescTec) // composicao
	cMens    := Trim(Sb5->b5_Mensag)
	
//	MSCBPRINTER("S600",_cPorta,NIL,42,.f.,,,,,,.T.) //Seta tipo de impressora no padrao ZPL
	MSCBPRINTER("S500-8",_cPorta,NIL,42,.f.,,,,,,.T.) //Seta tipo de impressora no padrao ZPL
	// 1      2     3   4  5   6    7   8   9   10
	MSCBCHKSTATUS(.F.)
	MSCBBEGIN(val(mv_par02),3)	 //Inicio da Imagem da Etiqueta

//	MSCBSAY(05,05,cUni    ,"B","N","020,010",.t.) //Imprime Texto
//	MSCBSAY(08,05,cCodigo ,"B","N","020,010",.t.) //Imprime Texto
//	MSCBSAY(11,05,cAnp    ,"B","N","020,010",.t.) //Imprime Texto


	MSCBSAY(05,21,cUni    ,"B","N","020,010",.t.) //Imprime Texto
	MSCBSAY(08,21,cCodigo ,"B","N","020,010",.t.) //Imprime Texto
	MSCBSAY(11,21,cAnp    ,"B","N","020,010",.t.) //Imprime Texto


//	MSCBSAYBAR(20,10,cPRODUTO,"I","C",10,.t.,.t.,,,3,6,.t.)
//	MSCBSAYBAR(17,10,               cPRODUTO,"I","C",10,.t.,.t.,,,3,6,.t.)
//                                           
//  
	//-- Jeferson Dambros - 19/03/12
	/*
	MSCBSAYBAR(09,10,cPRODUTO       ,;
											"I",; // rotacao
											"C",; // tipo de codigo de barra - neste caso code 128
											10,;  // altura
											.t.,; //Imprime dígito de verificação 
											.t.,; // Imprime a linha de código 
											   ,; // Imprime a linha de código acima das barras 
											    ,; // Utilizado no code128 
											 3,; // Largura da barra mais fina em pontos default 3
											 5,; // Relação entre as barras finas e grossas em pontos default 2
											 .t.,; // Compacta o código de barra 
											 ,; // Serializa o código 
											 ,; // Incrementa quando for serial positivo ou negativo
											  ) // Coloca zeros a esquerda no numero serial 
    */     
    //--
	MSCBSAYBAR	( 09, 10, cPRODUTO ,"I"      ,"MB04"   ,10      ,.T.     ,.T.    ,.F.       ,           ,3        ,5    ,          ,      ,      ,     )	

//	MSCBSAYBAR(20,22,AllTrim(SB1->B1_CODBAR),"N","C",13,.f.,.t.,,,3,2,.t.) 

	//MSCBSAY(10,050,cNOME ,"B","C","120,030",.t.)//Imprime Texto - anterior

//	MSCBSAY(10,050,cNOME ,"B","C","110,020",.t.)  //Imprime Texto alterei - Joel 08/02/08 

//  Usei nEspacos para Centralizar - Joao Mattos
	//MSCBSAY(10,050+nEspacos,cNOME ,"B","C","110,020",.t.)  //Imprime Texto alterei - Joel 08/02/08 
//    MSCBSAY(10,050,cNOME ,"B","C","110,020",.t.)  //Imprime Texto alterei - Joel 08/02/08 
    MSCBSAY(10,031,cNOME ,"B","C","110,020",.t.)  //Imprime Texto alterei - Joel 08/02/08 


	//ALTERADO ULISSES  MSCBSAY(10,070,cNOME ,"B","C","120,030",.t.) //Imprime Texto
//	MSCBSAYMEMO   (25,35,130,10,cDescTE,"B","C","15,5",.t.,"J")

	//MSCBSAYMEMO   (25,30,130,10,cDescTE,"B","C","15,5",.t.,"J")
	MSCBSAYMEMO   (25,30,125,10,cDescTE,"B","C","15,5",.t.,"J")
//	nLin:= 55
	nLin:= 60 //48 - jeferson dambros - 19/03/12
	
	MSCBSAY(nLin,140,cMens,"B","N","019,010",.t.)

	If !Empty(MV_PAR04 )
		MSCBSAY(nlin,097,"Lote :     " ,"B","N","018,010",.t.)
		MSCBSAY(nlin,087,MV_PAR04      ,"B","N","018,010",.t.)
    EndIf
	MSCBSAY(nlin,045,"Fabricacão:" ,"B","N","018,010",.t.)
	MSCBSAY(nlin,031,cfab          ,"B","N","018,010",.t.)
                             
    // Bloqueado em 11/12/08 por solicitacao (Valerio)
	//MSCBSAY(nLin,045,"Validade:"   ,"B","N","018,010",.t.)
	//MSCBSAY(nLin,031,cValid         ,"B","N","018,010",.t.)

	MSCBEND() //Fim da Imagem da Etiquet
	MSCBCLOSEPRINTER()
	

Return

/*
Parâmetros:
nXmm = Posição X em Milímetros
nYmm = Posição Y em Milímetros
nLMemomm = Tamanho da 1 linha do campo memo em Milímetros
nQLinhas = Quantidade de linhas
cTexto = String a ser impressa
cRotação = String com o tipo de Rotação (N,R,I,B)
cFonte = String com o tipo de Fonte (A,B,C,D,E,F,G,H,0)
cTam = String com o tamanho da Fonte
[lReverso]= lógica se imprime em reverso quando tiver
sobre um box preto
[cAlign] = String com o tipo de Alinhamento do memo
L - Esquerda
R - Direita
C - Centro
J - Margem a margem (justificado)
Exemplo:
MSCBSAYMEMO (1,10,8,4,cTexto,"N","A","9,5",.f.,"C")


//N - normal
//R - cima para baixo
//I - invertido
//B - baixo para cima (vertical)
//Zebra: (A,B,C,D,E,F,G,H,0) 0(zero)- fonte escalar
//cTam = String com o tamanho da Fonte
//xemplos:
//MSCBSAY(15,3,"MICROSIGA ","N","C","018,010",.t.)
//MSCBSAY(15,3,"MICROSIGA ","N","C","018,010",.t.,.t.,"3",.t.)

//[nAltura] = Altura do código de Barras em Milímetros
//*[ lDigver] = Imprime dígito de verificação
//[lLinha] = Imprime a linha de código
//*[lLinBaixo] = Imprime a linha de código acima das barras
//[cSubSetIni]= Utilizado no code128
//[nLargura] = Largura da barra mais fina em pontos default 3
//[nRelacao] = Relação entre as barras finas e grossas em pontos
//default 2
//[lCompacta] = Compacta o código de barra
//[lSerial] = Serializa o código
//[cIncr] = Incrementa quando for serial positivo ou negativo
//*[lZerosL] = Coloca zeros a esquerda no numero serial


//Exemplo:
//MSCBSAYBAR(20,22,AllTrim(SB1->B1_CODBAR),"N","C",13)


MSCBEND() //Fim da Imagem da Etiquet
MSCBCLOSEPRINTER()



/*
Funcao      : VALIDPERG    Autor : Fernando Alves         Data : 05/04/99
Descrição   : Verifica as perguntas incluindo-as caso não existam
Modificacoes: Julio Jacovenko, 10/12/99
Motivo      : Para que a funcao fique generica
*/
Static Function ValidPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR("IPS003",10)
aRegs :={}
aAdd(aRegs,{cPerg,"01","Produto                 ?","mv_cha","C",11,0,0,"G","","mv_par01","","ZZZZZZZZZZZzzzz","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Quantidade de etiquetas ?","mv_chb","C",03,0,0,"G","","","","001","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Qual a Porta            ?","mv_chc","N",01,0,0,"C","","mv_par03","COM1","" ,"","COM2","","","LPT1","","","LPT2","","","",""})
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


