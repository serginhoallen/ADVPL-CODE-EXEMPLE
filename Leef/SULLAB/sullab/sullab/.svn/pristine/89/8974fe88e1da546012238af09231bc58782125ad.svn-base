//********************************************************************************************************************************************
// ****  NESTE FONTE ESTAO OS PONTOS DE ENTRADAS  ****
//********************************************************************************************************************************************
// @Programa: MTASF2
// @Descrição: Ponto de Entrada executado apos gravação da Nota no SF2.
//********************************************************************************************************************************************
// @Programa: MSD2460()
// @Descrição: PE. APOS GRAVACAO DO ITEM NA SD2
//********************************************************************************************************************************************
// @Programa: FISTRFNFE()
// @Descrição: MENU NO BROWSER DO SPEDNFE - EMITE SEFAZ NO FATURAMENTO //
//********************************************************************************************************************************************

//********************************************************************************************************************************************
//  ***** NESTE FONTE ESTAO AS FUNCOES DE USUARIO CHAMADAS PELOS PE.  ******
//********************************************************************************************************************************************
// @Programa:  User Function CONF_NFE
// @Descrição: Chamado pelo PE. FISTRFNFE - Tem a Função de Corrigir Notas de gerada pelo "Prepara Documento" Antes da Transmissao da Sefaz.
//             Após a Transmissao será inibida a manutenção dos campos
//             Campos liberados para manutenção : 
//             SF2->F2_ESPECI1 : Especie do Volume na Nota
//             SF2->F2_VOLUME1 : Volumes da Nota
//             SF2->F2_PBRUTO  : Peso Bruto
//             SF2->F2_PLIQUI  : Peso Liquido
//             SF2->F2_TPFRETE : Tipo de Frete (Cif/Fob)
//             SF2->F2_MENNOTA : Mensagem da Nota.
//********************************************************************************************************************************************


#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#include "protheus.ch"

User Function MTASF2()
local oNewDialog
local _nF2_VOLUME1 := 0.00
local _nF2_ESPECI1 := ""
local _nF2_PBRUTO := 0.00
local _nF2_PLIQUI := 0.00
local _nF2_TRANSP := ""
local _nF2_COND   := ""
local _nF2_NOTA   := ""
local _nF2_FRETE  := 0.00
local _nF2_MENNOTA:= ""
local __msgped    :={}
local nopcao:=0
local _in    	  := 0
local _nC5_MENNOTA := ""
Local _nC5_OBSNFSE := ""
nopcao:=0
_nF2_ESPECI1 := SF2->F2_ESPECI1
_nF2_VOLUME1 := SF2->F2_VOLUME1
_nF2_TRANSP  := SF2->F2_TRANSP
_nF2_PBRUTO := SF2->F2_PBRUTO
_nF2_PLIQUI := SF2->F2_PLIQUI
if len(alltrim(SF2->F2_MENNOTA))>0
   _nF2_MENNOTA:= alltrim(FwNoAccent(SF2->F2_MENNOTA))
else
   _nF2_MENNOTA:= alltrim(FwNoAccent(SC5->C5_MENNOTA))
endif   
_nC5_OBSNFSE:= NoAcento(OemToAnsi(SC5->C5_OBSNFSE))
_nF2_COND   := SF2->F2_COND
_nD2_PEDIDO := SD2->D2_PEDIDO
_nF2_FRETE  := SF2->F2_FRETE
_nF2_TPFRETE:= SF2->F2_TPFRETE
_nF2_NOTA    := SF2->F2_DOC 
__msgped:=_PegaPedNf(_nF2_NOTA)
if len(__msgped)>0
    for _in := 1 to  len(__msgped)
        _nC5_MENNOTA:= _nC5_MENNOTA + FwNoAccent(alltrim(__msgped[_in,2])) + ','
    next _in
    _nC5_MENNOTA := left(_nC5_MENNOTA,len(_nC5_MENNOTA)-1)
endif
_nF2_MENNOTA:=_nC5_MENNOTA + space((len(SF2->F2_MENNOTA) - len(_nC5_MENNOTA)))
DEFINE MSDIALOG oNewDialog TITLE "Especie/Volumes " + _nD2_PEDIDO + " NOTA " + _nF2_NOTA FROM 000, 000  TO 350, 600 COLORS 0, 16777215 PIXEL
@ 010,010 SAY "Especie...:" OF oNewDialog PIXEL SIZE 060,007
@ 010,070 MSGET _nF2_ESPECI1 PICTURE PesqPict("SF2","F2_ESPECI1") OF oNewDialog PIXEL SIZE 040,006

@ 020,010 SAY "Volume....:" OF oNewDialog PIXEL SIZE 060,007
@ 020,070 MSGET _nF2_VOLUME1 PICTURE PesqPict("SF2","F2_VOLUME1") OF oNewDialog PIXEL SIZE 040,006

@ 030,010 SAY "Peso Bruto:" OF oNewDialog PIXEL SIZE 060,007
@ 030,070 MSGET _nF2_PBRUTO PICTURE PesqPict("SF2","F2_PBRUTO") OF oNewDialog PIXEL SIZE 040,006

@ 040,010 SAY "Peso Liq..:" OF oNewDialog PIXEL SIZE 060,007
@ 040,070 MSGET _nF2_PLIQUI PICTURE PesqPict("SF2","F2_PLIQUI") OF oNewDialog PIXEL SIZE 040,006

@ 050,010 SAY "Cond.Pagto:" OF oNewDialog PIXEL SIZE 060,007
@ 050,070 MSGET _nF2_COND PICTURE PesqPict("SF2","F2_COND") OF oNewDialog PIXEL SIZE 040,006

@ 060,010 SAY "FRETE     : " + TRANSFORM(_nF2_FRETE,PesqPict("SF2","F2_FRETE")) OF oNewDialog PIXEL SIZE 060,007
//@ 060,070 MSGET _nF2_FRETE PICTURE PesqPict("SF2","F2_FRETE") OF oNewDialog PIXEL SIZE 040,006

@ 070,010 SAY "MENSAG.PEDIDO(s):" OF oNewDialog PIXEL SIZE 060,007
@ 070,070 SAY _nC5_MENNOTA  OF oNewDialog PIXEL SIZE 150,006

@ 080,010 SAY "MENSAG.NOTA  :" OF oNewDialog PIXEL SIZE 060,007
@ 080,070 MSGET _nF2_MENNOTA PICTURE PesqPict("SC5","C5_MENNOTA") OF oNewDialog PIXEL SIZE 090,006

@ 090,010 SAY "Transp.    :" OF oNewDialog PIXEL SIZE 070,009
@ 090,070 MSGET _nF2_TRANSP PICTURE PesqPict('SC5','C5_TRANSP') F3 CpoRetF3('C5_TRANSP','SA4') OF oNewDialog PIXEL SIZE 80,009 HASBUTTON 

@ 100,010 SAY 'Tp.Frete   :'  OF oNewDialog PIXEL SIZE 060,009
@ 100,070 MSGET _nF2_TPFRETE PICTURE PesqPict('SC5','C5_TPFRETE') OF oNewDialog PIXEL SIZE 040,006 


@ 110,010 BUTTON "&Sair sem Gravar" SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
@ 110,070 BUTTON "&Grava" SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL


ACTIVATE MSDIALOG oNewDialog CENTERED

if nopcao =1 
 RecLock("SF2",.F.)
 SF2->F2_ESPECI1 := _nF2_ESPECI1
 SF2->F2_VOLUME1 := _nF2_VOLUME1
 SF2->F2_PBRUTO  := _nF2_PBRUTO
 SF2->F2_PLIQUI  := _nF2_PLIQUI
 SF2->F2_TRANSP  := _nF2_TRANSP 
 SF2->F2_COND    := _nF2_COND
 SF2->F2_TPFRETE := _nF2_TPFRETE
 SF2->F2_MENNOTA := _nF2_MENNOTA
 MsUnlock("SF2")
else
 if len(alltrim(SF2->F2_MENNOTA))<=0 .and. len(alltrim(_nF2_MENNOTA))>0
    RecLock("SF2",.F.)
    SF2->F2_MENNOTA := _nF2_MENNOTA
    MsUnlock("SF2")
 endif
 MsgStop("Saindo sem Alterar Especie/Volume !")
endif
RecLock("SC5",.F.)
// SC5->C5_MENNOTA := _nC5_MENNOTA
SC5->C5_OK := iif(Empty(SC5->C5_NOTA),"N ","  ")
SC5->C5_OBSNFSE :=_nC5_OBSNFSE
MsUnlock("SC5")
Return

static function _PegaPedNf(_xNOTA)
Local ppn_cAlias := GetNextAlias()
Local _msgPed    := {}  
Local aArea := GetArea()
cQuery := " SELECT DISTINCT SD2.D2_PEDIDO AS D2_PEDIDO, "
cQuery += " (SELECT TOP (100) PERCENT C5_MENNOTA AS wmensag FROM "+RetSqlName('SC5')+" AS SC5 WHERE (D_E_L_E_T_ = ' ') AND (C5_NUM = SD2.D2_PEDIDO AND C5_FILIAL = SD2.D2_FILIAL)) AS C5_MENNOTA "
cQuery += " FROM "+RetSqlName('SD2')+" AS SD2 "
cQuery += " WHERE SD2.D2_FILIAL = '"+xFilial("SD2")+"' "
cQuery += "   AND SD2.D2_DOC = '" + _xNOTA + "' "
cQuery += "   AND SD2.D_E_L_E_T_ <> '*' "
//Criar alias temporário
TCQUERY cQuery NEW ALIAS (ppn_cAlias)
DbSelectArea(ppn_cAlias)
(ppn_cAlias)->(DbGoTop())
If (ppn_cAlias)->(Eof())
//	MsgAlert('Nada Selecionado ',' ATENCAO ')  //"Relatório vazio! Verifique os parâmetros."##"Atenção"
else  
 While (ppn_cAlias)->(!Eof())
       AADD(_msgPed,{(ppn_cAlias)->D2_PEDIDO,(ppn_cAlias)->C5_MENNOTA})
      (ppn_cAlias)->(dBskip())
 EndDo
endif
(ppn_cAlias)->(DbCloseArea())
RestArea( aArea )
Return(_msgPed)

