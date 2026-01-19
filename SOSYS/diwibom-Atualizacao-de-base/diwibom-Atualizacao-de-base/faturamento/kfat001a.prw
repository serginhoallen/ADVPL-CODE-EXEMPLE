#include "rwmake.ch"        

User Function KFAT001A()    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT001a ³ Autor ³ Silvio Cazela         ³ Data ³ 03.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro Geral de Indenizacoes (Inclui,Altera,Exclui) Mod 2³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Out/2003 ³ Eleandro      ³Conversao para ap7                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

If     ( Inclui )
	nOpcx := 3
Elseif ( Altera )
	nOpcx := 4
Else // ( Exclui )
	nOpcx := 5
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtrando Arquivo de Conservadoras                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea("SZ8")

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
		IF x3_campo=="Z1_PRODUTO" .OR. x3_campo=="Z1_DESCPRD" .OR. Trim(x3_campo)=="Z1_QTDTOT" .OR. Subs(x3_campo,1,9)=="Z1_VALIND" .OR. Subs(x3_campo,1,5)=="Z1_OK"
			  nUsado:=nUsado+1
			  AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
						x3_tamanho, x3_decimal,"",;
						x3_usado, x3_tipo, x3_arquivo, x3_context } )
		Endif
   Endif
   dbSkip()
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nOpcx ) == 3 //Inclusao
	aCols:=Array(1,nUsado+1)    
	dbSelectArea("Sx3")
	dbSeek("SZ1")
	nUsado:=0
	While !Eof() .And. (x3_arquivo == "SZ1")
		IF X3USO(x3_usado) .AND. cNivel >= x3_nivel 
			IF x3_campo=="Z1_PRODUTO" .OR. x3_campo=="Z1_DESCPRD" .OR. Trim(x3_campo)=="Z1_QTDTOT" .OR. Subs(x3_campo,1,9)=="Z1_VALIND" .OR. Subs(x3_campo,1,5)=="Z1_OK"
				nUsado:=nUsado+1
				IF nOpcx == 3 // Incluir
					IF x3_tipo == "C"
						aCOLS[1][nUsado] := SPACE(x3_tamanho)
					Elseif x3_tipo == "N"
						aCOLS[1][nUsado] := 0
					Elseif x3_tipo == "D"
						aCOLS[1][nUsado] := dDataBase
					Elseif x3_tipo == "M"
						aCOLS[1][nUsado] := ""
					Else
						aCOLS[1][nUsado] := .F.
					Endif
				Endif
			Endif
		Endif
		dbSkip()
	End
	aCOLS[1][nUsado+1] := .F. 
	y:=len(acols)
Else //Alteracao
	aCols:={}
	dbSelectArea("SZ1")
	cChv:=(xFilial()+SZ1->Z1_Cliente+SZ1->Z1_Loja+dtos(SZ1->Z1_Data)+SZ1->Z1_Tipo+SZ1->Z1_Conserv)
	DbSetOrder(1)
	dBSeek(cChv)
	While ( cChv==(xFilial()+SZ1->Z1_Cliente+SZ1->Z1_Loja+dtos(SZ1->Z1_Data)+SZ1->Z1_Tipo+SZ1->Z1_Conserv) )
        AADD(aCols,{SZ1->Z1_Produto,SZ1->Z1_DescPrd,SZ1->Z1_QtdTot,SZ1->Z1_ValIndU,SZ1->Z1_ValInd, SZ1->Z1_OK, .f.})	
		dbSkip()	
	End
	y:=len(acols)
	dBSeek(cChv)
Endif	

nPosProd := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_PRODUTO"})
nPosDesc := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_DESCPRD"})
nPosQtd  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDTOT"})
nPosQlb  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDLIB"})
nPosVal  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_VALIND"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nOpcx==3 )
    //Inclusao
	cCliente	:=Space(6)
	cLoja		:="01"
	dData		:=dDataBase
	cTipo   	:="01"//Space(2)
	cPedido     :=GETSXENUM("SZ1","Z1_PEDIDO")
	cNome    	:=Space(25)
	cCons       :=Space(6)
	cMot		:=Space(3)
	cRec		:=Space(1)
Else
    //Alteracao
    DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+SZ1->Z1_Cliente+SZ1->Z1_Loja)
	DbSelectArea("SZ1")
	cCliente	:=subs(SZ1->Z1_Cliente,1,25)
	cLoja		:=SZ1->Z1_Loja
	dData		:=SZ1->Z1_Data
	cTipo 	    :=SZ1->Z1_Tipo
    cPedido     :=SZ1->Z1_PEDIDO
	cNome 	    :=SZ1->Z1_NomeCli
	cCons       :=SZ1->Z1_Conserv
	cMot		:=SZ1->Z1_MotInd
	cRec		:=SZ1->Z1_Recolhe
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Rodape do Modelo 2                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nOpcx==3 ) 
    //Inclusao
	nValor := 0
	nTot   := 0
	nQtd	 := 0
Else
 	//Alteracao
	nValor := 0
	nTot   := 0
	nQtd   := 0
	For xSm:=1 to len(acols)
		If ( acols[xSm][len(aHeader)+1] == .f. )
			nValor := nValor + acols[xSm][nPosVal]
			nTot   := nTot   + acols[xSm][nPosQtd]
		EndIf
	Next
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo:="Indenizacoes"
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
	AADD(aC,{"cCliente",{15,10}  ,"Cliente"	         ,"@!",'existcpo("SA1")'              ,"SA1",iif(nOpcx==3,.t.,.f.)})
	AADD(aC,{"cLoja"	 ,{15,75}  ,""			            ,"@!",'ExecBlock("kfat001f",.F.,.F.)',     ,iif(nOpcx==3,.t.,.f.)})
	AADD(aC,{"cNome"   ,{15,100} ,""                   ,"@!",                               ,     ,.f.})
	AADD(aC,{"cPEDIDO" ,{15,255} ,"Pedido"             ,"@!",'existchav("SZ1",m->cPEDIDO,4)',     ,iif(nOpcx==3,.t.,.f.)}) //MMP
    AADD(aC,{"dData"	 ,{30,10}  ,"Emissao"	         ,	  ,'!empty(dData)'                ,     ,iif(nOpcx==3,.t.,.f.)})
	AADD(aC,{"cTipo"   ,{30,85}  ,"Tipo"               ,"@!",'existcpo("SX5","Z1"+cTipo).and.cTipo#"05"',"Z1" ,iif(nOpcx==3,.t.,.f.)})
	AADD(aC,{"cCons"   ,{30,135} ,"Conservadora"       ,"@!",'ExistCpo("SZ8",M->cCons)',"SZ8" ,iif(nOpcx==3,.t.,.f.)})
	AADD(aC,{"cMot"    ,{30,220} ,"Motivo"             ,"@!",'existcpo("SZ4")'              ,"SZ4",iif(nOpcx==3,.t.,.f.)})
	AADD(aC,{"cRec"    ,{30,270} ,"Recolhido"		      ,"@!",'Pertence("SN")'               ,	    ,iif(nOpcx==3.or.nOpcx==4,.t.,.f.)})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.

AADD(aR,{"nValor"	,{125,010},"Valor Total","@E 999,999.99",,.f.,.F.})
AADD(aR,{"nTot" 	,{125,110},"Qtd Total"	,"@E 999,999.99",,.f.,.F.})
AADD(aR,{"nQtd"   ,{125,210},"Qtd Infor"  ,"@E 999,999.99",,.f.,.t.})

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

If ( lRetMod2 ).and.((nOpcx==3).or.(nOpcx==4))
	//Incluiu/Alterou e Confirmou

	If nOpcx==3
		ConfirmSX8()
	EndIf

	DbSelectArea("SZ1")
	For x:=1 to len(acols)
			RecLock("SZ1",Iif(nOpcx==3.or.x>y,.t.,.f.))
			If acols[x][nPosQtd]>0  //If acols[x][4]>0
     			Replace	Z1_FILIAL 	with xFilial("SZ1"),;
						Z1_CLIENTE 	with cCliente,;
						Z1_LOJA		with cLoja,;
						Z1_NOMECLI	with cNome,;
						Z1_PEDIDO   with cPEDIDO,;
						Z1_DATA		with dData,;
						Z1_TIPO		with cTipo,;
						Z1_CONSERV  with cCons,;
						Z1_MOTIND   with cMot,;
						Z1_PRODUTO	with acols[x][nPosProd],;
						Z1_DESCPRD	with acols[x][nPosDesc],;
						Z1_QTDTOT	with acols[x][nPosQtd],;
						Z1_QTDLIB   with Iif(mv_par01==1,acols[x][nPosQtd],0),;
						Z1_VALIND	with acols[x][nPosVal],;
						Z1_VALINDU	with acols[x][nPosVal] / acols[x][nPosQtd],;
						Z1_RECOLHE	with cRec,;
						Z1_QTDIND	with iif(nOpcx==3.and.mv_par01==1,acols[x][nPosQtd],0)
			Endif

			If nOpcx==3 .and. mv_par01==1 //Inclui
				If ( acols[x][nPosQtd] > 0 )
					DbSelectArea("SZ5")
					RecLock("SZ5",.T.)
					Replace Z5_FILIAL	with xFilial("SZ5")	    ,;
         					Z5_QTDIND   with acols[x][nPosQtd]  ,;
							Z5_CLIENTE  with SZ1->Z1_CLIENTE	,;
							Z5_LOJA		with SZ1->Z1_LOJA		,;
							Z5_DATA		with SZ1->Z1_DATA		,;
							Z5_TIPO		with SZ1->Z1_TIPO		,;
							Z5_CONSERV	with SZ1->Z1_CONSERV	,;
							Z5_PRODUTO  with SZ1->Z1_PRODUTO	,;
							Z5_DESCPRD  with SZ1->Z1_DESCPRD	,;
							Z5_VALIND   with SZ1->Z1_VALIND	    ,;
							Z5_SALDO	with SZ1->Z1_VALIND  	,;
							Z5_MOTIND	with SZ1->Z1_MOTIND     ,;
							Z5_PEDIDO   with SZ1->Z1_PEDIDO
					MsUnLock()
				Endif                                        
				
			Elseif nOpcx==4
				DbSelectArea("SZ5")
				DbSetOrder(1)
				If DbSeek(xFilial("SZ5")+SZ1->Z1_CLIENTE+SZ1->Z1_LOJA+DTOS(SZ1->Z1_DATA)+SZ1->Z1_TIPO+SZ1->Z1_CONSERV+SZ1->Z1_PRODUTO)
					RecLock("SZ5",.f.)
					Replace	Z5_SALDO with (SZ1->Z1_ValIndU*acols[x][nPosQtd])-((SZ5->Z5_VALIND)-(SZ5->Z5_SALDO))
					MsUnLock()
				Else
					RecLock("SZ5",.T.)
					SZ5->Z5_FILIAL  := xFilial("SZ5")
					SZ5->Z5_QTDIND  := aCols[x][nPosQtd]
					SZ5->Z5_CLIENTE := SZ1->Z1_CLIENTE
					SZ5->Z5_LOJA    := SZ1->Z1_LOJA
					SZ5->Z5_DATA    := SZ1->Z1_DATA
					SZ5->Z5_TIPO    := SZ1->Z1_TIPO
					SZ5->Z5_CONSERV := SZ1->Z1_CONSERV
					SZ5->Z5_PRODUTO := SZ1->Z1_PRODUTO
					SZ5->Z5_DESCPRD := SZ1->Z1_DESCPRD
					SZ5->Z5_VALIND  := SZ1->Z1_VALIND
					SZ5->Z5_SALDO   := SZ1->Z1_VALIND
					SZ5->Z5_MOTIND	:= SZ1->Z1_MOTIND
					SZ5->Z5_PEDIDO  := SZ1->Z1_PEDIDO
					MsUnlock()
            Endif
         Endif
         DbSelectArea("SZ1")
						
		If ( acols[x][Len(aHeader)+1] )
			DbSelectArea("SZ5")
			If DbSeek(xFilial("SZ5")+SZ1->Z1_Cliente+SZ1->Z1_Loja+dtos(SZ1->Z1_Data)+SZ1->Z1_Tipo+SZ1->Z1_Conserv+SZ1->Z1_Produto)
				MsgStop(CHR(13)+"Nao foi possivel Excluir"+chr(13)+trim(SZ1->Z1_PRODUTO)+"-"+trim(SZ1->Z1_DESCPRD)+CHR(13)+"Estorne a Liberacao do produto antes de Excluir")
			Else
				DbSelectArea("SZ1")
				RecLock("SZ1",.F.)
				dbDelete()
				MsUnlock()
				WriteSX2("SZ1")
			EndIf
		Endif	
			
		dbskip()
		
	Next

Elseif (lRetMod2).and.(nOpcx==5)
	//Excluiu e Confirmou
	dbselectarea("SZ5")
	DbSetOrder(1)
	
	dbSelectArea("SZ1")
	dbSetOrder(1)
	
	For l := 1 To Len(aCols)
		dbselectarea("SZ1")
		If dbSeek(xFilial("SZ1")+cCliente+cLoja+dtos(dData)+cTipo+cCons+acols[l][nPosProd]) 
			xChv5 := cCliente+cLoja+dtos(dData)+cTipo+cCons+acols[l][nPosProd]

			_lApaga := .T.
			dbselectarea("SZ5")
			//Deletando SZ5
			If	DbSeek(xFilial("SZ5")+xChv5)
				If ( empty(Z5_Doc) .and. Z5_QTDIND==0 )
					RecLock("SZ5",.F.)
					dbDelete()
					MsUnLock()
					WriteSX2("SZ5")
				Elseif !empty(Z5_Doc)
					Help(" ",1,"NAOEXC",,"Item Com Documento de Indenizacao Gerado - Nao Pode ser Excluido",3,1)
					_lApaga := .F.
				Elseif Z5_QTDIND<>0
				   Help(" ",1,"ITCOMLIB",,"Estorne a Liberacao da Indenizacao - Nao Pode Ser Excluido",3,1)
					_lApaga := .F.
				EndIf	
			EndIf
			If _lApaga
				//Deletando SZ1
				dbselectarea("SZ1")
				RecLock("SZ1",.F.)
				dbDelete()
				MsUnLock()
				WriteSX2("SZ1")
			EndIf
		Endif
	Next
	dbselectarea("SZ1")	
	dbskip()
EndIf

If !(lRetMod2)
	RollBackSx8()
Endif

// No Windows existe a funcao de apoio CallMOd2Obj() que retorna o objeto Getdados Corrente
SYSREFRESH()
//ObjectMethod(aRotina,"Refresh()")
Return(.t.)
