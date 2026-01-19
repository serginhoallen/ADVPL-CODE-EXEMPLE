#Include "Protheus.ch"

User Function C2FATG01()

	Local cPort:= Space(4)
	Local nOpc := 0
	Local nX   := 0
	Local nQtde:= 1
	Local aAreas:= {}
	Local aCombo:= {}
	Local oDlg  
    Local cPerg:="C2FATG01"
///	AADD(aAreas, GetArea()) 
	                   
	//Garante que estแ posicionada na tabela
	DbSelectArea("SF2")
    
    AjustaSX1(cPerg)
    
	//Caso seja no documento de saํda, precisa posicionar corretamente
/*
	If FunName() == "MATA460A" .And. SC9->(!EoF())
		SF2->(DbSetOrder(1)) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
		SF2->(DbSeek(xFilial("SF2")+SC9->(C9_NFISCAL+C9_SERIENF)))
    Else 
*/
	If ! (FunName() == "MATA460A" .And. SC9->(!EoF())) .and. !(FunName() == "VED172" )
    	Pergunte(cPerg,.T.) 
		SF2->(DbSetOrder(1)) //F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
		If !SF2->(DbSeek(xFilial("SF2")+mv_par01))
           Alert("Nota Fiscal nใo localizada")
           Return
        Endif
	EndIf

	//Portas possํveis
	AADD(aCombo, "LPT1")
	AADD(aCombo, "LPT2")
	AADD(aCombo, "LPT3")
	AADD(aCombo, "COM1")
	AADD(aCombo, "COM2")
    


	DEFINE MSDIALOG oDlg TITLE "Impressใo NF " + SF2->F2_DOC FROM 0,0 TO 210,200 PIXEL

		@ 010,010 Say "Quantidade:" 		PIXEL OF oDlg
		@ 020,010 MSGet nQtde Size 80,09 	PIXEL OF oDlg PICTURE "@E 9999" VALID NaoVazio(@nQtde)
		
		@ 040,010 Say "Porta de Impressใo:" PIXEL OF oDlg
		@ 050,010 COMBOBOX oCampo VAR cPort ITEMS aCombo SIZE 80,09 OF oDlg PIXEL
				
		@ 080,010 Button 	"Ok" 		Size 30,11 Action(nOpc := 1, oDlg:End())	PIXEL OF oDlg
		@ 080,060 Button 	"Cancelar"	Size 30,11 Action(oDlg:End())				PIXEL OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc == 1

		C2IMPRESS(nQtde, cPort)

	EndIf

/*
	For nX := 1 To Len(aAreas)
		RestArea(aAreas[nX])
	Next nX
*/	

Return

Static Function C2IMPRESS(nQtde, cPort)

	Local cRet := ""     
	
	cPort += ":9600,N,8,1" //Complemento de porta

	MSCBPRINTER("ALLEGRO",cPort) //Impressora Argox|Prestige

	MSCBCHKSTATUS(.F.)

	MSCBBEGIN(nQtde,4)

		MSCBSAY(76,76,"NF: " + AllTrim(SF2->F2_DOC),"R","2","004,003")
		MSCBSAY(26,76,"NF: " + AllTrim(SF2->F2_DOC),"R","2","004,003")

	cRet := MSCBEND()       

Return

//Revisao 000 - FABRICIO EDUARDO RECHE - 18/10/2013 - 'Criacao'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC2FATG01  บAutor  ณFabricio Cargnin    บ Data ณ  08/30/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjuste perguntas                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjustaSX1(cPerg)
********************************
Local nTam := TamSx3("F2_DOC")[1]

PutSx1(cPerg,"01","Nota Fiscal","","","mv_ch1","G",nTam,0,1,"C","","SF2","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})

Return
