#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SulAtuSB1 ³ Autor ³ Reiner Trennepohl     ³ Data ³ 30/06/21³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza arquivo em formato texto.                         ³±±
±±³          ³ Carga referente ao cadastro de Produtos SB1                ³±±
±±³          ³ Atualizacao dos dados referente a Familia Matl             ³±±
±±³          ³ Campo B1_FAMMAT                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±                                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function SulAtuSB1()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                    
Private aRDados    := {}
PRIVATE lOnUpdate  := .T.	
PRIVATE aAutoCab   := {}
PRIVATE aAutoItens := {}
PRIVATE aRotina := { { OemToAnsi("Pesquisar"),"AxPesqui",0,1},;
	{ OemToAnsi("Visual"),"AxVisual",0,2},;		
	{ OemToAnsi("Atualiza Cadastro de Produto"),"U_SulAjuSB1",0,3} }     

PRIVATE cCadastro := OemToAnsi("Atualiza Cadastro de Produtos.") 

			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"SB1",,,,,,)

dbSelectArea("SB1")
dbSetOrder(1)
dbClearFilter()
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SulAjuSB1 ³Autor  ³ Reiner Trennepohl ³ Data ³30.06.2021³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Atualiza arquivo TXT REF CADASTRO DOS PRODUTOS          ³±±
±±³          ³                                                        ³±±   
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function SulAjuSB1()

Local xPathImporta := "E:\TOTVS\protheus12_producao\protheus_data\system\Importa_tabelas\"        
Local vMascara     := xPathImporta+"*.TXT"
Local vTam         := ADIR(vMascara)
Local i            := 0

if empty(vTam) // Não foram encontrados arquivos no diretorio de inventario
	Aviso("Não Há Arquivos a Selecionar","Caminho:"+xPathImporta,{"ok"})
	return "
endif     

Private nHdl   
Private cEOL   := CHR(13)+CHR(10)
Private VetNomeArq[vTam],VetSizeArq[vTam],VetDataArq[vTam],VetHoraArq[vTam],VetOpcoes[vTam] // declara e define o tamanho do vetor

ADIR(vMascara,VetNomeArq,VetSizeArq,VetDataArq,VetHoraArq)

for i:=1 to vTam // Carrega o arquivo de opções para o ListBox
	VetOpcoes[i]:="  "+VetNomeArq[i]+"   -   "+dtoc(VetDataArq[i])+"   -   "+VetHoraArq[i]
next

retorno := u_MsgSelSB1(VetOpcoes,{"Nome Arquivo","Data","Hora"},"Qualquer","Selecione")

If Retorno == " "    
   Return
EndIf

cArqTxt := xPathImporta+alltrim(subs(retorno,1,42))

If !Empty( cArqTxt )  
    nPosArq := AT(".",cArqTxt)  
    cArqTxt := ALLTRIM(SubStr(cArqTXT,1,nPosArq+3))
	nHdl    := fOpen(cArqTxt)
	If nHdl == -1
   	   MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser aberto!","Atencao!")
	   Return
	EndIf
Else	
   Return
EndIf  
	
Processa({|| RunCntSB1() },"Processando...")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ RunCntSB1 º Autor ³ Reiner Trennepohl º Data º 23/06/2021 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA º±±
±±º          | monta a janela com a regua de processamento.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RunCntSB1()

Local nTamFile  := 0
Local nTamLin   := 30  // define o tamanho da linha de detalhe  
Local nReg      := 0
Local nField    := 0
Local nImporta  := 0
Local aCargaSB1 := {}
        
Private dData_Inv := dDataBase
Private sData_Inv := DToS(dData_Inv)
Private cBuffer   := Space(nTamLin)         

// retorna o tamanho do arquivo texto
nTamFile := fSeek(nHdl,0,2)  
              
// posiciona no inicio do arquivo
nFilePos := fSeek(nHdl,0,0)  // POSICIONA PONTEIRO DO ARQUIVO NO PRIMEIRO CARACTER
// Faz a leitura dos primeiros 30 caracteres                          
lRead  := fRead(nHdl,@cBuffer,nTamLin)  // LE OS PRIMEIROS 40 CARACTERES DO ARQUIVO
// inicializa a regua
ProcRegua(nTamFile)
FimPos := AT(cEOL, cBuffer)                   // PROCURA O PRIMEIRO FINAL DE LINHA
// loop de processamento do arquivo texto 
Do While  !(lRead == 0)
   
    xBuffer := Subs(cBuffer,1,FimPos-1) 
    nPos    := At(';', xBuffer)	     
    If nPos == 5
        /*
              01        02        03                   
       TIPO:  C         C          C                  
         B1_FILIAL;   B1_COD; B1_FAMMAT
		      0401; 10282219;      0144
			  0401; 10282227;      0144
		 	  0401; 10282379;      0144
			  0401; 10282765;      0027
			  0401; 10282849;      0121
			  0401; 10282941;      0045
			  0401; 10283020;      0144
        */
       If nReg == 0 .And. SubStr(xBuffer,1,nPos-1) <> xFilial()
		  Aviso(Substr( cUsuario ,7,13), "o arquivo a ser importado não corresponde a Filial posicionada "+cFilAnt+", posicione-se na Filial "+SubStr(xBuffer,1,nPos-1)+" correspondente.",{"ok"})
		  Exit
	   EndIf
	   nReg ++  
       nField := 1	
       Aadd(aCargaSB1,{ SubStr(xBuffer,1,nPos-1), "", ""})  
    EndIf 
    
    Do While nPos > 0 
       nField ++ 
       xBuffer := substr(xBuffer,nPos+1)
	   nPos    := At(';', xBuffer)
       If nPos == 0 
	      aCargaSB1[nReg,nField] := SubStr(xBuffer,nPos+1) 
	   Else   
	      aCargaSB1[nReg,nField] := SubStr(xBuffer,1,nPos-1)        
       EndIf 
    EndDo  
    
    // SE NAO FOR FIM DE ARQUIVO LEITURA DA PROXIMA LINHA
	If FimPos > 0
	    cBuffer  := Space(nTamLin)                    // ALOCA BUFFER
	    nFilePos += FimPos + 1                         // POSICIONA ARQUIVO APÓS O ULTIMO EOL ENCONTRADO
	    nFilePos := FSEEK(nHdl, nFilePos, 0)           // POSICIONA PONTEIRO DO ARQUIVO
	    lRead    := fRead(nHdl,@cBuffer,nTamLin)       // LE OS CARACTERES DO ARQUIVO
	    FimPos   := AT(cEOL, cBuffer)                  // PROCURA O PRIMEIRO FINAL DE LINHA 
	Else
	   xBuffer := Subs(cBuffer,1) 
	   nPos    := At(';', xBuffer)	     
	   If nPos == 3
	      nReg ++  
	      nField := 1	
	      Aadd(aCargaSB1,{ SubStr(xBuffer,1,nPos-1), "", ""})  
	   EndIf 
	   
	   Do While nPos > 0 
	      nField ++ 
	      xBuffer := substr(xBuffer,nPos+1)
	      nPos    := At(';', xBuffer)
	      If nPos == 0 
		     aCargaSB1[nReg,nField] := SubStr(xBuffer,nPos+1) 
		  Else   
		     aCargaSB1[nReg,nField] := SubStr(xBuffer,1,nPos-1)        
	      EndIf 
	    EndDo
		Exit
	EndIf   
    // incrementa a regua de processamento
    IncProc( "Gerando a Carga dos Itens a serem ajustados................." )       
   
EndDo

If nReg > 1         
   nImporta := IncRecSB1(aCargaSB1)
EndIf
           
if nImporta > 0  // registros foram importados
	Aviso(Substr( cUsuario ,7,13), "Foram Atualizados "+StrZero(nImporta,6)+" registros no Cadastro de Peodutos - SB1",{"ok"})
Else      
    Aviso(Substr( cUsuario ,7,13), "ATENÇÃO: Os registros NÃO foram atualizados no Cadastro de Produtos - SB1",{"ok"})
endif    

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³IncRecSB1 º Autor ³ Reiner Trennepohl  º Data ³ 23/06/2021  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Inicializa variaveis e matriz para validação na função     º±±
±±º          ³ Runcount()       							              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function IncRecSB1(aCargaSB1)
  
  nEnqto := 1
  
  dbSelectArea("SB1")
  dbSetOrder(1)      // FILIAL + PRODUTO
  Do While nEnqto <= len(aCargaSB1)
     If dbSeek(aCargaSB1[nEnqto, 01]+aCargaSB1[nEnqto, 02])
        
        RecLock("SB1",.F.) 
        	B1_FAMMAT := aCargaSB1[nEnqto, 03]
        MsUnLock()
     EndIf   	   
     nEnqto ++     
  EndDo
       
Return(nEnqto-1)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MsgSelSB1³Autor  ³ Reiner Trennepohl     ³ Data ³ 21.06.2021 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Selecioina arquivo a partir de um diretorio informado         ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³aItems = Vetor com os itens a mostrar                         ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cValue = Valor a ser retornado (passa-se o default)           ³±±
±±³          ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User function MsgSelSB1( aItems, aHeaders,cValue, cTitle )

local oDlg
do case
	case Valtype(cValue)="C"
		Nulo:=" "
	case Valtype(cValue)="D"
		Nulo:=dtoc(' /  /  ')
	case Valtype(vValue)="N"
		Nulo:=0
endcase


DEFAULT cTitle := "Selecione:"

//DEFINE DIALOG oDlg FROM 5,10 TO 24, 55 TITLE cTitle
DEFINE DIALOG oDlg FROM 5,10 TO 28, 75 TITLE cTitle

//@  1, 2 LISTBOX cValue ITEMS aItems SIZE 145, 95 OF oDlg ;
@  1, 2 LISTBOX cValue ITEMS aItems SIZE 200, 115 OF oDlg ;
ON dblClick (oDlg:End())

@ 14, 6 BUTTON "&OK" OF oDlg SIZE 40, 12 ;
ACTION oDlg:End() DEFAULT

@ 14, 14 BUTTON "&Cancela" OF oDlg SIZE 40, 12 ;
ACTION ( cValue := nulo, oDlg:End() )

ACTIVATE DIALOG oDlg CENTERED

return cValue
