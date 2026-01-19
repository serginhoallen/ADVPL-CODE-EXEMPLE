#Include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ENFR090  º Autor ³ FABIO BRIDDI       º Data ³  25/10/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ IMPRESSAO ETIQUETAS PARA DESTINATARIOS E REMETENTE         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo Metalurgica Enfer                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ips003()

Local cPerg := "ENF090"

AjustaSX1()

IF ! Pergunte(cPerg,.T.)
	Return
Endif

Processa({|| ENFR090B() })

Return

/*
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
*/

Static Function ENFR090B()

If     	MV_PAR06 = 4
		_cPorta := "COM2:9600,e,7,2"
ElseIf 	MV_PAR06 = 3
		_cPorta := "COM3:9600,e,7,2"
ElseIf 	MV_PAR06 = 2
		_cPorta := "LPT2"
ElseIf 	MV_PAR06 = 1
		_cPorta := "LPT1"
EndIf

DbSelectArea("SA1")
DbSetOrder(1)

DbSeek(xFilial("SA1")+MV_PAR01+MV_PAR02)

MSCBPRINTER("ELTRON",_cPorta,,,.F.)

Do While !EOF() .And. SA1->A1_COD >= MV_PAR01;
				.And. SA1->A1_COD <= MV_PAR03

	If	SA1->A1_LOJA <= MV_PAR02 .And.;
		SA1->A1_LOJA >= MV_PAR04
		DbSkip()
		Loop
	EndIf

	If     	MV_PAR07 = 1
			_cEtq := "Destinatario:"
			_cAc  := "A/C.: " + SA1->A1_CONTATO
	ElseIf 	MV_PAR07 = 2
			_cEtq := "Remetente:"
			_cAc  := " "
	EndIf

	_cCepBai := TransForm(SA1->A1_CEP,"@R 99.999-999")+" - "+SA1->A1_BAIRRO
	_cCidEst := SA1->A1_MUN + "-"+SA1->A1_EST

	MSCBBEGIN(MV_PAR05,6)

//         Lin,Col,String       ,Rotacao,Tp Fonte,Tam Fonte,Reverso,Serializa,Incrementa Serial,StrZeros no Serial,Brancos a Esq e Direita
	MSCBSAY( 20, 01,_cEtq       ,    "N",     "3",    "1,2",       ,         ,                 ,                  ,                       )
	MSCBSAY( 20, 06,SA1->A1_NOME,    "N",     "2",    "1,2",       ,         ,                 ,                  ,                       )
	MSCBSAY( 20, 11,SA1->A1_END ,    "N",     "2",    "1,2",       ,         ,                 ,                  ,                       )
	MSCBSAY( 20, 16,_cCepBai    ,    "N",     "2",    "1,2",       ,         ,                 ,                  ,                       )
	MSCBSAY( 20, 21,_cCidEst    ,    "N",     "2",    "1,2",       ,         ,                 ,                  ,                       )
	MSCBSAY( 20, 26,_cAc        ,    "N",     "2",    "1,2",       ,         ,                 ,                  ,                       )

	MSCBEND()
	
	DbSkip()

EndDo

MSCBCLOSEPRINTER()

Return

/*
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
*/

Static Function AjustaSX1()

//		   GRUPO,ORDEM,          PERGUNT,SPA,ENG, VARIAVL,TIPO,TAM,DEC,PRESEL,GSC,VALID,   F3,GRPSXG,PYME,     VAR01,DEF01,SPA1,ENG1,CNT01,DEF02,SPA2,ENG2,DEF03,SPA3,ENG3, DEF04,SPA4,ENG4, DEF05,SPA5,ENG5,HelpPor,HelpSpa,HelpEng,HELP
PutSx1(	"ENF090", "01","Do Cliente: "   , "", "","mv_ch1", "C",  6,  0,     0,"G",   "","SA1",    "",  "","MV_PAR01",   "",  "",  "",   "",   "",  "",  "",   "",  "",  "",    "",  "",  "",    "",  "",  "",     "",     "",     "", "")
PutSx1(	"ENF090", "02","Da Loja:    "   , "", "","mv_ch2", "C",  2,  0,     0,"G",   "",""   ,    "",  "","MV_PAR02",   "",  "",  "",   "",   "",  "",  "",   "",  "",  "",    "",  "",  "",    "",  "",  "",     "",     "",     "", "")
PutSx1(	"ENF090", "03","Até Cliente:"   , "", "","mv_ch3", "C",  6,  0,     0,"G",   "","SA1",    "",  "","MV_PAR03",   "",  "",  "",   "",   "",  "",  "",   "",  "",  "",    "",  "",  "",    "",  "",  "",     "",     "",     "", "")
PutSx1(	"ENF090", "04","Até Loja:   "   , "", "","mv_ch4", "C",  2,  0,     0,"G",   "",""   ,    "",  "","MV_PAR04",   "",  "",  "",   "",   "",  "",  "",   "",  "",  "",    "",  "",  "",    "",  "",  "",     "",     "",     "", "")
PutSx1(	"ENF090", "05","Qtde Etiquetas?", "", "","mv_ch5", "N",  3 , 0,     0,"G",   "",""   ,    "",  "","MV_PAR05",   "",  "",  "",   "",   "",  "",  "",   "",  "",  "",    "",  "",  "",    "",  "",  "",     "",     "",     "", "")
PutSx1(	"ENF090", "06","Porta ?        ", "", "","mv_ch6", "N",  1 , 0,     0,"C",   "",""   ,    "",  "","MV_PAR06","LPT1", "",  "",   "","LPT1", "",  "","COM1", "",  "","COM2",  "",  "",    "",  "",  "",     "",     "",     "", "")
PutSx1(	"ENF090", "07","Remet/Destinat?", "", "","mv_ch7", "N",  1 , 0,     0,"C",   "",""   ,    "",  "","MV_PAR07","DESTINATARIO", "",  "",   "","REMETENTE", "",  "","", "",  "","",  "",  "",    "",  "",  "",     "",     "",     "", "")

Return

/*
------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------
*/
