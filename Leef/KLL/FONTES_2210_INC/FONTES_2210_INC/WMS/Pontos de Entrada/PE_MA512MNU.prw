#Include "Protheus.Ch"
#include "rwmake.ch"


/*/{Protheus.doc} WMSA002
//Esse ponto de entrada é executado antes da abertura do Browse (caso Browse inicial da rotina esteja habilitado) 
//ou antes da apresentação do Menu de opções (caso Browse inicial esteja desabilitado).
@author Celso Rene
@since 31/07/2019
@version 1.0
@type function
/*/
User Function MA512MNU()

// aadd(aRotina,{'TEXTO DO BOTÃO','NOME DA FUNÇÃO' , 0 , 3,0,NIL})   
// ONDE:Parametros do array a Rotina:
// 1. Nome a aparecer no cabecalho
// 2. Nome da Rotina associada    
// 3. Reservado                        
// 4. Tipo de transação a ser efetuada:     1 - Pesquisa e posiciona em um banco de dados      
// 											2 - Apenas mostra os campos                  
// 											3 - Inclui registros no bancos de dados            
// 											4 - Altera o registro corrente                     
// 											5 - Remove o registro corrente do banco de dados 
// 5. Nível de acesso                                   
// 6. Habilita Menu Funcional

    aadd(aRotina,{'Peso e Especie','U_PESO512()' , 0 , 3,0,NIL})

Return(.T.)


/*/{Protheus.doc} PESO512
//Rotina para gravaca dos pesos e especie do documento.
@author Celso Rene
@since 24/09/2019
@version 1.0
@type function
/*/
User Function PESO512()

    Private cNotaFis := SF2->F2_DOC
    Private dEmissao := SF2->F2_EMISSAO
    Private nPbruto  := SF2->F2_PBRUTO
    Private nPliq    := SF2->F2_PLIQUI
    Private cEspecie := SF2->F2_ESPECI1
    Private cVolume  := SF2->F2_VOLUME1
    Private cTransp  := SF2->F2_TRANSP
    Private cCliente := SF2->F2_CLIENTE + SF2->F2_LOJA
    Private nValNot  := SF2->F2_VALBRUT
    Private _cMnenota := SF2->F2_MENNOTA

    DbSelectArea("SA1")
    DbSetOrder(1)
    DbSeek( xFilial("SA1") + cCliente)
    If !EOF()
        cCliente := cCliente+" - "+SA1->A1_Nome
        cCGC := SA1->A1_CGC
        cIE := SA1->A1_INSCR
    Endif
    DbSelectArea("SF2")
    @ 00,000 TO 300,500 DIALOG FASPedb TITLE "Alteracao dos dados de Embarque das Notas Fiscais"
    @ 10,010 Say "Nr.da Nota Fiscal:"
    @ 10,70 say cNotaFis
    @ 10,10 SAY 'em '+ DtoC(dEmissao)
//@ 10,104 SAY dEmissao
    @ 17,010 Say "Cliente :"
    @ 17,70 Say cCliente
    @ 24,010 say "CGC-MF/IE : "
    @ 24,70 say cCGC+" / "+cIE
    @ 31,010 say "Valor da Nota : "+TRANSFORM(nValNot,"@e R$9,999,999.99")
    @ 042,010 Say "Peso Br: "
    @ 042,70 Get nPbruto pict "@E 99999.99"
    @ 050,010 Say "Peso Lq: "
    @ 050,70 Get nPliq pict "@E 99999.99"
    @ 060,010 Say "Especie: "
    @ 060,70 Get cEspecie
    @ 070,010 Say "Volume.: "
    @ 070,70 Get cVolume pict "999999"
    @ 080,010 Say "Transpor.: "
    @ 080,70 Get cTransp VALID ExistCpo("SA4",cTransp) F3 "SA4"

    @ 090,010 Say "Mens. Nota: "
    @ 100,10 get _cMnenota //pict "@!" VALID Vazio() .OR. Texto()                                               

    @ 120,200  BUTTON "_Gravar"   Size 50,12 ACTION FGrava()
    @ 135,200  BUTTON "_Abandona" Size 50,12 ACTION close(FasPedb)
    ACTIVATE DIALOG FasPedb CENTER

Return()


/*/{Protheus.doc} FGrava
//Atualizando SF2 - peso 
@author Celso Rene
@since 31/07/2019
@version 1.0
@type function
/*/
Static Function FGrava()
    DbSelectArea("SF2")
    RecLock("SF2",.F.)
    SF2->F2_PBRUTO   := nPbruto
    SF2->F2_PLIQUI   := nPliq
    SF2->F2_ESPECIE1 := cEspecie
    SF2->F2_VOLUME1  := cVolume
    SF2->F2_TRANSP   := cTransp
    SF2->F2_MENNOTA  := _cMnenota
    MsUnlock()
    DbSelectArea("SF2")
    Close( FasPedb )

Return()
