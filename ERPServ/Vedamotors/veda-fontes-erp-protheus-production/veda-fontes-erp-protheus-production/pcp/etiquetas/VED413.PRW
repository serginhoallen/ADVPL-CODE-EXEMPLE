#include "rwmake.ch"
#include "PROTHEUS.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED413 บ Autor ณ Willian Wamser        บ Data ณ  10/05/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo de barras especํfica para  บฑฑ
ฑฑบ          ณ a Athena SPA da Itแlia.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*OBS: Para ver como funciona as funcionalidades de impressใo em impressoras termicas,
consultar os fontes padr๕es do Protheus mscbimp.prx e mscblPL.prx.
Para funcionalidades de QR Code consultar os manuais da impressora desejada.
Para a Argox e DATAMAX ALLEGRO FLEX, temos os manuais das linguagens PPLA e DPL, no
diret๓rio: S:\Programa็ใo*/

User Function VED413()
	******************************************
	Local nQtdeEtiq:=0
	Local i:=1
	Local lRet:=.T.
	Local aProduto:={}

	Private cPerg  := "VED413"
	Private lAutUser:=.F.

	DbSelectArea("Z41")

	fAjusSX1(cPerg)

	If(Pergunte(cPerg,.T.))

		aProduto:=fConsSA7(mv_par01)


		If(Empty(mv_par01) .or. mv_par01=='')
			Aviso("Inconsist๊ncia","Por favor,preencha o c๓digo do produto a ser impresso.",{"Ok"})
			U_VED413()
			Return
		ElseIf(!aProduto[1])
			Aviso("Inconsist๊ncia","O produto mencionado no parโmetro nใo foi vinculado com a Athena S.p.a na tela de 'Produto X Cliente'.",{"Ok"})
			U_VED413()
			Return
		ElseIf (Empty(mv_par02) .or. mv_par02=='')
			Aviso("Inconsist๊ncia","Por favor, preencha o n๚mero de s้rie inicial",{"Ok"})
			U_VED413()
			Return
		ElseIf (len(mv_par02)<4)
			Aviso("Inconsist๊ncia","Por favor, o n๚mero de s้rie inicial deve ter no mํnimo 4 digํtos.",{"Ok"})
			U_VED413()
			Return
		ElseIf(Empty(mv_par03) .or. mv_par03=='')
			Aviso("Inconsist๊ncia","Por favor, preencha o n๚mero de s้rie final",{"Ok"})
			U_VED413()
			Return
		ElseIf (len(mv_par03)<4)
			Aviso("Inconsist๊ncia","Por favor, o n๚mero de s้rie final deve ter no mํnimo 4 digํtos.",{"Ok"})
			U_VED413()
			Return
		ElseIf(Val(mv_par03)<Val(mv_par02))
			Aviso("Inconsist๊ncia","Por favor, verifique o n๚mero de s้rie final, ele nใo pode ser menor que o n๚mero de s้rie inicial.",{"Ok"})
			U_VED413()
			Return
		Else
			nQtdeEtiq:=Val(mv_par03)
			i:=Val(mv_par02)
		Endif
		//{lRetorno,QRYSA7->A7_ETIQUET,QRYSA7->A7_CODREF,QRYSA7->A7_CODREV,QRYSA7->A7_CODCLI}
		If(Alltrim(aProduto[2])=="2") //QR Code
		
			While((i<=nQtdeEtiq) .and. lRet)
							
				lRet:=fEtiQrCode(i,aProduto[4],aProduto[3],aProduto[5],Alltrim(mv_par01))
				
				i+=1

			EndDo

		ElseIf(Alltrim(aProduto[2])=="1") //C๓digo de Barras
		
			While((i<=nQtdeEtiq) .and. lRet)
				
				lRet:=fEtiCodBar(i,aProduto[4],aProduto[3],Alltrim(mv_par01),aProduto[5])
								
				i+=1

			EndDo
		ElseIf(Alltrim(aProduto[2])=="0") // Nใo usa Etiqueta
			Aviso("Inconsist๊ncia","O produto mencionado no parโmetro esta configurado para nใo utilizar etiqueta na tela de 'Produto X Cliente'.",{"Ok"})
			U_VED413()
			Return
		EndIf
		U_VED413()
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED413    บAutor  ณMicrosiga           บ Data ณ  18/06/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que consulta os dados do produto na tabela SA7010.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsSA7(cProduto)

	Local cQuery:=''
	Local cCliente:=""
	Local cLoja:=""
	
	cCliente:=AllTrim(SUPERGETMV("VD413CLIEN", ""))
	cLoja:=AllTrim(SUPERGETMV("VD413LOJA", ""))

	cQuery+=" SELECT "
	cQuery+="  A7_ETIQUET, "
	cQuery+="  A7_CODREF, "
	cQuery+="  A7_CODREV, "
	cQuery+="  A7_CODCLI "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("SA7")
	cQuery+=" WHERE "
	cQuery+="  D_E_L_E_T_<>'*' "
	cQuery+="  AND "
	cQuery+="  A7_FILIAL='"+xFilial("SA7")+"' "
	cQuery+="  AND "
	cQuery+="  A7_CLIENTE='"+cCliente+"' "
	cQuery+="  AND "
	cQuery+="  A7_LOJA='"+cLoja+"' "
	cQuery+="  AND "
	cQuery+="  A7_PRODUTO='"+cProduto+"' "

	If Select("QRYSA7") <> 0
		QRYSA7->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYSA7"

	lRetorno:=QRYSA7->(!Eof())
Return {lRetorno,QRYSA7->A7_ETIQUET,QRYSA7->A7_CODREF,QRYSA7->A7_CODREV,QRYSA7->A7_CODCLI}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED413    บAutor  ณMicrosiga           บ Data ณ  10/05/21   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEtiCodBar(nNumPro,cVersao,cProduto,cProdVed,cProCli)
	****************************************

	Local _cPorta := "LPT1:9600,n,8,1"
	Local aBarra:=/*{}*/Space(18)
	Local cNumPro:=""
	Local cData:=""
	Local lNumSerEx:=.F.
	Local aAutoriza:={}
	
	cNumPro:= cValToChar(nNumPro)

	cData:=SUBSTRING(CVALTOCHAR(Month(dDataBase)),1,2)+SUBSTRING(CVALTOCHAR(Year(dDataBase)),3,2)

	If(Len(cData)<4)
		cData:='0'+cData
	EndIf

	If(Len(cNumPro)<4)
		If(Len(cNumPro)=3)
			cNumPro:='0'+cNumPro
		ElseIf(Len(cNumPro)=2)
			cNumPro:='00'+cNumPro
		ElseIf(Len(cNumPro)=1)
			cNumPro:='000'+cNumPro
		EndIf
	EndIf

	If(SuperGetMV("VD413VALIM",.F.,"/C/D/")) 
		lNumSerEx:=fConsZ41((cProduto+cVersao+"-"+cNumPro+"-"+cData),cProdVed)
		If(lNumSerEx .and. !lAutUser)
			Aviso("Inconsistencia","O n๚mero de s้rie "+(cProduto+cVersao+"-"+cNumPro+"-"+cData)+" jแ foi utilizado. Insira a senha do supervisor para imprimi-lo novamente.",{"Ok"})
			aAutoriza:=fGetSetUser()
			lAutUser:=aAutoriza[1]
			
			If(!lAutUser)
				Aviso("Aviso","Opera็ใo abortada.",{"Ok"})
				Return .F.
			EndIf
			
		EndIf
	EndIf
	
		aBarra:=(cProduto+cVersao+"-"+cNumPro+"-"+cData)//"VS05700000170"
		
		MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora

		MSCBCHKSTATUS(.F.)

		MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
		
		MSCBSAY(05,10,cProCli, 	"N","1","001,002")
		MSCBSAY(22,10,"Athena S.p.a", 	"N","1","001,002")
		MSCBSAYBAR(05,01,AllTrim(aBarra),"N","MB02",6,.F.,.T.,,,2,1,.F.) 	
		
		cResult := MSCBEND()
		MemoWrit('VED413BC',cResult)

		fInsereZ41((cProduto+cVersao),cNumPro,cData,cProdVed,'1')

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  VED413 บAutor ณ Willian Wamser     บ Data ณ        17/06/2021บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina da etiqueta com QR Code.						      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fEtiQrCode(nNumPro,cVersao,cProduto,cProCli,cProdVed)

	Local cPorta  := "LPT1:9600,n,8,1"
	Local cModelo := "ARGOX"

	Local cQrCode:=Space(19)
	Local cNumPro:=""
	Local cData:=""
	Local lNumSerEx:=.F.
	Local aAutoriza:={}
	//Local lRet:=.T.
	
	cNumPro:= cValToChar(nNumPro)

	cData:=SUBSTRING(CVALTOCHAR(Month(dDataBase)),1,2)+SUBSTRING(CVALTOCHAR(Year(dDataBase)),3,2)

	If(Len(cData)<4)
		cData:='0'+cData
	EndIf

	If(Len(cNumPro)<4)
		If(Len(cNumPro)=3)
			cNumPro:='0'+cNumPro
		ElseIf(Len(cNumPro)=2)
			cNumPro:='00'+cNumPro
		ElseIf(Len(cNumPro)=1)
			cNumPro:='000'+cNumPro
		EndIf
	EndIf

	cQrCode:=cProduto+cVersao+"-"+cNumPro+"-"+cData

	If(SuperGetMV("VD413VALIM",.F.,"/C/D/")) 
		lNumSerEx:=fConsZ41(cQrCode,cProdVed)
		If(lNumSerEx .and. !lAutUser)
			Aviso("Inconsistencia","O n๚mero de s้rie "+(cProduto+cVersao+"-"+cNumPro+"-"+cData)+" jแ foi utilizado. Insira a senha do supervisor para imprimi-lo novamente.",{"Ok"})
			aAutoriza:=fGetSetUser()
			lAutUser:=aAutoriza[1]
			
			If(!lAutUser)
				Aviso("Aviso","Opera็ใo abortada.",{"Ok"})
				Return .F.
			EndIf
			
		EndIf
	EndIf
		MSCBPrinter(cModelo, cPorta, NIL, NIL, .F., NIL, NIL, NIL, , NIL, .F.) // CONFIGURAวรO DA IMPRESSORA
		MSCBChkStatus(.F.)                                                     // VERIFICA STATUS DA IMPRESSORA
		
		MSCBBegin(1, 6)               // INICIA A IMPRESSรO

			/*Command for QR Code:
				aW1dcdeeeffffgggghh…h
			Parameters:
				a : Print direction: ‘1’, ’2’, ’3’ or ’4’.
				W 1d: Fixed value, for extended bar code set.
				Automatic format. The data string (hh...h) to be data only.
				c : Horizontal multiplier for module size. The “c” and “d” must be equal,
				because each cell in the bar code is square. The cell unit depends on the
				the conversion mode (<STX>n or <STX>m). Value: 1~9, A~Z and a~z.
				d : Vertical multiplier for module size. Value: 1~9, A~Z and a~z.
				eee : Value:000~999.(Ineffective; must be numeric)
				ffff : Y coordinate.
				gggg : X coordinate.
				hh…h: Data string*/
						
			
			MSCBSAY(22,10,"Motorparts", 	"N","1","001,002")
			MSCBSAY(16,05,cProCli, 	"N","1","001,002")
			MSCBSAY(16,02,cQrCode, 	"N","1","001,002")
			
			//aW1dcdeeeffffgggghh…h
			//MSCBWrite("1W1d4400000150015"+cQrCode+CHR(13)+CHR(10)+"E"+CHR(13)+CHR(10)) ARGOX
			MSCBWrite("1W1d4400000100015"+cQrCode+CHR(13)+CHR(13)+"E"+CHR(13)+CHR(10)) // DATAMAX ALLEGRO FLEX
			
			cResult := MSCBEND()
			MemoWrit('VED413QR',cResult)
		MSCBClosePrinter() // FINALIZA CONEXรO COM A IMPRESSORA
			
		fInsereZ41((cProduto+cVersao),cNumPro,cData,cProdVed,'2')

Return .T.

Static function fAjusSX1(cPerg)
	*******************************
	//Local aArea := GetArea()

	U_xPutSx1(cPerg,"01","Produto","","","mv_ch1","C",15,0,1,"C","","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""})
	U_xPutSx1(cPerg,"02","N๚m. S้rie Inicial","","","mv_ch2","C",4,0,1,"C","","Z41PZF","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""})
	U_xPutSx1(cPerg,"03","N๚m. S้rie Final" ,"","","mv_ch3","C",4,0,1,"C","","Z41PZ2","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""})
	
	//RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  VED413 บAutor ณ Willian Wamser     บ Data ณ        10/05/2021บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para alimentar os dados da Z41 com os dados.	      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereZ41(cEquipamen,cNumPro,cData,cProdVed,cEtiqueta)

	Begin Transaction

		Reclock("Z41",.T.)

		Z41_FILIAL:=xFilial("Z41")

		Z41_EQUIPA:=cEquipamen
		Z41_NUMPRO:=cNumPro
		Z41_DATA:=cData
		Z41_PRODUTO:=cProdVed
		Z41_ETIQUE:=cEtiqueta

		Z41_NUSUCA:=UsrRetName(RetCodUsr())
		Z41_DTCADA:=Date()
		Z41_HRCADA:=Time()
		
		Z41->(MSUnlock())

	End Transaction

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  VED413 บAutor ณ Willian Wamser     บ Data ณ        10/05/2021บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para consultar registro na Z41010.			      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fConsZ41(cNumPro,cProdVed)
	Local cQuery:=""
	Local lRetorno:=.F.

	cQuery+=" SELECT "
	cQuery+="   Z41_EQUIPA, "
	cQuery+="   Z41_NUMPRO "
	cQuery+=" FROM "
	cQuery+=" "+RetSqlName("Z41")
	cQuery+=" WHERE "
	cQuery+=" 	D_E_L_E_T_<>'*' "
	cQuery+=" 	AND "
	cQuery+=" 	Z41_FILIAL='"+xFilial("Z41")+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z41_EQUIPA+'-'+Z41_NUMPRO+'-'+Z41_DATA='"+cNumPro+"' "
	cQuery+=" 	AND "
	cQuery+=" 	Z41_PRODUT='"+cProdVed+"' "

	If Select("QRYZ41") <> 0
		QRYZ41->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRYZ41"

	lRetorno:=QRYZ41->(!Eof())

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED413    บAutor  ณFabricio Cargnin    บ Data ณ  10/02/13    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSolicita usuแrio e senha do supervisor para liberar         บฑฑ
ฑฑบ          ณreabertura de caixa                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGetSetUser(cCodigo, cLogin)
	******************************************
	Local oDlgSenha
	Local lRetorno    := .F.
	Private bConfir   := {|| lRetorno := fValidSenha(cCodUsua, cSenUsua, @cLogin), If(lRetorno, oDlgSenha:End(), Nil)}
	Private bClose    := {|| lRetorno := .F., oDlgSenha:End()}
	Private cCodUsua  := Space(25)
	Private cSenUsua  := Space(25)
	Private oFtTahNeg := TFont():New("TAHOMA",,14,,.T.,,,,.F.,.F.)

	Define msDialog oDlgSenha From 01,01 To 150,350 Title "Reabertura de Caixas" STYLE DS_MODALFRAME Status Of oMainWnd Pixel

	@ 00,00 Bitmap oBmp RESNAME "LOGIN" Of oDlgSenha Size 40,80 NOBORDER When .F. Pixel

	TSay():New(07,55,{|| "Usuแrio"} ,oDlgSenha,,oFtTahNeg,,,,.T.)
	@ 17,55 Get cCodUsua Size 80,12 Object oGetUser

	TSay():New(32,55,{|| "Senha"} ,oDlgSenha,,oFtTahNeg,,,,.T.)
	@ 42,55 Get cSenUsua PASSWORD Size 80,12 Object oGetSenha
	oGetUser:SetFocus()

	@ 59,50 Button "&Confirmar" Size 32,10 Action Eval(bConfir) Object oConfSenha
	@ 59,84 Button "&Fechar" Size 32,10 Action Eval(bClose) Object oCancSenha

	Activate msDialog oDlgSenha Centered

	cCodigo := cCodUsua

Return {lRetorno,cCodUsua}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED413    บAutor  ณFabricio Cargnin    บ Data ณ  10/02/13    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida senha do usuแrio                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValidSenha(cCodigo, cSenha, cUsrLogin)
	*******************************************************
	Local cGrupoSup	:="000022"
	Local lSenha 	:= .F.

	PswOrder(2)
	If PswSeek(cCodigo,.T.)
		If PswName(cSenha)
			If !u_hasGroup(cGrupoSup,.T.,cCodigo)
				Alert("Sem Acesso! Usuแrio sem permissใo de reimprimir etiquetas da Athena S.p.a.")
				oGetSenha:SetFocus()
			Else
				lSenha    := .T.
			Endif
		Else
			Alert("Senha invแlida. Favor digitar novamente.")
			oGetSenha:SetFocus()
		End
	Else
		Alert("Usuแrio invแlida. Favor digitar novamente.")
		oGetSenha:SetFocus()
	End

Return lSenha

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED413      บAutor  Willian Wamser    บ Data ณ  07/06/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por chamar a consulta personalizada.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Z41PZF31()

	//Esta fun็ใo ้ utilizada na consulta especifica no configurador chamada Z41PZF3 QUE ษ USADA NO CAMPO Z17_COSUPR.

	Local cTitulo		:= "N๚mero de S้rie"
	Local cQuery		:= "" 								//obrigatorio
	Local cAlias		:= "Z41"							//obrigatorio
	Local cCpoChave		:= "Z41_NUMPRO" 					//obrigatorio
	Local cTitCampo		:= "N๚m. S้rie"//RetTitle(cCpoChave)			//obrigatorio
	Local cMascara		:= PesqPict(cAlias,cCpoChave)	//obrigatorio
	//Local nTamCpo		:= TamSx3(cCpoChave)[1]		
	Local cRetCpo		:= "mv_par02"//"M->Z41_NUMPRO"					//obrigatorio
	Local nColuna		:= 1	
	//Local cCodigo		:= M->Z15_COSUPR		//pego o conteudo e levo para minha consulta padrใo		
	Local lIncluir		:=.T.	
	Local cFonte		:="VED413"
	Local aCamPesq 		:= {"1 - N๚m. S้rie"}
 	Private bRet 		:= .F.

   	//Monto minha consulta, neste caso quero retornar apenas uma coluna, mas poderia inserir outros campos para compor outras colunas no grid, lembrando que nใo posso utilizar um alias para o nome do campo, deixar o nome real.
   	//Posso fazer qualquer tipo de consulta, usando INNER, GROUPY BY, UNION's etc..., desde que mantenha o nome dos campos no SELECT.
   		
	cQuery += " SELECT "
	cQuery += " 	RTRIM(LTRIM(Z41_NUMPRO)) Z41_NUMPRO "
	cQuery += " FROM "
	cQuery += "  	"+RetSQLName("Z41")+" "
	cQuery += " WHERE "
	cQuery += "  	D_E_L_E_T_<>'*' "
	cQuery += "  	AND "
	cQuery += "  	Z41_FILIAL='"+xFilial("Z15")+"' "
	cQuery += "  	AND "
	cQuery += "  	Z41_PRODUT='"+mv_par01+"' "
	cQuery += " GROUP BY "
	cQuery += " 	Z41_NUMPRO "
	cQuery += " ORDER BY "
	cQuery += " 	CAST(Z41_NUMPRO AS INT) "

 	bRet := U_FiltroF3(cTitulo,cQuery,200,cAlias,cCpoChave,cTitCampo,cMascara,cRetCpo,nColuna,lIncluir,cFonte,aCamPesq)
Return(bRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED413      บAutor  Willian Wamser    บ Data ณ  07/06/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por chamar a consulta personalizada.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function Z41PZF32()

	//Esta fun็ใo ้ utilizada na consulta especifica no configurador chamada Z41PZF3 QUE ษ USADA NO CAMPO Z17_COSUPR.

	Local cTitulo		:= "N๚mero de S้rie"
	Local cQuery		:= "" 								//obrigatorio
	Local cAlias		:= "Z41"							//obrigatorio
	Local cCpoChave		:= "Z41_NUMPRO" 					//obrigatorio
	Local cTitCampo		:= "N๚m. S้rie"//RetTitle(cCpoChave)			//obrigatorio
	Local cMascara		:= PesqPict(cAlias,cCpoChave)	//obrigatorio
	//Local nTamCpo		:= TamSx3(cCpoChave)[1]		
	Local cRetCpo		:= "mv_par03"//"M->Z41_NUMPRO"					//obrigatorio
	Local nColuna		:= 1	
	//Local cCodigo		:= M->Z15_COSUPR		//pego o conteudo e levo para minha consulta padrใo		
	Local lIncluir		:=.T.	
	Local cFonte		:="VED413"
	Local aCamPesq 		:= {"1 - N๚m. S้rie"}
 	Private bRet 		:= .F.

   	//Monto minha consulta, neste caso quero retornar apenas uma coluna, mas poderia inserir outros campos para compor outras colunas no grid, lembrando que nใo posso utilizar um alias para o nome do campo, deixar o nome real.
   	//Posso fazer qualquer tipo de consulta, usando INNER, GROUPY BY, UNION's etc..., desde que mantenha o nome dos campos no SELECT.
   		
	cQuery += " SELECT "
	cQuery += " 	RTRIM(LTRIM(Z41_NUMPRO)) Z41_NUMPRO "
	cQuery += " FROM "
	cQuery += "  	"+RetSQLName("Z41")+" "
	cQuery += " WHERE "
	cQuery += "  	D_E_L_E_T_<>'*' "
	cQuery += "  	AND "
	cQuery += "  	Z41_FILIAL='"+xFilial("Z15")+"' "
	cQuery += "  	AND "
	cQuery += "  	Z41_PRODUT='"+mv_par01+"' "
	cQuery += " GROUP BY "
	cQuery += " 	Z41_NUMPRO "
	cQuery += " ORDER BY "
	cQuery += " 	CAST(Z41_NUMPRO AS INT) "

 	bRet := U_FiltroF3(cTitulo,cQuery,200,cAlias,cCpoChave,cTitCampo,cMascara,cRetCpo,nColuna,lIncluir,cFonte,aCamPesq)
Return(bRet)
