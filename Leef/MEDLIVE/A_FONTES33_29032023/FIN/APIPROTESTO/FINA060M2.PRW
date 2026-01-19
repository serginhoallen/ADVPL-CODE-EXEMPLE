#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : FINA060M2                                                   ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Trnasferencia protesto                                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function FINA060M2
// Declaracao de variavel
Private aCpoInfo    := {}
Private aCampos     := {}
Private aCpoData    := {}
Private oTable      := Nil
Private oMarkBrow   := Nil


If !Pergunte("FINA060F")

    Aviso("Atencao","Operacao cancelada pelo operador",{"Ok"},2)
    Return 

Endif

oMarkBrow := FwMarkBrowse():New()
oMarkBrow:SetAlias('SE1')
oMarkBrow:SetFieldMark('E1_OK')
oMarkBrow:SetSemaphore(.T.)
oMarkBrow:SetMenuDef('FINA060M2')
oMarkBrow:SetDescription('Títulos para protesto')
oMarkBrow:AddFilter("Filtro","E1_PORTADO+E1_AGEDEP+E1_CONTA = " + MV_PAR03 + MV_PAR04 + MV_PAR05 + " .AND. E1_SALDO <> 0 .AND. E1_EMISSAO>=STOD('"+DTOS(MV_PAR01)+"') .AND. E1_EMISSAO<=STOD('"+DTOS(MV_PAR02)+"')" ,.T.,.F.,,.T.)
oMarkBrow:SetAllMark( { || fInvert() } )
oMarkBrow:Activate()

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : MenuDef                                                     ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Trnasferencia multipla menu                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   
Static Function MenuDef
Local aRotina := {}

    Add Option aRotina Title 'Transferencia'        Action 'u_AutoTra()'         Operation 3 Access 0
    Add Option aRotina Title 'Totalizador'          Action 'u_BTotal()'         Operation 5 Access 0
    

Return(aRotina)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : AUTOTRA                                                     ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Trnasferencia multipla execucao                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Carima geral                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 

User Function BTotal
Local cMarca        := oMark:Mark()
Local nTotal        :=  0
Local nQtdTi        :=  0
Local cQuery        :=  "SELECT * FROM " + RetSqlName('SE1') + " WHERE E1_OK = '" + cMarca + "' AND D_E_L_E_T_ <> '*'"


//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF
    
//crio o novo alias
cQuery  :=  ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSE1",.T.,.T.)
DbselectArea("TRBSE1")
TRBSE1->(dbGoTop())

If !Eof()

    While !Eof()

        nTotal += E1_SALDO
        nQtdTi += 1
        
        Dbskip()

    Enddo

Endif

//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
IF Select("TRBSE1") <> 0
    DbSelectArea("TRBSE1")
    DbCloseArea()
ENDIF


Alert("Foram selecionados " + Alltrim(Str(nQtdTi)) + " totalizando R$" + Alltrim(TRANSFORM(nTotal,"@E 999,999,999,999.99")))

Return

User Function AutoTra
// Declaracao de variavel
Local aTit          :=  {}
Local cBanco        :=  ""
Local cAgencia      :=  ""
Local cConta        :=  ""
Local cSituaca      :=  "1"
Local dDataMov      :=  Date()
Local cMarca        := oMark:Mark()
 
//-- Variáveis utilizadas para o controle de erro da rotina automática
Local aErroAuto     := {}
Local cErroRet      := ""
Local nCntErr       := 0
 
Private lMsErroAuto     := .F.
Private lMsHelpAuto     := .T.
Private lAutoErrNoFile  := .T.

DbselectArea("SE1")
Dbsetorder(1)
DBGOTOP()

If !Eof()

    While !Eof()

        If oMark:IsMark(cMarca)
    
            cBanco        :=  E1_PORTADO
            cAgencia      :=  E1_AGEDEP
            cConta        :=  E1_CONTA
                    
            //Chave do título    
            AAdd(aTit, {"E1_PREFIXO",   PadR(E1_PREFIXO,   TamSX3("E1_PREFIXO")[1]),   Nil})
            AAdd(aTit, {"E1_NUM",       PadR(E1_NUM,       TamSX3("E1_NUM")[1]),       Nil})
            AAdd(aTit, {"E1_PARCELA",   PadR(E1_PARCELA,   TamSX3("E1_PARCELA")[1]),   Nil})
            AAdd(aTit, {"E1_TIPO",      PadR(E1_TIPO,      TamSX3("E1_TIPO")[1]),      Nil})
        
            //Informações bancárias        
            AAdd(aTit, {"AUTDATAMOV",   dDataMov,               Nil})
            AAdd(aTit, {"AUTBANCO",     PadR(cBanco,            TamSX3("A6_COD")[1]),       Nil})
            AAdd(aTit, {"AUTAGENCIA",   PadR(cAgencia,          TamSX3("A6_AGENCIA")[1]),   Nil})
            AAdd(aTit, {"AUTCONTA",     PadR(cConta,            TamSX3("A6_NUMCON")[1]),    Nil})
            AAdd(aTit, {"AUTSITUACA",   PadR(cSituaca,          TamSX3("E1_SITUACA")[1]),   Nil})
            AAdd(aTit, {"AUTNUMBCO",    PadR(E1_NUMBCO,         TamSX3("E1_NUMBCO")[1]),    Nil})
            AAdd(aTit, {"AUTGRVFI2",    .T.,                    Nil})
        
            //Carteira descontada deve ser encaminhado o valor de crédito, desconto e IOF já calculados
            If cSituaca $ "2|7"
                AAdd(aTit, {"AUTDESCONT",   000,                Nil})
                AAdd(aTit, {"AUTCREDIT",    E1_SALDO,           Nil})
                AAdd(aTit, {"AUTIOF",       0,                  Nil})
            EndIf
        
            MsExecAuto({|operacao, titulo| FINA060(operacao, titulo)}, 2, aTit)
        
            If lMsErroAuto

                aErroAuto := GetAutoGRLog()
                
                For nCntErr := 1 To Len(aErroAuto)
                    cErroRet += aErroAuto[nCntErr]
                Next nCntErr
        
                Conout(cErroRet)

            Else
            
                aTit    := {}
            
            EndIf

        EndIf
        
        DbselectArea("SE1")
        Dbskip()

    Enddo

Endif

If TCSQLExec("UPDATE " + RetSqlName('SE1') + " SET E1_OK = '  '") < 0 

	Conout("ERRO 008 - " +  TCSQLError())
	Return
	
Endif 

Return Nil
