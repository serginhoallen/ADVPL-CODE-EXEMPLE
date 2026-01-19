#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
#Define  CRLF    (chr(13)+chr(10))

/*                      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³U_IPSR076 ³ Autor ³ Joao Mattos           ³ Data ³20.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Remessas Digitadas de Rerrefinadores          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_IPSR076()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Petroquimica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function IPSR076()

Private Titulo    := 'Relatorio de Remessas Digitadas de Rerrefinadores'
Private Tamanho   := "M"
Private Cdesc1    := OemToAnsi("Relatorio de Remessas Digitadas de Rerrefinadores")
Private Cdesc2    := OemToAnsi("")
Private Cdesc3    := OemToAnsi("")
Private aReturn   := {"Zebrado",1,"SD2"  , 1 ,1, 1,"",1}
Private nLastKey  := 0
Private cString   := "SD2"
Private wnrel     := "IPSR076"
Private NomeProg  := "IPSR076"
Private aDriver   := LeDriver()
Private cCompac   := aDriver[1]
Private cNormal   := aDriver[2]
Private aPerg     := {}
Private cPerg     := PADR("IPSR76",10)
Private wnrel     := Setprint(cstring,wnrel,cPerg,Titulo ,cdesc1,cdesc2,cdesc3,.F.,,.f.,Tamanho,,.f.)
Private cPasta
Private cArquivo  := "Arq_" + Substr(Dtos(dDataBase),3,2) + Substr(Dtos(dDataBase),5,2) + Substr(Dtos(dDataBase),7,2) + "_" + Left(Time(),2) + "_" + Substr(Time(),4,2) + "_" + Right(Time(),2) + ".CSV" // Arquivo que sera lido pelo excel
Private cTexto    := ""
Private nHdl
Private oExcelApp
Private cDir      := GetSrvProfString("ROOTPATH","")   // diretorio do protheus_data

// Definicao da pasta para armazenar arquivos do usuario abaixo da pasta spool
//cPasta := U_RetDirSpool()
//MakeDir(cPasta)
//cPasta += "arquivos\"
//MakeDir(cPasta)

// Cria grupo de perguntas
IPSR076PERG(cPerg)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Pergunte(cPerg,.f.)

RptStatus( { || Remessas(cPerg)  },"Imprimindo Remessas Digitadas de Rerrefinadores...","Aguarde")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³REMESSAS  ³ Autor ³ Joao Mattos           ³ Data ³20.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Remessas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REMESSAS()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Petroquimica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Remessas()  

Local aArea          := GetArea()
Local aDados         := {}
Local aColetores     := {}
Local cSelect        := "" 
Local dDataDe        := Ctod('')
Local dDataAte       := Ctod('')
Local cGruOleoBas    := "'" + Strtran(GetMv("IP_OLEOBAS"),"/","','") + "'" // grupos dos oleos basicos
Local cGruColeta     := "'" + Strtran(GetMv("IP_COLETA"),"/","','") + "'" // grupos dos PRODUTOS DE COLETA
Local nX             := 0
Local lFirst         := .t.
Local lSomenteReqPro   // Define se considera somente requisições para produção.
Local cExcTES       := ""

Private m_pag   := 1
Private cCabec1 := ""
Private cCabec2 := ""

Pergunte(cPerg,.f.)
dDataAte       := Mv_Par01 // Data Base
dDataDe        := Stod( Strzero(Year(dDataAte),4) + Strzero(Month(dDataAte),2) + "01" )
lSomenteReqPro := Iif(Mv_Par02==1,.f.,.t.)
cExcTES        := "'" + Strtran(Mv_Par03,"/","','") + "'" // exceto TES
cPasta         := Trim(Mv_Par04)

titulo += " - De: " + Strzero(Month(dDataDe),2) + "/" + STrzero(Year(dDataDe),4) + " ate " + Strzero(Month(dDataDe),2) + "/" + STrzero(Year(dDataDe),4)

//                                        Relatorio de Remessas Digitadas de Rerrefinadores - De 11/2007 a 11/2007
Cabec1   := "Mes/Ano"                                                                                                         "
//           99/9999       
cCabec1  := "              CNPJ                     Razao Social                                        Vol.Comercializado (L)"
//                         99.999.999/9999-99       XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX           999,999,999,999
//                                                  48 caracteres 
cCabec2  := "              Coletor                                                              Volume de oleo contaminado (L)"
//                         XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX           						   999,999,999,999
//                                                  48 caracteres 
//                         Rerrefinador: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                  Status da Remessa:  Liberada para ANP 
//                         Volume Rerrefinado (L): 999,999,999,999
Cabec2   := Strzero(Month(dDataDe),2) + "/" + STrzero(Year(dDataDe),4)
//           01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                     1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22

// Query PRODUTOS DO GRUPO OLEO BASICO VENDIDOS EM UM PERIODO
cSelect := " SELECT D2_CLIENTE, D2_LOJA, A1_NOME, A1_CGC, SUM((D2_QUANT-D2_QTDEDEV)*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D2_TES "
cSelect += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON A1_FILIAL = '" + xFilial("SA1") + "' AND A1_COD = D2_CLIENTE AND A1_LOJA = D2_LOJA "
cSelect += " WHERE "
cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
//cSelect += " AND SD2.D2_GRUPO IN (" + cGruOleoBas + ")" 
cSelect += " AND SD2.D2_TIPO   = 'N' " 
cSelect += " AND SB1.B1_GRUPO IN (" + cGruOleoBas + ")" 

// Incrementado a selecao de codigo de TES
cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque
cSelect += " AND SA1.D_E_L_E_T_ = ' ' "
cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
cSelect += " GROUP BY D2_CLIENTE, D2_LOJA, A1_NOME, A1_CGC "
cSelect += " ORDER BY SA1.A1_NOME "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = CGC
//  Elemento 2 = Razao Social
//  Elemento 3 = Quantidade                                             

	If  TRABA->QUANTIDADE > 0
	
		aAdd ( aDados, { TRABA->A1_CGC, TRABA->A1_NOME, TRABA->QUANTIDADE } )
		
    EndIF
    
	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()

// Query PRODUTOS USADOS NA PRODUCAO 
cSelect := " SELECT D3_FILIAL,SUM(D3_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD3") + " SD3 "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D3_COD"
cSelect += " WHERE "
cSelect += "     SD3.D3_FILIAL = '" + xFilial("SD3") + "' " 
cSelect += " AND SD3.D3_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
cSelect += " AND SD3.D3_GRUPO IN (" + cGruOleoBas + ")" 

If lSomenteReqPro == .t. // considera somente requisições de produção.
	cSelect += " AND SD3.D3_OP <> ' '    "
EndIf

cSelect += " AND SD3.D3_CF <> 'PR0' "
cSelect += " AND SD3.D_E_L_E_T_ = ' ' "
cSelect += " AND SB1.D_E_L_E_T_ = ' ' "

cSelect += " GROUP BY D3_FILIAL "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = CGC
//  Elemento 2 = Razao Social
//  Elemento 3 = Quantidade
	aAdd ( aDados, { SM0->M0_CGC, SM0->M0_NOMECOM, TRABA->QUANTIDADE } )

	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()

// Query NOTAS FISCAIS DE FORNECEDORES FORMULARIO PROPRIO IGUAL A NAO
cSelect := " SELECT D1_FORNECE, D1_LOJA, A2_NOME, A2_CGC, SUM((D1_QUANT-D1_QTDEDEV)*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD1") + " SD1 "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D1_TES "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D1_COD "
cSelect += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = D1_FORNECE AND A2_LOJA = D1_LOJA "
cSelect += " WHERE "
cSelect += "     SD1.D1_FILIAL = '" + xFilial("SD1") + "' " 
cSelect += " AND SD1.D1_DTDIGIT BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
//cSelect += " AND SD1.D1_GRUPO IN (" + cGruColeta + ")" 
cSelect += " AND SB1.B1_GRUPO IN (" + cGruColeta + ")" 
cSelect += " AND SD1.D1_TIPO = 'N' "
cSelect += " AND SD1.D1_FORMUL <> 'S' "
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque

// Incrementado a selecao de codigo de TES
cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 

cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
cSelect += " AND SD1.D_E_L_E_T_ = ' ' "
cSelect += " AND SA2.D_E_L_E_T_ = ' ' "
cSelect += " GROUP BY D1_FORNECE, D1_LOJA, A2_NOME, A2_CGC "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = Razao Social
//  Elemento 2 = Quantidade   

	if  TRABA->QUANTIDADE > 0
		aAdd ( aColetores, { TRABA->A2_NOME, TRABA->QUANTIDADE } )
	eNDif	

	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()

// Query NOTAS FISCAIS DE FORNECEDORES FORMULARIO PROPRIO IGUAL A SIM
cSelect := " SELECT D1_FILIAL, SUM((D1_QUANT-D1_QTDEDEV)*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD1") + " SD1 "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = D1_TES "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D1_COD "
cSelect += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON A2_FILIAL = '" + xFilial("SA2") + "' AND A2_COD = D1_FORNECE AND A2_LOJA = D1_LOJA "
cSelect += " WHERE "
cSelect += "     SD1.D1_FILIAL = '" + xFilial("SD1") + "' " 
cSelect += " AND SD1.D1_DTDIGIT BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
//cSelect += " AND SD1.D1_GRUPO IN (" + cGruColeta + ")" 
cSelect += " AND SB1.B1_GRUPO IN (" + cGruColeta + ")" 
cSelect += " AND SD1.D1_TIPO = 'N' "
cSelect += " AND SD1.D1_FORMUL = 'S' "
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque

// Incrementado a selecao de codigo de TES
cSelect += " AND SF4.F4_CODIGO NOT IN (" + cExcTES + ")" 

cSelect += " AND SD1.D_E_L_E_T_ = ' ' "
cSelect += " AND SA2.D_E_L_E_T_ = ' ' "
cSelect += " GROUP BY D1_FILIAL "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
SetRegua(0)
DbGoTop()
While !Eof()
	IncRegua()

//  Elemento 1 = Razao Social
//  Elemento 2 = Quantidade              
	if  TRABA->QUANTIDADE > 0
		aAdd ( aColetores, { SM0->M0_NOMECOM, TRABA->QUANTIDADE } )
	ENDIF
	DbSkip()
EndDo

DbSelectArea("TRABA")
DbCloseArea()

// Classifica por Razao Social
aSort( aDados ,,,{ |X,Y| X[2] < y[2] } )

// Classifica por Razao Social
aSort( aColetores ,,,{ |X,Y| X[1] < y[1] } )

If Len(aDados) > 0 .Or. Len(aColetores)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo CSV.                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdl := fCreate(cPasta+cArquivo)
	If FERROR() != 0
		IW_MsgBox("Erro ao criar o arquivo "+cArquivo+". Código do erro: "+Str(FERROR()),"Atenção","STOP")
		Return Nil
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Rerrefinadores                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aDados))
For nX := 1 to Len(aDados)
	IncRegua()

//  Array aDados
//  Elemento 1 = CGC
//  Elemento 2 = Razao Social
//  Elemento 3 = Quantidade
	If Prow() >= 60 .or. M_Pag == 1
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,18)
		@Prow()+1  , 014 PSAY "Rerrefinador: " + Trim(SM0->M0_NOMECOM)
		@Prow()    , 094 PSAY "Status da Remessa:  Liberada para ANP"
		@Prow()+2  , 000 PSAY cCabec1

		cTexto := ';;;' + titulo 
		fWrite( nHdl , cTexto+CRLF)
		fWrite( nHdl , Space(1)+CRLF)

		cTexto := 'Mes/Ano: ;' + Cabec2
		fWrite( nHdl , cTexto+CRLF)
		fWrite( nHdl , Space(1)+CRLF)

		cTexto := 'Rerrefinador: ;' + Trim(SM0->M0_NOMECOM) + ' ;;; Status da Remessa: ; Liberada para ANP'
		fWrite( nHdl , cTexto+CRLF)
		fWrite( nHdl , Space(1)+CRLF)

		cTexto := ';;CNPJ;Razao Social;Vol.Comercializado (L)
		fWrite( nHdl , cTexto+CRLF)
	EndIf

	@Prow()+1  , 014 PSAY aDados[nX][1] Picture "@R 99.999.999/9999-99"
	@Prow()    , 039 PSAY Left(aDados[nX][2],48)
	@Prow()    , 098 PSAY aDados[nX][3] Picture "@E 999,999,999,999" 

	cTexto := ';;' + Transform(aDados[nX][1], "@R 99.999.999/9999-99") + ';' + aDados[nX][2] + ';' + Transform(aDados[nX][3], "@E 999,999,999,999")
	fWrite( nHdl , cTexto+CRLF)

Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Coletores                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Len(aColetores))
For nX := 1 to Len(aColetores)
	IncRegua()

//  Array aColetores
//  Elemento 1 = Razao Social
//  Elemento 2 = Quantidade

	If Prow() >= 60 .or. M_Pag == 1
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,18)
		@Prow()+1  , 000 PSAY cCabec2

		cTexto := Cabec1
		fWrite( nHdl , cTexto+CRLF)
		fWrite( nHdl , Space(1)+CRLF)

		cTexto := ';;Coletor;;Volume de oleo contaminado (L)' 
		fWrite( nHdl , cTexto+CRLF)
	ElseIf lFirst == .t.
		lFirst := .f.
		@Prow()+2  , 000 PSAY cCabec2

		fWrite( nHdl , Space(1)+CRLF) // uma linha em branco

		cTexto := ';;Coletor;;Volume de oleo contaminado (L)' 
		fWrite( nHdl , cTexto+CRLF)
	EndIf

	@Prow()+1  , 014 PSAY Left(aColetores[nX][1],48)
	@Prow()    , 098 PSAY aColetores[nX][2] Picture "@E 999,999,999,999" 

	cTexto := ';;' + aColetores[nX][1] + ';;' + Transform(aColetores[nX][2], "@E 999,999,999,999")
	fWrite( nHdl , cTexto+CRLF)
Next nX

If Len(aDados) > 0 .Or. Len(aColetores) > 0
	@Prow()+2  , 014 PSAY "Volume Rerrefinado (L):              0"

	cTexto := ';;Volume Rerrefinado (L):;' + Transform(0, "@E 999,999,999,999")
	fWrite( nHdl , cTexto+CRLF)

	fClose(nHdl)

EndIf

If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea(aArea)

// Abre arquivo CSV no excel
If Len(aDados) > 0 .Or. Len(aColetores) > 0
	If Msgbox("Criado em "+cPasta+cArquivo+CHR(13) + "tabela criada com sucesso!!"+CHR(13)+;
	          "Deseja ver arquivo via Excel ?","Processamento ","YESNO") 
		If !ApOleClient( 'MsExcel' )
		 	MsgStop( 'Execel não instalado' )
			Return Nil
		EndIf
		oExcelApp := MsExcel():New()
//		oExcelApp:WorkBooks:Open(cDir+cPasta+cArquivo)
		oExcelApp:WorkBooks:Open(cPasta+cArquivo)
		oExcelApp:SetVisible(.T.)
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSR076PERG³Autor ³ Joao Mattos           ³ Data ³20/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria grupo de perguntas do programa IPSR076                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPSR076PERG(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do grupo de perguntas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Petroquimica                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function IPSR076PERG(cPerg)

Local aPergs   := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

// Atualiza arquivo de parametros SX1
// aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG,39.HELPPORT,40.HELPING,41.HELPESP}
aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe o ultimo dia do mes")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Data Base?  "       ,"","","mv_ch1","D", 8,0,0,"G",""           ,"mv_par01",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Define se considera somente")
aAdd(aHelpPor,"requisições para Ordem de Produção,")
aAdd(aHelpPor,"informe 'Não ou Sim'.")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Apenas Req.p/OP?","","","mv_ch2","N", 1,0,0,"C",""          ,"mv_par02","Nao"      ,"","","","","Sim"      ,"","","","",  "   ","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa} )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Exceto TES")
aAdd(aHelpPor,"Estes TES nao ")
aAdd(aHelpPor,"serao considerados.")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Exceto TES? "       ,"","","mv_ch3","C",30,0,0,"G",""           ,"mv_par03",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Caminho para gravar arquivo")
aAdd(aHelpPor,"Por exemplo:")
aAdd(aHelpPor,"H:\")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Caminho para Gravar Arquivo? "       ,"","","mv_ch4","C",30,0,0,"G",""           ,"mv_par04",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

AjustaSx1(cPerg,aPergs)

Return Nil

