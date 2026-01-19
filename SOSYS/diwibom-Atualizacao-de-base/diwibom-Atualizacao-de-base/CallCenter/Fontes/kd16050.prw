#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16050  ³ Autor ³ Evandro Mugnol        ³ Data ³ 09.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Atendimento de Clientes.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom Ltda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function kd16050()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CbTxt    := ""
CbCont   := ""
wnrel    := ""
nOrdem   := ""
tamanho  := "M"
limite   := 132
titulo   := "Atendimentos p/ Vendedor"
cDesc1   := "Este programa ira emitir a relacao de atendimentos efetuados em determinado"
cDesc2   := "periodo por vendedor conforme parametros informado pelo usuario."
cDesc3   := ""
cString  := "SZT"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KD16050"
aLinha   := { }
nLastKey := 0
cPerg    := Padr("KD1650",Len(SX1->X1_GRUPO))
_nLin    := 80

ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Do Vendedor                           ³
//³ mv_par02              Ate o Vendedor                        ³
//³ mv_par03              Do Cliente                            ³
//³ mv_par04              Ate o Cliente                         ³
//³ mv_par05              Da Loja                               ³
//³ mv_par06              Ate a Loja                            ³
//³ mv_par07              Da Data                               ³
//³ mv_par08              Ate a Data                            ³
//³ mv_par09              Imprime Hora (Sim/Nao)                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCancel := "***** CANCELADO PELO OPERADOR *****"
wnrel   := nomeprog
wnrel   := SetPrint(cString,wnrel,cperg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,"",,,,.T.)

If nLastKey == 27
	Set Filter To
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|| RptDetail() })
Return NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao RptDetail                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function RptDetail
cbcont := 0
m_pag  := 1
li     := 80
cbtxt  := space(10)

cabec1 :="  DATA     HORA    MOTIVO                          C L I E N T E                                        CIDADE              PEDIDO"
cabec2 :="                                                                                                                                  "
//        XX.XX.XX   XX:XX   XX X------------------------X   XXXXXX-XX  X-------------------------------------X   X-------------X     XXXXXX

//SELECIONA VENDEDORES
cQuery1 := " SELECT A3_COD,A3_NOME "
cQuery1 += " FROM " + RetSqlName("SA3") +""
cQuery1 += " WHERE D_E_L_E_T_ ='' "
cQuery1 += " AND A3_COD BETWEEN '"+mv_par01 +"' AND '"+mv_par02+"'"

VENDEDOR = U_Qry2Array(cQuery1)

For x:=1 to len(VENDEDOR)
	//pedidos não entregues
	cQuery := "SELECT ZT.ZT_VEND,ZT.ZT_DATA,ZT.ZT_HORA,ZT.ZT_MOTIVO,"
	cQuery := cQuery + " ZT.ZT_CLIENTE,ZT.ZT_LOJA,ZT.ZT_PEDIDO,"
	cQuery := cQuery + " A1.A1_NOME,A1.A1_MUN,A3.A3_NOME, "
	cQuery := cQuery + " (SELECT SX5.X5_DESCRI FROM "+RetSqlName("SX5")+" SX5 
	cQuery := cQuery + " 	WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' AND SX5.D_E_L_E_T_ = ''  
	cQuery := cQuery + " 	AND SX5.X5_TABELA  = 'A5' and SX5.X5_CHAVE = ZT.ZT_MOTIVO) AS DESC_MOTIVO"
	cQuery := cQuery + " FROM " + RetSqlName("SZT") + " ZT (NOLOCK), "
	cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
	cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK) "
	cQuery := cQuery + " WHERE ZT.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + " AND A3.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + " AND ZT.ZT_FILIAL = '"+xFilial("SZT")+"'"
	cQuery := cQuery + " AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
	cQuery := cQuery + " AND A3.A3_FILIAL = '"+xFilial("SA3")+"'"
	cQuery := cQuery + " AND ZT.ZT_CLIENTE = A1.A1_COD AND ZT.ZT_LOJA = A1.A1_LOJA"
	cQuery := cQuery + " AND ZT.ZT_VEND = A3.A3_COD"
	cQuery := cQuery + " AND ZT.ZT_VEND = '"+VENDEDOR[x,1]+"'"
	cQuery := cQuery + " AND ZT.ZT_CLIENTE >= '"+mv_par03+"'"
	cQuery := cQuery + " AND ZT.ZT_CLIENTE <= '"+mv_par04+"'"
	cQuery := cQuery + " AND ZT.ZT_LOJA >= '"+mv_par05+"'"
	cQuery := cQuery + " AND ZT.ZT_LOJA <= '"+mv_par06+"'"
	cQuery := cQuery + " AND ZT.ZT_DATA >= '"+Dtos(mv_par07)+"'"
	cQuery := cQuery + " AND ZT.ZT_DATA <= '"+Dtos(mv_par08)+"'"
	cQuery := cQuery + " ORDER BY ZT.ZT_VEND,ZT.ZT_DATA,ZT.ZT_HORA,ZT.ZT_CLIENTE,ZT.ZT_LOJA"
	
	cQuery := changequery(cquery)
	TCQuery cQuery NEW ALIAS "TMP"
	TCSETFIELD("TMP","ZT_DATA","D")
	
	// atendimentos fora do roteiro
	cQuery := "SELECT ZV.ZV_VEND, ZV.ZV_DATA, ZV.ZV_HORA, ZV.ZV_DESCRMV, A3.A3_NOME, A1.A1_COD, A1.A1_NOME, A1.A1_MUN, ZV.ZV_DESCRMV, ZV.ZV_CLIENTE, ZV.ZV_LOJA "
	cQuery := cQuery + " FROM "
	cQuery := cQuery + RetSqlName("SZV") + " ZV (NOLOCK), "
	cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
	cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK)  "
	cQuery := cQuery + " WHERE ZV.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + "   AND A1.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + "   AND A3.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + "   AND ZV.ZV_FILIAL = '"+xFilial("SZV")+"'"
	cQuery := cQuery + "   AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
	cQuery := cQuery + "   AND A3.A3_FILIAL = '"+xFilial("SA3")+"'"
	cQuery := cQuery + "   AND ZV.ZV_CLIENTE = A1.A1_COD AND ZV.ZV_LOJA = A1.A1_LOJA"
	cQuery := cQuery + "   AND ZV.ZV_VEND = A3.A3_COD"
	cQuery := cQuery + "   AND ZV.ZV_VEND >= '"+VENDEDOR[x,1]+"'"
	cQuery := cQuery + "   AND ZV.ZV_CLIENTE >= '"+mv_par03+"'"
	cQuery := cQuery + "   AND ZV.ZV_CLIENTE <= '"+mv_par04+"'"
	cQuery := cQuery + "   AND ZV.ZV_LOJA >= '"+mv_par05+"'"
	cQuery := cQuery + "   AND ZV.ZV_LOJA <= '"+mv_par06+"'"
	cQuery := cQuery + "   AND ZV.ZV_DATA >= '"+Dtos(mv_par07)+"'"
	cQuery := cQuery + "   AND ZV.ZV_DATA <= '"+Dtos(mv_par08)+"'"
	cQuery := cQuery + " ORDER BY ZV.ZV_VEND, ZV.ZV_DATA, ZV.ZV_HORA, ZV.ZV_CLIENTE, ZV.ZV_LOJA"
	
	cQuery := changequery(cquery)
	TCQuery cQuery NEW ALIAS "_SZV"
	TCSETFIELD("_SZV","ZV_DATA","D")
	
	//pedidos entregues
	cQuery := " SELECT C5.C5_VEND1 VENDEDOR, C5.C5_DDTVISI AS DATAENT, C5.C5_DHORVIS AS HORAENT, 'Pedido Recebido' AS MOTIVO, "
	cQuery := cQuery + " A3.A3_NOME AS NOME, A1.A1_NOME AS NOMECLI, A1.A1_MUN AS MUNICIPIO, C5.C5_CLIENTE AS CLIENTE, C5.C5_LOJACLI AS LOJACLI "
	cQuery := cQuery + " FROM "
	cQuery := cQuery + RetSqlName("SC5") + " C5 (NOLOCK), "
	cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
	cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK)  "
	cQuery := cQuery + " WHERE C5.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + "   AND A1.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + "   AND A3.D_E_L_E_T_ <> '*' "
	cQuery := cQuery + "   AND C5.C5_FILIAL = '"+xFilial("SC5")+"'"
	cQuery := cQuery + "   AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
	cQuery := cQuery + "   AND A3.A3_FILIAL = '"+xFilial("SA3")+"'"
	cQuery := cQuery + "   AND C5.C5_CLIENTE = A1.A1_COD
	cQuery := cQuery + "   AND C5.C5_LOJACLI = A1.A1_LOJA"
	cQuery := cQuery + "   AND C5.C5_VEND1 = A3.A3_COD"
	cQuery := cQuery + "   AND C5.C5_VEND1 = '"+VENDEDOR[x,1]+"'"
	cQuery := cQuery + "   AND C5.C5_CLIENTE >= '"+mv_par03+"'"
	cQuery := cQuery + "   AND C5.C5_CLIENTE <= '"+mv_par04+"'"
	cQuery := cQuery + "   AND C5.C5_LOJACLI >= '"+mv_par05+"'"
	cQuery := cQuery + "   AND C5.C5_LOJACLI <= '"+mv_par06+"'"
	cQuery := cQuery + "   AND C5.C5_DDTVISI >= '"+Dtos(mv_par07)+"'"
	cQuery := cQuery + "   AND C5.C5_DDTVISI <= '"+Dtos(mv_par08)+"'"
	cQuery := cQuery + "   AND C5.C5_DHORVIS <> ' ' "//20170831 - desconsidera pedidos digitados
	cQuery := cQuery + " ORDER BY C5.C5_VEND1, C5.C5_DDTVISI, C5.C5_DHORVIS, C5.C5_CLIENTE, C5.C5_LOJACLI"
	
	cQuery := changequery(cquery)
	TCQuery cQuery NEW ALIAS "VEN"
	TCSETFIELD("VEN","C5_DDTVISI","D")
	
	
	_xMot01 := 0
	_xMot02 := 0
	_xMot03 := 0
	_xMot04 := 0
	_xMot05 := 0
	_xMot06 := 0
	_xMot07 := 0
	_xMotCp := 0
	_aMotivos := {}
	
	//SetRegua(TMP->(LastRec()))

	
	/*TMP->(dbgotop())
	Do While !TMP->(Eof())*/
		//titulo := "Vendedor: "+Alltrim(TMP->ZT_VEND)+"-"+AllTrim(TMP->A3_NOME)+" de "+Dtoc(mv_par07)+" a "+Dtoc(mv_par08)
		//cVend  := TMP->ZT_VEND
		titulo := "Vendedor: "+Alltrim(VENDEDOR[x,1])+"-"+AllTrim(VENDEDOR[x,2])+" de "+Dtoc(mv_par07)+" a "+Dtoc(mv_par08)
		cVend  := VENDEDOR[x,1]
		
		//Do While TMP->ZT_VEND == cVend .And. !TMP->(Eof())
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
		
			//20170831 - imprime a semana desta data
			if mv_par07 == mv_par08 // mesmo dia 
				/*
				nSem:= Val(Left(retSem(mv_par07),2)) 
				nValSem := IIF((nSem%2 == 0),1,0)  
				//_diaSemana := cvaltochar(DOW(mv_par07))
				_diaSemana := cvaltochar(DiaSemana(mv_par07))
				
				//_DiaSemana :=  NumeroDia(DOW(mv_par07), _nSemana) //segunda 
*/						

				cSem := retSem(mv_par07)
				nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(mv_par07), 4)+'0101'))==1, 1, 0)
				//nValSem := IIF((nSem%2 == 0),1,0)
				
				//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao invés de 1.
				nValSem := nSem%2 

				
				@ li, 010 PSAY "Semana "+cValtoChar(nValSem) +" - "+ _diaSemana
				li++
			Endif
			
			//IMPRESSÃO DE PEDIDOS NAO ENTREGUES
			@ li, 055 PSAY "ATENDIMENTOS NÃO REALIZADOS"
			
					
			li++
			li++
			SetRegua(TMP->(LastRec()))
			TMP->(dbgotop())
			
			Do While TMP->ZT_VEND == cVend .And. !TMP->(Eof())
			
				IncRegua()
				
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
			
			
			
				@ li, 000 PSAY TMP->ZT_DATA
				If mv_par09 == 1
					@ li, 011 PSAY TMP->ZT_HORA
				Endif
				@ li, 019 PSAY TMP->ZT_MOTIVO
				@ li, 022 PSAY Left(TMP->DESC_MOTIVO,25)
				
				_nPosMot := Ascan(_aMotivos,{|x| Alltrim(x[1]) == TMP->ZT_MOTIVO})
				if _nPosMot > 0 //já está, acumula
					_aMotivos[_nPosMot][3] += 1 		
				Else
					Aadd(_aMotivos, {TMP->ZT_MOTIVO,  TMP->DESC_MOTIVO, 1 })
				Endif
				
				//20140327 - Acumula tipos de motivo para imprimir no final
				/*Do Case
					Case TMP->ZT_MOTIVO == "01"
						@ li, 022 PSAY "CLIENTE FECHADO"
						_xMot01 := _xMot01 + 1
					Case TMP->ZT_MOTIVO == "02"
						@ li, 022 PSAY "CLIENTE NAO COMPROU"
						_xMot02 := _xMot02 + 1
					Case TMP->ZT_MOTIVO == "03"
						@ li, 022 PSAY "CLIENTE ABASTECIDO"
						_xMot03 := _xMot03 + 1
					Case TMP->ZT_MOTIVO == "04"
						@ li, 022 PSAY "CLIENTE EM ATRASO"
						_xMot04 := _xMot04 + 1
					Case TMP->ZT_MOTIVO == "05"
						@ li, 022 PSAY "CLIENTE PAROU DE TRABALHAR"
						_xMot05 := _xMot05 + 1
					Case TMP->ZT_MOTIVO == "06"
						@ li, 022 PSAY "COMPRADOR AUSENTE"
						_xMot06 := _xMot06 + 1
					Case TMP->ZT_MOTIVO == "07"
						@ li, 022 PSAY "CLIENTE QUINZENAL"
						_xMot07 := _xMot07 + 1
					OtherWise
						@ li, 022 PSAY "COMPRA EFETIVADA"
						_xMotCp := _xMotCp + 1
				EndCase*/
				
				@ li, 051 PSAY left(TMP->ZT_CLIENTE+"-"+TMP->ZT_LOJA+"  "+TMP->A1_NOME, 52)
				@ li, 104 PSAY Left(TMP->A1_MUN,19)
				@ li, 124 PSAY TMP->ZT_PEDIDO
				li:=li+1
				TMP->(DbSkip())
			Enddo
			
			If li > _nLin
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
			Endif
			li:=li+2
			@ li, 000 PSAY "** RESUMO DE ATENDIMENTOS NÃO REALIZADOS **"
			li:=li+1
			
			nTot := 0
			For nx := 1 to len (_aMotivos)
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY Padr("TOTAL "+Alltrim(_aMotivos[nx][2])+": ",35)  +Str( _aMotivos[nx][3],4,0)				
				
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
					
			/*
			If _xMot01 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Clientes Fechados:           "+Str(_xMot01,4,0)
			Endif
			If _xMot02 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Clientes Não Compraram:      "+Str(_xMot02,4,0)
			Endif
			If _xMot03 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Clientes Abastecidos:        "+Str(_xMot03,4,0)
			Endif
			If _xMot04 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Clientes em Atraso:          "+Str(_xMot04,4,0)
			Endif
			If _xMot05 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Clientes Pararam Trabalhar:  "+Str(_xMot05,4,0)
			Endif
			If _xMot06 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Compradores Ausentes:        "+Str(_xMot06,4,0)
			Endif
			If _xMot07 <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Clientes Quinzenais:         "+Str(_xMot07,4,0)
			Endif
			If _xMotCp <> 0
				li:=li+1
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY "Total Compras Efetivadas:          "+Str(_xMotCp,4,0)
			Endif
			li:=li+1
			If li > _nLin
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
			Endif                                                                
			*/
			      
			
				//nTot:=_xMot01+_xMot02+_xMot03+_xMot04+_xMot05+_xMot06+_xMot07+_xMotCp
				nTot += _aMotivos[nx][3]
			Next
			
			@ li, 000 PSAY "TOTAL GERAL ATENDIMENTOS NÃO REALIZADOS: "+Str(nTot,4,0)
			
			li++
			@li, 000 PSAY "________________________________________________________________________________________________________________________"
			li++
			
			//IMPRESSÃO DE PEDIDOS ENTREGUES ANTECIPADAMENTE
			li++
			@li, 050 PSAY "ATENDIMENTOS ANTECIPADOS"
			li++
			li++
			SetRegua(_SZV -> (LastRec()))
			_SZV -> (dbgotop())
			nTotAnt:=0
			Do While _SZV->ZV_VEND == cVend .And. !_SZV->(Eof())
				IncRegua()
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY _SZV->ZV_DATA
				If mv_par09 == 1
					@ li, 011 PSAY _SZV->ZV_HORA
				Endif
				//@ li, 019 PSAY _SZV -> ZV_MOTIVO
				@ li, 019 PSAY LEFT(_SZV->ZV_DESCRMV,15)
				@ li, 040 PSAY _SZV->ZV_CLIENTE + "-" +_SZV->ZV_LOJA+"  "+_SZV->A1_NOME
				@ li, 095 PSAY LEFT(_SZV->A1_MUN,16)
				
				@ li, 112 PSAY Roteiro(_SZV->A1_COD)
				
				li:=li+1
				nTotAnt:=nTotAnt+1
				_SZV -> (DbSkip())
			Enddo
			If li > _nLin
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
			Endif
			li:=li+2
			@ li, 000 PSAY "** RESUMO DE ATENDIMENTOS ANTECIPADOS**"
			li:=li+1
			If li > _nLin
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
			Endif
			@ li, 000 PSAY "TOTAL GERAL ATENDIMENTOS ANTECIPADOS: "+Str(nTotAnt,4,0)
			
			li++
			@li, 000 PSAY "________________________________________________________________________________________________________________________"
			li++
			//IMPRESSÃO DE PEDIDOS ENTREGUES
			li++
			@li, 055 PSAY "PEDIDOS RECEBIDOS"
			li++
			li++
			SetRegua(VEN -> (LastRec()))
			VEN -> (dbgotop())
			nTotEnt:=0
			Do While VEN -> VENDEDOR == cVend .And. !VEN -> (Eof())
				IncRegua()
				If li > _nLin
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
				Endif
				@ li, 000 PSAY Stod(VEN -> DATAENT)
				If mv_par09 == 1
					@ li, 011 PSAY VEN -> HORAENT
				Endif
				
				//20140327 - Mostra se esse pedido teve Motivo de não atendimento informado 
				_lMotivo := .F.
				TMP->(dbgotop())
				Do While !TMP->(Eof()) .and. _lMotivo == .F.
					if VEN->CLIENTE +VEN->LOJACLI == TMP->ZT_CLIENTE+TMP->ZT_LOJA
						_lMotivo := .T.
					Endif
					TMP->(DbSkip())
				Enddo
				
				@ li, 019 PSAY IIF(_lMotivo, "*"+VEN->MOTIVO,VEN->MOTIVO) 
				//@ li, 019 PSAY LEFT(VEN -> ZV_DESCRMV,20)
				@ li, 040 PSAY VEN -> CLIENTE + "-" +VEN -> LOJACLI+"  "+VEN -> NOMECLI
				@ li, 095 PSAY LEFT(VEN -> MUNICIPIO,16)
				
				@ li, 112 PSAY Roteiro(VEN -> CLIENTE)
				li:=li+1
				nTotEnt:=nTotEnt+1
				VEN -> (DbSkip())
			Enddo    
			                                         
			li:=li+1
			@ li, 000 PSAY "(*) - CLIENTE COM PEDIDO E ATENDIMENTO NÃO REALIZADO"
			li:=li+2 
			@ li, 000 PSAY "** RESUMO DE PEDIDOS RECEBIDOS **"
			li:=li+1
			If li > _nLin
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
			Endif
			@ li, 000 PSAY "TOTAL GERAL PEDIDOS RECEBIDOS: "+Str(nTotEnt,4,0)
			
			li++
			@li, 000 PSAY "________________________________________________________________________________________________________________________"
			li++
			
		//Enddo
	//Enddo
	
	
	
	/*
	
	
	
	// atendimentos fora do roteiro
	li:=80
	
	SetRegua(_SZV -> (LastRec()))
	_SZV -> (dbgotop())
	Do While ! _SZV -> (Eof())
	titulo := "Vendedor: "+Alltrim(_SZV->ZV_VEND)+"-"+AllTrim(_SZV->A3_NOME)+" de "+Dtoc(mv_par07)+" a "+Dtoc(mv_par08)
	cVend  := _SZV -> ZV_VEND
	Do While _SZV->ZV_VEND == cVend .And. !_SZV -> (Eof())
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	Do While _SZV -> ZV_VEND == cVend .And. !_SZV -> (Eof())
	IncRegua()
	If li > _nLin
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	Endif
	@ li, 000 PSAY _SZV -> ZV_DATA
	If mv_par09 == 1
	@ li, 011 PSAY _SZV -> ZV_HORA
	Endif
	//@ li, 019 PSAY _SZV -> ZV_MOTIVO
	@ li, 019 PSAY LEFT(_SZV -> ZV_DESCRMV,20)
	@ li, 051 PSAY _SZV -> ZV_CLIENTE + "-" +_SZV -> ZV_LOJA+"  "+_SZV -> A1_NOME
	@ li, 104 PSAY _SZV -> A1_MUN
	li:=li+1
	_SZV -> (DbSkip())
	Enddo
	Enddo
	Enddo
	*/
	DbSelectArea("_SZV")
	DbCloseArea()
	DbSelectArea("TMP")
	DbCloseArea()
	DbSelectArea("VEN")
	DbCloseArea()
NEXT
Eject

Set Device To Screen
//	TMP->(DbCloseArea())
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
static Function ValidPerg
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Ate o cliente      ?","Ate o cliente      ?","Ate o cliente      ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"05","Da loja            ?","Da loja            ?","Da loja            ?","mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Ate a loja         ?","Ate a loja         ?","Ate a loja         ?","mv_ch6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Data inicio        ?","Data inicio        ?","Data inicio        ?","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Data final         ?","Data final         ?","Data final         ?","mv_ch8","D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Imprime hora       ?","Imprime hora       ?","Imprime hora       ?","mv_ch9","N",01,0,0,"C","","mv_par09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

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

Static Function NumeroDia(_cNum, _nSemana)

Local _cDia := "" 

if _nSemana == 0

	do Case
	Case _cNum == 2 //segunda
		_cDia := 0
	Case _cNum == 3 //terça
		_cDia := 1
	Case _cNum == 4 //Quarta
		_cDia := 2
	Case _cNum == 5 //quinta
		_cDia := 3
	Case _cNum == 6 //exta
		_cDia := 4
	End Case
	
Else
	do Case
	Case _cNum == 2 //segunda
		_cDia := 5
	Case _cNum == 3 //terça
		_cDia := 6
	Case _cNum == 4 //Quarta
		_cDia := 7
	Case _cNum == 5 //quinta
		_cDia := 8
	Case _cNum == 6 //exta
		_cDia := 9
	End Case


Endif

Return _cDia



Static Function Roteiro(_cCliente)

Local _sQuery    := ""
Local _cRoteiro  := ""
Local cTmpAlias  := GetNextAlias()


	_sQuery := ""
	_sQuery := " SELECT DA7.DA7_PERCUR, "
	_sQuery += "        DA7.DA7_ROTA, "
	_sQuery += "        DA7.DA7_SEQUEN, "
	_sQuery += "        DA7.DA7_CLIENT, "
	_sQuery += "        DA7.DA7_SEMANA "
	_sQuery += "   FROM  "+RetSqlName("DA7")+" DA7 "      	
	_sQuery += "  WHERE  DA7_FILIAL     = '"+xfilial("DA7")+"' "
	_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
	_sQuery += "    AND DA7.DA7_CLIENT = '"+_cCliente+"'"
	_sQuery += " ORDER BY DA7_PERCUR, "
	_sQuery += "          DA7_SEQUEN, "
	_sQuery += "          DA7_CLIENT "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	
	Do While !(cTmpAlias)->(EOF())
			
		
		//VERIFICA SE O CLIENTE ESTA ROTEIRO, CASO NAO ESTEJA, NAO ENTRA NA EXPORTACAO
		_Visita := substr((cTmpAlias)->DA7_PERCUR,4,1)
		
		If _Visita $ "01234"
			_Semana := "0"
		elseIf _Visita $ "56789"
			_Semana := "1"
		elseIf _Visita $ "ABCDE"
			_Semana := "2"
		elseIf _Visita $ "FGHIJ"
			_Semana := "3"
		EndIf
		
		_DiaSemana := substr((cTmpAlias)->DA7_PERCUR,4,1)
		
		do case
			case _DiaSemana $ "05AF"
				_Dia := "Seg"    // Seg
			case _DiaSemana $ "16BG"
				_Dia := "Ter"    // Ter
			case _DiaSemana $ "27CH"
				_Dia := "Qua"    // Qua
			case _DiaSemana $ "38DI"
				_Dia := "Qui"    // Qui
			case _DiaSemana $ "49EJ"
				_Dia := "Sex"    // Sex
		endcase
		
		If Empty(_cRoteiro)
			_cRoteiro += "Sem "+_Semana+ " " +_Dia 
		Else
			_cRoteiro += "|Sem "+_Semana+ " "+_Dia
		Endif
		
		(cTmpAlias)->(DbSkip())
		
	End Do
	(cTmpAlias)->(DbCloseArea())
	

Return _cRoteiro