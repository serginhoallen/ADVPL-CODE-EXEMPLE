#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED900    º Autor ³ IVAN               º Data ³  14/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa fará a importação de um orçamento.           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED900


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private oLeTxt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de processamento.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cArq1     := space(30)
cArq2     := space(30)
cArq1     := "atual.txt"
cArq2     := "anterior.txt"
aAtual    := {}
aAnt      := {}
aCons     := {}
aCab      := {}
aItens    := {}
aItensOrc := {}    
nItem     := 0
@ 200,1 TO 380,400 DIALOG oLeTxt TITLE OemToAnsi("Leitura de Arquivo Texto")
@ 02,10 TO 080,390
@ 10,018 Say " Este programa ira ler o conteudo dos arquivos textos, conforme"
@ 18,018 Say " os parametros definidos pelo usuario, com os registros dos arquivos"
@ 26,018 Say " SCK E SCJ                                                         "
@ 40,018 Say "Arquivo Atual: "
@ 40,060 GET cArq1
@ 60,018 Say "Arquivo Anterior: "
@ 60,060 GET cArq2
@ 80,128 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 80,158 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)

Activate Dialog oLeTxt Centered

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OKLETXT  º Autor ³ AP6 IDE            º Data ³  14/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao chamada pelo botao OK na tela inicial de processamenº±±
±±º          ³ to. Executa a leitura do arquivo texto.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function OkLeTxt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura do arquivo texto                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cArq1   := "\ORCAMENTO\"+cArq1
if !empty(cArq2)
   cArq2   := "\ORCAMENTO\"+cArq2
end if
Private nHdl    := fOpen(cArq1)
Private nHdl2   := fOpen(cArq2)

Private cEOL    := "CHR(13)+CHR(10)"
If Empty(cEOL)
    cEOL := CHR(13)+CHR(10)
Else
    cEOL := Trim(cEOL)
    cEOL := &cEOL
Endif

If nHdl == -1
    MsgAlert("O arquivo de nome "+cArq1+" nao pode ser aberto! Verifique os parametros.","Atencao!")
    Return
Endif

/*If nHdl2 == -1
    MsgAlert("O arquivo de nome "+cArq2+" nao pode ser aberto! Verifique os parametros.","Atencao!")
    Return
Endif*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a regua de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Processa({|| RunCont() },"Processando...")
Return


Static Function RunCont

Local nTamFile, nTamFile2, nTamLin, nBtLidos, nTamLin2, nBtLidos2, j,i
Public cBuffer, nItem

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º Lay-Out do arquivo Texto gerado:                                º
//ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹
//ºCampo           ³ Inicio ³ Tamanho                               º
//ÇÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¶
//º ??_FILIAL     ³ 01     ³ 02                                    º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

nTamFile  := fSeek(nHdl,0,2)
nTamFile2 := fSeek(nHdl2,0,2)
fSeek(nHdl,0,0)
fSeek(nHdl2,0,0)
nTamLin   := 163+Len(cEOL)
cBuffer   := Space(nTamLin) // Variavel para criacao da linha do registro para leitura

//Buscando Informações do Cliente e definindo informações do cabeçalho

cCli     := '27183 '
cLoja    := '01'
cNumOrc  := space(06)
DbSelectArea("SA1")
DbSeek(xFilial("SA1")+cCli+cLoja,.T.)


if empty(cArq2)  //caso não exista arquivo anterior.
   ProcRegua(nTamFile) // Numero de registros a processar
   nBtLidos  := fRead(nHdl,@cBuffer,nTamLin) // Leitura da primeira linha do arquivo texto
   While nBtLidos >= nTamLin .or. nBtLidos = 163
      IncProc("Bytes Processados Arquivo Atual: " + strzero(nBtLidos,6) + "/" + strzero(nTamFile,6))
      //Informações dos itens do Orçamento          
	  cNumOrc := ExecBlock("VED902")
      //ConfirmSx8("SCJ")     
      Monta_Cabec(Substr(cBuffer,63,8))
      Monta_Itens(Substr(cBuffer,1,12),Substr(cBuffer,126,15),Substr(cBuffer,63,8))
      _Mata415()
      nBtLidos := fRead(nHdl,@cBuffer,nTamLin) // Leitura da proxima linha do arquivo texto     
   EndDo
 else // quando existir anterior.txt
   //Alimentando atual.txt/anterior.txt em um Array
   //Carregando dados do arquivo atual.txt
   ProcRegua(nTamFile) // Numero de registros a processar
   nBtLidos  := fRead(nHdl,@cBuffer,nTamLin) // Leitura da primeira linha do arquivo texto
   While nBtLidos >= nTamLin .or. nBtLidos = 163
      IncProc("Bytes Processados Arquivo Atual: " + strzero(nBtLidos,6) + "/" + strzero(nTamFile,6))
      aAdd(aAtual,{Substr(cBuffer,1,12),Substr(cBuffer,63,8),Substr(cBuffer,156,8),Substr(cBuffer,126,15),Substr(cBuffer,141,15),Substr(cBuffer,48,10),Substr(cBuffer,58,5)})
      nBtLidos := fRead(nHdl,@cBuffer,nTamLin) // Leitura da proxima linha do arquivo texto     
   EndDo   
   //fim atual.txt
   
   //Carregando dados do arquivo anterior.txt
   ProcRegua(nTamFile2) // Numero de registros a processar
   nBtLidos  := fRead(nHdl2,@cBuffer,nTamLin) // Leitura da primeira linha do arquivo texto
   While nBtLidos >= nTamLin .or. nBtLidos = 163
      IncProc("Bytes Processados Arquivo Anterior: " + strzero(nBtLidos,6) + "/" + strzero(nTamFile2,6))
      aAdd(aAnt,{Substr(cBuffer,1,12),Substr(cBuffer,63,8),Substr(cBuffer,156,8),Substr(cBuffer,126,15),Substr(cBuffer,141,15),Substr(cBuffer,48,10),Substr(cBuffer,58,5)})
      nBtLidos := fRead(nHdl2,@cBuffer,nTamLin) // Leitura da proxima linha do arquivo texto     
   EndDo   
   //fim anterior.txt
   ProcRegua(len(aAnt))   
   //Verificando itens excluídos
   For i:=1 to len(aAnt)                                   
        IncProc("Verificando itens excluídos. Posicao: " + strzero(i,3))
		cAnt := aAnt[i][1]+aAnt[i][6]+aAnt[i][7]+aAnt[i][2]
		lAchou := .F.
		For j:=1 to len(aAtual)
		   cAtual := aAtual[j][1]+aAtual[j][6]+aAtual[j][7]+aAtual[j][3]		   			   
		   if cAnt = cAtual
		      lAchou := .T.
		      j:= len(aAtual)
		   end if
		Next j
		if !lAchou
		   aAdd(aCons,{aAnt[i][1],aAnt[i][2],aAnt[i][3],aAnt[i][4],aAnt[i][5],aAnt[i][6],aAnt[i][7],"Excluido"})
		end if
   Next i
   
   //Verificando alterações e novos registros no atual.txt
   ProcRegua(len(aAtual))
   For i:=1 to len(aAtual)
	   IncProc("Processando arquivo Atual. Posicao: " + strzero(i,3))
	   if aAtual[i][2] <> aAtual[i][3]	.and. aAtual[i][3] <> "00000000" 
	     aAdd(aCons,{aAtual[i][1],aAtual[i][2],aAtual[i][3],aAtual[i][4],aAtual[i][5],aAtual[i][6],aAtual[i][7],"Entrega Alterada"})
	   end if
	   
	   if aAtual[i][4] <> aAtual[i][5] .and. aAtual[i][5] <> "000000000000000"	       
	     aAdd(aCons,{aAtual[i][1],aAtual[i][2],aAtual[i][3],aAtual[i][4],aAtual[i][5],aAtual[i][6],aAtual[i][7],"Qtde Alterada"})
	   end if	   
	   
	   if (aAtual[i][2] = aAtual[i][3] .and. aAtual[i][4] = aAtual[i][5]) .or. (aAtual[i][3] = "00000000" .and. aAtual[i][5] = "000000000000000")
		 cAtual := aAtual[i][1]+aAtual[i][6]+aAtual[i][7]+aAtual[i][3]
		 lAchou := .F.
		 For j:=1 to len(aAnt)
		   cAnt := aAnt[j][1]+aAnt[j][6]+aAnt[j][7]+aAnt[j][2]		   			   
		   if cAnt = cAtual
		      lAchou := .T.
		      j:= len(aAnt)
		   end if
		 Next j	  	 
	  	 if !lAchou
	  	 	Inicia_Var()
	  	 	cNumOrc := ExecBlock("VED902")
      	 	//ConfirmSx8("SCJ")     
         	Monta_Cabec(aAtual[i][2])
         	Monta_Itens(aAtual[i][1],aAtual[i][4],aAtual[i][2])
         	_Mata415()
         	aAdd(aCons,{aAtual[i][1],aAtual[i][2],aAtual[i][3],aAtual[i][4],aAtual[i][5],aAtual[i][6],aAtual[i][7],"Inclusao"})
         end if
	   end if
   Next i
   Envia_WF()
end if

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿

fClose(nHdl)
fClose(nHdl2)
Close(oLeTxt)

Alert("Importação finalizada com sucesso.")

Static Function Inicia_Var
	aCab      := {}
	aItens    := {}
	aItensOrc := {}    
	nItem     := 0
Return

Static Function Monta_Cabec(_cEntrega)

aCab   :=  {{"CJ_NUM",cNumOrc                    ,Nil},; // Numero do Orcamento
            {"CJ_FILIAL"        ,xFilial("SCJ")  ,Nil},; // Filial SCJ
			{"CJ_CLIENTE"       ,cCli            ,Nil},; // Codigo do cliente
			{"CJ_LOJA   "       ,cLoja           ,Nil},; // Loja
			{"CJ_NOMCLI "       ,SA1->A1_NOME    ,Nil},; // Nome do cliente
			{"CJ_EMISSAO"       ,dDataBase       ,Nil},; // Data de emissao
			{"CJ_TABELA"        ,SA1->A1_TABELA  ,Nil},; // Codigo da Tabela de Preco
			{"CJ_VALIDA"        ,dDataBase+3     ,Nil},; // Validade
			{"CJ_DESC1"         ,SA1->A1_DESC    ,Nil},; // Desconto 1
			{"CJ_DESC2"         ,SA1->A1_DESC    ,Nil},; // Desconto 2
			{"CJ_DESC3"         ,SA1->A1_DESC    ,Nil},; // Desconto 3						
			{"CJ_DESC4"         ,SA1->A1_DESC    ,Nil},; // Desconto 4			
			{"CJ_ENTREGA"       ,STOD(_cEntrega) ,Nil},; //Entrega
			{"CJ_CONDPAG"       ,SA1->A1_COND    ,Nil}} // Codigo da condicao de pagamanto*
			
Return

Static Function Monta_Itens(_cProduto,_cQtd,_cEntrega)
    //Carregando valores para itens do orçamento
    nItem += 1                                   
    DbSelectArea("SA1")
    DbSetOrder(1)                                             
    DbSeek(xFilial("SA1")+cCli+cLoja,.T.)
	    
    //Posicionando na Tabela de Preço
    DbSelectArea("DA1")
    DbSetOrder(1)                                             
    DbSeek(xFilial("DA1")+SA1->A1_TABELA+_cProduto,.T.)
    //Posicionando no cadastro de produtos
    DbSelectArea("SB1")
    DbSetOrder(1)
    DbSeek(xFilial("SB1")+_cProduto,.T.)
	aItens := {{"CK_NUM",cNumOrc                                    ,Nil},; // Numero do Pedido
	{"CK_CLIENTE"       ,cCli            ,Nil},; // Codigo do cliente
	{"CK_LOJA   "       ,cLoja           ,Nil},; // Loja
    {"CK_FILIAL"        ,xFilial("SCK")                                      ,Nil},; // Filial SCK
	{"CK_ITEM"          ,strzero(nItem,2)                                    ,Nil},; // Numero do Item no Pedido
	{"CK_PRODUTO"       ,_cProduto                                           ,Nil},; // Codigo do Produto
	{"CK_DESCRI "       ,SB1->B1_DESC                               ,Nil},; // Descrição do Produto
	{"CK_QTDVEN"        ,NoRound((Val(_cQtd)/1000000),2),Nil},; // Quantidade Vendida
	{"CK_PRCVEN"        ,DA1->DA1_PRCVEN                                 ,Nil},; // Preco de Lista
	{"CK_VALOR"         ,DA1->DA1_PRCVEN * NoRound((Val(_cQtd)/1000000),2) ,Nil},; // Preco Unitario Liquido
	{"CK_DESCONT"       ,0                                          ,Nil},; // Desconto(%)
    {"CK_VALDESC"       ,0                                          ,Nil},; // Valor de Desconto	
    {"CK_PRUNIT"        ,SB1->B1_PRV1                               ,Nil},; // Desconto(%)
	{"CK_ENTREG"        ,STOD(_cEntrega)                            ,Nil},; // Data da Entrega
	{"CK_UM"            ,SB1->B1_UM                                 ,Nil},; // Unidade de Medida Primar.
	{"CK_TES"           ,"611"                                      ,Nil},; // Tipo de Entrada/Saida do Item
	{"CK_LOCAL"         ,SB1->B1_LOCPAD                             ,Nil}} // Almoxarifado
	AADD(aItensOrc,aItens)
Return

Static Function _MATA415

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

Begin Transaction

MSExecAuto({|x,y,z|Mata415(x,y,z)},aCab,aItensOrc,3)

End Transaction

Inicia_Var()

If lMsErroAuto
	MostraErro()
	DisarmTransaction()
	Break
Endif

Return

Static Function Envia_WF //Rotina Responsável pelo envio de workflow
Local i
    cEmail   := GETMV("MV_EMAILOR")
	cProcess := "105001"
	cStatus  := "105001"
	oProcess := TWFProcess():New(cProcess,OemToAnsi("Importacao de Orcamento"))
	oProcess:NewTask(cStatus,"\WORKFLOW\IMP_ORCAMENTO.HTM")
	RastreiaWF(oProcess:fProcessID+"."+oProcess:fTaskID,cProcess,cStatus,"Iniciando Processo de Importacao de Orcamento","WorkFlow")
	oProcess:cSubject := "Importacao de Orcamento"
	oProcess:bReturn  := ""
	oHTML := oProcess:oHTML	                      
	oHtml:ValByName("DATA",Dtoc(dDataBase))
	nQtdTot := 0
	nValTot := 0
	For i:=1 to Len(aCons)
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbGotop()
		DbSeek(xFilial("SB1")+aCons[i][1],.T.)		
		AAdd((oHtml:ValByName("IT.PRO" )),ALLTRIM(SB1->B1_COD)+" - "+ALLTRIM(SB1->B1_DESC))
	    AAdd((oHtml:ValByName("IT.ENT" )),StoD(aCons[i][2]))
		AAdd((oHtml:ValByName("IT.ENTA" )),Stod(aCons[i][3]))
		AAdd((oHtml:ValByName("IT.QTD" )),Transform(val(aCons[i][4])/1000000,"@E 9,999.999"))
		AAdd((oHtml:ValByName("IT.QTDA" )),Transform(val(aCons[i][5])/1000000,"@E 9,999.999"))
		AAdd((oHtml:ValByName("IT.CONTRATO")),aCons[i][6]+"/"+aCons[i][7])			
		AAdd((oHtml:ValByName("IT.STATUS")),aCons[i][8])					
	Next i                                                                              
	oProcess:cTo := cEmail //"felippe@vedamotors.com.br"
	Conout("Enviado email de Importacao de Orcamento.")
	//RastreiaWF(oProcess:fProcessID+'.'+oProcess:fTaskID,oProcess:fProcCode,'101000','Processo de Importacao de Orcamento!')
	oProcess:Start()	
 
	U_VDGRAVLG("IMPORTORC",cEmail, "Importacao de Orcamento" ,"","I")


	MsgBox("Workflow de Importacao de Orcamento enviado para: " + cEmail,"Workflow","INFO")
Return

Return