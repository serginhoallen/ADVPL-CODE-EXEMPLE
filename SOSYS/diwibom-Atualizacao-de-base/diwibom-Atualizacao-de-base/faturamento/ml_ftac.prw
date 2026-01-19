#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥PROGRAMA  ≥ ml_ftac  ≥ Autor ≥ Eleandro Casagrande   ≥ Data ≥ Dez/2003 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Relatorio de Faturamento Vendedor/Cliente/Grupo            ≥±±
±±           ≥ busca as informacoes pelo acumulado de vendas SZY           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Utilizacao≥ Especifico para Divibom                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao Efetuada                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ 28/02/06 ≥ Eleandro      ≥Totais por grupo                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function ml_ftac()


//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Variaveis utilizadas para parametro          ≥
//≥ mv_par01      Mes  de                        ≥
//≥ mv_par02      Mes ate                        ≥
//≥ mv_par03      Ano  de                        ≥     
//≥ mv_par04      Ano ate                        ≥     
//≥ mv_par05      Vendedor de                    ≥
//≥ mv_par06      Vendedor ate                   ≥
//≥ mv_par07      Grupo de Produto de            ≥
//≥ mv_par08      Grupo de Produto Ate           ≥
//≥ mv_par09      Do Cliente                     ≥
//≥ mv_par10      Ate o Cliente                  ≥
//≥ mv_par11      Grupo de Cliente               ≥
//≥ mv_par12      Analitico/Sintetico            ≥
//≥ mv_par13      (A)tivos (I)nativos (T)odos    ≥
//≥ mv_par14      Sub Grupo de                   ≥
//≥ mv_par15      Sub Grupo Ate                  ≥
//≥ mv_par16      Coordenador  de                ≥
//≥ mv_par17      Coordenador ate                ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

cPerg   :=Padr("ML_FTA",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

aLinha  := aOrd  :={}
nLastKey:= 0
cbcont  := 0
li      := 80
m_pag   := 1
tamanho :="M"
cString :="SZY"
cbtxt   := space(10)
cabec1  :="GRUPO           DESCRICAO DO GRUPO                                       LITROS            R$        "
cabec2  := cabec3  :=""
cDesc1  := OemToAnsi("Este programa tem como objetivo, demostrar o faturamento por")
cDesc2  := OemToAnsi("Vend / Cliente / Grupo")
cDesc3  := OemToAnsi("Especifico Divibom")
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:= wnrel   :="ML_FTAC"

titulo  :="Faturamento por / Vend / Cliente / Grupo - Periodo de "+("01"+"/"+mv_par01+"/"+mv_par03)+;
                                                           " atÈ "+(DTOC(Lastday(CTOD("01/"+mv_par02+"/"+mv_par04))))
cCancel := "*** CANCELADO PELO OPERADOR ***"
SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
    Set Filter To
    Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
    Set Filter To
    Return
Endif

lAbortPrint := .F.
Processa( { || _ApendDB() } )	

RptStatus({|lAbortPrint| RptDetail() })

Return(.t.)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ML_FTAC   ∫Autor  ≥Microsiga           ∫ Data ≥  07/11/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
static Function _ApendDB()

aCampos   := {}
aArea     := {}
cAliasTmp := ""
cArq      := ""
cArqInd   := ""
cIndice   := ""
cQuery    := ""

AADD(aCampos, { "CODCLI"  ,"C", 06, 0 })
AADD(aCampos, { "NOMECLI" ,"C", 20, 0 })
AADD(aCampos, { "POTECLI" ,"C", 01, 0 })
AADD(aCampos, { "DTCACLI" ,"D", 08, 0 })
AADD(aCampos, { "CIDACLI" ,"C", 25, 0 })
AADD(aCampos, { "VEND"    ,"C", 06, 0 })
AADD(aCampos, { "TES"     ,"C", 01, 0 })
AADD(aCampos, { "GRUPO"   ,"C", 04, 0 })
AADD(aCampos, { "QUANT"   ,"N", 09, 2 })
AADD(aCampos, { "VALFAT"  ,"N", 15, 2 })
AADD(aCampos, { "VALICMS" ,"N", 09, 2 })
AADD(aCampos, { "LITROS"  ,"N", 09, 2 })

cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
cIndice := 'VEND+CODCLI+GRUPO'
dbUseArea(.T.,,cArq,"TMP",.F.,.F.)
IndRegua("TMP",cArqInd,cIndice,,,"Selecionando Registros ...")

cQuery := ""
cQuery += " SELECT A1.A1_COD, "
cQuery += "        A1.A1_NOME, "
cQuery += "        A1.A1_VEND, "
cQuery += "        ZY.ZY_GRUPO, "
cQuery += "        ZY.ZY_SUBGPO, "
cQuery += "        SUM(ZY.ZY_LITROS) AS LITROS, "
cQuery += "        SUM(ZY.ZY_VALOR) AS VALORFAT "
cQuery += "   FROM "+RetSqlName("SZY")+" ZY, "
cQuery += "        "+RetSqlName("SA1")+" A1 "
cQuery += "  WHERE ZY.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND ZY.ZY_FILIAL  = '"+XFILIAL("SZY")+"' "
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
cQuery += "    AND ZY.ZY_CLI     = A1.A1_COD "
cQuery += "    AND ZY.ZY_ANO+ZY.ZY_MES     BETWEEN '"+MV_PAR03+MV_PAR01+"' AND '"+MV_PAR04+MV_PAR02+"' "
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
cQuery += "    AND ZY.ZY_GRUPO   BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
cQuery += "    AND ZY.ZY_SUBGPO  BETWEEN '"+MV_PAR14+"' AND '"+MV_PAR15+"' "
cQuery += "    AND A1.A1_COORDE  BETWEEN '"+MV_PAR16+"' AND '"+MV_PAR17+"' "
 
// se considerar intervalo de cliente
If ( val(mv_par09) <> 0 .and. val(mv_par10) <> 0 .and. val(mv_par11) == 0 )
   cQuery += "    AND A1.A1_COD BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
Endif 

// 
If !EMPTY(mv_par11)
   cQuery += "    AND A1.A1_GRPVEN = '"+MV_PAR11+"' "  
EndIf

// consideracoes sobre o status da posicao do cliente       		
if mv_par13 == 1
   // ativos
   cQuery += "    AND A1.A1_POSFREG <> 'N' "
elseif mv_par13 == 2
   // inativos
   cQuery += "    AND A1.A1_POSFREG <> 'S' "    
endif    
	
cQuery += " GROUP BY A1.A1_VEND, "
cQuery += "          A1.A1_COD, "
cQuery += "          A1.A1_NOME, "
cQuery += "          ZY.ZY_GRUPO, "
cQuery += "          ZY.ZY_SUBGPO "
cQuery += " ORDER BY A1.A1_VEND, "
cQuery += "          A1.A1_COD, "
cQuery += "          A1.A1_NOME, "
cQuery += "          ZY.ZY_GRUPO, "
cQuery += "          ZY.ZY_SUBGPO "
//cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"QUERY1",.f.,.f.)

DbSelectArea("QUERY1")
DbGoTop()
While !eof()
   DbSelectArea("TMP")
   RecLock("TMP",.t.)
   TMP->CODCLI  := QUERY1->A1_COD
   TMP->NOMECLI := QUERY1->A1_NOME
   TMP->VEND    := QUERY1->A1_VEND 
   TMP->GRUPO   := QUERY1->ZY_GRUPO
   TMP->VALFAT  := QUERY1->VALORFAT
   TMP->LITROS  := QUERY1->LITROS
   MsUnLock()
   DbSelectArea("QUERY1")
   DbSkip()                        
   IncProc()
EndDo
DbSelectArea("QUERY1")
DbCloseArea()

//u_showtrb("TMP")

//BUSCA E RETIRA OS VALORES DAS DEVOLUCOES DO ARQUIVO TEMPORARIO
/*
aArea := GetArea()
cAliasTmp := GetNextAlias()
cQuery := ""
cQuery += " SELECT A3.A3_COD, "
cQuery += "        D1.D1_GRUPO, "
cQuery += "        SUM(D1.D1_QTSEGUM) AS LITROS, "
cQuery += "        SUM(D1.D1_TOTAL) AS VLRDEV "
cQuery += "   FROM "+RetSqlName("SA3")+" A3, "
cQuery += "        "+RetSqlName("SD1")+" D1, "
cQuery += "        "+RetSqlName("SA1")+" A1  "
cQuery += "  WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "    AND A3.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D_E_L_E_T_ = '' "
cQuery += "    AND A1.D_E_L_E_T_ = '' "
cQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery += "    AND A1.A1_VEND    = A3.A3_COD "
cQuery += "    AND D1.D1_TIPO    = 'D' "
cQuery += "    AND D1.D1_TES     = '005' "
cQuery += "    AND A1.A1_VEND    BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
cQuery += "    AND A1.A1_COORDE  BETWEEN '"+MV_PAR16+"' AND '"+MV_PAR17+"'"
// se considerar intervalo de cliente
If ( val(mv_par09) <> 0 .and. val(mv_par10) <> 0 .and. val(mv_par11) == 0 )
   cQuery += "    AND A1.A1_COD BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
EndIf
If !EMPTY(mv_par11)
   cQuery += "    AND A1.A1_GRPVEN = '"+MV_PAR11+"' "  
EndIf
// consideracoes sobre o status da posicao do cliente       		
if mv_par13 == 1
   // ativos
   cQuery += "    AND A1.A1_POSFREG <> 'N' "
elseif mv_par13 == 2
   // inativos
   cQuery += "    AND A1.A1_POSFREG <> 'S' "    
endif    
cQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"

cQuery += "    AND ZY.ZY_GRUPO   BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
cQuery += "    AND ZY.ZY_SUBGPO  BETWEEN '"+MV_PAR14+"' AND '"+MV_PAR15+"'"	
cQuery += " GROUP BY A1.A1_VEND, "
cQuery += "          A1.A1_COD, "
cQuery += "          A1.A1_NOME, "
cQuery += "          ZY.ZY_GRUPO, "
cQuery += "          ZY.ZY_SUBGPO "
cQuery += " ORDER BY A1.A1_VEND, "
cQuery += "          A1.A1_COD, "
cQuery += "          A1.A1_NOME, "
cQuery += "          ZY.ZY_GRUPO, "
cQuery += "          ZY.ZY_SUBGPO "

cQuery += " GROUP BY A3.A3_COD, "
cQuery += "          D1.D1_GRUPO "
cQuery += " ORDER BY A3.A3_COD, "
cQuery += "          D1.D1_GRUPO "

DbSelectArea("TMP")
DbSetOrder(1)
Do While !Eof()
   
   
   
   DbSelectArea("TMP")
   DbSkip()
   
EndDo
*/

Return
		

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ML_FTAC   ∫Autor  ≥Microsiga           ∫ Data ≥  07/11/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥                                                            ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function RptDetail()

DbSelectArea("TMP")
DbGoTop()

//u_showtrb("TMP")
titulo  :="Faturamento por / Vend / Cliente / Grupo - Periodo de "+("01"+"/"+mv_par01+"/"+mv_par03)+;
                                                           " atÈ "+(DTOC(Lastday(CTOD("01/"+mv_par02+"/"+mv_par04))))
_cGrupo   := Space(04)
_cCliente := _cVend  := Space(06)

aTotGrp	 := {0,0,0,0}
aTotCli	 := {0,0,0,0}
aTotSet	 := {0,0,0,0}
aTotZon	 := {0,0,0,0}
aTotGer   := {0,0,0,0}
_ntotcli  := 0

_ntotg01  := 0
_ntotg02  := 0
_ntotg03  := 0
_ntotg06  := 0
_ntotg05  := 0
_ntotg07  := 0

do while ! eof ()

   If lAbortPrint
      li := li+1
      @ li,000 Psay cCancel
      li := li+1
      exit
   EndIf
	
   IncProc()

   If Li>=60
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      @ li, 000 psay "Periodo de: "+mv_par01 + "/" + mv_par03 + " ate " + mv_par02 + "/" + mv_par04
      li++      
   Endif
  
   If TMP->VEND <> _cVend
      @ Li,000 Psay "Vendedor  : "+TMP->VEND+" - "+AllTrim(Posicione("SA3",1,xFilial("SA3")+TMP->VEND,"A3_NOME"))
      Li := Li + 1
      _cVend := TMP->VEND
   Endif
   
   If TMP->CODCLI <> _cCliente
      _cPotCli := ""
      _cCidCli := ""
      _dDtaCli := ctod("") 
      dbselectarea("SA1")
      if dbseek(xFilial("SA1")+TMP->CODCLI)
         //_cPotCli := SA1->A1_POTENCI
         _cCidCli := SA1->A1_MUN
         _dDtaCli := SA1->A1_DTCAD
      endif   
      DbSelectArea("TMP")
      @ Li,000 Psay "Cliente: "+TMP->CODCLI+" - "+TMP->NOMECLI + /*space(5) + "Pot: "+ _cPotCli + */space(5) + "Cli Desde: "+dtoc(_dDtaCli) + space(5) + "Cidade: "+_cCidCli
      Li := Li + 1
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif
      _cCliente := TMP->CODCLI
      _ntotcli  := _ntotcli + 1
   Endif

   If TMP->GRUPO <> _cGrupo
     
      @ Li,000 Psay "Grupo  : "+TMP->GRUPO+" - "+AllTrim(fBuscaCpo("SBM",1,xFilial("SBM")+TMP->GRUPO,"BM_DESC"))
      Li := Li + 1
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif
      _cGrupo := TMP->GRUPO
   Endif


   If mv_par12 == 1 
      // a n a l i t i c o

      @ Li, 000 Psay TMP->GRUPO
      @ Li, 069 Psay TMP->LITROS  Picture "@E 999,999.99"
      @ Li, 082 Psay TMP->VALFAT  Picture "@E 9999,999.99"
      Li := Li + 1                                         
      
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif
	
      For x:=1 to 4
          aTotGrp[x] := aTotGrp[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotCli[x] := aTotCli[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotSet[x] := aTotSet[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotZon[x] := aTotZon[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotGer[x] := aTotGer[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
      Next


      // totais dos grupos 
      _ntotg01 := _ntotg01 + iif(tmp -> grupo = "0001", tmp -> litros , 0 )
      _ntotg02 := _ntotg02 + iif(tmp -> grupo = "0002", tmp -> litros , 0 ) 
      _ntotg03 := _ntotg03 + iif(tmp -> grupo = "0003", tmp -> litros , 0 )
      _ntotg06 := _ntotg06 + iif(tmp -> grupo = "0006", tmp -> litros , 0 )
      _ntotg05 := _ntotg05 + iif(tmp -> grupo = "0005", tmp -> litros , 0 ) //cobertura karo
      _ntotg07 := _ntotg07 + iif(tmp -> grupo = "0007", tmp -> litros , 0 ) //multipack

      DbSkip()
   
      If TMP->GRUPO <> _cGrupo .or. eof() .or. TMP->CODCLI <> _cCliente
         @ Li,000 Psay "Total do Grupo  : "+_cGrupo
         @ Li, 069 Psay aTotGrp[2] Picture "@E 999,999.99"
         @ Li, 082 Psay aTotGrp[3] Picture "@E 9999,999.99"
         aTotGrp := {0,0,0,0}
         _cGrupo := 'zxcv'
         Li := Li + 2
         If Li>=60
            cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
         Endif
      Endif

   Else 
     
      // s i n t e t i c o

      For x:=1 to 4
          aTotGrp[x] := aTotGrp[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotCli[x] := aTotCli[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotSet[x] := aTotSet[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotZon[x] := aTotZon[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
          aTotGer[x] := aTotGer[x]+iif(x==1,QUANT,iif(x==2,LITROS,iif(x==3,VALFAT,VALICMS)))
      Next
	

      // totais dos grupos 
      _ntotg01 := _ntotg01 + iif(tmp -> grupo = "0001", tmp -> litros , 0 )
      _ntotg02 := _ntotg02 + iif(tmp -> grupo = "0002", tmp -> litros , 0 ) 
      _ntotg03 := _ntotg03 + iif(tmp -> grupo = "0003", tmp -> litros , 0 )
      _ntotg06 := _ntotg06 + iif(tmp -> grupo = "0006", tmp -> litros , 0 )
      _ntotg05 := _ntotg05 + iif(tmp -> grupo = "0005", tmp -> litros , 0 ) //cobertura karo
      _ntotg07 := _ntotg07 + iif(tmp -> grupo = "0007", tmp -> litros , 0 ) //multipack                           

      DbSkip()
   
      If TMP->GRUPO <> _cGrupo .or. eof() .or. TMP->CODCLI <> _cCliente
         Li := Li - 1
         If Li>=60
            cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
         Endif
         @ Li, 069 Psay aTotGrp[2] Picture "@E 999,999.99"
         @ Li, 082 Psay aTotGrp[3] Picture "@E 9999,999.99"

         aTotGrp := {0,0,0,0}
         _cGrupo := 'zxcv'
         Li := Li + 1
         If Li>=60
            cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
         Endif         
      Endif

   Endif

   If TMP->CODCLI <> _cCliente
      @ Li,000 Psay "Total do Cliente: "
      @ Li, 069 Psay aTotCli[2] Picture "@E 999,999.99"
      @ Li, 082 Psay aTotCli[3] Picture "@E 9999,999.99"

      Li := Li + 1
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif
      @ Li,00 pSay replicate('-',132)
      aTotCli := {0,0,0,0}
      
      Li := Li + 1
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif
   Endif

   If TMP->VEND <> _cVend
      @ Li,000 Psay "Total do Vendedor  : "+_cVend
      @ Li, 069 Psay aTotSet[2] Picture "@E 999,999.99"
      @ Li, 082 Psay aTotSet[3] Picture "@E 9999,999.99"
      Li := Li + 2
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif
      @ Li,00 pSay replicate('==',61)
      aTotSet := {0,0,0,0}
      Li := Li + 2
      If Li>=60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      Endif      
                  
   Endif
   
End

If !lAbortPrint
   Li := Li + 1
   If Li>=60
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
   Endif
   @ Li, 000 Psay "Total Geral     : "
   @ Li, 068 Psay aTotGer[2] Picture "@E 9999,999.99"
   @ Li, 081 Psay aTotGer[3] Picture "@E 99999,999.99"
EndIf


li++
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif

@ li, 000 PSAY "Total clientes selecionados --> "+transform(_nTotcli,  "99999")

li++
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "--------------- RESUMO ----------------"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "IMPULSE"
@ li, 030 PSAY _ntotg01  picture "999,999.99"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "TAKE HOME"
@ li, 030 PSAY _ntotg02  picture "999,999.99"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "SCOOPING"
@ li, 030 PSAY _ntotg03  picture "999,999.99"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "CARTE DOR"
@ li, 030 PSAY _ntotg06  picture "999,999.99"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "COBERTURA KARO"
@ li, 030 PSAY _ntotg05  picture "999,999.99"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif
@ li, 000 PSAY "MULTIPACK"
@ li, 030 PSAY _ntotg07  picture "999,999.99"
li++
If Li>=60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
Endif

DbSelectArea("TMP")
DbCloseArea()

If ( Li != 80 )
   roda(cbcont,cbtxt,tamanho)
EndIf

If ( aReturn[5]==1 )
   Set Print to
   dbCommitall()
   ourspool(wnrel)
EndIf

MS_Flush()

Return



*************************
static Function ValidPerg
*************************
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Mes  de            ?","Mes  de            ?","Mes  de            ?","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Mes ate            ?","Mes ate            ?","Mes ate            ?","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Ano  de            ?","Ano  de            ?","Ano  de            ?","mv_ch3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Ano ate            ?","Ano ate            ?","Ano ate            ?","mv_ch4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Vendedor  de       ?","Vendedor  de       ?","Vendedor  de       ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06","Vendedor ate       ?","Vendedor ate       ?","Vendedor ate       ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07","Grupo  de          ?","Grupo  de          ?","Grupo  de          ?","mv_ch7","C",04,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"08","Grupo ate          ?","Grupo ate          ?","Grupo ate          ?","mv_ch8","C",04,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"09","Cliente  de        ?","Cliente  de        ?","Cliente  de        ?","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"10","Cliente ate        ?","Cliente ate        ?","Cliente ate        ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"11","Grupo de cliente   ?","Grupo de cliente   ?","Grupo de cliente   ?","mv_chb","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
AADD(aRegs,{cPerg,"12","Analitico/Sintetico?","Analitico/Sintetico?","Analitico/Sintetico?","mv_chc","N",01,0,0,"C","","mv_par12","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13","Clientes A/I/T     ?","Clientes A/I/T     ?","Clientes A/I/T     ?","mv_chd","N",01,0,0,"C","","mv_par13","Ativos","","","","","Inativos","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"14","Sub Grupo de       ?","Sub Grupo de       ?","Sub Grupo de       ?","mv_che","C",02,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","Z6 ",""})
AADD(aRegs,{cPerg,"15","Sub Grupo ate      ?","Sub Grupo ate      ?","Sub Grupo ate      ?","mv_chf","C",02,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","Z6 ",""})
AADD(aRegs,{cPerg,"16","Coordenador  de    ?","Coordenador  de    ?","Coordenador  de    ?","mv_chg","C",06,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"17","Coordenador ate    ?","Coordenador ate    ?","Coordenador ate    ?","mv_chh","C",06,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
//AADD(aRegs,{cPerg,"18","Devolucoes de      ?","Devolucoes  de     ?","Devolucoes  de     ?","mv_chi","D",08,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//AADD(aRegs,{cPerg,"19","Devolucoes ate     ?","Devolucoes ate     ?","Devolucoes ate     ?","mv_chj","D",08,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
    RecLock('SX1',!DbSeek(cPerg+aRegs[i,2]))
    For j:=1 to FCount()
        If j <= Len(aRegs[i]) .and. !(left(alltrim(FieldName(j)),6) $ 'X1_PRE/X1_CNT')
           FieldPut(j,aRegs[i,j])
        EndIf
    Next
    MsUnlock()
Next
DbSelectArea(cAlias)

Return