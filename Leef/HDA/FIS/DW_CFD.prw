#include "rwmake.ch"

User Function DW_CFD()


Local   aCores     := {}
Private cCadastro := "Histórico de Preços e Compra p/ FCI"
Private aRotina := 	{{ "Pesquisar"  ,"AxPesqui",0 , 1},;  //"Pesquisar"
{ "Visualizar"  ,"AxVisual", 0 , 2},;  //"Visualizar"
{ "Incluir"     ,"AxInclui", 0 , 3},;  //"Incluir"
{ "Alterar"     ,"AxAltera", 0 , 4},;  //"Alterar"
{ "Excluir"     ,"AxDeleta", 0 , 5},;  //Excluir"z
{ "Gera FCI"    ,"U_GeraFCI()", 0 , 3},;  //"Gera FIC"
{ "Importa FCI" ,"U_ImpFCI()", 0 , 4},;  //"Importa FIC"
{ "Atu. Prod "  ,"U_AtuProd()", 0 , 4},;  //Atualiza origem dos produtos relacionados na lista do CFD , 3, 8 ,5
{ "Legenda"     ,"U_legCFD()",0,6}   }


Aadd(aCores,{"!Empty(CFD_FCICOD)","ENABLE"})
Aadd(aCores,{"Empty(CFD_FCICOD)","DISABLE"})

mBrowse(6, 1,22,75,"CFD",,,,,,aCores)
U_HDPFIS01()
Return


User function legCFD()
//Configurando a legenda
aCorDesc := {   {"ENABLE","FCI Validado."} ,;
{"DISABLE","FCI Não preenchido."} }

BrwLegenda( "Legenda", "Status FCI", aCorDesc )
Return



User function GeraFCI()

Local nOpcao    := 0
Local cCadastro := OemtoAnsi("Gera FCI")
Local aSays     := {}
Local aButtons  := {}

cPerg   := padr("DW_GERAFCI",len(SX1->X1_GRUPO)," ")


_ValidPerg()          // Cria/Atualiza as perguntas e o help dos parametros
pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Através deste programa o sistema irá gerar arquivo texto com relação "))
AADD(aSays,OemToAnsi(" de produtos para envio e geraçaõ da Ficha de Conteúdo de Importação."))

AADD(aButtons, {1, .T., {|o| nOpcao:= 1,(nOpcao:= 1, nOpcao:=1, o:oWnd:End())}})
AADD(aButtons, {5, .T., {|o| pergunte(cPerg,.T.)}})
AADD(aButtons, {2, .T., {|o| o:oWnd:End()}})

// monta tela mostrando o conteudo do aSays e com as opções de botões do aButtons
FormBatch(cCadastro, aSays, aButtons, , 220, 500)

If nOpcao == 1
	Processa({|lEnd| GerarArq (), "Gerando FCI..."})
Endif
	

Return

Static Function GerarArq()

Local _cArquivo := mv_par01
Local _cFim := CHR(13)+CHR(10)
Local _cArq := AllTrim(mv_par03)
Local _caminho:=(AllTrim(_cArq +_cArquivo))

If File(_caminho)
	if !MsgYesNO("Arquivo já existe,  deseja sobrescrever ?", "Arquivo")
		Return
	Endif
Endif

_nHdl    := 0
_sArqLog := (_caminho)
_nHdl = fCreate(_sArqLog)

/*Select ZB_COD, ZB_MEDVEN, ZB_MEDCOM, ZB_PERCIMP, ZB_FCICOD,  ZB_DTVALID, B1_COD, B1_POSIPI, B1_DESC, B1_UM
from SZB010 , SB1010
where ZB_FILIAL = '00'
and B1_COD = ZB_COD
and ZB_DATAFIN = '20130331'
and ZB_FCICOD = ' '
and ZB_PERCIMP > 0
and SZB010.D_E_L_E_T_ = ' '
and SB1010.D_E_L_E_T_ = ' '
Order by ZB_COD*/

_dData   := DTOS(mv_par02)
_cMesAno := substr(_dData,5,2)+substr(_dData,1,4)


_cQuery := "Select CFD_COD COD, CFD_VSAIIE SAI, CFD_VPARIM COM, CFD_CONIMP PERC, CFD_FCICOD FCI, B1_COD, B1_POSIPI, B1_DESC, B1_UM "
_cQuery += " from " + RetSqlName("CFD") + " , " + RetSqlName("SB1")
_cQuery += " where CFD_FILIAL = '"+xFilial("CFD") + "'  "
_CQuery += " and B1_FILIAL  = '"+xFilial("SB1") + "'  "
_CQuery += " and B1_COD  = CFD_COD "
_cQuery += " and CFD_DTATU  = '"+DTOS(mv_par02)+ "'  "
_cQuery += " and CFD_FCICOD = ' ' "
_cQuery += " and CFD_CONIMP > 0 "
_cQuery += " and " +RetSqlName("CFD")+ ".D_E_L_E_T_ = ' ' "
_cQuery += " and " +RetSqlName("SB1")+ ".D_E_L_E_T_ = ' ' "
_cQuery += " Order by CFD_COD"
memowrit("C:\temp\fci.sql",_cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), "TRB",.F.,.F.)

DbSelectArea("TRB")
DbGotop()

/*                                                                                                ¶
0000|01707980000120|EMPRESA |1.0
0001|Texto em caracteres UTF-8: (dígrafo BR)'ção',(dígrafo espanhol-enhe)'ñ',(trema)'Ü',(ordinais)'ªº',(ligamento s+z alemão)'ß'.
0010|01707980000120|KAE COMPONENTES PLASTICOS DO BRASIL LTDA |0290303982|R DALTON LAHN DOS REIS|95112090|CAXIAS DO SUL|RS
0990|4
5001
5020|FUSIVEL|85361000|12345||MI|9123,45|4567,89|50,07
5990|3
9001
9900|0000|1
9900|0010|1
9900|5020|1
9990|5
9999|13
*/

_cLin := "0000|"+Alltrim(SM0->M0_CGC)+"|"+Alltrim(SM0->M0_NOMECOM)+"|1.0" + _cFim
_cLin += "0001|Texto em caracteres UTF-8: (dígrafo BR)'ção',(dígrafo espanhol-enhe)'ñ',(trema)'Ü',(ordinais)'ªº',(ligamento s+z alemão)'ß'."+_cFim
_cLin += "0010|"+Alltrim(SM0->M0_CGC)+"|"+Alltrim(SM0->M0_NOMECOM)+"|"+Alltrim(SM0->M0_INSC)+;
"|"+Alltrim(SM0->M0_ENDCOB)+"|"+Alltrim(SM0->M0_CEPCOB)+"|"+Alltrim(SM0->M0_CIDCOB)+"|"+Alltrim(SM0->M0_ESTCOB) + _cFim
_cLin += "0990|4" + _cFim
_cLin += "5001" + _cFim

_cLin := EncodeUTF8(_cLin)
//Grava no arquivo
fwrite(_nHdl,_cLin,Len(_cLin))

_nCount := 0
While TRB->(!Eof())
	
	_nCount ++
	_cLin := "5020"
	_cLin += "|"
	_cLin += Alltrim(TRB->B1_DESC)
	_cLin += "|"
	_cLin += Alltrim(TRB->B1_POSIPI)
	_cLin += "|"
	_cLin += Alltrim(TRB->COD)
	_cLin += "||"
	//_cLin += IIF(Alltrim(TRB->B1_UM)=="PC","unid", IIF(Alltrim(TRB->B1_UM)=='UN',"unid", "pç"))//20151020 estava todos com PÇ
	_cLin += "unid"
	_cLin += "|"
	
	_nVen  := TRB->SAI
	_Com   := TRB->COM
	_nPerc := TRB->PERC
	
	if _nPerc > 99 // não aceita > que sem
		_nVen := _Com
		_nPerc := 100
	Endif
	
	
	_cLin += Alltrim(Transform(_nVen, "@E 9999999.99"))
	_cLin += "|"
	_cLin += Alltrim(Transform(_Com, "@E 9999999.99"))
	_cLin += "|"
	_cLin += Alltrim(Transform(_nPerc, "@E 9999999.99"))+ _cFim
	_cLin := EncodeUTF8(_cLin)
	
	fwrite(_nHdl,_cLin,Len(_cLin))
	
	TRB->(DbSkip())
	
	
Enddo
TRB->(DbCloseArea())

_cLin := "5990|" + alltrim(str(_nCount+2)) + _cFim
_cLin += "9001"  + _cFim
_cLin += "9900|0000|1" + _cFim
_cLin += "9900|0010|1" + _cFim
_cLin += "9900|5020|"  + alltrim(str(_nCount)) + _cFim
_cLin += "9990|5" + _cFim
_cLin += "9999|"+ alltrim(str(_nCount + 12 )) + _cFim

_cLin := EncodeUTF8(_cLin)
fwrite(_nHdl,_cLin,Len(_cLin))


fClose(_nHdl)
MsgInfo("Geração do arquivo finalizada!")
Return



User Function ImpFCI()

Local nOpcao    := 0
Local cCadastro := OemtoAnsi("Gera FCI")
Local aSays     := {}
Local aButtons  := {}
cPerg   := padr("DW_GERAFCI",len(SX1->X1_GRUPO)," ")

_ValidPerg()          // Cria/Atualiza as perguntas e o help dos parametros
pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi("Através deste programa o sistema irá importar para o registro do     "))
AADD(aSays,OemToAnsi(" do produto e data o Codigo de FCI retornado pelo sistema Web.       "))

AADD(aButtons, {1, .T., {|o| nOpcao:= 1,(nOpcao:= 1, nOpcao:=1, o:oWnd:End())}})
AADD(aButtons, {5, .T., {|o| pergunte(cPerg,.T.)}})
AADD(aButtons, {2, .T., {|o| o:oWnd:End()}})

// monta tela mostrando o conteudo do aSays e com as opções de botões do aButtons
FormBatch(cCadastro, aSays, aButtons, , 220, 500)

If nOpcao == 1
	Processa({|lEnd| ImpArq (), "Importando código FCI..."})
Endif


Return

Static Function ImpArq()


/*
5 HASH_HASH CODE Hash Code do arquivo 5 C 47 - S
6 DT_RECEPCAO_ARQUIVO Data em que o arquivo foiaceito6 D 20 - S
7 COD_RECEPCAO_ARQUIVO Código de recepção do 7 C 36 - S
8 DT_VALIDACAO_ARQUIVO Data que o arquivo foi validado 8 D 20 - S
9 IN_VALIDACAO_ARQUIVO Indicador de validação do arquivo

0000|01707980000120|EMPRESA|1.0|C3-21-49-8D-29-C3-53-4A-F4-8F-63-24-9D-A4-98-20|29/04/2013 11:02:16|0001067|29/04/2013 11:02:16|10

10 CODIGO_FCI Código da Ficha de Conteúdo de Importação – FCI 10 C 36 - S
11 IN_VALIDACAO_FICHA Indicador de validação da ficha - C 20 - S

5020|FUSIVEL TERMICO 10A - 240GRA|85361000|600050025||99|9123,45|4567,89|50,07|b3b76348-1699-4774-82e4-9e121d45b548|300
*/

Local _cArquivo := mv_par01
Local _cFim := CHR(13)+CHR(10)
Local _cHashArq := ""
Local _dDtRece  := ""
Local _cCodFic  := ""
Local _cDtValid := ""
Local _cData1   := ""
Local _cData2   := ""
Local _cArq := AllTrim(mv_par03)
Local _caminho:=(AllTrim(_cArq +_cArquivo))


If File(alltrim(_caminho))
	//If File(AllTrim(_cArq +_cArquivo))
	
	FT_FUse(_caminho) // Abre o arquivo
	FT_FGOTOP() //Vai para o inicio do arquivo
	
	_cLinha := FT_FReadln()//carrega uma linha
	FT_FSkip()
	_aTmp := STRTOKARR(_cLinha, '|')
	
	_cHashArq := _aTmp[5]
	_dDtRece  := _aTmp[6]
	_cCodFic  := _aTmp[7]
	_cDtValid := _aTmp[8]
	_cData1   := DTOS(mv_par02)
	_cData1   := substr(_cData1,5,2)+substr(_cData1,1,4)
	_cData2   := MonthSum(mv_par02, 1)
	_cData2   := DTOS(_cData2)
	_cData2   := substr(_cData2,5,2)+substr(_cData2,1,4)
	
	
	//carrega itens
	While !FT_FEof() //enquanto não acabar o arquivo
		
		
		_cLinha := FT_FReadln()//carrega uma linha
		_aTmp := STRTOKARR(_cLinha, '|')
		If _aTmp[1] == '5020'
			
			DbSelectArea("CFD")
			DbSetORder(2)
			If DbSeek(xFilial("CFD")+  padr(_aTmp[4],TamSx3("B1_COD")[1]," ") + _cData2+_cData1)
				
				If Empty(CFD->CFD_FCICOD) .and. len(_aTmp) >= 10 // daí grava
					
					Reclock("CFD",.F.)
					CFD->CFD_FCICOD  := Upper(_aTmp[len(_aTmp)-1])
					MsUnlock()
					
				Endif
				
			Endif
			
		Endif
		
		FT_FSkip()
		
	Enddo
	
	FT_FUse() // Fecha o arquivo
	
	U_AtuProd()
	MsgInfo("Importação finalizada!")
Else
	MsgAlert("Arquivo não encontrando!")
Endif

Return


User Function AtuProd()

Processa({|lEnd| DW_ORIPRO(), "Atualizando Origem dos Produtos..."})

Return


Static function DW_ORIPRO()


/*  select * from CFD010 CFD
where CFD_FILIAL = '00'
AND CFD_DTATU = (Select MAX(CFD_DTATU) from CFD010 CF
where CF.CFD_FILIAL = CFD.CFD_FILIAL
and CF.CFD_COD = CFD.CFD_COD and CF.D_E_L_E_T_ = ' '
and CF.CFD_FCICOD <>  ' ')
AND CFD.D_E_L_E_T_ = ' ' */

/*cQuery2  := "UPDATE " + RetSQLName("SB1") + " SET B1_ORIGEM = 5 WHERE B1_TIPO IN ('PA') AND B1_FILIAL = '"+xFilial("SB1")+"'"

TcSqlExec(cQuery2)*/
                       
cQuery := "select * from " + RetSqlName("CFD") + " CFD "
cQuery += " where CFD_FILIAL = '"+xFilial("CFD")+"' "
cQuery += " AND CFD_DTATU = (Select MAX(CFD_DTATU) from " + RetSqlName("CFD") + " CF "
cQuery += " where CF.CFD_FILIAL = CFD.CFD_FILIAL "
cQuery += " and CF.CFD_COD = CFD.CFD_COD and CF.D_E_L_E_T_ = ' ' "
cQuery += " and CF.CFD_FCICOD <>  ' ') "
cQuery += " AND CFD.D_E_L_E_T_ = ' ' "

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), "TRB",.F.,.F.)

DbSelectArea("TRB")
DbGotop()

While TRB->(!Eof())

	/*
	//LIMPANDO OS REGISTROS ANTES DE ATUALIZAR A ORIGEM 
	// SOMENTE PARA PU E PA
	dbSelectArea("SB1")
	SB1->( DBGOTOP())
	WHILE !SB1->( EOF() ) .AND. SB1->B1_TIPO == 'PU' .AND. SB1->B1_MSBLQL == '2'
		
		RecLock("SB1",.F.)
			SB1->B1_ORIGEM := '0'		
		MsUnlock() 
		
		SB1->( DBSKIP() )
	END
	DBCLOSEAREA("SB1")
	ALERT("PU ok")
	dbSelectArea("SB1")
	SB1->(DBGOTOP())
	WHILE !SB1->( EOF() ) .AND.  SB1->B1_TIPO == 'PA' .AND. SB1->B1_MSBLQL == '2'
		
		RecLock("SB1",.F.)
			SB1->B1_ORIGEM := '0'		
		MsUnlock() 
		
		SB1->( DBSKIP() )
	END
	DBCLOSEAREA("SB1")
	ALERT("PA ok")
	
	
			
	
	
	
	
	*/
	
	//Pesquisa o produto para limpar o campo de CI, pois é compra nacional
	dbSelectArea("SB1")
	DbSetOrder(1)
	If DbSeek(xFilial("SB1")+TRB->CFD_COD,.F.)
		
		RecLock("SB1",.F.)
		If TRB->CFD_CONIMP < 40
			SB1->B1_ORIGEM := '5'
		Elseif TRB->CFD_CONIMP >= 40 .and. TRB->CFD_CONIMP < 70
			SB1->B1_ORIGEM := '3'		                                                       
		Else
			SB1->B1_ORIGEM := '8'		                                                       		
		Endif
		
		MsUnlock()              
		
	endif
	
	TRB->(DbSkip())
	
	
Enddo
TRB->(DbCloseArea())


Return



Static Function _ValidPerg ()

local _aRegsPerg := {}

//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes Help
aadd (_aRegsPerg, {01, "Arquivo               ?       ", "C", 50,  0,  "",   "", {},    "Nome do arquivo"})
aadd (_aRegsPerg, {02, "Data Calculo FCI      ?       ", "D", 8 ,  0,  "",   "", {},    "Data do registro a ser utilizado"})
aadd (_aRegsPerg, {03, "Local                 ?       ", "C", 50,  0,  "",   "", {},    "Local do Arquivo"})

U_ValPerg2 (cPerg, _aRegsPerg)
Return
