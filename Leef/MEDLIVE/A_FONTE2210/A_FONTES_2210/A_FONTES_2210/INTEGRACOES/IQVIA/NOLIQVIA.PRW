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
User Function NOLIQVIA()
// Declaracao de variavel 
Local cArvRG1 :=    ""
Local cArvRG2 :=    ""
Local cArvRG3 :=    ""
Local cArvRG4 :=    ""
Local cArvRG5 :=    ""
Local cArvRG6 :=    ""
Local nRG5    :=    0  
Local cCNPJ     :=  ""
Local nHandle    
Local cCNPJCD   :=  ""
Local cDIR      :=  "/FTPIQVIA/Retorno/" 
Local cArquivo :=  "NOL"+cCNPJCD+DTOS(DATE())+REPLACE(TIME(),":","")+"00.NOL"
Local aSM0Data2 := {}
Local aFieldSM0 := { ;
                        "M0_CODIGO",;    //Posição [1]
                        "M0_CODFIL",;    //Posição [2]
                        "M0_NOMECOM",;   //Posição [3]
                        "M0_CGC",;       //Posição [4]
                        "M0_INSCM",;     //Posição [5]
                        "M0_CIDENT",;    //Posição [6]
                        "M0_ESTENT",;    //Posição [7]
                        "M0_ENDENT",;    //Posição [8]
                        "M0_BAIRENT",;   //Posição [9]
                        "M0_CEPENT",;    //Posição [10]
                        "M0_COMPENT",;   //Posição [11]
                        "M0_TEL";        //Posição [12]
}


If !Pergunte("NOLIQVIA")

    Aviso("Atenção","Operação cancelada pelo operador...",{"Ok"},2)
    Return

Endif

DbselectArea("SF2")
Dbsetorder(1)
Dbgotop()
If !(Dbseek(xFilial("SF2")+MV_PAR01+MV_PAR02))

    Aviso("Atenção","Nota fiscal não localiza...",{"Ok"},2)
    Return

Endif

aSM0Data2 := FWSM0Util():GetSM0Data(, cFilANT, aFieldSM0)

cCNPJCD := aSM0Data2[4][2]

cCNPJ := GetAdvfVal("SA1","A1_CGC",xFilial("SA1") + SF2->F2_CLIENTE+SF2->F2_LOJA,1) 

nHandle :=    FCreate(cDIR+cArquivo)

// Criação arquivo REGISTRO 1
cArvRG1 += "1"                                                                              // Tipo de registro
cArvRG1 += SUBSTR(DTOS(DATE()),7,2) + SUBSTR(DTOS(DATE()),5,2) + SUBSTR( DTOS(DATE()),1,4)  // Data de geração
cArvRG1 += REPLACE(TIME(),":","")                                                           // Hora de geração         
cArvRG1 += cCNPJCD                                                                       // CNPJ Distribuidor
cArvRG1 += " "                                                                              // Filler - Reservado IQVIA
cArvRG1 += PADL("",15,"0")                                                          // Numero do pedido OL
cArvRG1 += PADL("",15,"0")                                                                       // Numero do pedido do cliente 
cArvRG1 += SPACE(20)                                                                        // Filler - Reservado IQVIA
cArvRG1 += + chr(13)+chr(10)

// Criação arquivo REGISTRO 2
cArvRG2 += "2"                                                                                          // Tipo de registro
cArvRG2 += SUBSTR(DTOS(DATE()),7,2) + SUBSTR(DTOS(DATE()),5,2) + SUBSTR( DTOS(DATE()),1,4)              // Data SAIDA
cArvRG2 += REPLACE(TIME(),":","")                                                                       // Hora SAIDA
cArvRG2 += SUBSTR(DTOS(SF2->F2_EMISSAO),7,2) + SUBSTR(DTOS(SF2->F2_EMISSAO),5,2) + SUBSTR( DTOS(SF2->F2_EMISSAO),1,4)  // Data EMISSAO
cArvRG2 += cCNPJ                                                                                     // CNPJ da filial
cArvRG2 += SUBSTR(Alltrim(SF2->F2_DOC),Len(Alltrim(SF2->F2_DOC))-6,6)                                                     // Nota fiscal
cArvRG2 += PADL(Alltrim(SF2->F2_SERIE),3,"0")                                                                                // Serie
cArvRG2 += ULTVENC()                                                                                    // Ultimo vencimento    
cArvRG2 += SF2->F2_DOC                                                                                  // Nota fiscal    
cArvRG2 += SF2->F2_SERIE                                                                                // Seire
cArvRG2 += SPACE(14)                                                                                    // Filler - Reservado IQVIA
cArvRG2 += + chr(13)+chr(10)

cArvRG3 += "3"                                                                                          // Vlr Tipo de registro
cArvRG3 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_FRETE,"@E 999999.99"),",",""),".","")),8,"0")                               // Vlr Frete
cArvRG3 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_SEGURO,"@E 999999.99"),",",""),".","")),8,"0")                             // Vlr Seguro
cArvRG3 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_DESPESA,"@E 999999.99"),",",""),".","")),8,"0")                           // Vlr Despesa
cArvRG3 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_VALMERC,"@E 999999.99"),",",""),".","")),8,"0")                           // Vlr Mercadoria
cArvRG3 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_VALBRUT,"@E 999999.99"),",",""),".","")),8,"0")                           // Vlr nota fiscal        
cArvRG3 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_VALIPI,"@E 999999.99"),",",""),".","")),8,"0")                             // Vlr IPI
cArvRG3 += SPACE(31)                                                                                    // Filler - Reservado IQVIA
cArvRG3 += + chr(13)+chr(10)

cArvRG4 += "4"                                                                                          // Vlr Tipo de registro
cArvRG4 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_BASEICM,"@E 999999.99"),",",""),".","")),8,"0")                           // Base ICMS
cArvRG4 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_VALICM ,"@E 999999.99"),",",""),".","")),8,"0")                           // Vlr ICMS
cArvRG4 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_BRICMS,"@E 999999.99"),",",""),".","")),8,"0")                            // Base ICMS ST
cArvRG4 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SF2->F2_ICMSRET,"@E 999999.99"),",",""),".","")),8,"0")                           // Vlr ICMS ST
cArvRG4 += SPACE(31)                                                                                    // Filler - Reservado IQVIA
cArvRG4 += + chr(13)+chr(10)

DbselectArea("SD2")
DbSetOrder(3)
Dbgotop()
If Dbseek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)

    While !Eof() .AND. xFilial("SD2") + SF2->F2_DOC+SF2->F2_SERIE == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE

        // Posiciona na tebale SA1
        DBSELECTAREA("SB1")
        DBSETORDER(1)
        DBGOTOP()
        DBSEEK(xFilial("SB1")+SD2->D2_COD)

        cArvRG5 += "5"        
        cArvRG5 += SUBSTR(B1_CODBAR,1,13)
        cArvRG5 += SUBSTR(B1_COD,1,7)        
        cArvRG5 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SD2->D2_QUANT,"@E 99999999"),",",""),".","")),8,"0")       
        cArvRG5 += "000"        
        cArvRG5 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SD2->D2_PRCVEN,"@E 999999.99"),",",""),".","")),8,"0")       
        cArvRG5 += "0000"        
        cArvRG5 += "00000000"        
        cArvRG5 += "00000000"        
        cArvRG5 += "0000"        
        cArvRG5 += PADL(ALLTRIM(REPLACE(REPLACE(TRANSFORM(SD2->D2_PRCVEN,"@E 999999.99"),",",""),".","")),8,"0")       
        cArvRG5 += "0000"        
        cArvRG5 += "0000"            
        cArvRG5 += + chr(13)+chr(10)

        nRG5 += 1
        DbselectArea("SD2")
        Dbskip()
    Enddo

Endif

cArvRG6 += "6"                                                     // Vlr Tipo de registro
cArvRG6 += PADL(Alltrim(STR(nRG5)),4,"0")                          // Qtd REG 5
cArvRG6 += REPLICATE("0",75)                                       // Filler - Reservado IQVIA 


    FWrite(nHandle,cArvRG1+cArvRG2+cArvRG3+cArvRG4+cArvRG5+cArvRG6)
    FClose(nHandle)
    /*
    nStatus1 := frename("/FTPIQVIA/Retorno/" + "RETN"+cSIGLA+cCNPJ+cPEDIQV+".txt", "/FTPIQVIA/Retorno/" + "RETN"+cSIGLA+cCNPJ+cPEDIQV+".ret" )
    IF nStatus1 == -1
        MsgStop('Falha na operação 1 : FError '+str(ferror(),4))
    Endif
    */
    U_FTPUPLOAD(cArquivo)

Return 

Static Function ULTVENC
Local aArea := GetArea()
Local cRET  := "" 
DbselectArea("SE1")
Dbsetorder(2)
Dbgotop()
If Dbseek(xFilial("SE1")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC)
    While !Eof() .And. xFilial("SE1")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC == E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_PREFIXO + E1_NUM
        cRET := SUBSTR(DTOS(E1_VENCREA),7,2) + SUBSTR(DTOS(E1_VENCREA),5,2) + SUBSTR( DTOS(E1_VENCREA),1,4)
        Dbskip()
    Enddo

Endif


RestArea(aArea)
Return cRET
