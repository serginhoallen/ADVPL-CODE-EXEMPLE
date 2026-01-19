///////////////////////////////////////////////////////////////////////////////////////////////
//////////////////-----------------VARIAVEIS---------------------//////////////////////////////

NIL // DADO REFERENCIADO MAS NÃO EXISTE
NULL // DADO EXISTE MAS É NULO
INDICE // Serve para facilitar a busca no banco

//-----------------------TIPO----------------------------------------------//

nNumero     // N -> Numero

cCaracter  // C -> Caracter  STD -> Transforma em string

aArray    //  A -> Array =  grupo de variavel

lBollean //   L -> LOGICO

dData := CTOD ("27/07/2000")   //    D -> DATA / CTOD -> converte Caratere para data 
//                                               CTOD -> Caractere TO Date

//-----------------LOGICA----------------------------------------------------//
//ler sempre o que significa e não o que é 

nX := 5 > 3 // True

//Exemplo 1 

if x

nX := 5 > 3

y := nX 

endIf


//Exemplo 2

    //cond  Sim  Não
y:=If(5 > 3, 8  , 0)



//--------------------Array-----------------------------//

//PODE SER:

cUF:= "RS,SC,RJ,MT"

//Mas não é recomendado

//Como deve ser: 

aUF {"RS","SC","RJ","MT"}

aUF[3] //vai retornar RJ

//[] é a busca e {} é o grupo

AADD( /*array*/,/*elemento*/ ) //adiciona ao Array um elemento a ultimo elemento

AINS( /array/, numeric ) //adiciona um elemento ao Array em uma posição especifica

ADEL( array, numeric ) // Deleta um elemento do Array

ACLONE( any ) //Clona a atribuição de um array a uma variavel

ASCAN() // Retorna a poisção do array 
 
ASORT() // Ordena um array em forma crescente

AFILL() // Preenche o array com um valor especifico 



//----------------------------ATRIBUIÇÃO-------------------------------------------------//
LOCAL //VARIAVEL USADA EM UMA FUNÇÃO E FICARA PRESA NELA DENTRO DO LOCAL, 
     //Por isso criamos as primeiras variaveis locais
     
PRIVATE // De onde ela estiver para baixo, a variavel sera visivel,
       // Porém de onde ela esta pra cima, ela não sera visivel 

PUBLIC //Ela é apresentada em qualquer lugar 


STATIC // Variavel STATICA, retorna de onde parou/ funciona como uma privada 

FUNCTION // DECLARA A FUNÇÃO

RETURN // Retorna a função

//-------------------------OPERADOR--------------------------------------------//

== //COMPARAÇÃO -> CONSOME MENOS MEMORIA

:= //ATRIBUINDO

!= //NEGAÇÃO

$ // PERTENCE -> CONSOME MAIS MEMORIA 

+ // SOMA

- //SUBTRAÇÃO

/ // DIVISÃO

* //MULTIPLICAÇÃO

: //Envio

@ //passagem por referencia de outra função 

Or // OU 

% // Resto 

AND // E -> & == retorna se tudo for verdadeiro 

-> // indicador exemplo:

SD1 -> D1_COD 

//-------------------------------COMANDOS-------------------------------

IF  //SE 

ELSE //SE NÃO

EOF //END OF FILE / Fim do arquivo

/////////////////////////////////
DO WHILE // FAÇA ENQUANTO EXEMPLO:

Y := 0
X := 0

DO WHILE X < 10 // Ira execeutar a soma abaixo até o X ser 10

Y +=3
X +=3

ENDDO

ENDDO // TERMINA O DO WHILE


DO CASE // FAÇA CASO

CASE // CONDIÇÃO

END CASE //TERMINA O CASO


FOR //repete uma seção de codigo varias vezes

TO

NEXT // proximo codigo

LOOP // LOPING

EXIT //Sair de uma função posterior uma condição

//--------------------------------------------BANCO---------------------------------------------//
DBUSEAREA()  // consulta banco
DBSELECTAREA("SB1") // Seleciona tabela
DBSETORDER( 2 ) // seleciona o indice
DBSEEK() // pesquisa em uma tabela usando o indice corrente / ele necessita do SELECTAREA / SETORDER 
DBGOTOP() // Vai pro topo da tabela
DBGOTO() //JOGA no registro 
DBSKIP() //sai do arquivo
DBGOBOTTOM() //ultimo registro
RECLOCK // Bloqueia e/ou crai um registro na tabela
MsUnLock // Destrava e grava um registro na tabela
FOUND() //retorno do DBSEEK
EOF()  // se esta no fim da tabela 
BOF() // se esta no inicio da tabela
FIELDPOS( character ) //Valida se o campo existe 
DBDELETE() // Deleta uma linha no BD (deixa em cinza) 
DBCREATE() // cria uma tabela 
DBUSEAREA() //abe a tabela
DBCLOSEAREA() // Fecha tabela 

//--------------------------------FUNÇÕES---------------------------------

DATE() // Retorna a data do dia atual

TIME() // Retorna a hora atual

SOMA() // Realiza a soma de parametros

LEEFT() // Anda pra esquerda 

RIGHT() // anda pra direita

PUTMV("MV_PARAM",.T.) // troca o parametro 

GETMV("MV_PARAM") // Resgata informação de um parametro

Memoread("caminho do arquivo") //le o arquivo

Memowrite("caminho de onde vai escrever"+ "oq vai no arquivo") //escreve no arquivo

EMPTY() //Vazio 

AttlsMemberOf // Valida se a propriedade do objeto existe: https://tdn.totvs.com/display/tec/AttlsMemberOf

//----------------------------FUNÇÕES PARA TELA---------------------------
TGET

TComboBox

TButton

Tsay 

TFolder 
//----------------------------FUNÇÕES COMUNS------------------------------

AT/RAT() // AT -> EM  /   RAT -> EM DA DIREITA

EMPTY( any ) // TESTA SE VAZIO, BRANCO, ZERADO, FALSO

LEFT , RIGHT //  se posiciona na string

SUBSTR() // extrai uma parte da string

STRTRAN(varivel/char/substitui) // substitui uma parte de uma string 

LEN() // retorna o tamanho da string 

ALLTRIM( ) //tira os espaços

PADR // RETORNAR UMA STRING A DIREITA DO TAMANHO QUE VOCÊ QUISER 
/* 
 X:= 5  
      
  PADR(X, 4, 0) -> VAR, QUANTSTR, STRT
 
 X:= 50000
*/
PADL // RETORNAR UMA STRING A ESQUERDA DO TAMANHO QUE VOCÊ QUISER 
/* 
 X:= 5  
      
  PADL(X, 4, 0) -> VAR, QUANTSTR, STRT
 
 X:= 00005
*/

PADC //// RETORNAR UMA STRING AO CENTRO 

REPLICATE( ) //Replica uma string um numero de vezes

ALLTRIM / L /R // remove os espaços das pontas de toda a string ou da esquerda ou pra direita

Iif(FindFunction("vldrsvr"), vldrsvr(), .T.) // para validar se a função/fonte existe em um campo

//----------------------DATA------------------------//

DTOS            // Retorna a data em forma "yyyymmdd" utilizada internamente no protheus
	            
CTOD            // transforma carater em data "dd/mm/yyyy"
	            
STOD            // String to date / transforma string em data "yyyymmdd"
	            
DTOC            // retorna a data no formato de string

DATE            // Retorna o a hora do sistema operação 

TIME            // Retorna hora atual

DAY             // Retorna o dia atual

MOUNTH          // Retorna o mes atual

YEAR            // Retorna o ano atual 

CTOD	        // Converte de caracter para data	CTOD(“20/05/2010”)

DTOC	        // Converte de data para caracter	DTOC(Data)

DTOS	        // Converte de data para string no formato aaaammdd	DTOS(Data)

STOD	        // Converte de String para data no formato dd/mm/aaaa	STOD(Data)

Date	        // Retorna a data atual	Date()

Day 	        // Retorna o dia de uma data	Day(Data)

Month	        // Retorna o mes de uma data	Month(Data)

Year	        // Retorna o ano de uma data	Year(Data)

cMonth	        // Retorna uma cadeia de caracteres com nome do mês em inglês	cMonth(Data)

MesExtenso	    // Retorna o nome do mês por extenso	MesExtenso(nMes)

AnoMes	        // Retorna o ano e o mês no formato aaaamm	AnoMes(Data)

MesDia	        // Retorna o mês e dia no formato mmdd	MesDia(Data)

Day2Str	        // Retorna o dia no formato DD	Day2Str(Data)

Month2Str	    // Retorna o mês no formato MM	Month2Str(Data)

Year2Str	    // Retorna o ano no formato AAAA	Year2Str(Data)

DaySum	        // Soma dia(s) a uma Data	DaySum(Data,nDias)

DaySub	        // Subtrai dia(s) de uma Data	DaySub(Data,nDias)

MonthSum	    // Soma mes(es) a uma Data	MonthSum(Data,nMes)

MonthSub	    // Subtrai mes(es) de uma Data	MonthSub(Data,nMes)

YearSum	        // Soma ano(s) a uma data	YearSum(Data,nAno)

YearSub	        // Subtrai ano(s) de uma data	YearSub(Data,nAno)

DateDiffDay	    // Diferenca em dias entre duas datas	DateDiffDay(Data1,Data2)

DateDiffMonth	// Diferenca em meses entre duas datas	DateDiffMonth(Data1,Data2)

DateDiffYear	// Diferenca em anos entre duas datas	DateDiffYear(Data1,Data2)

DateDiffYMD	    // Diferenca de Anos, Meses e Dias entre duas datas	DateDiffYMD(Data1,Data2)

DiaSemana	    // Retorna a Descrição do Dia da Semana conforme parâmetros	DiaSemana(Data,nTam,nDia)

Dow	            // Retorna o dia da Semana	Dow(Data)

FirstDate	    // Retorna a Data do Primeiro dia do mes da data passada	FirstDate(Data)

LastDate	    // Retorna a Data do ùltimo dia do mes da data passada	LastDate(Data)

Last_Day	    // Retorna o último dia do mes de uma data	Last_Day(Data)

FirstYDate	    // Retorna a Data do Primeiro dia do Ano da Data Passada	FirstYDate(Data)

LastYDate	    // Retorna a Data do último dia do Ano da Data Passada	LastYDate(Data)
//---------------------------------------Transformações------------------------------------

TRANSFORM( any, character ) // Formata o numero e transforma em uma string ex 

TRANSFORM( 52.3, "@E 999.99" ) //-> "52,30"

VAL() //Transforma string no valor numerico

STR() //Trasforma um valor em string

//-----------------------------Protheus -------------------------------------

XFILIAL() //retorna a filial corrente da tabela de acordo com o compartilhamento.
cRet:=xFilial("SB1")


PosicionePosicione // faz uma busca na tabela 
Posicione("SA1",1,xFilial("SA1")+,"")


//---------------------------SQL----------------------------------------------

SELECT * // SELECIONE LISTA DE CAMPOS

SELECT TOP 10 //SELECIONA OS 10 REGISTROS DE UMA TABELA

FROM SB101 // FROM -> TABELA 

INNERJOIN SB5010 on () // LIGA outra tabela para comparar/relacionar/// dentro do parenteses utilizar os campos

,ISNULL(CAST(CAST(C5_NUM AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS C5NUM  //Ler campo Memo SQL 

SELECT UTL_RAW.CAST_TO_VARCHAR2(dbms_lob.substr(E1_OBC , 2000, 1)) As E1OBC //Ler campo Memo ORACLE
//---------------------------POSCIONE----------------------------------------------


cPosicione := POSICIONE("SB1", 1 , xFilial+ cProd , "CAMPO")

//EXEMPLO

SELECT *
FROM SC9010 C9
INNER JOIN SC6010 C6 ON (C6_FILIAL = C9_FILIAL AND C6_NUM = C9_PEDIDO AND C6_PRODUTO=C9_PRODUTO AND C6.D_E_L_E_T_<>'*')
WHERE C9_PEDIDO = '612216' AND C9_PRODUTO = '05191'
AND C9.D_E_L_E_T_<>'*'
AND C9.D_E_L_E_T_<>'*'

//==============================================================================================================
LEFTJOIN

WHERE B1_DESC // WHERE -> CAMPO  

WHERE B1_DESC LIKE'%TOTVS%' // OQ TEM DENTRO DO CAMPO / %contem 


ORDERBY() // CAMPOS E ORDENA 

GROUPBY // DO GRUPO 

COUNT(*) // CONTAR 

AS QUANT // 

//OPERADORES SQL //
SUM 

AUG 

MIN 
iif(empty(M->A1_GRPTRIB),Alert("Preencher GRPTRIB"),.T.)
MAX 

//-----------------------------------------QUERY----------------------------------------------------
cQuery   // procurar a query 

MEMOWRIT( "C:\TEMP\querysergio.sql", cQuery )  //vai gravar na pasta o que a query retornou


                                          //o alias
                                          //para procurar a 
                                          //query no fonte
                               //query        
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query 



oExec := FWExecStatement():New(cQuery)
oExec:SetString(1,cVend)
cAliasnew:=oExec:OpenAlias()

oExec:OpenAlias(@cAliasnew,'60','60')



crlf + = PARA dar enter na query

GetLastQuery() = Para conseguirmos obter a consulta SQL montada utilizamos a função GetLastQuery(), essa função obtém a última consulta SQL montada entre BeginSQL e EndSQL.

//--------------------------QUEBRA DE LINHA / ENTER STRING ----------------------------

+ Chr(13) + Chr(10) +
//-------------------------- Receber o campo do "cabeçalho"/Ler campo na "linha" ----------------------------

Local cCampo := aScan(aHeader,{|x| AllTrim(x[2]) == 'CAMPO'}) // cabeçalho

aCols[N,cCampo] //Linha 
//-------------------------- EXEMPLO DE SELECAO DE AREA/ORDEM/E PROCURA ----------------------------

dbSelectArea("SC7")
dbSetOrder(1)
dbSeek(xFilial("SC7")+SC7->C7_NUM)

//-------------------------- POSICIONE -------------------------------------
     //Tabela//indice
Posicione("SD2",8,xFilial("SD2")+SC7->C7_FORNECE+SC7->C7_LOJA+,"A2_PIX")

//-----------------------------------------ARRAY------------------------------------------------
   Local aProdGlut := {}
   LOCAL NS := 1 
   local np:=0
   local vUnit:=0 
   Aadd(aProdGlut, aProd[ns]) //aProd array usada no xml da nota
   FOR NS:= 2 TO LEN(aProd)
       vUnit:=(aprod[ns][10]/aprod[ns][9])
       //                        produto igual?             tes igual?                       vunit igual? 
       np:=ascan(aProdGlut, {|x| x[2]==aprod[ns][2] .and. x[27]==aprod[ns][27] .and. ((x[10]/x[9])==vUnit)})
       if np>0
          aProdGlut[np][9] += aProd[ns][9]        // Quantidade
          aProdGlut[np][10]:= aProdGlut[np][9]*vUnit  // Valor total
          aProdGlut[np][21]+= aProd[ns][21]       // Outras despesas
          aProdGlut[np][22]+= aProd[ns][22]       // %Redução da Base de Cálculo
          aProdGlut[np][23]+= aProd[ns][23]       // Cód. Situação Tributária
          aProdGlut[np][31]+= aProd[ns][31]       // PIS
          aProdGlut[np][32]+= aProd[ns][32]       // COFINS
          aProdGlut[np][33]+= aProd[ns][33]       // ICMS
          aProdGlut[np][35]+= aProd[ns][35]       // Total carga tributária Federal
          aProdGlut[np][43]+= aProd[ns][43]       // Valor do FECP.
       else
          aadd(aProdGlut, aProd[ns])  
       endif

//-----------------------------------------CMD------------------------------------------------
	PARA CRIAR ARQUIVO COM PASTAS E DATAS = 
     
	 CD PASTA
     for /r C:\FONTES\diwibom %i in (*.prw) do @echo %~ti %~nxi >> C:\FONTES\diwibom\lista_prw.txt
    
	- TESTAR PORTA TELNET : TELNET LOCALHOST 1234 //1234 É A PORTA	
	 -netstat -a                      - Ver quem esta conectado nas portas
	 -netstat -a -n -o | findstr 8080 - Ver quem esta conectado na porta especifica
     -netstat -a : exibe todas as conexões e as portas TCP e UDP.
     -netstat -e : exibe estatísticas básicas de conexões
     -netstat -n : exibe os números das portas ao invés do nome.
     -netstat -o : exibe o PID (Process ID) que
     -netstat -p protocolo: Mostra as conexões por protocolo.
     -netstat -s : exibe estatísticas por protocolo.
     -netstat -r : exibe a tabela de roteamento interna.
     -netstat -b : exibe o programa associado com a porta (precisa elevar privilégios).
	 
	 
//-----------------------POWER-BI-------------------------------------------------------------
service = On-premises data gateway service 




