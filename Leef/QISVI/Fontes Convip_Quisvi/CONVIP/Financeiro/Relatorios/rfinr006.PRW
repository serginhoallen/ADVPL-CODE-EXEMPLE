/* RELATÓRIO "MOVIMENTACAO BANCARIA POR NATUREZA" */
#include "FINR470.CH"
//#include "FiveWin.ch"
/********************
** FUNÇÃO PRINCIPAL *
********************/
User Function RFINR006()
/* Define Variaveis */
LOCAL wnrel,cString:="SE5"
LOCAL cDesc1  := "Este programa imprime o RELATORIO DA MOVIMENTACAO BANCARIA."
LOCAL cDesc2  := "POR NATUREZA"
LOCAL cDesc3  := ""

PRIVATE cabec1,cabec2,Tamanho:="M",m_pag:=1,aLinha:={ },nLastKey:=0
PRIVATE titulo   := OemToAnsi("MOVIMENTACAO BANCARIA POR NATUREZA") 
PRIVATE aReturn  := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administração"), 2, 2, 1, "",1 }
PRIVATE nomeprog := "RFINR006"
PRIVATE cPerg	 := "CVFN06"

/* Lê parâmetros / perguntas FIN620:
** mv_par01     - Da Natureza ?
** mv_par02     - Ate a Natureza ?
** mv_par03     - Do Banco ?
** mv_par04     - Ate o Banco ?
** mv_par05     - Da data digitação ?
** mv_par06     - Ate data digitação ? */
pergunte("RFIN06",.F.)

/* Envia controle para a função SETPRINT */
wnrel := "RFINR006"            //Nome Default do relatorio em Disco
WnRel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,Tamanho,"")

/* Envia controle para a funcao REPORTINI substituir as variaveis. */
If nLastKey == 27; Return; Endif
SetDefault(aReturn,cString)
If nLastKey == 27 ; Return; Endif
RptStatus({|lEnd| fImpMovNat(@lEnd,wnRel,cString)},titulo)
Return

/************************************************************
** Função: fImpMovNat - Movimentacao Bancaria por Natureza **
** Autor.: Joao Batista - Data: 26.03.2004                 **
************************************************************/
Static Function fImpMovNat(lEnd,wnRel,cString)
/* Variaveis privadas exclusivas deste programa */
local cChave,cIndex,cFil:=""
local nLin:=80
local cHisto:=""
PRIVATE cCondWhile, lAllFil :=.F.

/* Definição dos cabe‡alhos	*/
titulo := "MOVIMENTACAO BANCARIA POR NATUREZA"
cabec1 := "DA NATUREZA "+mv_par01+" A "+mv_par02+" - DO BANCO "+mv_par03+" A "+mv_par04+" - DE "+DTOC(mv_par05) + " A " +Dtoc(mv_par06)
cabec2 := "DATA     BCO AGENCIA CONTA      NATUREZA   BENEFICIARIO/DOCUMENTO/HISTORICO                                    ENTRADA         SAIDA"

nTipo  :=IIF(aReturn[4]==1,15,18)

cChave  := "E5_FILIAL+E5_NATUREZ+DTOS(E5_DTDIGIT)"
#IFNDEF TOP	/* dbf */

	dbSelectArea("SE5")
	dbSetOrder(1)
	cIndex	:= CriaTrab(nil,.f.)
	dbSelectArea("SE5")
	IndRegua("SE5",cIndex,cChave,,Nil,OemToAnsi("Selecionando registros..."))
	nIndex	:= RetIndex("SE5")
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndex+1)
	cFil:= Iif(lAllFil,"",xFilial("SE5"))
	dbSeek(cFil+mv_par01,.T.)
    cCondWhile := "!Eof() .And. E5_NATUREZ <= mv_par02"
    
#ELSE  /* topconnection */
	DbSelectArea("SE5")
	DbSetOrder(1)
	cCondWhile := " !Eof() "
	If	lAllFil
		cChave  := "E5_NATUREZ+DTOS(E5_DTDIGIT)"
	Else
		cChave  := "E5_FILIAL+E5_NATUREZ+DTOS(E5_DTDIGIT)"
	EndIf
	cOrder := SqlOrder(cChave)
	cQuery := "SELECT * "
	cQuery += " FROM " + RetSqlName("SE5") + " WHERE "
	cQuery += "	E5_FILIAL = '" + xFilial("SE5") + "'" + " AND "
	cQuery += " D_E_L_E_T_ <> '*' "
	cQuery += " AND E5_NATUREZ >=  '" + mv_par01 + "'" 
        cQuery += " AND E5_NATUREZ <=  '" + mv_par02 + "'"
	cQuery += " AND E5_BANCO >= '" + mv_par03   + "'"
	cQuery += " AND E5_BANCO <= '" + mv_par04   + "'"
	cQuery += " AND E5_DTDIGIT >=  '" + DTOS(mv_par05) + "'" 
        cQuery += " AND E5_DTDIGIT <=  '" + DTOS(mv_par06) + "'"
	cQuery += " AND E5_SITUACA <> 'C' "
	cQuery += " AND E5_VALOR <> 0 "
	cQuery += " ORDER BY " + cOrder
	cQuery := ChangeQuery(cQuery)
	dbCloseArea()
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE5', .T., .T.)
	dbgotop()
#ENDIF

SetRegua(RecCount())

/* Processa */
cFil := xFilial("SE5")
nVlrEnt:=nVlrSai:=nTotEnt:=nTotSai:=0  
cNat := SE5->E5_NATUREZ

While &(cCondWhile)

	if E5_NATUREZ < mv_par01 .or. E5_NATUREZ > mv_par02 .or. ;
       E5_BANCO < mv_par03 .or. E5_BANCO > mv_par04 .or. ;
	   E5_DTDIGIT < mv_par05 .or. E5_DTDIGIT > mv_par06 .or. ;
 	   E5_SITUACA == 'C' .or. E5_VALOR == 0 
 	   dbSkip()
 	   Loop
 	end   

	incRegua()
	

	cHisto := iif(!empty(SE5->E5_BENEF),AllTrim(SE5->E5_BENEF),"")
	if !empty(SE5->E5_BENEF) .AND. !empty(SE5->E5_NUMCHEQ)
		cHisto := ALLTRIM(cHisto)+"-Ch "+ALLTRIM(SE5->E5_NUMCHEQ)
	elseif !empty(SE5->E5_NUMCHEQ)
		cHisto := "Ch "+ALLTRIM(SE5->E5_NUMCHEQ)
	endif
	if !empty(SE5->E5_DOCUMEN) .and. !empty(cHisto)
		cHisto := cHisto + "-Dc "+ALLTRIM(SE5->E5_DOCUMEN)
	elseif !empty(SE5->E5_DOCUMEN)
	    cHisto := "Dc "+ALLTRIM(SE5->E5_DOCUMEN)
	endif
	if !empty(SE5->E5_HISTOR) .and. !empty(cHisto)
		cHisto := cHisto + "-"+ALLTRIM(SE5->E5_HISTOR)
	elseif !empty(SE5->E5_HISTOR)
		cHisto := "-"+ALLTRIM(SE5->E5_HISTOR)
	endif	
	IF !empty(SE5->E5_NUMERO) .and. !empty(cHisto)
		cHisto := cHisto +"-Dp "+;
			  iif(!empty(SE5->E5_PREFIXO),SE5->E5_PREFIXO+"-","")+ALLTRIM(SE5->E5_NUMERO)+;
			  iif(!empty(SE5->E5_PARCELA),"-"+SE5->E5_PARCELA,"")
	elseif !empty(SE5->E5_NUMERO)
		cHisto := "Dp "+;
			  iif(!empty(SE5->E5_PREFIXO),SE5->E5_PREFIXO+"-","")+ALLTRIM(SE5->E5_NUMERO)+;
			  iif(!empty(SE5->E5_PARCELA),"-"+SE5->E5_PARCELA,"")
	endif			  
	cHisto := alltrim(cHisto)

   	/* Impressao */
	if nLin > 65; nLin:=cabec(@titulo,cabec1,cabec2,nomeprog,tamanho,nTipo); endif
   
	/*
	** DATA     BCO AGENCIA CONTA      NATUREZA   BENEFICIARIO/DOCUMENTO/HISTORICO                                     ENTRADA         SAIDA"
	** LCTO
	** 99/99/99 XXX XXXXX   XXXXXXXXXX XXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99,999,999.99 99,999,999.99
	**           0         0         0         0         0         0         0         0         0         1         1         1         111        
	**           1         2         3         4         5         6         7         8         9         0         1         2         333
	** 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	*/
	nLin++

    /* verifica se houve quebra de chave e imprime total da natureza */
    if (cNat <> SE5->E5_NATUREZ ) .AND. ( nTotEnt > 0 .OR. nTotSai > 0 )
   	   SED->(dbseek(cFil+cNat))
   	   if nLin > 65; nLin:=cabec(@titulo,cabec1,cabec2,nomeprog,tamanho,nTipo); endif
   	   nLin:= nLin + 1
       @ nLin,000 psay "Total: " + cNat + alltrim(SED->ED_DESCRIC)
   	   @ nLin,105 psay transf(nVlrEnt,"@E 99,999,999.99")
       @ nLin,119 psay transf(nVlrSai,"@E 99,999,999.99")

       nVlrEnt := 0
       nVlrSai := 0   
   	   nLin:= nLin + 3       
    endif

   	@ nLin,000 psay dtoc(SE5->E5_DTDIGIT)
   	@ nLin,009 psay SE5->E5_BANCO
   	@ nLin,013 psay SE5->E5_AGENCIA
   	@ nLin,021 psay SE5->E5_CONTA
   	@ nLin,032 psay SE5->E5_NATUREZ
   	@ nLin,043 psay cHisto
   	@ nLin,iif(SE5->E5_RECPAG=="R",105,119) psay transf(SE5->E5_VALOR,"@E 99,999,999.99")

   	/* alimenta acumuladores */
   	if SE5->E5_RECPAG == "R"
	   nVlrEnt += SE5->E5_VALOR
	   nTotEnt += SE5->E5_VALOR
    else
   	   nVlrSai += SE5->E5_VALOR 	
   	   nTotSai += SE5->E5_VALOR 	
    endif
   
    /* avança ponteiro de registro no arquivo */
    
    cNat := SE5->E5_NATUREZ    
    dbskip()
    
enddo


if (cNat <> SE5->E5_NATUREZ ) .AND. ( nTotEnt > 0 .OR. nTotSai > 0 )
   SED->(dbseek(cFil+cNat))
   if nLin > 65; nLin:=cabec(@titulo,cabec1,cabec2,nomeprog,tamanho,nTipo); endif
   nLin:= nLin + 2
   @ nLin,000 psay "Total: " + cNat + alltrim(SED->ED_DESCRIC)
   @ nLin,105 psay transf(nVlrEnt,"@E 99,999,999.99")
   @ nLin,119 psay transf(nVlrSai,"@E 99,999,999.99")

   nVlrEnt := 0
   nVlrSai := 0   
   nLin:= nLin + 2        	  
endif


/* Imprime os totais de entradas e saidas */
if nLin <> 80
	if nLin > 65; nLin:=cabec(@titulo,cabec1,cabec2,nomeprog,tamanho,nTipo); endif
    nLin:= nLin + 2
	@ nLin,000 psay "Total Geral: " 
	@ nLin,105 psay transf(nTotEnt,"@E 99,999,999.99")
	@ nLin,119 psay transf(nTotSai,"@E 99,999,999.99")
endif

Set Device To Screen

#IFNDEF TOP
	dbSelectArea("SE5")
	RetIndex( "SE5" )
	If !Empty(cIndex)
		FErase (cIndex+OrdBagExt())
	Endif
	dbSetOrder(1)
#ELSE
   If TcSrvType() != "AS/400"
		dbSelectArea("SE5")
		dbCloseArea()
		ChKFile("SE5")
	   	dbSelectArea("SE5")
		dbSetOrder(1)
	Else
		dbSelectArea("SE5")
		RetIndex( "SE5" )
		If !Empty(cIndex)
			FErase (cIndex+OrdBagExt())
		Endif
		dbSetOrder(1)
	Endif
#ENDIF
If aReturn[5] = 1
	Set Printer To
	dbCommit()
	ourspool(wnrel)
Endif

MS_FLUSH()
Return
/******************************************************************
** DtSqlToDate: Transforma data do Topconnect em formato Clipper **
******************************************************************/
static function DtSqlToDate(cData)
return ctod(subs(cData,7,2)+"/"+subs(cData,5,2)+"/"+subs(cData,3,2))

