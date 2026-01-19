#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF888 º Autor ³ Ulisses		    º Data ³  06/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - Desenvolvimento sigasul                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF777()

Private aLinha       := {}
Private cDesc1       := "Emitir Relatorio Movimentação do Motorista"
Private cDesc2       := ""
Private cDesc3       := ""
Private cPict        := ""
Private titulo       := "Relacao de Motorista"
Private Imprime      := .T.
Private aOrd 		 := {}
Private nLin         := 80
Private Li           := 80
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "G"
Private nomeprog     := "IPSF777" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg        := "IPSF77"
Private cbtxt      	 := Space(10)
Private cbcont     	 := 00
Private CONTFL     	 := 01
Private M_Pag      	 := 01
Private wnrel      	 := "IPSF77" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "ZF5"
Private Cabec2       := ""
Private Cabec1       :=   "Data             DOC        Descarga        Vlr.Certificado   Desp\Frete    Credito      Debito       Saldo"
// AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA  XXXXXXXXXX XXXXXXXXXXXXXXX 99,999,999.99 999.9999999 99,999,999.99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13       14        15        16        17        18       19        20         21
0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/

DbSelectArea(cString)

ValidPerg()

If !Pergunte(cPerg,.t.)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| FImpre() },"Imprimindo.. ","Aguarde.." )


If aReturn[5] == 1
	ourspool(wnrel) //Chamada do Spool de Impressao
Endif
MS_FLUSH() //Libera fila de relatorios em spool

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FIMPRE   º Autor ³ Ulisses            º Data ³  11/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina Principal de Impressao                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FImpre()


Private nTotZF6  := 0
DbSelectArea("ZF5")
DbSetOrder(1)

SetRegua( RecCount() )

cQuery := " SELECT ZF5_DTSAID,ZF5_QTOTAL,ZF5_DIFFRT,ZF5_COLETA, ZF5_CODMOT,ZF5_LOJMOT,ZF5_CODPRO,A2_NOME "  
cQuery += " FROM " + RetSqlName('ZF5') + " ZF5, " + RetSqlName('SA2') + " SA2 "
cQuery += " WHERE ZF5_FILIAL   = '" + xFilial("ZF5")      + "'"
cQuery += " AND A2_COD = ZF5_CODMOT "
cQuery += " AND ZF5_DTSAID  >= '" + DtoS(Mv_Par01)        + "'"
cQuery += " AND ZF5_DTSAID  <= '" + DtoS(Mv_Par02)        + "'"
cQuery += " AND ZF5_CODPRO  >= '" + Mv_Par03              + "'"
cQuery += " AND ZF5_CODPRO  <= '" + Mv_Par04              + "'"
cQuery += " AND ZF5_CODMOT  >= '" + Mv_Par05              + "'"
cQuery += " AND ZF5_CODMOT  <= '" + Mv_Par06              + "'"
//cQuery += " AND ZF5_STATUS   = 'S' "                               //verificar com a zaida
cQuery += " AND ZF5.D_E_L_E_T_ = ' ' "
cQuery += " AND SA2.D_E_L_E_T_ = ' ' "             
cQuery += " ORDER BY ZF5_CODMOT,ZF5_DTSAID,ZF5_COLETA,ZF5_CODPRO,ZF5_LOJMOT "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"MOT",.F.,.T.)

Private cCodMot:= Space(6)
Private nSaldo := 0 // saldo do motorista
Private lPrivez:= .T.
DbSelectArea("MOT")                                                          
DbGoTop()
While !Eof()  // Enquanto nao for final de arquivo
	
	
	cCodMot:= MOT->ZF5_CODMOT
	If Li > 60
		Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
	EndIf
	
	IncRegua()
	
	
	   
	nTotZF6:=SomaTOTZF6(MOT->ZF5_COLETA)// Total da coleta no SF6
	nSaldo := nSaldo + MOT->ZF5_DIFFRT + nTOTZF6
  	
  	If lPriVez
	  	@ Li ,000 PSay MOT->A2_NOME
	  	Li += 1
  	    lPriVez:=.F.
  	Endif
  	
  	
  	@ Li ,000 PSay STOD(MOT->ZF5_DTSAID)
	@ Li ,015 PSay MOT->ZF5_COLETA
	@ Li ,025 PSay MOT->ZF5_QTOTAL           Picture "@E 999,999,999.99"
	@ Li ,040 PSay nTOTZF6                   Picture "@E 999,999,999.99"
	@ Li ,055 PSay MOT->ZF5_DIFFRT           Picture "@E 999,999,999.99"
	@ Li ,070 PSay MOT->ZF5_DIFFRT + nTOTZF6 Picture "@E 999,999,999.99"
    @ Li ,105 PSay nSaldo                    Picture "@E 999,999,999.99"	
	Li += 1
	
	
	DbSelectArea("MOT")
	DbSkip()
	
	If cCodMot <> MOT->ZF5_CODMOT
	// Verificando Adiantamentos
	cQuery := " SELECT E2_EMIS1,E2_TIPO,E2_NUM,E2_VALOR"  
	cQuery += " FROM " + RetSQLName('SE2') "
	cQuery += " WHERE E2_FILIAL   = '" + xFilial("SE2")      + "'"
	cQuery += " AND E2_FORNECE = '" +MOT->ZF5_CODMOT +"' "
	cQuery += " AND E2_LOJA    = '" +MOT->ZF5_LOJMOT +"' "
	cQuery += " AND E2_SALDO   > 0 AND E2_TIPO IN ('PA ')"
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY E2_NUM"

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"FIN",.F.,.T.)
    
	
	DbSelectArea("FIN")                                                          
	DbGoTop()
	While !Eof()  // Enquanto nao for final de arquivo
	
		If Li > 60
			Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
		EndIf
	
		IncRegua()

	    @ Li ,000 PSay STOD(FIN->E2_EMIS1)
		@ Li ,015 PSay FIN->E2_TIPO+FIN->E2_NUM
		@ Li ,040 PSay FIN->E2_SALDO             Picture "@E 999,999,999.99"
		@ Li ,095 PSay FIN->E2_SALDO             Picture "@E 999,999,999.99"
	    nSaldo:= nSaldo - FIN->E2_SALDO
    	@ Li ,145 PSay nSaldo                    Picture "@E 999,999,999.99"	
	
	DbSelectArea("FIN")
	DbSkip()
	EndDo
    FIN->( DbCloseArea() )
    Li += 1 
	@ Li ,000 PSAY Replicate("-",200)
	lPriVez:= .T.
	endif
DbSelectArea("MOT")
Enddo
	
MOT->( DbCloseArea() )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg º Autor ³ Ulisses            º Data ³  11/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Perguntas Dicionario SX1		                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()

Local nn
Local aPerg :={}

//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Validaçao
aAdd( aPerg , { "01", "Data Inicial    ......?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"", "       "  ,"          " ,"          " ,""           ," ", " " ,""   ,""   })
aAdd( aPerg , { "02", "Data Final      ......?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "03", "Produto Inicial ......?", "mv_ch3", "C",  15, 0 ,"MV_PAR03","G" ,"SB1", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "04", "Produto Final ........?", "mv_ch4", "C",  15, 0 ,"MV_PAR04","G" ,"SB1", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "05", "Motorista Inicial.....?", "mv_ch5", "C",  6 , 0 ,"MV_PAR05","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "06", "Motorista Inicial.....?", "mv_ch6", "C",  6 , 0 ,"MV_PAR06","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })


DbSelectArea("SX1")
DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.t.)
		Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14]
		MsUnlock()
	End
Next

Return
                    
Static Function SomaTOTZF6(cColeta)

nTotZF6:=0 // Total dos valores SF6

cQuery := " SELECT SUM(ZF6_TOTAL)AS TOTZF6"  
cQuery += " FROM " + RetSQLName('ZF6') "
cQuery += " WHERE ZF6_FILIAL   = '" + xFilial("ZF6")      + "'"
cQuery += " AND ZF6_COLETA = '" + cColeta + " ' "
cQuery += " AND D_E_L_E_T_ = ' ' "
//cQuery += " GROUP BY ZF6_TOTAL"

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TOT",.F.,.T.)

nTOTZF6:=TOT->TOTZF6 

TOT->( DbCloseArea() )
Return(nTOTZF6)



