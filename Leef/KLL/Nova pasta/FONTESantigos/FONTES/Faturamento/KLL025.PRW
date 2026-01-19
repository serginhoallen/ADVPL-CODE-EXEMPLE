#INCLUDE "rwmake.ch"

/*/{Protheus.doc} GTXT
Efetua a exportação de NF

@type function
@author Ednei Silva
@since 14/01/2016
@version 1.0

@return null
/*/

User Function GTXT()

Private cPerg:= "KLA010"
Private oGeraTxt
Private cString := "TRB"

@ 200,1 TO 380,450 DIALOG oGeraTxt TITLE OemToAnsi("Gera‡„o de Arquivo Texto")
@ 02,10 TO 090,300
@ 10,018 Say " Este programa ira gerar um arquivo texto, conforme os parame- "
@ 18,018 Say " tros definidos  pelo usuario,  com os registros do arquivo de "
@ 26,018 Say " Nota fiscal de saida.                                         "

@ 70,128 BMPBUTTON TYPE 01 ACTION OkGeraTxt()
@ 70,158 BMPBUTTON TYPE 02 ACTION Close(oGeraTxt)
@ 70,188 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)
Activate Dialog oGeraTxt Centered

Return

//Chamada botão Ok
Static Function OkGeraTxt

Private cArqTxt := mv_par01
Private nHdl    := fCreate(cArqTxt)

Private cEOL    := "CHR(13)+CHR(10)"
If Empty(cEOL)
    cEOL := CHR(13)+CHR(10)
Else
    cEOL := Trim(cEOL)
    cEOL := &cEOL
Endif

If nHdl == -1
    MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser executado! Verifique os parametros.","Atencao!")
    Return
Endif

Processa({|| RunCont() },"Processando...")
Return

//Execução rotina de Exportação
Static Function RunCont

Local cLin
Local nTrans:=0 //controle de numero de transacoes
Local nCont:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   if Select("TRB") <> 0
   	TRB->(DbCloseArea())
   endif

   cQuery := " SELECT A1_NOME, A1_CGC, F2_DOC, F2_SERIE, F2_EMISSAO, F2_VALBRUT, D2_CF, " 
   cQuery += " F2_VALICM,A7_CODCLI, F2_VALIPI, C6_ENTREG, C6_PEDCLI, F2_FRETE, F2_SEGURO, F2_BASEICM, "
   cQuery += " D2_ITEM, D2_QUANT, A7_UMPROCL, D2_UM, B1_POSIPI, D2_IPI, D2_PRCVEN, D2_DESC, D2_DESCON, "
   cQuery += " D2_PICM, D2_BASEICM, D2_VALICM, D2_VALIPI, D2_CLASFIS, D2_TOTAL, B1_ORIGEM "
   cQuery += " FROM " + RetSqlName("SF2") + " F2 "
   cQuery += " INNER JOIN " + RetSqlName("SD2") + " D2 ON (F2_DOC = D2_DOC AND F2_CLIENTE = D2_CLIENTE AND "
   cQuery += " F2_LOJA = D2_LOJA AND F2_SERIE = D2_SERIE AND F2_FILIAL = D2_FILIAL) "
   cQuery += " INNER JOIN " + RetSqlName("SA1") + " A1 ON (F2_CLIENTE = A1_COD AND F2_LOJA    = A1_LOJA) "
   cQuery += " INNER JOIN " + RetSqlName("SA7") + " A7 ON (D2_COD     = A7_PRODUTO AND "
   cQuery += " D2_LOJA = A7_LOJA AND D2_CLIENTE=A7_CLIENTE) "
   cQuery += " INNER JOIN " + RetSqlName("SB1") + " B1 ON (D2_COD     = B1_COD) "
   cQuery += " INNER JOIN " + RetSqlName("SC5") + " C5 ON (D2_PEDIDO  = C5_NUM AND D2_CLIENTE = C5_CLIENTE AND "
   cQuery += " D2_LOJA = C5_LOJACLI AND D2_FILIAL=C5_FILIAL) "
   cQuery += " RIGHT JOIN " + RetSqlName("SC6") + " C6 ON (C5_NUM  = C6_NUM AND C5_CLIENTE =C6_CLI AND "
   cQuery += " C5_LOJACLI = C6_LOJA AND C5_FILIAL=C6_FILIAL) "
   cQuery += " WHERE "
   //cQuery += " F2_FILIAL  = '"		+	xFilial("SF2")	+ "' AND "
   //cQuery += " D2_FILIAL  = '"		+	xFilial("SD2")	+ "' AND "
   cQuery += " A1_FILIAL  = '"		+	xFilial("SA1")	+ "' AND "
   //cQuery += " C5_FILIAL  = '"		+	xFilial("SC5")	+ "' AND "
   //cQuery += " C6_FILIAL  = '"		+	xFilial("SC6")	+ "' AND "
   cQuery += " B1_FILIAL  = '"		+	xFilial("SB1")	+ "' AND "
   cQuery += " A7_FILIAL  = '"		+	xFilial("SA7")	+ "' AND "
   cQuery += " F2_DOC     = '"		+   mv_par04   + "' AND "
   cQuery += " F2_SERIE   = '"		+	mv_par05   + "' AND "
   cQuery += " F2_CLIENTE = '"		+	mv_par02   + "' AND "
   cQuery += " F2_LOJA    = '"		+	mv_par03   + "' AND "
   cQuery += " A1.D_E_L_E_T_ <> '*' AND "
   cQuery += " B1.D_E_L_E_T_ <> '*' AND "
   cQuery += " A7.D_E_L_E_T_ <> '*' AND "
   cQuery += " F2.D_E_L_E_T_ <> '*' AND "
   cQuery += " C5.D_E_L_E_T_ <> '*' AND "
   cQuery += " C6.D_E_L_E_T_ <> '*' AND "
   cQuery += " D2.D_E_L_E_T_ <> '*' "

   dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T. ) 
   DbSelectArea("TRB")
   ProcRegua(TRB->(RecCount())) // Numero de registros a processar

   nCont++
   While TRB->(!EOF())
    
    IncProc()
    nCont++
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Substitui nas respectivas posicioes na variavel cLin pelo conteudo  ³
    //³ dos campos segundo o Lay-Out. Utiliza a funcao STUFF insere uma     ³
    //³ string dentro de outra string.                                      ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If TRB->(RECNO())=1 
    	//ITP
    	cLin :=''
    	cLin := Space(128)+cEOL 
    	cLin := Stuff(cLin,001,003,'ITP')
    	cLin := Stuff(cLin,004,006,'004')
    	cLin := Stuff(cLin,007,008,'15')
    	cLin := Stuff(cLin,009,013,'00000')
   		cLin := Stuff(cLin,014,019,'160115')
   		cLin := Stuff(cLin,020,025,'032010')
    	// Jorge Alberto - Solutio - 12/07/2019 - #23823 - Alterado para pegar o conteúdo do cnpj da Filial posicionada
    	//cLin := Stuff(cLin,026,039,'92327410000160') 
    	cLin := Stuff(cLin,026,039,SM0->M0_CGC) 
    	cLin := Stuff(cLin,040,053,PADR(TRB->A1_CGC,14))
    	cLin := Stuff(cLin,054,069,'                ')
    	cLin := Stuff(cLin,070,094,'KLL EQUIPAMENTOS P/TRANSP')
    	cLin := Stuff(cLin,095,119,SUBSTR(TRB->A1_NOME,1,25))
    	cLin := Stuff(cLin,120,128,'        ')
       	fWrite(nHdl,cLin+CHR(13)+CHR(10))
       	nTrans:=nTrans+1
    Endif

    If TRB->(RECNO())=1
    	//AE1
    	cLin :=''                                                       
    	cLin := Space(128)+cEOL 
    	cLin := Stuff(cLin,001,003,'AE1')
    	cLin := Stuff(cLin,004,009,SUBSTR(TRB->F2_DOC,4,6))
    	cLin := Stuff(cLin,010,013,TRB->F2_SERIE)
    	cLin := Stuff(cLin,014,019,SUBSTR(TRB->F2_EMISSAO,3,2)+SUBSTR(TRB->F2_EMISSAO,5,2)+SUBSTR(TRB->F2_EMISSAO,7,2))
    	cLin := Stuff(cLin,020,022,STRZERO(nCont,3))
    	cLin := Stuff(cLin,023,039,STRTRAN(STRZERO(TRB->F2_VALBRUT,17),'.',''))
    	cLin := Stuff(cLin,040,040,'0')
    	cLin := Stuff(cLin,041,045,'0'+TRB->D2_CF)
    	cLin := Stuff(cLin,046,062,STRTRAN(STRZERO(TRB->F2_VALICM,17),'.',''))
    	cLin := Stuff(cLin,063,068,SUBSTR(TRB->F2_EMISSAO,3,2)+SUBSTR(TRB->F2_EMISSAO,5,2)+SUBSTR(TRB->F2_EMISSAO,7,2))
    	cLin := Stuff(cLin,069,070,'FA')
       	cLin := Stuff(cLin,071,087,STRTRAN(STRZERO(TRB->F2_VALIPI,17),'.',''))
       //	cLin := Stuff(cLin,080,090,STRZERO(TRB->A1_FILDST,3))
        cLin := Stuff(cLin,088,090,'018')
        cLin := Stuff(cLin,091,096,SUBSTR(TRB->C6_ENTREG,3,2)+SUBSTR(TRB->C6_ENTREG,5,2)+SUBSTR(TRB->C6_ENTREG,7,2))
    	cLin := Stuff(cLin,097,100,'    ')
    	cLin := Stuff(cLin,101,115,'              ')
   		cLin := Stuff(cLin,116,121,'000000')
   		cLin := Stuff(cLin,122,125,'0000')
   		cLin := Stuff(cLin,126,128,'   ')
    	fWrite(nHdl,cLin+CHR(13)+CHR(10))
        nTrans++
    Endif   

    If TRB->(RECNO())=1 
    	//NF2                                                       
    	cLin := Space(128)+cEOL                       
    	cLin := Stuff(cLin,001,003,'NF2')
    	cLin := Stuff(cLin,004,015,STRZERO(0,12))
    	cLin := Stuff(cLin,016,027,STRTRAN(STRZERO(TRB->F2_FRETE,12),'.',''))
    	cLin := Stuff(cLin,028,039,STRTRAN(STRZERO(TRB->F2_SEGURO,12),'.',''))
    	cLin := Stuff(cLin,040,051,STRZERO(0,12))
	    cLin := Stuff(cLin,052,063,STRTRAN(STRZERO(TRB->F2_BASEICM,12),'.',''))
    	cLin := Stuff(cLin,064,075,STRZERO(0,12))
    	cLin := Stuff(cLin,076,081,'      ')
    	cLin := Stuff(cLin,082,087,'      ')
    	cLin := Stuff(cLin,088,091,'    ')
    	cLin := Stuff(cLin,092,094,'   ')
    	cLin := Stuff(cLin,095,099,STRZERO(0,5))
        cLin := Stuff(cLin,100,128,'                            ')
    	fWrite(nHdl,cLin+CHR(13)+CHR(10))
        nTrans++
    Endif
    
    If TRB->(RECNO())>=1
    	//AE2     
    	cLin :=''                                                       
    	cLin := Space(128)+cEOL                        
    	cLin := Stuff(cLin,001,003,'AE2')
    	cLin := Stuff(cLin,004,006,'0' + TRB->D2_ITEM)
    	cLin := Stuff(cLin,007,018,TRB->C6_PEDCLI)  
    	cLin := Stuff(cLin,019,048,TRB->A7_CODCLI)
    	cLin := Stuff(cLin,049,057,STRTRAN(STRZERO(TRB->D2_QUANT,9),'.',''))
    	cLin := Stuff(cLin,058,059,TRB->D2_UM)
    	cLin := Stuff(cLin,060,069,TRB->B1_POSIPI)
    	cLin := Stuff(cLin,070,073,STRTRAN(STRZERO(TRB->D2_IPI,4),'.',''))
    	cLin := Stuff(cLin,074,085,STRTRAN(STRZERO(TRB->D2_PRCVEN,12),'.',''))
    	cLin := Stuff(cLin,086,094,STRTRAN(STRZERO(TRB->D2_QUANT,9),'.',''))
    	cLin := Stuff(cLin,095,096,TRB->D2_UM)
    	cLin := Stuff(cLin,097,105,STRTRAN(STRZERO(TRB->D2_QUANT,9),'.',''))
    	cLin := Stuff(cLin,106,107,TRB->A7_UMPROCL)
    	cLin := Stuff(cLin,108,108,'P')
    	cLin := Stuff(cLin,109,112,STRTRAN(STRZERO(TRB->D2_DESC,3),'.',''))
    	cLin := Stuff(cLin,113,123,STRTRAN(STRZERO(TRB->D2_DESCON,11),'.',''))
        cLin := Stuff(cLin,124,127,'    ')// Valdir Analisar Esse campo
   		cLin := Stuff(cLin,128,128,' ')
    	fWrite(nHdl,cLin+CHR(13)+CHR(10))
        nTrans:=nTrans+1
    Endif   
    
    If TRB->(RECNO())>=1
    	//AE4 
    	cLin :=''                                                      
    	cLin := Space(128)+cEOL                        
    	cLin := Stuff(cLin,001,003,'AE4')
    	cLin := Stuff(cLin,004,007,STRTRAN(STRZERO(TRB->D2_PICM,4),'.',''))
    	cLin := Stuff(cLin,008,024,STRTRAN(STRZERO(TRB->D2_BASEICM,17),'.',''))
    	cLin := Stuff(cLin,025,041,STRTRAN(STRZERO(TRB->D2_VALICM,17),'.',''))
        cLin := Stuff(cLin,042,058,STRTRAN(STRZERO(TRB->D2_VALIPI,17),'.',''))
    	cLin := Stuff(cLin,059,060,SUBSTR(TRB->D2_CLASFIS,2,3))
    	cLin := Stuff(cLin,061,090,'                            ')// Numero do desenho Nao encontrei o campo  (Tem o campo B1_CODENHO. Sera que?)
    	cLin := Stuff(cLin,091,096,'      ')// Data de validade do desenho Nao encontrei o campo(Tem o campo B1_DTADESE. Sera que?)
        cLin := Stuff(cLin,097,109,'             ')//  Nao encontrei o campo
        cLin := Stuff(cLin,110,114,'      ')// Nao encontrei o campo
        cLin := Stuff(cLin,115,115,'1')
        cLin := Stuff(cLin,116,127,STRTRAN(STRZERO(TRB->D2_TOTAL,12),'.',''))
   		cLin := Stuff(cLin,128,128,TRB->B1_ORIGEM)
    	fWrite(nHdl,cLin+CHR(13)+CHR(10))
        nTrans++
    Endif   
    
    TRB->(dbSkip())
EndDo
   If TRB->(RECNO())>=1
    	//FTP 
    	nTrans++
    	cLin :=''                                                      
    	cLin := Space(128)+cEOL                        
    	cLin := Stuff(cLin,001,003,'FTP')
    	cLin := Stuff(cLin,004,008,SUBSTR(TRB->F2_DOC,5,5))
    	cLin := Stuff(cLin,009,017,STRZERO(nTrans,9))
    	cLin := Stuff(cLin,018,034,STRTRAN(STRZERO(0,17),'.',''))
    	cLin := Stuff(cLin,035,035,'C')
    	cLin := Stuff(cLin,036,128,REPLICATE(' ',92))
    	fWrite(nHdl,cLin+CHR(13)+CHR(10))
    Endif 

fClose(nHdl)
Close(oGeraTxt)

Return
