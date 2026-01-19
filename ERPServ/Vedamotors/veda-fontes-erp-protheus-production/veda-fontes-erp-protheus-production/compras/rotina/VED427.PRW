#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427      บAutor  Willian Wamser    บ Data ณ  29/07/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela para inserir dados na tabela Z43010.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED427()
	
    Local cFiltro   := ""
    Local aCores  := {{ 'Z43->Z43_RESOLV=="S"' , 'DISABLE'  },;    
                       { 'Z43->Z43_RESOLV=="N"' , 'ENABLE' }}    

	Private cCadastro := "Garantia Incosistente"
	Private aRotina := {} 
    

	Public _cQual := "Z43"

	VED427DEF()

	DbSelectArea("Z43")
	DbGoTop()

	MBrowse(,,,,"Z43",,,,,,aCores,,,,,,,,cFiltro)
    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do para criar o menu.            		              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VED427DEF()

	AADD(aRotina, {"Pesquisar"	, "AxPesqui", 0, 1 })
	AADD(aRotina, {"Visualizar"	, "AxVisual", 0, 2 })
	AADD(aRotina, {"Incluir"	, "U_VD427IN()", 0, 3 })
	AADD(aRotina, {"Alterar"	, "U_VD427AL()", 0, 4 })
	AADD(aRotina, {"Excluir"	, "axDeleta", 0, 5 })
    AADD(aRotina, {"Resolver"	, "U_VED427RS()", 0, 7 })
    AADD(aRotina, {"Legenda"	, "U_VED427LG()", 0, 7 })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Legenda da mBrowse.                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED427LG()

	Local aSituacoes := {}

	aAdd(aSituacoes,{"BR_VERDE"   	,OemToAnsi("Garantia nใo resolvida.")})
	aAdd(aSituacoes,{"BR_VERMELHO"	,OemToAnsi("Garantia resolvida.")})
	
	BrwLegenda("Garantia Incosistente - Legenda","Legenda",aSituacoes)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do aParam antes de entrar na tela dos dados.        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED427BF()


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do aParam antes de executar a transa็ใo.            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED427OK()
    Local lRetorno:=.T.

	If(M->Z43_ERRIMP=='N').and.(M->Z43_SEMNOT=='N').and.(M->Z43_SEMFIC=='N').and.(M->Z43_SEMPEC=='N').and.(M->Z43_SMDSGR=='N')
        //Aviso("Garantia Incosistente","Por favor, para poder salvar, escolha a op็ใo 'Sim' para o campo 'Erro Imposto' ou 'Sem Nota' ou 'Sem Ficha' ou 'Sem Ds. Garantia' ou 'Sem Pe็a'.",{"Ok"})
        If(Aviso("Garantia Incosistente","Nenhuma op็ใo de inconsist๊ncia estแ marcada como 'Sim', o registro serแ registrado como resolvido, deseja continuar?",{"Sim","Nใo"})=1)
            M->Z43_RESOLV:='S'
        Else
            lRetorno:=.F.
        EndIf
        
    ElseIf(M->Z43_SEMNOT=='S' .and. AllTrim(M->Z43_DOC)<>'')
        Aviso("Garantia Incosistente","Por favor, para poder salvar, o campo 'Sem Nota' nใo pode estar como 'Sim' e o campo 'Documento' preenchido.",{"Ok"})
        lRetorno:=.F.
    //ElseIf(M->Z43_SEMFIC=='S' .and. M->Z43_SMDSGR=='N')
        //Aviso("Garantia Incosistente","Por favor, para poder salvar, o campo 'Sem Nota' nใo pode estar como 'Sim' e o campo 'Documento' preenchido.",{"Ok"})
        //lRetorno:=.F.
        //M->Z43_SMDSGR:='S'
    EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do aParam durante a transa็ใo.            		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED427TS()
	//MsgAlert("Chamada durante transacao")
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo do aParam ap๓s a transa็ใo.            		      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function VED427AF()

	fWorkFlow()
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo Incluir Registro.                     		      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD427IN(cAlias,nReg,nOpc)
	
	Local aParam:={}

	aAdd( aParam, {|| U_VED427BF() } ) //antes da abertur
	aAdd( aParam, {|| U_VED427OK() } ) //ao clicar no botao okaAdd( aParam, {|| U_Transaction() } ) //durante a transacao
	aAdd( aParam, {|| U_VED427TS() } ) //durante a transa็ใo
	aAdd( aParam, {|| U_VED427AF() } ) //depois da transacao

	AxInclui("Z43",Recno(),3,,,,,,,,aParam)
    MBrChgLoop(.F.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo Alterar Registro.                     		      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VD427AL(cAlias,nReg,nOpc)
	
	Local aParam:={}
    
    DbSelectArea("Z43")
    
    If(Z43->Z43_RESOLV=="S")
        Aviso("Garantia Incosistente","Esse problema de garantia jแ foi resolvido, nใo ้ possํvel editar o registro ap๓s ter sido resolvido.",{"Ok"})
    ElseIf(Z43->Z43_RESOLV=="N")

        aAdd( aParam, {|| U_VED427BF() } ) //antes da abertur
        aAdd( aParam, {|| U_VED427OK() } ) //ao clicar no botao okaAdd( aParam, {|| U_Transaction() } ) //durante a transacao
        aAdd( aParam, {|| U_VED427TS() } ) //durante a transa็ใo
        aAdd( aParam, {|| U_VED427AF() } ) //depois da transacao

        AxAltera("Z43",Recno(),4,,,,,,,,,aParam)
    
    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED427    บAutor  Willian Wamser    บ Data ณ  29/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo criar workflow de aviso de garantia inconsistente.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fWorkFlow()

	Local aDados:={}
	Local cMotivo:=""

    Local cUsuSemNot:=AllTrim(SuperGetMV("VD427USMNT",.F.,"/C/D/"))
    Local cUsuErrImp:=AllTrim(SuperGetMV("VD427UERIP",.F.,"/C/D/"))
    Local cUsuSDSGR:=AllTrim(SuperGetMV("VD427SDSGR",.F.,"/C/D/"))
    Local cUsuUSMFC:=AllTrim(SuperGetMV("VD427USMFC",.F.,"/C/D/"))
    Local cUsuUSMPC:=AllTrim(SuperGetMV("VD427USMPC",.F.,"/C/D/"))
    
    Local lUsuIgual:=U_VD427VPM()()
    
    Local cCliente:=AllTrim(M->Z43_CLIENT)
    Local cContato:=""
    Local cTelefone:=""
    Local aArea:=GetArea()

        DBselectArea("SA1")
        DbSetOrder(1)
        DbSeek(xFilial("SA1")+cCliente)
        If(Alltrim(SA1->A1_CONTATO)<>"")
            cContato:=Alltrim(SA1->A1_CONTATO)
        Else
            cContato:="Sem contato"
        EndIF
        
        If(AllTrim(SA1->A1_TEL)<>"")
            cTelefone:=Iif(AllTrim(SA1->A1_DDD)<>"","("+AllTrim(SA1->A1_DDD)+") "+AllTrim(SA1->A1_TEL),AllTrim(SA1->A1_TEL))
        Else
            cTelefone:="Sem telefone"
        EndIf
        
        RestArea(aArea)

		AAdd(aDados,{"codigo",M->Z43_CODIGO})
		AAdd(aDados,{"cliente",(cCliente+" - "+AllTrim(M->Z43_NCLIEN)+" da loja "+AllTrim(M->Z43_loja))})
        AAdd(aDados,{"telefone",cTelefone})
        AAdd(aDados,{"contato",Lower(cContato)})

		If(lUsuIgual)
            If(M->Z43_SEMNOT=='S')
                cMotivo:="<li>Sem nota.</li>"
            Endif
                        
            If(M->Z43_ERRIMP=='S')
                cMotivo+="<li>Impostos incorretos.</li>"
            Endif
                        
            If(M->Z43_SEMFIC=='S')
                cMotivo+="<li>Sem ficha de garantia.</li>"
            Endif
                        
            If(M->Z43_SEMPEC=='S')
                cMotivo+="<li>Sem pe็a.</li>"
            Endif
                       
            If(M->Z43_SMDSGR=='S')
                cMotivo+="<li>Sem descri็ใo do defeito na ficha de garantia.</li>"
            Endif
            
            AAdd(aDados,{"motivo",AllTrim(cMotivo)})
            AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(cUsuSemNot)))})
       
            U_WorkFlow("Garantia incosistente - "+M->Z43_CODIGO,AllTrim(UsrRetMail(cUsuSemNot)),"WFVD427",aDados)
        
        Else
            
            If(M->Z43_SEMNOT=='S')
    
                cMotivo:="<li>Sem nota.</li>"

                AAdd(aDados,{"motivo",AllTrim(cMotivo)})
                AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(cUsuSemNot)))})
               
                U_WorkFlow("Garantia incosistente - "+M->Z43_CODIGO,AllTrim(UsrRetMail(cUsuSemNot)),"WFVD427",aDados)
            EndIf
            
            If(M->Z43_ERRIMP=='S')
    
                cMotivo:="<li>Impostos incorretos.</li>"
    
                AAdd(aDados,{"motivo",AllTrim(cMotivo)})
                AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(cUsuErrImp)))})
               
                U_WorkFlow("Garantia incosistente - "+M->Z43_CODIGO,AllTrim(UsrRetMail(cUsuErrImp)),"WFVD427",aDados)

            Endif

            If(M->Z43_SEMFIC=='S')
    
                cMotivo:="<li>Sem ficha de garantia.</li>"
                    
                AAdd(aDados,{"motivo",AllTrim(cMotivo)})
                AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(cUsuUSMFC)))})
               
                U_WorkFlow("Garantia incosistente - "+M->Z43_CODIGO,AllTrim(UsrRetMail(cUsuUSMFC)),"WFVD427",aDados)

            Endif

            If(M->Z43_SEMPEC=='S')
    
                cMotivo:="<li>Sem pe็a.</li>"
                
                AAdd(aDados,{"motivo",AllTrim(cMotivo)})
                AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(cUsuUSMPC)))})
               
                U_WorkFlow("Garantia incosistente - "+M->Z43_CODIGO,AllTrim(UsrRetMail(cUsuUSMPC)),"WFVD427",aDados)

            Endif

            If(M->Z43_SMDSGR=='S')
                
                cMotivo:="<li>Sem descri็ใo do defeito na ficha de garantia.</li>"
                    
                AAdd(aDados,{"motivo",AllTrim(cMotivo)})
                AAdd(aDados,{"usuario",Lower(AllTrim(UsrRetName(cUsuSDSGR)))})
               
                U_WorkFlow("Garantia incosistente - "+M->Z43_CODIGO,AllTrim(UsrRetMail(cUsuSDSGR)),"WFVD427",aDados)

            Endif
        
        EndIf

Return

User Function VD427VPM()

    Local cUsuSemNot:=AllTrim(SuperGetMV("VD427USMNT",.F.,"/C/D/"))
    Local cUsuErrImp:=AllTrim(SuperGetMV("VD427UERIP",.F.,"/C/D/"))
    Local cUsuSDSGR:=AllTrim(SuperGetMV("VD427SDSGR",.F.,"/C/D/"))
    Local cUsuUSMFC:=AllTrim(SuperGetMV("VD427USMFC",.F.,"/C/D/"))
    Local cUsuUSMPC:=AllTrim(SuperGetMV("VD427USMPC",.F.,"/C/D/"))

    Local aParametro:={}
    Local i:=1
    Local j:=1
    Local lDiferente:=.F.

    aaDD(aParametro,cUsuSemNot)
    aaDD(aParametro,cUsuErrImp)
    aaDD(aParametro,cUsuSDSGR)
    aaDD(aParametro,cUsuUSMFC)
    aaDD(aParametro,cUsuUSMPC)

    While(i<=len(aParametro).and.lDiferente=.F.)
        
        While(j<=len(aParametro).and.lDiferente=.F.)

            If(i<>j)
                lDiferente:=(aParametro[i]<>aParametro[j])
            EndIf
            j+=1

        EndDo
        j:=1
        i+=1
    
    EndDo

Return !lDiferente

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427      บAutor  Willian Wamser    บ Data ณ  29/07/21    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada nos gatilhos p/ salvar dados da altera็ใo บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED427Alt()

	/*Utilizado e todos os campos editaveis da tela*/
    M->Z43_DTALTE:=Date()
	M->Z43_HRALTE:=Time()
	M->Z43_NUSUAL:=UsrRetName(RetCodUsr())
	
Return UsrRetName(RetCodUsr())

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que monta a tela de resolu็ใo da garantia.		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED427RS()
	
    Private cMemObs:=""
    Private lCkxCoord:=.F.

    DbSelectArea("Z43")

    If(Z43->Z43_RESOLV=="S")
        
        Aviso("Garantia Incosistente","Esse problema de garantia jแ foi resolvido, nใo ้ possํvel adicionar mais uma resolu็ใo ap๓s ter sido resolvido.",{"Ok"})
        Return

    ElseIf(Z43->Z43_RESOLV=="N")

        oDlgRes := MsDialog():New(1,1,255/*altura */,600/*largura */,OemToAnsi("Resolu็ใo do problema"),,,.F.,/*DS_MODALFRAME*//*remove BOTรO X*/,,,,oMainWnd,.T.,,,.F.)
        oDlgRes:lMaximized := .F.
        oDlgRes:lEscClose  := .T.

        //Pain้is
        oPnlTot := TPanel():New(nil,nil,,oDlgRes,,.T.,.F.,,,600/*Largura */,400/*Altura */,,)
        
        oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,380,,)
        oPnlCab:Align := CONTROL_ALIGN_ALLCLIENT

        oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,600,20,,)
        oPnlRodape:Align := CONTROL_ALIGN_BOTTOM
        
        //Campos
        oMemoObs := tMultiget():new(05,05,bSetGet(cMemObs),oPnlCab,292,92,,,,,,.T.,,,,,,.F.,,,,,,'Resolu็ใo',1)

        //Bot๕es
        oBotGravar   := TButton():New(106,242,"&Gravar",oPnlCab,{|| fBtnGravar() },55,16,,,,.T.)

        Activate msDialog oDlgRes Centered
    
    EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo OnClick do botใo oBotGravar.		                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar()
	
    Local lResolvido:=.F.

    If(Len(cMemObs)>=15)
        
        If(Aviso("Resolu็ใo do problema - Gravar","Voc๊ deseja realmente gravar essa resolu็ใo para este problema de garantia?",{"Sim","Nใo"})=1)
            
            lResolvido:=(Aviso("Resolu็ใo do problema - Gravar","O problema dessa garantia foi resolvido?",{"Sim","Nใo"})=1)
            fAlteraZ43(lResolvido)
            Aviso("Resolu็ใo do problema - Gravar","Resolu็ใo atualizada com sucesso!",{"Ok"})
            Close(oDlgRes)

        EndIf   

    Else

        Aviso("Resolu็ใo do problema - Gravar","A resolu็ใo deve ser maior ou igual a 15 caracteres.",{"Ok"})
        oMemoObs:SetFocus()

    EndIf

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED427    บAutor  Willian Wamser    บ Data ณ  30/07/21  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para alterar a resolu็ใo na Z43010.                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fAlteraZ43(lResolvido)

    Local cResolvido

    If(lResolvido)
        cResolvido:="S"
    Else
        cResolvido:="N"
    EndIf

	DbSelectArea("Z43")

	RecLock("Z43", .F.)		
		Z43->Z43_OBSRES:=Z43->Z43_OBSRES+Chr(13)+Chr(10)+cMemObs+" ("+UsrRetName(RetCodUsr())+" - "+DTOC(Date())+" | "+Time()+")" 
        Z43->Z43_RESOLV:=cResolvido
        Z43->Z43_DTALTE:=Date()
        Z43->Z43_HRALTE:=Time()
        Z43->Z43_NUSUAL:=UsrRetName(RetCodUsr())
	MsUnLock() 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED427      บAutor  Willian Wamser    บ Data ณ  26/08/21     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por criar tela personalizada de consultaบฑฑ
ฑฑบDesc.     ณ referente a tabela Z43010. utilizada na consulta especificaบฑฑ
ฑฑบDesc.     ณ Z431                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function CPZ43()
   Local oDlg, oLbx
   Local aCpos  := {}
   Local aRet   := {}
   Local cQuery := ""
   Local cAlias := GetNextAlias()
   Local lRet   := .F.

    cQuery += " SELECT "
    cQuery += " 	Z43_CODIGO, "
    cQuery += " 	Z43_CLIENT, "
    cQuery += " 	Z43_LOJA, "
    cQuery += " 	Z43_NCLIEN, "
    cQuery += " 	Z43_DOC "
    cQuery += " FROM "
    cQuery += " 	"+RetSQLName("Z43")+" "
    cQuery += " WHERE "
    cQuery += " 	D_E_L_E_T_<>'*' "
    cQuery += " 	AND "
    cQuery += " 	Z43_CLIENT+Z43_LOJA= '"+AllTrim(M->UC_CHAVE)+"' "
    cQuery += " 	AND "
    cQuery += " 	Z43_FILIAL='"+xFilial("Z43")+"' "
    cQuery += " ORDER BY "
    cQuery += " 	CAST(Z43_CODIGO AS INT) "

   cQuery := ChangeQuery(cQuery)

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

   While (cAlias)->(!Eof())
      //aAdd(aCpos,{(cAlias)->(G2_CODIGO), (cAlias)->(G2_PRODUTO), (cAlias)->(G2_DESCRI)})
      aAdd(aCpos,{(cAlias)->(Z43_CODIGO), (cAlias)->(Z43_CLIENT), (cAlias)->(Z43_LOJA), (cAlias)->(Z43_NCLIEN), (cAlias)->(Z43_DOC)})
      (cAlias)->(dbSkip())
   End
   (cAlias)->(dbCloseArea())

   If Len(aCpos) < 1
      aAdd(aCpos,{" "," "," "," "," "})
   EndIf

   DEFINE MSDIALOG oDlg TITLE /*STR0083*/ "Garantia Inconsistente" FROM 0,0 TO 240,500 PIXEL

     @ 10,10 LISTBOX oLbx FIELDS HEADER 'C๓digo' /*"Roteiro"*/, 'Cliente' /*"Produto"*/, 'Loja', 'Nome Cliente', 'Nota' SIZE 230,95 OF oDlg PIXEL

     oLbx:SetArray( aCpos )
     oLbx:bLine     := {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2], aCpos[oLbx:nAt,3],aCpos[oLbx:nAt,4],aCpos[oLbx:nAt,5]}}
     oLbx:bLDblClick := {|| {oDlg:End(), lRet:=.T., aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2], oLbx:aArray[oLbx:nAt,3], oLbx:aArray[oLbx:nAt,4], oLbx:aArray[oLbx:nAt,5]}}}

  DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), lRet:=.T., aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2], oLbx:aArray[oLbx:nAt,3],oLbx:aArray[oLbx:nAt,4],oLbx:aArray[oLbx:nAt,5]})  ENABLE OF oDlg
  ACTIVATE MSDIALOG oDlg CENTER

  If Len(aRet) > 0 .And. lRet
     If Empty(aRet[1])
        lRet := .F.
     Else
        Z43->(dbSetOrder(1))
        Z43->(dbSeek(xFilial("Z43")+aRet[1]))
     EndIf
  EndIf
Return lRet
