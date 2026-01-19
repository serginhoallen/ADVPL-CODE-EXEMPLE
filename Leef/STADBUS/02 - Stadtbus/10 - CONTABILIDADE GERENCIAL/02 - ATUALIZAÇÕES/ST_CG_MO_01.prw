#Include 'Protheus.ch'
#Include "TopConn.ch"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ	STCGMO01	บAutor	ณDario Jr		บ Data ณ	18/12/14	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	STADTBUS-CONTABILIDADE GERENCIAL-MOVIMENTOS-01				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES DIVERSAS DE MOVIMENTOS DO MำDULO CONTABILIDADE 		บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGACTB											บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ	01 - MENU:	ATUALIZAวีES -> PERSONALIZAวีES ->				บฑฑ
ฑฑบ			ณ				GERA ARQ. TXT									บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION	STCGMO01()

Private	cPerg	:=	"ZSTCGMO01"
Private aPergs	:=	{}

//	Alimenta o array 'aPergs' com as informa็๕es das perguntas,
//	de forma estrutura para ser utilizada pela fun็ใo PutSx1()
Aadd(aPergs,{	cPerg,"01","Informe a Origem","Informe a Origem","Informe a Origem"			,;
				"MV_CH1","C",1,0,1,"C","","","","","MV_PAR01"								,;
				"Caixa Onib. Urb.","Caixa Onib. Urb.","Caixa Onib. Urb."					,;
				""																			,;
				"","",""																	,;
				"","",""																	,;
				"","",""																	,;
				"","","",{},{},{},""														})

//	U_GTCFX101 : Fun็ใo para valida็ใo da exist๊ncia das Perguntas da rotina
//	Recebe como parโmetro, array contendo o Grupo de Perguntas (aPergs)
U_GTCFX101(aPergs)

If !Pergunt(cPerg)
	Return()
EndIf

DO CASE
	Case	MV_PAR01	=	'1'	//	Gera็ใo de arquivo txt para contabiliza็ใo do caixa dos ๔nibus urbanos
	
	Private cNomeArq := "CONTA_TXT_CXURB" +DtoS(dDataIni) + "_" + SubStr(cHoraIni,1,2) + "-" + SubStr(cHoraIni,4,2)
	Private cArqTxt := MV_PAR01 + cNOmeArq + ".TXT"
	Private nHdl    := fCreate(cArqTxt)
	Private cEOL    := CHR(13)+CHR(10)
	// Valida se criou o txt
	If nHdl == -1
	    MsgAlert("O arquivo "+cArqTxt+" nao foi criado!","Atencao!")
	    Return
	Endif
	
	// Insere linha no Txt
	nTamLin := 132
	cLin := Space(nTamLin) + cEol
	cLin := Stuff(cLin,1,132,cTxtLin)
	fWrite(nHdl,cLin,Len(cLin))

	// Fecha o arquivo txt
	fClose(nHdl)

END CASE



RETURN