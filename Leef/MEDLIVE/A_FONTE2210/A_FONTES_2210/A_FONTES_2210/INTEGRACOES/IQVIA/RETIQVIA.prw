#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : RETIQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Arquivo retorno pedido                                       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function RETIQVIA(cID)
// Declaracao de variavel 
Local nHandle     
Local cLINE     :=  ""
Local cSIGLA    :=  ""
Local cCNPJ     :=  ""
Local cPEDIQV   :=  ""
Local nITN      :=  0
Local nIT       :=  0
Local nITA      :=  0

DbselectArea("ZX1")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("ZX1")+cID)

    cSIGLA    :=  SUBSTR(ZX1_ARQ,4,3)
    cCNPJ     :=  ZX1_CNPJCD
    cPEDIQV   :=  PADL(ZX1_PEDIQV,15,"0")

    nHandle := FCreate("/FTPIQVIA/Retorno/" + "RETN"+cSIGLA+cCNPJ+cPEDIQV+".RET")

    // Registro 1
    cLINE := "1"+ZX1_CNPJ+" "+cPEDIQV+"00"+ chr(13)+chr(10)
    FWrite(nHandle,cLINE)

    // Registro 2
    cLINE := "2"+ SUBSTR(DTOS(DATE()),7,2) + SUBSTR(DTOS(DATE()),5,2) + SUBSTR( DTOS(DATE()),1,4) + REPLACE(TIME(),":","") + "0000000000"+ chr(13)+chr(10)
    FWrite(nHandle,cLINE)

    DbselectArea("ZX2")
    Dbsetorder(1)
    Dbgotop()
    If Dbseek(xFilial("ZX2")+cID)

        While !Eof() .And. ZX2_ID == cID

            cLINE := "3" 
            cLINE += ZX2_CODEAN 
            cLINE += PadL(REPLACE(REPLACE(Alltrim(Str(ZX2_QTDATE)),",",""),".",""),8,"0") 

            If ZX2_QTDATE <> ZX2_QTDSOL
                cLINE += PadL(REPLACE(REPLACE(Alltrim(Str(ZX2_QTDSOL-ZX2_QTDATE)),",",""),".",""),8,"0") + ZX2_MOT + "3"
                nITN    += ZX2_QTDSOL-ZX2_QTDATE
            Else
                cLINE += PadL(REPLACE(REPLACE(Alltrim(Str(0)),",",""),".",""),8,"0") + ZX2_MOT + "3"
            Endif
            nIT       +=  1
            nITA      +=  1
            // Registro 3
            FWrite(nHandle,cLINE+chr(13)+chr(10))

            Dbskip()

        Enddo

    Endif

    cLINE := "4"+ PadL(REPLACE(REPLACE(Alltrim(Str(nITA)),",",""),".",""),8,"0") + PadL(REPLACE(REPLACE(Alltrim(Str(nITN)),",",""),".",""),8,"0") + PadL(REPLACE(REPLACE(Alltrim(Str(nIT)),",",""),".",""),8,"0") + SPACE(12)

    FWrite(nHandle,cLINE)
    FClose(nHandle)
    /*
    nStatus1 := frename("/FTPIQVIA/Retorno/" + "RETN"+cSIGLA+cCNPJ+cPEDIQV+".txt", "/FTPIQVIA/Retorno/" + "RETN"+cSIGLA+cCNPJ+cPEDIQV+".ret" )
    IF nStatus1 == -1
        MsgStop('Falha na operação 1 : FError '+str(ferror(),4))
    Endif
    */
    U_FTPUPLOAD("RETN"+cSIGLA+cCNPJ+cPEDIQV+".ret")

Endif

Return 
