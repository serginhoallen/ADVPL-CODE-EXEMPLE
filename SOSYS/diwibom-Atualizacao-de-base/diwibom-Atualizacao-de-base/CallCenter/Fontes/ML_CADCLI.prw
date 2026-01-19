#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_CADCLI บ Autor ณ Jose Vergani       บ Data ณ  30/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio criado para verificar os cadastros de clientes   บฑฑ
ฑฑบ          ณ com o mesmo CNPJ/CPF cadastrados no sistema                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo Divibom                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ML_CADCLI()


//Declaracao de Variaveis

Local cDesc1             := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2             := " com inconsistencia no cadastro de clientes         "
Local cDesc3             := "de acordo com os parametros informados pelo usuario."
Local cPict              := ""
Local titulo             := "Inconsistencias - Clientes"
Local nLin               := 80

Local Cabec1             := ""
Local Cabec2             := ""
Local imprime            := .T.
Local aOrd               := {}
Private lEnd             := .F.
Private lAbortPrint      := .F.
Private CbTxt            := ""
Private limite           := 132
Private tamanho          := "M"
Private nomeprog         := "CADCLI" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey         := 0
Private cbtxt            := Space(10)
Private cbcont           := 00
Private CONTFL           := 01
Private m_pag            := 01
Private wnrel            := "CADCLI"
Private cPerg            := Padr("CADCLI",Len(SX1->X1_GRUPO))
Private cString          := "SA1"

_ValidPerg()
Pergunte(cPerg,.F.)

dbSelectArea("SA1")
dbSetOrder(1)

//Monta a interface padrao com o usuario
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//Processamento. RPTSTATUS monta janela com a regua de processamento
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  30/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem    
Local _sQuery     := ""
Local _aAreaQry   := {}
Local _aAreaQry2  := {}
Local _aAreaQry3  := {}
Local cTmpAlias   := ""
Local cTmpAlias2  := ""
Local cTmpAlias3  := ""
Local _sCod       := ""
Local _lPriVez    := .T.

_aAreaQry := GetArea()
cTmpAlias := GetNextAlias()
_sQuery   := ""
_sQuery   += " SELECT SA1.A1_COD, "
_sQuery   += "        SA1.A1_NOME, "
_sQuery   += "        SA1.A1_NREDUZ, "
_sQuery   += "        SA1.A1_TIPO, "
_sQuery   += "        SA1.A1_PESSOA, "
_sQuery   += "        SA1.A1_END, "
_sQuery   += "        SA1.A1_MUN, "
_sQuery   += "        SA1.A1_EST, "
_sQuery   += "        SA1.A1_BAIRRO, "
_sQuery   += "        SA1.A1_CEP, "
_sQuery   += "        SA1.A1_TEL, "
_sQuery   += "        SA1.A1_CGC, "
_sQuery   += "        SA1.A1_CONTATO, "
_sQuery   += "        SA1.A1_INSCR, "
_sQuery   += "        SA1.A1_INSCRM, "
_sQuery   += "        SA1.A1_COND, "
_sQuery   += "        SA1.A1_PRICOM, "
_sQuery   += "        SA1.A1_ULTCOM, "
_sQuery   += "        SA1.A1_TABELA, "
_sQuery   += "        SA1.A1_GRPVEN, "
_sQuery   += "        SA1.A1_DTCAD, "
_sQuery   += "        SA1.A1_LITRAGB, "
_sQuery   += "        SA1.A1_CODCANC, "
_sQuery   += "        SA1.A1_CTREXC, "
_sQuery   += "        SA1.A1_VEND, "
_sQuery   += "        SA1.A1_CGC "
_sQuery   += "   FROM "+RetSqlName("SA1")+" SA1 "
_sQuery   += "  WHERE SA1.D_E_L_E_T_ = '' "
_sQuery   += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery   += "    AND SA1.A1_MSBLQL  <> '1' "
_sQuery   += "    AND SA1.A1_CODCANC = '01' "
_sQuery   += "    AND SA1.A1_POSFREG = 'S' "
_sQuery   += " ORDER BY SA1.A1_COD, "
_sQuery   += "          SA1.A1_VEND "
_sQuery   := ChangeQuery(_sQuery)
DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.T.,.f.)
TcSetField(cTmpAlias,"A1_PRICOM","D")
TcSetField(cTmpAlias,"A1_ULTCOM","D")
TcSetField(cTmpAlias,"A1_DTCAD","D")
While !(cTmpAlias)->(EOF())

   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //Impressao do cabecalho do relatorio
   If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   _sCod := (cTmpAlias)->A1_COD
   
   _aAreaQry2 := GetArea()
	cTmpAlias2 := GetNextAlias()
   _sQuery := ""
   _sQuery += " SELECT A1.A1_CGC, "
   _sQuery += "        A1.A1_NOME, "
   _sQuery += "        A1.A1_NREDUZ, "
   _sQuery += "        A1.A1_TIPO, "
	_sQuery += "        A1.A1_PESSOA, "
	_sQuery += "        A1.A1_END, "
	_sQuery += "        A1.A1_MUN, "
	_sQuery += "        A1.A1_EST, "
	_sQuery += "        A1.A1_BAIRRO, "
	_sQuery += "        A1.A1_CEP, "
	_sQuery += "        A1.A1_TEL, "
	_sQuery += "        A1.A1_CGC, "
	_sQuery += "        A1.A1_CONTATO, "
	_sQuery += "        A1.A1_INSCR, "
	_sQuery += "        A1.A1_INSCRM, "
	_sQuery += "        A1.A1_COND, "
	_sQuery += "        A1.A1_PRICOM, "
	_sQuery += "        A1.A1_ULTCOM, "
	_sQuery += "        A1.A1_TABELA, "
	_sQuery += "        A1.A1_GRPVEN, "
	_sQuery += "        A1.A1_DTCAD, "
	_sQuery += "        A1.A1_LITRAGB, "
	_sQuery += "        A1.A1_CODCANC, "
	_sQuery += "        A1.A1_CTREXC, "
	_sQuery += "        A1.A1_VEND, "
   _sQuery += "        A1.A1_COD "
   _sQuery += "   FROM "+RetSqlName("SA1")+" A1 "
   _sQuery += "  WHERE A1.D_E_L_E_T_  = '' "
   _sQuery += "    AND A1.A1_FILIAL   = '"+xFilial("SA1")+"' "
   _sQuery += "    AND A1.A1_CGC      = '"+(cTmpAlias)->A1_CGC+"' "
   _sQuery += "    AND A1.A1_MSBLQL  <> '1' "
	_sQuery += "    AND A1.A1_CODCANC = '01' "
	_sQuery += "    AND A1.A1_POSFREG = 'S' "
	_sQuery += "    AND A1.A1_COD     <> '"+(cTmpAlias)->A1_COD+"' "
	_sQuery += " ORDER BY A1.A1_COD, "
	_sQuery += "          A1.A1_VEND "
   _sQuery := ChangeQuery(_sQuery)
   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias2,.T.,.f.)
   TcSetField(cTmpAlias2,"A1_PRICOM","D")
   TcSetField(cTmpAlias2,"A1_ULTCOM","D")
   TcSetField(cTmpAlias2,"A1_DTCAD","D")
   Do While !(cTmpAlias2)->(Eof())
      
      //IMPRIME O PRIMEIRO CLIENTE
      If _lPriVez
         
		   @nLin,00 PSAY "Codigo: "+(cTmpAlias)->A1_COD
		   @nLin,16 PSAY "Nome Reduz.: "+ALLTRIM((cTmpAlias)->A1_NREDUZ)
		   nLin := nLin + 1
			@nLin,00 PSAY "Razao Social: "+ALLTRIM((cTmpAlias)->A1_NOME)
			@nLin,56 PSAY "Tipo: "
			DO CASE
			   CASE (cTmpAlias)->A1_TIPO == 'F' //F=Cons.Final
			      @nLin,63 PSAY "Cons.Final"
			   CASE (cTmpAlias)->A1_TIPO == 'L' //L=Produtor Rural
			      @nLin,63 PSAY "Produtor Rural"
			   CASE (cTmpAlias)->A1_TIPO == 'R' //R=Revendedor
			      @nLin,63 PSAY "Revendedor"
			   CASE (cTmpAlias)->A1_TIPO == 'S' //S=Solidario
			      @nLin,63 PSAY "Solidario"
			   CASE (cTmpAlias)->A1_TIPO == 'X' //X=Exportacao
					@nLin,63 PSAY "Exportacao"
			END DO
			nLin := nLin + 1
			@nLin,00 PSAY "CGC/CPF: "+IIF((cTmpAlias)->A1_PESSOA=='J',Transform((cTmpAlias)->A1_CGC,"@R 99.999.999/9999-99"),Transform((cTmpAlias)->A1_CGC,"999.999.999-99"))
			@nLin,29 PSAY "Pessoa: "+IIF((cTmpAlias)->A1_PESSOA=='F', "Fํsica", "Jurํdica")
			nLin := nLin + 1
			@nLin,00 PSAY "Endere็o: "+(cTmpAlias)->A1_END
			@nLin,52 PSAY "Bairro: "+(cTmpAlias)->A1_BAIRRO
			nLin := nLin + 1
			@nLin,00 PSAY "Municipio: "+(cTmpAlias)->A1_MUN
			@nLin,28 PSAY "Estado: "+(cTmpAlias)->A1_EST
			nLin := nLin + 1
			@nLin,00 PSAY "Cep: "+Transform((cTmpAlias)->A1_CEP,"@R 99999-999")
			nLin := nLin + 1
			@nLin,00 PSAY "Telefone: "+(cTmpAlias)->A1_TEL
			@nLin,27 PSAY "Contato: "+(cTmpAlias)->A1_CONTATO
			nLin := nLin + 1
			@nLin,00 PSAY "Incricao Est.: "+(cTmpAlias)->A1_INSCR
			@nLin,35 PSAY "Inscricao Mun.: "+(cTmpAlias)->A1_INSCRM
			nLin := nLin + 1
			@nLin,00 PSAY "Cond. Pgto: "+(cTmpAlias)->A1_COND+" - "+fBuscaCpo("SE4",1,xFilial("SE4")+(cTmpAlias)->A1_COND,"E4_DESCRI")
			@nLin,35 PSAY "Data 1ช Compra: "+DTOC((cTmpAlias)->A1_PRICOM)
			nLin := nLin + 1
			@nLin,00 PSAY "Data Ult. Compra: "+DTOC((cTmpAlias)->A1_ULTCOM)
			@nLin,28 PSAY "Tabela de Pre็os: "+(cTmpAlias)->A1_TABELA+" - "+fBuscaCpo("DA0",1,xFilial("DA0")+(cTmpAlias)->A1_TABELA,"DA0_DESCRI")
			nLin := nLin + 1
			@nLin,00 PSAY "Grupo de Cliente: "+(cTmpAlias)->A1_GRPVEN+" - "+fBuscaCpo("ACY",1,xFilial("ACY")+(cTmpAlias)->A1_GRPVEN,"ACY_DESCRI")
			@nLin,59 PSAY "Data de Cadastro: "+DTOC((cTmpAlias)->A1_DTCAD)
			nLin := nLin + 1
			@nLin,00 PSAY "Litragem 2007: "+Transform((cTmpAlias)->A1_LITRAGB,"@E 999,999,999.9999")
			@nLin,33 PSAY "Vendedor: "+(cTmpAlias)->A1_VEND+" - "+fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias)->A1_VEND,"A3_NOME")
			nLin := nLin + 1
			@nLin,00 PSAY "Contrato Exclu.: "+IIF((cTmpAlias)->A1_CTREXC=='S',"Sim","Nใo")
			nLin := nLin + 1
			@nLin,00 PSAY __PrtThinLine()
			nLin := nLin + 1
			@nLin,00 PSAY "CONSERVADORAS DO CLIENTE: "
		   nLin := nLin + 1
		   
		   //Impressao do cabecalho do relatorio
		   If nLin > 55
		      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		      nLin := 8
		   Endif
		   
		   //CONSERVADORA
		   _aAreaQry3 := GetArea()
		   cTmpAlias3 := GetNextAlias()
		   _sQuery    := ""
		   _sQuery    += " SELECT ST9.T9_CODBEM, "
		   //_sQuery    += "        ST9.T9_DESMOD, "
		   _sQuery    += "        ST9.T9_TIPMOD, "
		   _sQuery    += "        ST7.T7_NOME, "
		   _sQuery    += "        ST9.T9_NFENTR "
		   _sQuery    += "   FROM "+RetSqlName("ST7")+" ST7, "
		   _sQuery    += "        "+RetSqlName("ST9")+" ST9 "
		   _sQuery    += "  WHERE ST9.D_E_L_E_T_ = '' "
		   _sQuery    += "    AND ST7.D_E_L_E_T_ = '' "
		   _sQuery    += "    AND ST7.T7_FILIAL  = '"+xFilial("ST7")+"' "
		   _sQuery    += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
		   _sQuery    += "    AND ST9.T9_FABRICA = ST7.T7_FABRICA "
		   _sQuery    += "    AND ST9.T9_CLIENTE = '"+(cTmpAlias)->A1_COD+"' "
		   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias3,.T.,.f.)
		   Do While !(cTmpAlias3)->(EOF())
		           
		      @ nLin,05 PSAY "ATIVO: "+ALLTRIM((cTmpAlias3)->T9_CODBEM)
	         @ nLin,30 PSAY "TIPO: "+LEFT(ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+(cTmpAlias3)->T9_TIPMOD,"TQR_DESMOD")),25)//LEFT((cTmpAlias3)->T9_DESMOD,25)
	         @ nLin,63 PSAY "MARCA: "+LEFT((cTmpAlias3)->T7_NOME,10)
	         @ nLin,82 PSAY "NFC: "+(cTmpAlias3)->T9_NFENTR
            nLin := nLin + 1
		      
		      //Impressao do cabecalho do relatorio
			   If nLin > 55
			      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			      nLin := 8
			   Endif
		      
		      (cTmpAlias3)->(DbSkip())
		   EndDo
		   (cTmpAlias3)->(DbCloseArea())
		   RestArea(_aAreaQry3)
		   
		   _lPriVez := .F.
      EndIf
      
      //DUPLICADOS
      nLin := nLin + 2
      @nLin,00 PSAY " CADASTRO(S) EM DUPLICIDADE "
      nLin := nLin + 1
      @nLin,05 PSAY "Codigo: "+(cTmpAlias2)->A1_COD
	   @nLin,21 PSAY "Nome Reduz.: "+ALLTRIM((cTmpAlias2)->A1_NREDUZ)
	   nLin := nLin + 1
		@nLin,05 PSAY "Razao Social: "+ALLTRIM((cTmpAlias2)->A1_NOME)
		@nLin,61 PSAY "Tipo: "
		DO CASE
		   CASE (cTmpAlias2)->A1_TIPO == 'F' //F=Cons.Final
		      @nLin,68 PSAY "Cons.Final"
		   CASE (cTmpAlias2)->A1_TIPO == 'L' //L=Produtor Rural
		      @nLin,68 PSAY "Produtor Rural"
		   CASE (cTmpAlias2)->A1_TIPO == 'R' //R=Revendedor
		      @nLin,68 PSAY "Revendedor"
		   CASE (cTmpAlias2)->A1_TIPO == 'S' //S=Solidario
		      @nLin,68 PSAY "Solidario"
		   CASE (cTmpAlias2)->A1_TIPO == 'X' //X=Exportacao
				@nLin,68 PSAY "Exportacao"
		END DO
		nLin := nLin + 1
		@nLin,05 PSAY "CGC/CPF: "+IIF((cTmpAlias2)->A1_PESSOA=='J',Transform((cTmpAlias)->A1_CGC,"@R 99.999.999/9999-99"),Transform((cTmpAlias)->A1_CGC,"999.999.999-99"))
		@nLin,34 PSAY "Pessoa: "+IIF((cTmpAlias2)->A1_PESSOA=='F', "Fํsica", "Jurํdica")
		nLin := nLin + 1
		@nLin,05 PSAY "Endere็o: "+(cTmpAlias2)->A1_END
		@nLin,57 PSAY "Bairro: "+(cTmpAlias2)->A1_BAIRRO
		nLin := nLin + 1
		@nLin,05 PSAY "Municipio: "+(cTmpAlias2)->A1_MUN
		@nLin,33 PSAY "Estado: "+(cTmpAlias2)->A1_EST
		nLin := nLin + 1
		@nLin,05 PSAY "Cep: "+Transform((cTmpAlias2)->A1_CEP,"@R 99999-999")
		nLin := nLin + 1
		@nLin,05 PSAY "Telefone: "+(cTmpAlias2)->A1_TEL
		@nLin,32 PSAY "Contato: "+(cTmpAlias2)->A1_CONTATO
		nLin := nLin + 1
		@nLin,05 PSAY "Incricao Est.: "+(cTmpAlias2)->A1_INSCR
		@nLin,37 PSAY "Inscricao Mun.: "+(cTmpAlias2)->A1_INSCRM
		nLin := nLin + 1
		@nLin,05 PSAY "Cond. Pgto: "+(cTmpAlias2)->A1_COND+" - "+fBuscaCpo("SE4",1,xFilial("SE4")+(cTmpAlias2)->A1_COND,"E4_DESCRI")
		@nLin,40 PSAY "Data 1ช Compra: "+DTOC((cTmpAlias2)->A1_PRICOM)
		nLin := nLin + 1
		@nLin,05 PSAY "Data Ult. Compra: "+DTOC((cTmpAlias2)->A1_ULTCOM)
		@nLin,33 PSAY "Tabela de Pre็os: "+(cTmpAlias2)->A1_TABELA+" - "+fBuscaCpo("DA0",1,xFilial("DA0")+(cTmpAlias2)->A1_TABELA,"DA0_DESCRI")
		nLin := nLin + 1
		@nLin,05 PSAY "Grupo de Cliente: "+(cTmpAlias2)->A1_GRPVEN+" - "+fBuscaCpo("ACY",1,xFilial("ACY")+(cTmpAlias2)->A1_GRPVEN,"ACY_DESCRI")
		@nLin,64 PSAY "Data de Cadastro: "+DTOC((cTmpAlias2)->A1_DTCAD)
		nLin := nLin + 1
		@nLin,05 PSAY "Litragem 2007: "+Transform((cTmpAlias2)->A1_LITRAGB,"@E 999,999,999.9999")
		@nLin,38 PSAY "Vendedor: "+(cTmpAlias2)->A1_VEND+" - "+fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias2)->A1_VEND,"A3_NOME")
		nLin := nLin + 1
		@nLin,05 PSAY "Contrato Exclu.: "+IIF((cTmpAlias2)->A1_CTREXC=='S',"Sim","Nใo")
		nLin := nLin + 1
		@nLin,05 PSAY __PrtThinLine()
		nLin := nLin + 1
		@nLin,05 PSAY "CONSERVADORAS DO CLIENTE: "
	   nLin := nLin + 1
	   
	   //Impressao do cabecalho do relatorio
	   If nLin > 55
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 8
	   Endif
	   
	   //CONSERVADORA
	   _aAreaQry3 := GetArea()
	   cTmpAlias3 := GetNextAlias()
	   _sQuery    := ""
	   _sQuery    += " SELECT ST9.T9_CODBEM, "
	   //_sQuery    += "        ST9.T9_DESMOD, "
	   _sQuery    += "        ST9.T9_TIPMOD, "
	   _sQuery    += "        ST7.T7_NOME, "
	   _sQuery    += "        ST9.T9_NFENTR "
	   _sQuery    += "   FROM "+RetSqlName("ST7")+" ST7, "
	   _sQuery    += "        "+RetSqlName("ST9")+" ST9 "
	   _sQuery    += "  WHERE ST9.D_E_L_E_T_ = '' "
	   _sQuery    += "    AND ST7.D_E_L_E_T_ = '' "
	   _sQuery    += "    AND ST7.T7_FILIAL  = '"+xFilial("ST7")+"' "
	   _sQuery    += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
	   _sQuery    += "    AND ST9.T9_FABRICA = ST7.T7_FABRICA "
	   _sQuery    += "    AND ST9.T9_CLIENTE = '"+(cTmpAlias2)->A1_COD+"' "
	   DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias3,.T.,.f.)
	   Do While !(cTmpAlias3)->(EOF())
	           
	      @ nLin,05 PSAY "ATIVO: "+ALLTRIM((cTmpAlias3)->T9_CODBEM)
         @ nLin,30 PSAY "TIPO: "+ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+(cTmpAlias3)->T9_TIPMOD,"TQR_DESMOD"))//LEFT((cTmpAlias3)->T9_DESMOD,25)
         @ nLin,63 PSAY "MARCA: "+LEFT((cTmpAlias3)->T7_NOME,10)
         @ nLin,82 PSAY "NFC: "+(cTmpAlias3)->T9_NFENTR
         nLin++
	      
	      //Impressao do cabecalho do relatorio
		   If nLin > 55
		      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		      nLin := 8
		   Endif
	      
	      (cTmpAlias3)->(DbSkip())
	   EndDo
	   (cTmpAlias3)->(DbCloseArea())
	   RestArea(_aAreaQry3)
   
	   nLin := nLin + 1
	   
	   //Impressao do cabecalho do relatorio
	   If nLin > 55
	      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	      nLin := 8
	   Endif
            
      (cTmpAlias2)->(DbSkip())
   EndDo
   (cTmpAlias2)->(DbCloseArea())
   RestArea(_aAreaQry)
   
   //Impressao do cabecalho do relatorio
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif

   (cTmpAlias)->(DbSkip())
   _lPriVez := .T.
EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

//Finaliza a execucao do relatorio
SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_CADCLI บAutor  ณMicrosiga           บ Data ณ  07/30/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Cliente De         ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"02","Loja De            ?","","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
AADD(aRegs,{cPerg,"03","Cliente Ate        ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Loja Ate           ?","","","mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})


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