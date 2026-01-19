#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±ºPrograma   ³ARGM040   ºAutor  ³Jeferson Silva      º Data ³  23/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Manutencão do Pedido de Venda Personalizado                 º±±
±±º          ³Funcao que permite alterar dados do PV.                     º±±
±±º          ³                                                            º±±
±±º          ³ATENCAO ATENCAO ATENCAO                                     º±±
±±º          ³Os campos disponibilizados para alteracao sao de responsa-  º±±
±±º          ³bilidade de cada cliente.                                    ±±
±±º          ³Esta rotina altera diretamente nos registos do cabecalho e  º±±
±±º          ³itens do pedido de venda, nao usando o processo automatico query º±±
±±º          ³do sistema. Com isso, apos a alteracao nao serao observados º±±
±±º          ³os processos automaticos do sistema, tais como, analise da  º±±
±±º          ³rotina de liberacao, analise se o pedido ja foi faturado,   º±±
±±º          ³etc.                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 11                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ARGM040()

Private cCadastro:="Pedido de Vendas - Alteracoes Personalizadas"

Private cAlias1:= "SC5"
Private cAlias2:= "SC6"
Private aRotina:= {}

aAdd( aRotina, {"Pesquisar ", "AxPesqui"   , 0, 1 })
aAdd( aRotina, {"Visualizar", "u_Mod3manut", 0, 2 })
aAdd( aRotina, {"Alterar   ", "u_Mod3manut", 0, 4 })

dbselectarea(cAlias1)
dbsetorder(1)
dbgotop()

mBrowse(,,,,cAlias1)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Mod3Manut ºAutor  ³Jeferson Silva      º Data ³  12/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de manutencao da rotina                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Mod3Manut(cAlias,nRecno,nOpc)

Local i:=0
Local cLinok 	:= "Allwaystrue"
Local cTudook 	:= "u_md3tudok"
Local nOpce 	:= nopc
Local nOpcg 	:= nopc
Local cFieldok 	:= "allwaystrue"
Local lVirtual 	:= .T.
Local nFreeze 	:= 0
Local lRet 		:= .T.

Private aCols 		:= {}
Private aHeader 	:= {}
Private aCpoEnchoice:= {}
Private aAltEnchoice:= {}
Private aAlt 		:= {}
Private nLinhas 	:= 0

// Valida se o pedido ja foi faturado
 If nOpc == 3
 	If !Empty(SC5->C5_NOTA)
		Alert("Pedido não pode ser alterado porque já foi faturado!")
		Return NIL
	Endif
 Endif  


//Criar as variaveis M->cAlias1 da tabela pai
Regtomemory(cAlias1,.f.)

//Criar as variaveis M->cAlias2 da tabela filho
Regtomemory(cAlias2,.f.)

//Criar o vetor aHeader, que eh o vetor que tem as caracteristicas para os campos da Getdados
CriaHeader()

//Criar o vetor aCols, que eh o vetor que tem os dados preenchidos pelo usuario, relacionado com o vetor aHeader
CriaCols(nOpc)


//Executa a funcao Modelo3()
lRet:=Modelo3(cCadastro,cAlias1,cAlias2,aCpoEnchoice,cLinok,cTudook,nOpce,nOpcg,cFieldok,lVirtual,nLinhas,aAltenchoice,nFreeze)

If lRet
	If nOpc == 3
		If MsgYesNo("Confirma alteração dos dados ?", cCadastro)
			Processa({||Altdados()},cCadastro,"Alterando os dados, aguarde...")
		Endif
	Endif
Endif

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaHeaderºAutor  ³Jeferson Silva      º Data ³  12/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para criar o aHeader                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaHeader()

aHeader		:={}
aCpoEnchoice:={}
aAltEnchoice:={}

dbSelectArea("SX3")
dbSetorder(1)

dbSeek(cAlias2)
While !Eof() .And. x3_arquivo == cAlias2
	
	If x3uso(x3_usado) .and. cnivel >= x3_nivel
		//aAdd(aHeader,{Trim(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context})
		If 	x3_campo = 'C6_NSGUI' .and. ;
			(( cEmpAnt == '01' .and. cFilAnt == '020001') .or. ( cEmpAnt == '02' .and. cFilAnt == '010001'))
			aAdd(aHeader,{Trim(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,".T.",x3_usado,x3_tipo,x3_arquivo,x3_context})
		Else
			aAdd(aHeader,{Trim(x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,".F.",x3_usado,x3_tipo,x3_arquivo,x3_context})
		Endif
	Endif
	
	dbSkip()
	
End

dbSeek(cAlias1)
While !Eof() .And. x3_arquivo == cAlias1
	
	If x3uso(x3_usado) .and. cnivel >= x3_nivel
		aAdd(aCpoEnchoice,x3_campo)
		If 	x3_campo = 'C5_TRANS'   .Or.;
			x3_campo = 'C5_PESOL' .Or.;
			x3_campo = 'C5_PBRUTO' .Or.;
			x3_campo = 'C5_VOLUME1' .Or.;
			x3_campo = 'C5_VOLUME2' .Or.;
			x3_campo = 'C5_VOLUME3' .Or.;
			x3_campo = 'C5_VOLUME4' .Or.;
			x3_campo = 'C5_ESPECI1' .Or.;
			x3_campo = 'C5_ESPECI2' .Or.;
			x3_campo = 'C5_ESPECI3' .Or.;
			x3_campo = 'C5_ESPECI4' .Or.;
			x3_campo = 'C5_VLRFRET' .Or.;
			x3_campo = 'C5_OBSERV1' .Or.;
			x3_campo = 'C5_FRETE'
			
			aAdd(aAltEnchoice,x3_campo)
			
		Endif
	Endif
	
	dbSkip()
	
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaCols  ºAutor  ³Jeferson Silva      º Data ³  12/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para criar o aCols                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaCols(nOpc)

Local nQtdcpo := 0
Local i		  := 0
Local nCols   := 0

Local nPNSGui	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_NSGUI"})
Local nPNumSeri	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_NUMSERI"})
Local nPProdut	:= aScan(aHeader,{|x| AllTrim(x[2]) == "C6_PRODUTO"})

nQtdcpo := len(aHeader)
aCols	:= {}
aAlt 	:= {}


dbSelectarea(cAlias2)
dbSetorder(1)
dbSeek(xFilial(cAlias2)+(cAlias1)->C5_NUM)
While !Eof() .And. (cAlias2)->C6_FILIAL == xFilial(cAlias2) .and. (cAlias2)->C6_NUM == (cAlias1)->C5_NUM
	
	aAdd(aCols,array(nQtdcpo+1))
	nCols++
	
	For i:= 1 To nQtdcpo
		If aHeader[i,10] <> "V"
			aCols[nCols,i] := Fieldget(Fieldpos(aHeader[i,2]))   
			IF aHeader[i,2] = "C6_NSGUI" .and. ;
			(( cEmpAnt == '01' .and. cFilAnt == '020001') .or. ( cEmpAnt == '02' .and. cFilAnt == '010001'))
	            lFazNum  := .f.
                dbSelectArea('SB1')
                dbSetOrder(1)
                dbSeek(xFilial('SB1')+(cAlias2)->C6_PRODUTO,.f.)
                If SB1->B1_GUINUM == 'S'
	               	lFazNum := .t.
                EndIf
				dbSelectarea(cAlias2)
				dbSetorder(1)

				If Empty(aCols[nCols,i]) .and. Altera .and. lFazNum
					
					//tarasconi em 13.11.2013 - tratamento para pegar o maior número usado na base pois do modo anterior ele ficava pulando a numeração, desperdiçando numeração.
					cQuery	:= "select max( C6_NSGUI ) C6_NSGUI"
					cQuery	+= " from " + RetSqlName( 'SC6' ) + " SC6"
					cQuery	+= " where C6_FILIAL = '" + xFilial( 'SC6' ) + "'"
					cQuery	+= " and SC6.D_E_L_E_T_ = ' '"
					
					dbUseArea( .t., 'TOPCONN', TCGenQry(,,cQuery), 'SC6TMP', .f., .t. )
					
					// tratado por Luciano Correa em 30/12/13... último guindaste enviado pelo sistema anterior 0689511213...
					cRet	:= If( Empty( SC6TMP->C6_NSGUI ), '068952', Soma1( SubStr(SC6TMP->C6_NSGUI,1,6), 6) )
					
					SC6TMP->( dbCloseArea() )
					dbSelectarea(cAlias2)					
					
					cAuxNSGUI 		:= cRet //GetMV("ES_NSGUI")
					aCols[nCols,i] 	:= cAuxNSGUI + SubStr(Dtos(dDatabase),5,2) + SubStr(Dtos(dDatabase),3,2)
					//PutMV("ES_NSGUI",Soma1(cAuxNSGUI))
				Endif
			Endif
		Else
			aCols[nCols,i] := Criavar(aHeader[i,2],.T.)
		Endif
	Next i
	
	// preenche o C6_NUMSERI para permitir geração da base instalada (Assistência Técnica)...
	aCols[nCols,nPNumSeri] 	:= aCols[nCols,nPNSGui]
	
	aCols[nCols,nQtdcpo+1] := .F.
	aAdd(aAlt,Recno())
	
	dbSelectarea(cAlias2)
	dbSkip()
	                                                  
End

// Para não permitir incluir linhas
nLinhas := Len(aCols)

Return

//Criando a função AltDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Altdados  ºAutor  ³Jeferson Silva      º Data ³  12/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de Alteracao dos Dados                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Altdados()

Local bcampo := { |nfield| field(nfield) }
Local i:= 0
Local y:= 0
Local nitem := 0

Procregua(Len(aCols)+fCount())

dbSelectarea(cAlias1)

Reclock(cAlias1,.F.)
For i:= 1 To fCount()
	IncProc()
	Fieldput(i,M->&(EVAL(BCAMPO,i)))
Next i
Msunlock()

dbSelectarea(cAlias2)
dbSetorder(1)

nItem := Len(aAlt)+1

For i:=1 To Len(aCols)
	If i<=Len(aAlt)
		dbGoto(aAlt[i])
		Reclock(cAlias2,.F.)
		For y:= 1 To Len(aHeader)
			Fieldput(Fieldpos(Trim(aHeader[y,2])),aCols[i,y])
		Next y
		Msunlock()
	Endif
Next i

Return

User function Md3TudOk()
	lRet := .T. 
Return(lRet)
