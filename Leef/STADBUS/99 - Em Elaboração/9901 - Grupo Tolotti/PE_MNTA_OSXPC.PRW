/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma	³				ºAutor	³JP      		º Data ³	29/03/2022	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º			³	GRUPO TOLOTTI-MANUTENÇÃO DE ATIVOS-PONTOS DE ENTRADA		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.	³	PONTOS DE ENTRADA DO MÓDULO MANUTENÇÃO DE ATIVOS			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		³	PROTHEUS - SIGAMNT - CONTROLE DE OS com PCs em ABERTO		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºFunção	³	Função LEMNTXC7 - Lista PC com OS relacionada (logico)  	º±±
±±ºChamada	³	P.E. MNTA420D - Validação de OS Corretivas          		º±±
±±º			³	P.E. NGFINALI - finalização da Ordem de Serviço         	º±±
±±º			³	P.E. NG415FOS - rotina de Retorno Simplificado (MNTA415)	º±±
±±º			³	P.E. MNTA4015 - Ponto de entrada executado na rotina de     º±±
±±º                  Retorno em Lote	                                    º±±
±±º			³	            												º±±
±±º			³					                                			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/

//////////////////////////////////////////////////////////////////////////////////////
//	FUNÇÃO PARA BUSCAR PEDIDO DE COMPRAS RELACIONADO AS ORDENS DE SERVIÇO           //
//  Com a variavel cOrdem (numero da ordem de serviço) ele busca os PCs em aberto	//
//////////////////////////////////////////////////////////////////////////////////////

// ROTINA PARA VALIDAR ORDEM NO PEDIDO DE COMPRAS

#INCLUDE 'PROTHEUS.CH'


User Function LEMNTXC7(cOrdem)

	local lPedido := .F.
	local cpedido := ""
	beginSql alias 'SC7ORD'

		select C7_NUM
		  from %table:SC7% (NOLOCK)
		 where C7_FILIAL = %xFilial:SC7%
		   and C7_ORDEM = %exp:cOrdem% 
           and C7_QUJE < C7_QUANT
           and C7_RESIDUO = ''
		   and %notdel%


	endSql

	aQuery := getLastQuery()
	cQuery := aQuery[2]

	dbSelectArea('SC7ORD')

	begintran()

	if !Empty(SC7ORD->C7_NUM)
		MsgAlert("teste Pedido T")
		lPedido := .T.
		cpedido:=SC7ORD->C7_NUM
	Endif

	dbSelectArea('SC7ORD')
	dbCloseArea()

	endTran()

return({lPedido,cpedido})


///////////////////////////////////////////////////////////////////////////////////////////
//	MNTA420D                                                                             //
//  Ponto de entrada executado na rotina de O.S. Corretiva (MNTA420) que permite         //
//   adicionar validações ao incluir, alterar ou excluir uma Ordem de Serviço Corretiva	 //
///////////////////////////////////////////////////////////////////////////////////////////
/*
Ponto de Entrada
Descrição:

Ponto de entrada executado na rotina de O.S. Corretiva (MNTA420) que permite adicionar validações ao incluir, alterar ou excluir uma Ordem de Serviço Corretiva

Localização:

SIGAMNT: Atualizações/Controle de Oficina/Ordem de Serviço/Corretiva

Programa Fonte:

MNTA420.prx

Função:

MNTA420D()

Retorno:

Nome

Tipo

Descrição

Obrigatório

 lRet

Lógico

Caso verdadeiro ( .T. ) a operação é confirmada, caso contrário a mesma será cancelada

*/


	#INCLUDE 'PROTHEUS.CH'

User Function MNTA420D()

	Local lRet := .F.
	private cOrdem := STJ->TJ_ORDEM

	If !empty(STJ->TJ_ORDEM)  .AND.  STJ->TJ_TERMINO = "N" .AND. STJ->TJ_SITUACA = "L" //aqui verifico se ja existe no cadastro (alteração ou cancelmento) preenchido EXISTE
		aRet:=u_LEMNTXC7(cOrdem)
		if aRet[1]
			MsgAlert("Não é possivel seguir, Pedido de Compra pendente ", "PEDIDO DE COMPRAS PENDENTE " + aRet[2])
			lRet := .F.
		else
			lRet := .T.
		endif
	else

		lRet := .T.

	EndIf

/*
	If !MsgYesNo(M->TJ_ORDEM)
		lRet := .F.
	EndIf


	If !MsgYesNo(lRet)
		lRet := .F.
	EndIf
    */

Return lRet


//////////////////////////////////////////////////////////////////////////////////////
//	NGFINALI                                                                        //
//  Ponto de entrada executado na finalização da Ordem de Serviço antecedendo as    //
//    demais validações realizadas pelo sistema.	                                //
//////////////////////////////////////////////////////////////////////////////////////
/*
Ponto de Entrada
Descrição:

Ponto de entrada executado na finalização da Ordem de Serviço antecedendo as demais validações realizadas pelo sistema. Este permite a inclusão de novas validações.

Localização:

Atualizações/Controle de Oficina/Retorno OS/Retorno

Atualizações/Controle de Oficina/Retorno OS/Retorno Mod. 2

Atualizações/Controle de Oficina/Plano de Manutenção/Cancelamento OS

Eventos:

Retorno (MNTA400)

Retorno Mod. 2 (MNTA435)

OS Reforma (MNTA460)

Programa Fonte:

MNTA400.PRX

Função:

NG400CHKFIM()
*/

	#Include "PROTHEUS.CH"
User Function NGFINALI()

	Local lRet := .F.
	private cOrdem := STJ->TJ_ORDEM

	//MsgAlert("teste "+ STJ->TJ_ORDEM)
	If !empty(STJ->TJ_ORDEM)  .AND.  STJ->TJ_TERMINO = "N" .AND. STJ->TJ_SITUACA = "L" //aqui verifico se ja existe no cadastro (alteração ou cancelmento) preenchido EXISTE
		aRet:=u_LEMNTXC7(cOrdem)
		if aRet[1]
			MsgAlert("Não é possivel seguir, Pedido de Compra pendente ", "PEDIDO DE COMPRAS PENDENTE " + aRet[2])
			lRet := .F.
		else
			lRet := .T.
		endif
	else

		lRet := .T.

	EndIf
/*	 
    If M->TJ_DTPRINI == dDataBase .And. M->TJ_HOPRINI > SubStr(Time(),1,5)
        MsgAlert("Atenção", "A hora parada inicio é maior que a hora atual!!")
        lRet := .F.
    EndIf
*/     
Return lRet


//////////////////////////////////////////////////////////////////////////////////////
//	NG415FOS                                                                        //
//  Ponto de entrada que realiza validações ao finalizar Ordem de Serviço pela      //
//    rotina de Retorno Simplificado (MNTA415)    	                                //
//////////////////////////////////////////////////////////////////////////////////////
/*
Descrição:

Ponto de entrada executado na rotina de Simplificado (MNTA415) que realiza validações referente aos campos ao clicar no botão para finalizar uma Ordem de Serviço

Programa Fonte:

MNTA415.prx
Localização:	SIGAMNT: Atualizações/Controle de Oficina/Retorno de OS/Simplificado
*/
//Salvar NAO ENCERRA A OS - FINALIZA OS!!!

	#Include 'Protheus.ch'

User Function NG415FOS()


	Local lFinal := .F.
	private cOrdem := STJ->TJ_ORDEM

	MsgAlert("teste "+ STJ->TJ_ORDEM)
		aRet:=u_LEMNTXC7(cOrdem)
		if aRet[1]
			MsgAlert("Não é possivel seguir, Pedido de Compra pendente ", "PEDIDO DE COMPRAS PENDENTE " + aRet[2])
		lFinal := .F.
	else
		lFinal := .T.
	endif


Return lFinal



//////////////////////////////////////////////////////////////////////////////////////
//	MNTA4015                                                                        //
//Ponto de entrada executado na rotina de Retorno em Lote (MNTA401) que permite     //
//     realizar validações antes do Fechamento de OS  	                            //
//////////////////////////////////////////////////////////////////////////////////////
/*
Ponto de Entrada
Descrição:

Ponto de entrada executado na rotina de Retorno em Lote (MNTA401) que permite realizar validações antes do Fechamento de OS

Programa Fonte:

MNTA401.prx
Localização:	SIGAMNT: Atualizações/Controle de Oficina/Retorno de OS/Retorno em Lote
Função:

MNTA4015()
Parâmetros:	
ParamIXB[1]	Caracter	
Código da Ordem de Serviço

ParamIXB[2]	Caracter	Número do Plano da OS
Retorno:

lRet	Lógico	Se as informações estiverem de acordo com as validações, retorna verdadeiro (.T.) e realiza a finalização da OS, caso contrário, retorna falso (.F.) e a finalização é cancelada
*/


	#Include 'Protheus.ch'

User Function MNTA4015()

	Local lRet   := .F.
	Local cOrdem := ParamIXB[1]
//	Local cPlano := ParamIXB[2]

	//MsgAlert("teste "+ ParamIXB[1])
	//MsgAlert("teste "+ STJ->TJ_ORDEM)
		aRet:=u_LEMNTXC7(cOrdem)
		if aRet[1]
			MsgAlert("Não é possivel seguir, Pedido de Compra pendente ", "PEDIDO DE COMPRAS PENDENTE " + aRet[2])
		lRet  := .F.
	else
		lRet  := .T.
	endif


	//alert("OS " + cOrdem)
 /*  
    dbSelectArea('STJ')
    dbSetOrder(1)
    If dbSeek( xFilial('STJ')+cOrdem+cPlano )
        // Validações
        If STJ->TJ_TIPOOS == 'B'
            Help(,, 'Atenção',, 'Finalização da OS '+cOrdem+' cancelada', 1, 0)
            lRet := .F.
        EndIf
    EndIf
 */
Return lRet


