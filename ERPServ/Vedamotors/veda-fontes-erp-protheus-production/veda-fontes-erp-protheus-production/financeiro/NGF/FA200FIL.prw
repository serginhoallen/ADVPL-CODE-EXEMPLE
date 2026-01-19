#Include "TOTVS.CH"
#Include "RWMAKE.CH"
#INCLUDE "topconn.ch"
 
/*/{Protheus.doc} FA200FIL
Ponto de entrada para substituição da pesquisa do Título a Receber.
 
paramixb: aValores (consultar TDN - https://tdn.totvs.com/x/kKL8J)
 
@type       Function
@author     Willian Wamser
@since      20/03/2024
@return     Nil
/*/
User Function FA200FIL()
 
    Local cNumTitPar    As Character
    Local cTitulo:=""
    Local cParcela:=""    
    Local cTitPar:=""

    cNumTitPar  := paramIXB[1]
    cTitulo:=SubStr(cNumTitPar, 1, At(' ', cNumTitPar)-1)
    cParcela:=AllTrim(SubStr(cNumTitPar, At(' ', cNumTitPar)+1, Len(cNumTitPar)))
    cTitPar:=Padr(cTitulo,TAMSX3("E1_NUM")[1]," ")+cParcela
      
    //Sua forma para pesquisa do título a receber
    DbSelectArea("SE1")
    DbSetOrder(32)
    DbGoTop()

    If SE1->(DbSeek(FwXFilial("SE1") + cTitPar))
        //Conout("Título encontrado através do ponto de entrada FA200FIL. titulo do retorno: "+cNumTitPar)
        FWLogMsg("INFO", /*cTransactionId*/, "FA200FIL", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Título ENCONTRADO através do ponto de entrada FA200FIL com titulo + parcela. titulo do retorno: "+cNumTitPar, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
    Else

        SE1->(DbSelectArea("SE1"))
        SE1->(DbSetOrder(16))
        SE1->(DbGoTop())
 
        If SE1->(DbSeek(FwXFilial("SE1") + SubStr(cNumTitPar, 1, 10)))
            FWLogMsg("INFO", /*cTransactionId*/, "FA200FIL", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Título ENCONTRADO através do ponto de entrada FA200FIL com IDCNAB. titulo do retorno: "+cNumTitPar, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
        Else
            FWLogMsg("INFO", /*cTransactionId*/, "FA200FIL", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Título NAO ENCONTRADO através do ponto de entrada FA200FIL. titulo do retorno: "+cNumTitPar, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
            //Só é permitida a manipulação da variável lHelp. Caso queira que o help seja exibido, lHelp deve receber .T.
            lHelp       := .T.
            //Variáveis permitidas para uso, mas que NÃO devem ser manipuladas
            //cNumTit     := ""
            //cEspecie    := ""
        EndIf
        
    EndIf
 
Return Nil
