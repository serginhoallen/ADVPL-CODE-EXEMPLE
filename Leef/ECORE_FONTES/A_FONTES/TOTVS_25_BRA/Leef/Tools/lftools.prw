/*
###############################
##### AREA CSS LEEF ###########
###############################
*/
Static cCSSTXT := ;
' QPushButton {background-image: url(rpo:LeefLg2.png);background-repeat: none; margin: 2px;'+;
'           border-style: outset;'+;
' 		  border-width: 2px;'+;
' 		  border: 1px solid #C0C0C0;'+;
' 		  border-radius: 0px;'+;
' 		  border-color: #C0C0C0;'+;
' 		  font: bold 12px Arial;'+;
' 		  padding: 6px; }'+;
' QPushButton:pressed { background-color: #01333A;border-style: inset;}'+;
' QStatusBar {background-color:#01333A;background-image: url(rpo:LeefLg2.png);background-repeat: none;}'+;
' QDialog { background-image: url(rpo:LeefLg1.png);background-repeat: none; background-color: #269E97;}'

user function LerCss(cArquivo)
	local aRet     := ''
	local cLinha   := ''
	local nHandle  := ft_fUse(cArquivo)
	if nHandle = -1
		return aRet
	endif
	ft_fGoTop()
	while !(ft_fEof())
		cLinha := ft_FreadLn()
		aRet+=cLinha
		ft_fSkip()
	enddo
	ft_fUse()
return aRet

USer Function LeefCSS(n_Opc)
//U_LERCSS("\Leef.css")
if n_Opc == 1
	CSSDictAdd( "TGet",cCSSTXT)
	CSSDictAdd( "TSay",cCSSTXT)
	CSSDictAdd( "TGroup",cCSSTXT)
	CSSDictAdd( "TWBrowse",cCSSTXT)
	CSSDictAdd( "TButton",cCSSTXT)
	CSSDictAdd( "SButton",cCSSTXT)
	CSSDictAdd( "TBrowseButton",cCSSTXT)
	CSSDictAdd( "TBtnBmp",cCSSTXT)
	CSSDictAdd( "TBtnBmp2",cCSSTXT)
	CSSDictAdd( "THButton",cCSSTXT)
	CSSDictAdd( "TCBrowse",cCSSTXT)
	CSSDictAdd( "BrGetDDb",cCSSTXT)
	CSSDictAdd( "MsBrGetDBase",cCSSTXT)
	CSSDictAdd( "MsSelBr",cCSSTXT)
	CSSDictAdd( "TSBrowse",cCSSTXT)
	CSSDictAdd( "TWBrowse",cCSSTXT)
	CSSDictAdd( "VCBrowse",cCSSTXT)
	CSSDictAdd( "TCColumn",cCSSTXT)
	CSSDictAdd( "TCheckBox",cCSSTXT)
	CSSDictAdd( "TComboBox",cCSSTXT)
	CSSDictAdd( "TFolder",cCSSTXT)
	CSSDictAdd( "TGrid",cCSSTXT)
	CSSDictAdd( "TGroup",cCSSTXT)
	CSSDictAdd( "TListBox",cCSSTXT)
	CSSDictAdd( "TMeter",cCSSTXT)
	CSSDictAdd( "TMsgBar",cCSSTXT)
	CSSDictAdd( "TMsgItem",cCSSTXT)
	CSSDictAdd( "TMultiGet",cCSSTXT)
	CSSDictAdd( "TPanel",cCSSTXT)
	CSSDictAdd( "TRadMenu",cCSSTXT)
	CSSDictAdd( "TScrollArea",cCSSTXT)
	CSSDictAdd( "TScrollBox",cCSSTXT)
	CSSDictAdd( "TSimpleEditor",cCSSTXT)
	CSSDictAdd( "TSlider",cCSSTXT)
	CSSDictAdd( "TSpinBox",cCSSTXT)
	CSSDictAdd( "TSplitter",cCSSTXT)
	CSSDictAdd( "TToolBox",cCSSTXT)
	CSSDictAdd( "TTree",cCSSTXT)
else
	CSSDictAdd( "TGet","")
	CSSDictAdd( "TSay","")
	CSSDictAdd( "TGroup","")
	CSSDictAdd( "TWBrowse","")
	CSSDictAdd( "TButton","")
	CSSDictAdd( "SButton","")
	CSSDictAdd( "TBrowseButton","")
	CSSDictAdd( "TBtnBmp","")
	CSSDictAdd( "TBtnBmp2","")
	CSSDictAdd( "THButton","")
	CSSDictAdd( "TCBrowse","")
	CSSDictAdd( "BrGetDDb","")
	CSSDictAdd( "MsBrGetDBase","")
	CSSDictAdd( "MsSelBr","")
	CSSDictAdd( "TSBrowse","")
	CSSDictAdd( "TWBrowse","")
	CSSDictAdd( "VCBrowse","")
	CSSDictAdd( "TCColumn","")
	CSSDictAdd( "TCheckBox","")
	CSSDictAdd( "TComboBox","")
	CSSDictAdd( "TFolder","")
	CSSDictAdd( "TGrid","")
	CSSDictAdd( "TGroup","")
	CSSDictAdd( "TListBox","")
	CSSDictAdd( "TMeter","")
	CSSDictAdd( "TMsgBar","")
	CSSDictAdd( "TMsgItem","")
	CSSDictAdd( "TMultiGet","")
	CSSDictAdd( "TPanel","")
	CSSDictAdd( "TRadMenu","")
	CSSDictAdd( "TScrollArea","")
	CSSDictAdd( "TScrollBox","")
	CSSDictAdd( "TSimpleEditor","")
	CSSDictAdd( "TSlider","")
	CSSDictAdd( "TSpinBox","")
	CSSDictAdd( "TSplitter","")
	CSSDictAdd( "TToolBox","")
	CSSDictAdd( "TTree","")
Endif
return


User Function SPCLASSM()
//Exemplo de objeto
oMsDialog := MSDialog():New(180,180,550,700,'Exemplo MSDialog',,,,,CLR_BLACK,CLR_WHITE,,,.T.)

//Parametro 1 - Objeto
//Parametro 2 - Se verdadeiro (.T.) retorna todos os parametros, inclusive os parâmetros herdados de outras classes, adiciona o nome da classe na 3ª coluna do array
aMethods := ClassMethArr(oMsDialog, .T.)
cMethods := PadR("METHOD", 30) + "|OWNER" + CRLF

//Concateno todas as informações
For nI := 01 To Len(aMethods)
    cMethods += PadR(AllTrim(aMethods[nI, 01]), 30) + "|" + AllTrim(aMethods[nI, 03]) + CRLF
Next nI
 
//Salvo
MemoWrite("c:\temp\MSDialog_Methods.txt", cMethods) //Salva resultado da ClassMethArr
 
Return .t.
