#include "totvs.ch"

/*/{Protheus.doc} M410ABN
Ponto de entrada no Abandono do pedido de venda 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 18/08/2020
@return return_type, return_description
/*/
User Function M410ABN()

    // 18/08/2020 - Libera o Flag de semáforo do pedido de venda por causa da integração com o Spark
    If IsInCallStack ("A410Altera")
        sfLibWms()
    Endif

Return


/*/{Protheus.doc} sfLibWms
Libera o flag de semáforo do pedido
@type function
@version
@author Marcelo Alberto Lauschner
@since 18/08/2020
@return return_type, return_description
/*/
Static Function sfLibWms()

    // Variável Array
    Local	aAreaOld	:= GetArea()

    // Variável Lógica
    Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
    Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
    Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
    Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  			//  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
    Local lOkReturn	:=	.T.

    // Variável Caractere
    Local 	cQry      	:= ""
    Local	cRetStatus	:= ""

    Local nCont		:= 0

    // Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
    If !lIntSpark
        RestArea(aAreaOld)
        Return lOkReturn
    Endif

    // Verifica no parâmetro MVSPARKFI se a
    If !(cFilAnt $ cFilExeWms)
        //Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
        RestArea(aAreaOld)
        Return lOkReturn
    Endif

    // Libera o acesso ao pedido
    sfChekLock(.F.,"AGWMSA08_"+SC5->C5_NUM)


Return lOkReturn


/*/{Protheus.doc} sfChekLock
(long_description)
@type function
@author Marcelo Alberto Lauschner
@since 13/03/2017
@version 1.0
@return logico
@example
(examples)
@see (links_or_references)
/*/
Static Function sfChekLock(lLock,cKeyLock)

    Local	nTentativas	:= 0

    If lLock
        While !LockByName(cKeyLock,.F.,.F.,.T.)
            MsAguarde({|| Sleep(1000) }, "Semaforo de processamento... tentativa "+ALLTRIM(STR(nTentativas)), "Aguarde, rotina em uso por outro usuário.")
            nTentativas++

            If nTentativas > 10
                If MsgYesNo("Não foi possível acesso exclusivo para rotina de envio de pedidos. Deseja tentar novamente ?")

                    // Se for o Administrador força a liberação do bloqueio
                    If RetCodUsr() $ "000540#"+GetNewPar("MVSPARKIFD","000000")
                        UnLockByName(cKeyLock,.F.,.F.,.T.)
                        Return .T.
                    Endif

                    nTentativas := 0
                    Loop
                Else
                    Return(.F.)
                EndIf
            EndIf
        EndDo

    Else
        UnLockByName(cKeyLock,.F.,.F.,.T.)
    Endif

Return .T.
