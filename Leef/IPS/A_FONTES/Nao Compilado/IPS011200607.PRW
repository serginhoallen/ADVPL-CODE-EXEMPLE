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
Private cPerg    := 'IPS011'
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

Pergunte(cPerg,.t.)

MsAguarde( {|| Imprime() }, "Filtrando", "Selecionando Titulos...")

RETURN

//====================================================================================\\
Static Function Imprime()
//====================================================================================\\
Private aNum     := {}
cCond += ' Se1->e1_vencrea >= Mv_Par01 .and. Se1->e1_vencrea <= Mv_Par02'
lMarca    := .f.
cMarca    := GetMark()
cCadastro := "Emitir carta de Anuência"
aRotina   := {{"Pesquisar  "    ,"AXPESQUI"   ,0,1},;
{"Imprime","u_IPS011a(cMarca)",0,4}}

DbSelectArea( 'SE1' )
DbSetOrder( 1 )

MarkBrow( 'SE1', 'E1_OK',,,, cMarca,'U_MarkAll(cMarca)',,,,'U_Mark(cMarca)' )

DbSelectArea( 'SE1' )
DbClearFilter()

Return

//====================================================================================\\
User Function Ips011a(xMarca)
//====================================================================================\\

Private lResp
Private nOP  




DbSetFilter( {|| &cCond }, cCond )


MarkBRefresh()
DbSelectArea( 'SE1' )
DbSetFilter( {|| &cCond }, cCond )
DbGotop()

lResp := MsgBox("Confirma Impressão da Carta de Anuência ? ","Atencao","YESNO")

If !lResp
	Return
EndIf

Processa( {|| Imprime_Carta(xMarca) }, "Processando", "Imprimindo Carta..." )

DbSelectArea( 'SE1')
DbGotop()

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

Do While !Eof() 
	If SE1->E1_Ok <> xMarca
   		DbSkip()
    Else

	aadd(aNum,{Se1->e1_prefixo,Se1->e1_num, Se1->e1_vencto,Se1->e1_emissao, se1->e1_valor,se1->e1_cliente})
	nOp := ascan(aCliente,Se1->e1_Cliente)
	if nOP = 0
		aadd(aCliente,{Se1->e1_cliente})
	Endif  
   Endif
Dbskip()
Enddo


oFont1 :=     TFont():New("Arial Black"      	  ,09,08,,.F.,,,,,.F.)
oFont2 :=     TFont():New("Arial Black"      	  ,09,10,,.T.,,,,,.F.)
oFont3Bold := TFont():New("Arial Black"		      ,09,16,,.T.,,,,,.F.)
oFont4 := 	  TFont():New("Arial Black"      	  ,09,12,,.F.,,,,,.F.)
oFont5 := 	  TFont():New("Arial Black"      	  ,09,18,,.T.,,,,,.F.)
oFont6 := 	  TFont():New("Arial Black"      	  ,09,14,,.T.,,,,,.F.)
oFont7 := 	  TFont():New("Arial Black"           ,09,10,,.T.,,,,,.F.)
oFont8 := 	  TFont():New("Arial Balck"           ,09,09,,.T.,,,,,.F.)
oFont9 := 	  TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)
oFont10 := 	  TFont():New("Times New Roman"       ,09,10,,.T.,,,,,.F.)
oPrn:=TMSPrinter():New()

oprn:startpage()
cBitMap := 'msmdilogo.bmp'
oPrn:SayBitmap( nlinha, 010, cBitMap,300 ,300, , .T. )
oprn:Say(015,1000,"INDÚSTRIA PETROQUÍMICA DO SUL LTDA"   	,oFont4,100)
oprn:Say(060,1050,"Av. Arno da Silva Feijó,2777"         	,oFont4,100)
oprn:Say(100,1050,"Distrito Industrial . Alvorada .RS"   	,oFont4,100)
oprn:Say(155,1050,"Fone/PABX:(51) 3489-1466 . CEP. 94836-260"   	,oFont4,100)
oprn:Say(215,1050,"Fax:(51) 3489-1397"   	,oFont4,100)   
oprn:Say(215,1800,"ANP n. 3 . CRQ 910-RS"   	,oFont4,100)   
oprn:Say(275,1050,"E-mail:petroquimica@petroquimicasul.com.br"   	,oFont4,100)   
oprn:Say(335,1050,"www.petroquimicasul.com.br"   	,oFont4,100)                                                                

oprn:Say(0590,0050,"A:" ,oFont4,100)
oprn:Say(0620,0050,Alltrim(MV_PAR04) ,oFont4,100)
oprn:Say(0660,0050,Alltrim(MV_PAR05) ,oFont4,100)
oprn:Say(0700,0050,Alltrim(MV_PAR06) ,oFont4,100)

oprn:Say(0700,950,"CARTA DE ANUÊNCIA :"   	,oFont4,100)
oprn:Say(0800,170,"Informamos que a empresa abaixo relacionada, quitou a(s) duplicta(s)discriminada(s)a seguir, motivo que",oFont10,100)
oprn:Say(0850,150,"qual solicitamos a(s) baixa(s) em vossos apontamentos de protesto."   	,oFont10,100)

FOR I:= 1 TO LEN(aCliente)
DbSelectArea("SA1")
DbsetOrder(1)
Dbseek(xFilial("SA1")+ aCliente[I,1])
	oprn:Say(1100+nLinha,100,"Sacado:" + Sa1->a1_Nome,oFont10,100)
	oprn:Say(1150,100,"CNPJ: "+Sa1->a1_CGC,oFont10,100)
    oprn:Say(1200+nlinha,100,Sa1->a1_end  	,oFont10,100)
    oprn:Say(1250,100,sa1->a1_mun + space(50)+sa1->a1_est 	,oFont10,100)
	
Next()


oprn:Say(1400,100,"Livro:",oFont10,100)
oprn:Say(1400,200,alltrim(mv_par07),oFont10,100)
oprn:Say(1400,400,"Instrumento:",oFont10,100)
oprn:Say(1400,600,alltrim(mv_par08),oFont10,100)
oprn:Say(1400,800,"Folha:",oFont10,100)
oprn:Say(1400,900,alltrim(mv_par09),oFont10,100)

oprn:Say(1500,060,"CREDOR" ,oFont4,100)
oprn:Say(1500,300,SM0->M0_NOMECOM ,oFont9,100)

oprn:box(01600,100,1650,1900)
oprn:Say(1600,200   ,"TITULO"  ,oFont4,100)
oprn:Say(1600,600   ,"EMISSAO" ,oFont4,100)
oprn:Say(1600,1000  ,"VENCIMENTO" ,oFont4,100)
oprn:Say(1600,1600   ,"VALOR(R$)" ,oFont4,100)

nLinha:=1650
FOR I:= 1 TO LEN(aNum)
Dtvencto :=Substr(dtos(aNum[I,3]),7,2) +"/" +Substr(dtos(aNum[I,3]),5,2)+"/"+Substr(dtos(aNum[I,3]),1,4)
DtEmis   :=Substr(dtos(aNum[I,4]),7,2) +"/" +Substr(dtos(aNum[I,4]),5,2)+"/"+Substr(dtos(aNum[I,4]),1,4)

oprn:Say(nlinha+50,200,aNum[I,1]+"-"+aNum[I,2] 	,oFont10,100)
nLinha:=nLinha+50
oprn:Say(nlinha,700   ,DtVencto    ,oFont10,100)
oprn:Say(nlinha,1100  ,DtEmis      ,oFont10,100)
oprn:Say(nlinha,1600   ,Transform(aNum[I,5],"@E 999,999,999.99")   ,oFont10,100)

Next()



oprn:Say(2300,400   ,"Sendo o que tinhamos para o momento, subscrevemos-nos " ,oFont10,100)
oprn:Say(2350,400   ,"Atenciosamente" ,oFont10,100)
                                      
oprn:Say(2500,1000   ,"Curthans Buhr" ,oFont4,100)
oprn:Say(2550,1000   ,"Administrador" ,oFont10,100)



oprn:endpage()
oprn:PREVIEW()
//oprn:setup()  //IMPRIME
//oPrn:Print()
oprn:end()
//Ms_Flush()


Return


