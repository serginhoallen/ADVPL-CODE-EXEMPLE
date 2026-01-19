#INCLUDE "RWMAKE.CH" 
#INCLUDE "TOPCONN.CH"

User Function RELDMIS()

//ÚÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro    ³
//³ mv_par01      Data Inicio              ³
//³ mv_par02      Data Fim                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cPerg := Padr("RELDMIS",Len(SX1->X1_GRUPO))
_ValidPerg()
Pergunte(cPerg,.F.)

aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
//                   1         2          3        4         5         6          7         8         9         0
//          01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//cabec1  := "Data              Total geral      Litragem-Devolucao      ( Litragem + Bonificacao )-Devolucao" //20190305
cabec1  := "Data              Total Venda            Litragem-Devolucao            Bonificação          (Litragem+Bonificacao)-Devolucao"
cabec2  := cabec3  := ""
li      := 80
m_pag   := 1
cString := "SD2"
cDesc1  := OemToAnsi("Este programa tem como objetivo, demostrar o faturamento por")
cDesc2  := OemToAnsi("Grupo de Produto para conferencia com DMIS")
cDesc3  := ""
tamanho := "M"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:= wnrel   :="RELDMIS"
nLastKey:= 0
titulo  := "Faturamento por Grupo de Produto DMIS"
cCancel := "***** CANCELADO PELO OPERADOR *****"
_aArqTrb := {}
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

titulo  := "Faturamento por Grupo de Produto DMIS - De: " + dtoc(mv_par01) + ' a ' + dtoc(mv_par02)

RptStatus({|| RptDetail() })

Return

Static Function RptDetail()
Local cQuery:= ""
Local cAli:= GetNextAlias()
Local nT1:= 0
Local nT2:= 0
Local nT3:= 0
Local nT4:= 0 //20190305

/* 20130725 - SQL PARA TESTAR NO BANCO DE DADOS
SELECT EMISSAO, SUM(CASE WHEN A > 0 THEN A ELSE 0 END) C1, SUM(A) C2, SUM(A)+SUM(C) C3 
 FROM ( 
       SELECT 'V' TIPO, D2.D2_EMISSAO EMISSAO, SUM(D2.D2_QTSEGUM) A, SUM(D2.D2_DESIND) B, 
              SUM(CASE WHEN D2.D2_TES IN ('504','508','529') THEN D2.D2_QTSEGUM ELSE 0 END) C 
       FROM SD2010 D2 (nolock), SB1010 B1 (nolock), SB2010 B2 (nolock), SA1010 A1 (nolock), SF2010 F2 (nolock), SF4010 F4 (nolock) 
       WHERE D2.D_E_L_E_T_ = ''    AND B1.D_E_L_E_T_ = ''    AND B2.D_E_L_E_T_ = ''    AND A1.D_E_L_E_T_ = ''    AND F2.D_E_L_E_T_ = ''    
         AND F4.D_E_L_E_T_ = ''    AND D2.D2_FILIAL = '00'    AND B1.B1_FILIAL = '  '    
         AND B2.B2_FILIAL = '00'    AND A1.A1_FILIAL = '  '    AND F2.F2_FILIAL = '00'    
         AND F4.F4_FILIAL = '00'    AND D2.D2_COD     = B1.B1_COD    AND B2.B2_COD     = B1.B1_COD    AND B2.B2_LOCAL   = D2.D2_LOCAL    
         AND D2.D2_CLIENTE = A1.A1_COD    AND D2.D2_LOJA    = A1.A1_LOJA    AND D2.D2_TES     = F4.F4_CODIGO    AND D2.D2_CLIENTE = F2.F2_CLIENTE    
         AND D2.D2_LOJA    = F2.F2_LOJA    AND D2.D2_DOC     = F2.F2_DOC    AND D2.D2_SERIE   = F2.F2_SERIE    AND D2.D2_TIPO    = 'N'    
         AND D2.D2_LOCAL   = '01'    AND D2.D2_TES     = F4.F4_CODIGO    AND F4.F4_CALCLIT = 'S'    
         AND D2.D2_GRUPO IN ('0001','0002','0003','0005','0006','0007')    AND D2.D2_EMISSAO BETWEEN '20130701' AND '20130707'  
       GROUP BY D2.D2_EMISSAO 
       UNION 
       SELECT 'D' TIPO, D1.D1_DTDIGIT EMISSAO, SUM(D1.D1_QTSEGUM)*(-1) A, 0 B, 0 C 
       FROM SD1010 D1, SB1010 B1, SA1010 A1   
       WHERE D1.D1_FILIAL  = '00' AND A1.A1_FILIAL  = '  ' AND B1.B1_FILIAL  = '  '    
         AND D1.D_E_L_E_T_ = ''    AND A1.D_E_L_E_T_ = ''    AND B1.D_E_L_E_T_ = ''    AND D1.D1_FORNECE = A1.A1_COD    AND D1.D1_LOJA    = A1.A1_LOJA    
         AND D1.D1_TIPO    = 'D'    AND D1.D1_CF      IN ('1411','1949')    AND D1.D1_COD     = B1.B1_COD    AND D1.D1_LOCAL   = '01'    
         AND D1.D1_DTDIGIT BETWEEN '20130701' AND '20130707'  
       GROUP BY D1.D1_DTDIGIT 
      ) T 
GROUP BY EMISSAO
*/

//cQuery:= " SELECT EMISSAO, SUM(CASE WHEN A > 0 THEN A ELSE 0 END) C1, SUM(A) C2, SUM(A)+SUM(C) C3 "
//Troca_Segunda_Unidade SUM(D2.D2_QTSEGUM)
//20230606 - Troca_Segunda_Unidade

cQuery:= " SELECT EMISSAO, SUM(CASE WHEN A > 0 THEN A ELSE 0 END) C1, SUM(A) C2, SUM(A)+SUM(C) C3, SUM(C) C "
cQuery+= " FROM ( "
cQuery+= "       SELECT 'V' TIPO, D2.D2_EMISSAO EMISSAO, SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) A, SUM(D2.D2_DESIND) B, SUM(CASE WHEN D2.D2_TES IN ('504','508','529') THEN (ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) ELSE 0 END) C "
cQuery+= "       FROM "+RetSqlName("SD2")+" D2 (nolock), "+RetSqlName("SB1")+" B1 (nolock), "+RetSqlName("SB2")+" B2 (nolock),        SA1010 A1 (nolock), "+RetSqlName("SF2")+" F2 (nolock), "+RetSqlName("SF4")+" F4 (nolock) "
cQuery+= "       WHERE D2.D_E_L_E_T_ = ''    AND B1.D_E_L_E_T_ = ''    AND B2.D_E_L_E_T_ = ''    AND A1.D_E_L_E_T_ = ''    AND F2.D_E_L_E_T_ = ''   "
 cQuery+= "      AND F4.D_E_L_E_T_ = ''    AND D2.D2_FILIAL = '"+xFilial("SD2")+"'    AND B1.B1_FILIAL = '"+xFilial("SB1")+"'    AND B2.B2_FILIAL = '"+xFilial("SB2")+"'    AND A1.A1_FILIAL = '"+xFilial("SA1")+"'    AND F2.F2_FILIAL = '"+xFilial("SF2")+"'    AND F4.F4_FILIAL = '"+xFilial("SF4")+"'   "
 cQuery+= "      AND D2.D2_COD     = B1.B1_COD    AND B2.B2_COD     = B1.B1_COD    AND B2.B2_LOCAL   = D2.D2_LOCAL    AND D2.D2_CLIENTE = A1.A1_COD    AND D2.D2_LOJA    = A1.A1_LOJA    AND D2.D2_TES     = F4.F4_CODIGO    AND D2.D2_CLIENTE = F2.F2_CLIENTE    AND D2.D2_LOJA    = F2.F2_LOJA    AND D2.D2_DOC     = F2.F2_DOC    "
 cQuery+= "      AND D2.D2_SERIE   = F2.F2_SERIE    AND D2.D2_TIPO    = 'N'    AND D2.D2_LOCAL   = '01'    AND D2.D2_TES     = F4.F4_CODIGO    AND F4.F4_CALCLIT = 'S'    AND D2.D2_GRUPO IN ('0001','0002','0003','0005','0006','0007')    AND D2.D2_EMISSAO BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"'  GROUP BY D2.D2_EMISSAO "
cQuery+= "       UNION "
If mv_par03 == 1 //20190305 - Parâmetro para definir se será buscado a data de origem ou data de digitação, para poder comparar com o relatorio gerencial
	cQuery+= "       SELECT 'D' TIPO, D1.D1_DATORI EMISSAO, SUM(D1.D1_QUANT*B1.B1_DCONV)*(-1) A, 0 B, 0 C " //SUM(D1.D1_QTSEGUM)*(-1) A, 0 B, 0 C "
Else
	cQuery+= "       SELECT 'D' TIPO, D1.D1_DTDIGIT EMISSAO, SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3))*(-1) A, 0 B, 0 C " //SUM(D1.D1_QTSEGUM)*(-1) A, 0 B, 0 C "
EndIf
cQuery+= "       FROM "+RetSqlName("SD1")+" D1, "+RetSqlName("SB1")+" B1, "+RetSqlName("SA1")+" A1   "
//cQuery+= "       WHERE D1.D1_FILIAL  = '"+xFilial("SD1")+"' AND A1.A1_FILIAL  = '"+xFilial("SA1")+"' AND B1.B1_FILIAL  = '"+xFilial("SB1")+"'    AND D1.D_E_L_E_T_ = ''    AND A1.D_E_L_E_T_ = ''    AND B1.D_E_L_E_T_ = ''    AND D1.D1_FORNECE = A1.A1_COD    AND D1.D1_LOJA    = A1.A1_LOJA    AND D1.D1_TIPO    = 'D'    AND D1.D1_CF      IN ('1411','1949')    AND D1.D1_COD     = B1.B1_COD    AND D1.D1_LOCAL   = '01'    AND D1.D1_DTDIGIT BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"'  GROUP BY D1.D1_DTDIGIT "
cQuery+= "       WHERE D1.D1_FILIAL  = '"+xFilial("SD1")+"' AND A1.A1_FILIAL  = '"+xFilial("SA1")+"' AND B1.B1_FILIAL  = '"+xFilial("SB1")+"'    AND D1.D_E_L_E_T_ = ''    AND A1.D_E_L_E_T_ = ''    AND B1.D_E_L_E_T_ = ''    AND D1.D1_FORNECE = A1.A1_COD    AND D1.D1_LOJA    = A1.A1_LOJA    AND D1.D1_TIPO    = 'D'    AND D1.D1_CF      IN ('1411','1949')    AND D1.D1_COD     = B1.B1_COD    AND D1.D1_LOCAL   = '01' "
If mv_par03 == 1 //20190305   
	cQuery+= "		   AND D1.D1_DATORI BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"' "
	cQuery+= "	 GROUP BY D1.D1_DATORI "
Else
	cQuery+= "		   AND D1.D1_DTDIGIT BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"' "
	cQuery+= "	 GROUP BY D1.D1_DTDIGIT "
EndIf  
cQuery+= "      ) T GROUP BY EMISSAO"
 
cAli:= GetNextAlias()
TCQuery ChangeQuery(cQuery) New Alias &(cAli)

Do While &(cAli)->(!EOF())
	If li >= 60
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
      li:= 8
   EndIf
   
	@ li, 000 PSay DtoC(StoD(&(cAli)->(EMISSAO)))
	@ li, 015 PSay Transform(&(cAli)->(C1), "@e 999,999,999.99")
	@ li, 040 PSay Transform(&(cAli)->(C2), "@e 999,999,999.99")
	@ li, 065 PSay Transform(&(cAli)->(C),  "@e 999,999,999.99") //20190305 - Bonificação
	@ li, 095 PSay Transform(&(cAli)->(C3), "@e 999,999,999.99") //@ li, 081 PSay Transform(&(cAli)->(C3), "@e 999,999,999.99") //20190305
	nT1+= &(cAli)->(C1)
	nT2+= &(cAli)->(C2)
	nT3+= &(cAli)->(C3)
	nT4+= &(cAli)->(C) // 20190305 - Bonificação 
	li++
   &(cAli)->(DbSkip())
EndDo
&(cAli)->(dbCloseArea())

li++
@ li, 000 PSay "T O T A L  ->"
@ li, 015 PSay Transform(nT1, "@e 999,999,999.99")
@ li, 040 PSay Transform(nT2, "@e 999,999,999.99")
@ li, 065 PSay Transform(nT4, "@e 999,999,999.99") // 20190305 - Bonificação 
@ li, 095 PSay Transform(nT3, "@e 999,999,999.99") //@ li, 081 PSay Transform(nT3, "@e 999,999,999.99") //20190305 

If ( aReturn[5]==1 )
   Set Print to
   dbCommitall()
   ourspool(wnrel)
EndIf

MS_Flush()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function _ValidPerg()
	
	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Data inicio                  ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",					 "",	 "",	 "",					"",				  "",					 "",	 "",	 "",		 "",	    "",		 "",	 "", ""})
	AADD(_aRegs,{cPerg, "02", "Data final                   ?", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",					 "",	 "",	 "",					"",				  "",					 "",	 "",	 "",		 "",		 "",		 "",	 "", ""})
	AADD(_aRegs,{cPerg, "03", "Dt. Devolução                ?", "",    "",    "mv_ch3", "N", 01, 0,  1,     "C", "",   "mv_par03", "Dt.Origem",  "",           "",           "",   "",   "Dt. Digitação","",         "",           "",   "",   "",              "",              "",              		 "",   "",   "",              "",              "",              "",   "",   "",              "",      "",      "",   "",    ""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)
Return
