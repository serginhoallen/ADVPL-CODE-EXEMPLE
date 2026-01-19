#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function KFAT043()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT043  ³ Autor ³ Silvio Cazela         ³ Data ³ 27.07.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Posicao Geral de Clientes                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 09.04.01 ³Ricardo Nunes  ³ Criado a opcao de ordem                    ³±±
±±³ Jan/2006 ³ Jeferson Rech ³ otimizacao do relatorio                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // ..........                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SA1"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio    "
cDesc2  := "Demontrativo de Bonificacao/Doacao/Indenizacao"
cDesc3  := "Especifico Kibon"
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := "KFAX43"
titulo  := "Demontrativo de Bonificacao/Doacao/Indenizacao"
wnrel   := "KFAT043"
nTipo   := 0
aOrd    := {"Codigo Cliente", "Numero NF"}
xImp    := GetMv("MV_PERCBON")/100
xImpm   := strzero(GetMv("MV_PERCBON"),6,2)+" %"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return
Static Function RptDetail()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa regua de impressao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	     	              1         2         3			  4   	   5			 6			  7			8			 9			  0 			1	       2         3         4         5  		  6			7			 8
//           0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
cabec1   := "CODIGO    NOME                                        EMISSAO  NT.FISCAL    VL.NOTA  VL.TABELA QTD.LTS DIF.LTS PRC.COMPRA   IMPOSTOS      CUSTO   VL.KIBON   LT.KB   VL.DISTR   LT.DT  ICMS.REST"
cabec2   := "                                                                                                                            "+xImpM+"                                                           "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Levantamento de Dados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasSD2 := GetNextAlias()
aStruSD2  := SD2->( DbStruct() )

//Troca_Segunda_Unidade

cQuery1 := "SELECT F4.F4_TPMOV, D2.D2_CLIENTE, D2.D2_LOJA, A1.A1_NOME, D2.D2_EMISSAO,"
cQuery1 := cQuery1 + " D2.D2_SERIE,D2.D2_DOC,D2.D2_TES,"
cQuery1 := cQuery1 + " SUM(D2.D2_QUANT) AS D2_QUANT,"
cQuery1 := cQuery1 + " SUM(D2.D2_TOTAL) AS D2_TOTAL,"
cQuery1 := cQuery1 + " SUM(C6.C6_PRUNIT*D2.D2_QUANT) AS C6_PRUNIT,"
cQuery1 := cQuery1 + " SUM(D2.D2_QUANT*B1.B1_DCONV) AS QTDLT,"
cQuery1 := cQuery1 + " SUM(B1.B1_UPRC) AS B1_UPRC,"
cQuery1 := cQuery1 + " SUM(B1.B1_UPRC*(C5.C5_PARTBKB/100)) AS PKIBON,"
cQuery1 := cQuery1 + " SUM(B1.B1_UPRC-(B1.B1_UPRC*(C5.C5_PARTBKB/100))+B1.B1_UPRC*'"+str(xImp,8,4)+"')-SUM(D2.D2_ICMSRET) AS PDISTR,"
cQuery1 := cQuery1 + " SUM(((D2.D2_TOTAL-(D2.D2_QUANT*C6.C6_PRUNIT))/D2.D2_TOTAL)*B1.B1_DCONV) AS DIFLT,"
cQuery1 := cQuery1 + " SUM((D2.D2_QUANT*B1.B1_DCONV)*(C5.C5_PARTBKB/100)) AS LTKB,"
cQuery1 := cQuery1 + " SUM((D2.D2_QUANT*B1.B1_DCONV)*(1-(C5.C5_PARTBKB/100))) AS LTDT,"
cQuery1 := cQuery1 + " SUM(B1.B1_UPRC+(B1.B1_UPRC*'"+str(xImp,8,4)+"')) AS CUSTO,"
cQuery1 := cQuery1 + " SUM(D2.D2_ICMSRET) AS ICMSRET,"

cQuery1a := " SUM(B1.B1_UPRC*'"+str(xImp,8,4)+"') AS IMPOSTO"
cQuery1b := " SUM(B1.B1_UPRC*0) AS IMPOSTO"

cQuery2 := " FROM "
cQuery2 := cQuery2 + RetSqlName("SD2") + " D2 ,"
cQuery2 := cQuery2 + RetSqlName("SA1") + " A1 ,"
cQuery2 := cQuery2 + RetSqlName("SF4") + " F4 ,"
cQuery2 := cQuery2 + RetSqlName("SB1") + " B1 ,"
cQuery2 := cQuery2 + RetSqlName("SC5") + " C5 ,"
cQuery2 := cQuery2 + RetSqlName("SC6") + " C6 "
cQuery2 := cQuery2 + " WHERE D2.D_E_L_E_T_ = ' ' "
cQuery2 := cQuery2 + " AND A1.D_E_L_E_T_ = ' ' "
cQuery2 := cQuery2 + " AND B1.D_E_L_E_T_ = ' ' "
cQuery2 := cQuery2 + " AND F4.D_E_L_E_T_ = ' ' "
cQuery2 := cQuery2 + " AND C5.D_E_L_E_T_ = ' ' "
cQuery2 := cQuery2 + " AND C6.D_E_L_E_T_ = ' ' "
cQuery2 := cQuery2 + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"' "
cQuery2 := cQuery2 + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"' "
cQuery2 := cQuery2 + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"' "
cQuery2 := cQuery2 + " AND C5.C5_FILIAL = '"+XFILIAL("SC5")+"' "
cQuery2 := cQuery2 + " AND C6.C6_FILIAL = '"+XFILIAL("SC6")+"' "
cQuery2 := cQuery2 + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"' "
cQuery2 := cQuery2 + " AND C5.C5_NUM = C6.C6_NUM"
cQuery2 := cQuery2 + " AND C6.C6_NUM = D2.D2_PEDIDO"
cQuery2 := cQuery2 + " AND C6.C6_ITEM = D2.D2_ITEMPV"
cQuery2 := cQuery2 + " AND C6.C6_PRODUTO = D2.D2_COD"
cQuery2 := cQuery2 + " AND B1.B1_COD = D2.D2_COD"
cQuery2 := cQuery2 + " AND A1.A1_COD = D2.D2_CLIENTE"
cQuery2 := cQuery2 + " AND A1.A1_LOJA = D2.D2_LOJA"
cQuery2 := cQuery2 + " AND F4.F4_CODIGO = D2.D2_TES"
cQuery2 := cQuery2 + " AND F4.F4_TPMOV <> '01'"
cQuery2 := cQuery2 + " AND D2.D2_EMISSAO BETWEEN '"+dtos(MV_PAR01)+"' AND '"+dtos(MV_PAR02)+"'"
cQuery2 := cQuery2 + " AND D2.D2_CLIENTE BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
cQuery2 := cQuery2 + " AND C5.C5_VEND1   BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"'"

If mv_par05 == 2 // Considera devolucao
	cQuery2 := cQuery2+" AND D2.D2_QTDEDEV=0 "
Endif

cQuery2a := " AND F4.F4_INCSOL <> 'N' "
cQuery2b := " AND F4.F4_INCSOL = 'N' "
cQuery3  := " GROUP BY F4.F4_TPMOV,D2.D2_CLIENTE,D2.D2_LOJA,A1.A1_NOME,D2.D2_EMISSAO,D2.D2_SERIE,D2.D2_DOC,D2.D2_TES"

If aReturn[8] == 1
	cQuery3b := " ORDER BY F4.F4_TPMOV, D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_EMISSAO, D2.D2_SERIE, D2.D2_DOC"
Else
	cQuery3b := " ORDER BY D2.D2_SERIE, D2.D2_DOC, F4.F4_TPMOV, D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_EMISSAO"
EndIf
cQueryA := cQuery1 + cQuery1a + cQuery2 + cQuery2a + cQuery3

cQueryB := " UNION "
cQueryC := cQuery1 + cQuery1b + cQuery2 + cQuery2b + cQuery3 + cQuery3b

cQuery := cQueryA + cQueryB + cQueryC

MsAguarde({|| DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD2)}, "Selecionando Registros...")

For nLoop := 1 To Len( aStruSD2 )
        If aStruSD2[ nLoop, 2 ] <> "C"
                TcSetField( cAliasSD2, aStruSD2[nLoop,1],       aStruSD2[nLoop,2],aStruSD2[nLoop,3],aStruSD2[nLoop,4])
	EndIf
Next nLoop


xChv := ""
lImprime := .F.
xVNfB := xVNfD := xVNfI := 0
xVTbB := xVTbD := xVTbI := 0
xQLtB := xQLtD := xQLtI := 0
xVCpB := xVCpD := xVCpI := 0
xVImB := xVImD := xVImI := 0
xVKbB := xVKbD := xVKbI := 0
xVDtB := xVDtD := xVDtI := 0
xVCtB := xVCtD := xVCtI := 0
xLtKB := xLtKD := xLtKI := 0
xLtDB := xLtDD := xLtDI := 0
xIcmB := xIcmD := xIcmI := 0

dbSelectArea(cAliasSD2)
DbGoTop()
Do While !Eof()
	IncRegua()
	
	If Li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	If xChv <> F4_TPMOV
		@ li,000 Psay F4_TPMOV+" - "
		do case
		   case F4_TPMOV == "03"
		        @ li, 06 psay "Bonificacao"
         case F4_TPMOV == "02"		         
              @ li, 06 psay "Doacao"
         case F4_TPMOV == "04"		         
              @ li, 06 psay "Indenizacao"
      endcase        
		   
		li := li + 1
		xChv := F4_TPMOV
	Endif
	
	xTPMOV := F4_TPMOV
	
	if empty(xTPMOV)
		dbskip()
		loop
	endif
	
	lImprime := .T.
	
	@ li,000 Psay D2_CLIENTE+"/"+D2_LOJA
	@ li,010 Psay A1_NOME
	@ li,051 Psay D2_EMISSAO
	@ li,062 Psay D2_SERIE+"-"+D2_DOC
	@ li,073 Psay D2_TOTAL+ICMSRET  Picture "@E 999,999.99"
	@ li,084 Psay C6_PRUNIT         Picture "@E 999,999.99"
	@ li,095 Psay QTDLT             Picture "@E 9999.99"
	@ li,103 Psay DIFLT             Picture "@E 9999.99"
	@ li,111 Psay B1_UPRC           Picture "@E 999,999.99"
	@ li,122 Psay IMPOSTO           Picture "@E 999,999.99"
	@ li,133 Psay CUSTO             Picture "@E 999,999.99"
	@ li,144 Psay PKIBON            Picture "@E 999,999.99"
	@ li,155 Psay LTKB              Picture "@E 9999.99"
	@ li,163 Psay PDISTR            Picture "@E 999,999.99"
	@ li,174 Psay LTDT              Picture "@E 9999.99"
	@ li,182 Psay ICMSRET           Picture "@E 999,999.99"
	
	li := li + 1
	
	If F4_TPMOV == "03"
		xVNfB := xVNfB + (D2_TOTAL+ICMSRET)
		xVTbB := xVTbB + C6_PRUNIT
		xQLtB := xQLtB + QTDLT
		xVCpB := xVCpB + B1_UPRC
		xVImB := xVImB + IMPOSTO
		xVKbB := xVKbB + PKIBON
		xVDtB := xVDtB + PDISTR
		xVCtB := xVCtB + CUSTO
		xLtKB := xLtKB + LTKB
		xLtDB := xLtDB + LTDT
		xIcmB := xIcmB + ICMSRET
	Elseif F4_TPMOV == "02"
		xVNfD := xVNfD + (D2_TOTAL+ICMSRET)
		xVTbD := xVTbD + C6_PRUNIT
		xQLtD := xQLtD + QTDLT
		xVCpD := xVCpD + B1_UPRC
		xVImD := xVImD + IMPOSTO
		xVKbD := xVKbD + PKIBON
		xVDtD := xVDtD + PDISTR
		xVCtD := xVCtD + CUSTO
		xLtKD := xLtKD + LTKB
		xLtDD := xLtDD + LTDT
		xIcmD := xIcmD + ICMSRET
	Elseif F4_TPMOV == "04"
		xVNfI := xVNfI + (D2_TOTAL+ICMSRET)
		xVTbI := xVTbI + C6_PRUNIT
		xQLtI := xQLtI + QTDLT
		xVCpI := xVCpI + B1_UPRC
		xVImI := xVImI + IMPOSTO
		xVKbI := xVKbI + PKIBON
		xVDtI := xVDtI + PDISTR
		xVCtI := xVCtI + CUSTO
		xLtKI := xLtKI + LTKB
		xLtDI := xLtDI + LTDT
		xIcmI := xIcmI + ICMSRET
	Endif
	
	dbskip()
	
	If xChv <> F4_TPMOV .or. eof()
		If xTPMOV == "03"
			@li,000 Psay "Total de Bonificacao"
			@li,073 Psay xVNfB Picture "@E 999,999.99"
			@li,084 Psay xVTbB Picture "@E 999,999.99"
			@li,095 Psay xQLtB Picture "@E 9999.99"
			@li,111 Psay xVCpB Picture "@E 999,999.99"
			@li,122 Psay xVimB Picture "@E 999,999.99"
			@li,133 Psay xVCtB Picture "@E 999,999.99"
			@li,144 Psay xVKbB Picture "@E 999,999.99"
			@li,155 Psay xLTKB Picture "@E 9999.99"
			@li,163 Psay xVDtB Picture "@E 999,999.99"
			@li,174 Psay xLTDB Picture "@E 9999.99"
			@li,182 Psay xIcmB Picture "@E 999,999.99"
		Elseif xTPMOV == "02"
			@li,000 Psay "Total de Doacao"
			@li,073 Psay xVNfD Picture "@E 999,999.99"
			@li,084 Psay xVTbD Picture "@E 999,999.99"
			@li,095 Psay xQLtD Picture "@E 9999.99"
			@li,111 Psay xVCpD Picture "@E 999,999.99"
			@li,122 Psay xVimD Picture "@E 999,999.99"
			@li,133 Psay xVCtD Picture "@E 999,999.99"
			@li,144 Psay xVKbD Picture "@E 999,999.99"
			@li,155 Psay xLTKD Picture "@E 9999.99"
			@li,163 Psay xVDtD Picture "@E 999,999.99"
			@li,174 Psay xLTDD Picture "@E 9999.99"
			@li,182 Psay xIcmD Picture "@E 999,999.99"
		Elseif xTPMOV == "04"
			@li,000 Psay "Total de Indenizacao"
			@li,073 Psay xVNfI Picture "@E 999,999.99"
			@li,084 Psay xVTbI Picture "@E 999,999.99"
			@li,095 Psay xQLtI Picture "@E 9999.99"
			@li,111 Psay xVCpI Picture "@E 999,999.99"
			@li,122 Psay xVimI Picture "@E 999,999.99"
			@li,133 Psay xVCtI Picture "@E 999,999.99"
			@li,144 Psay xVKbI Picture "@E 999,999.99"
			@li,155 Psay xLTKI Picture "@E 9999.99"
			@li,163 Psay xVDtI Picture "@E 999,999.99"
			@li,174 Psay xLTDI Picture "@E 9999.99"
			@li,182 Psay xIcmI Picture "@E 999,999.99"
		Endif
		li := li + 2
	Endif
	
EndDo

If ( lImprime )
	
	li := li+1
	@li,000 Psay "Resumo"
	@li,010 Psay "Bonificacao"
	@li,073 Psay xVNfB Picture "@E 999,999.99"
	@li,084 Psay xVTbB Picture "@E 999,999.99"
	@li,095 Psay xQLtB Picture "@E 9999.99"
	@li,111 Psay xVCpB Picture "@E 999,999.99"
	@li,122 Psay xVimB Picture "@E 999,999.99"
	@li,133 Psay xVCtB Picture "@E 999,999.99"
	@li,144 Psay xVKbB Picture "@E 999,999.99"
	@li,155 Psay xLTKB Picture "@E 9999.99"
	@li,163 Psay xVDtB Picture "@E 999,999.99"
	@li,174 Psay xLTDB Picture "@E 9999.99"
	@li,182 Psay xIcmB Picture "@E 999,999.99"
	
	li := li+1
	@li,010 Psay "Doacao"
	@li,073 Psay xVNfD Picture "@E 999,999.99"
	@li,084 Psay xVTbD Picture "@E 999,999.99"
	@li,095 Psay xQLtD Picture "@E 9999.99"
	@li,111 Psay xVCpD Picture "@E 999,999.99"
	@li,122 Psay xVimD Picture "@E 999,999.99"
	@li,133 Psay xVCtD Picture "@E 999,999.99"
	@li,144 Psay xVKbD Picture "@E 999,999.99"
	@li,155 Psay xLTKD Picture "@E 9999.99"
	@li,163 Psay xVDtD Picture "@E 999,999.99"
	@li,174 Psay xLTDD Picture "@E 9999.99"
	@li,182 Psay xIcmD Picture "@E 999,999.99"
	
	li := li+1
	@li,010 Psay "Indenizacao"
	@li,073 Psay xVNfI Picture "@E 999,999.99"
	@li,084 Psay xVTbI Picture "@E 999,999.99"
	@li,095 Psay xQLtI Picture "@E 9999.99"
	@li,111 Psay xVCpI Picture "@E 999,999.99"
	@li,122 Psay xVimI Picture "@E 999,999.99"
	@li,133 Psay xVCtI Picture "@E 999,999.99"
	@li,144 Psay xVKbI Picture "@E 999,999.99"
	@li,155 Psay xLTKI Picture "@E 9999.99"
	@li,163 Psay xVDtI Picture "@E 999,999.99"
	@li,174 Psay xLTDI Picture "@E 9999.99"
	@li,182 Psay xIcmI Picture "@E 999,999.99"
	
	li := li+1
	@li,010 Psay "Total Geral"
	@li,073 Psay xVNfI+xVNfB+xVNfD Picture "@E 999,999.99"
	@li,084 Psay xVTbI+xVTbB+xVTbD Picture "@E 999,999.99"
	@li,095 Psay xQLtI+xQLtB+xQLtD Picture "@E 9999.99"
	@li,111 Psay xVCpI+xVCpB+xVCpD Picture "@E 999,999.99"
	@li,122 Psay xVimI+xVimB+xVimD Picture "@E 999,999.99"
	@li,133 Psay xVCtI+xVCtB+xVCtD Picture "@E 999,999.99"
	@li,144 Psay xVKbI+xVKbB+xVKbD Picture "@E 999,999.99"
	@li,155 Psay xLTKI+xLTKB+xLTKD Picture "@E 9999.99"
	@li,163 Psay xVDtI+xVDtB+xVDtD Picture "@E 999,999.99"
	@li,174 Psay xLTDI+xLTDB+xLTDD Picture "@E 9999.99"
	@li,182 Psay xIcmI+xIcmB+xIcmD Picture "@E 999,999.99"
	
Endif

dbSelectArea(cAliasSD2)
dbCloseArea()

SetPrc(0,0)       // (Zera o Formulario)

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()   //Libera fila de relatorios em spool (Tipo Rede Netware)

// Fim

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Indice Principal do Arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SB1")
RetIndex("SB1")
DbSelectArea("SA1")
RetIndex("SA1")
DbSelectArea("SA2")
RetIndex("SA2")
DbSelectArea("SD2")
RetIndex("SD2")
DbSelectArea("SC5")
RetIndex("SC5")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
AADD(aRegs,{cPerg,"01","Data inicio        ?","Data inicio        ?","Data inicio        ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data final         ?","Data final         ?","Data final         ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Cliente de         ?","Cliente de         ?","Cliente de         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Cliente ate        ?","Cliente ate        ?","Cliente ate        ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"05","Considera devolucao?","Considera devolucao?","Considera devolucao?","mv_ch5","N",01,0,0,"C","","mv_par05","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Vendedor de        ?","Vendedor de        ?","Vendedor de        ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07","Vendedor ate       ?","Vendedor ate       ?","Vendedor ate       ?","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})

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
