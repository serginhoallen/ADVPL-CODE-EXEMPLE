#INCLUDE "PROTHEUS.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "rwmake.CH" 
#INCLUDE "MSGRAPHI.CH"
#INCLUDE "COLORS.CH"          
#Include "tbiconn.ch"
#Include "tbicode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FONT.CH" 
/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SF1140I บ Autor ณ Alexandre A. Lima   บ Data ณ 14/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que pergunta ao usuแrio no termino da inclusใo do    บฑฑ
ฑฑบ          ณdocumento de entrada se ele deseja imprimir as etiquetas dosบฑฑ
ฑฑบ          ณprodutos                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
*/

User Function etqvolume()

_cAlias := Alias()
_nRecno := Recno()
_nIndex := IndexOrd()
Private aItens		:= {}

DbSelectArea("SF1")
DbSetorder(1)

@ 100,100 To 150,450 Dialog oDlg Title OemToAnsi("Imprimir etiquetas?")
@ 005,010 Say OemToAnsi("Deseja Imprimir Etiquetas de C๓digo de Barras?")  Size 200,10
@ 005,130 BmpButton Type 1 Action FOk()
			
Activate Dialog oDlg Center

DbSelectArea(_cAlias)
DbSetorder(_nIndex)
Dbgoto(_nRecno)	

Return(.T.)

/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFOk()     บAutor  ณMicrosiga           บ Data ณ  01/27/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
*/

Static Function FOk()    

Dbselectarea("SD1")
Dbsetorder(1)
Set SoftSeek on
Dbseek(xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA)
Set SoftSeek off

_aPRODUTO:= {}

While !Eof() .and. SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA  == SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA

	dbselectarea("SB1")
	Dbsetorder(1)
	Dbseek(xfilial("SB1") + SD1->D1_COD)

	If !Empty(SB1->B1_QESOL)
		_nQuant := SD1->D1_QUANT/SB1->B1_QESOL   
	Else
		_nQuant := SD1->D1_QUANT
	Endif

	If _nQuant < 1
		_nQuant := 1
	Endif

	If int(_nQuant) != _nQuant //precisa verificar quando der n๚mero maior que 1 nใo inteiro
		_nQuat := int(_nQuant) + 1
	Endif

	dbSelectArea("SBE")
	dbSetOrder(10)
	dbSeek(xFilial("SBE") + SB1->B1_COD)

	For H := 1 TO _nQuant

		AADD(_aPRODUTO ,{SD1->D1_COD,SB1->B1_DESC,SBE->BE_LOCALIZ})

	Next

	Dbselectarea("SD1")
	Dbsetorder(1)
	Dbskip()	

Enddo

MSCBPRINTER("ARGOX","LPT1" ,          ,        ,.F. ,      ,       ,    ,        ,"Expedicao")
//	MSCBPRINTER("ARGOX","LPT1",,)//,.F.,,,,,,.t.,)
MSCBInfoEti("Entrada Pre Nota","30X100")
MSCBCHKSTATUS(.F.)
MSCBEND()

For I:= 1 to len(_aProduto)

	MSCBBEGIN(1,4)

	MSCBSAY(05,15,"SOL " + _aProduto[I,1],"N", "9", "02,02")
	MSCBSAY(05,13,SUBSTR(_aProduto[I,2],1,25),"N", "9", "01,01")
	MSCBSAY(05,11,SUBSTR(_aProduto[I,2],26,30)+ " - " + Alltrim(_aProduto[I,3]),"N", "9", "01,01")
	MSCBSAYBAR(05,01,AllTrim(_aProduto[I,1]),"N","MB07",7,.F.,.T.,.F.,,3,2,.F.)

	I++
	If I > len(_aProduto) 
		MSCBEND()					
		loop
	Endif

	MSCBSAY(39,15,"SOL " + _aProduto[I,1],"N", "9", "02,02")
	MSCBSAY(39,13,SUBSTR(_aProduto[I,2],1,25),"N", "9", "01,01")
	MSCBSAY(39,11,SUBSTR(_aProduto[I,2],26,30)+ " - " + Alltrim(_aProduto[I,3]),"N", "9", "01,01")
	MSCBSAYBAR(39,01,AllTrim(_aProduto[I,1]),"N","MB07",7,.F.,.T.,.F.,,3,2,.F.)

	I++
	If I > len(_aProduto) 
		MSCBEND()					
		loop
	Endif

	MSCBSAY(73,15,"SOL " + _aProduto[I,1],"N", "9", "02,02")
	MSCBSAY(73,13,SUBSTR(_aProduto[I,2],1,25),"N", "9", "01,01")
	MSCBSAY(73,11,SUBSTR(_aProduto[I,2],26,30)+ " - " + Alltrim(_aProduto[I,3]),"N", "9", "01,01")
	MSCBSAYBAR(73,01,AllTrim(_aProduto[I,1]),"N","MB07",7,.F.,.T.,.F.,,3,2,.F.)
	MSCBEND()					


Next I

MSCBCLOSEPRINTER()   	

Close(odlg)

Return (.T.)


/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ _GerEml  บAutor  ณ Alexandre A. Lima  บ Data ณ 16/06/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tratamento para workflow -> Envio de e-mail quando ha di-  บฑฑ
ฑฑบ          ณ vergencias no Recebimento Fiscal Pedido de Compra X Nota   บฑฑ
ฑฑบ          ณ Fiscal de Entrada.                                         บฑฑ
ฑฑบ          ณ Registro na Tabela E3                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Soldiesel                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
*/
Static Function _GerEml()

Private aArea     := GetArea()
Private aAreaSAN  := SAN->(GetArea())
Private cEvento   := "999" // Divergencia Ped. Compras X Nota Fiscal de Entrada --> TAB E3
Private cAccount  := GetMV("MV_RELACNT")
Private cPassword := GetMV("MV_RELAPSW")
Private cServer   := GetMV("MV_RELSERV")
Private cEmailde  := UsrRetMail(__cUserID)
Private cAssunto  := "Divergencias Ped. Compras X Nota Fiscal de Entrada."
Private cMensagem := ""
Private aCabecalho:= {}
Private aSend     := {}
Private cEmail    := GetMV("MV_SOLEMCO")

If Inclui
	cAssunto  := "Divergencias Ped. Compras X Nota Fiscal de Entrada.(Inclusใo)"
ElseIf Altera
	cAssunto  := "Divergencias Ped. Compras X Nota Fiscal de Entrada.(Altera็ใo)"
EndIf

aAdd( aCabecalho,SUBSTR(cUsuario,7,15))
		
Aadd(aSend,{cEmail,cAssunto})
	
If Len(aSend) > 0
		
		CorpoMens(@cMensagem,aCabecalho,aItens)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEnvio de E-mailณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nCont := 1 To Len(aSend)
			
			//"Enviando E-Mail para os responsแveis..."
			MsgRun("Enviando E-Mail para os responsแveis...","",;
			{ ||lSend:= TkSendMail(	cAccount,cPassword,cServer,cEmailde,;
			aSend[nCont][1],aSend[nCont][2],cMensagem,"") })
			
		Next nCont
		
Endif


RestArea(aAreaSAN)
RestArea(aArea)
Return(.T.)

/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CorpoMensบAutor  ณ Alexandre A. Lima  บ Data ณ 16/06/2010  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Montagem do Corpo de Mensagem Especifico para o Cliente.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Soldiesel                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
*/

Static Function CorpoMens(cMensagem,aCabecalho,aItens)

Local nCont  := 0

cMensagem += "<html>"
cMensagem += "<body>"

cMensagem += '<td>'
//---------------------------------------------------------------------------->largura       altura
cMensagem += '<p><img src="http://www.soldiesel.com.br" width="558" height="65"></p>'
cMensagem += '</td>'
cMensagem += '<p align="left"><b><font color="#000080" face="Arial" size="4">'
cMensagem += "Soldiesel Auto Pecas"
cMensagem += '</font></b></p>'

cMensagem += '<hr>'

// Nome Emp
cMensagem += '<p><font face="Arial"><b>'
cMensagem += "Diverg๊ncia de Nota Fiscal de Entrada"
cMensagem += '</b></font></p>'

cMensagem += '<p><font face="Arial"><b>'
cMensagem += "Dados: Soldiesel Comercio de Auto Pecas Ltda." // Dados
cMensagem += '</b></font></p>'


cMensagem += '<table border="1" width="100%">'

cMensagem += '<tr>'
cMensagem += '<td width="33%"><b><font size="2"> <font color="#0000FF" face="Verdana">'
cMensagem += "Usuแrio" //usuario
cMensagem += '</font> </font></b></td>'
cMensagem += '<td width="67%"><font face="Verdana" size="2">'
cMensagem += Iif(!Empty(aCabecalho[1]),aCabecalho[1],' ')
cMensagem += '</font></td>'
cMensagem += '</tr>'


cMensagem +='<tr>'
cMensagem += '<td width="50%"> </td>'
cMensagem += '<td width="50%"> </td>'
cMensagem += '</tr>'

cMensagem += '</table>'
cMensagem += '<table border="1" width="100%">'
cMensagem += '<tr>'
//                       12
cMensagem += '<td width="06%"><b><font color="#0000FF" face="Verdana" size="2">'
cMensagem += "Num. da NF" //Cabec Num Nota Fiscal
cMensagem += '</font></b>      </td>'

cMensagem += '<td width="02%"><b><font color="#0000FF" face="Verdana" size="2">'
cMensagem += "Item" //Item da NF
cMensagem += '</font></b>      </td>'

cMensagem += '<td width="06%"><b><font color="#0000FF" face="Verdana" size="2">'
cMensagem += "Produto" //Cod. Produto Com Divergencia
cMensagem += '</font></b>      </td>'

cMensagem += '<td width="06%"><b><font color="#0000FF" face="Verdana" size="2">'
cMensagem += "Pedido/Item" // Num Pedido + Item
cMensagem += '</font></b>      </td>'

cMensagem += '<td width="40%"><b><font color="#0000FF" face="Verdana" size="2">'
cMensagem += "Diverg๊ncias" //nome
cMensagem += '</font></b>      </td>'
/*
cMensagem += '<td width="12%"><b><font color="#0000FF" face="Verdana" size="2">'
cMensagem += "CNPJ" //cnpj
cMensagem += '</font></b></td>'
cMensagem +=   '</tr>'
*/

For nCont := 1 To Len(aItens)
	cMensagem += '<tr>'
	
	cMensagem += '<td width="05%"><font face="Verdana" size="2">'
	cMensagem += Iif(!Empty(aItens[nCont][1]),aItens[nCont][1],' ') //Num Nf
	cMensagem += '</font></td>'
	
	cMensagem += '<td width="02%"><font face="Verdana" size="2">'
	cMensagem += Iif(!Empty(aItens[nCont][2]),aItens[nCont][2],' ') //Item NF
	cMensagem += '</font></td>'
	
	cMensagem += '<td width="05%"><font face="Verdana" size="2">'
	cMensagem += Iif(!Empty(aItens[nCont][3]),aItens[nCont][3],' ') //Produto
	cMensagem += '</font></td>'
	
	cMensagem += '<td width="05%"><font face="Verdana" size="2">'
	cMensagem += Iif(!Empty(aItens[nCont][4]),aItens[nCont][4],' ') //Pedido
	cMensagem += '</font></td>'
	
	cMensagem += '<td width="40%"><font face="Verdana" size="2">'
	cMensagem += Iif(!Empty(aItens[nCont][5]),aItens[nCont][5],' ') //Divergencia
	cMensagem += '</font></td>'
	
	cMensagem +=   '</tr>'
Next nCont

cMensagem += '</table>'
cMensagem += '<p> </p>'

cMensagem += '</body>'

cMensagem += '</html>'

Return .T.
