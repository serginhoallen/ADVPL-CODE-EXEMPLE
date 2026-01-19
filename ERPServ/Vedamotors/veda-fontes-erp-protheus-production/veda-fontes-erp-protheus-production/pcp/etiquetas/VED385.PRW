#include "rwmake.ch"
#include "PROTHEUS.ch"
#include "topconn.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED385 บ Autor ณ 			             บ Data ณ  02/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Impressao de Etiqueta de codigo para identificacao de 	  บฑฑ
ฑฑบ almoxarifado / recebimento baseado na rotina VED50F e usado no fonte  บฑฑ
ฑฑบ WS_IMP_ETIQUETA														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafat                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED385(cCodigo,cEtiqueta,nNumImp) //teste

	/*RPCSetType(3)
	RpcSetEnv("01", "01")*/

	Conout("Entrou VED385")


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	Private cPerg  := "VED385"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Conout("Fonte VED385 Codigo: "+cCodigo+" |Etiqueta: "+cEtiqueta+" | Qtde. Impressao: "+nNumImp)
	_Eti(cCodigo,cEtiqueta,nNumImp)

Return

Static Function _Eti(cCodigo,cEtiqueta,nNumImp)

	Local cModelo:= "ARGOX"
	Local lAchou:=.F.

	If VAL(cEtiqueta) = 2 //ETIQUETA normal
		_cPorta := "LPT2:9600,n,8,1"
		//duas etiquetas
	ElseIf(VAL(cEtiqueta) = 1) //ETIQUETA duas colunas
		_cPorta := "LPT1:9600,n,8,1"

	EndIf

	Conout("Porta: "+_cPorta)

	MSCBPRINTER(cModelo,_cPorta,Nil,,.T.,,,,,/*GetSrvProfString("StartPath","")*/,,/*GetSrvProfString("StartPath","")*/)
	MSCBCHKSTATUS(.F.)

	nCont := 1
	
	While nCont <= VAL(nNumImp)

		DbSelectArea("SB1")
		DbSetOrder(1)		
		if(DbSeek(xFilial("SB1")+cCodigo))
			lAchou:=.T.
		Else
			DbSetOrder(15)
			If(DbSeek(xFilial("SB1")+cCodigo))
				lAchou:=.T.
			EndIf
		EndIF

		If(lAchou)
			If VAL(cEtiqueta) = 1 //ETIQUETA 1 COLUNA

				MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
				//Buscando dados para impressใo
				DbSelectArea("SB1")
				DbSetOrder(1)
				//Etiqueta Grande Almox

					MSCBSAY(01,01,"MATERIAL IDONEO"					,"R","3","002,002")
					//MSCBSAY(88,196,"Fornecedor: " + MV_PAR06			,"R","3","001,002") //Imprime C๓digo 

					MSCBSAY(27,70,"Data: " + dtoc(date())			,"R","3","002,002") //Imprime Data
					MSCBSAY(45,105,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","3","002,002") //Imprime Descri็ใo

					MSCBSAY(35,196,substr(SB1->B1_DESC,1,50)			,"R","5","001,001") //Imprime Descri็ใo
					MSCBSAY(27,196,substr(SB1->B1_DESC,51,100)		,"R","5","001,001") //Imprime Descri็ใo

					MSCBSAY(52,190,B1_COD,						"R","5","004,005") //CODIGO DO PRODUTO
					//MSCBSAY(003,70,"Lote:" + MV_PAR08				,"R","5","002,003") //Imprime Descri็ใo

					MSCBSAYBAR(10,125,AllTrim(B1_COD),			"R","E",10,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
					//MSCBSAY(003,196,"Qtd: " + MV_PAR07,				"R","5","002,003")
					//MSCBSAY(003,125,"Controlador: " + MV_PAR09,		"R","5","001,001")

			elseIf(VAL(cEtiqueta) = 2)
				//ETIQUETA 2 COLUNAS

				MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta

				DbSelectArea("SB1")
				DbSetOrder(1)

				//1ช ETIQUETA
				MSCBSAY(100,55,"MATERIAL IDONEO"					,"R","4","001,001")
				//MSCBSAY(95,75,"Fornecedor: " + MV_PAR06			,"R","2","001,001") //Imprime C๓digo
				MSCBSAY(95,40,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descri็ใo

				MSCBSAY(90,75,substr(SB1->B1_DESC,1,50)			,"R","2","001,001") //Imprime Descri็ใo
				MSCBSAY(90,80,substr(SB1->B1_DESC,51,100)		,"R","2","001,001") //Imprime Descri็ใo

				MSCBSAY(080,075,B1_COD,						"R","3","001,002")
				//MSCBSAY(080,035,"Lote:" + MV_PAR08				,"R","2","001,002") //Imprime Descri็ใo
				MSCBSAY(070,035,"Data: " + dtoc(date())		,"R","2","001,002") //Imprime Data
				MSCBSAYBAR(065, 075,AllTrim(B1_COD),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
				//MSCBSAY(060,75,"Qtd: " + MV_PAR07,				"R","3","001,001")
				//MSCBSAY(060,40,"Controlador: " + MV_PAR09,		"R","2","001,001")

				//2ช ETIQUETA
				MSCBSAY(45,55,"MATERIAL IDONEO"					,"R","4","001,001")
				//MSCBSAY(40,75,"Fornecedor: " + MV_PAR06			,"R","2","001,001") //Imprime C๓digo
				MSCBSAY(40,40,"Loc. Fis. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descri็ใo

				MSCBSAY(35,75,substr(SB1->B1_DESC,1,50)			,"R","2","001,001") //Imprime Descri็ใo
				MSCBSAY(35,80,substr(SB1->B1_DESC,51,100)		,"R","2","001,001") //Imprime Descri็ใo

				MSCBSAY(025,075,SB1->B1_COD,						"R","3","001,002")
				//MSCBSAY(025,035,"Lote:" + MV_PAR08				,"R","2","001,002") //Imprime Descri็ใo
				MSCBSAY(015,035,"Data: " + dtoc(date())		,"R","2","001,002") //Imprime Data
				MSCBSAYBAR(010, 075,AllTrim(B1_COD),			"R","E",12,.F.,.T.,,,4,2,.F.) //monta codigo de barras caixa
				//MSCBSAY(005,75,"Qtd: " + MV_PAR07,				"R","3","001,001")
				//MSCBSAY(005,40,"Controlador: " + MV_PAR09,		"R","2","001,001")
				
			Endif
		EndIf

		cResult := MSCBEND()
		MemoWrit('VED385',cResult)

		nCont++

	EndDo //while
Return
