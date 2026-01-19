User Function MTA120G1()

Local lRet     := .t. //Continua gravação normal
Local aAreaSC7 := GetArea()

Local cDescon := "C7_REC_WT/C7_ALI_WT/C7_ITEM"
Local cPermit := "C7_DATPRF/C7_DINICQ/C7_DINITRA/C7_DINICOM"

Local nPosRECNO := Ascan(aHeader,{|x| AllTrim(x[2]) == "C7_REC_WT" })
Local X
Local Y

Local aAltera := {}
Local aDados  := aCols

Public aLibera  := {}
Public lGeraSCR := .T. //Vai bloquear no PE_MT097GRV - .T. grava SCR // .f. não grava SCR

For x:=1 to len(aDados)

    DBSelectArea("SC7")
    SC7->(DBGoto(aDados[x,nPosRECNO]))

    aadd(aLibera,{SC7->(Recno()),SC7->C7_CONAPRO}) //Restaurar depois
    
    For y:=1 to len(aHeader)

        //Nao considerados ou é virtual
        if !alltrim(aHeader[y,2]) $ cDescon .and. aHeader[y,10] <> "V"

            cCampo := alltrim(aHeader[y,2])

            IF SC7->&cCampo <> aDados[x,y] .and. ASCAN(aAltera, cCampo ) == 0
                aadd(aAltera,cCampo)
            ENDIF  
        
        endif

    Next y

Next x

//Busca nos alterados algum que não seja da lista de permitidos - ser for bloqueia pedido
For x:=1 to len(aAltera)

    IF !aAltera[x] $ cPermit
        lGeraSCR := .T. //VAI GRAVAR SCR - CAMPO NAO ISENTO
        Exit
    ELSE
        lGeraSCR := .F.
    ENDIF

Next x

RestArea(aAreaSC7)
    
RETURN lRet
