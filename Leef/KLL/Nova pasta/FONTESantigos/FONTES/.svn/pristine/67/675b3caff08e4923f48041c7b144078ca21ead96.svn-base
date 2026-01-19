#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTALTEMP
Ponto de entrada que informará os novos dados alterados do empenho individual

Grava em variável publica os dados originais dos empenhos
//D4_FILIAL+D4_COD+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE

@type function
@author Rafael Scheibler
@since 27/07/2020
@version 1.0

/*/
User Function MTALTEMP()

Local aRet := PARAMIXB //dados antigos

if TYPE ("_aAlt380KLL") == "U"
    Public _aAlt380KLL := {}
endif

//Grava dados na tabela Publica - esses dados serão comparados após o fim da rotina.
IF ALTERA .AND. "MATA380" $ FUNNAME()
    AADD(_aAlt380KLL,{xFilial("SD4"),PARAMIXB[1],PARAMIXB[9],PARAMIXB[10],PARAMIXB[5],PARAMIXB[6],PARAMIXB[3],RetCodUsr(),Date(),Time()})
ENDIF

Return aRet
