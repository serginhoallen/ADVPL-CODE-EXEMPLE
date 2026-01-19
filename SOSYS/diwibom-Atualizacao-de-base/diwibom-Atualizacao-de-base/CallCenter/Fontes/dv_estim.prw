#INCLUDE "TOPCONN.CH"
#include "rwmake.ch"

User Function DV_ESTIM()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_ESTIM ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gerar as estimativas de venda por produto                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 28.04.06 ³ Eleandro      ³Implementacao de produtos novos sem movto   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

@ 100,000 TO 320,540 DIALOG oDlg TITLE "Processar as estimativas de venda"
@ 010,005 TO 060,265
@ 035,035 SAY "Esta rotina processa as estimativas de venda dos vendedores"
@ 070,020 BUTTON "_Estimativa"                SIZE 80,20 ACTION U_DV_ES01()
@ 070,170 BUTTON "_Sair"                      SIZE 70,20 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg Centered





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ DV_ES01  ³ Autor ³ Eleandro Casagrande   ³ Data ³  Ago/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processamento das estimativas de venda                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_ES01()

cPerg := Padr("DVES01",Len(SX1->X1_GRUPO))

validPerg()

if pergunte(cPerg,.T.)    

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Processa os registros conforme condicoes especificadas        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Processa( {||Prc_Regis()} , "Processando registros..." )

endif

return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PRC_REGIS ³ Autor ³ Eleandro Casagrande  ³ Data ³  Ago/2005  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processamento dos registros                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PRC_REGIS() 

// verifica se ja nao gerou a estimativa para os parametros selecionados
_nDivide := 0

dbselectarea("SZM")
dbsetorder(1)
if dbseek(xFilial("SZM") + mv_par01 + mv_par02 )
   msgalert ("Vendedor e ANO/MES ja foram geradas estimativas !!!","Atencao")
   return
endif   
                                            
                        
// considera mes/ano parametro 04                      
if mv_par04 <> space(06)

   _nDivide := _nDivide + 1

   //Troca_Segunda_Unidade
   dbselectarea("SB1")
   dbsetorder(1)
   if dbseek(xFilial("SB1") + sd2 -> d2_cod )
      _nQtAtin := round(sd2 -> d2_quant * sb1 -> b1_dconv,3)
   endif   

   //Troca_Segunda_Unidade
   cQuery := "SELECT D2.D2_GRUPO AS GRUPO, D2.D2_COD AS CODPROD, B1.B1_DESC NOMPROD, SUM(D2.D2_QUANT) AS QUANT, "
   cQuery := cQuery + " SUM(D2.D2_TOTAL) AS VALFAT , SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS" //SUM(D2.D2_QTSEGUM) AS LITROS "
   cQuery := cQuery + " FROM " 
   cQuery := cQuery + RetSqlName("SD2") + " D2 (nolock),"
   cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock),"
   cQuery := cQuery + RetSqlName("SF2") + " F2 (nolock),"
   cQuery := cQuery + RetSqlName("SF4") + " F4 (nolock),"
   cQuery := cQuery + RetSqlName("SA1") + " A1 (nolock) "

   cQuery := cQuery + " WHERE D2.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND B1.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND F2.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND F4.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND A1.D_E_L_E_T_ <> '*'"

   cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
   cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
   cQuery := cQuery + " AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
   cQuery := cQuery + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"'"
   cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
   cQuery := cQuery + " AND F4.F4_CODIGO BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"

   cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD"
   cQuery := cQuery + " AND D2.D2_TES = F4.F4_CODIGO"
   cQuery := cQuery + " AND D2.D2_DOC = F2.F2_DOC"
   cQuery := cQuery + " AND D2.D2_SERIE = F2.F2_SERIE"
   
   cQuery := cQuery + " AND D2.D2_CLIENTE = F2.F2_CLIENTE"
   cQuery := cQuery + " AND D2.D2_LOJA    = F2.F2_LOJA"
   cQuery := cQuery + " AND A1.A1_COD     = F2.F2_CLIENTE"
   cQuery := cQuery + " AND A1.A1_LOJA    = F2.F2_LOJA"
   cQuery := cQuery + " AND A1.A1_VEND    = '"+MV_PAR01+"' "

   cQuery := cQuery + " AND LEFT(D2.D2_EMISSAO,6) = '"+MV_PAR04+"' "
   cQuery := cQuery + " AND B1.B1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
   cQuery := cQuery + " AND B1.B1_GRUPO <> '0004' "
   cQuery := cQuery + " AND B1.B1_GRUPO <> '0005' "
   cQuery := cQuery + " AND B1.B1_ENVDMIS = 'S' "
   cQuery := cQuery + " AND B1.B1_MSBLQL <> 'S' "
   		
   cQuery := cQuery + " GROUP BY D2.D2_GRUPO,B1.B1_DESC, D2.D2_COD"

   DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP1",.f.,.f.)

endif


 
// considera mes/ano parametro 05
if mv_par05 <> space(06)
 
   _nDivide := _nDivide + 1

   cQuery := "SELECT D2.D2_GRUPO AS GRUPO, D2.D2_COD AS CODPROD, B1.B1_DESC NOMPROD, SUM(D2.D2_QUANT) AS QUANT, "
   cQuery := cQuery + " SUM(D2.D2_TOTAL) AS VALFAT , SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS" //SUM(D2.D2_QTSEGUM) AS LITROS "
   cQuery := cQuery + " FROM " 
   cQuery := cQuery + RetSqlName("SD2") + " D2 (nolock),"
   cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock),"
   cQuery := cQuery + RetSqlName("SF2") + " F2 (nolock),"
   cQuery := cQuery + RetSqlName("SF4") + " F4 (nolock),"
   cQuery := cQuery + RetSqlName("SA1") + " A1 (nolock) "
   
   cQuery := cQuery + " WHERE D2.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND B1.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND F2.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND F4.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + "   AND A1.D_E_L_E_T_ <> '*'"

   cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
   cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
   cQuery := cQuery + " AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
   cQuery := cQuery + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"'"
   cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
   cQuery := cQuery + " AND F4.F4_CODIGO BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"

   cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD"
   cQuery := cQuery + " AND D2.D2_TES = F4.F4_CODIGO"
   cQuery := cQuery + " AND D2.D2_DOC = F2.F2_DOC"
   cQuery := cQuery + " AND D2.D2_SERIE = F2.F2_SERIE"
   
   cQuery := cQuery + " AND D2.D2_CLIENTE = F2.F2_CLIENTE"
   cQuery := cQuery + " AND D2.D2_LOJA    = F2.F2_LOJA"
   cQuery := cQuery + " AND A1.A1_COD     = F2.F2_CLIENTE"
   cQuery := cQuery + " AND A1.A1_LOJA    = F2.F2_LOJA"

   cQuery := cQuery + " AND LEFT(D2.D2_EMISSAO,6) = '"+MV_PAR05+"' "
   cQuery := cQuery + " AND B1.B1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
   cQuery := cQuery + " AND A1.A1_VEND = '"+MV_PAR01+"'"
   cQuery := cQuery + " AND B1.B1_GRUPO <> '0004' "
   cQuery := cQuery + " AND B1.B1_GRUPO <> '0005' "
   cQuery := cQuery + " AND B1.B1_ENVDMIS = 'S' "
   cQuery := cQuery + " AND B1.B1_MSBLQL <> 'S' "
		
   cQuery := cQuery + " GROUP BY D2.D2_GRUPO,B1.B1_DESC, D2.D2_COD"

   DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.f.,.f.)

endif


// considera mes/ano parametro 06
if mv_par06 <> space(06)
 
   _nDivide := _nDivide + 1

   cQuery := "SELECT D2.D2_GRUPO AS GRUPO, D2.D2_COD AS CODPROD, B1.B1_DESC NOMPROD, SUM(D2.D2_QUANT) AS QUANT, "
   cQuery := cQuery + " SUM(D2.D2_TOTAL) AS VALFAT , SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS " //SUM(D2.D2_QTSEGUM) AS LITROS 
   cQuery := cQuery + " FROM " 
   cQuery := cQuery + RetSqlName("SD2") + " D2 (nolock),"
   cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock)," 
   cQuery := cQuery + RetSqlName("SF2") + " F2 (nolock),"
   cQuery := cQuery + RetSqlName("SF4") + " F4 (nolock),"
   cQuery := cQuery + RetSqlName("SA1") + " A1 (nolock) "
   
   cQuery := cQuery + " WHERE D2.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + " AND B1.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + " AND F2.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + " AND F4.D_E_L_E_T_ <> '*'"
   cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*'"

   cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
   cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
   cQuery := cQuery + " AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
   cQuery := cQuery + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"'"
   cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
   cQuery := cQuery + " AND F4.F4_CODIGO BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "'"

   cQuery := cQuery + " AND D2.D2_COD   = B1.B1_COD"
   cQuery := cQuery + " AND D2.D2_TES   = F4.F4_CODIGO"
   cQuery := cQuery + " AND D2.D2_DOC   = F2.F2_DOC"
   cQuery := cQuery + " AND D2.D2_SERIE = F2.F2_SERIE"

   cQuery := cQuery + " AND D2.D2_CLIENTE = F2.F2_CLIENTE"
   cQuery := cQuery + " AND D2.D2_LOJA    = F2.F2_LOJA"
   cQuery := cQuery + " AND A1.A1_COD     = F2.F2_CLIENTE"
   cQuery := cQuery + " AND A1.A1_LOJA    = F2.F2_LOJA"

   cQuery := cQuery + " AND LEFT(D2.D2_EMISSAO,6) = '"+MV_PAR06+"' "
   cQuery := cQuery + " AND B1.B1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
   cQuery := cQuery + " AND A1.A1_VEND = '"+MV_PAR01+"'"
   cQuery := cQuery + " AND B1.B1_GRUPO <> '0004' "
   cQuery := cQuery + " AND B1.B1_GRUPO <> '0005' "
   cQuery := cQuery + " AND B1.B1_ENVDMIS = 'S' "
   cQuery := cQuery + " AND B1.B1_MSBLQL <> 'S' "
		
   cQuery := cQuery + " GROUP BY D2.D2_GRUPO,B1.B1_DESC, D2.D2_COD"

   DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.f.,.f.)

endif

                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Trabalho para acumular as quantidades geradas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {}
AADD(aCampos, { "CAM001","C",  15,0 })   // Codigo do produto
AADD(aCampos, { "CAM002","N",  12,2 })   // Quantidade em Caixas ou UN
AADD(aCampos, { "CAM003","N",  12,2 })   // Quantidade em R$  
AADD(aCampos, { "CAM004","N",  12,2 })   // Quantidade em Ton
AADD(aCampos, { "CAM005","N",  12,2 })   // Quantidade em Litros
		
cCOc := CriaTrab(aCampos,.T.)
DbUseArea(.T.,,cCOc,"ARQTM",.f.,.F.)
IndRegua("ARQTM",cCOc,"CAM001",,,"Selecionando Registros...")


// considera mes/ano parametro 04                      
if mv_par04 <> space(06)
   // gera arquivo de trabalho com os dados da query 01
   dbselectarea("TMP1")
   dbgotop()
   do while ! eof ()
      incproc("Gerando arquivo de trabalho 1"+strzero(recno(),5) )
      _cCodpro := CODPROD
      _nQuanti := QUANT
      _nValFat := VALFAT
      _nLitros := LITROS
      dbselectarea("ARQTM")
      if !dbseek(_cCodpro)
         reclock("ARQTM", .t.)
         CAM001 := _cCodpro
         CAM002 := _nQuanti
         CAM003 := _nValFat
         CAM004 := _nLitros
         msunlock()
      else
         reclock("ARQTM", .f. )
         CAM002 := CAM002 + _nQuanti
         CAM003 := CAM003 + _nValFat
         CAM004 := CAM004 + _nLitros
         msunlock()               
      endif
      dbselectarea("TMP1")
      dbskip()
   enddo
endif   
    

// considera mes/ano parametro 05                      
if mv_par05 <> space(06)
   // gera arquivo de trabalho com os dados da query 02
   dbselectarea("TMP2")
   dbgotop()
   do while ! eof ()
      incproc("Gerando arquivo de trabalho 2"+strzero(recno(),5) )
      _cCodpro := CODPROD
      _nQuanti := QUANT
      _nValFat := VALFAT
      _nLitros := LITROS
      dbselectarea("ARQTM")
      if !dbseek(_cCodpro)
         reclock("ARQTM", .t.)
         CAM001 := _cCodpro
         CAM002 := _nQuanti
         CAM003 := _nValFat
         CAM004 := _nLitros
         msunlock()
      else
         reclock("ARQTM", .f. )
         CAM002 := CAM002 + _nQuanti
         CAM003 := CAM003 + _nValFat
         CAM004 := CAM004 + _nLitros
         msunlock()               
      endif
      dbselectarea("TMP2")
      dbskip()
   enddo
endif   



// considera mes/ano parametro 06                      
if mv_par06 <> space(06)
   // gera arquivo de trabalho com os dados da query 03
   dbselectarea("TMP3")
   dbgotop()
   do while ! eof ()
      incproc("Gerando arquivo de trabalho 3"+strzero(recno(),5) )
      _cCodpro := CODPROD
      _nQuanti := QUANT
      _nValFat := VALFAT
      _nLitros := LITROS
      dbselectarea("ARQTM")
      if !dbseek(_cCodpro)
         reclock("ARQTM", .t.)
         CAM001 := _cCodpro
         CAM002 := _nQuanti
         CAM003 := _nValFat
         CAM004 := _nLitros
         msunlock()
      else
         reclock("ARQTM", .f. )
         CAM002 := CAM002 + _nQuanti
         CAM003 := CAM003 + _nValFat
         CAM004 := CAM004 + _nLitros
         msunlock()               
      endif
      dbselectarea("TMP3")
      dbskip()
   enddo
endif   



// busco as informacoes acumuladas para aplicar a geracao dos registros das estimativas de venda

dbselectarea("ARQTM")
dbgotop()
do while ! eof ()
   incproc("Incluindo as estimativas de venda..."+strzero(recno(),5) )           

   _nDinhe   := 0                         
   _nPesoB   := posicione("SB1",1,xFilial("SB1") + ARQTM -> CAM001, "B1_PESBRU")
   _nDinhe   := posicione("DA1",1,xFilial("DA1") + MV_PAR03 + SZM->ZM_COD, "DA1_PRCVEN" )
   _cAtivo   := iif( posicione("SB1",1,xFilial("SB1") + ARQTM -> CAM001, "B1_MSBLQL") == "S", "N", "S" )
   _cEnvdmis := posicione("SB1",1,xFilial("SB1") + ARQTM -> CAM001, "B1_ENVDMIS")

   dbselectarea("SZM")
   reclock("SZM", .t. )
   SZM->ZM_FILIAL  := xFilial("SZM")
   SZM->ZM_VEND    := mv_par01 
   SZM->ZM_NOME    := posicione("SA3",1, xFilial("SA3") + mv_par01, "A3_NOME" )
   SZM->ZM_ANOMES  := mv_par02
   SZM->ZM_TABPRE  := mv_par03
   SZM->ZM_COD     := ARQTM -> CAM001
   SZM->ZM_DESC    := posicione("SB1",1, xFilial("SB1") + SZM->ZM_COD, "B1_DESC" )
   SZM->ZM_ESTCXS  := (((ARQTM -> CAM002 + ((ARQTM -> CAM002 * mv_par11)/100))) / _nDivide )
   SZM->ZM_ESTLTS  := (((ARQTM -> CAM004 + ((ARQTM -> CAM004 * mv_par11)/100))) / _nDivide )
   SZM->ZM_ESTTON  := Round(((SZM->ZM_ESTCXS * _nPesoB)/1000),2)
   SZM->ZM_ESTDIN  := Round(SZM->ZM_ESTCXS * _nDinhe , 2 )
   SZM->ZM_ATIVO   := _cAtivo    
   SZM->ZM_ENVDMIS := _cEnvDmis
   msunlock()   

   dbselectarea("ARQTM")
   dbskip()
   
enddo

//------------------------------------------------------------------------------------
// Implementacao de produtos novos que nao tiveram movimentacao no periodo selecionado
// que nao estejam bloqueados e estejam envia dmis = 'S'                               
//------------------------------------------------------------------------------------

dbselectarea("SB1")
dbsetorder(1)
dbgotop()
do while ! eof () .and. xFilial("SB1") == sb1 -> b1_filial
   if sb1 -> b1_grupo < mv_par07 .or. sb1 -> b1_grupo > mv_par08
      dbselectarea("SB1")
      dbskip()
      loop
   endif    
   
   if sb1 -> b1_grupo == "0004" .or. sb1 -> b1_grupo == "0005"
      dbselectarea("SB1")
      dbskip()
      loop
   endif                    
   
   // Envia dmis   
   if sb1 -> b1_envdmis == "N"
      dbselectarea("SB1")
      dbskip()
      loop
   endif
                
   // Bloqueado
   if sb1 -> b1_msblql == "S"
      dbselectarea("SB1")
      dbskip()
      loop
   endif            

   _cProduto := sb1 -> b1_cod
   
   dbselectarea("ARQTM")
   if ! dbseek(_cProduto)
      dbselectarea("SZM")
      reclock("SZM", .t. )
      SZM->ZM_FILIAL  := xFilial("SZM")
      SZM->ZM_VEND    := mv_par01 
      SZM->ZM_NOME    := posicione("SA3",1, xFilial("SA3") + mv_par01, "A3_NOME" )
      SZM->ZM_ANOMES  := mv_par02
      SZM->ZM_TABPRE  := mv_par03
      SZM->ZM_COD     := _cProduto
      SZM->ZM_DESC    := posicione("SB1",1, xFilial("SB1") + SZM->ZM_COD, "B1_DESC" )
      SZM->ZM_ESTCXS  := 0
      SZM->ZM_ESTLTS  := 0
      SZM->ZM_ESTTON  := 0
      SZM->ZM_ESTDIN  := 0
      SZM->ZM_ATIVO   := iif(sb1 -> b1_msblql $ "S", "N", "S")     
      SZM->ZM_ENVDMIS := "S" 
      msunlock()   
   endif
 
   dbselectarea("SB1")
   dbskip()

enddo

if mv_par04 <> space(06)
   dbselectare("TMP1")
   dbclosearea()
endif
if mv_par05 <> space(06)  
   dbselectare("TMP2")
   dbclosearea()
endif
if mv_par06 <> space(06)     
   dbselectare("TMP3")
   dbclosearea()
endif   

dbselectarea("ARQTM")
dbclosearea()

msgalert ("Processamento concluido com sucesso !!!","Atencao !!!")

return



 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Vendedor            ?","Vendedor            ?","Vendedor            ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Ano/Mes a gerar     ?","Ano/Mes a gerar     ?","Ano/Mes a gerar     ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Tabela  a gerar     ?","Tabela  a gerar     ?","Tabela  a gerar     ?","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Ano/Mes base 01     ?","Ano/Mes base 01     ?","Ano/Mes base 01     ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Ano/Mes base 02     ?","Ano/Mes base 02     ?","Ano/Mes base 02     ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Ano/Mes base 03     ?","Ano/Mes base 03     ?","Ano/Mes base 03     ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Considera grupo de  ?","Considera grupo de  ?","Considera grupo de  ?","mv_ch7","C",04,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"08","Considera grupo ate ?","Considera grupo ate ?","Considera grupo ate ?","mv_ch8","C",04,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"09","Considera TES de    ?","Considera TES de    ?","Considera TES de    ?","mv_ch9","C",03,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
AADD(aRegs,{cPerg,"10","Considera TES ate   ?","Considera TES ate   ?","Considera TES ate   ?","mv_cha","C",03,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
AADD(aRegs,{cPerg,"11","Acrescimo %         ?","Acrescimo %         ?","Acrescimo %         ?","mv_chb","N",05,2,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
                    
DbSelectArea("SX1")                                             
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
         If j<=Len(aRegs[i])
            FieldPut(j,aRegs[i,j])
         EndIf
      Next
      MsUnlock()
   EndIf
Next

Return
