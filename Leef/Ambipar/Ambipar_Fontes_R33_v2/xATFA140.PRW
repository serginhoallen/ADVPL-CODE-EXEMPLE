#Include "Protheus.ch"

// 17/08/2009 - Ajuste para filiais com mais de 2 caracteres.

/*/
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪勘?
北矲uncao    ?ATFA140    ?Autor ?Alice Yamamoto        ?Data ?08.06.00 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪幢?
北矰escricao ?Alteracao de Centro de Custo                                 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砋so       ?SIGAATF                                                      潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪俦?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
*/
//Atualiza玢o 2021.05.11. Eurai Rapelli - #69228 - Customizacao rotina Ativo Fixo - Alteracao no Centro de custo (No 20210510617193)
User Function xATFA140()
Private aPos    :=      {  8,  4, 11, 74 }
Private aRotina := MenuDef()

//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
//?Define o cabecalho da tela de atualizacoes                                ?
//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
Private cCadastro := OemtoAnsi('*Alteracao de Centro de Custos')  
 
ATFXKERNEL()

//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
//?Endereca a funcao de BROWSE                                               ?
//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
mBrowse( 6, 1,22,75,"SN1") 

Return

/*/
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪勘?
北矲un噭o    ?AF140Cus   ?Autor ?Vinicius Barreira     ?Data ?03/08/93 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪幢?
北矰escri噭o ?Transferencia de centro de custo                             潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?Uso      ?Generico                                                     潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪俦?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
*/
Static Function AF140CUS(cAlias,nReg,nOpc)
Local aSays := {}, aButtons := {}
Local nOpca := 0  

Pergunte("AFA140",.F. )
//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
//?Verifica as perguntas selecionadas                                  ?
//?mv_par01         // Para o Centro de Custo                          ?
//?mv_par02         // Do Cigo Base                                  ?
//?mv_par03         // Do Cigo Item                                  ?
//?mv_par04         // At?o Cigo Base                               ?
//?mv_par05         // At?o Cigo Item                               ?
//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
AADD(aSays,OemToAnsi( 'Este programa tem o objetivo de alterar os Centros' ) ) 
AADD(aSays,OemToAnsi( 'de Custos dos bens de acordo com os par僲etros esco' ) )  
AADD(aSays,OemToAnsi( 'lhidos. O Centro de Custo alterado ser?o referente' ) ) 
AADD(aSays,OemToAnsi( 'a conta contabil do bem.' ) ) 

//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
//?Inicializa o log de processamento                            ?
//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁
ProcLogIni( aButtons )

AADD(aButtons, { 5,.T.,{|| Pergunte("AFA140",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( Af140Base() .And. Af140CCusto(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons ,,,370)

If nOpca == 1     
	//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
	//?Atualiza o log de processamento   ?
	//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
	ProcLogAtu("INICIO")
	Processa({|lEnd| xAF140PROC()} ) 
	//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
	//?Atualiza o log de processamento   ?
	//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
	ProcLogAtu("FIM")	
Endif

/*/
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪勘?
北矲un嚻o    ?AF140PROC  ?Autor ?Vinius Barreira     ?Data ?05/01/96 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪幢?
北矰escri嚻o ?Efetua a altera嚻o dos c.custos e ativa gauge                潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?Uso      ?SIGAATF                                                      潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪俦?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
*/
Static Function xAF140PROC()
Local lAf140Grv := ExistBlock("AF140GRV")
Local lCcdp	    := GetMv("MV_ATFCCDP",.F.,.F.)

Local lCanSave		:= .T.
Local lUserSave		:= .T.
Local lCentered		:= .T.
Local aPergs		:= {}
Local aRetParam		:= {}

Local nI			:= 00
Local aParans 		:= {}



For nI := 01 to 05
	aAdd( aParans, { "MV_PAR"+StrZero(nI,02), &("MV_PAR"+StrZero(nI,02)) } )
Next nI 


//Atualiza玢o 2021.05.11. Eurai Rapelli - #69228 - Customizacao rotina Ativo Fixo - Alteracao no Centro de custo (No 20210510617193)
aAdd( aPergs, { 1, "Para it閙 cont醔il:"      , Replic(' ',TAMSX3("CTD_ITEM")[1]), "", "", "CTD", "", 60, .F. } )
aAdd( aPergs, { 1, "Para classe de valor:"    , Replic('z',TAMSX3("CTH_CLVL")[1]), "", "", "CTH", "", 60, .F. } )
If !ParamBox( aPergs , "Par鈓etros" , @aRetParam , { || .T. } , , lCentered , 0 , 0 , , 'xATFA140' , lCanSave , lUserSave )
    Return
Endif
MV_PAR20    := aRetParam[01]
MV_PAR21    := aRetParam[02]

For nI := 01 to Len(aParans)
	&(aParans[nI,01]) := aParans[nI,02]
Next nI


//Posiciona no primeiro registro
dbSelectArea("SN1")
dbSetOrder(1)
dbSeek(xFilial("SN1")+mv_par02+mv_par03,.T.)
//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
//?Inicia a prote噭o do processo via TTS              ?
//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁
Begin Transaction

//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
//?Altera no Arquivo de informa嚁es cont燽eis - SN3   ?
//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁
Procregua(SN3->(Recc()))
dbSelectArea("SN3")
dbSetOrder(1)
dbSeek(xFilial("SN3")+mv_par02+mv_par03,.T.)
While !Eof() .and. SN3->N3_FILIAL==xFilial("SN3") .And. SN3->N3_CBASE + SN3->N3_ITEM <= mv_par04 + mv_par05
	Incproc()

	If VAL(SN3->N3_BAIXA) > 0
		dbSkip()
		Loop
	Endif

    // If SN3->N3_SUBCCON <= MV_PAR20 .OR. SN3->N3_SUBCCON >= MV_PAR21
    //     dbSkip()
    //     Loop
    // Endif
    // If SN3->N3_CLVLCON <= MV_PAR22 .OR. SN3->N3_CLVLCON >= MV_PAR23
    //     dbSkip()
    //     Loop
    // Endif

	RecLock("SN3")
	SN3->N3_CCUSTO 	:= mv_par01
	SN3->N3_CUSTBEM	:= mv_par01
	SN3->N3_SUBCCON := MV_PAR20
	SN3->N3_CLVLCON := MV_PAR21

	//Caso o N3_CCDESP esteja configurado para receber o mesmo valor, atribui o novo C. Custo
	If lCcdp	
		SN3->N3_CCDESP := mv_par01
	Endif
	
	If lAf140Grv
		ExecBlock("AF140GRV",.F.,.F.)
	Endif

	msUnlock()
	dbSkip()
Enddo
End Transaction

Return

/*/
苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪勘?
北矲un噭o    矨f140Base ?Autor ?Alice Yamamoto        ?Data ?08.06.00 潮?
北媚哪哪哪哪呐哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪幢?
北矰escri噭o ?Verifica se a faixa cigo ?v爈ida                        潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砈intaxe   ?af140Base()                                                潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砅arametros?                                                           潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?Uso      ?SIGAATF                                                    潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪俦?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
*/
Static Function Af140Base()
Local lRet := .T.

If mv_par02+mv_par03 > mv_par04 + mv_par05
	HELP(" ",1,"AFA140Meno")
	lREt := .F.
Endif

Return lRet

/*/
苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪穆哪哪哪穆哪哪哪哪哪哪哪哪哪哪哪穆哪哪哪履哪哪哪哪目北
北矲un噭o    矨f140CCusto?Autor ?Alice Yamamoto        ?Data ?08.06.00 潮?
北媚哪哪哪哪呐哪哪哪哪哪牧哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪牧哪哪哪聊哪哪哪哪拇北
北矰escri噭o ?Verifica se a faixa cigo ?v爈ida                         潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北砈intaxe   ?af140Base()                                                 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北砅arametros?                                                            潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?Uso      ?SIGAATF                                                     潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁北
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
*/
Static Function Af140CCusto()

Return NaoVazio(mv_par01) .And. Ctb105Cc(@mv_par01)

/*/
苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪勘?
北砅rograma  矼enuDef   ?Autor ?Ana Paula N. Silva     ?Data ?0/12/06 潮?
北媚哪哪哪哪呐哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪幢?
北矰escri噮o ?Utilizacao de menu Funcional                               潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砇etorno   矨rray com opcoes da rotina.                                 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砅arametros砅arametros do array a Rotina:                               潮?
北?         ?. Nome a aparecer no cabecalho                             潮?
北?         ?. Nome da Rotina associada                                 潮?
北?         ?. Reservado                                                潮?
北?         ?. Tipo de Transa噭o a ser efetuada:                        潮?
北?         ?	1 - Pesquisa e Posiciona em um Banco de Dados     潮?
北?         ?   2 - Simplesmente Mostra os Campos                       潮?
北?         ?   3 - Inclui registros no Bancos de Dados                 潮?
北?         ?   4 - Altera o registro corrente                          潮?
北?         ?   5 - Remove o registro corrente do Banco de Dados        潮?
北?         ?. Nivel de acesso                                          潮?
北?         ?. Habilita Menu Funcional                                  潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪穆哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?  DATA   ?Programador   矼anutencao efetuada                         潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?         ?              ?                                           潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪俦?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
/*/
Static Function MenuDef()
Local aRotina := { 	{ OemtoAnsi('Pesquisar'), "AxPesqui"         , 0 , 1},; //""
                     	{ OemtoAnsi('Visualizar'), "VIEWDEF.ATFA012 ", 0 , 2},; //""
                     	{ OemtoAnsi('Alt.C.Custo'), "StaticCall(xATFA140,AF140Cus)"         , 0 , 4} } //""
Return(aRotina)
//Teste RdMake user function.
