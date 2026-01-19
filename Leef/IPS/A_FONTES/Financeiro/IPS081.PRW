#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
#Define  CRLF    (chr(13)+chr(10))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPS081   º Autor ³ PAOLA              º Data ³  07/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPS081()

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := "Saldo de Fornecedores por Dia"
Private cPict        := ""
Private titulo       := "Fluxo de Caixa - Realizado por dia"
Private  nLin        := 80
Private  Cabec2      := ""
Private  Cabec1      := "Fornecedor"+ space(18)
Private aDias     := {} // Numero de dias
Private aSaldo    := {}// Saldo por fornecedor
Private nDias     := 0 // Quantos dias para emitir o relatorio
Private aSaldoCXA :={} // Saldo por CAIXA e dia
Private aSaldoBCO :={} // Saldo por BCO e dia
Private aSaldoBCOA:={}// Saldo por BCO aplicacao e dia
Private aSaldoCLI :={}// Saldo por Cliente e dia
Private aSalESTP :={}// Saldo por dia estornos a pagar- saida
Private aSalESTR :={}// Saldo por dia estornos a receber- entrada
Private aSalMOVP :={}// Saldo por dia do movimento bancario Pagar
Private aSalMOVR :={}// Saldo por dia do movimento bancario Receber
private aSalTOT  :={}// Saldo total dos dias RECEBER - PAGAR
Private cArquivo  := "Arq_" + Substr(Dtos(dDataBase),3,2) + Substr(Dtos(dDataBase),5,2) + Substr(Dtos(dDataBase),7,2) + "_" + Left(Time(),2) + "_" + Substr(Time(),4,2) + "_" + Right(Time(),2) + ".CSV" // Arquivo que sera lido pelo excel
Private cTexto    := ""
Private nHdl
Private oExcelApp
Private cDir      := GetSrvProfString("ROOTPATH","")   // diretorio do protheus_data
Private cPasta    := "c:\temp\"

// Definicao da pasta para armazenar arquivos do usuario abaixo da pasta spool
MakeDir(cPasta)
//cPasta += "arquivos\"
MakeDir(cPasta)


For nx:=1 to 31
   aaDD(aSaldoCXA,{nx,0})
   aaDD(aSaldoBCO,{nx,0})
   aaDD(aSaldoBCOA,{nx,0})
   aaDD(aSaldoCLI ,{nx,0})
   aaDD(aSalESTP  ,{nx,0})
   aaDD(aSalESTR  ,{nx,0})
   aaDD(aSalMOVP  ,{nx,0})
   aaDD(aSalMOVR  ,{nx,0})
  	aaDD(aSalTot   ,{nx,0})
Next
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo CSV.                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdl := fCreate(cPasta+cArquivo)
If FERROR() != 0
	IW_MsgBox("Erro ao criar o arquivo "+cArquivo+". Código do erro: "+Str(FERROR()),"Atenção","STOP")
	Return Nil
Endif


//xxxxxxXXXXXXXXX AXXXXXXXXXXXXXXXXXXXXAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA   99,999,999.99   999,999,999.99    999999    999,999.99   999,999.99   999,999,999.99
/*..                         0         1         2         3         4         5         6         7         8         9         10        11        12        13       140      150
0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/

Private imprime      := .T.
Private aOrd         := {}
Private cPerg        := PADR("IPS081",10)
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 232
Private tamanho      := "G"
Private nomeprog     := "IPS081" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "IPS081" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "SE5"
Private Li           := 80
// Verifica saldo de caixas 
Private cCaixa:=""
Private cBanco:= ""
Private nSalBco:=nSalCXA:=nSalBcoa:=nSalCLI:=nSalFor:=nSalESTP:=nSalESTR:=nSalMOVP:=nSalMOVR:=nSalCol:=0



ValidPerg()

dbSelectArea("SE5")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)


Pergunte( cPerg ,.f. )

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo    := IIf(aReturn[4]==1,15,18)


Processa( {|| FCont()}, "Aguarde...","Processando as informacoes...")

If aReturn[5] == 1
	ourspool(wnrel) //Chamada do Spool de Impressao
Endif
MS_FLUSH() //Libera fila de relatorios em spool

Return

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function FCont()
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


// Valores pagos no periodo

cQuery2 :=" SELECT SUM(E5_VALOR)SALFOR,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF,E5_PREFIXO"
cQuery2 +="   FROM " + RetSQLName("SE5") "
cQuery2 += "     WHERE E5_FILIAL   = '" +xFilial("SE5") + "'  "
cQuery2 += "       AND E5_DTDISPO  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E5_DTDISPO  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E5_TIPODOC NOT IN ('DC','JR','CP','ES','CH','MT')" 
cQuery2 += "       AND E5_MOTBX IN ('NOR','DEB') AND E5_SITUACA = '' "
cQuery2 += "       AND E5_RECPAG = 'P' AND D_E_L_E_T_ <> '*'  "
cQuery2 += " GROUP BY E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF,E5_PREFIXO"
cQuery2 += " ORDER BY E5_CLIFOR ,E5_LOJA"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_FOR_DIA.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDFOR",.F.,.T.)
TcSetField('SLDFOR','E5_DTDISPO' ,'D')

For j := 1 To 31
	
	dDataVenc := MV_PAR01+j-1
	AAdd(aDias, dDataVenc )
	
Next

Private nNomFor :=Space(15)
Private nCodFor :=Space(6)

DbGotop()
DbSelectArea("SLDFOR")
Do While !Eof()
		
		If SldFOR->E5_Prefixo = 'COL'
		   nCodFor:='COL001'
		   nNomFor:='ADTO.COLETA'
		Else
		   nCodFor:=SldFOR->E5_CLIFOR
		   nNomFor:=SldFOR->E5_BENEF
		
		Endif    
		
		nPos := aScan( aSaldo, { |Y| Y[1] == nCodFor } )
		If nPos > 0
			nDia := aScan( aDias, SldFOR->E5_DTDISPO  )
			If nDia > 0
			    aSaldo[nPos,nDia+2]+=SldFOR->SalFor
		       aSalTot[nDia][2] -=SLDFOR->SALFor
	     	Endif
		Else
			aAdd( aSaldo , { nCodFor,alltrim(nNomFor) ,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0  } )
       		nPos := aScan( aSaldo, { |Y| Y[1] == nCodFor } )
	         nDia := aScan( aDias, SldFOR->E5_DTDISPO ) // Verifica a coluna do dia a gravar o valor
			If nDia > 0
   			 aSaldo[nPos,nDia+2]+=SldFOR->SalFor    
   			 aSalTot[nDia][2] -=SLDFOR->SALFor
			Endif
		Endif
	
	    nSalFor+= Sldfor->Salfor
	DbSelectArea("SLDFOR")
	DbSkip()
EndDo
SLDFOR->(DbCloseArea())

// Valores Recebidos no periodo

cQuery2 :=" SELECT SUM(E5_VALOR)SALCLI,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 +="   FROM " + RetSQLName("SE5") "
cQuery2 += "     WHERE E5_FILIAL   = '" +xFilial("SE5") + "'  "
cQuery2 += "       AND E5_DTDISPO  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E5_DTDISPO  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E5_TIPODOC NOT IN ('DC','JR','CP','ES','MT')" 
cQuery2 += "       AND E5_MOTBX IN ('NOR','DEB') AND E5_SITUACA = ''  "
cQuery2 += "       AND E5_RECPAG = 'R' AND D_E_L_E_T_ <> '*'  "
cQuery2 += " GROUP BY E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 += " ORDER BY E5_CLIFOR ,E5_LOJA"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_CLI_DIA.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDCLI",.F.,.T.)
TcSetField('SLDCLI','E5_DTDISPO' ,'D')


DbGotop()
DbSelectArea("SLDCLI")
Do While !Eof()

	nDia := aScan( aDias, SLDCLI->E5_DTDISPO  )
	If nDia > 0
	    aSaldoCLI[nDia][2] += SLDCLI->SALCLI
       aSalTot[nDia][2]   += SLDCLI->SALCLI
	Endif
	nSalCli+= SLDCLI->SALCLI
DbSelectArea("SLDCLI")
DbSkip()
EndDo
SLDCLI->(DbCloseArea())


IF !Empty(GetMv("MV_CARTEIRA"))
	cCaixa+=If(!Empty(cCaixa),",","")+"'"+ALLTRIM(GetMv("MV_CARTEIRA"))+"'"
END	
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
cQuery2 += "       AND E8_AGENCIA  =  A6_AGENCIA          "
cQuery2 += "       AND E8_CONTA    =  A6_NUMCON           "  
cQuery2 += "       AND A6_TIPOCTA  =  '3'                 "
cQuery2 += "       AND A6_FLUXCAI  =  'S'                 "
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

// Verifica exclusao de titulos a pagar  

cQuery2 :=" SELECT SUM(E5_VALOR)SALESTP,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 +="   FROM " + RetSQLName("SE5") "
cQuery2 += "     WHERE E5_FILIAL   = '" +xFilial("SE5") + "'  "
cQuery2 += "       AND E5_DTDISPO  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E5_DTDISPO  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E5_TIPODOC IN ('ES')AND E5_SITUACA = ''" 
cQuery2 += "       AND E5_MOTBX NOT IN ('CMP') " 
cQuery2 += "       AND E5_RECPAG = 'P' AND D_E_L_E_T_ <> '*'  "
cQuery2 += " GROUP BY E5_DTDISPO,E5_CLIFOR ,E5_LOJA,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 += " ORDER BY E5_DTDISPO"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_ESTP.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDESTP",.F.,.T.)
TcSetField('SLDESTP','E5_DTDISPO' ,'D')

DbSelectArea("SLDESTP")
DbGotop()
Do While !Eof()
		
		nDia := aScan( aDias, SLDESTP->E5_DTDISPO)
		If nDia > 0
		    aSalESTP[nDia][2] += SLDESTP->SALESTP
  		    aSalTOT[nDia][2]  -= SLDESTP->SALESTP
		Endif
    	nSalESTP+= SLDESTP->SalEstp   

DbSelectArea("SLDESTP")
DbSKIP()
Enddo

SLDESTP->(DbCloseArea())

// Verifica exclusao de titulos a RECEBER

cQuery2 :=" SELECT SUM(E5_VALOR)SALESTR,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 +="   FROM " + RetSQLName("SE5") "
cQuery2 += "     WHERE E5_FILIAL   = '" +xFilial("SE5") + "'  "
cQuery2 += "       AND E5_DTDISPO  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E5_DTDISPO  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E5_TIPODOC IN ('ES') AND E5_SITUACA = ''" 
cQuery2 += "       AND E5_MOTBX NOT IN ('CMP') " 
cQuery2 += "       AND E5_RECPAG = 'R' AND D_E_L_E_T_ <> '*'  "
cQuery2 += " GROUP BY E5_DTDISPO,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 += " ORDER BY E5_DTDISPO"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_ESTR.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDESTR",.F.,.T.)
TcSetField('SLDESTR','E5_DTDISPO' ,'D')

DbSelectArea("SLDESTR")
DbGotop()
Do While !Eof()
		
		nDia := aScan( aDias, SLDESTR->E5_DTDISPO)
		If nDia > 0
		    aSalESTR[nDia][2] += SLDESTR->SALESTR
  		    aSaltot[nDia][2] += SLDESTR->SALESTR
		Endif
    	nSalESTR+= SLDESTR->SalEstR   

DbSelectArea("SLDESTR")
DbSKIP()
Enddo

SLDESTR->(DbCloseArea())


// Verifica MOVIMENTACAO bancaria a pagar

cQuery2 :=" SELECT SUM(E5_VALOR)SALMOVP,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 +="   FROM " + RetSQLName("SE5") "
cQuery2 += "     WHERE E5_FILIAL   = '" +xFilial("SE5") + "'  "
cQuery2 += "       AND E5_DTDISPO  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E5_DTDISPO  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E5_MOEDA <> '' AND E5_SITUACA = '' " 
cQuery2 += "       AND E5_RECPAG = 'P' AND D_E_L_E_T_ <> '*'  "
cQuery2 += " GROUP BY E5_DTDISPO,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 += " ORDER BY E5_DTDISPO"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_MOVP.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDMOVP",.F.,.T.)
TcSetField('SLDMOVP','E5_DTDISPO' ,'D')

DbSelectArea("SLDMOVP")
DbGotop()
Do While !Eof()
		
		nDia := aScan( aDias, SLDMOVP->E5_DTDISPO)
		If nDia > 0
		    aSalMOVP[nDia][2] += SLDMOVP->SALMOVP
  		    aSalTOT[nDia][2] -= SLDMOVP->SALMOVP
		Endif
    	nSalMOVP+= SLDMOVP->SalMOVP   

DbSelectArea("SLDMOVP")
DbSKIP()
Enddo

SLDMOVP->(DbCloseArea())


// Verifica MOVIMENTACAO bancaria a RECEBER

cQuery2 :=" SELECT SUM(E5_VALOR)SALMOVR,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 +="   FROM " + RetSQLName("SE5") "
cQuery2 += "     WHERE E5_FILIAL   = '" +xFilial("SE5") + "'  "
cQuery2 += "       AND E5_DTDISPO  >= '" + Dtos(MV_PAR01) + "'"
cQuery2 += "       AND E5_DTDISPO  <= '" + Dtos(MV_PAR02) + "'"
cQuery2 += "       AND E5_MOEDA <> '' AND E5_SITUACA = '' " 
cQuery2 += "       AND E5_RECPAG = 'R' AND D_E_L_E_T_ <> '*'  "
cQuery2 += " GROUP BY E5_DTDISPO,E5_CLIFOR ,E5_LOJA,E5_DTDISPO,E5_TIPO ,E5_TIPODOC,E5_MOTBX,E5_BENEF"
cQuery2 += " ORDER BY E5_DTDISPO"
cQuery2 := ChangeQuery(cQuery2)

MEMOWRIT("SAL_MOVR.SQL",cQuery2)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery2),"SLDMOVR",.F.,.T.)
TcSetField('SLDMOVR','E5_DTDISPO' ,'D')

DbSelectArea("SLDMOVR")
DbGotop()
Do While !Eof()
		
		nDia := aScan( aDias, SLDMOVR->E5_DTDISPO)
		If nDia > 0
		    aSalMOVR[nDia][2] += SLDMOVR->SALMOVR
		     aSaltot[nDia][2] += SLDMOVR->SALMOVR
		Endif
    	nSalMOVR+= SLDMOVR->SalMOVR   

DbSelectArea("SLDMOVR")
DbSKIP()
Enddo

SLDMOVR->(DbCloseArea())

ImpRel()

// Abre arquivo CSV no excel

If Msgbox("Criado em "+cPasta+cArquivo+CHR(13) + "tabela criada com sucesso!!"+CHR(13)+;
          "Deseja ver arquivo via Excel ?","Processamento ","YESNO") 
If !ApOleClient( 'MsExcel' )
 	MsgStop( 'Execel não instalado' )
	Return Nil
EndIf
  oExcelApp := MsExcel():New()
  oExcelApp:WorkBooks:Open(cPasta+cArquivo)
  oExcelApp:SetVisible(.T.)
EndIf

Return






Static Function ImpRel()


aSort(aSaldo,,,{|x,y| X[2] < Y[2] } )

Private nCol2:=nCol3:=nCol4:=nCol5:=nCol6:=nCol7:=nCol8:=nCol9:=nCol10:=0
private nCol11:=nCol12:=nCol13:=nCol14:=nCol15:=nCol16:=nCol17:=nCol18:=nCol19:=nCol20:=0
Private nCol21:=nCol22:=nCol23:=nCol24:=nCol25:=nCol26:=nCol27:=nCol28:=nCol29:=nCol30:=nCol31:=nCol32:=0

ProcRegua( Len( aSaldo ) )

For j := 1 To 16 // Primeiros 10 dias
		Cabec1:= Cabec1 + space(10)+strzero(Day(aDias[j]),2)
Next
                

Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
Li += 1 



@ Li, 000 PSay "Saldo CAIXA"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoCXA[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
   
Next


Li++

@ Li, 000 PSay "Saldo BANCO"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoBCO[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next
Li++



@ Li, 000 PSay "BANCO APLICACAO"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoBCOA[nI,2] Picture "@E 9,999,999.99"
    nCol+=12                    
Next
Li++

For	nI := 1 To Len( aSaldo )

	If Li > 60
		Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		Li += 1   
	EndIf
    

	Li += 1                      
	@ Li, 000 PSay Left(aSaldo[nI,2],20)
	@ Li ,028 PSay  aSaldo[nI,3] Picture "@E 9,999,999.99"
	@ Li ,040 PSay  aSaldo[nI,4] Picture "@E 9,999,999.99"
	@ Li ,052 PSay  aSaldo[nI,5] Picture "@E 9,999,999.99"
	@ Li ,064 PSay  aSaldo[nI,6] Picture "@E 9,999,999.99"
	@ Li ,076 PSay  aSaldo[nI,7] Picture "@E 9,999,999.99"
	@ Li ,088 PSay  aSaldo[nI,8] Picture "@E 9,999,999.99"
	@ Li ,100 PSay  aSaldo[nI,9] Picture "@E 9,999,999.99"
	@ Li ,112 PSay  aSaldo[nI,10] Picture "@E 9,999,999.99"
	@ Li ,124 PSay  aSaldo[nI,11] Picture "@E 9,999,999.99"
	@ Li ,136 PSay  aSaldo[nI,12] Picture "@E 9,999,999.99"
	@ Li ,148 PSay  aSaldo[nI,13] Picture "@E 9,999,999.99"
	@ Li ,160 PSay  aSaldo[nI,14] Picture "@E 9,999,999.99"
	@ Li ,172 PSay  aSaldo[nI,15] Picture "@E 9,999,999.99"
	@ Li ,184 PSay  aSaldo[nI,16] Picture "@E 9,999,999.99"
	@ Li ,196 PSay  aSaldo[nI,17] Picture "@E 9,999,999.99"
	@ Li ,208 PSay  aSaldo[nI,18] Picture "@E 9,999,999.99"
  
	
	
	nCol2+=aSaldo[nI,3]
	nCol3+=aSaldo[nI,4]
	nCol4+=aSaldo[nI,5]
	nCol5+=aSaldo[nI,6]	
	nCol6+=aSaldo[nI,7]
	nCol7+=aSaldo[nI,8]
	nCol8+=aSaldo[nI,9]
	nCol9+=aSaldo[nI,10]
	nCol10+=aSaldo[nI,11]
	nCol11+=aSaldo[nI,12]
	nCol12+=aSaldo[nI,13]					
	nCol13+=aSaldo[nI,14]
	nCol14+=aSaldo[nI,15]
    nCol15+=aSaldo[nI,16]
    nCol16+=aSaldo[nI,17]						
	nCol17+=aSaldo[nI,18]
Next

	Li += 2   
	@ Li, 000 PSay "Fornecedor"
	@ Li ,028 PSay  nCol2   Picture "@E 9,999,999.99"
	@ Li ,040 PSay  nCol3   Picture "@E 9,999,999.99"
	@ Li ,052 PSay  nCol4   Picture "@E 9,999,999.99"
	@ Li ,064 PSay  nCol5   Picture "@E 9,999,999.99"
	@ Li ,076 PSay  nCol6   Picture "@E 9,999,999.99"
	@ Li ,088 PSay  nCol7   Picture "@E 9,999,999.99"
	@ Li ,100 PSay  nCol8   Picture "@E 9,999,999.99"
	@ Li ,112 PSay  nCol9   Picture "@E 9,999,999.99"
	@ Li ,124 PSay  nCol10  Picture "@E 9,999,999.99"
	@ Li ,136 PSay  nCol11  Picture "@E 9,999,999.99"
	@ Li ,148 PSay  nCol12  Picture "@E 9,999,999.99"
	@ Li ,160 PSay  nCol13  Picture "@E 9,999,999.99"
	@ Li ,172 PSay  nCol14  Picture "@E 9,999,999.99"
	@ Li ,184 PSay  nCol15  Picture "@E 9,999,999.99"
	@ Li ,196 PSay  nCol16  Picture "@E 9,999,999.99"
	@ Li ,208 PSay  nCol17  Picture "@E 9,999,999.99"
	Li += 1  
   
    
//  Imprime estornos a pagar por dia - saida
@ Li, 000 PSay "Estornos SAIDA"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSalESTP[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

Li++

//  Imprime Movimentos bancarios a PAGAR por dia - SAIDA
@ Li, 000 PSay "Mov.Banc.SAIDA"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSalMOVP[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next
Li++ 

//  Imprime estornos a Receber por dia - entrada

@ Li, 000 PSay "Estornos ENTRADA"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSalESTR[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

Li++



//  Imprime Movimentos bancarios a RECEBER por dia - RECEBER

@ Li, 000 PSay "Mov.Banc.ENTRADA"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSalMOVR[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
  Next
Li++ 

@ Li, 000 PSay "Clientes"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSaldoCLI[nI,2] Picture "@E 9,999,999.99"
    nCol+=12   
next

Li++

  
@ Li ,000 PSAY Replicate("-",220)

Li++    
@ Li, 000 PSay "Saldo Final"
nCol:= 28
For	nI := 1 To 16
	@ Li ,nCol PSay aSaltot[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

Li++                              

li:=80
Cabec1      := "Fornecedor" + space(18)
// Mais 10 dias
For j := 17 To 31 // Primeiros 10 dias
     Cabec1:= Cabec1 + space(10)+strzero(Day(aDias[j]),2)  //Dtoc(aDias[j])
Next

Cabec1:= Cabec1 + space(6) + 'Total' 

Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
Li += 1 


@ Li, 000 PSay "Saldo CAIXA"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoCXA[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

Li++


@ Li, 000 PSay "Saldo BANCO"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoBCO[nI,2] Picture "@E 9,999,999.99"
     nCol+=12
Next
Li++


@ Li, 000 PSay "BANCO APLICACAO"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoBCOA[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next
Li++



For	nI := 1 To Len( aSaldo )
	If Li > 60
		Cabec(Titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
   		Li += 1   
   	EndIf

	Li += 1                      
	@ Li, 000 PSay left(aSaldo[nI,2],20)
	@ Li ,028 PSay aSaldo[nI,19] Picture "@E 9,999,999.99"
	@ Li ,040 PSay aSaldo[nI,20] Picture "@E 9,999,999.99"
	@ Li ,052 PSay aSaldo[nI,21] Picture "@E 9,999,999.99"
	@ Li ,064 PSay aSaldo[nI,22] Picture "@E 9,999,999.99"
	@ Li ,076 PSay aSaldo[nI,23] Picture "@E 9,999,999.99"
	@ Li ,088 PSay aSaldo[nI,24] Picture "@E 9,999,999.99"
	@ Li ,100 PSay aSaldo[nI,25] Picture "@E 9,999,999.99"
	@ Li ,112 PSay aSaldo[nI,26] Picture "@E 9,999,999.99"
	@ Li ,124 PSay aSaldo[nI,27] Picture "@E 9,999,999.99"
	@ Li ,136 PSay aSaldo[nI,28] Picture "@E 9,999,999.99"
	@ Li ,148 PSay aSaldo[nI,29] Picture "@E 9,999,999.99"
	@ Li ,160 PSay aSaldo[nI,30] Picture "@E 9,999,999.99"
	@ Li ,172 PSay aSaldo[nI,31] Picture "@E 9,999,999.99"
	@ Li ,184 PSay aSaldo[nI,32] Picture "@E 9,999,999.99"
	@ Li ,196 PSay aSaldo[nI,33] Picture "@E 9,999,999.99"

    


  	@ Li ,208 PSay  aSaldo[nI,3]+aSaldo[nI,4]+aSaldo[nI,5]+aSaldo[nI,6]+aSaldo[nI,7]+aSaldo[nI,8]+aSaldo[nI,9]+aSaldo[nI,10]+aSaldo[nI,11]+aSaldo[nI,12];
      +aSaldo[nI,13]+aSaldo[nI,14]+aSaldo[nI,15]+aSaldo[nI,16]+aSaldo[nI,17]+aSaldo[nI,18]+aSaldo[nI,19]+aSaldo[nI,20]+aSaldo[nI,21]+aSaldo[nI,22];
  	+aSaldo[nI,23]+aSaldo[nI,24]+aSaldo[nI,25]+aSaldo[nI,26]+aSaldo[nI,27]+aSaldo[nI,28]+aSaldo[nI,29]+aSaldo[nI,30]+aSaldo[ni,31] +aSaldo[ni,32]+aSaldo[ni,33]Picture "@E 9,999,999.99"
	
	

		
	nCol18+=aSaldo[nI,19]
	nCol19+=aSaldo[nI,20]
	nCol20+=aSaldo[nI,21]	
	nCol21+=aSaldo[nI,22]
	nCol22+=aSaldo[nI,23]
	nCol23+=aSaldo[nI,24]
	nCol24+=aSaldo[nI,25]
	nCol25+=aSaldo[nI,26]
	nCol26+=aSaldo[nI,27]
	nCol27+=aSaldo[nI,28]					
	nCol28+=aSaldo[nI,29]
	nCol29+=aSaldo[nI,30]
    nCol30+=aSaldo[nI,31]
	nCol31+=aSaldo[nI,32]
    nCol32+=aSaldo[nI,33]

Next
    
	Li += 2   
	@ Li, 000 PSay "Fornecedor"
	@ Li ,028 PSay  nCol18  Picture "@E 9,999,999.99"
	@ Li ,040 PSay  nCol19  Picture "@E 9,999,999.99"
	@ Li ,052 PSay  nCol20  Picture "@E 9,999,999.99"
	@ Li ,064 PSay  nCol21  Picture "@E 9,999,999.99"
	@ Li ,076 PSay  nCol22  Picture "@E 9,999,999.99"
	@ Li ,088 PSay  nCol23  Picture "@E 9,999,999.99"
	@ Li ,100 PSay  nCol24  Picture "@E 9,999,999.99"
	@ Li ,112 PSay  nCol25  Picture "@E 9,999,999.99"
	@ Li ,124 PSay  nCol26  Picture "@E 9,999,999.99"
	@ Li ,136 PSay  nCol27  Picture "@E 9,999,999.99"
	@ Li ,148 PSay  nCol28  Picture "@E 9,999,999.99"
	@ Li ,160 PSay  nCol29  Picture "@E 9,999,999.99"
	@ Li ,172 PSay  nCol30  Picture "@E 9,999,999.99"
	@ Li ,184 PSay  nCol31  Picture "@E 9,999,999.99"
	@ Li ,196 PSay  nCol32  Picture "@E 9,999,999.99"
	//Li ,208 PSay  nCol33  Picture "@E 9,999,999.99"                       
   

Li += 1


@ Li, 000 PSay "Estornos SAIDA"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSalESTP[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

li++



@ Li, 000 PSay "Mov.Banc.SAIDA"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSalMOVP[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

li++


@ Li, 000 PSay "Mov.Banc.ENTRADA"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSalMOVR[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next

li++

@ Li, 000 PSay "Estornos ENTRADA"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSalESTR[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next
li++


@ Li, 000 PSay "Clientes"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSaldoCLI[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next
Li++

@ Li ,000 PSAY Replicate("-",220)

Li++


@ Li, 000 PSay "Saldo Final"
nCol:= 28
For	nI := 17 To 31
	@ Li ,nCol PSay aSaltot[nI,2] Picture "@E 9,999,999.99"
    nCol+=12
Next
Li++


// EXCEL EXPORTACAO

cTexto:= ';' 
 
For j := 1 To 31 // Primeiros 10 dias
		cTexto+=strzero(Day(aDias[j]),2)+ ';'
Next
fWrite( nHdl , cTexto+CRLF)

cTexto := 'Saldo CAIXA;' 

For	nI := 1 To 31
    cTexto+= Transform(aSaldoCXA[nI,2] ,"@E 9,999,999.99")  + ';'
Next
fWrite( nHdl , cTexto+CRLF)

cTexto := 'Saldo BANCO		 ;' 

For	nI := 1 To 31
	cTexto+= Transform(aSaldoBCO[nI,2] ,"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)

cTexto := 'BANCO APLICACAO		;' 

For	nI := 1 To 31
    cTexto+= Transform(aSaldoBCOA[nI,2] ,"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)

cTexto := '' 
fWrite( nHdl , cTexto+CRLF)


For	nI := 1 To Len(aSaldo)

	cTexto:= Left(aSaldo[nI,2],20)+ ';'+Transform(aSaldo[nI,3] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,4] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,5] ,"@E 9,999,999.99")+ ';'
	cTexto+= Transform(aSaldo[nI,6] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,7] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,8] ,"@E 9,999,999.99")+ ';'
    cTexto+= Transform(aSaldo[nI,9] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,10] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,11] ,"@E 9,999,999.99")+ ';'	              
    cTexto+= Transform(aSaldo[nI,12] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,13] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,14] ,"@E 9,999,999.99")+ ';'
    cTexto+= Transform(aSaldo[nI,15] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,16] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,17] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,18] ,"@E 9,999,999.99")+';'
    cTexto+= Transform(aSaldo[nI,19] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,20] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,21] ,"@E 9,999,999.99")+ ';'
	cTexto+= Transform(aSaldo[nI,22] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,23] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,24] ,"@E 9,999,999.99")+ ';'
    cTexto+= Transform(aSaldo[nI,25] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,26] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,27] ,"@E 9,999,999.99")+ ';'	              
    cTexto+= Transform(aSaldo[nI,28] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,29] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,30] ,"@E 9,999,999.99")+ ';'
    cTexto+= Transform(aSaldo[nI,31] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,32] ,"@E 9,999,999.99")+ ';'+Transform(aSaldo[nI,33] ,"@E 9,999,999.99")
   fWrite( nHdl , cTexto+CRLF)

	/*
	nCol2+=aSaldo[nI,3]
	nCol3+=aSaldo[nI,4]
	nCol4+=aSaldo[nI,5]
	nCol5+=aSaldo[nI,6]	
	nCol6+=aSaldo[nI,7]
	nCol7+=aSaldo[nI,8]
	nCol8+=aSaldo[nI,9]
	nCol8+=aSaldo[nI,10]
	nCol10+=aSaldo[nI,11]
	nCol11+=aSaldo[nI,12]
	nCol12+=aSaldo[nI,13]					
	nCol13+=aSaldo[nI,14]
	nCol14+=aSaldo[nI,15]
    nCol15+=aSaldo[nI,16]
    nCol16+=aSaldo[nI,17]						
	nCol17+=aSaldo[nI,18]
	nCol18+=aSaldo[nI,19]
	nCol19+=aSaldo[nI,20]
	nCol20+=aSaldo[nI,21]	
	nCol21+=aSaldo[nI,22]
	nCol22+=aSaldo[nI,23]
	nCol23+=aSaldo[nI,24]
	nCol24+=aSaldo[nI,25]
	nCol25+=aSaldo[nI,26]
	nCol26+=aSaldo[nI,27]
	nCol27+=aSaldo[nI,28]					
	nCol28+=aSaldo[nI,29]
	nCol29+=aSaldo[nI,30]
    nCol30+=aSaldo[nI,31]
	nCol31+=aSaldo[nI,32]
    nCol32+=aSaldo[nI,33]
	  */
	
Next



cTexto := '' 
fWrite( nHdl , cTexto+CRLF)

cTexto:= "Fornecedor ;"

cTexto:= cTexto + Transform(nCol2 ,"@E 9,999,999.99")+ ';'+Transform(nCol3 ,"@E 9,999,999.99")+ ';'+Transform(ncol4 ,"@E 9,999,999.99")
cTexto+= ";"+  Transform(nCol5 ,"@E 9,999,999.99")+ ';'+Transform(nCol6 ,"@E 9,999,999.99")+ ';'+Transform(ncol7 ,"@E 9,999,999.99")
cTexto+= ";"+  Transform(nCol8 ,"@E 9,999,999.99")+ ';'+Transform(nCol9 ,"@E 9,999,999.99")+ ';'+Transform(ncol10 ,"@E 9,999,999.99")
cTexto+= ";"+  Transform(nCol11 ,"@E 9,999,999.99")+ ';'+Transform(nCol12 ,"@E 9,999,999.99")+ ';'+Transform(ncol13 ,"@E 9,999,999.99")
cTexto+= ";"+  Transform(nCol14 ,"@E 9,999,999.99")+ ';'+Transform(nCol15 ,"@E 9,999,999.99")+ ';'+Transform(ncol16 ,"@E 9,999,999.99")
cTexto+= ';'+  Transform(nCol17 ,"@E 9,999,999.99")+ ';'+Transform(nCol18 ,"@E 9,999,999.99")+ ';'+Transform(ncol19 ,"@E 9,999,999.99")
cTexto+= ';' + Transform(nCol20 ,"@E 9,999,999.99")+ ';'+Transform(nCol21 ,"@E 9,999,999.99")+ ';'+Transform(ncol22 ,"@E 9,999,999.99")
cTexto+= ';' + Transform(nCol23 ,"@E 9,999,999.99")+ ';'+Transform(nCol24 ,"@E 9,999,999.99")+ ';'+Transform(ncol25 ,"@E 9,999,999.99")
cTexto+= ';' + Transform(nCol26 ,"@E 9,999,999.99")+ ';'+Transform(nCol27 ,"@E 9,999,999.99")+ ';'+Transform(ncol28 ,"@E 9,999,999.99")
cTexto+= ';' +  Transform(nCol29 ,"@E 9,999,999.99")+ ';'+Transform(nCol30 ,"@E 9,999,999.99")+ ';'+Transform(ncol31 ,"@E 9,999,999.99")+ ';'+Transform(ncol32 ,"@E 9,999,999.99")
  


fWrite( nHdl , cTexto+CRLF)



//  Imprime estornos a pagar por dia - saida
cTexto := 'Estornos SAIDA		;' 
For	nI := 1 To 31
   cTexto+= Transform(aSalESTP[nI,2],"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)
//  Imprime Movimentos bancarios a PAGAR por dia - SAIDA
´
cTexto := 'Mov.Banc.SAIDA		;' 
For	nI := 1 To 31
   cTexto+= Transform(aSalMOVP[nI,2],"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)
//  Imprime estornos a Receber por dia - entrada

cTexto := 'Estornos ENTRADA		;' 
For	nI := 1 To 31
	cTexto+= Transform(aSalESTR[nI,2],"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)


//  Imprime Movimentos bancarios a RECEBER por dia - RECEBER

cTexto := 'Mov.Banc.ENTRADA;' 
For	nI := 1 To 31
	cTexto+= Transform(aSalMOVR[nI,2],"@E 9,999,999.99")+ ';'
  Next
fWrite( nHdl , cTexto+CRLF)
cTexto := 'Clientes;' 

For	nI := 1 To 31
  	cTexto+= Transform(aSaldoCLI[nI,2],"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)

cTexto := 'Saldo Final;' 
For	nI := 1 To 31
	cTexto+= Transform(aSalTot[nI,2],"@E 9,999,999.99")+ ';'
Next
fWrite( nHdl , cTexto+CRLF)

fClose(nHdl)

/*
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()
*/
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg º Autor ³ Fernando Mazzarolo  º Data ³  11/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Perguntas Dicionario SX1		                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()
Local nn
Local aPerg :={}

//..            Ordem             Perguntas     Variavel  Tipo Tam Dec  Variavel  GSC   F3      Def01   Def02         Def03  Def04     Def05 Validaçao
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
