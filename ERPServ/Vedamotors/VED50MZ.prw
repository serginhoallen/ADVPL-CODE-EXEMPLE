#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
#include "protheus.ch"
#INCLUDE "MATC010X.CH"
#INCLUDE "FILEIO.CH"

Static lInt        := SCO->(FieldPos("CO_INTPV") > 0 .And. FieldPos("CO_INTPUB") > 0 )

User Function VED50MZ


//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³VED50M º Autor ³ Toni_ED               º Data ³  20/01/09   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³        IMPRESSAO DE ETIQUETAS CODIGO DE BARRAS             º±±
//±±º          ³             01 - CYCLE 	(Z.N/R - A.02) 		            º±±
//±±º          ³             02 - MYESA 	(Z.N/R - A.02)	                º±±
//±±º          ³          03/04 - ATHENA	(A.02 - IDIOMA) 	            º±±
//±±º          ³             05 - SABO 		(Z.N/ - A.02)					º±±
//±±º          ³             10 - FREMAR	(A.02) 		                    º±±
//±±º          ³             11 - MXBR 		(A.02)		                    º±±
//±±º          ³             12 - AMESUR	(A.02)		                    º±±
//±±º          ³             13 - PAVONI	(A.02) 				            º±±
//±±º          ³             21 - HUSQVARNA (A.02) 				            º±±
//±±º          ³             92 - GUARNICAO (A.03) 				            º±±
//±±º          ³             88 - AFTER 	(A.02) 				            º±±
//±±º          ³             89 - GUARNICAO - China (A.03) 	                º±±
//±±º          ³             93 - MOTOSSERRA(A.03 LONGA)		            º±±
//±±º          ³             94 - EXPORTACAO(A.02) 				            º±±
//±±º          ³             95 - INDUSTRIAS(A.02) 				            º±±
//±±º          ³             98 - AFTER 	(A.02) 				            º±±
//±±º          ³             99 - DIVERSAS	(Z.N/R - A.02)				    º±±
//±±º          ³     IMPRESSORAS: ZEBRA (NORMAL/ROTACIONADO) / ARGOX        º±±
//±±º          ³ REVISÕES: 05/03/09 - VALIDAÇÕES IDIOMA, PRODxCLI E OP      º±±
//±±º          ³ REVISÕES: 17/03/09 - ETIQUETAS ATHENA IMPORTAÇÃO	        º±±
//±±º          ³ REVISÕES: 05/05/09 - CARGA DADOS CLIENTE - SA1 	        º±±
//±±º          ³ REVISÕES: 28/05/09 - VALIDAÇÃO ETIQUETA X CLIENTE OP		º±±
//±±º          ³ REVISÕES: 19/01/10 - MODELO CLIENTE -01 (10) FREMAR	º±±
//±±º          ³ REVISÕES: 09/02/10 - MODELO CLIENTE 35814-01 (11) MXBR		º±±
//±±º          ³ REVISÕES: 16/02/10 - MODELO CLIENTE 27748-01 (12) AMESUR	º±±
//±±º          ³ REVISÕES: 19/04/10 - MODELO INDUSTRIAS		  (95)			º±±
//±±º          ³ REVISÕES: 26/04/10 - MODELO CLIENTE 34643-01 (13) PAVONI	º±±
//±±º          ³ REVISÕES: 26/04/10 - MODELO VED-GUARNICAO	  (92)			º±±
//±±º          ³ REVISÕES: 26/04/10 - MODELO VED-CHINA	      (89)			º±±
//±±º          ³ REVISÕES: 26/04/10 - MODELO VED-MOTOSSERAS	  (93)			º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ Sigafat                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Local lCliente:=.F.

	Local aMvPar := {}
	Local nX:=1
	//Local bT:=.F.

	Private cPerg  := "VED50M"
	Private cB1GRU := ""
	PRIVATE cArqMemo := "STANDARD"
	PRIVATE nQualCusto := 7
	PRIVATE cProg:="R430"



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	ValidPerg()

//While !bT

	Pergunte(cPerg,.F.)
	SetMVValue(cPerg,"MV_PAR01",SPACE(15))
	SetMVValue(cPerg,"MV_PAR02",SPACE(11))

	If Pergunte(cPerg,.T.,"Etiqueta Vedamotors")
/*	
		If !Empty(mv_par02)
			DbSelectArea("SA1")
			SC2->(DBSetOrder(1))
			If SC2->(DBSeek(xFilial("SC2")+mv_par02))
				If !Empty(SC2->C2_CLIENTE2)  //// Cliente indicado na OP
					SA1->(DBSetOrder(1))
					lCliente:=SA1->(DBSeek(xFilial("SA1")+SC2->(C2_CLIENTE+C2_LOJA))) 
				ElseIf !Empty(SC2->C2_CLIENT2)  //// Cliente indicado na OP
					SA1->(DBSetOrder(1))
					lCliente:=SA1->(DBSeek(xFilial("SA1")+SC2->C2_CLIENT2)) 
					Endif
				Endif
*/
		If !Empty(mv_par02)
			DbSelectArea("SA1")
			SC2->(DBSetOrder(1))
			If SC2->(DBSeek(xFilial("SC2")+mv_par02))
				If !Empty(SC2->C2_CLIENTE2)  //// Cliente indicado na OP
					SA1->(DBSetOrder(1))
					lCliente:=SA1->(DBSeek(xFilial("SA1")+SC2->(C2_CLIENTE+C2_LOJA)))
				ElseIf !Empty(SC2->C2_CLIENT2)  //// Cliente indicado na OP
					SA1->(DBSetOrder(1))
					lCliente:=SA1->(DBSeek(xFilial("SA1")+SC2->C2_CLIENT2))
/*
				ElseIf !Empty(SC2->C2_PEDIDO) /// Cliente do pedido
					SA1->(DBSetOrder(1))
					SC5->(DBSetOrder(1))
					If SC5->(DBSeek(xFilial("SC5")+SC2->(C2_PEDIDO)))
						lCliente:=SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI))) 
					Endif
*/
				Endif
				////  MV_PAR04 1=Ingles, 2=Espanhou, 3=Italiano, 4=Portugues, 5=3 idiomas
				If lCliente.and.!Empty(SA1->A1_IDIOMA).and. (mv_par04<>5 .and. mv_par04<>6 )
					if SA1->A1_IDIOMA == "1".and.mv_par04<>4
						If Aviso("Idioma inválido","O idioma selecionado é diferente do idioma do cliente da OP. Imprimir no idioma do cliente?",{"Sim","Não"})<>2
							mv_par04:=4
						Endif
					elseif SA1->A1_IDIOMA == "2".and.mv_par04<>1
						If Aviso("Idioma inválido","O idioma selecionado é diferente do idioma do cliente da OP. Imprimir no idioma do cliente?",{"Sim","Não"})<>2
							mv_par04:=1
						Endif
					elseif SA1->A1_IDIOMA == "3".and.mv_par04<>2
						If Aviso("Idioma inválido","O idioma selecionado é diferente do idioma do cliente da OP. Imprimir no idioma do cliente?",{"Sim","Não"})<>2
							mv_par04:=2
						Endif
					elseif SA1->A1_IDIOMA == "4".and.mv_par04<>3
						If Aviso("Idioma inválido","O idioma selecionado é diferente do idioma do cliente da OP. Imprimir no idioma do cliente?",{"Sim","Não"})<>2
							mv_par04:=3
						Endif
					endif
				Endif

			Else
				Alert("OP informada inválida")
			Endif

		Endif
		If (mv_par02==''.or. Empty(mv_par02)) .and. mv_par08=='41'
			Aviso("Etiqueta Vedamotors","Para a etiqueta do cliente Fanalca/DOWRIGE INTERNATIONAL deve ser preenchido o campo de OP.",{"Ok"})
			//U_VED50MZ()
		Else
			_Eti()
		EndIf
	Else
		Aviso("Etiqueta Vedamotors","Operação abortada.",{"Ok"})
		//bT:=.T.
		Return
	Endif

//EndDo
	U_VED50MZ()
Return

	#DEFINE CRLF CHR(13)+CHR(10) 	// FINAL DE LINHA

Static Function _Eti()
	Local cCli	 := Space(06)		//cliente, baseado em mv_par08
	Local cLoja	 := Space(02)		//loja, baseado em mv_par08
	Local cCli2	 := Space(06)		//cliente, baseado em mv_par08
	Local cLoja2 := Space(02)		//loja, baseado em mv_par08
	Local cRotary := Space(30)		//descrição Rotary A7_ROTARY
	Local cStens := Space(30)		//descrição Rotary Stens A7_STENS
	Local cDesc1 := Space(30)		//descrição português
	Local cDesc2 := Space(30)       //descrição espanhol
	Local cDesc3 := Space(30)		//descrição inglês
	Local cDesc4 := Space(30)		//aplicação do produto
	Local cDesc5 := Space(30)       //DESCRIÇÃO EM ITALIANO
	Local cDesc6 := Space(30)       //DESCRIÇÃO NÃO UTILIZADA
	Local cDesc7 := Space(30)       //DESCRIÇÃO NÃO UTILIZADA
	Local cDesc8 := Space(30)       //DESCRIÇÃO NÃO UTILIZADA
	Local cDesc9:=Space(30)
	Local cUM    := Space(02)		//unidade medida
	Local cLoc   := Space(15)		//localização
	Local cCODIGO:=	Space(18)		//codigo do produto impresso
	Local cCODSA7:= Space(18)		//codigo do produto x cliente de SA7
	Local cCODSB1:= Space(18)		//codigo produto de SB1
	Local CCODBAR:= Space(18)		//CODIGO DE PADRAO BARRAS EM SB1
	Local cFABRIC:= Space(18)		//Codigo OEM ou ORIGINAL do produto
	Local cValSA7:= Space(30)		//validação de existencia da descrição em SA7
	Local cPedSC2:= Space(06)		//pedido em SC2
	Local cCLISC5:=	Space(06)		//cliente em SC5
	Local cLOJSC5:= Space(02)		//loja em SC5
	Local cCliSA1:= Space(30)		//nome cliente em SA1
	Local cB2000 := Space(01)		//validação de uso da matéria prima cB2000 (99999903)
	Local cMODEL := Space(01)       //se "S" valida cliente de SC2 e SC5 contra modelo mv_par08
	Local _cCpoB :=""
	Local _x,i
	Local lVldEan14:=.F.

//Local cImgQldAss:=""


//cImgQldAss:="^XA^FO435,40^GFA,4758,4758,26,,,,,,,,,g03JFE,Y07FF007FF8,X0FCL01FC,W07CO0F8,V03EP03E,U01ER01C,U078K03038J078,T01CI03E0387CJ01E,T0FJ078078C6FCI038,S01C003C6007CF0CCE001E,S0EI0F67E0EC3CE4FC0038,R01CI0C37C0FC8C78CCI0C,R07003863600FEC73CCJ07,R0C003C6337082FD8DF9F801C,Q018003E633FI078FDB9DC00E,Q0601E373EM07B0304003,Q0C03F3FBEN03E304C01C,P0380733FF8O0FB38C00E,P060061B08007KFI03198C03,P0C0761BI07FF81FFE001F98E018,O0180731B003F8J01FC01FB0C00C,O0300199803FN0FC00619C07,O060019F00F8N01F00631E03,O080C0CC07CP03E03F3300C,N0100E0E80FR0F01E71806,N0300E0603CR03C00FB806,N06003180FT0F01DF0018,N0C083B81CT03809C0018,M0181F1E07V0E01C3C04,M0301FCC0EV0701CFC06,M0200DF01CV0380BF803,M0600FA07X0E07D8018,M0C18700EX0700F8008,L0181C601CX038070C0C,L0300E303g0C033E06,L03007307g0E067302,L060C180Cg0303E103,L0C0E1C18g018183018,L0C031818g01C183008,K01801F07gH0E06E004,K0107CE0EgH0707C006,K0206F00CgH03I0702,K060C3C18gH0180FF83,K06083C3gJ0C1FF01,K040C703gJ0E037018,K0C0E306gJ0601E008,K0807F06gJ0601C00C,J01803C0CgJ03018004,J01J01CgJ01818004,J03J018gJ0181I02,J02J03gL0CJ02,J02J03gL0CJ03,J04J06gL06J01,J04J06gL06J018,J0CJ0CgL03J018,J0CJ0CgL03K08,J08J08gL01K08,J08I018gL018J0C,I018I01gN08J04,I01J03gN0CJ04,I01J03gN0CJ06,I01J03gN0CJ06,01hIFC,01hIFC,018hG01C,0187C07BIFBFFE03F03E00F8FFE7IF1FFC7FFC0FFE1C,"
//cImgQldAss:="^FO435,40^GFA,4758,4758,26,,,,,,,,,g03JFE,Y07FF007FF8,X0FCL01FC,W07CO0F8,V03EP03E,U01ER01C,U078K03038J078,T01CI03E0387CJ01E,T0FJ078078C6FCI038,S01C003C6007CF0CCE001E,S0EI0F67E0EC3CE4FC0038,R01CI0C37C0FC8C78CCI0C,R07003863600FEC73CCJ07,R0C003C6337082FD8DF9F801C,Q018003E633FI078FDB9DC00E,Q0601E373EM07B0304003,Q0C03F3FBEN03E304C01C,P0380733FF8O0FB38C00E,P060061B08007KFI03198C03,P0C0761BI07FF81FFE001F98E018,O0180731B003F8J01FC01FB0C00C,O0300199803FN0FC00619C07,O060019F00F8N01F00631E03,O080C0CC07CP03E03F3300C,N0100E0E80FR0F01E71806,N0300E0603CR03C00FB806,N06003180FT0F01DF0018,N0C083B81CT03809C0018,M0181F1E07V0E01C3C04,M0301FCC0EV0701CFC06,M0200DF01CV0380BF803,M0600FA07X0E07D8018,M0C18700EX0700F8008,L0181C601CX038070C0C,L0300E303g0C033E06,L03007307g0E067302,L060C180Cg0303E103,L0C0E1C18g018183018,L0C031818g01C183008,K01801F07gH0E06E004,K0107CE0EgH0707C006,K0206F00CgH03I0702,K060C3C18gH0180FF83,K06083C3gJ0C1FF01,K040C703gJ0E037018,K0C0E306gJ0601E008,K0807F06gJ0601C00C,J01803C0CgJ03018004,J01J01CgJ01818004,J03J018gJ0181I02,J02J03gL0CJ02,J02J03gL0CJ03,J04J06gL06J01,J04J06gL06J018,J0CJ0CgL03J018,J0CJ0CgL03K08,J08J08gL01K08,J08I018gL018J0C,I018I01gN08J04,I01J03gN0CJ04,I01J03gN0CJ06,I01J03gN0CJ06,01hIFC,01hIFC,018hG01C,0187C07BIFBFFE03F03E00F8FFE7IF1FFC7FFC0FFE1C,"
//cImgQldAss+="0187E07NF87F87E01FBUF7FFE1C,0187E0OF87F87E03gFE1C,0187E1OF8FF87E03gFE1C,0187E1OF8FF8FF07gFC1C,0187E1F7C00F81F9FF8FF0IF81F87C3F03FF03FF8001C,0187E3E7C00F81FBFF8FF0IF01F87C3E03FF03FF0021C,0187E3EFC00F81F3FF9FF1IF01F0FC3E03FF03FFI01C,0187E7CFFC0F81F7EF9FF1IF01F0F87E03NFC1C,0187E7CFFC1F81F7CF9FF3FFE01F0F87C03NFC1C,0187EF9FFC1F03FFCF9FF7FFE03F1F87C03JFDIFE1C,0187EF9FF81F03FF8F9KFE03F1F07C07JFCIFC1C,0187FF1F003F03JFBEJFE03E1F07C07JFC007C1C,0187FE3F003E03JFBEFF7FE03E1F0FC07FC0FC007C1C,0187FE3E003E07JFBEJFE07E3F0FC0FFC0FC00FC1C,0187FC3RFCFEKFC3E0KFC0KFC1C,0187FC3RFCFCKFC3E0KF80KF81C,0187F83NFC0FFCFCKF83E0KF81KF81C,0187F87NFC0FFCF8FBIF07E07FFEF81JFE01C,018hG01C,018hG01C,018hG01C,018S08gM01C,018hG01C,018R01gN01C,018080DFA6F622013gLFE1C,018321CI6C767023gMF1C,018731EI6C7E7027FFD3IB3AFBE1FC387DF5DDJF1C,018731667EF5E9807FFDBBD739FIDFD3B7BF7DDJF1C,018771FI6C5EF807FFDBBD73EF5DDFDB872F9DDJF1C,0187D3FI6C4EF847FFDBBEF3F74EDFDFB76EFDDJF1C,0181E23E66F460C0gNF1C,01808P08gMFE1C,018R08gN01C,018hG01C,018hG01C,01hIFC,01hIFC,007hHFC,J04J06gL06J018,J04J03gL0CJ018,J02J018gJ018J03,J02J018gJ018J03,J03J01CgJ018J02,J03I030CgJ03K06,J01800306gJ06007004,K0800603gJ0E01FC0C,K0800F03gJ0C019C08,K0C01F018gH018038E08,K0601BE0CgH03007861,K0603FE0EgH03007863,K0203F006gH060018C3,K01I0783gH0C00CFC6,"
//cImgQldAss+="K01800FC18g01803E704,L0801860Cg030073808,L0C030706g060061C18,L04030F07g0E0060E18,L02011C81CX03801B843,L0301B980EX030019C02,L0180E3807X0E0018E0C,M08043C038V01C001C70C,M04003F81CV038003C018,M06006FC07V0E003E603,M03007E603CT03C004FE07,M010078600ET07800E3F06,M01CI060038R01C003B060C,N0C001E601ER07800738018,N03003FE007CP03EI0A1C03,N030033CE00FP0F8I0C0E06,N0180319F007EN07EI06E060C,O0E01F398007EL07FI01E60018,O0600F318001FFJ0FF8I03B7003,O0180261BCI07KFJ01631806,O01C00E33FJ01FF8K03E1980C,P0600C773S03B1D818,P03I0679B8P06FB9C06,P01800E19BFO0IF9F80C,Q0E004C387N01FBB9F018,Q03I0E3237E3I01F919F8006,Q018007F3E667D861FB18F800C,R07001C0E62CECE0190C3803,R038I0C678C6FE0398CI0E,S0EI0FE3CF0FC0F98C001C,S038001CC63C6C00CFC00F,S01EI047IC7800C6001C,T038I038FC380FCI0E,U0EK07C380CI03C,U038S0F,V078Q0F,W0FP07C,W03FN07E,X01FEJ03FC,Y01LFC,,,,,,,,,,,,,,,,,,"
//cImgQldAss+="K01800FC18g01803E704,L0801860Cg030073808,L0C030706g060061C18,L04030F07g0E0060E18,L02011C81CX03801B843,L0301B980EX030019C02,L0180E3807X0E0018E0C,M08043C038V01C001C70C,M04003F81CV038003C018,M06006FC07V0E003E603,M03007E603CT03C004FE07,M010078600ET07800E3F06,M01CI060038R01C003B060C,N0C001E601ER07800738018,N03003FE007CP03EI0A1C03,N030033CE00FP0F8I0C0E06,N0180319F007EN07EI06E060C,O0E01F398007EL07FI01E60018,O0600F318001FFJ0FF8I03B7003,O0180261BCI07KFJ01631806,O01C00E33FJ01FF8K03E1980C,P0600C773S03B1D818,P03I0679B8P06FB9C06,P01800E19BFO0IF9F80C,Q0E004C387N01FBB9F018,Q03I0E3237E3I01F919F8006,Q018007F3E667D861FB18F800C,R07001C0E62CECE0190C3803,R038I0C678C6FE0398CI0E,S0EI0FE3CF0FC0F98C001C,S038001CC63C6C00CFC00F,S01EI047IC7800C6001C,T038I038FC380FCI0E,U0EK07C380CI03C,U038S0F,V078Q0F,W0FP07C,W03FN07E,X01FEJ03FC,Y01LFC,,,,,,,,,,,,,,,,,,^XZ"


	Private cMadein := ''			//Descricao da origem do produto

	lVldEan14:=SuperGetMV("VDVLDEAN14",.F.,"/C/D/")
//****** CARGA DAS VARIÁVEIS ************************************************************************************************
//************** SETANDO PRODUTO PARA O PARAMETRO MV_PAR02 *****************************
	If mv_par02 <> ''
		DbSelectArea("SC2")
		DbSetOrder(1)
		if DbSeek(xFilial("SC2")+MV_PAR02)
			mv_par01 := SC2->C2_PRODUTO
			cPedSC2 := SC2->C2_PEDV2
		ElseIf alltrim(mv_par01) = '' .or. Empty(alltrim(mv_par01))
			msgbox ("OP em branco ou invalida", "Etiquetas")
			return
		endif
	endif
//**************************************************************************************
//****************** BUSCANDO DADOS DO CLIENTE PELO PEDIDO *****************************
	If cPedSC2 <> ''
		DbSelectArea("SC5")
		DbSetOrder(1)
		if DbSeek(xFilial("SC5")+cPedSC2)
			cCLISC5 := SC5->C5_CLIENTE
			cLOJSC5 := SC5->C5_LOJACLI
		Else
			cclisc5 := ''
			clojsc5 := ''
			cclisa1 := ''
		endif
	EndIf
	If cCLISC5 <> '' .or. !Empty (cCLISC5)
		DbSelectArea("SA1")
		DbSetOrder(1)
		if DbSeek(xFilial("SA1")+cCLISC5+cLOJSC5)
			cCliSA1 := SA1->A1_NOME
		endif
	endif
//**************************************************************************************
//************** SETANDO DESCRIÇÕES, APLICAÇÃO DE SB1 **********************************
	cDescP 	:= ''
	cDescE 	:= ''
	cDescI 	:= ''
	cDescA 	:= ''
	cDescT 	:= ''
	cLoc   	:= ''
	cUM 		:= ''
	cCODSB1	:= ''
	CCODBAR	:= ''
	cCODIGO	:= ''
	CFABRIC 	:= ''
	cQEMB   	:= ''
	cB1GRU		:= ''

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SB1")+mv_par01,.T.)
		cDescP 	:= SB1->B1_DSCP1
		cDescE 	:= SB1->B1_DSCESP1
		cDescI 	:= SB1->B1_DSCIN1
		cDescA 	:= SB1->B1_APLIC
		cDescT 	:= SB1->B1_DESITA
		cLoc   	:= SubStr(SB1->B1_LOCFIS,1,15)
		cUM 	:= SB1->B1_UM
		cCODSB1	:= SB1->B1_COD
		If mv_par09 = 1   //colocado por Luciana em 03/10/2012 a pedido de Thagor geração código EAN
			CCODBAR	:= SB1->B1_CODBAR
		Else
			CCODBAR	:= SB1->B1_YCODEAN
		Endif
		cCODIGO	:= cCODSB1
		CFABRIC := SB1->B1_FABRIC
		cQEMB   := SB1->B1_QE
		cB1GRU	:= SB1->B1_GRVENDA

		//Sensus Tenologia - 19/02/2015 - Crele Cristina - Verificar se pais preenchido
		cMadein := iif(!empty(alltrim(SB1->B1_PAISDES)), alltrim(SB1->B1_PAISDES), '')
	Endif


/* Sensus Tenologia - 19/02/2015 - Crele Cristina - Verificar origem do produto */ //-----------ATENÇÃO-----------
	_cPrdOnde := mv_par01
/*_cPrdPI := alltrim(mv_par01)+'Z' + space(tamSx3('B1_COD')[1]-len(alltrim(mv_par01)+'Z'))
SG1->(dbSetOrder(1))
if SG1->(dbSeek(xFilial('SG1')+mv_par01+_cPrdPI))
if alltrim(SG1->G1_COD) == alltrim(mv_par01) .and. alltrim(SG1->G1_COMP) == alltrim(_cPrdPI)
_cPrdOnde := SG1->G1_COMP
endif
_cAliasO := GetNextAlias()

BeginSql Alias _cAliasO
SELECT TOP(1) D1_EMISSAO ,A2_CODPAIS, A2_PAIS, A2_COD, A2_LOJA, D1_COD, YA_DESCR
FROM %Table:SA2% SA2
INNER JOIN %Table:SYA% SYA on YA_CODGI = A2_PAIS
INNER JOIN %Table:SD1% SD1 on D1_FORNECE = A2_COD and D1_LOJA = A2_LOJA
INNER JOIN %Table:SF1% SF1 on D1_DOC = F1_DOC and D1_SERIE = F1_SERIE
INNER JOIN %Table:SA5% SA5 on A5_FORNECE = D1_FORNECE and A5_LOJA = D1_LOJA and A5_PRODUTO = D1_COD
INNER JOIN %Table:SB1% SB1 on B1_COD = D1_COD and B1_FILIAL = D1_FILIAL
WHERE SYA.%NotDel% and SD1.%NotDel% and SF1.%NotDel% and SA2.%NotDel% and SA5.%NotDel% and SA5.%NotDel% and SB1.%NotDel%
and D1_FILIAL = F1_FILIAL
and SD1.D1_COD = %Exp:_cPrdOnde% and SF1.F1_TIPO = 'N'
and  SB1.B1_TIPO <> 'XE'
group by A2_CODPAIS, A2_PAIS, A2_COD, A2_LOJA, D1_COD, D1_EMISSAO, YA_DESCR
order by D1_EMISSAO desc
EndSql

cMadein := iif(!empty(alltrim((_cAliasO)->YA_DESCR)), alltrim((_cAliasO)->YA_DESCR), 'Brazil')
If ( Select(_cAliasO) <> 0 )
(_cAliasO)->(dbCloseArea())
Endif
/* Fim */
//else--------------------------------------------ATENÇÃO--------------
/*
// monto array com as estruturas
_aArray := SMSForma("SB1",0,99,1,,.F.,"")
_aArray2 := _aArray[2]
_nPossui := 0
*/
// valido se o primeiro item possui, ou não estrutura. Se não possuir, me posiciono no primeiro item do array. Caso contrário, o segundo.
	_nPossui := 0
	if empty(cMadein)
		_cAliastmp := getnextAlias()
		BeginSql Alias _cAliastmp
		
		select COUNT(*) as QTDE from %Table:SG1% SG1
		where G1_COD = %Exp:_cPrdOnde%
		and  SG1.%NotDel%
		
		EndSql  //-----------------------ATENÇÃO--------------------
		_nPossui := (_cAliastmp)->QTDE

		If ( Select(_cAliastmp) <> 0 )
			(_cAliastmp)->(dbCloseArea())
		Endif
	Endif
/*
if _nPossui = 0
_cCodPr01 := _aArray2[1][4] // código do produto
_nVlrpr01 := _aArray2[1][6]
else
_cCodPr01 := _aArray2[2][4] // código do produto
_nVlrpr01 := _aArray2[2][6]
endif
for nX := 2 to len(_aArray2)
_cCodPr02 := _aArray2[nX][4] // código do produto
_nVlrpr02 := _aArray2[nX][6]
if _nVlrpr02 >_nVlrpr01 .and. !(substr(_cCodPr02,1,5)$ "-----|.....") .and. (alltrim(_aArray2[nX][9]) <> "MO" .and. !empty(alltrim(_aArray2[nX][9])) )
_cCodPr01 := _cCodPr02 // código do produto
_nVlrpr01 := _nVlrpr02
endif
next nX
_cPrdOnde := _cCodPr01
Pergunte(cPerg,.F.)
*/
	if empty(cMadein) .and. empty(_nPossui) // não possui estrutura
		_cAliastmp2 := getnextAlias()
		BeginSql Alias _cAliastmp2
		
		SELECT TOP (1)B1.B1_COD, B1.B1_DESC, SYA.YA_DESCR, F1_DOC, D1_EMISSAO, B1_TIPO
		FROM %Table:SB1% B1
		LEFT JOIN %Table:SD1% D1 ON D1_COD = B1_COD
		LEFT JOIN %Table:SF1% F1 ON D1_SERIE = F1_SERIE AND D1_DOC = F1_DOC AND F1_FORNECE = D1_FORNECE AND F1_LOJA = D1_LOJA
		LEFT JOIN %Table:SA2% A2 ON A2_COD = F1_FORNECE AND F1_LOJA = A2_LOJA
		LEFT JOIN %Table:SYA% SYA ON YA_CODGI = A2.A2_PAIS
		WHERE  B1_COD = %Exp:_cPrdOnde%
		AND B1_TIPO = 'ME'
		AND B1.%NotDel%
		AND B1_FILIAL = %xFilial:SB1%
		AND D1.%NotDel%
		AND D1_FILIAL = %xFilial:SD1%
		AND F1.%NotDel%
		AND F1_FILIAL = %xFilial:SF1%
		AND F1_TIPO = 'N'
		AND F1_EST = 'EX'
		AND A2.%NotDel%
		AND SYA.%NotDel%
		ORDER BY  F1_EMISSAO DESC
		endSql
	elseif empty(cMadein) // possui estrutura
		_cAliastmp2 := getnextAlias()
		BeginSql Alias _cAliastmp2
		
		SELECT TOP (1)G1.G1_COMP,G1.G1_QUANT, B1.B1_DESC, SYA.YA_DESCR, F1_DOC, D1_EMISSAO, (B1.B1_CUSTD*G1.G1_QUANT) AS CUSTO
		FROM %Table:SB1% B1
		LEFT JOIN %Table:SG1% G1 ON G1_COMP = B1_COD
		LEFT JOIN %Table:SD1% D1 ON D1_COD = B1_COD
		LEFT JOIN %Table:SF1% F1 ON D1_SERIE = F1_SERIE AND D1_DOC = F1_DOC AND F1_FORNECE = D1_FORNECE AND D1_LOJA = F1_LOJA
		LEFT JOIN %Table:SA2% A2 ON A2_COD = F1_FORNECE AND F1_LOJA = A2_LOJA
		LEFT JOIN %Table:SYA% SYA ON YA_CODGI = A2.A2_PAIS
		WHERE  G1_COD = %Exp:_cPrdOnde%
		AND B1.D_E_L_E_T_ <> '*'
		AND B1_FILIAL = %xFilial:SB1%  
		AND G1_FILIAL = %xFilial:SG1%
		AND G1.%NotDel%
		AND D1.%NotDel%
		AND D1_FILIAL = %xFilial:SD1%
		AND F1.%NotDel%
		AND F1_FILIAL = %xFilial:SF1%
		AND F1_TIPO = 'N'
		//	AND F1_EST = 'EX'
		AND B1_TIPO = 'PI'
		AND A2.%NotDel%
		AND SYA.%NotDel%
		ORDER BY CUSTO DESC, F1_EMISSAO DESC
		endSql
	endif

	if empty(cMadein)
		cMadein := iif(!empty(alltrim((_cAliastmp2)->YA_DESCR)), alltrim((_cAliastmp2)->YA_DESCR), 'Brazil')

		If ( Select(_cAliastmp2) <> 0 )
			(_cAliastmp2)->(dbCloseArea())
		Endif

	endif

//endif
//Procurar a origem
/* C2 Consultoria - 09/05/2014 - Tratamento do codigo de barras EAN14 x complemento do produto */
	_cCpoEan := ''
	cQtdETQ  := mv_par03
	if mv_par09 == 3
		dbSelectArea('SB5');dbsetorder(1)
		if !dbSeek(xFilial('SB5')+mv_par01)
			msgbox ("Produto informado nao possui complemento cadastrado.", "Etiquetas - Modelo EAN 14")
			return
		else

			aOpsCx := {}
			aCpoCx := {}

			For _x := 1 to 8
				///		For _x := 1 to 2
				_cCpo := 'SB5->B5_EAN14'+strzero(_x,1)
				_cCpoB := 'SB5->B5_EAN14'+strzero(_x,1)+"B"

				If(lVldEan14)
					If (&(_cCpoB))=='2'
						if !empty(&(_cCpo))
							aadd(aOpsCx, 'Qtde de '+alltrim(str(&(_cCpo),10)))
							aadd(aCpoCx, strzero(_x,1))
						endif
					Endif
				Else
					If (&(_cCpoB))<>'1'
						if !empty(&(_cCpo))
							aadd(aOpsCx, 'Qtde de '+alltrim(str(&(_cCpo),10)))
							aadd(aCpoCx, strzero(_x,1))
						endif
					Endif
				EndIf


			next

			if empty(len(aOpsCx))
				msgbox ("Produto informado nao possui quantidade de caixas informadas ou está com cadastro de quantidades bloqueado.", "Etiquetas - Modelo EAN 14")
				return
			endif

			aRet := {}
			aParamBox := {}
			_mvpar01 := mv_par01
			AADD(aParamBox,{3,"Quantidade da Caixa Fechada",IIF(Set(_SET_DELETED),1,2),aOpsCx,50,"",.F.})

			If ParamBox(aParamBox,"Etiqueta Modelo EAN14",@aRet)
				For i:=1 To Len(aRet)
					_cCpoEan := aCpoCx[aRet[i]]
					CCODBAR := alltrim(CCODBAR)+_cCpoEan

					cQtdETQ := alltrim(str(&('SB5->B5_EAN14'+_cCpoEan),15))
				Next
			else
				return
			Endif
			mv_par01 := _mvpar01

		endif
	endif


//***************************************************************************************
//****************** Amarracao de grupos de venda - descricao generica ******************
	dbSelectArea("SZV")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SZV")+cB1GRU,.T.)
		cGRVEN  := SZV->ZV_GRUPO
		cGEN01  := SZV->ZV_GEN01
		cGEN02  := SZV->ZV_GEN02
		cGEN03  := SZV->ZV_GEN03
		cGEN04  := SZV->ZV_GEN04
		cGEN05  := SZV->ZV_GEN05
		cGEN06  := SZV->ZV_GEN06
	EndIf
//***************************************************************************************

//******************** VALIDACOES DO MODELO DE ETIQUETAS CENTAURO **********************
	If SUBSTR(ALLTRIM(mv_par01),( len(alltrim(mv_par01))-1 ),( len(alltrim(mv_par01)) )) == '/C'.AND. mv_par08 <> '09'.AND. mv_par08 <> '20'.AND. mv_par08 <> '98'
		mv_par08 = '09'
		msgbox ('Modelo de etiquetas alterado para 09 - CENTAURO devido ao código do produto terminar com /C', "Etiquetas")
	EndIf
//****************** FIM VALIDACOES DO MODELO DE ETIQUETAS CENTAURO ********************

//********************* VALIDACAO E PREENCHIMENTO DAS DESCRICOES ***********************
	If empty(cDescP)
		cDescP := '.'
	EndIf

	If empty(cDescE)
		cDescE := '.'
	EndIf

	If empty(cDescI)
		cDescI := '.'
	EndIf

	If empty(cDescA)
		cDescA := '.'
	EndIf

	If empty(cDescT)
		cDescT := '.'
	EndIf

/* Sensus Tecnologia - Crele Cristina - Verificação do idioma para o novo codigo do cliente Athena */
	if mv_par08 == '20' .and. mv_par04 <> 3
		msginfo ("O modelo de etiqueta "+mv_par08+" exige o idioma Italiano para sua impressão!","Etiquetas","STOP")
		return
	endif
/* Fim */

//** Alterado a condição do mv_par08 = 98 por Jonatan Potrikus 24/11/2017
	IF mv_par04 == 5
		If mv_par08 == '03' .or. mv_par08 == '04'  .or. mv_par08 == '15' .or. mv_par08 == '09A' .or. mv_par08 == '94' .or. mv_par08 = '95' .or. mv_par08 = '88'
			cDesc1 := ALLTRIM(SUBSTR(cDescP,01,65))+space(65-len(alltrim(SUBSTR(cDescP,01,65))))+" "
			cDesc2 := ALLTRIM(SUBSTR(cDescE,01,65))+space(65-len(alltrim(SUBSTR(cDescE,01,65))))+" "
			cDesc3 := ALLTRIM(SUBSTR(cDescI,01,65))+space(65-len(alltrim(SUBSTR(cDescI,01,65))))+" "
			cDesc4 := ALLTRIM(SUBSTR(cDescA,01,65))+space(65-len(alltrim(SUBSTR(cDescA,01,65))))+" "
			cDescX := ALLTRIM(SUBSTR(cDescA,66,130))+space(65-len(alltrim(SUBSTR(cDescA,66,130))))+" "
			cDesc5 := ALLTRIM(SUBSTR(cDescT,01,65))+space(65-len(alltrim(SUBSTR(cDescT,01,65))))+" "
		else
///		cDesc1 := ALLTRIM(SUBSTR(cDescP,01,50))+space(50-len(alltrim(SUBSTR(cDescP,01,50))))+" "
			cDesc1 := ALLTRIM(SUBSTR(cDescP,01,37))+space(37-len(alltrim(SUBSTR(cDescP,01,37))))+" "
			cDesc2 := ALLTRIM(SUBSTR(cDescE,01,50))+space(50-len(alltrim(SUBSTR(cDescE,01,50))))+" "
			cDesc3 := ALLTRIM(SUBSTR(cDescI,01,50))+space(50-len(alltrim(SUBSTR(cDescI,01,50))))+" "
			cDesc4 := ALLTRIM(SUBSTR(cDescA,01,50))+space(50-len(alltrim(SUBSTR(cDescA,01,50))))+" "
			cDescX := ALLTRIM(SUBSTR(cDescA,51,100))+space(50-len(alltrim(SUBSTR(cDescA,51,100))))+" "
			cDesc5 := ALLTRIM(SUBSTR(cDescT,01,50))+space(50-len(alltrim(SUBSTR(cDescT,01,50))))+" "
		EndIf
	ELSE
		DO CASE
		CASE mv_par08 == '98' .or. mv_par08 == '42' .or. mv_par08 == '89'
			cDesc1 := ALLTRIM(SUBSTR(cDescP,01,50))+space(50-len(alltrim(SUBSTR(cDescP,01,50))))+" "
			cDesc2 := ALLTRIM(SUBSTR(cDescE,01,50))+space(50-len(alltrim(SUBSTR(cDescE,01,50))))+" "
			cDesc3 := ALLTRIM(SUBSTR(cDescI,01,50))+space(50-len(alltrim(SUBSTR(cDescI,01,45))))+" "
			cDesc5 := ALLTRIM(SUBSTR(cDescT,01,50))+space(50-len(alltrim(SUBSTR(cDescT,01,45))))+" "
			cDesc4 := ALLTRIM(SUBSTR(cDescA,01,50))+space(50-len(alltrim(SUBSTR(cDescA,01,50))))+" "
			cDescX := ALLTRIM(SUBSTR(cDescA,51,100))+space(50-len(alltrim(SUBSTR(cDescA,51,100))))+" "

		CASE mv_par08 == '99'
			cDesc1 := ALLTRIM(SUBSTR(cDescP,01,50))+space(50-len(alltrim(SUBSTR(cDescP,01,50))))+" "
			cDesc2 := ALLTRIM(SUBSTR(cDescE,01,50))+space(50-len(alltrim(SUBSTR(cDescE,01,50))))+" "
			cDesc3 := ALLTRIM(SUBSTR(cDescI,01,50))+space(50-len(alltrim(SUBSTR(cDescI,01,45))))+" "
			cDesc5 := ALLTRIM(SUBSTR(cDescT,01,50))+space(50-len(alltrim(SUBSTR(cDescT,01,45))))+" "
			cDesc4 := ALLTRIM(SUBSTR(cDescA,01,38))+space(38-len(alltrim(SUBSTR(cDescA,01,38))))+" "
			cDescX := ALLTRIM(SUBSTR(cDescA,39,80))+space(50-len(alltrim(SUBSTR(cDescA,39,80))))+" "

		OTHERWISE
			//	cDesc1 := ALLTRIM(SUBSTR(cDescP,01,45))+space(45-len(alltrim(SUBSTR(cDescP,01,45))))+" "
			cDesc1 := ALLTRIM(SUBSTR(cDescP,01,50))+space(50-len(alltrim(SUBSTR(cDescP,01,50))))+" "
			cDesc2 := ALLTRIM(SUBSTR(cDescE,01,45))+space(45-len(alltrim(SUBSTR(cDescE,01,45))))+" "
			cDesc3 := ALLTRIM(SUBSTR(cDescI,01,45))+space(45-len(alltrim(SUBSTR(cDescI,01,45))))+" "
			cDesc5 := ALLTRIM(SUBSTR(cDescT,01,45))+space(45-len(alltrim(SUBSTR(cDescT,01,45))))+" "
			cDesc4 := ALLTRIM(SUBSTR(cDescA,01,45))+space(45-len(alltrim(SUBSTR(cDescA,01,45))))+" "
			cDescX := ALLTRIM(SUBSTR(cDescA,46,90))+space(45-len(alltrim(SUBSTR(cDescA,46,90))))+" "
		ENDCASE

	ENDIF

	If mv_par08 == '41'
		//If mv_par06 == 2 //ZEBRA
		/*cDesc1 := ALLTRIM(SUBSTR(cDescT,01,42))+space(42-len(alltrim(SUBSTR(cDescT,01,42))))+" "
		cDesc2 := ALLTRIM(SUBSTR(cDescT,43,84))+space(42-len(alltrim(SUBSTR(cDescT,43,84))))+" "
		cDesc4 := ALLTRIM(SUBSTR(cDescA,01,42))+space(42-len(alltrim(SUBSTR(cDescA,01,42))))+" "
		cDescX := ALLTRIM(SUBSTR(cDescA,43,84))+space(42-len(alltrim(SUBSTR(cDescA,43,84))))+" "*/

	//ElseIf mv_par06 == 1 //ARGOX
		
		cCli  	:= '40910 '//observar espaço após o código
		cLoja	:= '01'

		DbSelectArea("SA7")
		dbSetOrder(1)
		dbGoTop()

		If dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01,.T.)
			/*cDesc1 := ALLTRIM(SA7->A7_DESCCLI)
			cDesc4 := ALLTRIM(SA7->A7_APLICAC)*/

			cDesc1:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),1,49)
			cDesc2:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),50,50)
			cDesc3:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),100,50)
			cDesc4:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),150,50)

			cDesc5:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),1,49)
			cDesc6:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),50,50)
			cDesc7:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),100,50)
			cDesc8:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),150,50)
			cDesc9:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),200,50)

		EndIf	
	//EndIf
EndIf

If mv_par08 == '43'
	//If mv_par06 == 2 //ZEBRA
		/*cDesc1 := ALLTRIM(SUBSTR(cDescT,01,42))+space(42-len(alltrim(SUBSTR(cDescT,01,42))))+" "
		cDesc2 := ALLTRIM(SUBSTR(cDescT,43,84))+space(42-len(alltrim(SUBSTR(cDescT,43,84))))+" "
		cDesc4 := ALLTRIM(SUBSTR(cDescA,01,42))+space(42-len(alltrim(SUBSTR(cDescA,01,42))))+" "
		cDescX := ALLTRIM(SUBSTR(cDescA,43,84))+space(42-len(alltrim(SUBSTR(cDescA,43,84))))+" "*/

	//ElseIf mv_par06 == 1 //ARGOX
		
		cCli  	:= '421753' 		//observar espaço após o código
		cLoja	:= '01'

		DbSelectArea("SA7")
		dbSetOrder(1)
		dbGoTop()

		If dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01,.T.)
			/*cDesc1 := ALLTRIM(SA7->A7_DESCCLI)
			cDesc4 := ALLTRIM(SA7->A7_APLICAC)*/

			/*cDesc1:=ALLTRIM(SA7->A7_CODCLI)//SUBSTR(ALLTRIM(SA7->A7_DESCCLI),1,49)
			cDesc1:=ALLTRIM(SA7->A7_CODCLI)//SUBSTR(ALLTRIM(SA7->A7_DESCCLI),1,49)*/
			cDesc1:=SUBSTR(ALLTRIM(SA7->A7_CODCLI),1,23)
			
			cDesc2:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),1,24)
			cDesc3:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),25,24)
			cDesc4:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),49,24)
			cDesc5:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),73,24)
			cDesc6:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),97,24)
			//cDesc5:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),49,72) //SUBSTR(ALLTRIM(SA7->A7_DESCCLI),150,50)
			//cDesc4:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),150,50)

			/*cDesc5:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),1,49)
			cDesc6:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),50,50)
			cDesc7:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),100,50)
			cDesc8:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),150,50)
			cDesc9:=SUBSTR(ALLTRIM("Comp: "+SA7->A7_APLICAC),200,50)*/

		EndIf	
	//EndIf
EndIf

If mv_par08 == '44'
	
		cCli  	:= '40904 ' 		//observar espaço após o código
		cLoja	:= '01'

		DbSelectArea("SA7")
		dbSetOrder(1)
		dbGoTop()

		If dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01,.T.)
			
			cDesc1:=SUBSTR(ALLTRIM(SA7->A7_CODCLI),1,23)
	
			cDesc2:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),1,24)
			cDesc3:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),25,24)
			
			cDesc4:=SUBSTR(ALLTRIM(SA7->A7_APLICAC),1,24)
			cDesc5:=SUBSTR(ALLTRIM(SA7->A7_APLICAC),25,24)
			cDesc6:=SUBSTR(ALLTRIM(SA7->A7_APLICAC),49,24)

			
			
		EndIf	
EndIf

If mv_par08 == '09' .or. mv_par08 == '04'
	If mv_par06 == 2
		cDesc1 := ALLTRIM(SUBSTR(cDescT,01,42))+space(42-len(alltrim(SUBSTR(cDescT,01,42))))+" "
		cDesc2 := ALLTRIM(SUBSTR(cDescT,43,84))+space(42-len(alltrim(SUBSTR(cDescT,43,84))))+" "
		cDesc4 := ALLTRIM(SUBSTR(cDescA,01,42))+space(42-len(alltrim(SUBSTR(cDescA,01,42))))+" "
		cDescX := ALLTRIM(SUBSTR(cDescA,43,84))+space(42-len(alltrim(SUBSTR(cDescA,43,84))))+" "
	ElseIf mv_par06 == 1
		cDesc1 := ALLTRIM(SUBSTR(cDescT,01,50))+space(50-len(alltrim(SUBSTR(cDescT,01,50))))+" "
		cDesc2 := ALLTRIM(SUBSTR(cDescT,01,50))+space(50-len(alltrim(SUBSTR(cDescT,01,50))))+" "
		cDesc4 := ALLTRIM(SUBSTR(cDescA,01,50))+space(50-len(alltrim(SUBSTR(cDescA,01,50))))+" "
		cDescX := ALLTRIM(SUBSTR(cDescA,51,100))+space(50-len(alltrim(SUBSTR(cDescA,51,100))))+" "
	EndIf
EndIf

//************************ COMPLEMENTO DE VALIDACAO CENTAURO ***************************
If mv_par08 = '09'
	If mv_par06 == 1
		mv_par08 := '09A' // CENTAURO MODELO ARGOX
	Else
		mv_par08 = '09Z'  // CENTAURO MODELO ZEBRA
	EndIf
EndIf
//********************** FIM COMPLEMENTO DE VALIDACAO CENTAURO *************************

If mv_par08 == '92'
	cDesc1 := ALLTRIM(SUBSTR(cDescP,01,24))+space(24-len(alltrim(SUBSTR(cDescP,01,24))))+" "
	cDesc2 := ALLTRIM(SUBSTR(cDescP,25,48))+space(24-len(alltrim(SUBSTR(cDescP,25,48))))+" "
	cDesc4 := ALLTRIM(SUBSTR(cDescA,01,24))+space(24-len(alltrim(SUBSTR(cDescA,01,24))))+" "
	cDescX := ALLTRIM(SUBSTR(cDescA,25,48))+space(24-len(alltrim(SUBSTR(cDescA,25,48))))+" "
EndIf

If mv_par08 == '86'
	
		cCli  	:= '29195 ' 		//observar espaço após o código
		cLoja	:= '01'

		DbSelectArea("SA7")
		dbSetOrder(1)
		dbGoTop()

		If dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01,.T.)
			
			cDesc1:=ALLTRIM(SA7->A7_CODCLI)
			cDesc2:=ALLTRIM(SA7->A7_DESCCLI)

			/*cDesc1:=SUBSTR(ALLTRIM(SA7->A7_CODCLI),1,23)
			cDesc2:=SUBSTR(ALLTRIM(SA7->A7_DESCCLI),1,24)*/
			
		EndIf	
EndIf

If mv_par08 == '85'
	
		cCli  	:= '29195 ' 		//observar espaço após o código
		cLoja	:= '01'

		DbSelectArea("SA7")
		dbSetOrder(1)
		dbGoTop()

		If dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01,.T.)
			
			cDesc1:=ALLTRIM(SA7->A7_CODCLI)
			cDesc2:=ALLTRIM(SA7->A7_DESCCLI)
			
		EndIf	
EndIf

If mv_par08 == '89'
	cDesc1 := ALLTRIM(SUBSTR(cDescP,01,24))+space(24-len(alltrim(SUBSTR(cDescP,01,24))))+" "
	cDesc2 := ALLTRIM(SUBSTR(cDescP,25,48))+space(24-len(alltrim(SUBSTR(cDescP,25,48))))+" "
	cDesc4 := ALLTRIM(SUBSTR(cDescA,01,24))+space(24-len(alltrim(SUBSTR(cDescA,01,24))))+" "
	cDescX := ALLTRIM(SUBSTR(cDescA,25,48))+space(24-len(alltrim(SUBSTR(cDescA,25,48))))+" "
EndIf

If mv_par08 == '93' .or. mv_par08 == '95'
	cDesc1 := ALLTRIM(SUBSTR(cDescP,01,40))+space(40-len(alltrim(SUBSTR(cDescP,01,40))))+" "
	cDesc2 := ALLTRIM(SUBSTR(cDescP,41,80))+space(40-len(alltrim(SUBSTR(cDescP,41,80))))+" "
	cDesc4 := ALLTRIM(SUBSTR(cDescA,01,40))+space(40-len(alltrim(SUBSTR(cDescA,01,40))))+" "
	cDescX := ALLTRIM(SUBSTR(cDescA,41,80))+space(40-len(alltrim(SUBSTR(cDescA,41,80))))+" "
EndIf

//**************************************************************************************
//********* SETANDO VALIDACAO DE USO MATERIA PRIMA cB2000 (99999903) ********************
/*
dbSelectArea("SZD")
dbSetOrder(1)
dbGoTop()
If dbSeek("01"+MV_PAR01)
cB2000	:= 'S'
Else
cB2000	:= 'N'
EndIf
*/
//**************************************************************************************
//************** SETANDO CÓDIGO/LOJA DO CLIENTE ****************************************

// Atraves do parametro cModel valido se este modelo de etiqueta faz verificacao de cliente pela OP e pedido de vendas
//If mv_par08 == '03' .or. mv_par08 == '04' .or. mv_par08 == '06' .or. mv_par08 == '07' .or. mv_par08 > '15'
		If mv_par08 == '03' .or. mv_par08 == '04' .or. mv_par08 == '06' .or. mv_par08 == '07' .or. (mv_par08 > '15' .and. mv_par08 <> '20')
			cMODEL := 'N'
		ELSE
			CMODEL := 'S'
		EndIf

		If mv_par08 == '01' //****** CLIENTE CYCLE *********************************************
			cCli  	:= '35059 ' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '02' //****** CLIENTE MYESA *****************************************
			cCli  	:= '34843 ' 		//observar espaço após o código
			cLoja	:= '02'
		ElseIf mv_par08 == '05' //****** CLIENTE SABO ******************************************
			cCli  	:= '34769 ' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '06' //****** CLIENTE OREGON ****************************************
			cCli  	:= '29195 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '07' //****** CLIENTE ROTARY ****************************************
			cCli  	:= '26895 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '08' //****** CLIENTE SAYTO *****************************************
			cCli  	:= '29246 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '09A' .or. mv_par08 == '09Z' .or. mv_par08 == '09' //****** CLIENTE CENTAURO  **************
			cCli  	:= '35904 ' 		//observar espaço após o código
			cLoja 	:= '01'
	/* Sensus Tecnologia - Crele Cristina - Novo cliente */
			//cCli2 	:= '20063 ' 		//observar espaço após o código
			//cLoja2	:= '01'
	/* Fim */
			//ElseIf mv_par08 == '09A' .or. mv_par08 == '09Z' //****** CLIENTE CENTAURO ANTIGA **************
			//	cCli2 	:= '20063 ' 		//observar espaço após o código
			//	cLoja2	:= '01'
		ElseIf mv_par08 == '10' //****** CLIENTE FREMAR ****************************************
			cCli  	:= '35778 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '11' //****** CLIENTE MXBR ******************************************
			cCli  	:= '35814 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '12' //****** CLIENTE AMESUR ****************************************
			cCli  	:= '27748 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '13' //****** CLIENTE PAVONI ****************************************
			cCli  	:= '34643 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '14' //****** CLIENTE CMP - MAREMOTO ********************************
			cCli  	:= '26706 ' 		//observar espaço após o código
			cLoja 	:= '02'
		ElseIf mv_par08 == '40' //****** CLIENTE CHOHO ********************************
			cCli  	:= '39838 ' 		//observar espaço após o código
			cLoja 	:= '01'
		ElseIf mv_par08 == '15' //****** CLIENTE JG MOTORS *************************************
			cCli  	:= '36238 ' 		//observar espaço após o código
			cLoja 	:= '01'
			//ElseIf mv_par08 == '16' .or. mv_par08 == '04' //****** CLIENTE ATHENA ****************
			//	cCli 	:= '35904 ' 		//observar espaço após o código
			//	cLoja	:= '01'
	/* Sensus Tecnologia - Crele Cristina - Novo cliente */
		ElseIf mv_par08 == '21' .or. mv_par08 == '22' //****** CLIENTE HUSQVARNA ********************************
			cCli 	:= '29258 ' 		//observar espaço após o código
			cLoja	:= '04'

			cCli2 	:= '29169 ' 		//observar espaço após o código
			cLoja2	:= '01'

			cCli3 	:= '36922 ' 		//observar espaço após o código
			cLoja3	:= '04'


		ElseIf mv_par08 == '20' //****** NOVO CLIENTE CENTAURO ATHENA **************
			cCli  	:= '20063 ' 		//observar espaço após o código
			cLoja 	:= '01'
	/* Fim */
		ElseIf mv_par08 == '41' //****** CLIENTE FANALCA S.A. FABRICA NACIONAL DE AUTOPARTES ******************************************
			cCli  	:= '40910 ' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '42' //****** CLIENTE STIHL******************************************
			cCli  	:= '27183 ' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '43' //****** CLIENTE DISTRIBUIDORA OCHENTA Y SEIS******************************************
			cCli  	:= '421753' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '44' //****** CLIENTE AFANE S.A ******************************************
			cCli  	:= '40904 ' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '85' //****** CLIENTE SKF ******************************************
			cCli  	:= '29195 ' 		//observar espaço após o código
			cLoja	:= '01'
		ElseIf mv_par08 == '86' //****** CLIENTE ATHENA USA/Pat's Small ******************************************
			cCli  	:= '29195 ' 		//observar espaço após o código
			cLoja	:= '01'
		EndIf




		If mv_par08 <> '21' .and. mv_par08 <> '22'
			cCli2:=cCli
			cCli3:=cCli
			cLoja2:=cLoja
			cLoja3:=cLoja
		Endif

/* Sensus Tecnologia - Crele Cristina - Verificacao de cliente */
//If cMODEL = 'S' .and. cCLISC5 <> '' .and. alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli)+alltrim(cLoja)
/*
If cMODEL = 'S' .and. cCLISC5 <> '' .and.;
((mv_par08 <> '09A' .and. mv_par08 <> '09Z' .and. alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli)+alltrim(cLoja)) .or.;
(alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli)+alltrim(cLoja) .and. alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli2)+alltrim(cLoja2)))
msginfo ("O modelo de etiqueta "+mv_par08+" não confere com o pedido ("+cPEDSC2+") contido na OP ("+mv_par02+")"+CRLF+;
"Cliente "+cCLISC5+"-"+cLOJSC5+": "+cCliSA1,"Etiquetas","STOP")
return
EndIf
*/
		If cMODEL = 'S' .and. cCLISC5 <> '' .and.;
				alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli)+alltrim(cLoja) .and.;
				alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli2)+alltrim(cLoja2) .and.;
				alltrim(cCLISC5)+alltrim(cLOJSC5) <> alltrim(cCli2)+alltrim(cLoja2) .and.;
				msginfo ("O modelo de etiqueta "+mv_par08+" não confere com o pedido ("+cPEDSC2+") contido na OP ("+mv_par02+")"+CRLF+;
				"Cliente "+cCLISC5+"-"+cLOJSC5+": "+cCliSA1,"Etiquetas","STOP")
			return
		EndIf

/*If mv_par08 == '09A' .or. mv_par08 == '09Z'
	cCli  := cCLISC5
	cLoja := cLOJSC5
endif
*/
//**************************************************************************************
//******* VERIFICANDO SE EXISTE AMARRAÇÃO PARA PRODUTOS x CLIENTES *********************
		dbSelectArea("SA7")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01,.T.)
			cCODSA7:= SA7->A7_CODCLI
			cCODIGO:= SA7->A7_PRODUTO
			cValSA7:= AllTrim(SA7->A7_DESCCLI)
			If cValSA7 <> '' .and. mv_par08<>'41' .and. mv_par08<>'43' .and. mv_par08<>'44'
				cDesc1 := ALLTRIM(SUBSTR(SA7->A7_DESCCLI,01,050))+space(50-len(alltrim(SUBSTR(SA7->A7_DESCCLI,01,050))))+" "
				cDesc2 := ALLTRIM(SUBSTR(SA7->A7_DESCCLI,51,100))+space(50-len(alltrim(SUBSTR(SA7->A7_DESCCLI,51,100))))+" "
			EndIf
			If mv_par08 == '06' // AS ETIQUETAS DO CLIENTE OREGON TEM TAMANHO DIFERENCIADO DEVIDO AO LAYOUT INVERTIDO
				cDesc1 := ALLTRIM(SUBSTR(SA7->A7_DESCCLI,01,20))+space(27-len(alltrim(SUBSTR(SA7->A7_DESCCLI,01,20))))+" "
				cDesc2 := ALLTRIM(SUBSTR(SA7->A7_DESCCLI,20,54))+space(27-len(alltrim(SUBSTR(SA7->A7_DESCCLI,20,54))))+" "
				cRotary := ALLTRIM(SUBSTR(SA7->A7_ROTARY,01,15))+space(27-len(alltrim(SUBSTR(SA7->A7_ROTARY,01,15))))+" "
				cStens := ALLTRIM(SUBSTR(SA7->A7_STENS,01,15))+space(27-len(alltrim(SUBSTR(SA7->A7_STENS,01,15))))+" "
			EndIf
			If mv_par08 == '14' // AS ETIQUETAS DO CLIENTE CMP TEM TAMANHO DIFERENCIADO
				cDesc1 := ALLTRIM(SUBSTR(SA7->A7_DESCCLI,01,44))+space(44-len(alltrim(SUBSTR(SA7->A7_DESCCLI,01,44))))+" "
				cDesc2 := ALLTRIM(SUBSTR(SA7->A7_DESCCLI,45,88))+space(44-len(alltrim(SUBSTR(SA7->A7_DESCCLI,45,88))))+" "
			EndIf

			If (cCODSA7 <> '               ')
				If((mv_par08 <> '43' .or. (mv_par08 == '43' .and. mv_par09<>2 )).and.(mv_par08 <> '44' .or. (mv_par08 == '44' .and. mv_par09<>2 )))
					If cCODSA7 <> cCODIGO
						cCODIGO := cCODSA7
						CCODBAR := cCODIGO
					Else
						cCODIGO := cCODSB1
					endIf
				endIf
			ENDIF
		EndIf

//******************* MENSAGENS DE VALIDACAO DE QUANTIDADES ****************************
		If Empty(cQtdETQ) .or. alltrim(cQtdETQ) == ''
			cQtdETQ := 'VER'
		EndIf
		If Empty(cQEMB) .or. alltrim(cQEMB) == ''
			cQEMB := 9999
		EndIf
//**************************************************************************************


/*
If cQEMB == 0 //valida qtde zerada
If Empty(mv_par03) .or. mv_par03 == '0' //entra na validação qd ambos estão ZERO ou VAZIO
msgbox("A quantidade por embalagem deste produto está zerada."+CRLF+"Preencha o campo 'Quantidade Emb.' na tela para continuar a impressão")
return
Else //quando MV_PAR03 não está zerado ou vazio.
If !MsgBox("Verifique a qtde por embalagem do produto "+alltrim(cCODSB1)+CRLF+ "Cadastro: "+alltrim(Str(cQEMB))+" - Tela: "+alltrim(mv_par03)+CRLF+"Deseja utilizar a quantidade informada na tela ("+alltrim(mv_par03)+") ?","Etiquetas","YESNO")
return
Else // ESTÁ AQUI PRA TESTE, DEVE SER REMOVIDO POIS SE SIM O PROGRAMA UTILIZA O VALOR DA TELA MESMO
msgbox("SIM")
RETURN
EndIf
EndIf
ElseIf cQEMB > 0 //valida qtde maiores que zero
If mv_par03 == '0' .or. Empty(mv_par03) .or. mv_par03 == ''
msgbox("Cadastro OK e tela zero ou vazio - segue")
return
EndIf
If str(cQEMB) = mv_par03
msgbox("segue a vida, cadastro e tela corretos")
return
EndIf
If str(cQEMB) <> mv_par03
If !MsgBox("Verifique a qtde por embalagem do produto "+alltrim(cCODSB1)+CRLF+ "Cadastro: "+alltrim(Str(cQEMB))+" - Tela: "+alltrim(mv_par03)+CRLF+"Deseja utilizar a quantidade informada na tela ("+alltrim(mv_par03)+") ?","Etiquetas","YESNO")
msgbox("Corrija a quantidade na tela de impressão")
return
EndIf
EndIf
EndIf
*/

//*********** message box de teste
/*
MSGINFO("OP: "+mv_par02+" - Pedido: "+cPedSC2+" - PRODUTO (B1): ("+cCODSB1+") / Barras: "+ALLTRIM(CCODBAR)+" / OEM: "+ALLTRIM(CFABRIC)	+CRLF+;
"1- ("+ALLTRIM(CDESC1) +") 2- ("+ALLTRIM(CDESC2) +")" 					+CRLF+;
"3- ("+ALLTRIM(CDESC3) +") 4- ("+ALLTRIM(CDESC4)+" / "+cCLISC5+"-"+cLOJSC5+ " - "+cCliSA1,"ETIQUETAS")
// +cB2000+" - "+cCLISC5+"-"
//+	"B2000: "+cB2000+" -- Cliente "+cCLISC5+"-"cLOJSC5+ ": "+cCliSA1,"ETIQUETAS")
return

MsgINFO("OP: "+mv_par02+" - Pedido: "+cPedSC2+" - PRODUTO (B1): ("+cCODSB1		+CRLF+;
" / Barras: "+ALLTRIM(CCODBAR)+" / OEM: "+ALLTRIM(CFABRIC)				+CRLF+;
"1- ("+ALLTRIM(CDESC1) +") 2- ("+ALLTRIM(CDESC2) +")" 					+CRLF+;
"3- ("+ALLTRIM(CDESC3) +") 4- ("+ALLTRIM(CDESC4) +")" 					+CRLF+;
"(A7)-> ("+cCODIGO+") - ("+cCODSA7+")"									+CRLF+;
"Desc: "+cValSA7+"SB1: "+STR(ALLTRIM(CQEMB))+" TELA: "+ALLTRIM(MV_PAR03)+CRLF+;
"B2000: "+cB2000+" -- Cliente "+cCLISC5+"-"cLOJSC5+ ": "+cCliSA1,"Etiquetas")
return

*/


//******************************* FIM TESTE VALIDAÇÕES *********************************

		If mv_par08 < '80' .AND. mv_par08 <> '03' .and. mv_par08 <> '04' .and. mv_par08 <> '06' .and. mv_par08 <> '07'
			If !dbSeek(xFilial("SA7")+cCli+cLoja+mv_par01)
				MsgBox("PRODUTO ("+cCODSB1+") não cadastrado em PRODUTOxCLIENTE: "+ccli+"-"+cloja+".","Etiquetas","STOP")
				Return
			endif
		EndIf

//********************************** VALIDACOES ADICIONAIS *****************************
		If mv_par08 == '04' .and. mv_par06 == 2
			mv_par08 := '89'
		EndIf

		If mv_par08 == '09A' .or. mv_par08 == '09Z' //.or. mv_par08 == '20'
			cCODIGO := CCODBAR
		EndIf
//******************************* FIM VALIDACOES ADICIONAIS ****************************

//**************************************************************************************
//****** FIM DAS VARIÁVEIS **************************************************************************************************

//************************** CARGA DOS DRIVERS DE IMPRESSORAS **************************
		_cPorta := "LPT1:9600,n,8,1"
		If mv_par06 == 1
			MSCBPRINTER("ALLEGRO",_cPorta,Nil,) 			//Seta tipo de impressora
		EndIf
		If mv_par06 == 2
			MSCBPRINTER("Z105S-6",_cPorta,Nil,) 			//Seta tipo de impressora
		EndIf
		MSCBCHKSTATUS(.F.)
		MSCBLOADGRF(Lower(Alltrim("lgqdas.bmp")))
		MSCBLOADGRF(Lower(Alltrim("lgptsl.bmp")))
		MSCBBEGIN(mv_par05,4) 								//Inicio da Imagem da Etiqueta
//**************************************************************************************

//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//							       					INICIO DO PROGRAMA			  										   ÄÙ
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par06 == 2 //******************** IMPRESSORA ZEBRA ********************************************************************
			If  mv_par08 == '09Z' //.or. mv_par08 == '94' .or. mv_par08 = '95' .or. mv_par08 = '98' .or. mv_par08 == '89'
				//****************************************** INICIO ATHENA/CENTAURO *****************************************************
				If mv_par07 == 1 //************* ETIQUETAS ROTAÇÃO NORMAL ***********************************************************
					MSCBSAY(02,03,cDesc1,"N","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,07,cDesc2,"N","C","001,001") 										//Imprime descricao
					MSCBSAY(02,06,cDesc4,"N","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,15,cDesc4,"N","C","001,001") 										//Imprime descricao
					MSCBSAY(02,09,AllTrim(cCODIGO),"N","V","001,002") 								//Imprime codigo produto
					IF MV_PAR09=1
						MSCBSAYBAR(29,21,AllTrim(CCODBAR),"N","C",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Else
						MSCBSAYBAR(29,21,AllTrim(CCODBAR),"N","E",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Endif
					MSCBSAY(02,22,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"N","B","001,002") 	//Imprime Texto
					MSCBSAY(02,25,cLoc,"N","B","001,002") 											//Imprime Ordem de Produção
					MSCBSAY(02,28,"OP: "+mv_par02,"N","B","001,002") 								//Imprime Ordem de Produção
					MSCBSAY(02,31,"Fab: "+DTOC(dDataBase),"N","B","001,002")				   		//Imprime Texto  //Luciana
					MSCBSAY(02,34,"Made in " + cMadein,"N","B","001,002")				   		//Imprime Texto  //Luciana
				Else //************************* ETIQUETAS ROTACIONADAS *************************************************************
					MSCBSAY(02,29,cDesc1,"I","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,36,cDesc2,"I","C","001,001") 										//Imprime descricao
					MSCBSAY(02,26,cDesc4,"I","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,34,cDesc4,"I","C","001,001") 										//Imprime descricao
					IF MV_PAR09==1
						MSCBSAYBAR(29,04,AllTrim(CCODBAR),"I","C",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Else
						MSCBSAYBAR(29,04,AllTrim(CCODBAR),"I","E",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Endif
					MSCBSAY(02,17,AllTrim(cCODIGO),"I","V","001,002") 								//Imprime codigo produto
					MSCBSAY(02,13,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"I","B","001,002") 	//Imprime Texto
					MSCBSAY(02,10,cLoc,"I","B","001,002") 								   	   		//Imprime Localização Física
					MSCBSAY(02,07,"OP: "+mv_par02,"I","B","001,002") 								//Imprime Texto
					MSCBSAY(02,04,"Fab: "+DTOC(dDataBase),"I","B","001,002")				   		//Imprime Texto //luciana
					MSCBSAY(02,01,"Made in " + cMadein,"I","B","001,002")				   		//Imprime Texto //luciana
				EndIf
		         /* Sensus Tecnologia - Crele Cristina - Novo codigo Athena */
			elseIf mv_par08 == '20'
				//****************************************** INICIO ATHENA/CENTAURO *****************************************************
				If mv_par07 == 1 //************* ETIQUETAS ROTAÇÃO NORMAL ***********************************************************
					MSCBSAY(02,03,cDesc1,"N","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,07,cDesc2,"N","C","001,001") 										//Imprime descricao
					MSCBSAY(02,06,cDesc4,"N","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,15,cDesc4,"N","C","001,001") 										//Imprime descricao
					MSCBSAY(02,09,AllTrim(cCODIGO),"N","V","001,002") 								//Imprime codigo produto
					IF MV_PAR09=1
						MSCBSAYBAR(29,21,AllTrim(CCODBAR),"N","C",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Else
						MSCBSAYBAR(29,21,AllTrim(CCODBAR),"N","E",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Endif
					MSCBSAY(02,22,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"N","B","001,002") 	//Imprime Texto
					MSCBSAY(02,25,cLoc,"N","B","001,002") 											//Imprime Ordem de Produção
					MSCBSAY(02,28,"OP: "+mv_par02,"N","B","001,002") 								//Imprime Ordem de Produção
					MSCBSAY(02,31,"Fab: "+DTOC(dDataBase),"N","B","001,002")				   		//Imprime Texto  //Luciana
					MSCBSAY(02,34,"Made in " + cMadein,"N","B","001,002")				   		//Imprime Texto  //Luciana
				Else //************************* ETIQUETAS ROTACIONADAS *************************************************************
					MSCBSAY(02,29,cDesc1,"I","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,36,cDesc2,"I","C","001,001") 										//Imprime descricao
					MSCBSAY(02,26,cDesc4,"I","C","001,001") 										//Imprime descricao
					//MSCBSAY(02,34,cDesc4,"I","C","001,001") 										//Imprime descricao
					IF MV_PAR09==1
						MSCBSAYBAR(29,04,AllTrim(CCODBAR),"I","C",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Else
						MSCBSAYBAR(29,04,AllTrim(CCODBAR),"I","E",12,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
					Endif
					MSCBSAY(02,17,AllTrim(cCODIGO),"I","V","001,002") 								//Imprime codigo produto
					MSCBSAY(02,13,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"I","B","001,002") 	//Imprime Texto
					MSCBSAY(02,10,cLoc,"I","B","001,002") 								   	   		//Imprime Localização Física
					MSCBSAY(02,07,"OP: "+mv_par02,"I","B","001,002") 								//Imprime Texto
					MSCBSAY(02,04,"Fab: "+DTOC(dDataBase),"I","B","001,002")				   		//Imprime Texto //luciana
					MSCBSAY(02,01,"Made in " + cMadein,"I","B","001,002")				   	        //Imprime Texto //luciana
				EndIf
			EndIf
		EndIf
//****************************************** FIM ETIQUETAS ZEBRA ************************************************************

		If mv_par08 == '01' //****** CLIENTE CYCLE **********************************************************************************
			If mv_par06 == 2 //****** IMPRESSORA ZEBRA ******************************************************************************
				If mv_par07 == 1 //****** Etiqueta PADRAO NORMAL ********************************************************************
					MSCBSAY(05,02,"DESCRIPCION","N","B","001,002")									//Imprime Texto
					MSCBSAY(28,02,"LOC.","N","B","001,002")											//Imprime localização
					MSCBSAY(63,02,"O.F. NUMBER","N","B","001,002")									//Imprime Texto
					MSCBSAY(35,02,cLoc,"N","C","001,001")											//Imprime Localização
					MSCBSAY(82,02,mv_par02,"N","C","001,001")										//Imprime Ordem de Produção
					MSCBSAY(05,06,cDesc2,"N","C","001,001")											//Imprime descricao PT
					MSCBSAY(05,10,cDesc1,"N","C","001,001")											//Imprime descricao ESP
					MSCBSAY(05,14,cDesc3,"N","C","001,001")											//Imprime descricao ING
					MSCBSAY(05,18,cDesc4,"N","C","001,001")											//Imprime APLICAÇÃO
					MSCBSAY(05,20,cCODIGO,"N","V","001,001") 	 				  					//Imprime codigo produto
					MSCBSAY(05,33,"QTD: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"N","D","001,002")		//Imprime QTDE
					MSCBSAY(05,37,"DT PROD","N","B","001,002")										//Imprime Texto
					MSCBSAY(05,40,DTOC(dDataBase),"N","C","001,001")								//Imprime data producao
					IF MV_PAR09==1
						MSCBSAYBAR(40,32,AllTrim(CCODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.)	   			//monta codigo de barras caixa
					Else
						MSCBSAYBAR(40,32,AllTrim(CCODBAR),"N","E",15,.F.,.T.,,,2,1.5,.F.)	   			//monta codigo de barras caixa
					Endif
					MSCBSAY(05,45,"IMPORTADO POR","N","B","001,001")								//Imprime Texto
					MSCBSAY(05,49,"CYCLE DE VENEZUELA C.A.","N","B","001,001")						//Imprime Texto
					MSCBSAY(05,53,"RIF J-30576101-9","N","B","001,001")								//Imprime Texto
					MSCBSAY(60,53,"www.cycle.com.ve","N","B","001,001")								//Imprime Texto
				ElseIf  mv_par07 == 2 //****** ETIQUETA ROTACIONADA *****************************************************************
					MSCBSAY(87,53,"DESCRIPCION","I","B","001,002")									//Imprime Texto
					MSCBSAY(76,53,"LOC.","I","B","001,002")											//Imprime localização
					MSCBSAY(30,53,"O.F. NUMBER","I","B","001,002")									//Imprime Texto
					MSCBSAY(64,52,cLoc,"I","C","001,001")											//Imprime LOCALIZAÇÃO
					MSCBSAY(6,52,mv_par02,"I","C","001,001")										//Imprime Ordem de Produção
					MSCBSAY(2,48,cDesc2,"I","C","001,001")											//Imprime descricao PT
					MSCBSAY(2,44,cDesc1,"I","C","001,001")											//Imprime descricao ESP
					MSCBSAY(2,40,cDesc3,"I","C","001,001")											//Imprime descricao ING
					MSCBSAY(2,36,cDesc4,"I","C","001,001")											//Imprime APLICAÇÃO
					MSCBSAY(33,24,cCODIGO,"I","V","001,001")							 			//Imprime codigo produto
					MSCBSAY(78,21,"QTD: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"I","D","001,002")		//Imprime QTDE
					MSCBSAY(93,18,"DT PROD","I","B","001,002")										//Imprime Texto
					MSCBSAY(88,14,DTOC(dDataBase),"I","C","001,001")								//Imprime data producao
					IF MV_PAR09==1
						MSCBSAYBAR(10,9,AllTrim(CCODBAR),"I","C",15,.F.,.T.,,,2,1.5,.F.)				//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(10,9,AllTrim(CCODBAR),"I","E",15,.F.,.T.,,,2,1.5,.F.)				//monta codigo de barras caixa
					Endif
					MSCBSAY(85,10,"IMPORTADO POR","I","B","001,001")								//Imprime Texto
					MSCBSAY(70,6,"CYCLE DE VENEZUELA C.A.","I","B","001,001")						//Imprime Texto
					MSCBSAY(80,2,"RIF J-30576101-9","I","B","001,001")								//Imprime Texto
					MSCBSAY(26,2,"www.cycle.com.ve","I","B","001,001")								//Imprime Texto
				endif
			ElseIf mv_par06 == 1 //******* IMPRESSORA ARGOX - ETIQUETA UM ***********************************************************
				MSCBSAY(99,76,"DESCRIPCION","R","2","001,001")										//Imprime Texto
				MSCBSAY(99,56,"LOC.","R","2","001,001")												//Imprime Localização Física
				MSCBSAY(99,39,"O.F. NUMBER","R","2","001,001")										//Imprime Texto
				MSCBSAY(99,50,cLoc,"R","2","001,001")												//Imprime Ordem Localização
				MSCBSAY(99,21,mv_par02,"R","2","001,001")											//Imprime Ordem de Produção
				MSCBSAY(95,76,cDesc2,"R","2","001,001")												//Imprime Descrição PT
				MSCBSAY(92,76,cDesc1,"R","2","001,001")												//Imprime Descrição ESP
				MSCBSAY(89,76,cDesc3,"R","2","001,001")												//Imprime Descrição ING
				MSCBSAY(86,76,cDesc4,"R","2","001,001")												//Imprime APLICAÇÃO
				MSCBSAY(80,76,cCODIGO,"R","2","003,002")											//Imprime Código
				MSCBSAY(76,76,"QTD: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto + Qtde
				MSCBSAY(73,76,"DT PROD","R","2","001,001")											//Imprime Texto
				MSCBSAY(70,76,DTOC(dDataBase),"R","1","001,002")									//Imprime Texto
				IF MV_PAR09==1
					MSCBSAYBAR(65,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
				Else
					MSCBSAYBAR(65,52,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
				Endif
				MSCBSAY(66,76,"IMPORTADO POR","R","2","001,001")									//Imprime Texto
				MSCBSAY(63,76,"CYCLE DE VENEZUELA C.A.","R","2","001,001")							//Imprime Texto
				MSCBSAY(60,76,"RIF J-30576101-9","R","2","001,001")			   						//Imprime Texto
				MSCBSAY(60,32,"www.cycle.com.ve","R","2","001,001")			   						//Imprime Texto
				//************************************ ETIQUETA DOIS - CLIENTE CYCLE ************************************************
				MSCBSAY(45,76,"DESCRIPCION","R","2","001,001")										//Imprime Texto
				MSCBSAY(45,56,"LOC.","R","2","001,001")					   							//Imprime Localização Física
				MSCBSAY(45,39,"O.F. NUMBER","R","2","001,001")				   						//Imprime Texto
				MSCBSAY(45,50,cLoc,"R","2","001,001")												//Imprime Localização
				MSCBSAY(45,21,mv_par02,"R","2","001,001")											//Imprime Ordem de Produção
				MSCBSAY(41,76,cDesc2,"R","2","001,001")												//Imprime Descrição PT
				MSCBSAY(38,76,cDesc1,"R","2","001,001")												//Imprime Descrição ESP
				MSCBSAY(35,76,cDesc3,"R","2","001,001")												//Imprime Descrição ING
				MSCBSAY(32,76,cDesc4,"R","2","001,001")					   							//Imprime APLICAÇÃO
				MSCBSAY(26,76,cCODIGO,"R","2","003,002")	  			   							//Imprime Código
				MSCBSAY(22,76,"QTD: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002")  			//Imprime Texto + Qtde
				MSCBSAY(19,76,"DT PROD","R","2","001,001")											//Imprime Texto
				MSCBSAY(16,76,DTOC(dDataBase),"R","1","001,002")									//Imprime Texto
				IF MV_PAR09==1
					MSCBSAYBAR(11,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
				ELSE
					MSCBSAYBAR(11,52,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
				Endif
				MSCBSAY(12,76,"IMPORTADO POR","R","2","001,001")									//Imprime Texto
				MSCBSAY(09,76,"CYCLE DE VENEZUELA C.A.","R","2","001,001")							//Imprime Texto
				MSCBSAY(06,76,"RIF J-30576101-9","R","2","001,001")									//Imprime Texto
				MSCBSAY(06,32,"www.cycle.com.ve","R","2","001,001")									//Imprime Texto
			EndIf
			//****************************************** FIM CLIENTE CYCLE **************************************************************

		ElseIf mv_par08 == '02'
			//****** CLIENTE MYESA **************************************************************************************************
			MSCBSAY(99,76,cDesc1,"R","2","001,001") 											//Imprime Descrição CLIENTE
			MSCBSAY(95,76,cDesc2,"R","2","001,001") 											//Imprime Descrição CLIENTE
			IF MV_PAR09==1
				MSCBSAYBAR(86,58,AllTrim(cCODIGO),"R","E",08,.F.,.F.,,,3,2,.F.) 					//Imprime codigo de barras
			ELSE
				MSCBSAYBAR(86,58,AllTrim(cCODIGO),"R","F",08,.F.,.F.,,,3,2,.F.) 					//Imprime codigo de barras
			Endif
			MSCBSAY(80,47,cCODIGO,"R","2","001,002")								   			//Imprime Código PRODUTO
			MSCBSAY(75,58,"Contenido Neto: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002")//Imprime Conteudo - Qtde
			MSCBSAY(72,48,"HECHO EN BRAZIL","R","1","001,002")									//Imprime Texto
			MSCBSAY(68,68,"Importado por: Motocicletas y Equipos S.A. de CV","R","1","001,002")	//Imprime Texto
			MSCBSAY(65,51,"PINO SUAREZ NTE. 700","R","1","001,002") 							//Imprime Texto
			MSCBSAY(62,56,"64000 MONTERREY NL, MEXICO","R","1","001,002") 						//Imprime Texto
			MSCBSAY(59,52,"RFC. MEQ-610301-8V1","R","1","001,002")								//Imprime Texto
			MSCBSAY(56,53,"www.motoyequipos.com","R","1","001,002") 							//Imprime Texto
			//************************************* MYESA - ETIQUETA DOIS PADRÃO GRANDE *********************************************
			MSCBSAY(46,76,cDesc1,"R","2","001,001") 											//Imprime Descrição CLIENTE
			MSCBSAY(42,76,cDesc2,"R","2","001,001") 											//Imprime Descrição CLIENTE
			IF MV_PAR09==1
				MSCBSAYBAR(33,58,AllTrim(cCODIGO),"R","E",08,.F.,.F.,,,3,2,.F.) 					//Imprime codigo de barras
			ELSE
				MSCBSAYBAR(33,58,AllTrim(cCODIGO),"R","F",08,.F.,.F.,,,3,2,.F.) 					//Imprime codigo de barras
			Endif
			MSCBSAY(27,47,cCODIGO,"R","2","001,002")								   			//Imprime Código PRODUTO
			MSCBSAY(22,58,"Contenido Neto: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002")//Imprime Conteudo - Qtde
			MSCBSAY(19,48,"HECHO EN BRAZIL","R","1","001,002")									//Imprime Texto
			MSCBSAY(15,68,"Importado por: Motocicletas y Equipos S.A. de CV","R","1","001,002")	//Imprime Texto
			MSCBSAY(12,51,"PINO SUAREZ NTE. 700","R","1","001,002") 							//Imprime Texto
			MSCBSAY(09,56,"64000 MONTERREY NL, MEXICO","R","1","001,002") 						//Imprime Texto
			MSCBSAY(06,52,"RFC. MEQ-610301-8V1","R","1","001,002")								//Imprime Texto
			MSCBSAY(03,53,"www.motoyequipos.com","R","1","001,002") 							//Imprime Texto
			//**************************************************** Fim da impressão etiqueta MYESA **************************************

		ElseIf mv_par08 == '03' .or. mv_par08 == '04'  .or. mv_par08 == '15' .or. mv_par08 == '09A' .or. mv_par08 == '94' .or. mv_par08 = '95' .or. mv_par08 = '98' .or. mv_par08 = '21' .or. mv_par08 = '42' .or.  mv_par08 = '89'
			//****************************************** INICIO ATHENA/VED-AFTER ********************************************************
			//If mv_par04 == 5 //************** ETIQUETA UM - GRANDE (NORMAL) *********************************************************

			nHC := 78
			If mv_par08 == '03'
				MSCBSAY(81,40,"Vedamotors","R","2","001,002")	    								//Imprime Texto
				MSCBSAY(78,40,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
			ElseIf mv_par08 == '94' .or. mv_par08 == '95'
			ElseIf mv_par08 == '04'
				MSCBSAY(78,40,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
			ElseIf mv_par08 == '94' .or. mv_par08 == '95'
				MSCBSAY(78,40,"Vedamotors","R","2","001,002") 									//Imprime Texto
			ElseIf mv_par08 == '21'
				MSCBSAY(78,40,"Husqvarna","R","2","001,002") 									//Imprime Texto Husqvarna
			ElseIf mv_par08 == '89'
				MSCBSAY(77,37,"Athena","R","2","001,002") 						    			//Imprime Texto
				MSCBSAY(73,37,"Made in " + cMadein,"R","1","001,002") 							//Imprime Texto

			ElseIf mv_par08 == '98'.or. mv_par08 == '15' .or. mv_par08 == '42' .or. mv_par08 == '89'
				if(mv_par08 == '42')
					MSCBGRAFIC(25,01,'lgqdas')
				EndIf

				if alltrim(upper(cMadein)) == 'CHINA'  .or. alltrim(upper(cMadein)) == 'INDIA'
					MSCBSAY(78,37,"Made in " + cMadein,"R","1","001,002") 							//Imprime Texto
					MSCBSAY(74,37,"By Athena","R","1","001,002") 									//Imprime Texto
				else
					if mv_par08 <> '89'
						MSCBSAY(77,37,"Vedamotors","R","2","001,002") 									//Imprime Texto
						MSCBSAY(73,37,"Made in " + cMadein,"R","1","001,002") 							//Imprime Texto
					else
						MSCBSAY(77,37,"Athena","R","2","001,002") 						    			//Imprime Texto
						MSCBSAY(73,37,"Made in " + cMadein,"R","1","001,002") 							//Imprime Texto
					endif
				endif

			EndIf

			If mv_par08 == '04'
				MSCBSAY(97,nHC,cDesc5,"R","1","001,002") 										//Imprime Descrição ITALIANO
				MSCBSAY(94,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Espanhol
				MSCBSAY(91,nHC,cDesc3,"R","1","001,002") 										//Imprime Descrição Inglês
				MSCBSAY(88,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
			ElseIf mv_par08 == '09A'
				MSCBSAY(97,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Italiano 01
				MSCBSAY(93,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Italiano 02
				MSCBSAY(89,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
				MSCBSAY(78,40,"Made in BRAZIL ","R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
			ElseIf mv_par08 == '95'
				MSCBSAY(97,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Português 01
				MSCBSAY(93,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Português 02
				MSCBSAY(89,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
			Else
				DO CASE
				CASE mv_par04 == 1
					MSCBSAY(99,nHC,cDesc3,"R","2","001,002") 									//Imprime Descrição Inglês
				CASE mv_par04 == 2
					MSCBSAY(99,nHC,cDesc2,"R","2","001,002") 									//Imprime Descrição Espanhol
				CASE mv_par04 == 3
					MSCBSAY(99,nHC,cDesc5,"R","2","001,002") 									//Imprime Descrição Italiano
				CASE mv_par04 == 4
					MSCBSAY(99,nHC,cDesc1,"R","2","001,002") 									//Imprime Descrição Português
				CASE mv_par04 == 5
					MSCBSAY(100,nHC,cDesc1,"R","1","001,002") 									//Imprime Descrição Português
					MSCBSAY(97,nHC,cDesc2,"R","1","001,002") 									//Imprime Descrição Espanhol
					MSCBSAY(94,nHC,cDesc3,"R","1","001,002") 									//Imprime Descrição Inglês
				CASE mv_par04 == 6
					MSCBSAY(99,nHC,cDesc1,"R","1","001,002") 									//Imprime Descrição Português
					MSCBSAY(96,nHC,cDesc2,"R","1","001,002") 									//Imprime Descrição Espanhol
				ENDCASE
				If (mv_par04 == 5 .OR. mv_par04 == 6)
					MSCBSAY(89,nHC,cDesc4,"R","2","001,002") 										//Imprime Aplicação
					MSCBSAY(83,nHC,cDescX,"R","2","001,002") 										//Imprime Aplicação 02
				Else
					MSCBSAY(93,nHC,cDesc4,"R","2","001,002") 										//Imprime Aplicação
					MSCBSAY(87,nHC,cDescX,"R","2","001,002") 										//Imprime Aplicação 02
				EndIf
			EndIf
			If mv_par08 == '15'
				MSCBSAY(100,nHC,"OEM: "+cFabric,"R","1","001,002")								//Imprime codigo Vedamotors etiqueta 15
			EndIf
			If mv_par08 == '98' .or. mv_par08 == '42' .or. mv_par08 == '89'
				MSCBSAY(71,nHC,AllTrim(cCODIGO),"R","4","001,002") 									//Imprime Código
				MSCBSAY(65,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","2","001,002") 			//Imprime Quantidade
				MSCBSAY(62,nHC,"Loc:"+cLoc,"R","1","001,002") 												//Imprime Texto
				//	MSCBSAY(59,nHC,'Para a montagem consultar as orientacoes tecnicas no manual',"R","1","001,002") 					//Imprime Texto  MONTAGEM 1
				//	MSCBSAY(57,nHC,'do fabricante do veiculo/equipamento.',"R","1","001,002") 					//Imprime Texto  MONTAGEM 2
				if !Empty(mv_par02)
					MSCBSAY(59,nHC,"OP: "+mv_par02,"R","1","001,002") 						   			//Imprime OP
				EndIf
				MSCBSAY(73,19,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
				MSCBSAY(70,19,"Hora: "+substr(time(),1,5),"R","1","001,002") 				   	   		//Imprime Data
				IF MV_PAR09==1
					MSCBSAYBAR(57,55,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,"B",3,2,.F.) 			   	//monta codigo de barras caixa

				ELSEIF MV_PAR09 == 2
					MSCBSAYBAR(57,44,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,1,3,.F.) 			   		//monta codigo de barras caixa EA13
				ELSEIF MV_PAR09 == 3
					MSCBSAYBAR(57,55,AllTrim(CCODBAR),"R","E",10,.F.,.T.,,,,,.F.) 			   		//monta codigo de barras caixa EAN14
				ENDIF

			else
				MSCBSAY(71,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
				MSCBSAY(65,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Quantidade
				MSCBSAY(62,nHC,"Loc:"+cLoc,"R","1","001,002") 												//Imprime Texto
				MSCBSAY(67,nHC,"OP: "+mv_par02,"R","1","001,002") 						   			//Imprime OP
				MSCBSAY(73,020,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
				MSCBSAY(70,19,"Hora: "+substr(time(),1,5),"R","1","001,002") 				   	   		//Imprime Data
				//	    MSCBSAY(56,nHC,"Para a aplicação consultar as orientações técnicas no manual do proprietário,"R","1","001,001")
				IF MV_PAR09==1
					MSCBSAYBAR(57,55,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
				ELSE
					MSCBSAYBAR(57,55,AllTrim(CCODBAR),"R","F",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
				Endif

			endif
			//*********************************************** ETIQUETA DOIS *****************************************************
			If mv_par08 == '03'
				MSCBSAY(28,40,"Vedamotors","R","2","001,002")									//Imprime Texto
				MSCBSAY(25,40,"Made in " + cMadein,"R","1","001,002") 							//Imprime Texto
			ElseIf mv_par08 == '04'
				MSCBSAY(25,40,"Made in  Brazil","R","1","001,002") 								//Imprime Texto
			ElseIf mv_par08 == '94' .or. mv_par08 == '95'
				MSCBSAY(25,40,"Vedamotors","R","2","001,002") 									//Imprime Texto
			ElseIf mv_par08 == '21'
				MSCBSAY(25,40,"Husqvarna","R","2","001,002")
			Elseif  mv_par08 == '89'
				MSCBSAY(26,37,"Athena","R","2","001,002") 								    //Imprime Texto
				MSCBSAY(22,37,"Made in " + cMadein,"R","1","001,002") 						//Imprime Texto 									//Husqvarna Origem
			ElseIf mv_par08 == '98'.or. mv_par08 == '15' .or. mv_par08 == '42' .or. mv_par08 == '89'

				if(mv_par08 == '42')

					MSCBGRAFIC(78,01,'lgqdas')

				EndIf

				if alltrim(upper(cMadein)) == 'CHINA' .or. alltrim(upper(cMadein)) == 'INDIA'
					MSCBSAY(26,37,"Made in " + cMadein,"R","1","001,002") 						//Imprime Texto
					MSCBSAY(22,37,"By Athena","R","1","001,002") 								//Imprime Texto
				else
					if mv_par08 <> '89'
						MSCBSAY(26,37,"Vedamotors","R","2","001,002") 								//Imprime Texto
						MSCBSAY(22,37,"Made in " + cMadein,"R","1","001,002") 						//Imprime Texto
					else
						MSCBSAY(26,37,"Athena","R","2","001,002") 								    //Imprime Texto
						MSCBSAY(22,37,"Made in " + cMadein,"R","1","001,002") 						//Imprime Texto
					endif
				endif

			EndIf
			If mv_par08 == '04'
				MSCBSAY(44,nHC,cDesc5,"R","1","001,002") 										//Imprime Descrição ITALIANO
				MSCBSAY(41,nHC,cDesc2,"R","1","001,002")										//Imprime Descrição Espanhol
				MSCBSAY(38,nHC,cDesc3,"R","1","001,002") 										//Imprime Descrição Inglês
				MSCBSAY(35,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(32,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
			ElseIf mv_par08 == '09A'
				MSCBSAY(44,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Italiano 01
				MSCBSAY(40,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Italiano 02
				MSCBSAY(36,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(32,nHC,cDescX,"R","1","001,002")										//Imprime Aplicação 02
				MSCBSAY(27,40,"Made in BRAZIL","R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
			ElseIf mv_par08 == '95'
				MSCBSAY(44,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Português 01
				MSCBSAY(40,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Português 02
				MSCBSAY(36,nHC,cDesc4,"R","1","001,002")										//Imprime Aplicação
				MSCBSAY(32,nHC,cDescX,"R","1","001,002")										//Imprime Aplicação 02
			Else
				DO CASE
				CASE mv_par04 == 1
					MSCBSAY(46,nHC,cDesc3,"R","2","001,002") 									//Imprime Descrição Inglês
				CASE mv_par04 == 2
					MSCBSAY(46,nHC,cDesc2,"R","2","001,002") 									//Imprime Descrição Espanhol
				CASE mv_par04 == 3
					MSCBSAY(46,nHC,cDesc5,"R","2","001,002") 									//Imprime Descrição Italiano
				CASE mv_par04 == 4
					MSCBSAY(46,nHC,cDesc1,"R","2","001,002") 									//Imprime Descrição Português
				CASE mv_par04 == 5
					MSCBSAY(47,nHC,cDesc1,"R","1","001,002") 									//Imprime Descrição Português
					MSCBSAY(44,nHC,cDesc2,"R","1","001,002") 									//Imprime Descrição Espanhol
					MSCBSAY(41,nHC,cDesc3,"R","1","001,002") 									//Imprime Descrição Inglês
				CASE mv_par04 == 6
					MSCBSAY(47,nHC,cDesc1,"R","1","001,002") 									//Imprime Descrição Português
					MSCBSAY(44,nHC,cDesc2,"R","1","001,002") 									//Imprime Descrição Espanhol
				ENDCASE
				If (mv_par04 == 5 .OR. mv_par04 == 6)
					MSCBSAY(36,nHC,cDesc4,"R","2","001,002") 									//Imprime Aplicação
					MSCBSAY(31,nHC,cDescX,"R","2","001,002") 									//Imprime Aplicação 02
				Else
					MSCBSAY(40,nHC,cDesc4,"R","2","001,002") 									//Imprime Aplicação
					MSCBSAY(35,nHC,cDescX,"R","2","001,002") 									//Imprime Aplicação 02
				EndIf
			EndIf
			If mv_par08 == '15'
				MSCBSAY(47,nHC,"OEM: "+cFabric,"R","1","001,002")								//Imprime codigo Vedamotors etiqueta 15
			EndIf
			If mv_par08 == '98' .or. mv_par08 == '42' .or. mv_par08 == '89'
				MSCBSAY(20,nHC,AllTrim(cCODIGO),"R","4","001,002") 									//Imprime Código
				MSCBSAY(15,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","2","001,002") 			//Imprime Quantidade
				MSCBSAY(12,nHC,"Loc:"+cLoc,"R","1","001,002") 											//Imprime Texto
//		    MSCBSAY(06,nHC,'Para a montagem consultar as orientacoes tecnicas no manual',"R","1","001,002") 					//Imprime Texto  MONTAGEM 1
//			MSCBSAY(04,nHC,'do fabricante do veiculo/equipamento.',"R","1","001,002") 					//Imprime Texto  MONTAGEM 2
				IF !Empty(mv_par02)
					MSCBSAY(09,nHC,"OP: "+mv_par02,"R","1","001,002") 								//Imprime OP
				ENDIF
				MSCBSAY(22,19,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime Data
				MSCBSAY(19,19,"Hora: "+substr(time(),1,5),"R","1","001,002") 				   	   		//Imprime Data
				IF MV_PAR09==1
					MSCBSAYBAR(04,55,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,"B",3,2,.F.) 					//monta codigo de barras caixa
				ELSEIF MV_PAR09 == 2
					MSCBSAYBAR(04,44,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,1,3,.F.) 					//monta codigo de barras caixa
				ELSEIF MV_PAR09 == 3
					MSCBSAYBAR(04,55,AllTrim(CCODBAR),"R","E",9,.F.,.T.,,,,,.F.) 					//monta codigo de barras caixa   EAN14
				ENDIF
			else
				MSCBSAY(20,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
				MSCBSAY(15,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Quantidade
				MSCBSAY(12,nHC,"Loc:"+cLoc,"R","1","001,002")  										//Imprime Texto
				MSCBSAY(09,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime OP
				MSCBSAY(22,020,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime Data
				MSCBSAY(19,19,"Hora: "+substr(time(),1,5),"R","1","001,002") 				   	   		//Imprime Data
				IF MV_PAR09==1
					MSCBSAYBAR(04,55,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
				ELSE
					MSCBSAYBAR(04,55,AllTrim(CCODBAR),"R","F",07,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
				ENDIF
			endif
			//****************************************** FIM ATHENA/VED-AFTER ***********************************************************

		ElseIf mv_par08 == '03' .or. mv_par08 == '04'  .or. mv_par08 == '15' .or. mv_par08 == '09A' .or. mv_par08 == '94' .or. mv_par08 = '88'
			//****************************************** INICIO ATHENA/VED-AFTER CHINA ********************************************************
			If mv_par04 == 5 //************** ETIQUETA UM - GRANDE (NORMAL) *********************************************************
				nHC := 78
				If mv_par08 == '03'
					MSCBSAY(81,50,"Vedamotors","R","2","001,002")									//Imprime Texto
					//"Made in Athena China"
					MSCBSAY(78,50,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				ElseIf mv_par08 == '04'
					MSCBSAY(78,50,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				ElseIf mv_par08 == '94' .or. mv_par08 == '95'
					MSCBSAY(78,50,"Vedamotors","R","2","001,002") 									//Imprime Texto
				ElseIf mv_par08 == '88'.or. mv_par08 == '15'
					MSCBSAY(84,50,"Vedamotors","R","2","001,002") 									//Imprime Texto
					MSCBSAY(80,50,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				EndIf
				If mv_par08 == '04'
					MSCBSAY(97,nHC,cDesc5,"R","1","001,002") 										//Imprime Descrição ITALIANO
					MSCBSAY(94,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Espanhol
					MSCBSAY(91,nHC,cDesc3,"R","1","001,002") 										//Imprime Descrição Inglês
					MSCBSAY(88,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
				ElseIf mv_par08 == '09A'
					MSCBSAY(97,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Italiano 01
					MSCBSAY(93,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Italiano 02
					MSCBSAY(89,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
					MSCBSAY(78,40,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
				ElseIf mv_par08 == '95'
					MSCBSAY(97,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Português 01
					MSCBSAY(93,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Português 02
					MSCBSAY(89,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
				Else
					MSCBSAY(97,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Português
					MSCBSAY(94,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Espanhol
					MSCBSAY(91,nHC,cDesc3,"R","1","001,002") 										//Imprime Descrição Inglês
					MSCBSAY(88,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
				EndIf
				If mv_par08 == '15'
					MSCBSAY(100,nHC,"OEM: "+cFabric,"R","1","001,002")								//Imprime codigo Vedamotors etiqueta 15
				EndIf
				If mv_par08 == '88'
					MSCBSAY(80,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
					MSCBSAY(75,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","2","001,002") 			//Imprime Quantidade
					MSCBSAY(72,nHC,cLoc,"R","1","001,002") 												//Imprime Texto
					MSCBSAY(69,nHC,"OP: "+mv_par02,"R","1","001,002") 						   			//Imprime OP
					MSCBSAY(80,20,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
					IF MV_PAR09==1  //ALTERADO POR LUCIANA EM 11/10/12
						MSCBSAYBAR(68,56,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(68,56,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,1,3,.F.) 			   		//monta codigo de barras caixa
					ENDIF

				else
					MSCBSAY(78,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
					MSCBSAY(75,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Quantidade
					MSCBSAY(72,nHC,cLoc,"R","1","001,002") 												//Imprime Texto
					MSCBSAY(69,nHC,"OP: "+mv_par02,"R","1","001,002") 						   			//Imprime OP
					MSCBSAY(78,020,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
					IF MV_PAR09==1
						MSCBSAYBAR(68,59,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(68,59,AllTrim(CCODBAR),"R","F",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
					Endif

				endif

				//*********************************************** ETIQUETA DOIS *****************************************************
				If mv_par08 == '03'
					MSCBSAY(28,50,"Vedamotors","R","2","001,002")									//Imprime Texto
					MSCBSAY(25,50,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				ElseIf mv_par08 == '04'
					MSCBSAY(25,50,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				ElseIf mv_par08 == '94' .or. mv_par08 == '95'
					MSCBSAY(25,50,"Vedamotors","R","2","001,002") 									//Imprime Texto
				ElseIf mv_par08 == '88'.or. mv_par08 == '15'
					MSCBSAY(30,50,"Vedamotors","R","2","001,002") 									//Imprime Texto
					MSCBSAY(27,50,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				EndIf
				If mv_par08 == '04'
					MSCBSAY(44,nHC,cDesc5,"R","1","001,002") 										//Imprime Descrição ITALIANO
					MSCBSAY(41,nHC,cDesc2,"R","1","001,002")										//Imprime Descrição Espanhol
					MSCBSAY(38,nHC,cDesc3,"R","1","001,002") 										//Imprime Descrição Inglês
					MSCBSAY(35,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(32,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
				ElseIf mv_par08 == '09A'
					MSCBSAY(44,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Italiano 01
					MSCBSAY(40,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Italiano 02
					MSCBSAY(36,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(32,nHC,cDescX,"R","1","001,002")										//Imprime Aplicação 02
					MSCBSAY(27,40,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
				ElseIf mv_par08 == '95'
					MSCBSAY(44,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Português 01
					MSCBSAY(40,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Português 02
					MSCBSAY(36,nHC,cDesc4,"R","1","001,002")										//Imprime Aplicação
					MSCBSAY(32,nHC,cDescX,"R","1","001,002")										//Imprime Aplicação 02
				Else
					MSCBSAY(44,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Português
					MSCBSAY(41,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Espanhol
					MSCBSAY(38,nHC,cDesc3,"R","1","001,002") 										//Imprime Descrição Inglês
					MSCBSAY(35,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
					MSCBSAY(32,nHC,cDescX,"R","1","001,002")										//Imprime Aplicação 02
				EndIf
				If mv_par08 == '15'
					MSCBSAY(47,nHC,"OEM: "+cFabric,"R","1","001,002")								//Imprime codigo Vedamotors etiqueta 15
				EndIf
				If mv_par08 == '88'
					MSCBSAY(27,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
					MSCBSAY(22,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","2","001,002") 			//Imprime Quantidade
					MSCBSAY(19,nHC,cLoc,"R","1","001,002") 												//Imprime Texto
					MSCBSAY(16,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime OP
					MSCBSAY(27,20,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime Data
					//			MSCBSAY(25,20,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime Data
					IF MV_PAR09==1
						MSCBSAYBAR(15,56,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 					//monta codigo de barras caixa
					ELSE  // ALTERADO POR LUCIANA
						MSCBSAYBAR(15,56,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,1,3,.F.) 					//monta codigo de barras caixa
					ENDIF
				else
					MSCBSAY(25,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
					MSCBSAY(22,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Quantidade
					MSCBSAY(19,nHC,cLoc,"R","1","001,002") 												//Imprime Texto
					MSCBSAY(16,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime OP
					MSCBSAY(25,020,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime Data
					IF MV_PAR09==1
						MSCBSAYBAR(15,59,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 					//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(15,59,AllTrim(CCODBAR),"R","F",07,.F.,.T.,,,3,2,.F.) 					//monta codigo de barras caixa
					ENDIF
				endif

				//***********************************************************************************************************************
			Else//********************************** ETIQUETAS ESPECIAIS (PEQUENAS) *************************************************
				nHC := 68
				If mv_par08 == '03'
					MSCBSAY(66,21,"Vedamotors","R","2","001,002") 									//Imprime Texto
					MSCBSAY(63,21,"Made in " + cMadein,"R","1","001,002")   								//Imprime Texto
				ElseIf mv_par08 == '04'
					MSCBSAY(63,21,"Made in " + cMadein,"R","1","001,002")   								//Imprime Texto
				ElseIf mv_par08 == '94' .or. mv_par08 == '95'
					MSCBSAY(63,21,"Vedamotors","R","2","001,002") 									//Imprime Texto
				ElseIf mv_par08 == '88'.or. mv_par08 == '15'
					MSCBSAY(66,21,"Vedamotors","R","2","001,002") 									//Imprime Texto
					MSCBSAY(63,21,"Made in " + cMadein,"R","1","001,002")   							//Imprime Texto
				EndIf
				If mv_par08 == '04'
					MSCBSAY(80,nHC,cDesc5,"R","2","001,001") 										//Imprime Descrição ITALIANO
					MSCBSAY(77,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
					MSCBSAY(74,nHC,cDesc3,"R","2","001,001") 										//Imprime Descrição Inglês
					MSCBSAY(71,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(71,nHC,cDescx,"R","2","001,001") 										//Imprime Aplicação 02
				ElseIf mv_par08 == '09A'
					MSCBSAY(78,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Italiano 01
					MSCBSAY(72,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(72,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
					//	MSCBSAY(78,40,"Made in Brazil","R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
				ElseIf mv_par08 == '95'
					MSCBSAY(79,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Português 01
					MSCBSAY(75,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição Português 02
					MSCBSAY(71,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(71,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				Else
					MSCBSAY(80,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Português
					MSCBSAY(77,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
					MSCBSAY(74,nHC,cDesc3,"R","2","001,001") 										//Imprime Descrição Inglês
					MSCBSAY(71,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(71,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				EndIf

		/*
		MSCBSAY(63,nHC,cCODIGO,"R","3","001,002") 											//Imprime Código PRODUTO
		MSCBSAY(60,nHC,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") 			//Imprime QTDE produto
		MSCBSAY(57,nHC,cLoc,"R","1","001,002") 												//Imprime localização física
		MSCBSAY(54,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
		MSCBSAY(50,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   			//Imprime Data
		*/
				MSCBSAY(63,nHC,cCODIGO,"R","3","001,002") 											//Imprime Código PRODUTO
				MSCBSAY(60,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime QTDE produto
				MSCBSAY(57,nHC,cLoc,"R","1","001,002") 												//Imprime localização física
				MSCBSAY(54,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
				MSCBSAY(50,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   			//Imprime Data
				//MSCBSAY(50,nHC,"Made in Brazil"+DTOC(dDataBase),"R","1","001,002") 				   			//Imprime Data
				IF MV_PAR09==1
					MSCBSAYBAR(49,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
				ELSE
					MSCBSAYBAR(49,52,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
				ENDIF
				//****************************************** ETIQUETA DOIS **********************************************************
				If mv_par08 == '03'
					MSCBSAY(23,21,"Vedamotors","R","2","001,002") 		 							//Imprime Texto
					MSCBSAY(20,21,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				ElseIf mv_par08 == '04'
					MSCBSAY(20,21,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				ElseIf mv_par08 == '94' .or. mv_par08 == '95'
					MSCBSAY(20,21,"Vedamotors","R","2","001,002") 		 							//Imprime Texto
				ElseIf mv_par08 == '88'.or. mv_par08 == '15'
					MSCBSAY(23,21,"Vedamotors","R","2","001,002") 		 							//Imprime Texto
					MSCBSAY(20,21,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto
				EndIf
				If mv_par08 == '04'
					MSCBSAY(37,nHC,cDesc5,"R","2","001,001") 										//Imprime Descrição ITALIANO
					MSCBSAY(34,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
					MSCBSAY(31,nHC,cDesc3,"R","2","001,001") 										//Imprime Descrição Inglês
					MSCBSAY(28,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(28,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				ElseIf mv_par08 == '09A'
					MSCBSAY(35,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Italiano 01
					MSCBSAY(29,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(29,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				ElseIf mv_par08 == '95'
					MSCBSAY(36,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Português 01
					MSCBSAY(32,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição Português 02
					MSCBSAY(28,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(28,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				Else
					MSCBSAY(37,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Português
					MSCBSAY(34,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
					MSCBSAY(31,nHC,cDesc3,"R","2","001,001") 										//Imprime Descrição Inglês
					MSCBSAY(28,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
					//MSCBSAY(28,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				EndIf
		/*  **** foi utilizado para alterar a dta impressa para produtos com mp B2000 durante 2010/2011
		If mv_par08 =='98'
		If cB2000 = 'S'
		MSCBSAY(07,nHC,"Fab: 11/08/09","R","1","001,002") 							//Imprime Data
		Else
		MSCBSAY(07,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 					//Imprime Data
		EndIf
		Else
		MSCBSAY(07,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   		//Imprime Data
		EndIf
		*/
		/*		MSCBSAY(20,nHC,cCODIGO,"R","3","001,002") 						   					//Imprime Código PRODUTO
		MSCBSAY(17,nHC,"Qtd: "+StrZero(Val(mv_par03),5)+" "+cUM,"R","1","001,002") 			//Imprime QTDE
		MSCBSAY(14,nHC,cLoc,"R","1","001,002") 												//Imprime Localização física
		MSCBSAY(11,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
		MSCBSAY(07,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data*/
		
		MSCBSAY(20,nHC,cCODIGO,"R","3","001,002") 						   					//Imprime Código PRODUTO
		MSCBSAY(17,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime QTDE
		MSCBSAY(14,nHC,cLoc,"R","1","001,002") 												//Imprime Localização física
		MSCBSAY(11,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
		MSCBSAY(07,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
		//		MSCBSAY(07,nHC,"Made in Brazil"+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
		
		IF MV_PAR09==1
			MSCBSAYBAR(05,51,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
		ELSE
			MSCBSAYBAR(05,51,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
		ENDIF
		
	Endif
	//****************************************** FIM ATHENA/VED-AFTER CHINA ***********************************************************
	
ElseIf mv_par08 == '05'
	//****************************************** Início da impressão etiqueta SABO **********************************************
	If mv_par06 == 2 //****** IMPRESSORA ZEBRA ******************************************************************************
		//If mv_par07 == 1 //****** Etiqueta PADRAO NORMAL ******************************************************************
		MSCBSAY(15,02,"Suitable for","N","B","001,002")									//Imprime Texto
		MSCBSAY(38,02,"Loc. "+cLoc,"N","B","001,002")									//Imprime Localização Física
		MSCBSAY(60,02,"FO Number  "+mv_par02,"N","B","001,002")							//Imprime Ordem de Produção
		MSCBSAY(15,40,"Date Product","N","B","001,002")									//Imprime Texto
		MSCBSAY(15,07,cDesc3,"N","C","001,001")											//Imprime descricao EN
		MSCBSAY(15,11,cDesc2,"N","C","001,001")											//Imprime descricao ESP
		MSCBSAY(15,15,cDesc1,"N","C","001,001")											//Imprime descricao PT
		MSCBSAY(15,19,cDesc4,"N","C","001,001")					   						//Imprime APLICACAO
		MSCBSAY(15,23,AllTrim(cCODIGO),"N","V","001,001")								//Imprime codigo produto
		IF MV_PAR09==1
			MSCBSAYBAR(60,26,AllTrim(CCODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.)				//monta codigo de barras caixa
		ELSE
			MSCBSAYBAR(60,26,AllTrim(CCODBAR),"N","E",15,.F.,.T.,,,2,1.5,.F.)				//monta codigo de barras caixa
		ENDIF
		MSCBSAY(15,36,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"N","D","001,002")		//Imprime Texto
		MSCBSAY(15,45,DTOC(dDataBase),"N","C","001,001")								//Imprime Texto
	Else //****** IMPRESSORA ARGOX ******************************************************************************************
		If mv_par04 == 5
			MSCBSAY(95,78,cDesc3,"R","2","001,001") 										//Imprime Descrição Português
			MSCBSAY(91,78,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
			MSCBSAY(87,78,cDesc1,"R","2","001,001") 										//Imprime Descrição Inglês
			MSCBSAY(83,78,cDesc4,"R","2","001,001") 										//Imprime Aplicação
			MSCBSAY(75,78,AllTrim(cCODIGO),"R","3","001,002") 								//Imprime Código
			MSCBSAY(70,78,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 		//Imprime Quantidade
			MSCBSAY(66,78,"OP: "+mv_par02,"R","1","001,002") 						   		//Imprime OP
			MSCBSAY(62,78,"Fab: "+DTOC(dDataBase),"R","1","001,002") 						//Imprime Data
			IF MV_PAR09==1
				MSCBSAYBAR(61,59,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(61,59,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
			ENDIF
			
			//*********************************************** ETIQUETA DOIS *************************************************
			MSCBSAY(42,78,cDesc3,"R","2","001,001") 										//Imprime Descrição Português
			MSCBSAY(38,78,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
			MSCBSAY(34,78,cDesc1,"R","2","001,001") 										//Imprime Descrição Inglês
			MSCBSAY(30,78,cDesc4,"R","2","001,001") 										//Imprime Aplicação
			MSCBSAY(22,78,AllTrim(cCODIGO),"R","3","001,002") 								//Imprime Código
			MSCBSAY(17,78,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 		//Imprime Quantidade
			MSCBSAY(13,78,"OP: "+mv_par02,"R","1","001,002") 								//Imprime OP
			MSCBSAY(09,78,"Fab: "+DTOC(dDataBase),"R","1","001,002") 						//Imprime Data
			IF MV_PAR09==1
				MSCBSAYBAR(08,59,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(08,59,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
			ENDIF
		Else//********************************** ETIQUETAS QUE NÃO SÃO 03 IDIOMAS *******************************************
			MSCBSAY(80,66,cDesc3,"R","2","001,001") 										//Imprime Descrição Português
			MSCBSAY(77,66,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
			MSCBSAY(74,66,cDesc1,"R","2","001,001") 										//Imprime Descrição Inglês
			MSCBSAY(71,66,cDesc4,"R","2","001,001") 										//Imprime Aplicação
			MSCBSAY(63,66,cCODIGO,"R","3","001,002") 										//Imprime Código PRODUTO
			MSCBSAY(60,66,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 		//Imprime QTDE produto
			MSCBSAY(56,66,"OP: "+mv_par02,"R","1","001,002") 								//Imprime Ordem de Produção
			MSCBSAY(52,66,"Fab: "+DTOC(dDataBase),"R","1","001,002") 						//Imprime data
			IF MV_PAR09==1
				MSCBSAYBAR(49,48,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 				//Imprime codigo de barras
			ELSE
				MSCBSAYBAR(49,48,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 				//Imprime codigo de barras
			ENDIF
			//****************************************** ETIQUETA DOIS ******************************************************
			MSCBSAY(37,66,cDesc3,"R","2","001,001") 										//Imprime Descrição Português
			MSCBSAY(34,66,cDesc2,"R","2","001,001") 										//Imprime Descrição Espanhol
			MSCBSAY(31,66,cDesc1,"R","2","001,001") 										//Imprime Descrição Inglês
			MSCBSAY(28,66,cDesc4,"R","2","001,001") 										//Imprime Aplicação
			MSCBSAY(20,66,cCODIGO,"R","3","001,002") 						   				//Imprime Código PRODUTO
			MSCBSAY(17,66,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 		//Imprime QTDE
			MSCBSAY(13,66,"OP: "+mv_par02,"R","1","001,002") 								//Imprime Ordem de Produção
			MSCBSAY(09,66,"Fab: "+DTOC(dDataBase),"R","1","001,002") 						//Imprime DATA
			IF MV_PAR09==1
				MSCBSAYBAR(06,48,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 				//Imprime codigo de barras
			ELSE
				MSCBSAYBAR(06,48,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 				//Imprime codigo de barras
			ENDIF
		Endif
	EndIf
	//****************************************** Fim da impressão etiqueta SABO *************************************************

ElseIf mv_par08 == '41'
	//****************************************** Início da impressão etiqueta FANALCA - DOWRIGE INTERNATIONAL *******************
	If mv_par06 == 1 		
			//****** IMPRESSORA ARGOX ******************************************************************************************
			MSCBSAY(102,77,(cDesc1),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(99,77,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(96,77,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(93,77,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO

			MSCBSAY(88,77,(cDesc5),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(85,77,(cDesc6),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(82,77,(cDesc7),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(79,77,(cDesc8),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(76,77,(cDesc9),"R","2","001,001") 		//Imprime Aplicação

			MSCBSAY(70,77,"VDM: "+mv_par01,"R","1","001,002") 		//Imprime Quantidade
			MSCBSAY(66,77,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") 		//Imprime Quantidade
			MSCBSAY(62,77,"OP: "+mv_par02,"R","1","001,002") 						   		//Imprime OP
			MSCBSAY(58,77,"Fab: "+DTOC(dDataBase),"R","1","001,002") 						//Imprime Data
			
			IF MV_PAR09==1
				MSCBSAYBAR(58,58,AllTrim(CCODBAR),"R","E",9,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
			ELSEIF MV_PAR09==2
				MSCBSAYBAR(58,58,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,1,3,.F.) 			   		//monta codigo de barras caixa EA13
			ELSE
				MSCBSAYBAR(58,58,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
			ENDIF
			
			//*********************************************** ETIQUETA DOIS *************************************************
			
			MSCBSAY(48,77,(cDesc1),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(45,77,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(42,77,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(39,77,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			
			MSCBSAY(34,77,(cDesc5),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(31,77,(cDesc6),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(28,77,(cDesc7),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(25,77,(cDesc8),"R","2","001,001") 		//Imprime Aplicação
			MSCBSAY(22,77,(cDesc9),"R","2","001,001") 		//Imprime Aplicação

			MSCBSAY(16,77,"VDM: "+mv_par01,"R","1","001,002") 		//Imprime Quantidade
			MSCBSAY(12,77,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") 		//Imprime Quantidade
			MSCBSAY(8,77,"OP: "+mv_par02,"R","1","001,002") 						   		//Imprime OP
			MSCBSAY(4,77,"Fab: "+DTOC(dDataBase),"R","1","001,002") 						//Imprime Data
						
			IF MV_PAR09==1
				MSCBSAYBAR(4,58,AllTrim(CCODBAR),"R","E",9,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
				
			ELSEIF MV_PAR09==2
				MSCBSAYBAR(4,58,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,1,3,.F.) 			   		//monta codigo de barras caixa EA13
			ELSE
				MSCBSAYBAR(4,58,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
			ENDIF		
	ElseIf(mv_par06==2)
			//****** IMPRESSORA ZEBRA ******************************************************************************************
		If mv_par07 == 1 //************* ETIQUETAS ROTAÇÃO NORMAL ***********************************************************
			
			MSCBSAY(00,00,cDesc1,"N","C","001,002") 										//Imprime Código/Descrição 
			MSCBSAY(00,03,cDesc2,"N","C","001,002") 										//Imprime Código/Descrição 
			MSCBSAY(00,06,cDesc3,"N","C","001,002") 										//Imprime Código/Descrição 
			MSCBSAY(00,09,cDesc4,"N","C","001,002") 										//Imprime Código/Descrição 
			
			MSCBSAY(00,15,cDesc5,"N","C","001,002") 										//Imprime Aplicação
			MSCBSAY(00,18,cDesc6,"N","C","001,002") 										//Imprime Aplicação
			MSCBSAY(00,21,cDesc7,"N","C","001,002") 										//Imprime Aplicação
			MSCBSAY(00,24,cDesc8,"N","C","001,002") 										//Imprime Aplicação
			MSCBSAY(00,27,cDesc9,"N","C","001,002") 										//Imprime Aplicação
						
			MSCBSAY(00,30,"VDM: "+mv_par01,"N","C","001,002") 			//Imprime código vedamotors
			MSCBSAY(00,33,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"N","C","001,002") 			//Imprime Quantidade
			MSCBSAY(00,36,"OP: "+mv_par02,"N","C","001,002") 						   			//Imprime OP
			MSCBSAY(00,39,"Fab: "+ALLTRIM(DTOC(dDataBase)),"N","C","001,002") 				//Imprime Data Fabricação
			IF MV_PAR09==1
				MSCBSAYBAR(33,33,AllTrim(CCODBAR),"N","C",07,.F.,.T.,,,2,1.5,.F.) 			   		//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(33,33,AllTrim(CCODBAR),"N","E",10,.F.,.T.,,,3,2.5,.F.) 			   		//monta codigo de barras caixa
			ENDIF
					
		Else //************************* ETIQUETAS ROTACIONADAS *************************************************************
						
			MSCBSAY(00,49,cDesc1,"I","C","001,002") 										//Imprime Código/Descrição 
			MSCBSAY(00,46,cDesc2,"I","C","001,002") 										//Imprime Código/Descrição 
			MSCBSAY(00,43,cDesc3,"I","C","001,002") 										//Imprime Código/Descrição  
			MSCBSAY(00,40,cDesc4,"I","C","001,002") 										//Imprime Código/Descrição 

			MSCBSAY(00,34,cDesc5,"I","C","001,002") 										//Imprime Aplicação 
			MSCBSAY(00,31,cDesc6,"I","C","001,002") 										//Imprime Aplicação 
			MSCBSAY(00,28,cDesc7,"I","C","001,002") 										//Imprime Aplicação 
			MSCBSAY(00,25,cDesc8,"I","C","001,002") 										//Imprime Aplicação
			MSCBSAY(00,22,cDesc9,"I","C","001,002") 										//Imprime Aplicação
			
			MSCBSAY(56,18,"VDM: "+mv_par01,"I","C","001,002") 						   			//Imprime CÓDIGO VEDAMOTORS
			MSCBSAY(70,15,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"I","C","001,002") 			//Imprime Quantidade
			MSCBSAY(66,11,"OP: "+mv_par02,"I","C","001,002") 						   			//Imprime OP
			MSCBSAY(70,08,"Fab: "+ALLTRIM(DTOC(dDataBase)),"I","C","001,002") 				//Imprime Data  //Alterado por Thagor 01/03/2013
			IF MV_PAR09==1
				MSCBSAYBAR(02,11,AllTrim(CCODBAR),"I","C",07,.F.,.T.,,,2,1.5,.F.) 			   		//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(02,11,AllTrim(CCODBAR),"I","E",07,.F.,.T.,,,3,2.5,.F.) 			   		//monta codigo de barras caixa
			ENDIF

		EndIf
	EndIf
	
	//****************************************** Fim da impressão etiqueta FANALCA - DOWRIGE INTERNATIONAL *******************

ElseIf mv_par08 == '06'  //****** CLIENTE OREGON (29195-01)

	//************************ IMPRESSORA ARGOX - ETIQUETA UM (DUAS COLUNAS 16/04/2018) ***********************************************************
	MSCBSAY(25,62,AllTrim(cCODIGO),"N","B","001,002") 							//Imprime Código do Cliente (Amarração Prod. X Cli.)
	MSCBSAY(13,54,cDesc1,"N","B","001,002") 									//Imprime Descrição CLIENTE
	MSCBSAY(13,48,cDesc2,"N","B","001,002") 									//Imprime Descrição CLIENTE  
  	MSCBSAY(17,39,"Rotary #"+AllTrim(cRotary),"N","B","001,001") 	                //Imprime Rotary   
    MSCBSAY(17,42,"Stens #"+AllTrim(cStens),"N","B","001,001") 	                //Imprime Rotary   Stens 
	MSCBSAY(17,36,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"N","B","001,001") 	//Imprime QTDE
	MSCBSAY(15,33,"OP: "+mv_par02,"N","B","001,001") 							//Imprime Ordem de Produção
	IF MV_PAR09==1
		SA7->(DBSetOrder(2)) /// Produto + Cliente + Loja
        If SA7->(DBSeek(xFilial("SA7")+Padr(mv_par01,15)+Padr(cCli,6))).and.( !Empty(SA7->A7_CODBAR1) .or. !Empty(SA7->A7_CODBAR2)) 
			MSCBSAYBAR(06,20,AllTrim(SA7->A7_CODBAR1),"N","MB07",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(04,05,AllTrim(SA7->A7_CODBAR2),"N","E",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
        Else
	  		MSCBSAYBAR(12,27,AllTrim(CCODBAR),"N","MB07",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(12,12,AllTrim(CCODBAR),"N","E",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
		Endif
	ELSE
		SA7->(DBSetOrder(2)) /// Produto + Cliente + Loja
        If SA7->(DBSeek(xFilial("SA7")+Padr(mv_par01,15)+Padr(cCli,6))).and.( !Empty(SA7->A7_CODBAR1) .or. !Empty(SA7->A7_CODBAR2)) 
			MSCBSAYBAR(12,27,AllTrim(SA7->A7_CODBAR1),"N","MB04",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(12,12,AllTrim(SA7->A7_CODBAR2),"N","F",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
        Else 
			MSCBSAYBAR(12,27,AllTrim(CCODBAR),"N","MB04",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(12,12,AllTrim(CCODBAR),"N","F",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
        Endif
	ENDIF
	
	//****************************************** ETIQUETA DOIS **************************************************************
	MSCBSAY(75,62,AllTrim(cCODIGO),"N","B","001,002") 							//Imprime Código do Cliente (Amarração Prod. X Cli.)
	MSCBSAY(65,54,cDesc1,"N","B","001,002") 									//Imprime Descrição CLIENTE
	MSCBSAY(65,48,cDesc2,"N","B","001,002") 									//Imprime Descrição CLIENTE  
  	MSCBSAY(69,39,"Rotary #"+AllTrim(cRotary),"N","B","001,001") 	                //Imprime Oregon  
    MSCBSAY(69,42,"Stens #"+AllTrim(cStens),"N","B","001,001") 	                //Imprime Oregon   Stens 
	MSCBSAY(69,36,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"N","B","001,001") 	//Imprime QTDE
	MSCBSAY(67,33,"OP: "+mv_par02,"N","B","001,001") 							//Imprime Ordem de Produção
	IF MV_PAR09==1
		SA7->(DBSetOrder(2)) /// Produto + Cliente + Loja
        If SA7->(DBSeek(xFilial("SA7")+Padr(mv_par01,15)+Padr(cCli,6))).and.( !Empty(SA7->A7_CODBAR1) .or. !Empty(SA7->A7_CODBAR2)) 
			MSCBSAYBAR(60,20,AllTrim(SA7->A7_CODBAR1),"N","MB07",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(58,05,AllTrim(SA7->A7_CODBAR2),"N","E",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
        Else
	  		MSCBSAYBAR(62,27,AllTrim(CCODBAR),"N","MB07",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(58,12,AllTrim(CCODBAR),"N","E",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
		Endif
	ELSE
		SA7->(DBSetOrder(2)) /// Produto + Cliente + Loja
        If SA7->(DBSeek(xFilial("SA7")+Padr(mv_par01,15)+Padr(cCli,6))).and.( !Empty(SA7->A7_CODBAR1) .or. !Empty(SA7->A7_CODBAR2)) 
			MSCBSAYBAR(62,27,AllTrim(SA7->A7_CODBAR1),"N","MB04",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(62,12,AllTrim(SA7->A7_CODBAR2),"N","F",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
        Else           
			MSCBSAYBAR(62,27,AllTrim(CCODBAR),"N","MB04",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
			MSCBSAYBAR(62,12,AllTrim(CCODBAR),"N","F",10,.F.,.T.,,,3,2,.F.)	  		//monta codigo de barras caixa
        Endif
	ENDIF

//**************************************** FIM ETIQUETAS OREGON ******************************************************
	
ElseIf mv_par08 == '07' //****** CLIENTE ROTARY (26895-01) ************************
	//************************ IMPRESSORA ARGOX - ETIQUETA UM ***********************************************************
	MSCBSAY(90,78,AllTrim(cCODIGO),"R","3","001,002") 							//Imprime Código do Cliente (Amarração Prod. X Cli.)
	MSCBSAY(85,78,AllTrim(CFABRIC),"R","1","001,002") 							//Imprime Código equivalência ORIGINAL
	MSCBSAY(82,78,AllTrim(cCODSB1),"R","1","001,002") 							//Imprime Código Athena
	MSCBSAY(78,78,cDesc1,"R","2","001,001") 									//Imprime Descrição CLIENTE Portugues
	MSCBSAY(74,78,cDesc2,"R","2","001,001") 									//Imprime Descrição CLIENTE Espanhol
	MSCBSAY(70,78,cDesc3,"R","2","001,001") 									//Imprime Descrição CLIENTE Ingles
	MSCBSAY(66,78,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") 	//Imprime Texto
	MSCBSAY(63,78,cLoc,"R","2","001,001") 										//Imprime Localização Física
	MSCBSAY(60,78,"OP: "+mv_par02,"R","2","001,001") 							//Imprime Ordem de Produção
	MSCBSAY(57,78,"Fab: "+DTOC(dDataBase),"R","2","001,001") 					//Imprime DATA
	MSCBSAYBAR(57,45,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 			//monta codigo de barras caixa
	//****************************************** ETIQUETA DOIS **************************************************************
	MSCBSAY(38,78,AllTrim(cCODIGO),"R","3","001,002") 								//Imprime Código do Cliente (Amarração Prod. X Cli.)
	MSCBSAY(33,78,AllTrim(CFABRIC),"R","1","001,002") 								//Imprime Código equivalência ORIGINAL
	MSCBSAY(30,78,AllTrim(cCODSB1),"R","1","001,002") 								//Imprime Código Athena
	MSCBSAY(26,78,cDesc1,"R","2","001,001") 										//Imprime Descrição CLIENTE Portuques
	MSCBSAY(22,78,cDesc2,"R","2","001,001") 										//Imprime Descrição CLIENTE Espanhol
	MSCBSAY(18,78,cDesc3,"R","2","001,001") 										//Imprime Descrição CLIENTE Ingles
	MSCBSAY(14,78,"Qty: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") 		//Imprime Texto
	MSCBSAY(11,78,cLoc,"R","2","001,001") 											//Imprime Localização Física
	MSCBSAY(08,78,"OP: "+mv_par02,"R","2","001,001") 								//Imprime Ordem de Produção
	MSCBSAY(05,78,"Fab: "+DTOC(dDataBase),"R","2","001,001") 						//Imprime DATA
	MSCBSAYBAR(05,45,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 				//monta codigo de barras caixa
	//**************************************** FIM ETIQUETAS ROTARY ******************************************************
	
ElseIf mv_par08 == '08'//****** CLIENTE SAYTO (29246-01) ********************************************************************
	nHC := 69
	//************************ IMPRESSORA ARGOX - ETIQUETA UM ***************************************************************
	MSCBSAY(79,nHC,"Descripcion del Producto","R","1","001,002") 					//Imprime Texto
	MSCBSAY(79,38,"Loc. "+cLoc,"R","1","001,002") 									//Imprime Localização Física
	MSCBSAY(75,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(72,nHC,cDesc3,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(69,nHC,cDesc4,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(60,nHC,AllTrim(cCODIGO),"R","3","001,002") 								//Imprime Código
	MSCBSAY(57,nHC,"Contenido: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") //Imprime Texto
	MSCBSAY(57,45,"Dt Prod."+DTOC(dDataBase),"R","1","001,002")						//Imprime Texto
	MSCBSAY(57,24,"Num.O.F. "+mv_par02,"R","1","001,002") 							//Imprime Texto
	//MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 		//monta codigo de barras caixa
	MSCBSAY(54,nHC,"Importador: Importadora SAYTO, S.A. DE C.V. ","R","1","001,002") //Imprime Texto
	MSCBSAY(51,nHC,"Carretera a La Base Aerea 1002-10 - C.P. 45019","R","1","001,002") //Imprime Texto
	MSCBSAY(48,nHC,"Col. San Juan de Ocotan - Zapopan, Jal. Mexico","R","1","001,002") //Imprime Texto
	MSCBSAY(45,nHC,"Hecho en Brasil","R","1","001,002") 								//Imprime Texto
	MSCBSAY(45,45,"RFC: ISA-691119-E20","R","1","001,002") 							//Imprime Texto
	//****************************************** ETIQUETA DOIS **************************************************************
	MSCBSAY(36,nHC,"Descripcion del Producto","R","1","001,002") 					//Imprime Texto
	MSCBSAY(36,38,"Loc. "+cLoc,"R","1","001,002") 									//Imprime Localização Física
	MSCBSAY(32,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(29,nHC,cDesc3,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(26,nHC,cDesc4,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(17,nHC,AllTrim(cCODIGO),"R","3","001,002")  								//Imprime Código
	MSCBSAY(14,nHC,"Contenido: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") //Imprime Texto
	MSCBSAY(14,45,"Dt Prod."+DTOC(dDataBase),"R","1","001,002") 					//Imprime Texto
	MSCBSAY(14,24,"Num.O.F. "+mv_par02,"R","1","001,002") 							//Imprime Texto
	//MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 		//monta codigo de barras caixa
	MSCBSAY(11,nHC,"Importador: Importadora SAYTO, S.A. DE C.V. ","R","1","001,002") //Imprime Texto
	MSCBSAY(08,nHC,"Carretera a La Base Aerea 1002-10 - C.P. 45019","R","1","001,002") //Imprime Texto
	MSCBSAY(05,nHC,"Col. San Juan de Ocotan - Zapopan, Jal. Mexico","R","1","001,002") //Imprime Texto
	MSCBSAY(02,nHC,"Hecho en Brasil","R","1","001,002") 								//Imprime Texto
	MSCBSAY(02,45,"RFC: ISA-691119-E20","R","1","001,002") 							//Imprime Texto
	//********************************************** FIM ETIQUETAS SAYTO ********************************************************
	
ElseIf mv_par08 == '10' //****** CLIENTE FREMAR (35778-01) ******************************************************************
	//************************ IMPRESSORA ARGOX - ETIQUETA UM ***************************************************************
	nHC := 76
	MSCBSAY(99,nHC,"Descripcion","R","2","001,001")										//Imprime Texto
	MSCBSAY(99,56,"Loc.","R","2","001,001")												//Imprime Localização Física
	MSCBSAY(99,32,"FO Num.","R","2","001,001")											//Imprime Texto
	MSCBSAY(99,50,cLoc,"R","2","001,001")												//Imprime Ordem Localização
	MSCBSAY(99,21,mv_par02,"R","2","001,001")											//Imprime Ordem de Produção
	MSCBSAY(95,nHC,cDesc1,"R","2","001,001")												//Imprime Descrição PT
	MSCBSAY(92,nHC,cDesc4,"R","2","001,001")												//Imprime APLICAÇÃO
	MSCBSAY(84,nHC,cCODIGO,"R","3","001,002")											//Imprime Código
	MSCBSAY(79,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto + Qtde
	MSCBSAY(75,nHC,"Data Prod.","R","2","001,001")										//Imprime Texto
	MSCBSAY(71,nHC,DTOC(dDataBase),"R","1","001,002")									//Imprime Texto
	MSCBSAYBAR(69,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,2,1.5,.F.)   		   		//monta codigo de barras caixa
	MSCBSAY(65,nHC,"Importador: FREMAR LTDA","R","2","001,001")					   		//Imprime Texto
	MSCBSAY(62,nHC,"Direccion: SANTA CRUZ - BOLIVIA","R","2","001,001")			   		//Imprime Texto
	MSCBSAY(59,nHC,"Pais de Origen: BRAZIL","R","2","001,001")			   				//Imprime Texto
	//************************************ ETIQUETA DOIS - CLIENTE FREMAR ***************************************************
	MSCBSAY(46,nHC,"Descripcion","R","2","001,001")										//Imprime Texto
	MSCBSAY(46,56,"Loc.","R","2","001,001")					   							//Imprime Localização Física
	MSCBSAY(46,32,"FO Num.","R","2","001,001")				   							//Imprime Texto
	MSCBSAY(46,50,cLoc,"R","2","001,001")												//Imprime Localização
	MSCBSAY(46,21,mv_par02,"R","2","001,001")											//Imprime Ordem de Produção
	MSCBSAY(42,nHC,cDesc1,"R","2","001,001")												//Imprime Descrição PT
	MSCBSAY(39,nHC,cDesc4,"R","2","001,001")					   							//Imprime APLICAÇÃO
	MSCBSAY(31,nHC,cCODIGO,"R","3","001,002")	  			   							//Imprime Código
	MSCBSAY(26,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002")  			//Imprime Texto + Qtde
	MSCBSAY(22,nHC,"Data Prod.","R","2","001,001")										//Imprime Texto
	MSCBSAY(18,nHC,DTOC(dDataBase),"R","1","001,002")									//Imprime Texto
	MSCBSAYBAR(16,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
	MSCBSAY(12,nHC,"Importador: FREMAR LTDA","R","2","001,001")							//Imprime Texto
	MSCBSAY(09,nHC,"Direccion: SANTA CRUZ - BOLIVIA","R","2","001,001")					//Imprime Texto
	MSCBSAY(06,nHC,"Pais de Origen: BRAZIL","R","2","001,001")							//Imprime Texto
	//****************************************** FIM CLIENTE FREMAR *************************************************************
	
ElseIf mv_par08 == '11' //****** CLIENTE MXBR (35814-01) ********************************************************************
	//************************ IMPRESSORA ARGOX - ETIQUETA UM ***************************************************************
	nHC := 76
	MSCBSAY(99,nHC,"Descripcion","R","2","001,001")										//Imprime Texto
	MSCBSAY(99,56,"Loc.","R","2","001,001")												//Imprime Localização Física
	MSCBSAY(99,32,"FO Num.","R","2","001,001")											//Imprime Texto
	MSCBSAY(99,50,cLoc,"R","2","001,001")												//Imprime Ordem Localização
	MSCBSAY(99,21,mv_par02,"R","2","001,001")											//Imprime Ordem de Produção
	MSCBSAY(95,nHC,cDesc1,"R","2","001,001")												//Imprime Descrição ESP
	MSCBSAY(92,nHC,cDesc4,"R","2","001,001")												//Imprime APLICAÇÃO
	MSCBSAY(84,nHC,cCODIGO,"R","3","001,002")											//Imprime Código
	MSCBSAY(79,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto + Qtde
	MSCBSAY(75,nHC,"Data Prod.","R","2","001,001")										//Imprime Texto
	MSCBSAY(71,nHC,DTOC(dDataBase),"R","1","001,002")									//Imprime Texto
	MSCBSAYBAR(69,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
	MSCBSAY(84,32,"Hecho en Brazil","R","2","001,002")									//Imprime Texto
	MSCBSAY(65,nHC,"Importador: MXBR Moto Parts S.A.de C.V.","R","2","001,001")			//Imprime Texto
	MSCBSAY(62,nHC,"Calle Palmas - Lote 3 - Manzana 12 - Tejeria","R","2","001,001")		//Imprime Texto
	MSCBSAY(59,nHC,"Veracruz - VER - R.F.C.: MMP-020918-DM4","R","2","001,001")			//Imprime Texto
	//************************************ ETIQUETA DOIS - CLIENTE MXBR *****************************************************
	MSCBSAY(46,nHC,"Descripcion","R","2","001,001")										//Imprime Texto
	MSCBSAY(46,56,"Loc.","R","2","001,001")					   							//Imprime Localização Física
	MSCBSAY(46,32,"FO Num.","R","2","001,001")				   							//Imprime Texto
	MSCBSAY(46,50,cLoc,"R","2","001,001")												//Imprime Localização
	MSCBSAY(46,21,mv_par02,"R","2","001,001")											//Imprime Ordem de Produção
	MSCBSAY(42,nHC,cDesc1,"R","2","001,001")												//Imprime Descrição ESP
	MSCBSAY(39,nHC,cDesc4,"R","2","001,001")					   							//Imprime APLICAÇÃO
	MSCBSAY(31,nHC,cCODIGO,"R","3","001,002")	  			   							//Imprime Código
	MSCBSAY(26,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002")  			//Imprime Texto + Qtde
	MSCBSAY(22,nHC,"Data Prod.","R","2","001,001")										//Imprime Texto
	MSCBSAY(18,nHC,DTOC(dDataBase),"R","1","001,002")									//Imprime Texto
	MSCBSAYBAR(16,52,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,2,1.5,.F.)   				//monta codigo de barras caixa
	MSCBSAY(31,32,"Hecho en Brazil","R","2","001,002")									//Imprime Texto
	MSCBSAY(12,nHC,"Importador: MXBR Moto Parts S.A.de C.V.","R","2","001,001")			//Imprime Texto
	MSCBSAY(09,nHC,"Calle Palmas - Lote 3 - Manzana 12 - Tejeria","R","2","001,001")		//Imprime Texto
	MSCBSAY(06,nHC,"Veracruz - VER - R.F.C.: MMP-020918-DM4","R","2","001,001")			//Imprime Texto
	//******************************************* FIM CLIENTE MXBR **************************************************************
	
ElseIf mv_par08 == '12' //************* INICIO CLIENTE AMESUR (27748-01) ****************************************************
	//************************************************ ETIQUETA UM **************************************************************
	nHC := 76
	MSCBSAY(93,nHC,"Descripcion","R","1","001,002") 								   		//Imprime Texto
	MSCBSAY(93,59,"Loc.","R","1","001,002") 											//Imprime Texto
	MSCBSAY(93,35,"FO Num.","R","1","001,002") 									   		//Imprime Texto
	MSCBSAY(93,54,cLoc,"R","2","001,001") 												//Imprime Localização Física
	MSCBSAY(93,25,mv_par02,"R","2","001,001") 											//Imprime Ordem de Produção
	MSCBSAY(88,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição Português 1
	MSCBSAY(84,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição Espanhol 1
	MSCBSAY(74,nHC,cCODIGO,"R","3","001,002") 						   					//Imprime Código PRODUTO
	MSCBSAY(68,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime QTDE produto
	MSCBSAY(64,nHC,"Data Prod.","R","1","001,002") 								   		//Imprime Texto
	MSCBSAY(60,nHC,DTOC(dDataBase),"R","2","001,001") 									//Imprime data prod
	MSCBSAYBAR(58,57,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
	MSCBSAY(72,30,"Vedamotors","R","2","001,002")										//Imprime Texto
	//********************************************* ETIQUETA DOIS ***********************************************************
	MSCBSAY(40,nHC,"Descripcion","R","1","001,002") 		  						   		//Imprime Texto
	MSCBSAY(40,59,"Loc.","R","1","001,002") 											//Imprime Texto
	MSCBSAY(40,35,"FO Num.","R","1","001,002") 									   		//Imprime Texto
	MSCBSAY(40,54,cLoc,"R","2","001,001") 												//Imprime Localização Física
	MSCBSAY(40,25,mv_par02,"R","2","001,001") 											//Imprime Ordem de Produção
	MSCBSAY(35,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
	MSCBSAY(31,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
	MSCBSAY(21,nHC,cCODIGO,"R","3","001,002") 											//Imprime Código PRODUTO
	MSCBSAY(15,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
	MSCBSAY(11,nHC,"Data Prod.","R","1","001,002") 								   		//Imprime Texto
	MSCBSAY(07,nHC,DTOC(dDataBase),"R","2","001,001") 									//Imprime Texto
	MSCBSAYBAR(5,57,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 						//monta codigo de barras caixa
	MSCBSAY(19,30,"Vedamotors","R","2","001,002") 								   		//Imprime Texto
	//******************************************** FIM CLIENTE AMESUR ***********************************************************
	
ElseIf mv_par08 == '13' //************* INICIO CLIENTE PAVONI (34643-01) ****************************************************
	nHC := 66
	MSCBSAY(74,nHC,cDesc1,"R","2","001,001") 									   		//Imprime Descrição Português
	MSCBSAY(71,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
	MSCBSAY(63,nHC,cCODSB1,"R","3","001,002") 											//Imprime Código PRODUTO
	MSCBSAY(63,21,"Vedamotors","R","2","001,002") 										//Imprime Texto
	MSCBSAY(60,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime QTDE produto
	MSCBSAY(56,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
	MSCBSAY(52,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime data
	MSCBSAYBAR(49,48,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
	//****************************************** ETIQUETA DOIS **************************************************************
	MSCBSAY(31,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição Português
	MSCBSAY(28,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
	MSCBSAY(20,nHC,cCODSB1,"R","3","001,002") 						   					//Imprime Código PRODUTO
	MSCBSAY(20,21,"Vedamotors","R","2","001,002") 								   		//Imprime Texto
	MSCBSAY(17,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime QTDE
	MSCBSAY(13,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
	MSCBSAY(09,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime DATA
	MSCBSAYBAR(06,48,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
	//******************************************** FIM CLIENTE PAVONI ***********************************************************
	
ElseIf mv_par08 == '14'//****** CLIENTE CMP - MAREMOTO (26706/02) ***********************************************************
	//************************ IMPRESSORA ARGOX - ETIQUETA UM ***************************************************************
	nHC := 69
	MSCBSAY(78,nHC,"Descripcion del Producto","R","1","001,002") 					//Imprime Texto
	MSCBSAY(78,34,"Loc. "+cLoc,"R","1","001,002") 									//Imprime Localização Física
	MSCBSAY(75,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(72,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(63,nHC,AllTrim(cCODIGO),"R","3","001,002") 								//Imprime Código
	MSCBSAY(60,nHC,"Contenido: "+StrZero(Val(cQtdETQ),5)+" "+cUM+"  -   ARTICULOS PARA MOTOCICLETAS","R","1","001,002") //Imprime Texto
	MSCBSAY(57,nHC,"Dt Prod."+DTOC(dDataBase),"R","1","001,002")						//Imprime Texto
	MSCBSAY(57,40,"Num.O.F. "+mv_par02,"R","1","001,002") 							//Imprime Texto
	//MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 		//monta codigo de barras caixa
	MSCBSAY(54,nHC,"Importado por: MAYORISTAS DE REFACCIONES DE MOTO S A DE CV","R","1","001,002") //Imprime Texto
	MSCBSAY(51,nHC,"PARRAL # 2021 SAN JUAN DE OCOTAN","R","1","001,002") 			//Imprime Texto
	MSCBSAY(48,nHC,"ZAPOPAN - JALISCO - MEXICO","R","1","001,002") 					//Imprime Texto
	MSCBSAY(45,nHC,"Hecho en Brasil","R","1","001,002") 								//Imprime Texto
	MSCBSAY(45,45,"RFC: MRM030513PY4","R","1","001,002") 							//Imprime Texto
	//****************************************** ETIQUETA DOIS **************************************************************
	MSCBSAY(35,nHC,"Descripcion del Producto","R","1","001,002") 					//Imprime Texto
	MSCBSAY(35,34,"Loc. "+cLoc,"R","1","001,002") 									//Imprime Localização Física
	MSCBSAY(32,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(29,nHC,cDesc2,"R","2","001,001") 										//Imprime Descrição
	MSCBSAY(20,nHC,AllTrim(cCODIGO),"R","3","001,002")  								//Imprime Código
	MSCBSAY(17,nHC,"Contenido: "+StrZero(Val(cQtdETQ),5)+" "+cUM+"  -   ARTICULOS PARA MOTOCICLETAS","R","1","001,002") //Imprime Texto
	MSCBSAY(14,nHC,"Dt Prod."+DTOC(dDataBase),"R","1","001,002") 					//Imprime Texto
	MSCBSAY(14,40,"Num.O.F. "+mv_par02,"R","1","001,002") 							//Imprime Texto
	//MSCBSAYBAR(5,47,AllTrim(SB1->B1_CODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 		//monta codigo de barras caixa
	MSCBSAY(11,nHC,"Importado por: MAYORISTAS DE REFACCIONES DE MOTO S A DE CV","R","1","001,002") //Imprime Texto
	MSCBSAY(08,nHC,"PARRAL # 2021 SAN JUAN DE OCOTAN","R","1","001,002") 			//Imprime Texto
	MSCBSAY(05,nHC,"ZAPOPAN - JALISCO - MEXICO","R","1","001,002") 					//Imprime Texto
	MSCBSAY(02,nHC,"Hecho en Brasil","R","1","001,002") 								//Imprime Texto
	MSCBSAY(02,45,"RFC: MRM030513PY4","R","1","001,002") 							//Imprime Texto
	//************************************** FIM ETIQUETAS CMP - MAREMOTO *******************************************************
	
ElseIf mv_par08 > '05' .and. mv_par08 < '10' .and. mv_par08 > '13' .and. mv_par08 < '92' .and. mv_par08 < '93' .and. mv_par08 <> '20'
	msgbox ("Este modelo de etiqueta ainda não está habilitado.")
	return
	//ElseIf mv_par08 == '91'
	//************************************* 91 - INICIO VED-FILTROS *************************************************************
	//****************************************** FIM VED-FILTROS ****************************************************************
	
ElseIf (mv_par08 == '43')
	//****************************************** Início da impressão etiqueta  421753 - DISTRIBUIDORA OCHENTA Y SEIS S.A.  *******************
	If mv_par06 == 1 		
			//****** IMPRESSORA ARGOX ******************************************************************************************
			MSCBSAY(99,38,(cDesc1),"R","2","001,002") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(96,38,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(93,38,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(90,38,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(87,38,(cDesc5),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(84,38,(cDesc6),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO

			IF MV_PAR09==1
				MSCBSAYBAR(72,40,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,1,2,.F.) 				//monta codigo de barras caixa
			ELSEIF MV_PAR09==2
				MSCBSAYBAR(72,33,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,2,2,.F.) 			   		//monta codigo de barras caixa EA13
			ELSE
				MSCBSAYBAR(72,39,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
			ENDIF
			
			//*********************************************** ETIQUETA DOIS *************************************************
			
			MSCBSAY(66,38,(cDesc1),"R","2","001,002") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(63,38,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(60,38,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(57,38,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(54,38,(cDesc5),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(51,38,(cDesc6),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			
			IF MV_PAR09==1
				MSCBSAYBAR(37,40,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,1,2,.F.) 				//monta codigo de barras caixa
				
			ELSEIF MV_PAR09==2
				MSCBSAYBAR(37,33,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,2,2,.F.) 			   		//monta codigo de barras caixa EA13
			ELSE
				MSCBSAYBAR(37,39,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
			ENDIF		

			//*********************************************** ETIQUETA três *************************************************
			
			MSCBSAY(31,38,(cDesc1),"R","2","001,002") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(28,38,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(25,38,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(22,38,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(19,38,(cDesc5),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			MSCBSAY(16,38,(cDesc6),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
			
			IF MV_PAR09==1
				MSCBSAYBAR(02,40,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,1,2,.F.) 				//monta codigo de barras caixa
				
			ELSEIF MV_PAR09==2
				MSCBSAYBAR(02,33,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,2,2,.F.) 			   		//monta codigo de barras caixa EA13
			ELSE
				MSCBSAYBAR(02,39,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
			ENDIF
			*/
			EndIf
			//****************************************** Fim da impressão etiqueta 421753 - DISTRIBUIDORA OCHENTA Y SEIS S.A. *******************

		ElseIf (mv_par08 == '44')
			//****************************************** Início da impressão etiqueta  40904 -Afane S.A.  *******************
			If mv_par06 == 1
				//****** IMPRESSORA ARGOX ******************************************************************************************
				IF MV_PAR09==1
					MSCBSAYBAR(96,40,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,1,2,.F.) 				//monta codigo de barras caixa
				ELSEIF MV_PAR09==2
					MSCBSAYBAR(96,33,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,2,2,.F.) 			   		//monta codigo de barras caixa EA13
				ELSE
					MSCBSAYBAR(96,39,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
				ENDIF

				MSCBSAY(89,28,(cDesc1),"R","2","001,002") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(86,38,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(83,38,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(80,38,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(77,38,(cDesc5),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(74,38,(cDesc6),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO

				//*********************************************** ETIQUETA DOIS *************************************************

				IF MV_PAR09==1
					MSCBSAYBAR(61,40,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,1,2,.F.) 				//monta codigo de barras caixa

				ELSEIF MV_PAR09==2
					MSCBSAYBAR(61,33,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,2,2,.F.) 			   		//monta codigo de barras caixa EA13
				ELSE
					MSCBSAYBAR(61,39,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
				ENDIF

				MSCBSAY(54,28,(cDesc1),"R","2","001,002") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(51,38,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(49,38,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(46,38,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(43,38,(cDesc5),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(40,38,(cDesc6),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO

				//*********************************************** ETIQUETA três *************************************************

				IF MV_PAR09==1
					MSCBSAYBAR(26,40,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,1,2,.F.) 				//monta codigo de barras caixa

				ELSEIF MV_PAR09==2
					MSCBSAYBAR(26,33,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,2,2,.F.) 			   		//monta codigo de barras caixa EA13
				ELSE
					MSCBSAYBAR(26,39,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,6,2,.F.) 				//monta codigo de barras caixa
				ENDIF

				MSCBSAY(19,28,(cDesc1),"R","2","001,002") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(16,38,(cDesc2),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(13,38,(cDesc3),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(10,38,(cDesc4),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(07,38,(cDesc5),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO
				MSCBSAY(04,38,(cDesc6),"R","2","001,001") 		//Imprime Descrição CODIGO + DESCRICAO

			EndIf
			//****************************************** Fim da impressão etiqueta 40904 -Afane S.A. *******************

		ElseIf mv_par08 == '92'
			//************************************* 92 - INICIO VED-GUARNICAO ***********************************************************
			nHC := 38
			nLn := 03
			MSCBSAY(nLn+96,nHC,AllTrim(cCODSB1),"R","2","001,002") 							 		//Imprime Código
			if alltrim(upper(cMadein)) == 'CHINA' .or. alltrim(upper(cMadein)) == 'INDIA'
				MSCBSAY(nLn+99,18,"Made in " + cMadein,"R","0","001,002")						        	//Imprime Made in BraZil
				MSCBSAY(nLn+96,18,"By Athena","R","0","001,002")
			else
				MSCBSAY(nLn+96,18,"Made in " + cMadein,"R","1","001,002")						        	//Imprime Made in BraZil
			endif
			MSCBSAY(nLn+93,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+90,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+87,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
			MSCBSAY(nLn+84,nHC,cDescX,"R","2","001,001") 											//Imprime Aplicação 2
			MSCBSAY(nLn+81,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
			MSCBSAY(nLn+81,17,cLoc,"R","1","001,002") 												//Imprime LOCALIZACAO
			MSCBSAY(nLn+78,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
			MSCBSAY(nLn+78,18,"Fab: "+DTOC(dDataBase),"R","1","001,002")							//Imprime DATA

			IF MV_PAR09==1
				MSCBSAYBAR(nLn+69,nHC-4,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn+69,nHC-4,AllTrim(CCODBAR),"R","F",7,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 02 *****************************************************************

			MSCBSAY(nLn+62,nHC,AllTrim(cCODSB1),"R","2","001,002") 							 		//Imprime Código
			if alltrim(upper(cMadein)) == 'CHINA' .or. alltrim(upper(cMadein)) == 'INDIA'
				MSCBSAY(nLn+64,18,"Made in " + cMadein,"R","0","001,002")    			        	//Imprime Made in BraZil
				MSCBSAY(nLn+62,18,"By Athena","R","0","001,002")
			else
				MSCBSAY(nLn+62,18,"Made in " + cMadein,"R","1","001,002")				        	//Imprime Made in BraZil

			endif
			//MSCBSAY(nLn+61,18,"Made in " + cMadein,"R","1","001,002")				        		//Imprime Made in BraZil
			MSCBSAY(nLn+59,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+56,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+53,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
			MSCBSAY(nLn+50,nHC,cDescX,"R","2","001,001") 											//Imprime Aplicação 2
			MSCBSAY(nLn+47,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
			MSCBSAY(nLn+47,17,cLoc,"R","1","001,002") 												//Imprime LOCALIZACAO
			MSCBSAY(nLn+44,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
			MSCBSAY(nLn+44,18,"Fab: "+DTOC(dDataBase),"R","1","001,002")							//Imprime DATA
			IF MV_PAR09==1
				MSCBSAYBAR(nLn+35,nHC-4,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn+35,nHC-4,AllTrim(CCODBAR),"R","F",7,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 03 *****************************************************************
			MSCBSAY(nLn+26,nHC,AllTrim(cCODSB1),"R","2","001,002") 									//Imprime Código
			if alltrim(upper(cMadein)) == 'CHINA' .or. alltrim(upper(cMadein)) == 'INDIA'
				MSCBSAY(nLn+29,18,"Made in " + cMadein,"R","0","001,002")						        	//Imprime Made in BraZil
				MSCBSAY(nLn+26,18,"By Athena","R","0","001,002")
			else
				MSCBSAY(nLn+26,18,"Made in " + cMadein,"R","1","001,002")						        	//Imprime Made in BraZil

			endif
			//	MSCBSAY(nLn+26,18,"Made in " + cMadein,"R","1","001,002")						        	//Imprime Made in BraZil
			MSCBSAY(nLn+23,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+20,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+17,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
			MSCBSAY(nLn+14,nHC,cDescX,"R","2","001,001") 											//Imprime Aplicação 2
			MSCBSAY(nLn+11,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
			MSCBSAY(nLn+11,17,cLoc,"R","1","001,002") 												//Imprime LOCALIZACAO
			MSCBSAY(nLn+09,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
			MSCBSAY(nLn+09,18,"Fab: "+DTOC(dDataBase),"R","1","001,002")							//Imprime DATA
			IF MV_PAR09=1
				MSCBSAYBAR(nLn,nHC-4,AllTrim(CCODBAR),"R","E",7,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn,nHC-4,AllTrim(CCODBAR),"R","F",7,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//****************************************** FIM VED-GUARNICAO **************************************************************

		ElseIf mv_par08 == '40'
			//************************************* 40 - INICIO CHOHO ***********************************************************
			nHC := 38
			nLn := 03
			MSCBSAY(nLn+89,nHC,AllTrim(cCODSA7),"R","3","001,002") 							 		//Imprime Código
			IF MV_PAR09==1
				MSCBSAYBAR(nLn+69,nHC-6,AllTrim(cCODSA7),"R","E",10,.F.,.T.,,,3,1,.F.) 			   			//monta codigo de barras caixa CODBAR
			ELSE
				MSCBSAYBAR(nLn+71,nHC-6,AllTrim(cCODSA7),"R","E",10,.F.,.T.,,,3,1,.F.)			   			//monta codigo de barras caixa  EAN13
			ENDIF
			//********************************************* ETIQUETA 02 *****************************************************************

			MSCBSAY(nLn+55,nHC,AllTrim(cCODSA7),"R","3","001,002") 							 		//Imprime Código

			IF MV_PAR09==1
				MSCBSAYBAR(nLn+35,nHC-6,AllTrim(cCODSA7),"R","E",10,.F.,.T.,,,3,1,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn+35,nHC-6,AllTrim(cCODSA7),"R","E",10,.F.,.T.,,,3,1,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 03 *****************************************************************
			MSCBSAY(nLn+20,nHC,AllTrim(cCODSA7),"R","3","001,002") 									//Imprime Código
			IF MV_PAR09=1
				MSCBSAYBAR(nLn,nHC-6,AllTrim(cCODSA7),"R","E",10,.F.,.T.,,,3,1,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn,nHC-6,AllTrim(cCODSA7),"R","E",10,.F.,.T.,,,3,1,.F.)  			   			//monta codigo de barras caixa
			ENDIF
			//****************************************** FIM CHOHO **************************************************************

		ElseIf mv_par08 == '87' //// Rotary apenas codigo de barras e codigo do produto
			//************************************* 92 - INICIO VED-GUARNICAO ***********************************************************
			nHC := 38
			nLn := 03

			MSCBSAYBAR(10,2,AllTrim(CCODBAR),"N","MB05",8,.F.,.T.,,,3,2,.F.)		//monta codigo de barras caixa
			MSCBSAY(20,15,AllTrim(cCODSB1),"N","2","001,002") 					 		//Imprime Código

			//********************************************* ETIQUETA 02 *****************************************************************

			MSCBSAYBAR(50,2,AllTrim(CCODBAR),"N","MB05",8,.F.,.T.,,,3,2,.F.)		//monta codigo de barras caixa
			MSCBSAY(60,15,AllTrim(cCODSB1),"N","2","001,002") 					 		//Imprime Código

		ElseIf mv_par08 == '85' //// SKF apenas codigo de barras e codigo do produto
			//************************************* 85 - INICIO SKF ***********************************************************
			nHC := 38
			nLn := 03

			//MSCBGRAFIC(86,01,'lgptsl')

			MSCBSAY(98,75,AllTrim(SA7->A7_CODCLI/*cCODSA7*/),"R","2","001,002")
			MSCBSAY(92,75,AllTrim(SA7->A7_DESCCLI/*cValSA7*/),"R","2","001,002")
			MSCBSAYBAR(58,77,AllTrim(SA7->A7_CODCLI),"R","E",08,.F.,.T.,,"",3,3,.F.)

			//********************************************* ETIQUETA 02 *****************************************************************
			//MSCBGRAFIC(33,01,'lgptsl')

			MSCBSAY(45,75,AllTrim(SA7->A7_CODCLI/*cCODSA7*/),"R","2","001,002")
			MSCBSAY(39,75,AllTrim(SA7->A7_DESCCLI/*cValSA7*/),"R","2","001,002")
			MSCBSAYBAR(05,77,AllTrim(SA7->A7_CODCLI),"R","E",08,.F.,.T.,,"",3,3,.F.)

		ElseIf mv_par08 == '86' //// Athena USA apenas codigo de barras e codigo do produto
			//************************************* 86 - INICIO Athena USA ***********************************************************
			nHC := 38
			nLn := 03

			MSCBGRAFIC(86,01,'lgptsl')

			MSCBSAY(98,75,AllTrim(SA7->A7_CODCLI/*cCODSA7*/),"R","2","001,002")
			MSCBSAY(92,75,AllTrim(SA7->A7_DESCCLI/*cValSA7*/),"R","2","001,002")
			MSCBSAYBAR(58,77,AllTrim(SA7->A7_CODCLI),"R","E",08,.F.,.T.,,"",3,3,.F.)

			//********************************************* ETIQUETA 02 *****************************************************************
			MSCBGRAFIC(33,01,'lgptsl')

			MSCBSAY(45,75,AllTrim(SA7->A7_CODCLI/*cCODSA7*/),"R","2","001,002")
			MSCBSAY(39,75,AllTrim(SA7->A7_DESCCLI/*cValSA7*/),"R","2","001,002")
			MSCBSAYBAR(05,77,AllTrim(SA7->A7_CODCLI),"R","E",08,.F.,.T.,,"",3,3,.F.)

		ElseIf mv_par08 == '89'
			//************************************* 89 - INICIO VED-GUARNICAO -CHINA ***********************************************************
			nHC := 38
			nLn := 03
			MSCBSAY(nLn+96,nHC,AllTrim(cCODSB1),"R","2","001,002") 							 		//Imprime Código
			MSCBSAY(nLn+98,15,"Made in","R","1","001,002")						        	//Imprime Made in BraZil
			MSCBSAY(nLn+95,15,cMadein,"R","1","001,002")						        	//Imprime Made in BraZil
			MSCBSAY(nLn+93,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+90,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+87,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
			MSCBSAY(nLn+83,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
			MSCBSAY(nLn+83,17,cLoc,"R","1","001,002") 												//Imprime LOCALIZACAO
			MSCBSAY(nLn+80,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
			MSCBSAY(nLn+80,18,"Fab: "+DTOC(dDataBase),"R","1","001,002")							//Imprime DATA

			IF MV_PAR09==1
				MSCBSAYBAR(nLn+70,nHC-4,AllTrim(CCODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn+70,nHC-4,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 02 *****************************************************************

			MSCBSAY(nLn+61,nHC,AllTrim(cCODSB1),"R","2","001,002") 							 		//Imprime Código
			MSCBSAY(nLn+63,15,"Made in","R","1","001,002")				        	            	//Imprime Made in BraZil
			MSCBSAY(nLn+60,15,cMadein,"R","1","001,002")	        			        		//Imprime Made in BraZil
			MSCBSAY(nLn+58,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+55,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+52,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
			MSCBSAY(nLn+48,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
			MSCBSAY(nLn+48,15,cLoc,"R","1","001,002") 												//Imprime LOCALIZACAO
			MSCBSAY(nLn+45,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
			MSCBSAY(nLn+45,18,"Fab: "+DTOC(dDataBase),"R","1","001,002")							//Imprime DATA
			IF MV_PAR09==1
				MSCBSAYBAR(nLn+35,nHC-4,AllTrim(CCODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn+35,nHC-4,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 03 *****************************************************************
			MSCBSAY(nLn+26,nHC,AllTrim(cCODSB1),"R","2","001,002") 									//Imprime Código
			MSCBSAY(nLn+28,15,"Made in","R","1","001,002")		            				      	//Imprime Made in BraZil
			MSCBSAY(nLn+25,15,cMadein,"R","1","001,002")				        		       	//Imprime Made in BraZil
			MSCBSAY(nLn+23,nHC,cDesc1,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+20,nHC,cDesc2,"R","2","001,001") 											//Imprime Descrição
			MSCBSAY(nLn+17,nHC,cDesc4,"R","2","001,001") 											//Imprime Aplicação
			MSCBSAY(nLn+13,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
			MSCBSAY(nLn+13,17,cLoc,"R","1","001,002") 												//Imprime LOCALIZACAO
			MSCBSAY(nLn+10,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Texto
			MSCBSAY(nLn+10,18,"Fab: "+DTOC(dDataBase),"R","1","001,002")							//Imprime DATA
			IF MV_PAR09=1
				MSCBSAYBAR(nLn,nHC-4,AllTrim(CCODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(nLn,nHC-4,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,3,2,.F.) 			   			//monta codigo de barras caixa
			ENDIF
			//****************************************** FIM VED-GUARNICAO CHINA **************************************************************




		ElseIf mv_par08 == '93'
			//************************************* 93 - INICIO VED-MOTOSSERA ***********************************************************
			MSCBSAY(20,59,AllTrim(cCODSB1),"R","2","001,002") 										//Imprime Código
			MSCBSAY(16,59,cDesc1,"R","2","001,001") 												//Imprime Descrição
			MSCBSAY(22,25,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 				//Imprime Texto
			MSCBSAY(19,25,"Fab: "+DTOC(dDataBase),"R","1","001,002") 								//Imprime DATA
			MSCBSAY(05,25,"Made In " + cMadein,"R","1","001,002") 										//Imprime Texto
			IF MV_PAR09=1
				MSCBSAYBAR(05,59,AllTrim(CCODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) 							//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(05,59,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,3,2,.F.) 							//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 02 *****************************************************************
			MSCBSAY(46,59,AllTrim(cCODSB1),"R","2","001,002") 							  			//Imprime Código
			MSCBSAY(42,59,cDesc1,"R","2","001,001") 												//Imprime Descrição
			MSCBSAY(48,25,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 				//Imprime Texto
			MSCBSAY(45,25,"Fab: "+DTOC(dDataBase),"R","1","001,002") 								//Imprime DATA
			MSCBSAY(31,25,"Made In " + cMadein,"R","1","001,002") 										//Imprime Texto
			IF MV_PAR09=1
				MSCBSAYBAR(31,59,AllTrim(CCODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) 		   					//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(31,59,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,3,2,.F.) 		   					//monta codigo de barras caixa
			ENDIF
			//********************************************* ETIQUETA 03 *****************************************************************
			MSCBSAY(71,59,AllTrim(cCODSB1),"R","2","001,002") 							 			//Imprime Código
			MSCBSAY(67,59,cDesc1,"R","2","001,001") 												//Imprime Descrição
			MSCBSAY(73,25,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 				//Imprime Texto
			MSCBSAY(70,25,"Fab: "+DTOC(dDataBase),"R","1","001,002") 								//Imprime DATA
			MSCBSAY(56,25,"Made In " + cMadein,"R","1","001,002") 										//Imprime Texto
			IF MV_PAR09=1
				MSCBSAYBAR(56,59,AllTrim(CCODBAR),"R","E",8,.F.,.T.,,,3,2,.F.) 		  					//monta codigo de barras caixa
			ELSE
				MSCBSAYBAR(56,59,AllTrim(CCODBAR),"R","F",8,.F.,.T.,,,3,2,.F.) 		  					//monta codigo de barras caixa
			ENDIF
			//****************************************** FIM VED-MOTOSSERRA *************************************************************

		ElseIf mv_par08 = '99' .or. mv_par08 = '22'    /// Alterado por Fabricio em 05/10
			//**************************** 99 - INICIO DIVERSAS (SEM ) ***********************************************************
			If mv_par06 == 1 //********** IMPRESSORA ARGOX - ETIQUETA UM ************************************************************
				MSCBSAY(02,00,cDesc1,"N","C","001,001")			   									//Imprime descricao
				MSCBSAY(02,07,cDesc2,"N","C","001,001")												//Imprime descricao
				MSCBSAY(02,17,cDesc3,"N","C","001,001")												//Imprime descricao
				MSCBSAY(02,11,cDesc4,"N","C","001,001")			   									//Imprime descricao
				MSCBSAY(02,15,cDesc5,"N","C","001,001")			   									//Imprime descricao
				MSCBSAY(02,42,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+ " " +cUM,"N","B","001,002") 			//Imprime Texto
				MSCBSAY(02,45,cLoc,"N","B","001,002") 												//Imprime Localização Física
				MSCBSAY(02,48,"OP: "+mv_par02,"N","B","001,002") 									//Imprime Texto
				MSCBSAY(02,52,"Fab: "+DTOC(dDataBase),"N","B","001,002") 							//Imprime Texto
				MSCBSAY(02,30,AllTrim(cCODSB1),"N","V","001,002") 									//Imprime codigo produto
				IF MV_PAR09==1
					MSCBSAYBAR(29,45,AllTrim(CCODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) 					//monta codigo de barras caixa
				ELSE
					MSCBSAYBAR(29,45,AllTrim(CCODBAR),"N","E",15,.F.,.T.,,,2,1.5,.F.) 					//monta codigo de barras caixa
				ENDIF
			Else //************************************* IMPRESSORA ZEBRA ***********************************************************
				If mv_par07 == 1 //************* ETIQUETAS ROTAÇÃO NORMAL ***********************************************************
			/*
			MSCBSAY(02,03,cDesc1,"N","C","001,001") 										//Imprime descricao
			MSCBSAY(02,07,cDesc2,"N","C","001,001") 										//Imprime descricao
			MSCBSAY(02,11,cDesc3,"N","C","001,001") 										//Imprime descricao
			MSCBSAY(02,15,cDesc4,"N","C","001,001") 										//Imprime descricao
			MSCBSAY(02,20,AllTrim(cCODSB1),"N","V","001,002") 								//Imprime codigo produto
			MSCBSAYBAR(33,33,AllTrim(CCODBAR),"N","C",15,.F.,.T.,,,2,1.5,.F.) 				//monta codigo de barras caixa
			MSCBSAY(02,34,"Qtd: "+StrZero(Val(mv_par03),5)+ " " +cUM,"N","C","001,001") 	//Imprime Texto
			MSCBSAY(02,38,cLoc,"N","C","001,001") 											//Imprime Ordem de Produção
			MSCBSAY(02,42,"OP: "+mv_par02,"N","C","001,001") 								//Imprime Ordem de Produção
			MSCBSAY(02,46,"Fab: "+DTOC(dDataBase),"N","B","001,002")						//Imprime Texto
			*/

			/* ALTERADO POR JONATAN POTRIKUS NO DIA 24/11/2017 */
					IF mv_par04 == 5
						MSCBSAY(00,00,cDesc1,"N","D","001,002") 										//Imprime Descrição Português
						MSCBSAY(00,03,cDesc2,"N","D","001,002") 										//Imprime Descrição Espanhol
						MSCBSAY(00,06,cDesc3,"N","D","001,002") 										//Imprime Descrição Inglês
						MSCBSAY(00,09,cDesc4,"N","D","001,002")
						MSCBSAY(00,12,cDescx,"N","D","001,002")
					ELSEIF mv_par04 == 6
						MSCBSAY(00,00,cDesc1,"N","D","001,002") 										//Imprime Descrição Português
						MSCBSAY(00,03,cDesc2,"N","D","001,002") 										//Imprime Descrição Espanhol
						//MSCBSAY(00,06,cDesc3,"N","D","001,002") 										//Imprime Descrição Inglês
						MSCBSAY(00,09,cDesc4,"N","D","001,002")
						MSCBSAY(00,12,cDescx,"N","D","001,002")
					ELSE
						DO CASE
						CASE mv_par04 == 1
							MSCBSAY(00,00,cDesc3,"N","F","001,002")
						CASE mv_par04 == 2
							MSCBSAY(00,00,cDesc2,"N","F","001,002")
						CASE mv_par04 == 3
							MSCBSAY(00,00,cDesc5,"N","F","001,002")
						CASE mv_par04 == 4
							MSCBSAY(00,00,cDesc1,"N","F","001,002")
						ENDCASE
						MSCBSAY(00,04,cDesc4,"N","F","001,002")                                         //Imprime aplicação 01
						MSCBSAY(00,09,cDescX,"N","F","001,002")  										//Imprime aplicação 02

					ENDIF

					MSCBSAY(00,15,AllTrim(cCODIGO),"N","0","080,065") 											//Imprime Código

					If mv_par08 <> '22'
						MSCBSAY(57,26,"Vedamotors","N","F","001,002") 											//Imprime Texto
						MSCBSAY(56,30,"Made in " + cMadein,"N","C","001,002") 									//Imprime Texto
					Endif

					MSCBSAY(00,31,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"N","F","001,002") 					//Imprime Quantidade
					MSCBSAY(00,36,cLoc,"N","D","001,002") 														//Imprime Texto
					MSCBSAY(00,40,"OP: "+mv_par02,"N","D","001,002") 						   					//Imprime OP
					MSCBSAY(00,44,"Fab: "+ALLTRIM(DTOC(dDataBase)),"N","D","001,002") 				   	   		//Imprime Data
					//MSCBSAY(00,48,'Para a aplicacao consultar as orientacoes tecnicas',"N","D","001,002") 				   	   		//Imprime Data INSTRUÇAO MONTAGEM
					//MSCBSAY(00,50,'no manual do fabricante do veiculo/equipamento.',"N","D","001,002") 				   	   		//Imprime Data INSTRUÇAO MONTAGEM
					IF MV_PAR09==1
						MSCBSAYBAR(38,34,AllTrim(CCODBAR),"N","C",07,.F.,.T.,,,2,1.5,.F.) 			   			//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(38,34,AllTrim(CCODBAR),"N","E",10,.F.,.T.,,,3,2.5,.F.)
					ENDIF


				ElseIf  mv_par07 == 2//************************* ETIQUETAS ROTACIONADAS *************************************************************


			/* ALTERADO POR JONATAN POTRIKUS NO DIA 24/11/2017 */
					IF mv_par04 == 5
						MSCBSAY(00,52,cDesc1,"I","D","001,002") 										//Imprime Descrição Português
						MSCBSAY(00,49,cDesc2,"I","D","001,002") 										//Imprime Descrição Espanhol
						MSCBSAY(00,46,cDesc3,"I","D","001,002") 										//Imprime Descrição Inglês
						MSCBSAY(00,43,cDesc4,"I","D","001,002") 										//Imprime Aplicação
						MSCBSAY(00,40,cDescX,"I","D","001,002") 										//Imprime Aplicação 02
					ELSEIF mv_par04 == 6
						MSCBSAY(00,52,cDesc1,"I","D","001,002") 										//Imprime Descrição Português
						MSCBSAY(00,49,cDesc2,"I","D","001,002") 										//Imprime Descrição Espanhol
						//MSCBSAY(00,46,cDesc3,"I","D","001,002") 										//Imprime Descrição Inglês
						MSCBSAY(00,43,cDesc4,"I","D","001,002") 										//Imprime Aplicação
						MSCBSAY(00,40,cDescX,"I","D","001,002") 										//Imprime Aplicação 02
					ELSE
						DO CASE
						CASE mv_par04 == 1
							MSCBSAY(00,53,cDesc3,"I","F","001,002") 								//Imprime Descrição Inglês
						CASE mv_par04 == 2
							MSCBSAY(00,53,cDesc2,"I","F","001,002") 								//Imprime Descrição Espanhol
						CASE mv_par04 == 3
							MSCBSAY(00,53,cDesc5,"I","F","001,002") 								//Imprime Descrição Italiano
						CASE mv_par04 == 4
							MSCBSAY(00,53,cDesc1,"I","F","001,002") 								//Imprime Descrição Português
						ENDCASE
						MSCBSAY(00,46,cDesc4,"I","F","001,002") 										//Imprime Aplicação
						MSCBSAY(00,40,cDescX,"I","F","001,002") 										//Imprime Aplicação 02
					END IF

					MSCBSAY(20,26,AllTrim(cCODIGO),"I","0","080,065") 									//Imprime Código
					If mv_par08 <> '22'
						MSCBSAY(08,24,"Vedamotors","I","F","001,002") 									//Imprime Texto
						MSCBSAY(10,20,"Made in " + cMadein,"I","D","001,002") 								//Imprime Texto
					Endif
					MSCBSAY(60,16,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"I","F","001,002") 			//Imprime Quantidade
					MSCBSAY(60,12,cLoc,"I","D","001,002") 												//Imprime Texto
					IF !Empty(mv_par02)
						MSCBSAY(60,08,"OP: "+mv_par02,"I","D","001,002") 						   		//Imprime OP
						MSCBSAY(60,04,"Fab: "+ALLTRIM(DTOC(dDataBase)),"I","D","001,002") 				//Imprime Data  //Alterado por Thagor 01/03/2013
						//MSCBSAY(00,02,'Para a aplicacao consultar as orientacoes tecnicas',"I","D","001,002") 				//Imprime Data  INSTRUÇÃO MONTAGEM
						//MSCBSAY(00,00,'no manual do fabricante do veiculo/equipamento.',"I","D","001,002") 				//Imprime Data  INSTRUÇÃO MONTAGEM
					ELSE
						MSCBSAY(60,04,"Fab: "+ALLTRIM(DTOC(dDataBase)),"I","D","001,002") 					//Imprime Data
					ENDIF

					IF MV_PAR09==1
						MSCBSAYBAR(00,08,AllTrim(CCODBAR),"I","C",07,.F.,.T.,,,2,1.5,.F.) 			   		//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(00,08,AllTrim(CCODBAR),"I","E",10,.F.,.T.,,,3,2.5,.F.) 			   		//monta codigo de barras EAN
					ENDIF
			/*			MSCBSAY(00,15,cGEN01,"I","B","001,001")
			MSCBSAY(00,12,cGEN02,"I","B","001,001")
			MSCBSAY(00,09,cGEN03,"I","B","001,001")
			MSCBSAY(00,06,cGEN04,"I","B","001,001")
			MSCBSAY(00,03,cGEN05,"I","B","001,001")
			MSCBSAY(00,00,cGEN06,"I","B","001,001")DESABILITADO POR LUCIANA EM 11/10/12*/
			
			/* DESABILITADO EM 24/11/2017 POR JONATAN POTRIKUS
			MSCBSAY(00,15,cGEN01,"I","B","001,001")
			MSCBSAY(00,12,cGEN02,"I","B","001,001")
			MSCBSAY(00,09,cGEN03,"I","B","001,001")
			MSCBSAY(00,06,cGEN04,"I","B","001,001")
			MSCBSAY(00,03,cGEN05,"I","B","001,001")
			MSCBSAY(00,00,cGEN06,"I","B","001,001")
			*/

					//EndIf

				ElseIf  mv_par07 == 3//************************* ETIQUETAS RETRATO *************************************************************


					IF mv_par04 == 5
						MSCBSAY(62,10,cDesc1,"R","C","001,002") 										//Imprime Descrição Português
						MSCBSAY(59,10,cDesc2,"R","D","001,002") 										//Imprime Descrição Espanhol
						MSCBSAY(56,10,cDesc3,"R","D","001,002") 										//Imprime Descrição Inglês
						MSCBSAY(53,10,cDesc4,"R","D","001,002") 										//Imprime Aplicação
						MSCBSAY(50,10,cDescX,"R","D","001,002") 										//Imprime Aplicação 02
					ELSEIF mv_par04 == 6
						MSCBSAY(62,10,cDesc1,"R","D","001,002") 										//Imprime Descrição Português
						MSCBSAY(59,10,cDesc2,"R","D","001,002") 										//Imprime Descrição Espanhol
						MSCBSAY(53,10,cDesc4,"R","D","001,002") 										//Imprime Aplicação
						MSCBSAY(50,10,cDescX,"R","D","001,002") 										//Imprime Aplicação 02
					ELSE
						DO CASE
						CASE mv_par04 == 1
							MSCBSAY(63,10,cDesc3,"R","F","001,002") 								//Imprime Descrição Inglês
						CASE mv_par04 == 2
							MSCBSAY(63,10,cDesc2,"R","F","001,002") 								//Imprime Descrição Espanhol
						CASE mv_par04 == 3
							MSCBSAY(63,10,cDesc5,"R","F","001,002") 								//Imprime Descrição Italiano
						CASE mv_par04 == 4
							MSCBSAY(63,10,cDesc1,"R","F","001,002") 								//Imprime Descrição Português
						ENDCASE
						MSCBSAY(56,10,cDesc4,"R","F","001,002") 										//Imprime Aplicação
						MSCBSAY(50,10,cDescX,"R","F","001,002") 										//Imprime Aplicação 02
					END IF

					MSCBSAY(36,20,AllTrim(cCODIGO),"R","0","080,065") 									//Imprime Código
					If mv_par08 <> '22'
						MSCBSAY(34,08,"Vedamotors","R","F","001,002") 									//Imprime Texto
						MSCBSAY(30,10,"Made in " + cMadein,"R","D","001,002") 								//Imprime Texto
					Endif
					MSCBSAY(26,60,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","F","001,002") 			//Imprime Quantidade
					MSCBSAY(22,60,cLoc,"R","D","001,002") 												//Imprime Texto
					IF !Empty(mv_par02)
						MSCBSAY(18,60,"OP: "+mv_par02,"R","D","001,002") 						   		//Imprime OP
						MSCBSAY(14,60,"Fab: "+ALLTRIM(DTOC(dDataBase)),"R","D","001,002") 				//Imprime Data  //Alterado por Thagor 01/03/2013
						//MSCBSAY(00,02,'Para a aplicacao consultar as orientacoes tecnicas',"I","D","001,002") 				//Imprime Data  INSTRUÇÃO MONTAGEM
						//MSCBSAY(00,00,'no manual do fabricante do veiculo/equipamento.',"I","D","001,002") 				//Imprime Data  INSTRUÇÃO MONTAGEM
					ELSE
						MSCBSAY(14,60,"Fab: "+ALLTRIM(DTOC(dDataBase)),"R","D","001,002") 					//Imprime Data
					ENDIF

					IF MV_PAR09==1
						MSCBSAYBAR(18,10,AllTrim(CCODBAR),"R","C",07,.F.,.T.,,,2,1.5,.F.) 			   		//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(18,10,AllTrim(CCODBAR),"R","E",10,.F.,.T.,,,3,2.5,.F.) 			   		//monta codigo de barras EAN
					ENDIF

				ElseIf  mv_par07 == 4//************************* ETIQUETAS RETRATO ROTACIONADO *************************************************************


					IF mv_par04 == 5
						MSCBSAY(02,10,cDesc1,"B","C","001,002") 										//Imprime Descrição Português
						MSCBSAY(05,10,cDesc2,"B","D","001,002") 										//Imprime Descrição Espanhol
						MSCBSAY(08,10,cDesc3,"B","D","001,002") 										//Imprime Descrição Inglês
						MSCBSAY(11,10,cDesc4,"B","D","001,002") 										//Imprime Aplicação
						MSCBSAY(14,10,cDescX,"B","D","001,002") 										//Imprime Aplicação 02
					ELSEIF mv_par04 == 6
						MSCBSAY(02,10,cDesc1,"B","D","001,002") 										//Imprime Descrição Português
						MSCBSAY(05,10,cDesc2,"B","D","001,002") 										//Imprime Descrição Espanhol
						MSCBSAY(11,10,cDesc4,"B","D","001,002") 										//Imprime Aplicação
						MSCBSAY(14,10,cDescX,"B","D","001,002") 										//Imprime Aplicação 02
					ELSE
						DO CASE
						CASE mv_par04 == 1
							MSCBSAY(02,10,cDesc3,"B","F","001,002") 								//Imprime Descrição Inglês
						CASE mv_par04 == 2
							MSCBSAY(02,10,cDesc2,"B","F","001,002") 								//Imprime Descrição Espanhol
						CASE mv_par04 == 3
							MSCBSAY(02,10,cDesc5,"B","F","001,002") 								//Imprime Descrição Italiano
						CASE mv_par04 == 4
							MSCBSAY(02,10,cDesc1,"B","F","001,002") 								//Imprime Descrição Português
						ENDCASE
						MSCBSAY(05,10,cDesc4,"B","F","001,002") 										//Imprime Aplicação
						MSCBSAY(08,10,cDescX,"B","F","001,002") 										//Imprime Aplicação 02
					END IF

					MSCBSAY(19,20,AllTrim(cCODIGO),"B","0","080,065") 									//Imprime Código
					If mv_par08 <> '22'
						MSCBSAY(30,10,"Vedamotors","B","F","001,002") 									//Imprime Texto
						MSCBSAY(34,10,"Made in " + cMadein,"B","D","001,002") 								//Imprime Texto
					Endif
					MSCBSAY(38,64,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"B","F","001,002") 			//Imprime Quantidade
					MSCBSAY(44,64,cLoc,"B","D","001,002") 												//Imprime Texto
					IF !Empty(mv_par02)
						MSCBSAY(48,64,"OP: "+mv_par02,"B","D","001,002") 						   		//Imprime OP
						MSCBSAY(52,64,"Fab: "+ALLTRIM(DTOC(dDataBase)),"B","D","001,002") 				//Imprime Data  //Alterado por Thagor 01/03/2013
						//MSCBSAY(00,02,'Para a aplicacao consultar as orientacoes tecnicas',"I","D","001,002") 				//Imprime Data  INSTRUÇÃO MONTAGEM
						//MSCBSAY(00,00,'no manual do fabricante do veiculo/equipamento.',"I","D","001,002") 				//Imprime Data  INSTRUÇÃO MONTAGEM
					ELSE
						MSCBSAY(52,64,"Fab: "+ALLTRIM(DTOC(dDataBase)),"B","D","001,002") 					//Imprime Data
					ENDIF

					IF MV_PAR09==1
						MSCBSAYBAR(40,8,AllTrim(CCODBAR),"B","C",07,.F.,.T.,,,2,1.5,.F.) 			   		//monta codigo de barras caixa
					ELSE
						MSCBSAYBAR(40,8,AllTrim(CCODBAR),"B","E",10,.F.,.T.,,,3,2.5,.F.) 			   		//monta codigo de barras EAN
					ENDIF

				EndIf

			Endif

//ElseIf mv_par08 = '42'    
			//**************************** 42 - Etiqueta Stihl ***********************************************************

			//****************************************** FIM Etiqueta Stihl *****************************************************

	/* Sensus Tecnologia - Crele Cristina - Novo Cliente Athena */
		ElseIf mv_par08 == '20'
			If mv_par04 == 5  //************** ETIQUETA UM - GRANDE (NORMAL) *********************************************************
				nHC := 78
				MSCBSAY(97,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Italiano 01
				MSCBSAY(93,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Italiano 02
				MSCBSAY(89,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(85,nHC,cDescX,"R","1","001,002") 										//Imprime Aplicação 02
				MSCBSAY(78,40,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX

				MSCBSAY(78,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
				MSCBSAY(75,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Quantidade
				MSCBSAY(72,nHC,cLoc,"R","1","001,002") 												//Imprime Texto
				MSCBSAY(69,nHC,"THAGOR: "+mv_par02,"R","1","001,002") 						   			//Imprime OP
				MSCBSAY(78,020,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
				IF MV_PAR09==1
					MSCBSAYBAR(68,59,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
				ELSE
					MSCBSAYBAR(68,59,AllTrim(CCODBAR),"R","F",07,.F.,.T.,,,3,2,.F.) 			   		//monta codigo de barras caixa
				Endif

				MSCBSAY(66,nHC,cGEN01,"R","1","001,001")
				MSCBSAY(64,nHC,cGEN02,"R","1","001,001")
				MSCBSAY(62,nHC,cGEN03,"R","1","001,001")
				MSCBSAY(60,nHC,cGEN04,"R","1","001,001")
				MSCBSAY(58,nHC,cGEN05,"R","1","001,001")
				MSCBSAY(56,nHC,cGEN06,"R","1","001,001")

				//*********************************************** ETIQUETA DOIS *****************************************************
				MSCBSAY(44,nHC,cDesc1,"R","1","001,002") 										//Imprime Descrição Italiano 01
				MSCBSAY(40,nHC,cDesc2,"R","1","001,002") 										//Imprime Descrição Italiano 02
				MSCBSAY(36,nHC,cDesc4,"R","1","001,002") 										//Imprime Aplicação
				MSCBSAY(32,nHC,cDescX,"R","1","001,002")										//Imprime Aplicação 02
				MSCBSAY(27,40,"Made in " + cMadein,"R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX

				MSCBSAY(25,nHC,AllTrim(cCODIGO),"R","3","001,002") 									//Imprime Código
				MSCBSAY(22,nHC,"Qtd: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 			//Imprime Quantidade
				MSCBSAY(19,nHC,cLoc,"R","1","001,002") 												//Imprime Texto
				MSCBSAY(16,nHC,"OP: "+mv_par02,"R","1","001,002") 									//Imprime OP
				MSCBSAY(25,020,"Fab: "+DTOC(dDataBase),"R","1","001,002") 							//Imprime Data
				IF MV_PAR09==1
					MSCBSAYBAR(15,59,AllTrim(CCODBAR),"R","E",07,.F.,.T.,,,3,2,.F.) 					//monta codigo de barras caixa
				ELSE
					MSCBSAYBAR(15,59,AllTrim(CCODBAR),"R","F",07,.F.,.T.,,,3,2,.F.) 					//monta codigo de barras caixa
				ENDIF

				MSCBSAY(13,nHC,cGEN01,"R","1","001,001")
				MSCBSAY(11,nHC,cGEN02,"R","1","001,001")
				MSCBSAY(09,nHC,cGEN03,"R","1","001,001")
				MSCBSAY(07,nHC,cGEN04,"R","1","001,001")
				MSCBSAY(05,nHC,cGEN05,"R","1","001,001")
				MSCBSAY(03,nHC,cGEN06,"R","1","001,001")

			Else//********************************** ETIQUETAS ESPECIAIS (NORMAL THAGOR) *************************************************
				nHC := 78
				MSCBSAY(99,77,"ATHENA SPA","R","1","001,002") 								//Imprime Texto
				MSCBSAY(96,77,"Via delle Albere 13","R","1","001,002") 					//Imprime Texto
				MSCBSAY(93,77,"Alonte (VI) - ITALY ","R","1","001,002") 					//Imprime Texto
				MSCBSAY(89,77,cDesc5,"R","2","001,001") 										//Imprime Descrição Italiano 01
				//  MSCBSAY(86,77,cDesc4,"R","2","001,001") 										//Imprime Aplicação
				MSCBSAY(95,25,"Made in Brazil","R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
				MSCBSAY(73,76,"MOTORDICHTSATZ","R","1","001,002") 								//Imprime Texto
				MSCBSAY(70,76,"POCHETTE COMPLETE","R","1","001,002") 							//Imprime Texto
				MSCBSAY(67,76,"KIT COMPLETO","R","1","001,002") 								//Imprime Texto
				MSCBSAY(64,76,"COMPLET KIT","R","1","001,002") 								//Imprime Texto
				MSCBSAY(61,76,"SERIE MOTORE","R","1","001,002") 								//Imprime Texto
				MSCBSAY(58,76,"COMPLET KIT","R","1","001,002") 								//Imprime Texto
				MSCBSAY(99,03,"Suitable for","I","1","001,002") 								//Imprime Texto
				MSCBSAY(78,76,cCODIGO,"R","3","001,002") 											//Imprime Código PRODUTO
				MSCBSAY(76,35,"Pcs. N: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 		//Imprime QTDE produto
				//	MSCBSAY(57,nHC,cLoc,"R","1","001,002") 												//Imprime localização física
				MSCBSAY(99,30,"Num. Lotto: "+mv_par02,"R","1","001,002") 							//Imprime Ordem de Produção
				//  MSCBSAY(50,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   			//Imprime Data

				IF MV_PAR09==1
					MSCBSAYBAR(60,45,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
				ELSEIF MV_PAR09 == 2
					MSCBSAYBAR(60,45,AllTrim(CCODBAR),"R","F",13,.F.,.T.,,,4,3,.F.) 					//Imprime codigo de barras
				ELSEIF MV_PAR09 == 3
					MSCBSAYBAR(60,45,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,4,3,.F.) 					//Imprime codigo de barras
				ENDIF

				//****************************************** ETIQUETA DOIS **********************************************************
				MSCBSAY(48,77,"ATHENA SPA","R","1","001,002") 								//Imprime Texto
				MSCBSAY(45,77,"Via delle Albere 13","R","1","001,002") 					//Imprime Texto
				MSCBSAY(42,77,"Alonte (VI) - ITALY ","R","1","001,002") 					//Imprime Texto
				MSCBSAY(37,77,cDesc5,"R","2","001,001") 										//Imprime Descrição Italiano 01
				//	MSCBSAY(33,77,cDesc4,"R","2","001,001") 										//Imprime Aplicação
				//  MSCBSAY(72,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
				MSCBSAY(44,25,"Made in Brazil","R","1","001,002") 								//Imprime Texto // ALTERADO THAGOR 04-03-2013 CENTAURO ARGOX
				MSCBSAY(20,76,"MOTORDICHTSATZ","R","1","001,002") 								//Imprime Texto
				MSCBSAY(17,76,"POCHETTE COMPLETE","R","1","001,002") 							//Imprime Texto
				MSCBSAY(14,76,"KIT COMPLETO","R","1","001,002") 								//Imprime Texto
				MSCBSAY(11,76,"COMPLET KIT","R","1","001,002") 								//Imprime Texto
				MSCBSAY(08,76,"SERIE MOTORE","R","1","001,002") 								//Imprime Texto
				MSCBSAY(05,76,"COMPLET KIT","R","1","001,002") 								//Imprime Texto
				MSCBSAY(49,03,"Suitable for","I","1","001,002") 								//Imprime Texto
				MSCBSAY(25,76,cCODIGO,"R","3","001,002") 											//Imprime Código PRODUTO
				MSCBSAY(21,35,"Pcs. N: "+iif(cUm == "ML",Alltrim(StrTran(Transform(val(cQtdETQ) / 10, "999.9"), ".", ",")),StrZero(Val(cQtdETQ),5))+" "+cUM,"R","1","001,002") 		//Imprime QTDE produto
				//	MSCBSAY(57,nHC,cLoc,"R","1","001,002") 												//Imprime localização física
				MSCBSAY(47,30,"Num. Lotto: "+mv_par02,"R","1","001,002") 							//Imprime Ordem de Produção
				//  MSCBSAY(50,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   			//Imprime Data

				IF MV_PAR09==1
					MSCBSAYBAR(05,45,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
				ELSEIF MV_PAR09 == 2
					MSCBSAYBAR(05,45,AllTrim(CCODBAR),"R","F",13,.F.,.T.,,,4,3,.F.) 					//Imprime codigo de barras
				ELSEIF MV_PAR09 == 3
					MSCBSAYBAR(05,45,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,4,3,.F.) 					//Imprime codigo de barras
				ENDIF


		/*
		MSCBSAY(49,nHC,cDesc1,"R","2","001,001") 										//Imprime Descrição Italiano 01
		MSCBSAY(39,nHC,cDesc4,"R","2","001,001") 										//Imprime Aplicação
		//MSCBSAY(29,nHC,cDescX,"R","2","001,001") 										//Imprime Aplicação 02
		
		MSCBSAY(38,nHC,cCODIGO,"R","3","001,002") 						   					//Imprime Código PRODUTO
		MSCBSAY(34,nHC,"Qtd: "+StrZero(Val(cQtdETQ),5)+" "+cUM,"R","1","001,002") 			//Imprime QTDE
		//	MSCBSAY(14,nHC,cLoc,"R","1","001,002") 												//Imprime Localização física
		MSCBSAY(11,nHC,"Num Lotto: "+mv_par02,"R","1","001,002") 									//Imprime Ordem de Produção
		//	MSCBSAY(07,nHC,"Fab: "+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
		//		MSCBSAY(07,nHC,"Made in Brazil"+DTOC(dDataBase),"R","1","001,002") 				   	   		//Imprime Data
		
		IF MV_PAR09==1
		MSCBSAYBAR(05,51,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
		ELSEIF MV_PAR09 == 2
		MSCBSAYBAR(05,51,AllTrim(CCODBAR),"R","F",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
		ELSEIF MV_PAR09 == 3
		MSCBSAYBAR(05,51,AllTrim(CCODBAR),"R","E",12,.F.,.T.,,,3,2,.F.) 					//Imprime codigo de barras
		ENDIF
		*/
			Endif
			//****************************************** FIM ATHENA/VED-AFTER ***********************************************************

		EndIf

		cResult := MSCBEND()
		conout("")
		conout("")
		conout(cResult)
		conout("")
		conout("")
		MemoWrit('C:\Temp\VED50M.txt',cResult)

		Return



Static function Mensagem01() //*** Esta funcao exibe mensagem para o caso de QE e MV_QE estejam em branco / zerados
	If MsgBox("Solicite ao PCP verificar o campo QUANTIDADE POR EMBALAGEM do produto "+alltrim(mv_par01)+ " ou informe uma quantidade válida na tela.","Etiquetas")
		Return
	EndIf
Return

Static function Mensagem02() //*** Esta funcao exibe mensagem quando QE e MV_QE possuem valores diferentes, permitindo escolher ou cancelar
	If !MsgBox("Selecione a QUANTIDADE POR EMBALAGEM correta para o produto "+alltrim(mv_par01)+ ":"+CRLF+ "YES = CADASTRO ==> "+alltrim(Str(cQEMB))+CRLF+" / NO = TELA ==> "+cQtdETQ+CRLF+"Caso deseje cancelar, clique em NO nesta e na proxima mensagem","Etiquetas"/"YESNO")
		If !MsgBox("O programa ira utilizar a quantidade por embalagem "+cQtdETQ+" para o produto "+mv_par01+CRLF+". Confirma?","Etiquetas","YESNO")
			return
		EndIf
	Else
		cQtdETQ := alltrim(Str(cQEMB))
	EndIf
Return

/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºFun??o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  16/04/02   º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºDescri??o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
	±±º          ³ necessario (caso nao existam).                             º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºUso       ³ Programa principal                                         º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg

	Local _sAlias := Alias()
	Local aRegs := {}
	Local i,j

	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg := PADR(cPerg,10)

	aAdd(aRegs,{cPerg,"01","Produto"      	,"","","mv_ch1","C",15,0,0,"G","","mv_par01",""			,"","","","",""				,"","","","",""				,"","","","",""				,"","","","",""				,"","","","SB1"	})
	aAdd(aRegs,{cPerg,"02","Nr.O.Produção"	,"","","mv_ch2","C",11,0,0,"G","","mv_par02",""			,"","","","",""				,"","","","",""				,"","","","",""				,"","","","",""				,"","","",""	})
	aAdd(aRegs,{cPerg,"03","Quantidade Emb"	,"","","mv_ch3","C",15,0,0,"G","","mv_par03",""			,"","","","",""				,"","","","",""				,"","","","",""				,"","","","",""				,"","","",""	})
//aAdd(aRegs,{cPerg,"04","Imp.Idioma"   	,"","","mv_ch4","N",01,1,0,"C","","mv_par04","Ingles","","","","","Espanhol"	,"","","","","Italiano"		,"","","","","Portugues"	,"","","","","3 Idiomas"	,"","","",""})
	aAdd(aRegs,{cPerg,"04","Imp.Idioma"   	,"","","mv_ch4","N",01,1,0,"C","","mv_par04",""	,"","","","",""		,"","","","",""		,"","","","",""	,"","","","",""	,"","","","SX5Z7"})
	aAdd(aRegs,{cPerg,"05","Nr. Etiquetas"	,"","","mv_ch5","N",04,0,0,"G","","mv_par05",""			,"","","","",""				,"","","","",""				,"","","","",""				,"","","","",""				,"","","",""	})
	aAdd(aRegs,{cPerg,"06","Impressora "	,"","","mv_ch6","N",01,0,0,"C","","mv_par06","Prestige"	,"","","","","Zebra"		,"","","","",""				,"","","","",""				,"","","","",""				,"","","",""	})
	aAdd(aRegs,{cPerg,"07","Rotação "		,"","","mv_ch7","N",01,0,0,"C","","mv_par07","Normal"	,"","","","","Rotacionado"	,"","","","","Retrato"		,"","","","","Retrato Rotacio"				,"","","","",""				,"","","",""	})
	aAdd(aRegs,{cPerg,"08","Cliente"		,"","","mv_ch8","C",02,0,0,"G","","mv_par08",""			,"","","","",""				,"","","","",""				,"","","","",""				,"","","","",""				,"","","","ZF"	})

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

//
static Function SMSForma(cAlias,nReg,nOpcx,nQtdBas,nTipo,lMostra,cRevExt)
	Local nSavRec,cPictQuant,nX,cArq:=Trim(cArqMemo)+".PDV", cPictVal, cOpc
	Local nUltNivel,cProduto,nMatPrima,nQuant := nNivel := 1
	Local nTamReg:=143,nHdl1,nTamArq,nRegs,cBuffer,cLayout,nIni,nFim,nY,nDif,aFormulas:={}
	Local cTitulo,aPreco, nTamDif
	Local xIdent, xNivel, xDesc, xCod, xQuant, xCusto, xPart, xAlt, xTipo, xDigit, xSz
	Local nOrder:=IndexOrd()
	Local cNivInv
	Local nTamFormula
	Local i := 0
	Local nQuantPe := 1
	Local aMC010Alt := {}
	Local cCarac := ""

	PRIVATE aInv:={} //Array usado para calculo do custo de reposicao
	PRIVATE nOldCusto:=nQualcusto
	PRIVATE cProdPai:=""

	DEFAULT nTipo   := 1
	DEFAULT lMostra := .T.
	DEFAULT cRevExt := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao do fonte		³
//³ SIGACUSB.PRX aplicado no rpo do cliente, assim verificando		|
//| a necessidade de uma atualizacao neste fonte. NAO REMOVER !!!	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20090204)
		Final(STR0015)	//"Atualizar SIGACUSB.PRX !!!"
	EndIf

	dbSetOrder(1)	// Ordem correta para montar a estrutura
	aArray := {}
	aHeader:={}
	aTotais:={}


	If nQualcusto == 8
		cArqMemo := "STANDARD"
		cArq := Trim(cArqMemo)+".PDV"
		nQualCusto := 1
	EndIf

	If nOpcx >= 90
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Esta variavel devera' ficar com .F. quando esta funcao for cha-³
		//³ mada de um programa que nao seja a propria consulta. Ela inibi-³
		//³ ra' as mensagens de help.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lExibeHelp := .F.
		lConsNeg := If(nOpcx = 98 .or. Type("lConsNeg") # "L", .T., lConsNeg)
	Else
		lConsNeg := mv_par03 = 1
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum dado no arquivo                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( cAlias )
	If RecCount() == 0
		Return .T.
	EndIf

	If cAlias <> "SB1"
		dbSelectArea("SB1")
	Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta' na filial correta                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX2->( Dbseek("SB1"))
//If SX2->X2_MODO <> "C" .and. cFilAnt != SB1->B1_FILIAL
	If (FWSX2Util():GetPath( "SB1" )<> "C") .and. cFilAnt != SB1->B1_FILIAL
		Help(" ",1,"A000FI")
		Return .T.
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tenta abrir o arquivo de memorias de calculo                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdl1 := FOpen(cArq,FO_READWRITE+FO_SHARED)
	If nHdl1 < 0
		Help(" ",1,"MC010FORMU")
		Return .T.
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega a primeira posicao do arquivo que identifica o NOVO Lay-Out ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FSeek(nHdl1,0,0)
	cLayout := Space(1)
	Fread(nHdl1,@cLayout,1)

	If .Not. (cLayout == "P")
		If .Not. (cLayout == "N")
			nHdl1 := MC010Conv(nHdl1, cArq)
			If nHdl1 < 0
				Return .F.
			EndIf
		EndIf

		FSeek(nHdl1,0,0)
		cBuffer := Space(3)
		Fread(nHdl1,@cBuffer,3)
		cLayout := Left(cBuffer,1)
		If Val(Right(cBuffer,1)) < 8  // So' ha' conversao para layout "P" caso nao seja arq. binario
			nHdl1 := MC010ConvP(nHdl1, cArq)
			If nHdl1 < 0
				Return .F.
			EndIf
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o tamanho do arquivo e o numero de registros              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTamArq := Fseek(nHdl1,0,2)
	nRegs   := Int((nTamArq-5)/nTamReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega a segunda posicao do arquivo que identifica a direcao do calculo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Fseek(nHdl1,0,0)
	cBuffer := Space(2)
	Fread(nHdl1,@cBuffer,2)
	lDirecao := .T.
	If Subst(cBuffer,2,1) == "1"
		lDirecao := .F.
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega a terceira posicao do arquivo que identifica o custo selecionado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBuffer := Space(1)
	Fread(nHdl1,@cBuffer,1)
	nQualCusto := Val(cBuffer)
	If nQualCusto < 1 .Or. nQualCusto > 8
		nQualCusto := 1
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega a 4a e a 5a posicao do arquivo se a planilha possuir ateh 99    ³
//³ linhas de totais. Se possuir 100 ou mais linhas de Totais, obtem-se a³
//³ 4a, 5a e 6a posicoes                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBuffer := Space(8)
	Fread(nHdl1,@cBuffer,8)
	Fseek(nHdl1,0) // Reposicionamento do cursor do arquivo
	Fseek(nHdl1,3)

	cCarac := SubStr(cBuffer,8,8)

// Se o ultimo caracter da selecao eh uma letra, significa que a planilha
// contem menos de 100 linhas Totais
	If !(cCarac $ "0123456789")
		cBuffer := Space(2)
		Fread(nHdl1,@cBuffer,2)
	Else
		// Se o ultimo caracter nao for uma letra, significa que a planilha contem
		// 100 ou mais linhas Totais. Assim, eh preciso fazer a leitura de 3 digitos
		cBuffer := Space(3)
		Fread(nHdl1,@cBuffer,3)
	EndIf

	nQtdTotais := Val(cBuffer)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o nome do custo                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nQualCusto     == 1
		cCusto := "STANDARD"
	ElseIf nQualCusto == 2
		cCusto := "MEDIO "+MV_MOEDA1
	ElseIf nQualCusto == 3
		cCusto := "MEDIO "+MV_MOEDA2
	ElseIf nQualCusto == 4
		cCusto := "MEDIO "+MV_MOEDA3
	ElseIf nQualCusto == 5
		cCusto := "MEDIO "+MV_MOEDA4
	ElseIf nQualCusto == 6
		cCusto := "MEDIO "+MV_MOEDA5
	ElseIf nQualCusto == 7
		cCusto := "ULT PRECO"
	ElseIf nQualCusto == 8
		cCusto := "PLANILHA"
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a tela de formacao de precos                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cTitulo := STR0001+cArqMemo+STR0002+cCusto+" "		//" Planilha "###" - Custo "
	nSavRec := RecNo()
	If nQualCusto < 8
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recuperacao padrao de arquivos                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cProduto  := SB1->B1_COD
		cProdPai  := SB1->B1_COD

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trabalha com a Quantidade Basica do mv_par07 (MATR430)      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcx==99 .Or. nTipo == 2
			nQuant := nQtdBas
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para manipular a quantidade basica         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (ExistBlock('MC010QTD'))
			nQuantPe := ExecBlock('MC010QTD',.F.,.F.,{SB1->B1_COD})
			If ValType(nQuantPe) == "N"
				nQuant := nQuantPe
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona o primeiro elemento da estrutura , ou seja , o Pai  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AddArray(nQuant,nNivel,.F.,.T.,NIL)
		AAdd(aInv,{SB1->B1_COD,"100",1,0,0,"0",Len(aInv)+1})
		cOpc := RetFldProd(SB1->B1_COD,"B1_OPC")

		If lMostra
			MsAguarde( {|lEnd| MontStru(cProduto,nQuant,nNivel+1,cOpc,If(nOpcx==99,If(Empty(cRevExt),SB1->B1_REVATU,cRevExt),If(Empty(cRevExt),SB1->B1_REVATU,cRevExt))) }, ;
				STR0012, STR0013, .F. )
		Else
			MontStru(cProduto,nQuant,nNivel+1,cOpc,If(nOpcx==99,If(Empty(cRevExt),SB1->B1_REVATU,cRevExt),If(Empty(cRevExt),SB1->B1_REVATU,cRevExt)),,lMostra,cRevExt)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Validacao utilizada para nao permitir B1_TIPO = 'SE', porque ³
		//³ 'SE' e uma palavra reservada utilizada nas formulas.		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX:= 1 to Len(aArray)
			If aArray[nX,9] $ "SE"
				Aviso("MATC010",STR0010+STR0011,{"Ok"})
				aArray := {}
				Return (aArray)
			EndIf
		Next nX

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ExecBlock Para Inserir Elementos na Estrutura - MC010Add ³
		//³ Retorno: 1 - Nivel (C/6)                                 ³
		//³          2 - Codigo (C/6)                                ³
		//³          3 - Descricao (C/50)                            ³
		//³          4 - Quantidade (N)                              ³
		//³          5 - Tipo do Produto (C/2)                       ³
		//³          6 - G1_TRT - Sequencia (C/3)                    ³
		//³          7 - "F"ixo ou "V"ariavel                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (ExistBlock('MC010ADD'))
			aMC010Add := ExecBlock('MC010ADD',.F.,.F.,cProduto)
			If ValType(aMC010Add) == "A" .And. (Len(aMC010Add)>0)
				For nX := 1 To Len(aMC010Add)
					AAdd(aArray, { Len(aArray)+1,;
						aMC010Add[nX][1],;						// 1 - Nivel
					SubStr(aMC010Add[nX][3],1,38),;	 	// 3 - B1_DESC
					aMC010Add[nX][2],;						// 2 - B1_COD
					aMC010Add[nX][4],;						// 4 - Quantidade
					0,;
						0,;
						.T.,;
						aMC010Add[nX][5],;						// 5 - B1_TIPO
					.F.,;
						aMC010Add[nX][6],;						// 6 - G1_TRT
					IIF(Subs(cAcesso,39,1) != "S",.F.,.T.),;
						aMC010Add[nX][7]})						// 7 - G1_FIXVAR
				Next
			EndIf
		EndIf
		// Ponto de entrada para permitir alteração na estrutura do produto através do array aArray
		If (ExistBlock('MC010ALT'))
			aMC010Alt := ExecBlock ('MC010ALT',.F.,.F.,{aArray})
			If ValType(aMC010Alt) == "A"
				aArray := aClone(aMC010Alt)
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Este vetor (aAuxCusto) deve ser declarado somente no MATR430 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcx==99
			aAuxCusto := Array(Len(aArray))
			AFill(aAuxCusto, 0)
		EndIf

		cPictQuant := x3Picture(If(mv_par09==1,"G1_QUANT","GG_QUANT"))
		If Subs(cPictQuant,1,1) == "@"
			cPictQuant := Subs(cPictQuant,1,1)+""+Subs(cPictQuant,2,Len(cPictQuant))
		Else
			cPictQuant := "@E "+cPictQuant
		EndIf

		If nQualCusto     == 2
			cPictVal := x3Picture('B2_CM1')
		ElseIf nQualCusto == 3
			cPictVal := x3Picture('B2_CM2')
		ElseIf nQualCusto == 4
			cPictVal := x3Picture('B2_CM3')
		ElseIf nQualCusto == 5
			cPictVal := x3Picture('B2_CM4')
		ElseIf nQualCusto == 6
			cPictVal := x3Picture('B2_CM5')
		ElseIf nQualCusto == 7
			cPictVal := x3Picture('B1_UPRC')
		Else
			cPictVal := x3Picture('B1_CUSTD')
		EndIf

		If Subs(cPictVal,1,1) == "@"
			cPictVal := Subs(cPictVal,1,1)+""+Subs(cPictVal,2,Len(cPictVal))
		Else
			cPictVal := "@E "+cPictVal
		EndIf
		AAdd(aHeader,{STR0003	   , "99999"})			//"Cel"
		AAdd(aHeader,{STR0004	   , "@9" })			//"Niv"
		AAdd(aHeader,{STR0005	   , "@X" })			//"Descri??o"
		AAdd(aHeader,{STR0006	   , "@!" })			//"Codigo"
		AAdd(aHeader,{STR0007	   , cPictQuant }) 		//"Quantd"
		AAdd(aHeader,{STR0008		, cPictVal })		//"Valor Total"
		AAdd(aHeader,{STR0009      , "@E 999.99" })		//"%Part"

		AAdd(aArray,{   (Len(aArray)+1),;
			"------",;
			Replicate("-",30),;
			Replicate("-",Len(SB1->B1_COD)),;
			0,0,0,.F.,"  ",.F.," ",.T.," " } )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define a primeira linha com formulas                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nMatPrima := Len(aArray)+1

		For nX := 1 To nQtdTotais
			cBuffer := Space(nTamReg)
			Fread(nHdl1,@cBuffer,nTamReg)
			AAdd(aTotais,SubStr(cBuffer,36,100))
			AAdd(aArray, { Len(aArray)+1,;								//[01]
			"------",;										//[02]
			SubStr(cBuffer,6,30),;						//[03]
			Replicate(".",Len(SB1->B1_COD)),;		//[04]
			0,;												//[05]
			0,;												//[06]
			0,;												//[07]
			.F.,;												//[08]
			"MP",;											//[09]
			.F.,;												//[10]
			" ",;												//[11]
			.T.,;												//[12]
			" ",;												//[13]
			" " } )											//[14]

			// Projeto Precificacao
			// incluir os novos campos mesmo que seja leitura direto do arquivo Standard.pdv
			If lInt
				aSize(aArray[Len(aArray)],15)
				aArray[Len(aArray)][15] := { Space(Len(SCO->CO_INTPV)), Space(Len(SCO->CO_INTPUB)) }
			EndIf

		Next nX

		AAdd(aArray,{  Len(aArray)+1,;								// [01]
		"------",;										// [02]
		Replicate("-",30),;							// [03]
		Replicate("-",Len(SB1->B1_COD)),;		// [04]
		0,;												// [05]
		0,;												// [06]
		0,;												// [07]
		.F.,;												// [08]
		"  ",;											// [09]
		.F.,;												// [10]
		" ",;												// [11]
		.T.,;												// [12]
		" ",;												// [13]
		" " } )											// [14]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Le as formulas do arquivo (PDV)                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdFormula := nRegs-nQtdTotais
		For nX := 1 To nQtdFormula
			cBuffer := Space(nTamReg)
			Fread(nHdl1,@cBuffer,nTamReg)
			If nDif == NIL
				nDif := nMatPrima - (Val(SubStr(cBuffer,1,5)) - (nQtdTotais+1))
			EndIf
			AAdd(aFormulas,{SubStr(cBuffer,36,100),Substr(cBuffer,136,6)})
			If AT("#",aFormulas[nX,1]) > 0
				nTamFormula := Len(aFormulas[nX,1])
				For nY := 1 To Len(aFormulas[nX,1])
					If SubStr(aFormulas[nX,1],nY,1) == "#"
						nFim := nIni := nY+1
						While (IsDigit(SubStr(aFormulas[nX,1],nFim,1)))
							nFim++
						EndDo
						cNum := AllTrim(Str(Val(SubStr(aFormulas[nX,1],nIni,nFim-nIni))+nDif,5))
						aFormulas[nX,1]:=SubStr(aFormulas[nX,1],1,nIni-1)+cNum+SubStr(aFormulas[nX,1],nFim)
						//Ajusta Tamanho do Campo para 100 posicoes.
						If Len(aFormulas[nX,1]) < 100
							nTamDif := 100 - len(aFormulas[nX,1])
							aFormulas[nX,1] := aFormulas[nX,1] + Space(nTamDif)
						ElseIf Len(aFormulas[nX,1]) > 100
							aFormulas[nX,1] := Substr(aFormulas[nX,1],1,100)
						EndIf
					EndIf
				Next nY
			EndIf
			If AT("#",aFormulas[nX,2]) > 0
				nTamFormula := Len(aFormulas[nX,2])
				For nY := 1 To Len(Trim(aFormulas[nX,2]))
					If SubStr(aFormulas[nX,2],nY,1) == "#"
						nFim := nIni := nY+1
						While (IsDigit(SubStr(aFormulas[nX,2],nFim,1)))
							nFim++
						EndDo
						cNum := AllTrim(Str(Val(SubStr(aFormulas[nX,2],nIni,nFim-nIni))+nDif,5))
						aFormulas[nX,2]:=SubStr(aFormulas[nX,2],1,nIni-1)+cNum+SubStr(aFormulas[nX,2],nFim)
						aFormulas[nx,2]:=aFormulas[nx,2]+Space(6-Len(aFormulas[nx,2]))
						//Ajusta Tamanho do Campo para 6 posicoes.
						If Len(aFormulas[nX,2]) < 6
							nTamDif := 6 - len(aFormulas[nX,2])
							aFormulas[nX,2] := aFormulas[nX,2] + Space(nTamDif)
						ElseIf Len(aFormulas[nX,2]) > 6
							aFormulas[nX,2] := Substr(aFormulas[nX,2],1,6)
						EndIf
					EndIf
				Next nY
			EndIf
			AAdd(aArray, { Len(aArray)+1,;								//[01]
			"------",;										//[02]
			SubStr(cBuffer,6,30),;						//[03]
			Replicate(".",Len(SB1->B1_COD)),;		//[04]
			0,;												//[05]
			0,;												//[06]
			0,;												//[07]
			.T.,;												//[08]
			"  ",;											//[09]
			.F.,;												//[10]
			" ",;												//[11]
			.T.,;												//[12]
			" ",;												//[13]
			" " } )											//[14]

			// Projeto Precificacao
			// incluir os novos campos mesmo que seja leitura direto do arquivo Standard.pdv
			If lInt
				aSize(aArray[Len(aArray)],15)
				aArray[Len(aArray)][15] := { Posicione("SX3",2,"CO_INTPV","X3_RELACAO"), Posicione("SX3",2,"CO_INTPUB","X3_RELACAO") }
			EndIf

		Next nX

		//FClose(nHdl1)

		AAdd(aArray, { Len(aArray)+1,;								// [01]
		"------",;										// [02]
		Replicate("-",30),;							// [03]
		Replicate("-",Len(SB1->B1_COD)),;		// [04]
		0,;												// [05]
		0,;												// [06]
		0,;												// [07]
		.F.,;												// [08]
		"  ",;			  								// [09]
		.F.,;				  								// [10]
		" ",;				  								// [11]
		.T.,;				 								// [12]
		" ",;												// [13]
		" " } )											// [14]

	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recuperacao de Arquivos tipo PLANILHA            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cBuffer := Space(2)
		FRead(nHdl1,@cBuffer,2)
		nLen := Bin2I(cBuffer)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do array aArray                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For i:= 1 To nLen
			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xIdent := Bin2I(cBuffer)
			xNivel := Space(6)
			FRead(nHdl1,@xNivel,6)

			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xSz := Bin2I(cBuffer)
			xDesc := Space(xSz)
			FRead(nHdl1,@xDesc,xSz)

			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xSz := Bin2I(cBuffer)
			xCod := Space(xSz)
			FRead(nHdl1,@xCod,xSz)

			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xSz := Bin2I(cBuffer)

			cBuffer := Space(xSz)
			FRead(nHdl1,@cBuffer,xSz)
			xQuant := Val(cBuffer)

			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xSz := Bin2I(cBuffer)
			cBuffer := Space(xSz)
			FRead(nHdl1,@cBuffer,xSz)
			xCusto := Val(cBuffer)
			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xSz := Bin2I(cBuffer)
			cBuffer := Space(xSz)
			FRead(nHdl1,@cBuffer,xSz)
			xPart := Val(cBuffer)
			cBuffer := Space(1)
			FRead(nHdl1,@cBuffer,1)
			xAlt := if(cBuffer=="T",.T.,.F.)
			cBuffer := Space(2)
			FRead(nHdl1,@cBuffer,2)
			xSz := Bin2I(cBuffer)
			xTipo := Space(xSz)
			FRead(nHdl1,@xTipo,xSz)
			cBuffer := Space(1)
			FRead(nHdl1,@cBuffer,1)
			xDigit := if(cBuffer=="T",.T.,.F.)
			AAdd(aArray,{xIdent,xNivel,xDesc,xCod,xQuant,xCusto,xPart,xAlt,xTipo,xDigit,criavar(If(mv_par09==1,"G1_TRT","GG_TRT")), (Subs(cAcesso,39,1)=='S'), CriaVar(If(mv_par09==1,"G1_FIXVAR","GG_FIXVAR"))})
			If xNivel != Replicate("-",Len(xNivel))
				cNivInv:=StrZero(101-Val(Alltrim(xNivel)),3,0)
				AAdd(aInv,{xCod,cNivInv,xQuant,xCusto,0,"0",Len(aInv)+1})
			EndIf
		Next
		cBuffer := Space(2)
		FRead(nHdl1,@cBuffer,2)
		nMatPrima := Bin2I(cBuffer)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array aTotais                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cBuffer := Space(2)
		FRead(nHdl1,@cBuffer,2)
		nLen := Bin2I(cBuffer)
		For i:= 1 To nLen
			cBuffer := Space(100)
			FRead(nHdl1,@cBuffer,100)
			AAdd(aTotais,cBuffer)
		Next
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array aFormulas                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cBuffer := Space(2)
		FRead(nHdl1,@cBuffer,2)
		nLen        := Bin2I(cBuffer)
		nQtdFormula := nLen
		For i:= 1 To nLen
			cBuffer := Space(If(cLayout=="P",106,105))
			FRead(nHdl1,@cBuffer,If(cLayout=="P",106,105))
			If cLayout=="P"
				AAdd(aFormulas,{Left(cBuffer,100), Right(cBuffer,6)})
			Else
				AAdd(aFormulas,{Left(cBuffer,100), Right(cBuffer,5)+" "})
			EndIf
		Next

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do array aHeader                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cPictQuant := x3Picture(If(mv_par09==1,"G1_QUANT","GG_QUANT"))
		If Subs(cPictQuant,1,1) == "@"
			cPictQuant := Subs(cPictQuant,1,1)+""+Subs(cPictQuant,2,Len(cPictQuant))
		Else
			cPictQuant := "@E "+cPictQuant
		EndIf

		If nQualCusto     == 2
			cPictVal := x3Picture('B2_CM1')
		ElseIf nQualCusto == 3
			cPictVal := x3Picture('B2_CM2')
		ElseIf nQualCusto == 4
			cPictVal := x3Picture('B2_CM3')
		ElseIf nQualCusto == 5
			cPictVal := x3Picture('B2_CM4')
		ElseIf nQualCusto == 6
			cPictVal := x3Picture('B2_CM5')
		ElseIf nQualCusto == 7
			cPictVal := x3Picture('B1_UPRC')
		Else
			cPictVal := x3Picture('B1_CUSTD')
		EndIf

		If Subs(cPictVal,1,1) == "@"
			cPictVal := Subs(cPictVal,1,1)+""+Subs(cPictVal,2,Len(cPictVal))
		Else
			cPictVal := "@E "+cPictVal
		EndIf

		AAdd(aHeader,{STR0003	, "99999"	})		//"Cel"
		AAdd(aHeader,{STR0004	, "@9" })			//"Niv"
		AAdd(aHeader,{STR0005	, "@X" })			//"Descri??o"
		AAdd(aHeader,{STR0006	, "@!" })			//"Codigo"
		AAdd(aHeader,{STR0007	, cPictQuant })		//"Quantd"
		AAdd(aHeader,{STR0008	, cPictVal })		//"Valor Total"
		AAdd(aHeader,{STR0009	, "@E 999.99" })	//"%Part"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Este vetor (aAuxCusto) deve ser declarado somente no MATR430 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcx==99
			aAuxCusto := Array(Len(aArray))
			AFill(aAuxCusto, 0)
		EndIf

	EndIf

	FClose(nHdl1)

	nUltNivel := CalcUltNiv()
	CalcTot(nMatPrima,nUltNivel,aFormulas,, nOpcx)
	RecalcTot(nMatPrima)
	CalcForm(aFormulas,nMatPrima)

	If nOpcx < 90 .Or. nTipo == 2
		Browplanw(nMatPrima,@aFormulas,nTipo)
	EndIf

	If nOpcx == 99
		aPreco := {cCusto,aArray,nMatPrima}
		Return (aPreco)
	ElseIf nOpcx == 98
		Return aArray
	EndIf
	dbSelectArea(cAlias)
	dbSetOrder(nOrder)
	dbGoTo(nSavRec)

Static Function MontStru(cProduto,nQuant,nNivel,cOpcionais,cRevisao,lSomouComp,lMostra,cRevExt)
	Local nReg,nQuantItem, lAcesso := .T.,cRoteiro:=""
	Local lRel        :=If(cProg$"R430A420",.T.,.F.)
	Local aArea       :=GetArea()
	Local aAreaSG2    :=SG2->(GetArea())
	Local aAreaSB1    :=SB1->(GetArea())
	Local aAreaSH1    :=SH1->(GetArea())
	Local lOkExec     :=ExistBlock("MC010PR")
	Local nRetorno    :=0
	Local nPosOri     :=0,nPosOriInv:=0
	Local lPassaComp  :=.F.
	Local cWhile      := "G1_FILIAL+G1_COD"
	Local cAliasWhile := "SG1"
	Local cAliasComp  :=""
	Local cAliasCod   :=""
	Local cAliasTRT   :=""
	Local cAliasNivInv:=""
	Local cProdMod    :=""
	Local lMc010Est   :=ExistBlock("MC010EST")
	Local lMCFILSG2   :=ExistBlock('MCFILSG2')
	Local lRetPE      := .T.
	Local lFilSG2     := .F.
	Local lVConsNeg   := Type("lConsNeg") == "L"
	Static nI := 0

	PRIVATE cTipoTemp	:=SuperGetMV("MV_TPHR")

	DEFAULT lMostra := .T.
	DEFAULT cRevExt := ""

	lAcesso   :=IIf(Subs(cAcesso,39,1) != "S",.F.,.T.) // Forma?Æo de pre?os todos n¡veis
	cRevisao  :=IIf(cRevisao==NIL,"",cRevisao)
	cOpcionais:=IIf(cOpcionais==NIL,"",cOpcionais)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ - Messagem de Processamento - ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMostra
		nI := (nI+1) % 4
		MsProcTxt(STR0013+Replicate(".",nI+1))
		ProcessMessage()
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto desejado                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasWhile)
	dbSeek(xFilial(cAliasWhile)+cProduto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o produto MOD deve ser considerado  ³
//³ do roteiro de operacoes.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par05 == 2 .Or. mv_par05 == 3
		dbSelectArea("SB1")
		dbSetOrder(1)
		If MsSeek(xFilial("SB1")+cProduto)
			If !Empty(SB1->B1_OPERPAD)
				cRoteiro:=SB1->B1_OPERPAD
			EndIf
			dbSelectArea("SG2")
			dbSetOrder(1)
			MsSeek(xFilial("SG2")+cProduto+If(Empty(cRoteiro),"01",cRoteiro))
			While !Eof() .And.	xFilial("SG2")+cProduto+If(Empty(cRoteiro),"01",cRoteiro) == G2_FILIAL+G2_PRODUTO+G2_CODIGO
				//If (ExistBlock('MCFILSG2'))
				If (lMCFILSG2)
					lFilSG2 := ExecBlock("MCFILSG2",.F.,.F.,)
					If Valtype(lRetPE) == "L" .And. !lFilSG2
						dbSkip()
						Loop
					EndIf
				EndIf
				dbSelectArea("SH1")
				dbSetorder(1)
				If MsSeek(xFilial("SH1")+SG2->G2_RECURSO)
					// Calcula Tempo de Dura??o baseado no Tipo de Operacao
					If SG2->G2_TPOPER $ " 1"
						nTemp := Round((nQuant * ( If(mv_par07 == 3,A690HoraCt(SG2->G2_SETUP) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ), 0) + IIf( SG2->G2_TEMPAD == 0, 1,A690HoraCt(SG2->G2_TEMPAD)) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ))+If(mv_par07 == 2, A690HoraCt(SG2->G2_SETUP), 0) ),5)
						If SH1->H1_MAOOBRA # 0
							nTemp :=Round( nTemp / SH1->H1_MAOOBRA,5)
						EndIf
					ElseIf SG2->G2_TPOPER == "4"
						nQuantAloc:=nQuant % IIf(SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD)
						nQuantAloc:=Int(nQuant)+If(nQuantAloc>0,IIf(SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD)-nQuantAloc,0)
						nTemp := Round(nQuantAloc * ( IIf( SG2->G2_TEMPAD == 0, 1,A690HoraCt(SG2->G2_TEMPAD)) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ) ),5)
						If SH1->H1_MAOOBRA # 0
							nTemp :=Round( nTemp / SH1->H1_MAOOBRA,5)
						EndIf
					ElseIf SG2->G2_TPOPER == "2" .Or. SG2->G2_TPOPER == "3"
						nTemp := IIf( SG2->G2_TEMPAD == 0 , 1 ,A690HoraCt(SG2->G2_TEMPAD) )
					EndIf
					nTemp:=nTemp*If(Empty(SG2->G2_MAOOBRA),1,SG2->G2_MAOOBRA)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona no produto da Mao de Obra.             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cProdMod:=APrModRec(SH1->H1_CODIGO)
					SB1->(dbSetOrder(1))
					If SB1->(MsSeek(xFilial("SB1")+cProdMod))
						// Inclui componente no array
						AddArray(nTemp,nNivel,.F.,lAcesso,SG2->G2_OPERAC)
						AAdd(aInv,{	SB1->B1_COD,PADL(99,3,"0"),;
							nTemp,QualCusto(SB1->B1_COD),0,	"0",Len(aInv)+1,lAcesso})
						aArray[Len(aArray)][8]:=.T.
						aInv[Len(aInv),6]:= "1"
					EndIf
				EndIf
				dbSelectArea("SG2")
				dbSkip()
			End
		EndIf
		RestArea(aAreaSG2)
		RestArea(aAreaSB1)
		RestArea(aAreaSH1)
	EndIf

	If (cAliasWhile)->(Eof())
		aArray[1][8] := .T.
	Else

		dbSelectArea(cAliasWhile)

		While !Eof() .And. &(cWhile) == xFilial(cAliasWhile)+cProduto
			cAliasComp  := SG1->G1_COMP
			cAliasCod   := SG1->G1_COD
			cAliasTRT   := SG1->G1_TRT
			cAliasNivInv:= SG1->G1_NIVINV

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Funcao que devolve a quantidade utilizada do componente ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nQuantItem := ExplEstr(nQuant,NIL,cOpcionais,cRevisao,NIL,.F.,.T.)
			If lVConsNeg .And. (!lConsNeg) .and. QtdComp(nQuantItem,.T.) < QtdComp(0)
				dbSelectArea(cAliasWhile)
				dbSkip()
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o produto MOD deve ser considerado  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If IsProdMod(cAliasComp)
				dbSelectArea(cAliasWhile)
				dbSkip()
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa ponto de Entrada para filtrar componentes da estrutura ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lMc010Est
				lRetPE := ExecBlock("MC010EST",.F.,.F.,{cAliasWhile,cAliasCod,cAliasComp})
				If Valtype(lRetPE) == "L" .And. !lRetPE
					dbSelectArea(cAliasWhile)
					dbSkip()
					Loop
				Endif
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona SB1                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SB1")
			MsSeek(xFilial("SB1")+cAliasComp)

			dbSelectArea(cAliasWhile)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa P.E.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lOkExec .And. (QtdComp(nQuantItem,.T.) == QtdComp(0))
				nRetorno:=ExecBlock("MC010PR",.F.,.F.,{cAliasCod,cAliasComp,cAliasTRT,nQuant,Recno()})
				If Valtype(nRetorno) == "N"
					nQuantItem:=nRetorno
				EndIf
			EndIf

			If (QtdComp(nQuantItem,.T.) != QtdComp(0))
				dbSelectArea(cAliasWhile)
				nReg := Recno()

				If RetFldProd(SB1->B1_COD,"B1_FANTASM") $ " N"  // Projeto Implementeacao de campos MRP e FANTASM no SBZ
					lSomouComp:=.T.
					AddArray(nQuantItem,nNivel,.F.,lAcesso,NIL)
					AAdd(aInv,{cAliasComp,;
						PADL(cAliasNivInv,3,"0"),;
						nQuantItem,;
						QualCusto(cAliasComp),;
						0,;
						"0",;
						Len(aInv)+1,;
						lAcesso			})
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o filho tem estrutura               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsSeek(xFilial(cAliasWhile)+cAliasComp) // SG1 ou SGG
				If Eof()
					aArray[Len(aArray)][8]:= .T.
					aInv[Len(aInv),6]	   := "1"
				Else
					nPosOri:=Len(aArray)
					nPosOriInv:=Len(aArray)
					lPassaComp:=.F.
					MontStru(cAliasComp,nQuantItem,nNivel+1,cOpcionais,If(lRel,If(Empty(cRevExt),SB1->B1_REVATU,cRevExt),If(Empty(cRevExt),SB1->B1_REVATU,cRevExt)),@lPassaComp,lMostra,cRevExt)
					If !lPassaComp
						aArray[nPosOri][8]:= .T.
						aInv[nPosOriInv,6]:= "1"
					EndIf
				EndIf
				MsGoTo(nReg)
			EndIf
			dbSkip()
		EndDo
	EndIf

	RestArea(aArea)
Return
