#include "rwmake.ch"
#INCLUDE "MSOLE.CH"


User Function IPS011()

/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Funcao    |IPS011    | Autor | Paola              | Data |  03/06/20072 ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Programa tem como objetivo efetuar a de imprimir            ||
||           | carta de anuencia.                                          ||
||-----------+-------------------------------------------------------------||
|| Parametros| Nenhum                                                      ||
||-----------+-------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       | Especifico IPS                                              ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

Private aArea    := GetArea()
Private aAreaSE1 := SE1->(GetArea())
Private aAreaSA1 := SA1->(GetArea())
Private cPerg    := PADR('IPS011',10)
Private cCond    := ''
Private aPerg    := {}
Private aPerg2   := {}
Private lMarca
Private cMarca
Private cCadastro
Private aRotina
Private cVenNome
Private cCliNome
Private cVende
Private nValor
Private nTotal
Private aNum     := {}
// Perguntas 1
//..             Grupo    Ordem    Perguntas  Variavel  Tipo Tam Dec  Variavel  GSC   F3    Def01 Def02 Def03 Def04 Def05

aAdd( aPerg , { "01", "Vencto de:              "   , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"   ", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "02", "Vencto Ate:             "   , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"   ", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "03", "Imprime Carta Anuência? "   , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C" ,"   ", "Sim","Nao"," ","   ","    "} )
aAdd( aPerg , { "04", "Informe Cartorio   ?    "   , "mv_ch4", "C",  50, 0 ,"MV_PAR04","C" ,"   ", "",""," ","   ","    "} )
aAdd( aPerg , { "05", "Municipio do Cartorio?  "   , "mv_ch5", "C",  50, 0 ,"MV_PAR05","C" ,"   ", "",""," ","   ","    "} )
aAdd( aPerg , { "06", "Estado do Cartorio   ?  "   , "mv_ch6", "C",  50, 0 ,"MV_PAR06","C" ,"   ", "",""," ","   ","    "} )
aAdd( aPerg , { "07", "Livro                ?  "   , "mv_ch7", "C",  50, 0 ,"MV_PAR07","C" ,"   ", "",""," ","   ","    "} )
aAdd( aPerg , { "08", "Instrumento          ?  "   , "mv_ch8", "C",  50, 0 ,"MV_PAR08","C" ,"   ", "",""," ","   ","    "} )
aAdd( aPerg , { "09", "Folha                ?  "   , "mv_ch9", "C",  50, 0 ,"MV_PAR09","C" ,"   ", "",""," ","   ","    "} )


/*
DbSelectArea("SX1"); DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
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
*/
Pergunte(cPerg,.t.)

MsAguarde( {|| Imprime() }, "Filtrando", "Selecionando Titulos...")

RETURN

//====================================================================================\\
Static Function Imprime()
//====================================================================================\\
Private aNum     := {}
cCond += " Se1->e1_vencrea >= Mv_Par01 .and. Se1->e1_vencrea <= Mv_Par02"
lMarca    := .f.
cMarca    := GetMark()
cCadastro := "Emitir carta de Anuência"
aRotina   := {{"Pesquisar  "    ,"AXPESQUI"   ,0,1},;
{"Imprime","U_IPS011a(cMarca)",0,4}}

DbSelectArea( 'SE1' )
DbSetOrder( 1 )

MarkBrow( 'SE1', 'E1_OK',,,, cMarca,'U_IPS012(cMarca)',,,,'U_Mark(cMarca)' )
 

//DbSelectArea( 'SE1' )
//DbClearFilter()

Return

//====================================================================================\\
User Function Ips011a(xMarca)
//====================================================================================\\

Private lResp
Private nOP  
DbSetFilter( {|| &cCond }, cCond )
MarkBRefresh()
//DbSelectArea( 'SE1' )
//DbSetFilter( {|| &cCond }, cCond )
//DbGotop()

lResp := MsgBox("Confirma Impressão da Carta de Anuência ? ","Atencao","YESNO")

If !lResp
	Return
EndIf

Processa( {|| Imprime_Carta(xMarca) }, "Processando", "Imprimindo Carta..." )

//DbSelectArea( 'SE1')
//DbGotop()

Return


//====================================================================================\\
Static Function Imprime_Carta(xMarca)
//====================================================================================\\
Private aNum     := {}
Private aCliente := {}
Private nLinha        := 0 // Contador
Private oDlg		    := NIL
Private nX			:= 0
Private cAcessaSE1    := &( " { || " + ChkRH( "IPS011" , "SE1" , "1" ) + " } " )
Private aCampos		:= {}
Private nData
PRIVATE aMeses := {"Janeiro","Fevereiro","Março","Abril","Maio","Junho","Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}


//modificado por Alessandro Minussi em 04/03/2010  
//DbSelectArea( 'SE1' )
//DbGotop()
//alert(xMarca)
Do While !Eof() 
   // alert(SE1->E1_Ok)
	If SE1->E1_Ok <> xMarca
   		DbSkip()
   	Else

		aadd(aNum,{Se1->e1_prefixo,Se1->e1_num, Se1->e1_vencto,Se1->e1_emissao, se1->e1_valor,se1->e1_cliente,se1->e1_parcela})
		nOp := ascan(aCliente,Se1->e1_Cliente)
		
		If nOP = 0
			aadd(aCliente,{Se1->e1_cliente})
		Endif  
		
   	Endif
	
	Dbskip()
Enddo


oFont1 :=     TFont():New("Arial Black"      	  ,09,08,,.F.,,,,,.F.)
oFont2 :=     TFont():New("Arial Black"      	  ,09,08,,.f.,,,,,.F.)
oFont3Bold := TFont():New("Arial Black"		      ,09,16,,.T.,,,,,.F.)
oFont4 := 	  TFont():New("Arial Black"      	  ,09,12,,.T.,,,,,.F.)
oFont5 := 	  TFont():New("Arial Black"      	  ,09,12,,.f.,,,,,.F.)
oFont6 := 	  TFont():New("Arial Black"      	  ,09,14,,.T.,,,,,.F.)
oFont7 := 	  TFont():New("Arial Black"           ,09,10,,.T.,,,,,.F.)
oFont8 := 	  TFont():New("Arial Balck"           ,09,09,,.T.,,,,,.F.)
oFont9 := 	  TFont():New("Times New Roman"       ,09,08,,.T.,,,,,.F.)
oFont10 := 	  TFont():New("Times New Roman"       ,09,10,,.F.,,,,,.F.)
oPrn:=TMSPrinter():New()

oprn:startpage()
cBitMap := 'msmdilogo.bmp'
oPrn:SayBitmap( nlinha, 010, cBitMap,300 ,300, , .T. )
oprn:Say(0050,1050,"INDÚSTRIA PETROQUÍMICA DO SUL LTDA."   	,oFont2,100)
oprn:Say(0100,1050,"Av.Arno da Silva Feijó, 2777- Distrito Industrial- Alvorada-RS- Br",oFont1,100)
oprn:Say(0150,1050,"Caixa Postal 69- CEP 94834-500-Fone PABX(51)3201-6050 - Fax- (51)3201-6100",oFont1,100)
oprn:Say(0200,1050,"www.ips.ind.br",oFont1,100)

oprn:Say (0450,1500,"Alvorada, " + Str(Day(dDataBase),2) + " de " + aMeses[Month(dDataBase)] + " de " +  Str(Year(dDataBase),4),oFont2,100)


oprn:Say(0590,0050,"A" ,oFont4,100)
oprn:Say(0640,0050,Alltrim(MV_PAR04) ,oFont2,100)
oprn:Say(0680,0050,Alltrim(MV_PAR05) ,oFont2,100)
oprn:Say(0710,0050,Alltrim(MV_PAR06) ,oFont2,100)


oprn:Say(0800,950,"CARTA DE ANUÊNCIA"   	,oFont4,100)
oprn:Say(0900,150,"INFORMANOS QUE A EMPRESA ABAIXO RELACIONADA, QUITOU A(S)DUPLICATA(s) DISCRIMINADAS(s) A SEGUIR, MOTIVO PELA",oFont10,100)
oprn:Say(0950,140,"QUAL SOLICITAMOS A(s) BAIXA(s) EM VOSSOS APONTAMENTOS DE PROTESTO(s)."   	,oFont10,100)

FOR I:= 1 TO LEN(aCliente)
DbSelectArea("SA1")
DbsetOrder(1)
Dbseek(xFilial("SA1")+ aCliente[I,1])
	oprn:Say(1100,100,"SACADO:",oFont4,100)
    oprn:Say(1100,400, Sa1->a1_nome 	,oFont10,100)
	oprn:Say(1150,100,"CNPJ: ",oFont4,100)
    oprn:Say(1150,400,sa1->a1_cgc 	,oFont10,100)
    oprn:Say(1200,100,"END.: ",oFont4,100)
    oprn:Say(1200,400,Sa1->a1_end  	,oFont10,100)
    oprn:Say(1250,100,"Municipio: ",oFont4,100)
    oprn:Say(1250,400,sa1->a1_mun + space(50)+sa1->a1_est 	,oFont10,100)
	
Next()


oprn:Say(1350,100,"Livro N.",oFont4,100)
oprn:Say(1350,350,Alltrim(MV_PAR07),oFont10,100)
oprn:Say(1350,500,"Instrumento N.",oFont4,100)
oprn:Say(1350,900,ALLTRIM(MV_PAR08),oFont10,100)
oprn:Say(1350,1050,"Folha N.",oFont4,100)
oprn:Say(1350,1300,ALLTRIM(MV_PAR09),oFont10,100)

oprn:Say(1500,060,"CREDOR:" ,oFont4,100)
oprn:Say(1500,300,SM0->M0_NOMECOM ,oFont10,100)

oprn:box(01600,100,1650,1900)
oprn:Say(1600,200   ,"TITULO"  ,oFont4,100)
oprn:Say(1600,600   ,"EMISSAO" ,oFont4,100)
oprn:Say(1600,1000  ,"VENCIMENTO" ,oFont4,100)
oprn:Say(1600,1600   ,"VALOR(R$)" ,oFont4,100)

nLinha:=1600

FOR I:= 1 TO LEN(aNum)

	DtEmis  :=Substr(dtos(aNum[I,4]),7,2) +"/" +Substr(dtos(aNum[I,4]),5,2)+"/"+Substr(dtos(aNum[I,4]),1,4)
	Dtvencto:=Substr(dtos(aNum[I,3]),7,2) +"/" +Substr(dtos(aNum[I,3]),5,2)+"/"+Substr(dtos(aNum[I,3]),1,4)
	
	oprn:Say(nlinha+50,200,aNum[I,1]+"-"+aNum[I,2]+"-"+aNum[I,7] 	,oFont10,100)
	nLinha:=nLinha+50
	oprn:Say(nlinha,650   ,DtEmis    ,oFont10,100)
	oprn:Say(nlinha,1100  ,DtVencto      ,oFont10,100)
	oprn:Say(nlinha,1600   ,Transform(aNum[I,5],"@E 999,999,999.99")   ,oFont10,100)
	
Next()



oprn:Say(2500,200   ,"SENDO O QUE TINHAMOS PARA O MOMENTO, SUBSCREVEMO-NOS" ,oFont10,100)
oprn:Say(2550,200   ,"ATENCIOSAMENTE," ,oFont10,100)
                                      
oprn:Say(2700,900   ,"Curthans Buhr" ,oFont4,100)
oprn:Say(2750,900   ,"Administrador" ,oFont4,100)



oprn:endpage()
oprn:PREVIEW()
//oprn:setup()  //IMPRIME
//oPrn:Print()
oprn:end()
//Ms_Flush()


Return


