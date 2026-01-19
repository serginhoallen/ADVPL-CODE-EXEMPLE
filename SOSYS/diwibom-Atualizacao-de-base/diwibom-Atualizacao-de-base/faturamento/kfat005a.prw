#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT005A()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT005a ³ Autor ³ Silvio Cazela         ³ Data ³ 05.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Liberacao de Indenizacoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//Liberacao (Altera)
nOpcx := 6
Pergunte("KFT002",.f.)

If MV_PAR02==2   // mostra indenizacao liberadas
	Help(" ",1,"INDLIB",,"Indenizacao Ja Liberada",3,1)
	SYSREFRESH()  //ObjectMethod(aRotina,"Refresh()")
	Return(.t.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx3")
dbSetOrder(1)
dbSeek("SZ1")
nUsado:=0
aHeader:={}
While !Eof() .And. (x3_arquivo == "SZ1")
	IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
		IF x3_campo=="Z1_PRODUTO" .OR. x3_campo=="Z1_DESCPRD" .OR. Trim(x3_campo)=="Z1_QTDTOT" .OR. Trim(x3_campo)=="Z1_QTDLIB" .OR. Trim(x3_campo)=="Z1_QTDIND" .or.Trim(x3_campo)=="Z1_VALIND"
        nUsado:=nUsado+1
		  AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
          	x3_tamanho, x3_decimal,iif(UPPER(TRIM(x3_campo))=="Z1_QTDLIB",".t.",".f."),;
     	   	x3_usado, x3_tipo, x3_arquivo, x3_context } )
		Endif
   Endif
   dbSkip()
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Alteracao
aCols:={}
dbSelectArea("SZ1")
dbgoto(TMP->GREGTO)
cChv:=(xFilial()+SZ1->Z1_Cliente+SZ1->Z1_Loja+dtos(SZ1->Z1_Data)+SZ1->Z1_Tipo+SZ1->Z1_Conserv)
dbsetorder(1)
dBSeek(cChv)
While ( cChv==(xFilial()+SZ1->Z1_Cliente+SZ1->Z1_Loja+dtos(SZ1->Z1_Data)+SZ1->Z1_Tipo+SZ1->Z1_Conserv) )
   AADD(aCols,{SZ1->Z1_Produto,SZ1->Z1_DescPrd,SZ1->Z1_QtdTot,SZ1->Z1_ValInd,iif(mv_par01==1,(SZ1->Z1_QtdTot-SZ1->Z1_QtdInd),0),SZ1->Z1_QtdInd, .f. }) 
	Skip	
End
y:=len(acols)
dBSeek(cChv)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Alteracao
DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+SZ1->Z1_Cliente+SZ1->Z1_Loja)
DbSelectArea("SZ1")
cCliente	:=SZ1->Z1_Cliente
cLoja		:=SZ1->Z1_Loja
dData		:=SZ1->Z1_Data
cTipo 	    :=SZ1->Z1_Tipo
cNome 	    :=SZ1->Z1_NomeCli
cCons       :=SZ1->Z1_Conserv
cMot        :=SZ1->Z1_MotInd
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Rodape do Modelo 2                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//nLinGetD:=0

nPosProd := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_PRODUTO"})
nPosDesc := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_DESCPRD"})
nPosQtd  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDTOT"})
nPosLib  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDLIB"})
nPosInd  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDIND"})
nPosVal  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_VALIND"})

nValor := 0
For xSm:=1 to len(aCols)
	If ( acols[xSm][Len(aHeader)+1] == .f. )
		nValor := nValor + acols[xSm][nPosVal]
	EndIf
Next

//Titulo da Janela
cTitulo:="Liberacao de Indenizacoes"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aC:={}

// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo		  
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

AADD(aC,{"cCliente",{15,10}  ,"Cliente"	         ,"@!",'existcpo("SA1")',"SA1",.f.})
AADD(aC,{"cLoja"   ,{15,75}  ,""		         ,"@!",                 ,     ,.f.})
AADD(aC,{"cNome"   ,{15,100} ,""                 ,"@!",                 ,     ,.f.}) 
AADD(aC,{"dData"   ,{30,10}  ,"Emissao"	         ,	  ,'!empty(dData)'  ,     ,.f.})
AADD(aC,{"cTipo"   ,{30,85}  ,"Tipo"             ,"@!",'existcpo("SX5","Z1"+cTipo)',"Z1" ,.f.})
AADD(aC,{"cCons"   ,{30,135} ,"Conservadora"     ,"@!",'existcpo("SX5","Z3"+cCons)',"Z3" ,.f.})
AADD(aC,{"cMot"    ,{30,220} ,"Motivo"           ,"@!",'existcpo("SZ4")',"SZ4",.f.})
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aR:={}
AADD(aR,{"nValor"	,{125,10},"Valor Total"	,"@E 999,999.99",,.f.,.F.})

// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.
//#IFDEF WINDOWS
//	AADD(aR,{"nLinGetD"	,{120,10},"Linha na GetDados"	,"@E 999",,,.F.})
//#ELSE
//	AADD(aR,{"nLinGetD"	,{19,05},"Linha na GetDados"	,"@E 999",,,.F.})
//#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aCGD:={45,5,120,310}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cLinhaOk:="ExecBlock('kfat001c',.f.,.f.)"
cTudoOk :="ExecBlock('kfat001d',.f.,.f.)"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// lRetMod2 = .t. se confirmou 
// lRetMod2 = .f. se cancelou
lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)


If ( lRetMod2 )
	//Incluiu/Alterou e Confirmou
	For x:=1 to len(acols)
	   DbSelectArea("SZ1")
		RecLock("SZ1",.F.)
		Replace Z1_QtdInd with Z1_QtdInd+acols[x][nPosLib]
		MsUnlock()
			
		If ( acols[x][nPosLib] > 0 )
			DbSelectArea("SZ5")
			RecLock("SZ5",.T.)
			Replace	Z5_QtdInd   with acols[x][nPosLib],;
					Z5_Filial	with xFilial("SZ5"),;
					Z5_Cliente  with SZ1->Z1_Cliente,;
					Z5_Loja		with SZ1->Z1_Loja,;
					Z5_Data		with SZ1->Z1_Data,;
					Z5_Tipo		with SZ1->Z1_Tipo,;
					Z5_Conserv	with SZ1->Z1_Conserv,;
					Z5_Produto  with SZ1->Z1_Produto,;
					Z5_DescPrd  with SZ1->Z1_DescPrd,;
					Z5_ValInd   with SZ1->Z1_ValInd,;
					Z5_Saldo	with SZ1->Z1_ValInd,;
					Z5_MotInd	with SZ1->Z1_MotInd,;
					Z5_Pedido   with SZ1->Z1_Pedido
			MsUnLock()
			DbSelectArea("SZ1")
		Endif
		dbskip()
	Next
EndIf

// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o
// objeto Getdados Corrente
SYSREFRESH()
//ObjectMethod(aRotina,"Refresh()")
Return(.t.)
