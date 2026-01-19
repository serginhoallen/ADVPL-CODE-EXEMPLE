#Include 'Totvs.ch'

/* ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma ³ M460FIM  ºAutor  ³ Marcos Araujo      º Data ³  25/04/23   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³ Ponto de entrada na gravacao de campos SE1                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³ Green Card                                                  º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/

User Function M460FIM()
Local aArea     := GetArea() 
Local cTitulo   := SF2->F2_DOC
Local cPrefixo  := SF2->F2_PREFIXO
Local cTipo     := "NF" 

Local cXPO      := SC5->C5_XPO
Local cXPR      := SC5->C5_XPR
Local nTarifa   := SC5->C5_YTARIF

    DbSelectArea("SE1")
    DbSetOrder(1)       // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
    If DbSeek(xFilial("SE1")+cPrefixo+cTitulo)

        While !EOF() .and. SE1->E1_FILIAL = xFilial() .and. SE1->E1_PREFIXO = cPrefixo .and. SE1->E1_NUM = cTitulo .and. SE1->E1_TIPO=cTipo

            RecLock("SE1",.F.)
                SE1->E1_ACRESC  := nTarifa
                SE1->E1_SDACRES := nTarifa
                SE1->E1_XPO     := cXPO
                SE1->E1_XPR     := cXPR
            SE1->(msUnLock())

            SE1->(dbSkip())
            
        Enddo
    
    EndIf



RestArea( aArea )
Return
