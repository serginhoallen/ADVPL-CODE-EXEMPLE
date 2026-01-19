#include "rwmake.ch"

/*/{Protheus.doc} ML_RSZ7
Relatorio Movimento de Passagens  
@author Stadtbus
@since 01/08/2006
@version 1.0
@table  SZ7,SX1
/*/
user function ML_RSZ7()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_RSZ7  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Ago/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio Movimento de Passagens                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 09/06/08 ³ Ezequiel      ³Alterado o relatorio para query             ³±±
±±³ 09/06/08 ³ Ezequiel      ³Somado colunas pedagio mais taxa            ³±±
±±³ 09/06/08 ³ Ezequiel      ³Acrescentado colunas Vale, Susepe e Daer    ³±±
±±³ 09/06/08 ³ Ezequiel      ³Acresc. somatorio colunas vale/susepe/daer  ³±±
±±³ 09/06/08 ³ Ezequiel      ³Impressao relatorio em paisagem             ³±±
±±³ 10/06/08 ³ Ezequiel      ³Acrescentado parametro analitico/sintetic   ³±±
±±³ 02/07/08 ³ Ezequiel      ³Corrigido erro impressao totalizador        ³±±
±±³ 02/07/08 ³ Ezequiel      ³Acrescentado coluna documento               ³±±
±±³ 03/07/08 ³ Ezequiel      ³Criado perguntas linha(formarin),           ³±±
±±³          ³               ³Horario de/ate e Tipo de/ate                ³±±
±±³ 03/07/08 ³ Ezequiel      ³Ajustado filtro SQL para perguntas criadas  ³±±
±±³ 03/07/08 ³ Ezequiel      ³Acrescentado vetor aOrdem(cobrador,serie,   ³±±
±±³          ³               ³horario e linha)                            ³±±
±±³ 03/07/08 ³ Ezequiel      ³Criada as quebras pelo vetor aOrdem         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01     // Periodo  de                                  ³
//³ mv_par02     // Periodo ate                                  ³
//³ mv_par03     // Serie    de                                  ³
//³ mv_par04     // Serie   ate                                  ³
//³ mv_par05     // Linha    de                                  ³
//³ mv_par06     // Linha   ate                                  ³
//³ mv_par07     // Quanto as Canceladas?                        ³
//³ mv_par08     // Numero  de                                   ³
//³ mv_par09     // Numero ate                                   ³
//³ mv_par10     // Cobrador de                                  ³
//³ mv_par11     // Cobrador ate                                 ³
//³ mv_par12     // Analitico / Sintetico                        ³
//³ mv_par13     // Linha, usando formatin()                     ³
//³ mv_par14     // Horario de                                   ³
//³ mv_par15     // Horario ate                                  ³
//³ mv_par16     // Tipo de                                      ³
//³ mv_par17     // Tipo ate                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZ7"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "do movimento de passagens conforme parametros selecionados"
cDesc3  := ""
tamanho := "G"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLRVZ7",Len(SX1->X1_GRUPO))
titulo  := "Movimento de Passagens"
wnrel   := "ML_RSZ7"
nTipo   := 0
aOrdem  := {"Por Cobrador","Por Serie","Por Horario","Por Linha","Por Carro"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem)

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
//³ Inicializa  regua de impressao                            ³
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
cabec1:="Data       Ser N.inicial N.Final  Carro  Qtde   Linha    Sent  Hora Sit  Tp Tarifa Seguro Pedagio/Taxa  Vale Transp.    Susepe    DAER     Documento     Desconto      Valor  "
cabec2:=""
*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

_t01		:= 0
_t02		:= 0
_xTseguro	:= 0
_xTpedagio	:= 0
_xTtaxa		:= 0
_xTVale		:= 0
_xTSusepe	:= 0
_xTDaer		:= 0
_xTdesc		:= 0
_GTseguro	:= 0
_GTpedagio	:= 0
_GTtaxa		:= 0
_GTVale		:= 0
_GTSusepe	:= 0
_GTDaer		:= 0
_GTdesc		:= 0

_cOrdem    := "p"
_cAux	   := ""				//auxiliar para a quebra conforme selecao usuario

_cChave    := "" 				//chave para agrupar o relatorio sintetico
_nQtdD     := 0					//quantidade dia (relatorio sintetico)
_nSegD 	   := 0                 //valor seguro dia (relatorio sintetico)
_nPedD	   := 0                 //valor pedagio+taxa dia (relatorio sintetico)
_nValeD    := 0					//valor vale transporte (relatorio sintetico)
_nSuseD	   := 0                 //valor susepe dia (relatorio sintetico)
_nDaerD	   := 0                 //valor daer dia (relatorio sintetico)
_nDescD	   := 0                 //valor desconto dia (relatorio sintetico)
_nValD	   := 0                 //valor dia (relatorio sintetico)

Private _aTpisen := {}

cAliSZ7:= GetNextAlias()
cQuery:= " SELECT * "
cQuery+= " FROM "+RetSqlName("SZ7")+" SZ7 "
cQuery+= " WHERE "
cQuery+= " SZ7.Z7_FILIAL 	='"+xFilial("SZ7")+"' 										AND "   //filial
cQuery+= " SZ7.Z7_DATA 		BETWEEN '"+DTOS(mv_par01)+"' 	AND '"+DTOS(mv_par02)+"' 	AND " 	//data
cQuery+= " SZ7.Z7_SERIE 	BETWEEN '"+mv_par03+"' 			AND '"+mv_par04+"' 			AND "	//serie
cQuery+= " SZ7.Z7_LINHA		BETWEEN '"+mv_par05+"'			AND '"+mv_par06+"'			AND "	//linha
//quanto as canceladas
if mv_par07 == 1																				//somente normais
	cQuery+= "SZ7.Z7_SIT = 'N' AND "
elseif mv_par07 == 2																			//somente canceladas
	cQuery+= "SZ7.Z7_SIT = 'C' AND "
endif
cQuery+= " SZ7.Z7_INI			BETWEEN '"+mv_par08+"'		AND '"+mv_par09+"'			AND "	//numero
cQuery+= " SZ7.Z7_COBRADO		BETWEEN '"+mv_par10+"'		AND '"+mv_par11+"' 			AND "	//cobrador
if !empty(mv_par13)
	cQuery+= " SZ7.Z7_LINHA IN		"+formatin(mv_par13, "/")+" 						AND "	//linha separada por /
endif
cQuery+= " SZ7.Z7_HRREG			BETWEEN '"+mv_par14+"'		AND '"+mv_par15+"'			AND "	//horario
cQuery+= " SZ7.Z7_TPISEN		BETWEEN '"+mv_par16+"'		AND '"+mv_par17+"'			AND "	//tipo isencao
cQuery+= " SZ7.Z7_CARRO                 BETWEEN '"+mv_par18+"'          AND '"+mv_par19+"'                      AND "   //CARRO
cQuery+= " SZ7.D_E_L_E_T_ = ' ' "

//ordena conforme selecao usuario
if aReturn[8] == 1			//cobrador
	cQuery+= " ORDER BY SZ7.Z7_COBRADO, SZ7.Z7_DATA, SZ7.Z7_SERIE, SZ7.Z7_LINHA "
elseif aReturn[8] == 2		//serie
	cQuery+= " ORDER BY SZ7.Z7_SERIE, SZ7.Z7_COBRADO, SZ7.Z7_DATA, SZ7.Z7_LINHA "
elseif aReturn[8] == 3		//horario
	cQuery+= " ORDER BY SZ7.Z7_HRREG, SZ7.Z7_COBRADO, SZ7.Z7_DATA, SZ7.Z7_SERIE, SZ7.Z7_LINHA "
elseif aReturn[8] == 4          //Linha
	cQuery+= " ORDER BY SZ7.Z7_LINHA, SZ7.Z7_COBRADO, SZ7.Z7_DATA, SZ7.Z7_SERIE "
elseif aReturn[8] == 5          //Carro
	cQuery+= " ORDER BY SZ7.Z7_CARRO, SZ7.Z7_COBRADO, SZ7.Z7_DATA, SZ7.Z7_SERIE "
endif

cQuery:= ChangeQuery(cQuery)

dbUseArea(.t., "TOPCONN", TcGenQry(,,cQuery), cAliSZ7, .f., .t.)

dbselectarea(cAliSZ7)

//se relatorio for sintetico, inicializo a variavel _cChave
if mv_par12 == 2
	_cChave:= z7_cobrado+z7_data+z7_serie+z7_linha
else
	if li >= 58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	endif
	//imprime o novo cobrador ou serie ou horario ou linha, conforme selecao do usuario
	if aReturn[8] == 1			//cobrador
		_cordem:= z7_cobrado
		dbselectarea("sra")
		@ li, 000 psay "Cobrador: "+ _cordem + ' - ' + fbuscacpo("SRA", 1, xfilial("SRA")+_cordem, "RA_NOME")
		dbselectarea(cAliSZ7)
		li++
	elseif aReturn[8] == 2		//serie
		_cordem:= z7_serie
		@ li, 000 psay "Série: "+ _cordem
		dbselectarea(cAliSZ7)
		li++
	elseif aReturn[8] == 3		//horario
		_cordem:= z7_hrreg
		@ li, 000 psay "Horário: "+ _cordem
		dbselectarea(cAliSZ7)
		li++
	elseif aReturn[8] == 4          //linha
		_cordem:= z7_linha
		@ li, 000 psay "Linha: "+ _cordem + ' - ' + fbuscacpo("SZ4", 1, xfilial("SZ4")+_cordem, "Z4_DESCRI")
		dbselectarea(cAliSZ7)
		li++
	elseif aReturn[8] == 5          //Carro
		_cordem:= z7_carro
		@ li, 000 psay "Carro: "+ _cordem + ' - ' + fbuscacpo("ST9", 1, xfilial("ST9")+_cordem, "T9_NOME")
		dbselectarea(cAliSZ7)
		li++
	endif
endif

do while !eof()
	incregua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacao do Filtro de Usuario                               |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aReturn[7])
		If !&(aReturn[7])
			dbselectarea(cAliSZ7)
			DbSkip()
			Loop
		EndIf
	EndIf
	
	//seta a variavel auxiliar para ajudar na quebra
	if aReturn[8] == 1			//cobrador
		_cAux:= z7_cobrado
	elseif aReturn[8] == 2		//serie
		_cAux:= z7_serie
	elseif aReturn[8] == 3		//horario
		_cAux:= z7_hrreg
	elseif aReturn[8] == 4                          //linha
		_cAux:= z7_linha
	elseif aReturn[8] == 5                          //CARRO
		_cAux:= z7_CARRO
	endif
	
	if li >= 58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	endif
	
	if mv_par12 == 1															//analitico
		
		//imprime o nome do cobrador
		if _cordem != _cAux
			//imprime total por cobrador
			if _cordem != "p"  //para nao imprimir o primeiro totalizador
				li++
				@ li, 011 psay "** Total do Cobrador -->"
				@ li, 041 psay _t02         		picture "@E 99999"
				@ li, 080 psay _xTseguro    		picture "9,999.99"
				@ li, 096 psay _xTpedagio+_xTtaxa   picture "9,999.99"
				@ li, 111 psay _xTVale      		picture "9,999.99"
				@ li, 127 psay _xTSusepe    		picture "9,999.99"
				@ li, 143 psay _xTDaer      		picture "9,999.99"
				@ li, 159 psay _xTdesc      		picture "9,999.99"
				@ li, 175 psay _t01         		picture "@E 999,999.99"
				li++
				li++
				li++
				if li >= 58
					cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
				endif
				
			endif
			//imprime o novo cobrador ou serie ou horario ou linha, conforme selecao do usuario
			if aReturn[8] == 1			//cobrador
				_cordem:= z7_cobrado
				dbselectarea("sra")
				@ li, 000 psay "Cobrador: "+_cordem + ' - ' + fbuscacpo("SRA", 1, xfilial("SRA")+_cordem, "RA_NOME")
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 2		//serie
				_cordem:= z7_serie
				@ li, 000 psay "Série: "+_cordem
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 3		//horario
				_cordem:= z7_hrreg
				@ li, 000 psay "Horário: "+_cordem
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 4                      //linha
				_cordem:= z7_linha
				@ li, 000 psay "Linha: "+_cordem //+ ' - ' + fbuscacpo("SX5", 1, xfilial("SX5")+"98"+_cordem, "RA_NOME")
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 5                      //linha
				_cordem:= z7_CARRO
				@ li, 000 psay "Carro: "+_cordem
				dbselectarea(cAliSZ7)
				li++
			endif
			//limpa as variaveis para o novo cobrador
			_t01		:= 0
			_t02		:= 0
			_xTseguro	:= 0
			_xTpedagio	:= 0
			_xTtaxa		:= 0
			_xTVale		:= 0
			_xTSusepe	:= 0
			_xTDaer		:= 0
			_xTdesc		:= 0
		endif
		
		@ li, 000 psay STOD(z7_data)
		@ li, 011 psay z7_serie
		@ li, 015 psay z7_ini
		@ li, 025 psay z7_fin
		@ li, 034 psay Left(z7_carro,8)
		@ li, 043 psay z7_quant     		picture "@E 999"
		@ li, 050 psay z7_linha     		picture "@!"
		@ li, 060 psay z7_sentido   		picture "@!"
		@ li, 063 psay z7_hrini     		picture "99:99"
		@ li, 071 psay z7_sit       		picture "@!"
		@ li, 073 psay z7_tpisen    		picture "@!"
		@ li, 076 psay z7_tarifa            picture "@E 9,999.99"
		@ li, 084 psay z7_seguro            picture "@E 9,999.99"
		@ li, 094 psay z7_pedagio+z7_taxa   picture "@E 9,999.99"
		
		if z7_tpisen == '04'										//vale transporte
			@ li, 108 psay z7_total                picture "@E 9,999.99"
		else
			@ li, 108 psay 0                                picture "@E 9,999.99"
		endif
		if  z7_tpisen == '06'										//Susepe
			@ li, 121 psay z7_total                picture "@E 9,999.99"
		else
			@ li, 121 psay 0                                picture "@E 9,999.99"
		endif
		if z7_tpisen == '07'										//DAER
			@ li, 129 psay z7_total                picture "@E 9,999.99"
		else
			@ li, 129 psay 0                                picture "@E 9,999.99"
		endif
		
		@ li, 142 psay z7_ndocpg									//numero do documento
		@ li, 156 psay z7_desc                  picture "@E 9,999.99"              //desconto
		
		if z7_tpisen $ '04|06|07'									//total, se nao for vale ou susepe ou daer
			@ li, 167 psay 0                                picture "@E 9,999.99"
		else
			@ li, 167 psay z7_total                picture "@E 9,999.99"
		endif
		
		li++
	else															//sintetico
		//impressao dos totais por dia
		if _cChave != z7_cobrado+z7_data+z7_serie+z7_linha
			@ li, 000 psay STOD(substr(_cChave, 7, 8))								//data
			@ li, 011 psay substr(_cChave, 15, 3)									//serie
			@ li, 043 psay _nQtdD                                                   picture "@E 999"                //quantidade
			@ li, 050 psay substr(_cChave, 18, 6)									picture "@!"			//linha
			
			@ li, 080 psay _nSegD                                                   picture "@E 9,999.99"      //seguro
			@ li, 096 psay _nPedD                                                   picture "@E 9,999.99"              //pedagio/taxa
			@ li, 111 psay _nValeD                                                  picture "@E 9,999.99"              //vale transporte + taxa
			@ li, 127 psay _nSuseD                                                  picture "@E 9,999.99"              //susepe
			@ li, 143 psay _nDaerD                                                  picture "@E 9,999.99"              //daer
			@ li, 159 psay _nDescD                                                  picture "@E 9,999.99"              //desconto
			@ li, 175 psay _nValD                                                   picture "@E 9,999.99"              //valor
			li++
			
			_cChave:= z7_cobrado+z7_data+z7_serie+z7_linha
			//reinicializa os totais por dia
			_nQtdD	:= z7_quant
			_nSegD 	:= z7_seguro
			_nPedD	:= z7_pedagio+z7_taxa
			_nDescD	:= z7_desc
			//preciso inicializar as variaveis abaixo porque nem todas sao inicializadas no if
			_nValeD:= 0
			_nSuseD:= 0
			_nDaerD:= 0
			_nValD := 0
			if z7_tpisen == '04'
				_nValeD := z7_total
			elseif z7_tpisen == '06'
				_nSuseD := z7_total
			elseif z7_tpisen == '07'
				_nDaerD := z7_total
			else
				_nValD  := z7_total
			endif
		else
			_nQtdD	+= z7_quant
			_nSegD 	+= z7_seguro
			_nPedD	+= z7_pedagio+z7_taxa
			_nDescD	+= z7_desc
			if z7_tpisen == '04'
				_nValeD += z7_total
			elseif z7_tpisen == '06'
				_nSuseD += z7_total
			elseif z7_tpisen == '07'
				_nDaerD += z7_total
			else
				_nValD  += z7_total
			endif
		endif
	endif
	
	if mv_par12 == 2
		//imprime o nome do cobrador
		if _cordem != _cAux
			//imprime total por cobrador
			if _cordem != "p"  //para nao imprimir o primeiro totalizador
				li++
				@ li, 011 psay "** Total do cobrador -->"
				@ li, 041 psay _t02         			picture "@E 99999"
				@ li, 080 psay _xTseguro                picture "@E 9,999.99"
				@ li, 096 psay _xTpedagio+_xTtaxa   	picture "@E 9,999.99"
				@ li, 111 psay _xTVale                  picture "@E 9,999.99"
				@ li, 127 psay _xTSusepe                picture "@E 9,999.99"
				@ li, 143 psay _xTDaer                  picture "@E 9,999.99"
				@ li, 159 psay _xTdesc                  picture "@E 9,999.99"
				@ li, 175 psay _t01         			picture "@E 999,999.99"
				li++
				li++
				li++
				if li >= 58
					cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
				endif
			endif
			//imprime o novo cobrador ou serie ou horario ou linha, conforme selecao do usuario
			if aReturn[8] == 1			//cobrador
				_cordem:= z7_cobrado
				dbselectarea("sra")
				@ li, 000 psay "Cobrador: "+_cordem + ' - ' + fbuscacpo("SRA", 1, xfilial("SRA")+_cordem, "RA_NOME")
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 2		//serie
				_cordem:= z7_serie
				@ li, 000 psay "Série: "+_cordem
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 3		//horario
				_cordem:= z7_hrreg
				@ li, 000 psay "Horário: "+_cordem
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 4                         //linha
				_cordem:= z7_linha
				@ li, 000 psay "Linha: "+_cordem + ' - ' + fbuscacpo("SZ4", 1, xfilial("SZ4")+_cordem, "Z4_DESCRI")
				dbselectarea(cAliSZ7)
				li++
			elseif aReturn[8] == 5                         //linha
				_cordem:= z7_carro
				@ li, 000 psay "Carro: "+_cordem + ' - ' + fbuscacpo("ST9", 1, xfilial("ST9")+_cordem, "T9_NOME")
				dbselectarea(cAliSZ7)
				li++
			endif
			//limpa as variaveis para o novo cobrador
			_t01		:= 0
			_t02		:= 0
			_xTseguro	:= 0
			_xTpedagio	:= 0
			_xTtaxa		:= 0
			_xTVale		:= 0
			_xTSusepe	:= 0
			_xTDaer		:= 0
			_xTdesc		:= 0
		endif
	endif
	
	_nCol := aScan(_aTpisen,{|x|x[1]==z7_tpisen})
	If _nCol == 0
		Aadd (_aTpisen, {z7_tpisen,z7_quant,z7_total,z7_pedagio,z7_taxa,z7_seguro})
	Else
		_aTpisen[_nCol,2] += z7_quant
		_aTpisen[_nCol,3] += z7_total
		_aTpisen[_nCol,4] += z7_pedagio
		_aTpisen[_nCol,5] += z7_taxa
		_aTpisen[_nCol,6] += z7_seguro
	Endif
	
	_xTseguro  += z7_seguro
	_xTpedagio += z7_pedagio
	_xTtaxa    += z7_taxa
	_xTdesc    += z7_desc
	if z7_tpisen == '04'										//vale transporte
		_xTVale+= z7_total
	endif
	if  z7_tpisen == '06'										//Susepe
		_xTSusepe+= z7_total
	endif
	if z7_tpisen == '07'										//DAER
		_xTDaer+= z7_total
	endif
	if !z7_tpisen $ '04|06|07'
		_t01   += z7_total
	endif
	_t02       += z7_quant

	_GTseguro	+= _xTseguro
	_GTpedagio	+= _xTpedagio
	_GTtaxa		+= _xTtaxa
	_GTVale		+= _xTVale
	_GTSusepe	+= _xTSusepe
	_GTDaer		+= _xTDaer
	_GTdesc		+= _xTdesc

	dbselectarea(cAliSZ7)
	dbskip()
enddo
//////////////////////////////////////////////////////////////////////////////////////
if mv_par12 == 2
	@ li, 000 psay STOD(substr(_cChave, 7, 8))								  //data
	@ li, 011 psay substr(_cChave, 15, 3)									  //serie
	@ li, 043 psay _nQtdD							picture "@E 999"		  //quantidade
	@ li, 050 psay substr(_cChave, 18, 6)           picture "@!"              //linha
	@ li, 084 psay _nSegD                           picture "@E 9,999.99"      //seguro
	@ li, 094 psay _nPedD                           picture "@E 9,999.99"      //pedagio/taxa
	@ li, 108 psay _nValeD                          picture "@E 9,999.99"      //vale transporte + taxa
	@ li, 121 psay _nSuseD                          picture "@E 9,999.99"      //susepe
	@ li, 129 psay _nDaerD                          picture "@E 9,999.99"      //daer
	@ li, 156 psay _nDescD                          picture "@E 9,999.99"      //desconto
	@ li, 167 psay _nValD                           picture "@E 9,999.99"      //valor
	li++
endif

If _t01 > 0 .Or. _t02 > 0
	if li >= 58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	endif
	
	li++
	@ li, 011 psay "** Total do cobrador -->"
	@ li, 041 psay _t02         					picture "@E 99999"
	@ li, 080 psay _xTseguro                		picture "@E 9,999.99"
	@ li, 096 psay _xTpedagio+_xTtaxa   			picture "@E 9,999.99"
	@ li, 111 psay _xTVale                  		picture "@E 9,999.99"
	@ li, 127 psay _xTSusepe                		picture "@E 9,999.99"
	@ li, 143 psay _xTDaer                  		picture "@E 9,999.99"
	@ li, 159 psay _xTdesc                  		picture "@E 9,999.99"
	@ li, 175 psay _t01         					picture "@E 999,999.99"
	If Len(_aTpisen) > 0
		li:=li + 2                                      
		@ li, 000 PSAY "Abaixo Resumo Por Tipo"
		li:=li + 1
	Endif
	_Gt01 := _Gt02 := _Gt03 := _Gt04 := _Gt05 := 0
	aSort(_aTpisen,,,{|x,y| x[1]<y[1]})
	// Leitura da Matriz
	For _nLinha := 1 to Len(_aTpisen)
		If li>60
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		Endif
		@ li, 000 PSAY Left(_aTpisen[_nLinha,1],2)+" "+Left(FBuscaCpo("SX5",1,xFilial("SX5")+"98"+_aTpisen[_nLinha,1],"X5_DESCRI"),38)
		@ li, 041 psay _aTpisen[_nLinha,2]         picture "@E 99999"
		@ li, 175 psay _aTpisen[_nLinha,3]         picture "@E 999,999.99"
		_Gt02  += _aTpisen[_nLinha,2]
		_Gt01  += _aTpisen[_nLinha,3]
		_Gt03  += _aTpisen[_nLinha,4]
		_Gt04  += _aTpisen[_nLinha,5]
		_Gt05  += _aTpisen[_nLinha,6]
		li:=li + 1
	Next _nLinha
	
	if li >= 58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	endif
	li++
	li++
	@ li, 011 psay "** Total Geral -->"
	@ li, 041 psay _Gt02                     		picture "@E 99999"
	@ li, 080 psay _GTseguro                		picture "@E 999,999,999.99"
	@ li, 096 psay _GTpedagio+_xTtaxa   			picture "@E 999,999,999.99"
	@ li, 111 psay _GTVale                  		picture "@E 999,999,999.99"
	@ li, 127 psay _GTSusepe                		picture "@E 999,999,999.99"
	@ li, 143 psay _GTDaer                  		picture "@E 999,999,999.99"
	@ li, 159 psay _GTdesc                  		picture "@E 999,999,999.99"
	//@ li, 175 psay (_Gt01+_Gt04)					picture "@E 999,999,999.99"
	@ li, 175 psay (_Gt01)					picture "@E 999,999,999.99"
	
Endif

If li!=80
	Roda(0,"",Tamanho)
Endif

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             	DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   		DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
AADD(_aRegs,{cPerg, "01", "Periodo de                   ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",                   "mv_par01", "",                 "",                 "",                 "",   "",   "",                	 "",                "",                "",   "",   "",		    "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",  	""})
AADD(_aRegs,{cPerg, "02", "Periodo ate                  ?", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",       			   "mv_par02", "",    			   "",                 "",                 "",   "",   "", 					 "",                "",                "",   "",   "",   	  	"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "", 	""})
AADD(_aRegs,{cPerg, "03", "Serie de                     ?", "",    "",    "mv_ch3", "C", 03, 0,  0,     "G", "", 				   "mv_par03", "",                 "",                 "",                 "",   "",   "",             		 "",                "",                "",   "",   "", 		    "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "04", "Serie ate                    ?", "",    "",    "mv_ch4", "C", 03, 0,  0,     "G", "", 				   "mv_par04", "",                 "",                 "",                 "",   "",   "",               	 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "05", "Linha de                     ?", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",      			   "mv_par05", "",     			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",			"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "06", "Linha ate                    ?", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "",      			   "mv_par06", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "07", "Quanto as Canceladas         ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",      			   "mv_par07", "Somente Normais",  "",                 "",                 "",   "",   "Somente Canceladas", "",                "",                "",   "",   "Ambas", 	"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "08", "Numero de                    ?", "",    "",    "mv_ch8", "C", 08, 0,  0,     "G", "",      			   "mv_par08", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "09", "Numero ate                   ?", "",    "",    "mv_ch9", "C", 08, 0,  0,     "G", "",      			   "mv_par09", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "10", "Cobrador de                  ?", "",    "",    "mv_cha", "C", 06, 0,  0,     "G", "",      			   "mv_par10", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SRA",  ""})
AADD(_aRegs,{cPerg, "11", "Cobrador ate                 ?", "",    "",    "mv_chb", "C", 06, 0,  0,     "G", "",      			   "mv_par11", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SRA",  ""})
AADD(_aRegs,{cPerg, "12", "Analitico/Sintetico          ?", "",    "",    "mv_chc", "N", 01, 0,  0,     "C", "",      			   "mv_par12", "Analitico",		   "",                 "",                 "",   "",   "Sintetico",          "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "13", "Linha Contem                 ?", "",    "",    "mv_chd", "C", 99, 0,  0,     "G", "",      			   "mv_par13", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "14", "Horario de                   ?", "",    "",    "mv_che", "C", 05, 0,  0,     "G", "",      			   "mv_par14", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "15", "Horario ate                  ?", "",    "",    "mv_chf", "C", 05, 0,  0,     "G", "",      			   "mv_par15", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "16", "Tipo de                      ?", "",    "",    "mv_chg", "C", 02, 0,  0,     "G", "",      			   "mv_par16", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "98",   ""})
AADD(_aRegs,{cPerg, "17", "Tipo ate                     ?", "",    "",    "mv_chh", "C", 02, 0,  0,     "G", "",      			   "mv_par17", "",    			   "",                 "",                 "",   "",   "",           		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "98",   ""})
AADD(_aRegs,{cPerg, "18", "Carro    de                  ?", "",    "",    "mv_chi", "C", 16, 0,  0,     "G", "",                           "mv_par18", "",                         "",                 "",                 "",   "",   "",                       "",                "",                "",   "",   "",                  "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST9",  ""})
AADD(_aRegs,{cPerg, "19", "Carro    ate                 ?", "",    "",    "mv_chj", "C", 16, 0,  0,     "G", "",                           "mv_par19", "",                         "",                 "",                 "",   "",   "",                       "",                "",                "",   "",   "",                  "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST9",  ""})


// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}    //               1         2         3         4             1         2         3         4             1         2         3         4
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Informar Periodo Inicial      ","",""}})
AADD (_aHelps, {"02", {"Informar Periodo Final        ","",""}})
AADD (_aHelps, {"03", {"Informar Serie Inicial        ","",""}})
AADD (_aHelps, {"04", {"Informar Serie Final          ","",""}})
AADD (_aHelps, {"05", {"Informar Linha Inicial        ","",""}})
AADD (_aHelps, {"06", {"Informar Linha Final          ","",""}})
AADD (_aHelps, {"07", {"Selecionar a Opcao Desejada   ","",""}})
AADD (_aHelps, {"08", {"Informar Numero Inicial       ","",""}})
AADD (_aHelps, {"09", {"Informar Numero Final         ","",""}})
AADD (_aHelps, {"10", {"Informar Cobrador Inicial     ","",""}})
AADD (_aHelps, {"11", {"Informar Cobrador Final       ","",""}})
AADD (_aHelps, {"12", {"Selecionar a Opcao Desejada   ","",""}})
AADD (_aHelps, {"13", {"Informar as Linhas a serem    ","consideradas no relatorio. ","Separar Linha com '/' ex.: 1047/1705"}})
AADD (_aHelps, {"14", {"Informar Horario Inicial      ","ex.: 00:00",""}})
AADD (_aHelps, {"15", {"Informar Horario Final        ","ex.: 24:00",""}})
AADD (_aHelps, {"16", {"Informar Tipo Inicial         ","",""}})
AADD (_aHelps, {"17", {"Informar Tipo Final           ","",""}})
AADD (_aHelps, {"18", {"Informar Carro Inicial        ","",""}})
AADD (_aHelps, {"19", {"Informar Carro Final          ","",""}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return
