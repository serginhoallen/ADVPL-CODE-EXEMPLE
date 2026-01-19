#include 'protheus.ch'
#include 'parmtype.ch'
#Include "TbiConn.ch"
#Include "rwmake.ch"
#include "TOPCONN.ch"

//--------------------------------------------------------------------
/*/{Protheus.doc} LMBWFSUB
Realiza transferencia para superior e reenvio de WF
@author Thabata Castilho
@since 10/08/2023
@version 1.0
@return aReturn
/*/
//--------------------------------------------------------------------
User Function LMBWFSUB
Local aArea		  := GetArea()
Local cAliasSCR   := GetNextAlias()
Local cObs	      := "Aprovacao submetida ao aprovador substituto."
Local cCR_FILIAL  := ""
Local cCR_NUM     := ""
Local lLiberou    := .F.
Local cUserAprov  := ""

DEFAULT aParam := {"01","01"}

RPCSetType(3)  // Nao utilizar licenca 

PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] MODULO "FAT" FUNNAME FunName() TABLES 'SC7','SAK','SCR','SM0'

RestArea(aArea)
        
    IF Select( cAliasSCR ) > 0
        dbSelectArea( cAliasSCR )
        dbCloseArea()
    EndIf
            
    BEGINSQL ALIAS cAliasSCR

        SELECT SAK.*, SCR.* , SAL.*
        FROM %Table:SCR% SCR , %Table:SAK% SAK , %Table:SAL% SAL 
        WHERE SCR.%notDel% AND SAK.%notDel% AND SAL.%notDel%
        AND CR_FILIAL  = AK_FILIAL
        AND AK_USER    = CR_USER
        AND AK_COD     = CR_APROV
        AND AK_XAPRSUB <> ''
        AND AK_XDTDE   <> ''
        AND AK_XDTATE  <> ''
        AND AL_FILIAL  = AK_FILIAL
        AND CR_USER	   = AL_USER 
		AND CR_APROV   = AL_APROV
		AND CR_NIVEL   = AL_NIVEL
		AND CR_GRUPO   = AL_COD 
        AND CR_EMISSAO >= '20230816'
        AND (%exp:dDATABASE%) BETWEEN AK_XDTDE AND AK_XDTATE
        AND CR_STATUS = '02'
        ORDER BY CR_FILIAL, CR_TIPO, CR_NUM, CR_APROV

    ENDSQL

    /*LINHAS 40 E 46 
    CR_FILIAL = AK_FILIAL AND AL_FILIAL = AK_FILIAL
    DEVERA SER RETIRADA QUANDO REALIZAREM O COMPARTILHAMENTO DAS TABELAS SAK E SAL
    
    LINHA 50
    coloquei filtro por database para nao trazer sujeira da base de testes
    AND CR_EMISSAO BETWEEN AK_XDTDE AND AK_XDTATE
    
    */ 

    DbSelectArea(cAliasSCR)
    (cAliasSCR)->(DBGOTOP())
    DO WHILE (cAliasSCR)->(!Eof())
            
            cUserAprov:= Posicione("SAK",1,(cAliasSCR)->AK_FILIAL+(cAliasSCR)->AK_XAPRSUB,"AK_USER")

            //atualiza SAK = Aprovadores com o aprovador superior = aprovador substituto
            DBSELECTAREA("SAK")
            SAK->(DBSETORDER(1))
            IF SAK->(DBSEEK((cAliasSCR)->AK_FILIAL + ALLTRIM((cAliasSCR)->AK_COD)))
                RecLock("SAK",.F.)
                SAK->AK_APROSUP  := (cAliasSCR)->AK_XAPRSUB
                SAK->(MsUnLOCK())
                  
            EndIf

            //atualiza SAL = Grupo de Aprovação = amarração de aprov.superior+ aprov.substituto+ user  
            DBSELECTAREA("SAL")
            SAL->(DBSETORDER(3))
            IF SAL->(DBSEEK((cAliasSCR)->AL_FILIAL + (cAliasSCR)->AL_COD + ALLTRIM((cAliasSCR)->AL_APROV)))
                RecLock("SAL",.F.)
                SAL->AL_APROSUP  := (cAliasSCR)->AK_XAPRSUB
                SAL->AL_USERSUP  := cUserAprov
                SAL->(MsUnLOCK())
            EndIf

            //coloca pedidos na fila do aprovador substituto
            
            //Processa({|lEnd| lLiberou := MaAlcDoc({ALLTRIM((cAliasSCR)->CR_NUM),(cAliasSCR)->CR_TIPO,,(cAliasSCR)->AK_XAPRSUB,cuserAprov,,,(cAliasSCR)->CR_MOEDA,(cAliasSCR)->CR_TXMOEDA,,cObs},,2)})
            iF lLiberou := MaAlcDoc({ALLTRIM((cAliasSCR)->CR_NUM),(cAliasSCR)->CR_TIPO,,(cAliasSCR)->AK_XAPRSUB,cuserAprov,,,(cAliasSCR)->CR_MOEDA,(cAliasSCR)->CR_TXMOEDA,,cObs},,2)
                DBSELECTAREA("SCR")
                SCR->(DBSETORDER(3))
                IF SCR->(DBSEEK((cAliasSCR)->CR_FILIAL + (cAliasSCR)->CR_TIPO + (cAliasSCR)->CR_NUM + (cAliasSCR)->CR_APROV))
                    
                    //armazena variavel antes do skip mudar
                    cCR_FILIAL  := (cAliasSCR)->CR_FILIAL
                    cCR_NUM     := ALLTRIM((cAliasSCR)->CR_NUM)

                    DO WHILE (cAliasSCR)->(!Eof()) .AND. (cAliasSCR)->CR_FILIAL= SCR->CR_FILIAL .AND. ;
                            (cAliasSCR)->CR_TIPO = SCR->CR_TIPO .AND. ;
                            (cAliasSCR)->CR_NUM = SCR->CR_NUM .AND. ;
                            (cAliasSCR)->CR_APROV = SCR->CR_APROV


                            //Se algum impedimento no lLiberou, atualiza SCR
                            RecLock("SCR",.F.)
                            
                            SCR->CR_USERORI  := (cAliasSCR)->CR_USER
                            SCR->CR_APRORI   := (cAliasSCR)->CR_APROV
                            SCR->CR_APROV    := (cAliasSCR)->AK_XAPRSUB
                            SCR->CR_USER     := cUserAprov
                            SCR->(MsUnLOCK())

                            //Se algum impedimento no lLiberou, atualiza DBM
                            DbSelectArea("DBM")
                            DBM->(DBSETORDER(1))
                            IF DBM->(DBSEEK(SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM + SCR->CR_GRUPO  + SCR->CR_ITGRP + SCR->CR_USERORI ))
                                
                                DO WHILE DBM->(!Eof()) .AND. SCR->CR_FILIAL= DBM->DBM_FILIAL .AND. ;
                                    SCR->CR_TIPO = DBM->DBM_TIPO .AND. ;
                                    SCR->CR_NUM = DBM->DBM_NUM .AND. ;
                                    SCR->CR_APRORI = DBM->DBM_USAPRO
                                    RecLock("DBM",.F.)
                                
                                    DBM->DBM_USEROR   := SCR->CR_USERORI
                                    DBM->DBM_USAPOR   := SCR->CR_APRORI
                                    DBM->DBM_USAPRO   := SCR->CR_APROV
                                    DBM->DBM_USER     := cUserAprov
                                    DBM->(MsUnLOCK())
                                    DBM->(DBSKIP())

                                EndDo

                            ENDIF

                            (cAliasSCR)->(DBSKIP())

                    EndDo     

                    //envia workflow para aprovador substituto
                    DBSELECTAREA("SC7")
                    SC7->(DBSETORDER(1))
                    IF SC7->(DBSEEK(cCR_FILIAL + cCR_NUM))
                        ExecBlock("WFW120P", .F., .F., cCR_FILIAL + cCR_NUM)
                    EndIf
                else
                    (cAliasSCR)->(DBSKIP())     
                EndIf
            else
               (cAliasSCR)->(DBSKIP())          
            eNDiF

        DbSelectArea(cAliasSCR)
    
    ENDDO

RESET ENVIRONMENT

RpcClearEnv()

Return .T.
