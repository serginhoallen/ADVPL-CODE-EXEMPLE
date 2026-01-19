#Include "TOTVS.ch"
 

User Function F050BROW()
    Local aArea := FWGetArea()
    Local cArqInterno := "\bcs\barcode_scan.exe" // https://tdn.totvs.com/display/tec/Barcode+scan
    Local cPasDestino := GetTempPath()
    Local cAqrDestino := "barcode_scan.exe"
 
    //Se o arquivo origem existir e o destino não
    If File(cArqInterno) .And. ! File(cPasDestino + cAqrDestino)
         
        //Copia da Protheus Data para a máquina local
        __CopyFile(cArqInterno, cPasDestino + cAqrDestino)
 
    EndIf
 
    //Se deu tudo certo com a cópia e o arquivo existir
    If File(cPasDestino + cAqrDestino)
 
        //Inicializa e mostra mensagem
        ShellExecute("Open", cPasDestino + cAqrDestino, " -systray -code128", cPasDestino, 1)
        FWAlertSuccess("Leitura de código de barras ativada, veja na bandeja do sistema operacional.", "BarCode Scan")
 
    EndIf
 
    FWRestArea(aArea)
Return
