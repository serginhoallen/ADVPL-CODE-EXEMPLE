#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                             
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : FATIQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Arquivo nota fiscal                                          ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function CANIQVIA()
// Declaracao de variavel 
Local cArvRG1   :=  ""
Local cArvRG2   :=  ""
Local cArvRG3   :=  ""
Local cSIGLA    :=  ""
Local cCNPJ     :=  ""
Local cPEDIQV   :=  ""
Local nHandle    
Local nRG2      :=  0
Local nQTA      :=  0

cSIGLA    :=  SUBSTR(ZX1_ARQ,4,3)
cCNPJ     :=  ZX1_CNPJCD
cPEDIQV   :=  ZX1_PEDIQV

nHandle :=    FCreate("/FTPIQVIA/Retorno/" + "CAN"+cSIGLA+cCNPJ+cPEDIQV+".CAN")

// Criação arquivo REGISTRO 1
cArvRG1 += "01"                                                                              // Tipo de registro
cArvRG1 += SUBSTR(DTOS(DATE()),7,2) + SUBSTR(DTOS(DATE()),5,2) + SUBSTR( DTOS(DATE()),1,4)  // Data de geração
cArvRG1 += REPLACE(TIME(),":","")                                                           // Hora de geração         
cArvRG1 += ZX1_CNPJ                                                                         // CNPJ Distribuidor
cArvRG1 += ZX1_CNPJCD                                                                       // CNPJ Distribuidor
cArvRG1 += "000"+cSIGLA
cArvRG1 += PADL(ZX1_PEDIQV,15,"0")                                                          // Numero do pedido OL
cArvRG1 += "0099"
cArvRG1 += "0000000000"                                                                        // Filler - Reservado IQVIA
cArvRG1 += + chr(13)+chr(10)

DbselectArea("ZX2")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("ZX2")+ZX1->ZX1_ID)

    While !Eof() .And. ZX2_ID == ZX1->ZX1_ID

        cArvRG2 += "02"        
        cArvRG2 += "0"+SUBSTR(ZX2_CODEAN,1,13)
        cArvRG2 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(0,"@E 99999999"),",",""),".","")),8,"0")       
        cArvRG2 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(ZX2_QTDSOL,"@E 99999999"),",",""),".","")),8,"0")       
        cArvRG2 += "99"        
        cArvRG2 += "3"        
        cArvRG2 += PADL("",44,"0")        
        cArvRG2 += + chr(13)+chr(10)

        nRG2 += 1
        nQTA += ZX2_QTDSOL

        Dbskip()

    Enddo

Endif

cArvRG3 += "03"                                                      // Vlr Tipo de registro
cArvRG3 += PADL(Alltrim(STR(nRG2)),8,"0")                           // Qtd REG 5
cArvRG3 += PADL(Alltrim(STR(0)),8,"0")                              // Qtd REG 5
cArvRG3 += PADL(Alltrim(STR(nQTA)),8,"0")                           // Qtd REG 5
cArvRG3 += REPLICATE("0",53)                                        // Filler - Reservado IQVIA 

FWrite(nHandle,cArvRG1+cArvRG2+cArvRG3)
FClose(nHandle)

U_FTPUPLOAD("CAN"+cSIGLA+cCNPJ+cPEDIQV+".CAN")

Return 
