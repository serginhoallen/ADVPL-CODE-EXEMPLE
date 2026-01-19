#Include 'Protheus.ch'

User Function DWFOMS01()
	
	LOCAL 	nX
	LOCAL 	cNumOS  := 	TJ_ORDEM
	LOCAL 	nOpcao  := 	4
	LOCAL	nOpcx   :=  0
	LOCAL	HabSeg  :=  .F. //VARIAVEL QUE HABILITA A SEGURANÇA PARA USAR O MSGETDADOS
			nUsado  := 	0
			aHeader := 	{}
			aCols   := 	{}
	
	IF nOpcao == 4
		nOpcx  := 4 //ALTERAR	
	ELSEIF nOpcao == 3
		nOpcx 	:= 3 //INCLUIR
	ELSEIF  nOpcao == 2
		nOpcx 	:= 2 //ALTERAR
	ENDIF

	DBSELECTAREA("SX3")
	DBSETORDER(1)
	DBSEEK("Z01")
	Do While !Eof() .And. SX3->X3_ARQUIVO == "Z01"
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL //.And. SX3->X3_CONTEXT <> "V"
			If "Z01_FILIAL" <> Alltrim(SX3->X3_CAMPO) .AND. "Z01_ORDEM" <> Alltrim(SX3->X3_CAMPO) .AND. "Z01_USER" <> Alltrim(SX3->X3_CAMPO) .AND. "Z01_DTALT" <> Alltrim(SX3->X3_CAMPO) .AND. "Z01_HRALT" <> Alltrim(SX3->X3_CAMPO)    
				AADD(aHeader, { AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
				nUsado++
			Endif
		EndIf
		DbSelectArea("SX3")
		DbSkip()
	Enddo


//---------------------------------- 
//- Montando aCols
//---------------------------------- 
IF nOpcx == 3  //INCLUSAO
	
	AADD(aCols,Array(nUsado+1))
	FOR nX := 1 TO nUsado
		aCols[LEN(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
	NEXT nX
	aCols[1,1] := '1' //INICIALIZA COM 1
	aCols[LEN(aCols)][nUsado+1] := .F.
	
ELSE  //ALTERACAO
	
	DBSELECTAREA("Z01")
	DBSETORDER(1)
	DBSEEK(xFilial("Z01")+ cNumOS )
	DO WHILE !Eof() .And. Z01->Z01_FILIAL == xFilial("Z01") .and. cNumOS == Z01->Z01_ORDEM
		AADD(aCols,ARRAY(nUsado+1))
		FOR nX := 1 TO nUsado
			IF ( aHeader[nX,10] !=  "V" )
				aCols[LEN(aCols)][nX] := FieldGet(FieldPos(aHeader[nX,2]))
			ELSE
				aCols[LEN(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
			ENDIF
		Next nX
		aCols[LEN(aCols)][nUsado+1] := .F.
		DBSELECTAREA("Z01")
		DBSKIP()
	Enddo
	
ENDIF

//---------------------------------------- 
//Variaveis do Cabecalho do Modelo 2
//----------------------------------------
If nOpcx == 3     //INCLUSAO
	cNumOS		:= cNumOS
Else              //ALTERACAO
	cNumOS		:= cNumOS	
	SysRefresh()
Endif


//--------------------------------------- 
//- Titulo da Janela
//---------------------------------------

if nOpcao == 2
	cTitulo:="Status da OS - Visualizar"
elseif nOpcao == 3
	cTitulo:="Status da OS - Incluir"
elseif nOpcao == 4
	cTitulo:="Status da OS - Alterar"
endif


//------------------------------------------------------------------
// Array com descricao dos campos do Cabecalho do Modelo 2
//------------------------------------------------------------------
aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

//AADD(aC,{"cNumOS"  ,{015,005} ,"Ordem de Serviço ","999999999",,"",IIF(nOpcx==3,.T.,.F.)})

//------------------------------------------------------------------ 
//Array com descricao dos campos do Rodape do Modelo 2
//------------------------------------------------------------------
SysRefresh()
aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.

//------------------------------------------------
// Array com coordenadas da GetDados no modelo2
//------------------------------------------------
aCGD      := {090,2,300,400}
aCordw    := {005,2,400,550}

//--------------------------------------
// Validacoes na GetDados da Modelo 2
//--------------------------------------
cLinhaOk  := "U_ML_SZQL()"
cTudoOk   := "U_ML_SZQT()"

//-------------------------- 
//Campos Editaveis
//-------------------------- 
aGetsGD	  := {"Z01_STATUS","Z01_OBS","Z01_DATA","Z01_HORA"}

//--------------------------  
// Chamada da Modelo2
//-------------------------- 
cIniCpos := "+Z01_STATUS"

aButtons := {} // Botoes de ações relacionadas 
//aAdd(aButtons, {"FORM", {||U_PE_IMPRIMIR( _NUMSCJ )}, "Imprimir", "Imprimir"})

//           Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLineOk ,cAllOk ,aGetsGD,bF4,cIniCpos,nMax  ,aCordW,lDelGetD,lMaximized, aButtons)
lRetMod2  := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk,       ,   ,cIniCpos,999999,aCordw,        ,          , aButtons)

//-------------------------
//- SEGURANÇA
//------------------------- 
IF HabSeg
	
	psworder(1) 
	IF __cUserID $ GetMv("MV_USERALT") 
	ELSE
		AVISO("Aviso do Sistema!", "Usuário sem permissão para executar essa rotina!",{"OK"},2)
		return
	ENDIF
		
ENDIF
	
	If lRetMod2 .And. (nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 6)  // Incluiu,Alterou e Confirmou
		
		aRegNo    := {}
		lGravou   := .F.
		lTravou   := .T.
		nX        := 0
		nY        := 0
		nUsado    := Len(aHeader)
		bCampo    := {|nCPO| Field(nCPO) }
		
		//--------------------------------------------
		//- Guarda os registro para reaproveita-los
		//--------------------------------------------
		DbSelectArea("Z01")
		xChv := (xFilial("Z01")+cNumOS)
		DbSetOrder(1)
		DbSeek(xChv)
		Do While !Eof() .And. Z01->Z01_FILIAL + Z01->Z01_ORDEM == xChv
			AADD(aRegNo,Recno())
			DbSelectArea("Z01")
			DbSkip()
		Enddo

		do while __lSX8
			ConfirmSX8()
		enddo
		
		//-------------------------------------- 
		//- Grava os itens
		//--------------------------------------
		For nX := 1 To Len(aCols)
			lTravou := .F.
			If nX <= Len(aRegNo)
				DbSelectArea("Z01")
				DbGoTo(aRegNo[nX])
				lTravou := .T.
			EndIf
			If ( !aCols[nX][nUsado+1] )
				If !lTravou
					RecLock("Z01",.T.) 
						Z01->Z01_FILIAL := 	XFILIAL("Z01")
						Z01->Z01_ORDEM  :=  cNumOS
						Z01->Z01_USER 	:=  __cUserID
						Z01->Z01_DTALT  :=  DATE()
						Z01->Z01_HRALT  :=  SUBSTR( TIME(), 1, 5)
				else
					RecLock("Z01",.F.)
						IF Z01->Z01_STATUS != aCols[nX][1] .OR. Z01->Z01_DATA != aCols[nX][4] .OR. Z01->Z01_HORA != aCols[nX][5] .OR. Z01->Z01_OBS != aCols[nX][3]
							Z01->Z01_USER 	:=  __cUserID
							Z01->Z01_DTALT  :=  DATE()
							Z01->Z01_HRALT  :=  SUBSTR( TIME(), 1, 5)
						ENDIF
				Endif
				For nY := 1 to Len(aHeader)
					If aHeader[nY][10] <> "V"
						Z01->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					EndIf
				Next nY 
   				MsUnLock()
			Else
				If lTravou
					DbSelectArea("Z01")
					DbSetOrder(2)
					If DbSeek(xFilial("Z01")+ cNumOS + aCols[nX][1]  )
						RecLock("Z01",.F.)
						DbDelete()
						MsUnLock()
					Endif
				EndIf
			EndIf
			
		Next nX
		
		
	Elseif lRetMod2 .And. nOpcx == 5      // Excluiu e Confirmou
				
	Else // Cancelou
		RollbackSX8()
	Endif
	
Return

// ------------------------------------ Função Linha OK
User Function ML_SZQL()
	
	LOCAL _lret := .T.
		
Return(_lRet)


//------------------------------------ 
//- Função Tudo OK
//------------------------------------
User Function ML_SZQT(_numSZP)

	LOCAL 	i
	LOCAL 	x
	LOCAL	nCont   := 0
	LOCAL   aColsX  := ACLONE(aCols) 
			
	FOR i:= 1 TO LEN( aCols )
		FOR x := 1 TO LEN( aColsX )
			IF aCols[i][1] == aColsX[x][1] .AND. !aColsX[x][6]
				nCont++
			ENDIF
		NEXT 
		IF nCont > 1
			MSGALERT("Existem Status iguais para essa OS.","Mensagem do Sistema!")
			RETURN(.F.)
		ENDIF
		nCont := 0
	NEXT i
	
Return(.T.)


// ----------------------------------------- MOSTRA LEGENDA OU RETORNAR ARRAY DE CORES
User function LEGEND()
local _aCores  := {}

aadd (_aCores, {"ZZ2->ZZ2_STATUS   == '0'"	, 'BR_CANCEL'  , 'Cancelado.'			})
aadd (_aCores, {"ZZ2->ZZ2_STATUS   == '1'"	, 'BR_LARANJA' , 'Orçamento.'			})
aadd (_aCores, {"ZZ2->ZZ2_STATUS   == '2'"	, 'BR_AZUL'   , 'Pedido.'				})
aadd (_aCores, {"ZZ2->ZZ2_STATUS   == '3'"	, 'BR_VERDE', 'Pedido Gerado.'		})


Return _aCores                                        



//------------------------------------------------- LEGENDA
User function legSZE()

aCorDesc := {	{'BR_CANCEL'	,"Cancelado."		} ,;
				{'BR_LARANJA'	,"Orçamento."		} ,; 
				{'BR_AZUL'		,"Pedido."			} ,; 
				{"BR_VERDE"	,"Pedido Gerado."	}}

BrwLegenda( "Legenda", "Pedidos -  Meus Pedidos", aCorDesc )  

Return   