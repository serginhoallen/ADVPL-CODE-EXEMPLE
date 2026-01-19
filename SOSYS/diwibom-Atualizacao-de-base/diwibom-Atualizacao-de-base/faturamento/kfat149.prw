#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT149  ³ Autor ³ Marcos Martins        ³ Data ³05.04.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rel. de Compras por Fonecedor / Produto em R$ / Un / Litros³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico Kibon                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function kfat149()

cPerg    := Padr("KFT149",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

cString  := "SA2"
titulo   := "Relatorio de Compras"
cDesc1   := OemToAnsi("Este programa ira emitir a compra do fornecedor ,")
cDesc2   := OemToAnsi("de acordo com os parametros solicitados.")
cDesc3   := OemToAnsi("Especifico Kibon.")
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
nomeprog := "KFAT149"
wnrel    := nomeprog
nTipo    := 0
cCancel  := OemToAnsi("*** Cancelado Pelo Operador ***")
li       := 80
m_pag    :=1
oText    := " "
cbcont   := 0
cbtxt    := space(10)
lAbortPrint := .F.
bBloco      := {||_ApKFAT149()}
wnrel       := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif
SetDefault(aReturn,cString)
If nLastKey==27
   Return
Endif

_aTiRel := {"Quantidade","Reais S/ Impostos","Reais C/ Impostos","Litros"}
_cTipoR := _aTiRel[MV_PAR09]
MSAGUARDE(bBloco, "Aguarde ...",,.F.)
RptStatus({|lAbortPrint| _RptKFAT149() },titulo+ " em "+_cTipoR)

Return

**************************
static Function _ApKFAT149
**************************

_aTpRel := {"D1_QUANT","D1_TOTAL","D1_TOTAL+D1_ICMSRET+D1_VALIPI","(D1_QUANT*B1_DCONV)"}
_cCampo := _aTpRel[MV_PAR09]

MSProcTXT(titulo)

cQuery  := " SELECT F1_FORNECE,F1_LOJA,A2_NOME,D1_COD,B1_DESC,B1_GRUPO,B1_SUBGPO, "

//Monta array com um total mensal por coluna
_aAlMes := {"JAN","FEV","MAR","ABR","MAI","JUN","JUL","AGO","STM","OUT","NOV","DEZ"}
For L:=1 to 12
	cQuery  := cQuery + " SUM(CASE WHEN MONTH(D1.D1_DTDIGIT)="+str(L,2)+"  THEN "+_cCampo+" ELSE 0 END) AS "+_aAlMes[L]+" , "
Next
cQuery  := cQuery + " SUM("+_cCampo+") AS TOT "
cQuery  := cQuery + " FROM "
cQuery  := cQuery + RetSqlName("SF1") + " F1, "
cQuery  := cQuery + RetSqlName("SD1") + " D1, "
cQuery  := cQuery + RetSqlName("SB1") + " B1, "
cQuery  := cQuery + RetSqlName("SF4") + " F4, "
cQuery  := cQuery + RetSqlName("SA2") + " A2 "
cQuery  := cQuery + " WHERE F1.D_E_L_E_T_ <> '*' "
cQuery  := cQuery + " AND D1.D_E_L_E_T_ <> '*' "
cQuery  := cQuery + " AND B1.D_E_L_E_T_ <> '*' "
cQuery  := cQuery + " AND F4.D_E_L_E_T_ <> '*' "
cQuery  := cQuery + " AND A2.D_E_L_E_T_ <> '*' "
cQuery  := cQuery + " AND F1.F1_FILIAL = '"+xFilial("SF1")+"' "
cQuery  := cQuery + " AND D1.D1_FILIAL = '"+xFilial("SD1")+"' "
cQuery  := cQuery + " AND B1.B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery  := cQuery + " AND F4.F4_FILIAL = '"+xFilial("SF4")+"' "
cQuery  := cQuery + " AND A2.A2_FILIAL = '"+xFilial("SA2")+"' "
cQuery  := cQuery + " AND F1.F1_TIPO = 'N' "
cQuery  := cQuery + " AND A2.A2_COD = F1.F1_FORNECE "
cQuery  := cQuery + " AND A2.A2_LOJA = F1.F1_LOJA "
cQuery  := cQuery + " AND D1.D1_FORNECE = F1.F1_FORNECE "
cQuery  := cQuery + " AND D1.D1_DOC = F1.F1_DOC "
cQuery  := cQuery + " AND D1.D1_SERIE = F1.F1_SERIE "
cQuery  := cQuery + " AND D1.D1_COD = B1.B1_COD "
cQuery  := cQuery + " AND D1.D1_TES = F4.F4_CODIGO "
cQuery  := cQuery + " AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
cQuery  := cQuery + " AND F1.F1_FORNECE BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
cQuery  := cQuery + " AND B1.B1_GRUPO   BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
cQuery  := cQuery + " AND B1.B1_COD     BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
If !Empty(aReturn[7])  //verifica o filtro padrao
   _cFiltro := StrTran(aReturn[7],".and."," and ")
	_cFiltro := StrTran(_cFiltro,".not."," not ")
	_cFiltro := StrTran(_cFiltro,"==","=")
	_cFiltro := StrTran(_cFiltro,".or."," or ")
	If Left(_cFiltro,1) =="("
		_cFiltro := Subs(_cFiltro,2,Len(_cFiltro)-1)
		cQuery := cQuery + " AND ("+Right(cString,2)+"."+_cFiltro
	Else
		cQuery := cQuery + " AND "+Right(cString,2)+"."+_cFiltro
	EndIf
EndIf
cQuery  := cQuery + " GROUP BY F1_FORNECE , F1_LOJA , A2_NOME , D1_COD , B1_DESC , B1_GRUPO , B1_SUBGPO "
cQuery  := cQuery + " HAVING SUM("+_cCampo+") <> 0 "	  // elimina totais zerados
cQuery  := cQuery + " ORDER BY F1_FORNECE , F1_LOJA , A2_NOME , B1_GRUPO , B1_SUBGPO , D1_COD , B1_DESC "
cQuery  := ChangeQuery(cQuery)
//MemoWrit("KFAT149.SQL",cQuery)
TCQUERY cQuery NEW ALIAS "TMP"
DbSelectArea("TMP")      

Return(.t.)


****************************
static Function _RptKFAT149
****************************
titulo     := trim(titulo) + " em "+_cTipoR
titulo     := trim(titulo) + " de "+dtoc(mv_par01)+ " a "+dtoc(mv_par02)
_cComprime := getmv("MV_COMP")
cabec1     := "                                           Janeiro     Fevereiro         Marco         Abril          Maio         Junho         Julho        Agosto      Setembro       Outubro      Novembro      Dezembro          Total"
cabec2     := " "
_cPicture  := Iif(MV_PAR09<>1,"@E 999,999,999.9","@R 9,999,999,999")
_aTotal    := {0,0,0,0,0,0,0,0,0,0,0,0,0}

DbSelectArea("TMP")
While !EOF() .and. !lAbortPrint

	_cFornece := TMP->F1_FORNECE
	_cLojaFor := TMP->F1_LOJA
	_cNomeFor := TMP->A2_NOME

	_QuebraPag()
	@ Li,000 Psay "Fornecedor "+_cFornece+"/"+_cLojaFor+" - "+_cNomeFor
	Li := Li+2

	_QuebraPag()
	_aFornece := {0,0,0,0,0,0,0,0,0,0,0,0,0}
   While TMP->F1_FORNECE+TMP->F1_LOJA == _cFornece+_cLojaFor .and. ;
	      !lAbortPrint .and. !EOF()

			_QuebraPag()			
			_cGrupo := TMP->B1_GRUPO
			@ Li,000 Psay "Grupo "+trim(_cGrupo)+" - "+AllTrim(Posicione("SBM",1,xFilial("SBM")+_cGrupo,"BM_DESC"))
			Li := Li+2

			_aGrupo := {0,0,0,0,0,0,0,0,0,0,0,0,0}
			While TMP->F1_FORNECE+TMP->F1_LOJA == _cFornece+_cLojaFor .and. ;
			      TMP->B1_GRUPO == _cGrupo .and. !lAbortPrint .and. !EOF()

				_QuebraPag()
				_cSubGpo := TMP->B1_SUBGPO
				If mv_par10 == 1  // imprime quando analitico
					@ Li,000 Psay "Sub-Grupo "+_cSubGpo+" - "+AllTrim(Posicione("SX5",1,xFilial("SX5")+"Z6"+_cSubGpo,"X5_DESCRI"))
					Li := Li+1
				EndIf

				_aSubGpo := {0,0,0,0,0,0,0,0,0,0,0,0,0}
				While TMP->F1_FORNECE+TMP->F1_LOJA == _cFornece+_cLojaFor .and. ;
				      TMP->B1_GRUPO  == _cGrupo  .and. ;
						TMP->B1_SUBGPO == _cSubGpo .and. !lAbortPrint .and. !EOF()

					//IncRegua()
					_QuebraPag()

					_nCol      := 37
					_aLt       := {TMP->JAN,TMP->FEV,TMP->MAR,TMP->ABR,TMP->MAI,TMP->JUN,TMP->JUL,TMP->AGO,TMP->STM,TMP->OUT,TMP->NOV,TMP->DEZ,TMP->TOT}

					If mv_par10 == 1  // imprime quando analitico
						@ Li,000 PSAY Left(TMP->D1_COD,7)
						@ Li,008 Psay Left(TMP->B1_DESC,29)
					EndIf

					//IMPRIMINDO/ACUMULANDO OS TOTAIS POR PRODUTO
					For i:=1 to Len(_aLt)
						If mv_par10 == 1  // imprime quando analitico
							@ Li,_nCol Psay _aLt[i] Picture _cPicture
						EndIf
						_aSubGpo[i] := _aSubGpo[i]+_aLt[i]
						_nCol       := _nCol+14
				   Next
					Li         := Li+Iif(mv_par10==1,1,0)
					DbSkip()

				End

				//IMPRIMINDO/ACUMULANDO OS TOTAIS DO SUB-GRUPO DE PRODUTO
				_nCol := 37
				@ Li,000 PSAY "Total "+AllTrim(Posicione("SX5",1,xFilial("SX5")+"Z6"+_cSubGpo,"X5_DESCRI"))
				For i:=1 to Len(_aSubGpo)
					@ Li,_nCol Psay _aSubGpo[i] Picture _cPicture
					_nCol       := _nCol+14
					_aGrupo[i] := _aGrupo[i] + _aSubGpo[i]
				Next
				Li         := Li+Iif(mv_par10==1,2,1)

			End

			//IMPRIMINDO/ACUMULANDO OS TOTAIS DO GRUPO DE PRODUTOS
			_nCol := 37
			@ Li,000 PSAY "Total Grupo "+AllTrim(Posicione("SBM",1,xFilial("SBM")+_cGrupo,"BM_DESC"))
			For i:=1 to Len(_aGrupo)
				@ Li,_nCol Psay _aGrupo[i] Picture _cPicture
				_nCol       := _nCol+14
				_aFornece[i] := _aFornece[i] + _aGrupo[i]
			Next
			Li         := Li+2

	End

	//IMPRIMINDO/ACUMULANDO OS TOTAIS DO FORNECEDOR
	Li    := Li+1
	_nCol := 37
	@ Li,000 PSAY "Total "+Left(_cNomeFor,25)
	For i:=1 to Len(_aFornece)
		@ Li,_nCol Psay _aFornece[i] Picture _cPicture
		_nCol       := _nCol+14
		_aTotal[i] := _aTotal[i] + _aFornece[i]
	Next
	Li    := Li+Iif(mv_par11==1,80,1)  // VERIFICA A QUEBRA DE PAGINA POR FORNECEDOR

End

//IMPRIMINDO OS TOTAIS GERAIS
If !lAbortPrint
	_nCol := 37
	Li := Li+90
	_QuebraPag()
	@ Li,000 PSAY "Total Geral"
	For i:=1 to Len(_aTotal)
		@ Li,_nCol Psay _aTotal[i] Picture _cPicture
		_nCol       := _nCol+14
	Next
EndIf
If ( Li != 80 )
	roda(cbcont,cbtxt,tamanho)
EndIf

DbSelectArea("TMP")
DbCloseArea()

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf
MS_Flush()

Return(.t.)

**************************
static Function _QuebraPag
**************************

If Li > 59
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,_cComprime)
EndIf
Return(.t.)



*************************
static Function ValidPerg
*************************
cAlias := Alias()
aRegs  :={}


AADD(aRegs,{cPerg,"01","Data de            ?","Data de            ?","Data de            ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate           ?","Data ate           ?","Data ate           ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Do fornecedor      ?","Do fornecedor      ?","Do fornecedor      ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"04","Ate o fornecedor   ?","Ate o fornecedor   ?","Ate o fornecedor   ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"05","Do grupo           ?","Do grupo           ?","Do grupo           ?","mv_ch5","C",04,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"06","Ate o grupo        ?","Ate o grupo        ?","Ate o grupo        ?","mv_ch6","C",04,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"07","Do produto         ?","Do produto         ?","Do produto         ?","mv_ch7","C",15,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"08","Ate o produto      ?","Ate o produto      ?","Ate o produto      ?","mv_ch8","C",15,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"09","Quant/Reais/Litros ?","Quant/Reais/Litros ?","Quant/Reais/Litros ?","mv_ch9","N",01,0,0,"C","","mv_par09","Quant","","","","","Real S/Imposto","","","","","Real c/Imposto","","","","","Litros","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Analitico/Sintetico?","Analitico/Sintetico?","Analitico/Sintetico?","mv_cha","N",01,0,0,"C","","mv_par10","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Separa fornecedores?","Separa fornecedores?","Separa fornecedores?","mv_chb","N",01,0,0,"C","","mv_par11","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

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
