// Fonte Leef para tratar os casos de RA de representando no uso para PV de cliente.
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

/* Exemplo 01: Forma correta para informar os campos para Inclusão de um título de tipo RA que gera movimentação bancária.*/
//Teste de inclusão
User Function LFfn040(aSE1INC)
	LOCAL aArray := {}
	PRIVATE lMsErroAuto := .F.
// PREPARE ENVIRONMENT EMPRESA "T1" FILIAL "D MG 01" MODULO "FIN" TABLES "SE1","SE5","SA1","SA2"
	Conout("----Inicio da Rotina Automatica!------ LFfn040() - FINA040")
	aArray := { { "E1_PREFIXO"  , "AUT"             , NIL },;
		{ "E1_NUM"      , "000004"          , NIL },;
		{ "E1_TIPO"     , "RA"              , NIL },;
		{ "E1_NATUREZ"  , "000001"          , NIL },;
		{ "E1_CLIENTE"  , "000001"          , NIL },;
		{ "E1_LOJA"     , "01"              , NIL },;
		{ "E1_EMISSAO"  , CtoD("06/07/2018"), NIL },;
		{ "E1_VENCTO"   , CtoD("06/07/2018"), NIL },;
		{ "E1_VENCREA"  , CtoD("06/07/2018"), NIL },;
		{ "CBCOAUTO"    , "341"             , NIL },;
		{ "CAGEAUTO"    , "0001"            , NIL },;
		{ "CCTAAUTO"    , "00001"           , NIL },;
		{ "E1_VALOR"    , 600               , NIL }}
	MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
	If lMsErroAuto
		MostraErro()
	Else
		Conout("Título incluído com sucesso!")
	Endif
	RESET ENVIRONMENT
Return


// BAIXAS 
Static Function LFfn070()
	Local aBaixa := {}
	Private lMsErroAuto:= .F.
	dbSelectArea("SE1")
	SE1->(dbSetOrder(1))
	SE1->(dbGoTop())
	conout("----- Baixa de Titulo --- LFfn")
	aBaixa := {{"E1_PREFIXO" ,"TW5" ,Nil },;
		{"E1_NUM" ,"XX1000001" ,Nil },;
		{"E1_TIPO" ,"NF " ,Nil },;
		{"E1_CLIENTE" ,"0023 " ,Nil },;
		{"E1_LOJA" ,'01' ,Nil },;
		{"E1_NATUREZ" ,"NAT_FK " ,Nil },;
		{"E1_PARCELA" ," " ,Nil },;
		{"AUTMOTBX" ,"001" ,Nil },;
		{"CBANCO" ,"237" ,Nil },;
		{"CAGENCIA" ,"1010 " ,Nil },;
		{"CCONTA" ,"10101 " ,Nil },;
		{"AUTDTBAIXA" ,CtoD("03/08/2018") ,Nil },;
		{"AUTDTCREDITO",CtoD("03/08/2018") ,Nil },;
		{"AUTHIST" ,"TESTE CADASTRO 002000002 " ,Nil },;
		{"AUTJUROS" ,0 ,Nil,.T.}}
	//{"NVALREC" ,560,Nil }}
	MSExecAuto({|x,y,b,a| Fina070(x,y,b,a)},aBaixa,6,.F.,5) //3 - Baixa de Título, 5 - Cancelamento de baixa, 6 - Exclusão de Baixa.
	If lMsErroAuto
		MostraErro()
	Else
		conout("BAIXADO COM SUCESSO!" + E1_NUM)
	Endif
	RESET ENVIRONMENT
Return


/*
Observação
Este parâmetro não obedece a sequência de baixa gravada na tabela SE5, portanto, em um cenário com 4 baixas parciais, por exemplo, ao cancelar a segunda baixa (parâmetro igual a 2) e em seguida, for opção do usuário, cancelar a terceira baixa, o parâmetro deve ser passado com o valor 2 novamente, pois a baixa anteriormente cancelada não é mais considerada na sequência de baixas, a rotina considera uma nova sequência, de 1 a 3, sendo a primeira baixa equivalente a 1, a terceira baixa equivalente a 2 e a quarta baixa equivalente a 3.
Lembrando a apenas que o exemplo contido no TDN:
http://tdn.totvs.com/pages/releaseview.action?pageId=6070728
Trata apenas a Baixa simples do processo não prevendo a sequência caso tenha essa necessidade utilizar o exemplo especifico neste documento , validando as boas praticas de programação no caso de utilizar todos os parâmetros da função do MSExecAuto({|x,y,b,a| Fina070(x,y,b,a)},aBaixa,6,.F.,5) é necessário ajustar o mesmo neste exemplo estamos utilizando o quatros parâmetros dessa forma foi acrescentado caracteres (b,a) assim o sistema entender a sequencia de parâmetros passados.
Parâmetros utilizados pela FINA070:
xAutoCab: É possivel informar o array com os dados referentes ao título a ser baixado e as informações necessárias para esta baixa, como por exemplo data da baixa, data de crédito, etc.
nOpc: Opção que está sendo realizada no fonte, como por exemplo: baixa, cancelamento de baixa, etc.
nOpbaixa: Variável que determina qual baixa ou cancelamento de baixa será executado no caso a sequência a ser considerada.
lNoMbrowse: Variável lógica que informa se deve ou não ser apresentado o Browse da rotina FINA070.
Conteúdos do nOpc: 3 - Baixa de Título, 5 - Cancelamento de baixa, 6 - Exclusão de Baixa.
*/

User function LFfn620(cFilSE1,cE1_Pref,cE1_Num,cE1_Cliente,cE1_Loja,cFilDest)
	Local aCab := {}
	Private lMsErroAuto := .F.
// 	RPCSETENV("T1", "D MG 01", "teste", "123", "FIN", "FINA620")
	If SE1->( dbSeek( cFilSE1+cE1_Pref+cE1_Num+" "+"NF"))
		//aadd(aCab, {"E6_FILDEB",cFilDest})
		aadd(aCab, {"E6_CLIENTE",cE1_Cliente})
		aadd(aCab, {"E6_LOJA",cE1_Loja})
		aadd(aCab, {"AUTHISTDEB","Teste"})
        //Inclusao de Solicitação de transferencia
		MSExecAuto({|a, b| FINA620(a,b)}, aCab,3)
		If lMsErroAuto
			mostraerro()
		Else
			MsgStop("Processo realizado com sucesso.")
		EndIf
	Else
		MsgStop("Titulo não encontrado.")
	EndIf
Return



User Function LFfn630(cFilDest,cNumSol)
Local aSolict := {}
Local cChave  := cFilDest+cNumSol
Local lMsErroAuto := .F.
Local lRet := .F. 
DbSelectArea("SE6")
DbSetOrder(3)
DbGoTop()
If   SE6->(DbSeek(cChave,.T.))
    aSolict :=  {{"E6_NUMSOL" ,cNumSol ,Nil}}
    MSExecAuto({|x,y| Fina630(x,y)},aSolict,3)
    If  lMsErroAuto
        MostraErro()
    Else
        MsgAlert("OK")
    Endif
Else
    MsgAlert("Registro não encontrado")
EndIf
Return(lRet)
