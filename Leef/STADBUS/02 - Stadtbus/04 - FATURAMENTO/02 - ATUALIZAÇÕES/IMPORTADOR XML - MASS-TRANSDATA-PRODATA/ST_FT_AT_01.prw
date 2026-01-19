#INCLUDE "PRTOPDEF.CH"

User Function STFTAT01(cFilSZ5)

Local	cArqTrb, cIndice1
Local	i
Private	oBrowse
Private	aRotina		:= MenuDef()
Private	cCadastro	:= "FECHAMENTO DO CAIXA - REGISTROS IMPORTADOS"
Private	aCampos		:=	{}, aColumn	:=	{}, aFields	:=	{},	aSeek	:=	{},	aValores	:=	{},	aFieFilter	:=	{},	aYesField	:=	{}
Private nOrdInd		:=	0, nPosCpo	:=	0

// Instanciamento da Classe de Browse
oBrowse := FWMBrowse():New()

// Definição da tabela do Browse
//Array contendo os campos da tabela temporária
Private	aYesField	:=	{	"Z5_COD","Z5_MAT","Z5_DMAT","Z5_DATA","Z5_CARRO","Z5_LINHA","Z5_ROLETAI","Z5_ROLETAF","Z5_VTINFOR","Z5_VLRARR","Z5_VT_ELET","Z5_ISENTOS",;
							"Z5_VLPSG","Z5_VLRCAIX","Z5_DIFVLR","Z5_DIFVALE","Z5_KMINI","Z5_KMFIM" }
dbSelectArea("SX3")
dbSetOrder(1)
dbGoTop()
If dbSeek("SZ501")
	While	!EOF("SX3")	.And.	SX3->X3_ARQUIVO	=	'SZ5'
		//For	n	=	1	To	Len(aYesField)
		nPosCpo	:=	Ascan(aYesField,{|x| x = AllTrim(SX3->X3_CAMPO)})
		If nPosCpo	>	0
			If	AllTrim(SX3->X3_CAMPO)	=	aYesField[ nPosCpo ]
				AAdd(aCampos,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
				//	Colunas que serão exibidas
				If	AllTrim(SX3->X3_CAMPO)	=	"Z5_VTINFOR"	.Or.	AllTrim(SX3->X3_CAMPO)	=	"Z5_VLRARR"	.Or.;
					AllTrim(SX3->X3_CAMPO)	=	"Z5_VT_ELET"	.Or.	AllTrim(SX3->X3_CAMPO)	=	"Z5_KMINI"	.Or.	AllTrim(SX3->X3_CAMPO)	=	"Z5_KMFIM"
					AAdd(aFields,{SX3->X3_TITULO,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
				Else
					AAdd(aFields,{SX3->X3_TITULO,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
				EndIf
				//Campos que irão compor o combo de pesquisa na tela principal
				Do Case
					Case	AllTrim(SX3->X3_CAMPO)	=	"Z5_COD"
						AAdd(aSeek,{SX3->X3_CAMPO  	, {"",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_CAMPO,SX3->X3_PICTURE},Len(aSeek) + 1, .T. } )
					Case	AllTrim(SX3->X3_CAMPO)	=	"Z5_DMAT"
						AAdd(aSeek,{SX3->X3_CAMPO  	, {"",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_CAMPO,SX3->X3_PICTURE},Len(aSeek) + 1, .T. } )
					Case	AllTrim(SX3->X3_CAMPO)	=	"Z5_DATA"
						AAdd(aSeek,{SX3->X3_CAMPO  	, {"",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_CAMPO,SX3->X3_PICTURE},Len(aSeek) + 1, .T. } )
					Case	AllTrim(SX3->X3_CAMPO)	=	"Z5_CARRO"
						AAdd(aSeek,{SX3->X3_CAMPO  	, {"",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_CAMPO,SX3->X3_PICTURE},Len(aSeek) + 1, .T. } )
				EndCase
				//Campos que irão compor a tela de filtro
				Aadd(aFieFilter,{SX3->X3_CAMPO,SX3->X3_TITULO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
			EndIf
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	Enddo
EndIf

//Criar arquivo temporário
cArqTrb   := CriaTrab(aCampos,.T.)
//Antes de criar a tabela, verificar se a mesma já foi aberta
If (Select("TRB") <> 0)
	dbSelectArea("TRB")
	TRB->(dbCloseArea ())
Endif
//Criar e abrir a tabela
dbUseArea(.T.,,cArqTrb,"TRB",Nil,.F.)

//Definir indices da tabela
dbSelectArea("SIX")
dbSetOrder(1)
dbGoTop()
If dbSeek("ZS51",.F.)
	While	!EOF("SIX")	.And.	SIX->INDICE	=	'SZ5'
		Do	Case
				Case	SIX->ORDEM	=	1
					cIndice1 := Alltrim(CriaTrab(,.F.))
					cIndice1 := Left(cIndice1,5)+Right(cIndice1,2)+"A"
					If File(cIndice1+OrdBagExt())
						FErase(cIndice1+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice1, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice1+OrdBagExt())
				Case	SIX->ORDEM	=	2
					cIndice2 := Alltrim(CriaTrab(,.F.))
					cIndice2 := Left(cIndice2,5)+Right(cIndice2,2)+"A"
					If File(cIndice2+OrdBagExt())
						FErase(cIndice2+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice2, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice2+OrdBagExt())
				Case	SIX->ORDEM	=	3
					cIndice3 := Alltrim(CriaTrab(,.F.))
					cIndice3 := Left(cIndice3,5)+Right(cIndice3,2)+"A"
					If File(cIndice3+OrdBagExt())
						FErase(cIndice3+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice3, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice3+OrdBagExt())
				Case	SIX->ORDEM	=	4
					cIndice4 := Alltrim(CriaTrab(,.F.))
					cIndice4 := Left(cIndice4,5)+Right(cIndice4,2)+"A"
					If File(cIndice4+OrdBagExt())
						FErase(cIndice4+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice4, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice4+OrdBagExt())
				Case	SIX->ORDEM	=	5
					cIndice5 := Alltrim(CriaTrab(,.F.))
					cIndice5 := Left(cIndice5,5)+Right(cIndice5,2)+"A"
					If File(cIndice5+OrdBagExt())
						FErase(cIndice5+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice5, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice5+OrdBagExt())


				Case	SIX->ORDEM	=	6
					cIndice6 := Alltrim(CriaTrab(,.F.))
					cIndice6 := Left(cIndice6,5)+Right(cIndice6,2)+"A"
					If File(cIndice6+OrdBagExt())
						FErase(cIndice6+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice6, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice6+OrdBagExt())
				Case	SIX->ORDEM	=	7
					cIndice7 := Alltrim(CriaTrab(,.F.))
					cIndice7 := Left(cIndice7,5)+Right(cIndice7,2)+"A"
					If File(cIndice7+OrdBagExt())
						FErase(cIndice7+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice7, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice7+OrdBagExt())
				Case	SIX->ORDEM	=	8
					cIndice8 := Alltrim(CriaTrab(,.F.))
					cIndice8 := Left(cIndice8,5)+Right(cIndice8,2)+"A"
					If File(cIndice8+OrdBagExt())
						FErase(cIndice8+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice8, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice8+OrdBagExt())
				Case	SIX->ORDEM	=	9
					cIndice9 := Alltrim(CriaTrab(,.F.))
					cIndice9 := Left(cIndice9,5)+Right(cIndice9,2)+"A"
					If File(cIndice9+OrdBagExt())
						FErase(cIndice9+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice9, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice9+OrdBagExt())
				Case	SIX->ORDEM	=	10
					cIndice10 := Alltrim(CriaTrab(,.F.))
					cIndice10 := Left(cIndice10,5)+Right(cIndice10,2)+"A"
					If File(cIndice10+OrdBagExt())
						FErase(cIndice10+OrdBagExt())
					EndIf
					/*Criar indice*/
					IndRegua("TRB", cIndice10, AllTrim(SIX->CHAVE)	,,, Alltrim(SIX->DESCRICAO))
					dbClearIndex()
					dbSetIndex(cIndice10+OrdBagExt())
			EndCase
	Enddo
EndIf
//	Define dados da tabela	
cQryTrb	:=	"	SELECT	Z5_COD,Z5_MAT,RTRIM(RA_NOME) AS 'RA_NOME',Z5_DATA,Z5_CARRO,Z5_LINHA,Z5_ROLETAI,Z5_ROLETAF,Z5_VTINFOR,Z5_VLRARR,Z5_VT_ELET,Z5_ISENTOS,	"
cQryTrb	+=	"			Z5_VLPSG,Z5_VLRCAIX,Z5_DIFVLR,Z5_DIFVALE,Z5_KMINI,Z5_KMFIM	"
cQryTrb	+=	"	FROM	"	+	RetSqlName("SZ5")	+	","	+	RetSqlName("SRA")
cQryTrb	+=	"	WHERE	Z5_FILIAL	=	'"	+	xFilial("SZ5")	+	"'	"
cQryTrb	+=	"	AND		"	+	cFilSZ5	+	"	"
cQryTrb	+=	"	AND		RA_FILIAL	=	Z5_FILIAL	"
cQryTrb	+=	"	AND		RA_MAT		=	Z5_MAT	"
cQryTrb	+=	"	AND		"	+	RetSqlName("SZ5")	+	".D_E_L_E_T_	=	''	"
cQryTrb	+=	"	AND		"	+	RetSqlName("SRA")	+	".D_E_L_E_T_	=	''	"

//popular a tabela
aValores := U_Qry2Array(cQryTrb)

For i:= 1 to len(aValores)
	If RecLock("TRB",.t.)
		TRB->Z5_COD		:=	aValores[i,01]
		TRB->Z5_MAT		:=	aValores[i,02]
		TRB->Z5_DMAT   	:=	aValores[i,03]
		TRB->Z5_DATA	:=	aValores[i,04]
		TRB->Z5_CARRO	:=	aValores[i,05]
		TRB->Z5_LINHA	:=	aValores[i,06]
		TRB->Z5_ROLETAI	:=	aValores[i,07]
		TRB->Z5_ROLETAF	:=	aValores[i,08]
		TRB->Z5_VTINFOR	:=	aValores[i,09]
		TRB->Z5_VLRARR	:=	aValores[i,10]
		TRB->Z5_VT_ELET	:=	aValores[i,11]
		TRB->Z5_ISENTOS	:=	aValores[i,12]
		TRB->Z5_VLPSG	:=	aValores[i,13]
		TRB->Z5_VLRCAIX	:=	aValores[i,14]
		TRB->Z5_DIFVLR	:=	aValores[i,15]
		TRB->Z5_DIFVALE	:=	aValores[i,16]
		TRB->Z5_KMINI	:=	aValores[i,17]
		TRB->Z5_KMFIM	:=	aValores[i,18]
		MsUnLock()
	Endif
Next
dbSelectArea("TRB")
TRB->(DbGoTop())

//	Criar o Objeto
oBrowse := FWmBrowse():New()
oBrowse:SetAlias( "TRB" )
oBrowse:SetDescription( cCadastro )
//oBrowse:SetSeek( .T.,aSeek )
oBrowse:SetTemporary( .T. )
oBrowse:SetLocate()
oBrowse:SetUseFilter( .T. )
//oBrowse:SetDBFFilter( .T. )
//oBrowse:SetFilterDefault( cFilSE5 ) //Exemplo de como inserir um filtro padrão >>> "TR_ST == 'A'"
oBrowse:SetFieldFilter( aFieFilter )

//	Colunas que serão exibidas
//	aColumn,{SX3->X3_CAMPO,SX3->X3_TITULO,SX3->X3_ORDEM,SX3->X3_PICTURE,1,SX3->X3_TAMANHO,SX3->X3_DECIMAL}
//For	n = 1	To Len(aColumn)
	//oBrowse:SetColumns( aColumn[ n ])
//Next

//For	nZ = 1	To Len(aFields)
//	oBrowse:SetFields( aFields[ nZ ])
//Next

oBrowse:SetFields( aFields )

// Definição da legenda
//oBrowse:AddLegend( "ZA0_TIPO=='1'", "YELLOW", "Autor"  )
//oBrowse:AddLegend( "ZA0_TIPO=='2'", "BLUE"  , "Interprete"  )



// Opcionalmente pode ser desligado a exibição dos detalhes
//oBrowse:DisableDetails()

// Ativação da Classe
oBrowse:Activate()

Return NIL
///////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function MenuDef()
	Local aArea		:= GetArea()
	Local aRotina 	:= {}
	
	AADD(aRotina, {"Visualizar"		, "U_STFTAT_1( 1,n )"	, 0, 2})
	AADD(aRotina, {"Pesquisar"		, "PesqBrw"			, 0, 1})
	AADD(aRotina, {"Alterar"		, "U_STFTAT_1(2,TRB->Z5_FILIAL,TRB->Z5_CODIGO)"	, 0, 4})
	AADD(aRotina, {"Excluir"		, "U_STFTAT_1(3,TRB->Z5_FILIAL,TRB->Z5_CODIGO)"	, 0, 5})
	
Return( aRotina )
///////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////
User Function STFTAT_1(nOp,cZ5Fil,cZ5Cod)
	Local aArea		:= GetArea()
	Alert("TRB->Z5_FILIAL + TRB->Z5_CODIGO: " + cZ5Fil + cZ5Cod)
	Alert('nOp:' + StrZero(nOp,2))
Return()
