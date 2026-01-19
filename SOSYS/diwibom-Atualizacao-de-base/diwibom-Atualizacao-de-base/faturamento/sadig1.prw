/*

   PROGRAMA: SADIG1.PRW
   FUNCAO  : EXPORTAR DADOS PARA O SADIG EM FORMATO TEXTO
   DATA    : OUT/2002

*/

user function Sadig1()
cPerg := Padr("SADIG1",Len(SX1->X1_GRUPO))

ValidPerg()

If !Pergunte(cPerg,.t.)

   Return

EndIf

bBloco := {|lAbortPrin|ExpSadig()}

MSAGUARDE(bBloco, "Aguarde! Selecionando registros ... ",,.T.)

Return


*************************
static Function ExpSadig
*************************      

//Troca_Segunda_Unidade

cQuery :=          "SELECT F2_EMISSAO EMIS1, F2_EMISSAO EMIS2, '" + SUBSTR(SM0->M0_NOME,1,10) + "' EMPRESA, '"
cQuery := cQuery +        SUBSTR(SM0->M0_FILIAL,1,10) + "' FILIAL, SUBSTRING(X5_LINHA,1,20) X5_LINHA, B1_DESC, A1_NOME, A1_NREDUZ, "
cQuery := cQuery +        "A1_EST, E4_DESCRI, X5_CANAL, A1_MUN, "
cQuery := cQuery +        "A1_POTENCI, CASE WHEN ACY_GRPVEN IS NULL THEN '' ELSE ACY_DESCRI END ACY_DESCRI, "
cQuery := cQuery +        "ACY_DESCRI, A3_NREDUZ, "
cQuery := cQuery +        "CASE WHEN F4_DUPLIC = 'S' THEN 'VENDA' ELSE 'BONIF' END AS TIPOVENDA, "
cQuery := cQuery +        "F2_DOC, '        ' PLACA, "  
cQuery := cQuery +        "D2_COD, STR(D2_QUANT,12,2) D2_QUANT, STR(D2_QUANT * B1_DCONV,12,3) D2_QTLT, STR(D2_TOTAL,12,2) D2_TOTAL, STR(D2_ICMSRET,12,2) SUBS_TRIB, STR(D2_CUSTO1,12,2) CUSTO1, STR(D2_VALICM,12,2) IMPOSTOS, "
cQuery := cQuery +        "CASE WHEN A1_POSFREG  = 'S' THEN 'ATIV' ELSE 'INAT' END AS SITUACAO "

cQuery := cQuery + "FROM " + RetSqlName('SD2') + " D2, "
cQuery := cQuery           + RetSqlName('SF2') + " F2, "
cQuery := cQuery           + RetSqlName('SB1') + " B1, "
cQuery := cQuery           + RetSqlName('SF4') + " F4, "
cQuery := cQuery           + RetSqlName('SA1') + " A1 LEFT OUTER JOIN "
cQuery := cQuery           + RetSqlName('ACY') + " ACY ON A1_GRPVEN = ACY_GRPVEN, "
cQuery := cQuery           + RetSqlName('SE4') + " E4, "
cQuery := cQuery           + RetSqlName('SA3') + " A3, "

cQuery := cQuery           + "(SELECT X5_DESCRI X5_LINHA, X5_CHAVE X5_CHAVEL "
cQuery := cQuery           +  "FROM " + RetSqlName('SX5') + " X5 "
cQuery := cQuery           +  "WHERE X5.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery           +        "X5_TABELA = '03' AND "
cQuery := cQuery           +        "X5_FILIAL = '" + xFilial('SX5') + "') X5A, "

cQuery := cQuery           + "(SELECT X5_DESCRI X5_CANAL, X5_CHAVE X5_CHAVEC "
cQuery := cQuery           +  "FROM " + RetSqlName('SX5') + " X5 "
cQuery := cQuery           +  "WHERE X5.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery           +        "X5_TABELA = 'Z5' AND "
cQuery := cQuery           +        "X5_FILIAL = '" + xFilial('SX5') + "') X5B "

cQuery := cQuery + "WHERE D2.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "D2_DOC = F2_DOC AND "
cQuery := cQuery +       "D2_SERIE = F2_SERIE AND "
cQuery := cQuery +       "D2_FILIAL = '" + xFilial('SD2') + "' AND "

cQuery := cQuery +       "F2.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "F2_TIPO = 'N' AND "
cQuery := cQuery +       "F2_EMISSAO BETWEEN '" + dtos(mv_par01) + "' AND '" + dtos(mv_par02) + "' AND "
cQuery := cQuery +       "F2_FILIAL = '" + xFilial('SF2') + "' AND "

cQuery := cQuery +       "F4.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "F4_CODIGO = D2_TES AND "
cQuery := cQuery +       "F4_FILIAL = '" + xFilial('SF4') + "' AND "

cQuery := cQuery +       "A1.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "A1_COD = F2_CLIENTE AND "
cQuery := cQuery +       "A1_FILIAL = '" + xFilial('A12') + "' AND "

cQuery := cQuery +       "B1.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "B1_COD = D2_COD AND "
cQuery := cQuery +       "B1_FILIAL = '" + xFilial('SB1') + "' AND "

cQuery := cQuery +       "E4.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "E4_CODIGO = F2_COND AND "
cQuery := cQuery +       "E4_FILIAL = '" + xFilial('SE4') + "' AND "

cQuery := cQuery +       "A3.D_E_L_E_T_ <> '*' AND "
cQuery := cQuery +       "A3_COD = F2_VEND1 AND "
cQuery := cQuery +       "A3_FILIAL = '" + xFilial('SA3') + "' AND "

cQuery := cQuery +       "X5A.X5_CHAVEL =  B1_GRUPO AND "

cQuery := cQuery +       "X5B.X5_CHAVEC =  A1_CANAL "

DbuseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),'TRB',.T.,.f.)

copy to sadig
DbCloseArea()
DbuseArea(.t.,,'SADIG.DBF','TRB',.T.,.f.)

Processa( { ||_PoePlaca() } )

Return

*************************
static Function _PoePlaca 
*************************

ProcRegua(LastRec())
DbGoTop()

Do While !eof()

   _cpedido := Posicione('SD2',3,xFilial('SD2') + TRB->F2_DOC,'D2_PEDIDO')

   _cTransp := Posicione('SC5',1,xFilial('SC5') + _cpedido,'C5_TRANSP')

   _cPlaca := Posicione('SA4',1,xFilial('SA4') + _cTransp ,'A4_PLACA')

   DbSelectArea('TRB')

   RecLock('TRB',.f.)
   TRB->PLACA := _cPlaca
   MsUnLock()

   DbSkip()
   IncProc()

EndDo

cArq := 'SADIG.TXT'
copy to &cArq SDF

DbCloseArea()
Return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Cria Perguntas no SX1                                        �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
static Function ValidPerg
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Faturamento de     ?","Faturamento de     ?","Faturamento de     ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Faturamento ate    ?","Faturamento ate    ?","Faturamento ate    ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
	 If j<=Len(aRegs[i])
	    FieldPut(j,aRegs[i,j])
	 Endif
      Next
      MsUnlock()
   Endif
Next
DbSelectArea(cAlias)
Return
