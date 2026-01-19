#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'                                  
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : SB1IQVIA                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Busca o produti                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/    
User Function SB1IQVIA(cCodigo,cLab)
// Declaração de variavel
Local aRET := {}

// Posiciona na tebale SA1
DBSELECTAREA("SB1")
DBSETORDER(5)
DBGOTOP()
If DBSEEK(xFilial("SB1")+Alltrim(cCodigo))

    While !Eof() .And. Alltrim(cCodigo) == Alltrim(B1_CODBAR)

        If Alltrim(B1_MCODF) == "00020" .And. Alltrim(B1_LOJFAB) $ "15" .And. cLab == "CHI"
            AADD(aRET,{B1_COD,B1_DESC})
        Endif    

        If Alltrim(B1_MCODF) == "00306" .And. Alltrim(B1_LOJFAB) $ "01|09|08"  .And. cLab == "TEV"
            AADD(aRET,{B1_COD,B1_DESC})
        Endif

        If Alltrim(B1_MCODF) == "00292"  .And. cLab == "SDZ"
            AADD(aRET,{B1_COD,B1_DESC})
        Endif

        Dbskip()

    Enddo

Endif

Return aRET
