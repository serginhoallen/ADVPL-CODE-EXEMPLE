
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPS080   บ Autor ณ PAOLA              บ Data ณ  25/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPS080()

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Saldo de Fornecedores por Dia"
Private cPict        := ""
Private titulo       := "Saldo de Fornecedores por dia"
Private  nLin        := 80
Private  Cabec2      := ""
Private  Cabec1      := "Fornecedor     "
Private aDias     := {} // Numero de dias
Private aSaldo    := {}// Saldo por fornecedor
Private nDias     := 0 // Quantos dias para emitir o relatorio

//xxxxxxXXXXXXXXX AXXXXXXXXXXXXXXXXXXXXAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA   99,999,999.99   999,999,999.99    999999    999,999.99   999,999.99   999,999,999.99
/*..                         0         1         2         3         4         5         6         7         8         9         10        11        12        13       140      150
0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/

Private imprime      := .T.
Private aOrd         := {}
Private cPerg        := PADR("IPS080",10)
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "IPS080" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "IPS080" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "SE2"
Private Li           := 80
// Verifica saldo de caixas 
Private cCaixa:=""
Private cBanco:= ""
Private nSalBco:=nSalCXA:=nSalBcoa:=nSalCLI:=nSalFor:=0
Private aSaldoCXA :={} // Saldo por CAIXA e dia
Private aSaldoBCO :={} // Saldo por BCO e dia
Private aSaldoBCOA:={}// Saldo por BCO aplicacao e dia

For nx:=1 to 31
   aaDD(aSaldoCXA,{nx,0})
   aaDD(aSaldoBCO,{nx,0})
   aaDD(aSaldoBCOA,{nx,0})
Next


ValidPerg()

dbSelectArea("SE2")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)


Pergunte( cPerg ,.f. )

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo    := If(aReturn[4]==1,15,18)


Processa( {|| FCont()}, "Aguarde...","Processando as informacoes...")

If aReturn[5] == 1
	ourspool(wnrel) //Chamada do Spool de Impressao
Endif
MS_FLUSH() //Libera fila de relatorios em spool

Return

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function FCont()
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


 // Valor a pagar por fornecedor

cQuery2 :=" SELECT SUM(E2_SALDO)SALFOR,E2_FORNECE,E2_LOJA,E2_VENCREA,E2_EMIS1,E2_NOMFOR,E2_TIPO "
cQuery2 +="   FROM " + RetSQLName("SE2") "
cQuery2 += "     WHERE E2_FILIAL   = '" +xFilial("SE2") + "'  "
//cQuery2 += "       AND E2_FORNECE  >= '" + MV_PAR03 + "'"
//cQuery2 += "       AND E2_FORNECE  <= '" + MV_PAR04 + "'"
cQuery2 += "       AND E2_VENCREA  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E2_VENCREA  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E2_SALDO > 0 AND D_E_L_E_T_ <> '*' "
cQuery2 += " GROUP BY E2_FORNECE,E2_LOJA,E2_VENCREA,E2_EMIS1,E2_NOMFOR,E2_TIPO "
cQuery2 += " ORDER BY E2_FORNECE,E2_LOJA"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_FOR_DIA.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLD",.F.,.T.)
TcSetField('SLD','E2_EMIS1'  ,	'D')
TcSetField('SLD','E2_VENCREA',	'D')

For j := 1 To 31
	
	dDataVenc := MV_PAR01+j-1
	AAdd(aDias, dDataVenc )
	
Next

DbGotop()
DbSelectArea("SLD")
Do While !Eof()
		
		nPos := aScan( aSaldo, { |Y| Y[1] == alltrim(Sld->E2_Nomfor) } )
		If nPos > 0
			nDia := aScan( aDias, Sld->E2_VencRea  )
			If nDia > 0
			   If Sld->E2_TIPO $ "PA \NCF" // Se for adinatamento ou devolucao diminui o valor
			     aSaldo[nPos,nDia+1]-=Sld->SalFor
			   Else
			      aSaldo[nPos,nDia+1]+=Sld->SalFor
			   Endif  
			Endif
		Else
			aAdd( aSaldo , { alltrim(Sld->E2_NomFor) ,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0  } )
       		nPos := aScan( aSaldo, { |Y| Y[1] == alltrim(Sld->E2_Nomfor) } )
	        nDia := aScan( aDias, Sld->E2_VencRea  ) // Verifica a coluna do dia a gravar o valor
			If nDia > 0
			
				If Sld->E2_TIPO $ "PA \NCF" // Se for adinatamento ou devolucao diminui o valor
			     aSaldo[nPos,nDia+1]-=Sld->SalFor
			   	Else
			      aSaldo[nPos,nDia+1]+=Sld->SalFor
			    Endif 
		
			Endif
		Endif
	    nSalFor+= Sld->Salfor
	
	DbSelectArea("SLD")
	DbSkip()
EndDo
SLD->(DbCloseArea())


// Valores a receber de clientes
cQuery2 :=" SELECT SUM(E1_SALDO)SALCLI,E1_CLIENTE,E1_LOJA,E1_VENCREA,E1_EMIS1,E1_NOMCLI,E1_TIPO "
cQuery2 +="   FROM " + RetSQLName("SE1") "
cQuery2 += "     WHERE E1_FILIAL   = '" +xFilial("SE1") + "'  "
cQuery2 += "       AND E1_VENCREA  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E1_VENCREA  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E1_SALDO > 0 AND D_E_L_E_T_ <> '*' "
cQuery2 += " GROUP BY E1_CLIENTE,E1_LOJA,E1_VENCREA,E1_EMIS1,E1_NOMCLI,E1_TIPO "
cQuery2 += " ORDER BY E1_CLIENTE,E1_LOJA"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_CLI_DIA.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDCLI",.F.,.T.)
TcSetField('SLDCLI','E1_EMIS1'  ,	'D')
TcSetField('SLDCLI','E1_VENCREA',	'D')


DbGotop()
DbSelectArea("SLDCLI")
Do While !Eof()
		
	    nSalcli+= Sldcli->Salcli
	
	DbSelectArea("SLDCLI")
	DbSkip()
EndDo
SLDCLI->(DbCloseArea())






DbSelectArea("SE8")
cQuery2 :=" SELECT SUM(E8_SALATUA)SALCXA ,E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_COD,A6_AGENCIA,A6_NUMCON"
cQuery2 += "  FROM " + RetSQLName("SE8") + " SE8, " + RetSqlName( 'SA6' ) + " SA6 "
cQuery2 += "     WHERE E8_FILIAL   = '" +xFilial("SE8") + "'  "
cQuery2 += "       AND E8_DTSALAT >=  ('"+Dtos(MV_PAR01)+"')"  
cQuery2 += "       AND E8_DTSALAT <=  ('"+Dtos(MV_PAR02)+"')"  
cQuery2 += "       AND E8_BANCO    =  A6_COD                "
cQuery2 += "       AND E8_AGENCIA  =  A6_AGENCIA            "
cQuery2 += "       AND E8_CONTA    =  A6_NUMCON             "  
cQuery2 += "       AND A6_TIPOCTA  =  '1'                   "
cQuery2 += "       AND A6_FLUXCAI  =  'S'                   "
cQuery2 += "       AND SE8.D_E_L_E_T_ <> '*' "
cQuery2 += "       AND SA6.D_E_L_E_T_ <> '*' "
cQuery2 += " GROUP BY E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_COD,A6_AGENCIA,A6_NUMCON"
cQuery2 += " ORDER BY E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_CXA.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"CXA",.F.,.T.)
TcSetField('CXA','E8_DTSALAT' ,'D')
DbSelectArea("CXA")
DbGotop()
Do While !Eof()
		
		
		nDia := aScan( aDias, CXA->E8_DTSALAT  )
		If nDia > 0
		    aSaldoCXA[nDia][2] += CXA->SALCXA
		Endif
    	nSalCXA+= Cxa->SalCxa   

DbSelectArea("CXA")
DbSKIP()
Enddo

CXA->(DbCloseArea())

// Verifica saldo de bancos 

DbSelectArea("SE8")
cQuery2 :=" SELECT SUM(E8_SALATUA)SALBCO ,E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_COD,A6_AGENCIA,A6_NUMCON"
cQuery2 += "  FROM " + RetSQLName("SE8") + " SE8, " + RetSqlName( 'SA6' ) + " SA6 "
cQuery2 += "     WHERE E8_FILIAL   = '" +xFilial("SE8") + "'  "
cQuery2 += "       AND E8_DTSALAT >=  ('"+Dtos(MV_PAR01)+"')"  
cQuery2 += "       AND E8_DTSALAT <=  ('"+Dtos(MV_PAR02)+"')"  
cQuery2 += "       AND E8_BANCO    =  A6_COD              "
cQuery2 += "       AND E8_AGENCIA  =  A6_AGENCIA            "
cQuery2 += "       AND E8_CONTA    =  A6_NUMCON              "  
cQuery2 += "       AND A6_TIPOCTA  =  '2'                   "
cQuery2 += "       AND A6_FLUXCAI  =  'S'                   "
cQuery2 += "       AND SE8.D_E_L_E_T_ <> '*' "
cQuery2 += "       AND SA6.D_E_L_E_T_ <> '*' "
cQuery2 += " GROUP BY E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_COD,A6_AGENCIA,A6_NUMCON "
cQuery2 += " ORDER BY E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_BC0.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"BCO",.F.,.T.)
TcSetField('BCO','E8_DTSALAT' ,'D')
DbSelectArea("BCO")
DbGotop()
Do While !Eof()
	nDia := aScan( aDias, BCO->E8_DTSALAT  )
	
	If nDia > 0
	    aSaldoBCO[nDia][2] += BCO->SALBCO
	Endif
    	
   nSalBCO+= BCO->SalBCO   

DbSelectArea("BCO")
DbSKIP()
Enddo


BCO->(DbCloseArea())

           
// Verifica saldo de bancos Aplicacao
DbSelectArea("SE8")
cQuery2 :=" SELECT SUM(E8_SALATUA)SALBCOA ,E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_COD,A6_AGENCIA,A6_NUMCON"
cQuery2 += "  FROM " + RetSQLName("SE8") + " SE8, " + RetSqlName( 'SA6' ) + " SA6 "
cQuery2 += "     WHERE E8_FILIAL   = '" +xFilial("SE8") + "'  "
cQuery2 += "       AND E8_DTSALAT >=  ('"+Dtos(MV_PAR01)+"')"  
cQuery2 += "       AND E8_DTSALAT <=  ('"+Dtos(MV_PAR02)+"')"  
cQuery2 += "       AND E8_BANCO    =  A6_COD              "
cQuery2 += "       AND E8_AGENCIA  =  A6_AGENCIA            "
cQuery2 += "       AND E8_CONTA    =  A6_NUMCON              "  
cQuery2 += "       AND A6_TIPOCTA  =  '3'                   "
cQuery2 += "       AND A6_FLUXCAI  =  'S'                   "
cQuery2 += "       AND SE8.D_E_L_E_T_ <> '*' "
cQuery2 += "       AND SA6.D_E_L_E_T_ <> '*' "
cQuery2 += " GROUP BY E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT,A6_NOME,A6_TIPOCTA,A6_FLUXCAI,A6_COD,A6_AGENCIA,A6_NUMCON "
cQuery2 += " ORDER BY E8_BANCO,E8_AGENCIA,E8_CONTA,E8_DTSALAT"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_BC0A.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"BCOA",.F.,.T.)
TcSetField('BCOA','E8_DTSALAT' ,'D')
DbSelectArea("BCOA")
DbGotop()
Do While !Eof()
   	nDia := aScan( aDias, BCOA->E8_DTSALAT  )
	If nDia > 0
	    aSaldoBCOA[nDia][2] += BCOA->SALBCOA
	Endif
    nSalBCOA+= BCOA->SalBCOA   

DbSelectArea("BCOA")
DbSKIP()
Enddo

BCOA->(DbCloseArea())

ImpRel()
Return

Static Function ImpRel()


aSort(aSaldo,,,{|x,y| X[1] < Y[1] } )

Private nCol2:=nCol3:=nCol4:=nCol5:=nCol6:=nCol7:=nCol8:=nCol9:=nCol10:=0
private nCol11:=nCol12:=nCol13:=nCol14:=nCol15:=nCol16:=nCol17:=nCol18:=nCol19:=nCol20:=0
Private nCol21:=nCol22:=nCol23:=nCol24:=nCol25:=nCol26:=nCol27:=nCol28:=nCol29:=nCol30:=nCol31:=0


ProcRegua( Len( aSaldo ) )

For j := 1 To 16 // Primeiros 10 dias
		Cabec1:= Cabec1 + space(3)+Dtoc(aDias[j])
Next

Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
Li += 1 

@ Li, 000 PSay "Saldo CAIXA"

nCol:= 18
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoCXA[nI,2] Picture "@E 9,999,999.99"
    nCol+=13
Next

Li++

@ Li, 000 PSay "Saldo BANCO"
nCol:= 18
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoBCO[nI,2] Picture "@E 9,999,999.99"
    nCol+=13
Next
Li++

@ Li, 000 PSay "BCO APLICACAO"
nCol:= 18
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoBCOA[nI,2] Picture "@E 9,999,999.99"
    nCol+=13
Next

Li++

@ Li, 000 PSay "Vlr.Recebido Clientes ->"
@ Li ,030 PSay nSalCLI Picture "@E 9,999,999.99"

Li++


For	nI := 1 To Len( aSaldo )
	If Li > 60
		Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
   		Li += 1   
	EndIf



	Li += 1                      
	@ Li, 000 PSay Left(aSaldo[nI,1],15)
	@ Li ,018 PSay  aSaldo[nI,2] Picture "@E 9,999,999.99"
	@ Li ,031 PSay  aSaldo[nI,3] Picture "@E 9,999,999.99"
	@ Li ,044 PSay  aSaldo[nI,4] Picture "@E 9,999,999.99"
	@ Li ,057 PSay  aSaldo[nI,5] Picture "@E 9,999,999.99"
	@ Li ,070 PSay  aSaldo[nI,6] Picture "@E 9,999,999.99"
	@ Li ,083 PSay  aSaldo[nI,7] Picture "@E 9,999,999.99"
	@ Li ,096 PSay  aSaldo[nI,8] Picture "@E 9,999,999.99"
	@ Li ,109 PSay  aSaldo[nI,9] Picture "@E 9,999,999.99"
	@ Li ,122 PSay  aSaldo[nI,10] Picture "@E 9,999,999.99"
	@ Li ,135 PSay  aSaldo[nI,11] Picture "@E 9,999,999.99"
	@ Li ,148 PSay  aSaldo[nI,12] Picture "@E 9,999,999.99"
	@ Li ,161 PSay  aSaldo[nI,13] Picture "@E 9,999,999.99"
	@ Li ,174 PSay  aSaldo[nI,14] Picture "@E 9,999,999.99"
	@ Li ,187 PSay  aSaldo[nI,15] Picture "@E 9,999,999.99"
	@ Li ,200 PSay  aSaldo[nI,16] Picture "@E 9,999,999.99"

	nCol2+=aSaldo[nI,2]
	nCol3+=aSaldo[nI,3]
	nCol4+=aSaldo[nI,4]
	nCol5+=aSaldo[nI,5]	
	nCol6+=aSaldo[nI,6]
	nCol7+=aSaldo[nI,7]
	nCol8+=aSaldo[nI,8]
	nCol8+=aSaldo[nI,9]
	nCol10+=aSaldo[nI,10]
	nCol11+=aSaldo[nI,11]
	nCol12+=aSaldo[nI,12]					
	nCol13+=aSaldo[nI,13]
	nCol14+=aSaldo[nI,14]
    nCol15+=aSaldo[nI,15]
	nCol16+=aSaldo[nI,16]						
Next

	Li += 2   
	@ Li, 000 PSay "Total->"
	@ Li ,018 PSay  nCol2   Picture "@E 9,999,999.99"
	@ Li ,031 PSay  nCol3   Picture "@E 9,999,999.99"
	@ Li ,044 PSay  nCol4   Picture "@E 9,999,999.99"
	@ Li ,057 PSay  nCol5   Picture "@E 9,999,999.99"
	@ Li ,070 PSay  nCol6   Picture "@E 9,999,999.99"
	@ Li ,083 PSay  nCol7   Picture "@E 9,999,999.99"
	@ Li ,096 PSay  nCol8   Picture "@E 9,999,999.99"
	@ Li ,109 PSay  nCol9   Picture "@E 9,999,999.99"
	@ Li ,122 PSay  nCol10  Picture "@E 9,999,999.99"
	@ Li ,135 PSay  nCol11  Picture "@E 9,999,999.99"
	@ Li ,148 PSay  nCol12  Picture "@E 9,999,999.99"
	@ Li ,161 PSay  nCol13  Picture "@E 9,999,999.99"
	@ Li ,174 PSay  nCol14  Picture "@E 9,999,999.99"
	@ Li ,187 PSay  nCol15  Picture "@E 9,999,999.99"
	@ Li ,200 PSay  nCol16  Picture "@E 9,999,999.99"

                                   
li:=80
Cabec1      := "Fornecedor     "
// Mais 10 dias
For j := 17 To 31 // Primeiros 10 dias
     Cabec1:= Cabec1 + space(3)+Dtoc(aDias[j])
Next
Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
Li += 1 

@ Li, 000 PSay "Saldo CAIXA"
nCol:= 18
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoCXA[nI,2] Picture "@E 9,999,999.99"
    nCol+=13
Next

Li++

@ Li, 000 PSay "Saldo BANCO"
nCol:= 18
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoBCO[nI,2] Picture "@E 9,999,999.99"
    nCol+=13
Next
Li++

@ Li, 000 PSay "BANCO APLICACAO"
nCol:= 18
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoBCOA[nI,2] Picture "@E 9,999,999.99"
    nCol+=13
Next

Li++

@ Li, 000 PSay "Vlr.Recebido Clientes ->"
@ Li ,030 PSay nSalCLI Picture "@E 9,999,999.99"

Li++


For	nI := 1 To Len( aSaldo )
	If Li > 60
		Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
   		Li += 1   
	EndIf

	Li += 1                      
	@ Li, 000 PSay left(aSaldo[nI,1],15)
	@ Li ,018 PSay aSaldo[nI,17] Picture "@E 9,999,999.99"
	@ Li ,031 PSay aSaldo[nI,18] Picture "@E 9,999,999.99"
	@ Li ,044 PSay aSaldo[nI,19] Picture "@E 9,999,999.99"
	@ Li ,057 PSay aSaldo[nI,20] Picture "@E 9,999,999.99"
	@ Li ,070 PSay aSaldo[nI,21] Picture "@E 9,999,999.99"
	@ Li ,083 PSay aSaldo[nI,22] Picture "@E 9,999,999.99"
	@ Li ,096 PSay aSaldo[nI,23] Picture "@E 9,999,999.99"
	@ Li ,109 PSay aSaldo[nI,24] Picture "@E 9,999,999.99"
	@ Li ,122 PSay aSaldo[nI,25] Picture "@E 9,999,999.99"
	@ Li ,135 PSay aSaldo[nI,26] Picture "@E 9,999,999.99"
	@ Li ,148 PSay aSaldo[nI,27] Picture "@E 9,999,999.99"
	@ Li ,161 PSay aSaldo[nI,28] Picture "@E 9,999,999.99"
	@ Li ,174 PSay aSaldo[nI,29] Picture "@E 9,999,999.99"
	@ Li ,187 PSay aSaldo[nI,30] Picture "@E 9,999,999.99"
	@ Li ,200 PSay aSaldo[nI,31] Picture "@E 9,999,999.99"


	nCol17+=aSaldo[nI,17]
	nCol18+=aSaldo[nI,18]
	nCol19+=aSaldo[nI,19]	
	nCol20+=aSaldo[nI,20]
	nCol21+=aSaldo[nI,21]
	nCol22+=aSaldo[nI,22]
	nCol23+=aSaldo[nI,23]
	nCol24+=aSaldo[nI,24]
	nCol25+=aSaldo[nI,25]
	nCol26+=aSaldo[nI,26]					
	nCol27+=aSaldo[nI,27]
	nCol28+=aSaldo[nI,28]
    nCol29+=aSaldo[nI,29]
	nCol30+=aSaldo[nI,30]
    nCol31+=aSaldo[nI,31]

Next

	Li += 2   
	@ Li, 000 PSay "Total->"
	@ Li ,018 PSay  nCol17  Picture "@E 9,999,999.99"
	@ Li ,031 PSay  nCol18  Picture "@E 9,999,999.99"
	@ Li ,044 PSay  nCol19  Picture "@E 9,999,999.99"
	@ Li ,057 PSay  nCol20  Picture "@E 9,999,999.99"
	@ Li ,070 PSay  nCol21  Picture "@E 9,999,999.99"
	@ Li ,083 PSay  nCol22  Picture "@E 9,999,999.99"
	@ Li ,096 PSay  nCol23  Picture "@E 9,999,999.99"
	@ Li ,109 PSay  nCol24  Picture "@E 9,999,999.99"
	@ Li ,122 PSay  nCol25  Picture "@E 9,999,999.99"
	@ Li ,135 PSay  nCol26  Picture "@E 9,999,999.99"
	@ Li ,148 PSay  nCol27  Picture "@E 9,999,999.99"
	@ Li ,161 PSay  nCol28  Picture "@E 9,999,999.99"
	@ Li ,174 PSay  nCol29  Picture "@E 9,999,999.99"
	@ Li ,187 PSay  nCol30  Picture "@E 9,999,999.99"
	@ Li ,200 PSay  nCol31  Picture "@E 9,999,999.99"

Li += 2

@ Li, 000 PSay "Saldo CAIXA "
@ Li ,030 PSay  nSALCXA   Picture "@E 9,999,999.99"
Li += 1   
@ Li, 000 PSay "Saldo BANCO "
@ Li ,030 PSay  nSALBCO   Picture "@E 9,999,999.99"
Li += 1   
@ Li, 000 PSay "Saldo BANCO Aplicacao "
@ Li ,030 PSay  nSALBCOA   Picture "@E 9,999,999.99"
                        
Li += 1   
@ Li, 000 PSay "TOTAIS "
@ Li ,030 PSay  (nSALCXA+nSALBCO+nSALBCOA+nSALCLI-nSalFOR)   Picture "@E 9,999,999.99"


Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()
Local nn
Local aPerg :={}

//..            Ordem             Perguntas     Variavel  Tipo Tam Dec  Variavel  GSC   F3      Def01   Def02         Def03  Def04     Def05 Valida็ao
aAdd( aPerg , { "01","Da Data            ?"             , "mv_ch1", "D",   8 , 0 ,"MV_PAR01","G" ,""   , ""     ,""          ,""      ,"" ," ", " " ,""   ,""   })
aAdd( aPerg , { "02","Ate a Data         ?"             , "mv_ch2", "D",   8 , 0 ,"MV_PAR02","G" ,""   , ""     ,""          ,""      ,"" ," ", " " ,""   ,""   })
aAdd( aPerg , { "01","Do Fornecedor      ?"             , "mv_ch3", "C",   6 , 0 ,"MV_PAR03","G" ,""   , ""     ,""          ,""      ,"" ," ", " " ,""   ,""   })
aAdd( aPerg , { "02","Ate o Fornecedor   ?"             , "mv_ch4", "C",   6 , 0 ,"MV_PAR04","G" ,""   , ""     ,""          ,""      ,"" ," ", " " ,""   ,""   })


DbSelectArea("SX1")
cPerg := Left( cPerg + Space( Len(X1_GRUPO) ) , Len(X1_GRUPO) )
DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.t.)
		Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14]
		MsUnlock()
	End
Next

Return
