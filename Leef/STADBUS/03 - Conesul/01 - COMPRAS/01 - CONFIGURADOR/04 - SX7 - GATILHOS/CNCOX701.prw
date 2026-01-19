#Include "Protheus.ch"
#Include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCNCOX701     บAutor  ณ Dario Jr        บ Data ณ  21/05/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para Gatilhos Personalizados no M๓dulo SIGACOM	  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGACOM                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบObs:      ณ Parโmetro 'cRotina', define o comportamento dessa fun็ใo   บฑฑ
ฑฑบ          ณ           que deve ser especํfico para cada processo       บฑฑ
ฑฑบ          ณ           Incrementar o comando 'Do Case' com a valida็ใo  บฑฑ
ฑฑบ          ณ           desejada, e na chamada dessa user function,      บฑฑ
ฑฑบ          ณ           informar o cRotina referente ao Caso             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ A Variแvel 'xRet' serแ o retorno da Fun็ใo, e deverแ ser   บฑฑ
ฑฑบ          ณ           tratada conforme a necessidade                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function CNCOX701(_cRotina)

Local xRet	:= ""
Local cAlert:= ""
//Local oFont1
//Local oFont2
//Local oSay
//Local oBt1
//Local oBt2
//Local oDlg

Do case
	//	Gatilho para o campo "Armaz้m"- D1_LOCAL, que retorna o local conforme a Filial de Destino
	//	Na Conesul nใo tem filiais definidas, sendo que cada filial ้ tratada como um armaz้m diferente
	//	O Gatilho deve estar posicionado no campo "D1_COD", com retorno para o campo "D1_LOCAL".
	Case Alltrim(_cRotina) == "DIES500IN"
		//Private cCod := aCols[N,aScan(aHeader,{|x| Alltrim(x[2])=="D1_COD"})]
		//If Alltrim(cCod) == "PR0127"
			cAlert	:=	"ATENวรO! Informe o Destino do ำleo Diesel Interno:"
			DEFINE DIALOG oDlg TITLE "LOCAL DE DESTINO DO ำLEO DIESEL INTERNO" FROM 120,060 TO 410,510 PIXEL
			oFont1 := TFont():New('Verdana',,-14,,.T.)
			oFont2 := TFont():New('Verdana',,-12,,.T.)
			oSay:= TSay():New(010,010,{||cAlert												},oDlg,,oFont1,,,,.T.,CLR_GRAY	,CLR_WHITE,300,20)
			oSay:= TSay():New(030,010,{||"SANTA CRUZ "+Replicate('.',80)					},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,180,20)
			oBt1:= TButton():New( 034, 174, "Armazem 01",oDlg,{|| xRet := "01", oDlg:End()	},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
			oSay:= TSay():New(060,010,{||"BAGษ "+Replicate('.',80)							},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,160,20)
			oBt2:= TButton():New( 064, 174, "Armazem 03",oDlg,{|| xRet := "03", oDlg:End()	},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
			oSay:= TSay():New(090,010,{||"CANOAS "+Replicate('.',80)						},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,160,20)
			oBt3:= TButton():New( 094, 174, "Armazem 05",oDlg,{|| xRet := "05", oDlg:End()	},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
			oSay:= TSay():New(120,010,{||"SANTA MARIA "+Replicate('.',80)					},oDlg,,oFont2,,,,.T.,CLR_RED	,CLR_WHITE,160,20)
			oBt4:= TButton():New( 124, 174, "Armazem 08",oDlg,{|| xRet := "08", oDlg:End()	},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
			ACTIVATE DIALOG oDlg CENTERED
		//Endif
	Case Alltrim(_cRotina) == "DIES10EX"
		xRet := "02"	//	Diesel S10 Interno, na Conesul ้ lan็ado apenas no armzแem 02, para baixar pelo controle de abastecimentos do m๓dulo MNT
EndCase

Return(xRet)


