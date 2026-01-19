#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16050  ³ Autor ³ Germano Possamai Net  ³ Data ³ 12.05.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Atendimento x Realizado                       ³±±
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

user function dw16050()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CbTxt    := ""
CbCont   := ""
wnrel    := ""
nOrdem   := ""
tamanho  := "M"
limite   := 132
titulo   := "Ate.  Prev. x Realizado "
cDesc1   := "Este programa ira emitir a relacao de atendimentos efetuados em determinado"
cDesc2   := "periodo por vendedor conforme parametros informado pelo usuario."
cDesc3   := ""
cString  := "SZT"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "DW16050"
aLinha   := { }
nLastKey := 0
cPerg    := Padr("DW16050",Len(SX1->X1_GRUPO))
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
        //25/03/2014 000001 015177 14:11  POSTO DE COMBUSTIVEIS INCONFIDENCIA LTDA   PEDIDO  PEDIDO RECEBIDO          CANOAS          687914
cabec1 :="  DATA      SEQ   CLIENTE HORA  NOME CLIENTE                                MOTIVO                          CIDADE         NUM PED"
cabec2 :="                                                                                                                                  "
//        XX.XX.XX   XX:XX   XX X------------------------X   XXXXXX-XX  X-------------------------------------X   X-------------X     XXXXXX

//SELECIONA VENDEDORES
cQuery1 := " SELECT A3_COD, A3_NOME
cQuery1 += " FROM " + RetSqlName("SA3") +""
cQuery1 += " WHERE D_E_L_E_T_ ='' "
cQuery1 += " AND A3_COD BETWEEN '"+mv_par01 +"' AND '"+mv_par02+"'"

VENDEDOR = U_Qry2Array(cQuery1)

For n:=1 to len(VENDEDOR)
	
	//Carrega TMP com roteiro do vendedor no periodo
	cVend  := VENDEDOR[n][1]
	
	_aRote := Roteiro(cVend, mv_par07, mv_par08)
	_aDia  := EventosDia(cVend)
	titulo := "Vendedor: "+VENDEDOR[n][1]+"-"+VENDEDOR[n][2]+" de "+Dtoc(mv_par07)+" a "+Dtoc(mv_par08)
	
	_aMotivos := {}
	nTotAnt:=0
	nTotEnt:=0      
	nTotNVis:=0
	nTotRota:=Len(_aRote)
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	SetRegua(Len(_aRote))
	//inicia impressão do roteiro do vendedor
	
	For x := 1 to Len(_aRote)
		
		IncRegua()
		If li > _nLin
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
		Endif
		
		//Dia , sequencia e cliente
		@ li, 000 PSAY _aRote[x][1] //data
		@ li, 011 PSAY _aRote[x][2] //sequen
		@ li, 018 PSAY _aRote[x][3]
		//posiciona no registro do dia para obter as ocorrencias desse cliente no dia.
		
		/*1 ORI,
		2	VEND
		3	DATA
		4	HORA
		5	MOTIVO
		6	CLIENTE
		7	LOJACLIadmin
		8	PEDIDO
		9	NOMECLI
		10	NOMEVEN
		11	MUNICIPIO
		12  DESCMOT*/
		
		_nPos := aScan(_aDia, {|y| y[2] == cVend .and. y[3] == DTOS(_aRote[x][1]) .and. y[6] ==  _aRote[x][3]})
		_lAchou := .F.
		
		//se não achou nada.
		if _nPos == 0
			nTotNVis++
		Endif  
		
		While _nPos > 0 .and. _nPos <= Len(_aDia) .and. _aDia[_nPos][2] == cVend .and. _aDia[_nPos][3] == DTOS(_aRote[x][1]) .and. _aDia[_nPos][6] ==  _aRote[x][3]
			//Loop para imprimir todos os eventos do vendedor no dia do vendedor
			
			_cOri := ""
			
			If _aDia[_nPos][1] == 'SZT'
				_cOri := "NAO ATE"
				_nPosMot := Ascan(_aMotivos,{|x| Alltrim(x[1]) == _aDia[_nPos][5]})
				if _nPosMot > 0 //já está, acumula
					_aMotivos[_nPosMot][3] += 1
				Else
					Aadd(_aMotivos, {_aDia[_nPos][5],  _aDia[_nPos][12], 1 })
				Endif
			Endif
			
			if _aDia[_nPos][1] = 'SZV'
				_cOri := "AT FORA"
				nTotAnt++
			Endif
			
			_lMotivo := .F.
			if _aDia[_nPos][1] = 'SC5'
				_cOri := "PEDIDO"
				nTotEnt++
				
			Endif
			
			//@ li, 018 PSAY _aDia[_nPos][6]+"-"+_aDia[_nPos][7]+"  "+_aDia[_nPos][9]   
			@ li, 025 PSAY _aDia[_nPos][4]
			@ li, 032 PSAY _aDia[_nPos][9]
			//@ li, 075 PSAY _cOri
			//@ li, 083 PSAY Left(_aDia[_nPos][12],25)
			@ li, 075 PSAY Left(_aDia[_nPos][12],33)
			@ li, 108 PSAY Left(_aDia[_nPos][11],15)
			@ li, 124 PSAY _aDia[_nPos][8]
			li:=li+1   
			
			_aDia[_nPos][13] := "S"
			_lAchou := .T.
			
			_nPos++                                                                  
		Enddo           
		If !_lAchou
			li++
		Endif
				
	Next x
    
    //Imprime os que não estão na rota... todos cadastro do SZV
                
	li++
	@li, 050 PSAY "ATENDIMENTOS FORA DO ROTEIRO"
	li++
	li++
      
	For nx := 1 to Len(_aDia)
		    
		if _aDia[nx][13] == " "
			
			IncRegua()
			If li > _nLin
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
			Endif
			           
			_cOri := ""
			
			If _aDia[nx][1] == 'SZT'
				_cOri := "NAO ATE"
				_nPosMot := Ascan(_aMotivos,{|x| Alltrim(x[1]) == _aDia[nx][5]})
				if _nPosMot > 0 //já está, acumula
					_aMotivos[_nPosMot][3] += 1
				Else
					Aadd(_aMotivos, {_aDia[nx][5],  _aDia[nx][12], 1 })
				Endif
			Endif
			
			if _aDia[nx][1] = 'SZV'
				_cOri := "ATEN. FORA - "
				nTotAnt++
			Endif
			
			if _aDia[nx][1] = 'SC5'
				_cOri := ""
				nTotEnt++
				
			Endif
			
			@ li, 000 PSAY _aDia[nx][3] //data
			@ li, 011 PSAY _aDia[nx][6] //sequen
			@ li, 018 PSAY _aDia[nx][7]
			@ li, 025 PSAY _aDia[nx][4]
			@ li, 032 PSAY _aDia[nx][9]
			//@ li, 075 PSAY _cOri
			//@ li, 083 PSAY Left(_aDia[nx][12],25)
			@ li, 075 PSAY Left(_cOri + _aDia[nx][12],33)
			@ li, 108 PSAY Left(_aDia[nx][11],15)
			@ li, 124 PSAY _aDia[nx][8]
			li:=li+1   
			
			_aDia[nx][13] := "S"
        
        Endif
	
	
	Next    
    
			
    
	// TOTAL
	li++
	@ li, 000 PSAY "ATENDIMENTOS NÃO REALIZADOS"
	li++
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
		
		nTot += _aMotivos[nx][3]
	Next nx
	
	@ li, 000 PSAY "TOTAL ATENDIMENTOS NÃO REALIZADOS: "+Str(nTot,4,0)
	
	li++
	@li, 000 PSAY "________________________________________________________________________________________________________________________"
	li++
	
	If li > _nLin
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	Endif
	@ li, 000 PSAY "TOTAL ATENDIMENTOS ANTECIPADOS: "+Str(nTotAnt,4,0)
	
	li++
	@li, 000 PSAY "________________________________________________________________________________________________________________________"
	li++
	
	If li > _nLin
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	Endif
	@ li, 000 PSAY "TOTAL PEDIDOS RECEBIDOS: "+Str(nTotEnt,4,0)
	
	li++
	@li, 000 PSAY "________________________________________________________________________________________________________________________"
	li++
	

	If li > _nLin
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	Endif
	@ li, 000 PSAY "TOTAL CLIENTES NAO VISITADOS: "+Str(nTotNVis,4,0)
	
	li++
	@li, 000 PSAY "________________________________________________________________________________________________________________________"
	li++
	
		If li > _nLin
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
	Endif
	@ li, 000 PSAY "TOTAL CLIENTES DA ROTA: "+Str(nTotRota,4,0)
	
	li++
	@li, 000 PSAY "________________________________________________________________________________________________________________________"
	li++	
NEXT n
Eject

Set Device To Screen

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



Static Function Roteiro(_cVendedor, _dDataIni, _dDataFim)

Local _sQuery    := ""
Local _aRoteiro  := {}
Local cTmpAlias  := GetNextAlias()
Local _data := _dDataIni

While _data <=_dDataFim
	_sQuery := ""
	_sQuery := " SELECT DA7.DA7_PERCUR, "
	_sQuery += "        DA7.DA7_ROTA, "
	_sQuery += "        DA7.DA7_SEQUEN, "
	_sQuery += "        DA7.DA7_CLIENT, "
	_sQuery += "        DA7.DA7_SEMANA "
	_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
	_sQuery += "        "+RetSqlName("DA7")+" DA7, "
	_sQuery += "        "+RetSqlName("SA1")+" SA1 "	
	_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
	_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
	_sQuery += "    AND A1_FILIAL     = '"+xfilial("SA1")+"' "	
	_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
	_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA1.D_E_L_E_T_ = '' "	
	_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
	_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+AllTrim(_cVendedor)+"0"+"' AND '"+AllTrim(_cVendedor)+"9"+"' "
	_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
	_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "          
	_sQuery += "    AND SA1.A1_COD = DA7_CLIENT "
	_sQuery += "    AND SA1.A1_MSBLQL <> '1' "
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
				_Dia := "2"    // Seg
			case _DiaSemana $ "16BG"
				_Dia := "3"    // Ter
			case _DiaSemana $ "27CH"
				_Dia := "4"    // Qua
			case _DiaSemana $ "38DI"
				_Dia := "5"    // Qui
			case _DiaSemana $ "49EJ"
				_Dia := "6"    // Sex
		endcase
		
		
	/*	nSem:= Val(Left(retSem(_data),2))
		cValSem := Alltrim(str(IIF((nSem%2 == 0),1,0)))*/
		cSem := retSem(_data)
		nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(_data), 4)+'0101'))==1, 1, 0)
		//cValSem := Alltrim(str(IIF((nSem%2 == 0),1,0)))
		//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao invés de 1.
		cValSem := Alltrim(str(nSem%2 ))
		
		If Alltrim(str(DOW(_data))) == _Dia .and. _Semana == cValSem
			
			_lGera := .F.
			
			//20170330 - Verifica campo DA7_SEMANA - Que determina em qual semana especifica será enviado o cliente no roteiro.
			//If !Empty((cTmpAlias)->DA7_SEMANA) .and. (cTmpAlias)->DA7_SEMANA <> '5' //todas
			
			//quando criamos este campo de controle de semana
			If _data >= STOD("20170330") .and. (!Empty((cTmpAlias)->DA7_SEMANA) .and. (cTmpAlias)->DA7_SEMANA <> '5')
				nSem := (Val(Left(retSem(_data),2)))%4
				
				If (cTmpAlias)->DA7_SEMANA = '1' .and. nSem == 1 //0A
					_lGera := .T.
				Elseif (cTmpAlias)->DA7_SEMANA = '2'  .and. nSem == 2 //0B
					_lGera := .T.
				Elseif (cTmpAlias)->DA7_SEMANA = '3' .and. nSem == 3 //1A
					_lGera := .T.
				Elseif (cTmpAlias)->DA7_SEMANA = '4' .and. nSem == 0 //1B
					_lGera := .T.
				Endif
				
			Else
				_lGera := .T.
			Endif
			
		
			If _lGera
				AADD(_aRoteiro, {_data,(cTmpAlias)->DA7_SEQUEN,(cTmpAlias)->DA7_CLIENT})
			Endif
			
		Endif
		
		(cTmpAlias)->(DbSkip())
		
	End Do
	(cTmpAlias)->(DbCloseArea())
	
	_data := _data + 1
ENddo

Return _aRoteiro



Static function EventosDia(_cVendedor)

//pedidos não entregues
cQuery := "SELECT 'SZT' as ORI, ZT.ZT_VEND AS VEND  ,ZT.ZT_DATA As DATA   ,ZT.ZT_HORA as HORA    ,ZT.ZT_MOTIVO AS MOTIVO      ,ZT.ZT_CLIENTE as CLIENTE, "
cQuery := cQuery + "ZT.ZT_LOJA As LOJACLI      ,ZT.ZT_PEDIDO as PEDIDO, A1.A1_NOME as NOMECLI, A3.A3_NOME as NOMEVEN ,A1.A1_MUN AS MUNICIPIO,"
cQuery := cQuery + " (SELECT SX5.X5_DESCRI FROM "+RetSqlName("SX5")+" SX5
cQuery := cQuery + " 	WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' AND SX5.D_E_L_E_T_ = ''
cQuery := cQuery + " 	AND SX5.X5_TABELA  = 'A5' and SX5.X5_CHAVE = ZT.ZT_MOTIVO) AS DESCMOT  , ' ' AS USADO "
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
cQuery := cQuery + " AND ZT.ZT_VEND = '"+_cVendedor+"'"
cQuery := cQuery + " AND ZT.ZT_CLIENTE >= '"+mv_par03+"'"
cQuery := cQuery + " AND ZT.ZT_CLIENTE <= '"+mv_par04+"'"
cQuery := cQuery + " AND ZT.ZT_LOJA >= '"+mv_par05+"'"
cQuery := cQuery + " AND ZT.ZT_LOJA <= '"+mv_par06+"'"
cQuery := cQuery + " AND ZT.ZT_DATA >= '"+Dtos(mv_par07)+"'"
cQuery := cQuery + " AND ZT.ZT_DATA <= '"+Dtos(mv_par08)+"'"

cQuery := cQuery + "UNION ALL"

cQuery := cQuery + " SELECT 'SZV' as ORI, ZV.ZV_VEND AS VEND  ,ZV.ZV_DATA As DATA   ,ZV.ZV_HORA as HORA    ,' '  AS MOTIVO              ,ZV.ZV_CLIENTE as CLIENTE, "
cQuery := cQuery + " ZV.ZV_LOJA As LOJACLI      ,' '          as PEDIDO, A1.A1_NOME as NOMECLI, A3.A3_NOME as NOMEVEN, A1.A1_MUN AS MUNICIPIO, ZV.ZV_DESCRMV as DESCMOT , ' ' AS USADO  "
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
cQuery := cQuery + "   AND ZV.ZV_VEND = '"+_cVendedor+"'"
cQuery := cQuery + "   AND ZV.ZV_CLIENTE >= '"+mv_par03+"'"
cQuery := cQuery + "   AND ZV.ZV_CLIENTE <= '"+mv_par04+"'"
cQuery := cQuery + "   AND ZV.ZV_LOJA >= '"+mv_par05+"'"
cQuery := cQuery + "   AND ZV.ZV_LOJA <= '"+mv_par06+"'"
cQuery := cQuery + "   AND ZV.ZV_DATA >= '"+Dtos(mv_par07)+"'"
cQuery := cQuery + "   AND ZV.ZV_DATA <= '"+Dtos(mv_par08)+"'"

cQuery := cQuery + "UNION ALL"

cQuery := cQuery + " Select 'SC5' as ORI, C5.C5_VEND1  AS VEND,C5.C5_DDTVISI As DATA, C5.C5_DHORVIS as HORA,' '  AS MOTIVO              ,C5.C5_CLIENTE AS CLIENTE, "
cQuery := cQuery + "C5.C5_LOJACLI AS LOJACLI,C5.C5_NUM as PEDIDO   , A1.A1_NOME as NOMECLI, A3.A3_NOME as NOMEVEN, A1.A1_MUN AS MUNICIPIO,  'PEDIDO RECEBIDO' AS DESCMOT , ' ' AS USADO "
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
cQuery := cQuery + "   AND C5.C5_VEND1 = '"+_cVendedor+"'"
cQuery := cQuery + "   AND C5.C5_CLIENTE >= '"+mv_par03+"'"
cQuery := cQuery + "   AND C5.C5_CLIENTE <= '"+mv_par04+"'"
cQuery := cQuery + "   AND C5.C5_LOJACLI >= '"+mv_par05+"'"
cQuery := cQuery + "   AND C5.C5_LOJACLI <= '"+mv_par06+"'"
cQuery := cQuery + "   AND C5.C5_DDTVISI >= '"+Dtos(mv_par07)+"'"
cQuery := cQuery + "   AND C5.C5_DDTVISI <= '"+Dtos(mv_par08)+"'"         
cQuery := cQuery + "   AND EXISTS (Select C6_NUM "
cQuery := cQuery + "   				FROM "+RetSqlName("SC6") + " C6 "
cQuery := cQuery + "   				where C6.C6_NUM = C5.C5_NUM "
cQuery := cQuery + "   				and C6.C6_FILIAL = C5.C5_FILIAL "
cQuery := cQuery + "   				and C6.C6_CF IN ('5202','5405','5102','5910') ) "
cQuery := cQuery + " ORDER BY VEND, CLIENTE, LOJACLI, DATA, HORA "

cQuery := changequery(cquery)

DIA := U_Qry2Array(cQuery)


Return DIA

