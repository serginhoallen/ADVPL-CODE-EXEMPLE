#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "RWMAKE.CH" 
#INCLUDE "TBICONN.CH"
///////////////////////////////////////////////////////////////////////////////////////////////////////////
//	FUNÇÕES ELABORADAS PARA TELA PERSONALIZADA DE LANÇAMENTO DAS MOVIMENTAÇÕES INTERNAS DO ESTOQUE
//	* INTERFACE PERSONALIZADA DE INCLUSÃO DE MOVIMENTO INTERNO (SD3)
//	* EXECAUTO NA MATA241 PARA GRAVAÇÃO DOS REGISTROS
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/{Protheus.doc} GTESAT04
@description "INTERFACE PERSONALIZADA DE INCLUSÃO DE MOVIMENTO INTERNO"
@type function
@version 1.0
@author dario.junior
@since 26/11/2020
/*/
USER FUNCTION GTESAT04()
Local	oBrowse	:=	Nil
Private l240    :=  .F.
Private	aRotina	:=	MenuDef()
oBrowse	:=	FwMBrowse():New()
oBrowse:SetAlias("SD3")
oBrowse:SetDescription("Movimentacao Interna Multipla - personalizada")
oBrowse:SetUseCursor( .F. )
oBrowse:Activate()
RETURN
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION VIEWDEF()
Local oModel     := FWLoadModel( 'GTESAT04' )
Local oStrSD31    := GTESAT041(3,oModel)    //*/FWFormStruct( 2, "SD3" )
Local oStrSD32    := GTESAT041(4,oModel)    //*/FWFormStruct( 2, "SD3" )
Local oView
oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_SD3C', oStrSD31, 'SD3MASTER' )
oView:AddGrid( 'VIEW_SD3I', oStrSD32, 'SD3DET' )
oView:CreateHorizontalBox( 'TELA_0' , 20)
oView:CreateHorizontalBox( 'TELA_1' , 80)
oView:SetOwnerView( 'VIEW_SD3C', 'TELA_0' )
oView:SetOwnerView( 'VIEW_SD3I', 'TELA_1' )
RETURN oView
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION MODELDEF()
Local oStrSD31  //  Estrutura do cabeçalho
Local oStrSD32  //  Estrutura dos itens
Local oModel
Local lCopy :=  .F.
oModel := MPFormModel():New('SD3MASTER',{|| .T.},{|| .T.},{|| GTESAT04I(oModel)})
oStrSD31   :=  GTESAT041(1,oModel)
oStrSD32   :=  GTESAT041(2,oModel)
oModel:AddFields( 'SD3MASTER',, oStrSD31 , , ,{|oStrSD31,lCopy| GTESAT04V(oStrSD31,.F.,1) })
oModel:AddGrid( 'SD3DET','SD3MASTER', oStrSD32 , , , , ,{|oStrSD32,lCopy| GTESAT04V(oStrSD32,.F.,2) } )
oModel:SetRelation('SD3DET',    {   {'D3_FILIAL',xFilial('SD3')   }   ,;
                                    {'CDOC'     ,"D3_DOC"         }   ,;
                                    {'CTM'      ,"D3_TM"          }   ,;
                                    {'CORDEM'   ,"D3_ORDEM"       }   ,;
                                    {'CCC'      ,"D3_CC"          }   ,;
                                    {'CLOCAL'   ,"D3_LOCAL"       }    }   ,SD3->(IndexKey(1)))
oModel:SetPrimaryKey({"D3_FILIAL","D3_COD"})
oModel:SetDescription( 'Modelo de dados para inclusao personalizada de movimentacoes internas do estoque' )
oModel:GetModel('SD3MASTER'):SetDescription( 'Cabeçalho da Movimentação' )
oModel:GetModel('SD3DET'):SetDescription( 'Detalhes da Movimentacao interna' )
RETURN oModel
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION MENUDEF()
Local aRotina := {}
ADD OPTION aRotina TITLE "Pesquisar"    ACTION 'AxPesqui'           OPERATION 1 ACCESS 0
ADD OPTION aRotina Title 'Visualizar'   Action 'VIEWDEF.GTESAT04'   OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir'      Action 'VIEWDEF.GTESAT04'   OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar'      Action 'VIEWDEF.GTESAT04'   OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir'      Action 'VIEWDEF.GTESAT04'   OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir'     Action 'VIEWDEF.GTESAT04'   OPERATION 8 ACCESS 0
ADD OPTION aRotina Title 'Copiar'       Action 'VIEWDEF.GTESAT04'   OPERATION 9 ACCESS 0
RETURN aRotina
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION GTESAT04V(oDet,lCopy,nOp)

Local aRet      :=  {}
Local cDescProd :=  ""
Do Case
    Case    nOp    =   1
        If  !INCLUI .And. !ALTERA
            If  SubsTr(cFilAnt,1,2) =  "02" //  Conesul
                cQuery  :=  "   SELECT		DISTINCT D3_DOC,D3_TM,D3_ORDEM,TJ_CODBEM,D3_CC,RTRIM(CTT2.CTT_DESC01),CTT1.CTT_DESC01,D3_LOCAL,NNR_DESCRI,"  +   RetSqlName("SD3")    +    ".R_E_C_N_O_   "
                cQuery  +=  "   FROM		"  +   RetSqlName("SD3")    +    "   "
                cQuery  +=  "   INNER JOIN	"  +   RetSqlName("STJ")    +    "   "
                cQuery  +=  "   ON			TJ_FILIAL			    =	D3_FILIAL   "
                cQuery  +=  "   AND			TJ_ORDEM			    =	D3_ORDEM    "
                cQuery  +=  "   INNER JOIN	"  +   RetSqlName("CTT")    +    " AS CTT1  "
                cQuery  +=  "   ON			CTT1.CTT_FILIAL			=	SUBSTRING(D3_FILIAL,1,2)    "
                cQuery  +=  "   AND			CTT1.CTT_CUSTO			=	D3_CC   "
                cQuery  +=  "   INNER JOIN	"  +   RetSqlName("CTT")    +    " AS CTT2  "
                cQuery  +=  "   ON			CTT2.CTT_FILIAL			=	SUBSTRING(D3_FILIAL,1,2)    "
                cQuery  +=  "   AND			CTT2.CTT_CUSTO			=	SUBSTRING(D3_CC,1,4)   "
                cQuery  +=  "   INNER JOIN	"  +   RetSqlName("NNR")    +    "  "
                cQuery  +=  "   ON			NNR_FILIAL			    =	D3_FILIAL    "
                cQuery  +=  "   AND			NNR_CODIGO	    		=	D3_LOCAL   "
                cQuery  +=  "   WHERE		D3_FILIAL			    =	'"  +   SD3->D3_FILIAL          +  "'
                cQuery  +=  "   AND			D3_DOC				    =	'"  +   SD3->D3_DOC             +  "'
                cQuery  +=  "   AND			D3_EMISSAO			    =	'"  +   DtoS(SD3->D3_EMISSAO)   +  "'
                cQuery  +=  "   AND			"  +   RetSqlName("SD3")    +    ".D_E_L_E_T_	=	''  "
                cQuery  +=  "   AND			"  +   RetSqlName("STJ")    +    ".D_E_L_E_T_	=	''  "
                cQuery  +=  "   AND			CTT1.D_E_L_E_T_	        =	''  "
                cQuery  +=  "   AND			CTT2.D_E_L_E_T_	        =	''  "
                aArray	:=	U_Qry2Array(cQuery)
                If	!Empty(aArray)
                    For n = 1   To Len(aArray)
                        Aadd(aRet,{ AllTrim(aArray[n, 1])   ,   AllTrim(aArray[n, 2])   ,   AllTrim(aArray[n, 3])   ,   AllTrim(aArray[n, 4])   ,   AllTrim(aArray[n, 5])   ,;
                                    AllTrim(aArray[n, 6])   ,   AllTrim(aArray[n, 7])   ,   AllTrim(aArray[n, 8])   ,   AllTrim(aArray[n, 9])   })
                        Aadd(aRet,{ AllTrim(aArray[n,10]) })
                    Next
                EndIf
            Else                            //  Stadtbus
                cQuery  :=  "   SELECT		DISTINCT D3_DOC,D3_TM,D3_ORDEM,TJ_CODBEM,D3_CC,CTT_DESC01,D3_LOCAL,"  +   RetSqlName("SD3")    +    ".R_E_C_N_O_   "
                cQuery  +=  "   FROM		"  +   RetSqlName("SD3")    +    "   "
                cQuery  +=  "   INNER JOIN	"  +   RetSqlName("STJ")    +    "   "
                cQuery  +=  "   ON			TJ_FILIAL			=	D3_FILIAL   "
                cQuery  +=  "   AND			TJ_ORDEM			=	D3_ORDEM    "
                cQuery  +=  "   INNER JOIN	"  +   RetSqlName("CTT")    +    "   "
                cQuery  +=  "   ON			CTT_FILIAL			=	SUBSTRING(D3_FILIAL,1,2)    "
                cQuery  +=  "   AND			CTT_CUSTO			=	D3_CC   "
                cQuery  +=  "   WHERE		D3_FILIAL			=	'"  +   SD3->D3_FILIAL          +  "'
                cQuery  +=  "   AND			D3_DOC				=	'"  +   SD3->D3_DOC             +  "'
                cQuery  +=  "   AND			D3_EMISSAO			=	'"  +   DtoS(SD3->D3_EMISSAO)   +  "'
                cQuery  +=  "   AND			"  +   RetSqlName("SD3")    +    ".D_E_L_E_T_	=	''  "
                cQuery  +=  "   AND			"  +   RetSqlName("STJ")    +    ".D_E_L_E_T_	=	''  "
                cQuery  +=  "   AND			"  +   RetSqlName("CTT")    +    ".D_E_L_E_T_	=	''  "
                aArray	:=	U_Qry2Array(cQuery)
                If	!Empty(aArray)
                    For n = 1   To Len(aArray)
                        Aadd(aRet,{ AllTrim(aArray[n, 1])   ,   AllTrim(aArray[n, 2])   ,   AllTrim(aArray[n, 3])   ,   AllTrim(aArray[n, 4])   ,   AllTrim(aArray[n, 5])   ,;
                                    AllTrim(aArray[n, 6])   ,   AllTrim(aArray[n, 7]) })
                        Aadd(aRet,{ AllTrim(aArray[n, 8]) })
                    Next
                EndIf
            EndIf
        EndIf
    Case    nOp    =   2
        If  !INCLUI .And. !ALTERA
            cQuery  :=  "   SELECT		D3_COD,B1_DESC,D3_QUANT,D3_UM,D3_QTSEGUM,D3_SEGUM,D3_DOC,D3_TM,D3_ORDEM,D3_CC,D3_LOCAL   "
            cQuery  +=  "   FROM		"  +   RetSqlName("SD3")    +    "   "
            cQuery  +=  "   INNER JOIN	"  +   RetSqlName("SB1")    +    "   "
            cQuery  +=  "   ON			B1_COD				=	D3_COD  "
            cQuery  +=  "   INNER JOIN	"  +   RetSqlName("STJ")    +    "   "
            cQuery  +=  "   ON			TJ_FILIAL			=	D3_FILIAL   "
            cQuery  +=  "   AND			TJ_ORDEM			=	D3_ORDEM    "
            cQuery  +=  "   INNER JOIN	"  +   RetSqlName("CTT")    +    "   "
            cQuery  +=  "   ON			CTT_FILIAL			=	SUBSTRING(D3_FILIAL,1,2)    "
            cQuery  +=  "   AND			CTT_CUSTO			=	D3_CC   "
            cQuery  +=  "   WHERE		D3_FILIAL			=	'"  +   SD3->D3_FILIAL          +  "'
            cQuery  +=  "   AND			D3_DOC				=	'"  +   SD3->D3_DOC             +  "'
            cQuery  +=  "   AND			D3_EMISSAO			=	'"  +   DtoS(SD3->D3_EMISSAO)   +  "'
            cQuery  +=  "   AND			"  +   RetSqlName("SD3")    +    ".D_E_L_E_T_	=	''  "
            cQuery  +=  "   AND			"  +   RetSqlName("SB1")    +    ".D_E_L_E_T_	=	''  "
            cQuery  +=  "   AND			"  +   RetSqlName("STJ")    +    ".D_E_L_E_T_	=	''  "
            cQuery  +=  "   AND			"  +   RetSqlName("CTT")    +    ".D_E_L_E_T_	=	''  "
            cQuery  +=  "   ORDER BY	D3_NUMSEQ  "
            aArray	:=	U_Qry2Array(cQuery)
            If	!Empty(aArray)
                For n = 1   To Len(aArray)
                    Aadd(aRet,{0,{  AllTrim(aArray[n, 1])   ,   AllTrim(aArray[n, 2])   ,   aArray[n, 3]            ,   AllTrim(aArray[n, 4])   ,   aArray[n, 5]            ,;
                                    AllTrim(aArray[n, 6])   ,   AllTrim(aArray[n, 7])   ,   AllTrim(aArray[n, 8])   ,   AllTrim(aArray[n, 9])   ,   AllTrim(aArray[n,10])   ,   AllTrim(aArray[n,11]) }})
                Next
            EndIf
        EndIf
EndCase
RETURN(aRet)
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/{Protheus.doc} GTESAT04I
description: FUNÇÃO PARA GRAVAÇÃO DOS REGISTROS INCLUÍDOS
@type function
@version 1.0
@author dario.junior
@since 26/11/2020
@return Logical, True
/*/
STATIC FUNCTION GTESAT04I(oMdl)
Local nOperac   :=  oMdl:GetOperation()
Local oVw       :=  FWViewActive()
Local oCab      :=  oMdl:GetModel('SD3MASTER')
Local cDoc      :=  oCab:GetValue("CDOC")
Local cTm       :=  oCab:GetValue("CTM")
Local cOrdem    :=  oCab:GetValue("CORDEM")
Local cCc       :=  oCab:GetValue("CCC")
Local cArmazem  :=  oCab:GetValue("CLOCAL")
Local aGrid     :=  {}
Local _aCab1    :=  {}
Local _aItem    :=  {}
Local _atotitem :=  {}
Private lMsHelpAuto := .F. // se .t. direciona as mensagens de help
Private lMsErroAuto := .F. //necessario a criacao
_aCab1 := {{"D3_DOC"    ,cDoc       ,NIL    },;
           {"D3_TM"     ,cTm        ,NIL    },;
           {"D3_CC"     ,cCc        ,NIL    },;
           {"D3_EMISSAO",ddatabase  ,NIL    }}
For n = 1 To Len(oCab:ADATAMODEL[2,1,2])
    Aadd(aGrid,oCab:ADATAMODEL[2,1,2,n,1,1])
Next
If nOperac  ==  3   //  Inclusão
    For n = 1 To Len(aGrid)
        _aItem:={   {"D3_COD"       ,aGrid[n,1]         ,NIL    },;
                    {"D3_UM"        ,aGrid[n,4]         ,NIL    },; 
                    {"D3_QUANT"     ,aGrid[n,3]         ,NIL    },;
                    {"D3_QTSEGUM"   ,aGrid[n,5]         ,NIL    },;
                    {"D3_SEGUM"     ,aGrid[n,6]         ,NIL    },;
                    {"D3_LOCAL"     ,cArmazem           ,NIL    },;
                    {"D3_ORDEM"     ,cOrdem             ,NIL    },;
                    {"D3_CONTA"     ,aGrid[n,7]         ,NIL    },;
                    {"D3_OP"        ,cOrdem + "OS001"   ,NIL    },;
                    {"D3_ZOBS"      ,"TESTE"            ,NIL    }}
        aadd(_atotitem,_aitem)
    Next
    BeginTransaction()
    MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3)
    If lMsErroAuto
//        Mostraerro()
        DisarmTransaction()
        break
    EndIf

    oVw:Refresh()
    oVw:DeActivate()
    oVw:SetCloseOnOk({|| .T.})
    oVw:oOwner:End()

    //oMdl:Activate()
    //oMdl:CommitData()
    //oMdl:DeActivate()
    //oMdl:Destroy()
EndIf
RETURN
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/{Protheus.doc} GTESAT04A
description: FUNÇÃO PARA GRAVAÇÃO DAS ALTERAÇÕES NOS REGISTROS
@type function
@version 1.0
@author dario.junior
@since 26/11/2020
@return Logical, True
/*/
STATIC FUNCTION GTESAT04A()
    Alert('Alteração')
RETURN(.T.)
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
/*/{Protheus.doc} GTESAT041
description: FUNÇÃO PARA CRIAR OBJETO REFERENTE AO CABEÇALHO DA MODELO 2 DA ROTINA DE MOVIMENTAÇÕES INTERNAS PERSONALIZADA.
@type function
@version 1.0
@author dario.junior
@since 30/11/2020
@return Object, oStrSD3M
/*/
STATIC FUNCTION GTESAT041(nOption,oMdl)
Local   oStrSD3
Local   aAux :=  {}
Do Case
/*
    Case nOption = 1        //  Cabeçalho (Model)
        oStrSD3 :=  FWFORMSTRUCT(1,"SD3")
*/

    Case nOption = 1        //  Cabeçalho (Model)
        oStrSD3 :=  FWFORMMODELSTRUCT():New()
        oStrSD3:AddField("Documento"            ,"CDOC"      ,"CDOC"      , "C",009,0,                                                                                ,                                   ,,.T.,{|| GETSXENUM("SD3","D3_DOC")},,,,)
        oStrSD3:AddField("Armazem"              ,"CLOCAL"    ,"CLOCAL"    , "C",002,0,{|| GTESAT04VL("CLOCAL",FWFldGet("CLOCAL"))}          ,                                   ,,.T.,                              ,,,,)
        If  SubsTr(cFilAnt,1,2) =  "02" //  Conesul
            oStrSD3:AddField("Descricao Armazem","NNR_DESCRI","NNR_DESCRI", "C",020,0,                                                      ,{|| .F.}                           ,,.T.,                              ,,,,)
            oStrSD3:AddField("Município"        ,"CDESCMUN"  ,"CDESCMUN"  , "C",030,0,                                                      ,{|| .F.}                           ,,.F.,                              ,,,,)
            oStrSD3:AddField("Descrição C.C."   ,"CDESCCC"   ,"CDESCCC"   , "C",030,0,                                                      ,{|| .F.}                           ,,.F.,                              ,,,,)
        EndIf
        oStrSD3:AddField("TP Movimento"         ,"CTM"       ,"CTM"       , "C",003,0,{|| GTESAT04VL("CTM",FWFldGet("CTM"))}                ,                                   ,,.T.,                              ,,,,)
        oStrSD3:AddField("Ordem de Serviço"     ,"CORDEM"    ,"CORDEM"    , "C",006,0,{|| GTESAT04VL("CORDEM",FWFldGet("CORDEM"))}          ,                                   ,,.F.,                              ,,,,)
        oStrSD3:AddField("Bem MNT"              ,"TJ_CODBEM" ,"TJ_CODBEM" , "C",016,0,                                                      ,{|| .F.}                           ,,.F.,                              ,,,,)
        oStrSD3:AddField("Centro de Custos"     ,"CCC"       ,"CCC"       , "C",009,0,                                                      ,{||  EMPTY(FWFldGet("CORDEM"))}    ,,.T.,                              ,,,,)
        oStrSD3:AddField("Descrição C.C."       ,"CDESCCC"   ,"CDESCCC"   , "C",030,0,                                                      ,{|| .F.}                           ,,.F.,                              ,,,,)
        aAux := FwStruTrigger(  "CORDEM", "CCC", "STJ->TJ_CCUSTO", .T. , "STJ" , 1 , "xFilial('STJ') +  CORDEM" , "!Empty(CORDEM)","01" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "CORDEM", "TJ_CODBEM", "STJ->TJ_CODBEM", .T. , "STJ" , 1 , "xFilial('STJ') +  CORDEM" , "!Empty(CORDEM)","02" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "CCC", "CDESCMUN", "CTT->CTT_DESC01", .T. , "CTT" , 1 , "xFilial('CTT') +  SUBSTRING(CCC,1,4)" , "!Empty(CCC)","03" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "CCC", "CDESCCC", "CTT->CTT_DESC01", .T. , "CTT" , 1 , "xFilial('CTT') +  CCC" , "!Empty(CCC)","04" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "CLOCAL"  ,   "NNR_DESCRI",   "NNR->NNR_DESCRI"   , .T. , "NNR" , 1 , "xFilial('NNR') +  CLOCAL",   "!Empty(CLOCAL)"  ,   "05" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )

    Case nOption = 2        //  Itens (Model)
        oStrSD3 :=  FWFORMMODELSTRUCT():New()
        oStrSD3:AddField("Código do Produto"    ,"D3_COD"    ,"D3_COD"    , "C",012,0,{|| GTESAT04VL("D3_COD",FWFldGet("D3_COD"))}          ,                                   ,,.T.,                              ,,,,)
        oStrSD3:AddField("Descricao do Produto" ,"D3_DESCRI" ,"D3_DESCRI" , "C",200,0,                                                      ,{|| .F.}                           ,,.T.,                              ,,,,)
        oStrSD3:AddField("Quantidade"           ,"D3_QUANT"  ,"D3_QUANT"  , "N",014,4,{|| GTESAT04VL("D3_QUANT",FWFldGet("D3_QUANT"))}      ,                                   ,,.T.,                              ,,,,)
        oStrSD3:AddField("1ª U.M."              ,"D3_UM"     ,"D3_UM"     , "C",002,0,                                                      ,{|| .F.}                           ,,.T.,                              ,,,,)
        oStrSD3:AddField("Quant. 2ª U.M. "      ,"D3_QTSEGUM","D3_QTSEGUM", "N",014,4,{|| GTESAT04VL("D3_QTSEGUM",FWFldGet("D3_QTSEGUM"))}  ,                                   ,,.F.,                              ,,,,)
        oStrSD3:AddField("2ª U.M."              ,"D3_SEGUM"  ,"D3_SEGUM"  , "C",002,0,                                                      ,{|| .F.}                           ,,.F.,                              ,,,,)
        oStrSD3:AddField("CONTA CONTABIL"       ,"D3_CONTA"  ,"D3_CONTA"  , "C",020,0,                                                      ,{|| .F.}                           ,,.F.,                              ,,,,)
        aAux :=  {}
        aAux := FwStruTrigger(  "D3_COD"    ,   "D3_DESCRI" ,   "SB1->B1_DESC"              , .T. , "SB1" , 1 , "xFilial('SB1') +  D3_COD",   "!Empty(D3_COD)"      ,   "06" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "D3_COD"    ,   "D3_UM"     ,   "SB1->B1_UM"                , .T. , "SB1" , 1 , "xFilial('SB1') +  D3_COD",   "!Empty(D3_COD)"      ,   "07" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "D3_COD"    ,   "D3_SEGUM"  ,   "SB1->B1_SEGUM"             , .T. , "SB1" , 1 , "xFilial('SB1') +  D3_COD",   "!Empty(D3_COD)"      ,   "08" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "D3_QUANT"  ,   "D3_QTSEGUM",;
        "IIF(SB1->B1_TIPCONV == 'M', D3_QUANT * SB1->B1_CONV, D3_QUANT / SB1->B1_CONV)"     , .T. , "SB1" , 1 , "xFilial('SB1') +  D3_COD",   "!Empty(D3_SEGUM)"    ,   "09" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "D3_QTSEGUM"  ,   "D3_QUANT",;
        "IIF(SB1->B1_TIPCONV == 'D', D3_QTSEGUM * SB1->B1_CONV, D3_QTSEGUM / SB1->B1_CONV)" , .T. , "SB1" , 1 , "xFilial('SB1') +  D3_COD",   "!Empty(D3_QTSEGUM)"  ,   "10" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
        aAux :=  {}
        aAux := FwStruTrigger(  "D3_COD"  ,   "D3_CONTA"    ,   "SB1->B1_CONTA"             , .T. , "SB1" , 1 , "xFilial('SB1') +  D3_COD",   "!Empty(D3_COD)"      ,   "11" )
        oStrSD3:AddTrigger( aAux[1] , aAux[2] , aAux[3] , aAux[4] )
   Case nOption = 3        //  Cabeçalho (View)
        oStrSD3 :=  FWFORMVIEWSTRUCT():New()
        oStrSD3:AddField("CDOC"             ,"01","Documento"       ,"Numero do Documento"  ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.F.)
        oStrSD3:AddField("CLOCAL"           ,"02","Armazem"         ,"Armazem"              ,{""},"C","@!"                  ,,"NNRFIL" ,.T.,"","",,,"",.F.)
        If  SubsTr(cFilAnt,1,2) =  "02" //  Conesul
            oStrSD3:AddField("CLOCAL"       ,"03","Armazem"         ,"Armazem"              ,{""},"C","@!"                  ,,"NNRFIL" ,.T.,"","",,,"",.F.)
            oStrSD3:AddField("NNR_DESCRI"   ,"04","Descr. Armazem"  ,"Descricao Armazem"    ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.T.)
            oStrSD3:AddField("CDESCMUN"     ,"08","Município"       ,"Município"            ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.T.)
        EndIf
        oStrSD3:AddField("CTM"              ,"05","TM"              ,"Tipo do Movimento"    ,{""},"C","@!"                  ,,"SF5"    ,.T.,"","",,,"",.F.)
        oStrSD3:AddField("CORDEM"           ,"06","O.S."            ,"Ordem de Serviço"     ,{""},"C","@!"                  ,,"STJLIB" ,.T.,"","",,,"",.F.)
        oStrSD3:AddField("TJ_CODBEM"        ,"07","Bem MNT"         ,"Bem MNT"              ,{""},"C","@!"                  ,,""       ,.T.,"","",,,"",.T.)
        oStrSD3:AddField("CCC"              ,"09","C.Custo"         ,"Centro de Custos"     ,{""},"C","@!"                  ,,""       ,.T.,"","",,,"",.F.)
        oStrSD3:AddField("CDESCCC"          ,"10","Descrição C.C."  ,"Descrição C.C."       ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.T.)
    Case nOption = 4        //  Itens (View)
        oStrSD3 :=  FWFORMVIEWSTRUCT():New()
        oStrSD3:AddField("D3_COD"           ,"01","Produto"         ,"Código do Produto"    ,{""},"C","@!"                  ,,"SB1"    ,.T.,"","",,,"",.F.)
        oStrSD3:AddField("D3_DESCRI"        ,"02","Descricao"       ,"Descricao do Produto" ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.T.)
        oStrSD3:AddField("D3_QUANT"         ,"03","Qtd. 1ª U.M."    ,"Quantidade 1ª U.M."   ,{""},"N","@E 999,999,999.9999" ,,""       ,.T.,"","",,,"",.F.)
        oStrSD3:AddField("D3_UM"            ,"04","1ª U.M."         ,"Codigo da 1ª U.M."    ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.F.)
        oStrSD3:AddField("D3_QTSEGUM"       ,"05","Qtd. 2ª U.M."    ,"Quantidade 2ª U.M."   ,{""},"N","@E 999,999,999.9999" ,,""       ,.T.,"","",,,"",.F.)
        oStrSD3:AddField("D3_SEGUM"         ,"06","2ª U.M."         ,"Codigo da 2ª U.M."    ,{""},"C","@!"                  ,,""       ,.F.,"","",,,"",.F.)
EndCase
RETURN(oStrSD3)
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION GTESAT04VL(cCpo,cConteud)
Local   lRet    :=  .F.
Local   cQuery  :=  ""
Local   aArray	:=	{}
If  Empty(cConteud)
    If Type(aCpoRet[1]) <> "U"
        If !Empty(aCpoRet[1])
            cConteud    :=  aCpoRet[1]
        EndIf
    Else
        Return(lRet)
    EndIf
EndIf
Do Case
    Case    cCpo    =   "CORDEM"
        cQuery  :=  "   SELECT	TJ_ORDEM    "
        cQuery  +=  "   FROM	"  +   RetSqlName("STJ")    +   "   "
        cQuery  +=  "   WHERE	TJ_FILIAL			=	'"  +   xFilial("STJ")  +   "'   "
        cQuery  +=  "   AND		TJ_ORDEM			=	'"  +   cConteud    +   "'  "
        cQuery  +=  "   AND		TJ_SITUACA			=	'L' "
        cQuery  +=  "   AND		TJ_TERMINO			=	'N' "
        cQuery  +=  "   AND		"  +   RetSqlName("STJ")    +   ".D_E_L_E_T_	=	''  "
        aArray	:=	U_Qry2Array(cQuery)
        If	!Empty(aArray)
            lRet    :=  .T.
        EndIf
    Case    cCpo    =   "CTM"
        If  ExistCpo("SF5",cConteud,1)
            lRet    :=  .T.
        EndIf
    Case    cCpo    =   "D3_COD"
        If  ExistCpo("SB1",cConteud,1)
            lRet    :=  .T.
        EndIf
    Case    cCpo    =   "CLOCAL"
        If  ExistCpo("NNR",cConteud,1)
            lRet    :=  .T.
        EndIf
    Case    cCpo    =   "D3_QUANT"  .OR.    cCpo    =   "D3_QTSEGUM"
        If  cCpo    =   "D3_QUANT"
            cQuery  :=  "   SELECT	B2_QATU    "
        Else
            cQuery  :=  "   SELECT	B2_QTSEGUM    "
        EndIf
        cQuery  +=  "   FROM	"  +   RetSqlName("SB2")    +    "   "
        cQuery  +=  "   WHERE	B2_FILIAL			=	'"  +   xFilial("SB2")          +   "'  "
        cQuery  +=  "   AND		B2_LOCAL			=	'"  +   FWFldGet("CLOCAL")    +   "'  "
        cQuery  +=  "   AND		B2_COD  			=	'"  +   FWFldGet("D3_COD")      +   "'  "
        cQuery  +=  "   AND		"  +   RetSqlName("SB2")    +   ".D_E_L_E_T_	=	''  "
        aArray	:=	U_Qry2Array(cQuery)
        If	!Empty(aArray)
            If cConteud <= aArray[1,1]
                lRet    :=  .T.
            EndIf
        EndIf
EndCase

RETURN(lRet)
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
