#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"

WSRESTFUL DOWNLOADNFE DESCRIPTION "Notas Fiscais de Saida"

    WSMETHOD POST DESCRIPTION "Incluir Notas Fiscais de Saída" WSSYNTAX "/"
END WSRESTFUL

// MÉTODO GET
WSMETHOD POST WSSERVICE DOWNLOADNFE

    lOCAL cFile := ""
    Local lOk		:= .T.
    Local cBody		:= ::GetContent()
    Local cReturn   := ""
    Local lSuccess  := .F. // CONTROLE DE SUCESSO DA REQUISIÇÃO
	Local aOpenTable := {"SD2","SD3","SD1","SB1","SA1","SF2","SF3","SFT","CD2","CDA"}

    Private oJson
    Private lMsErroAuto := .F.
    Private lAutoErrNoFile := .T.

    ::SetContentType("application/json") //Define o tipo de retorno do metodo

    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        lOk := .F.
        SetRestFault( 99, "Nao foi possivel processar a estrutura Json." )
    Else


        if Empty(oJson:EMPRESA)
            SetRestFault(10, "Parametro da Empresa Vazia")
        elseif Empty(oJson:FILIAL)
            SetRestFault(20, "Parametro da Filial Vazia")
        elseif Empty(oJson:SERIE)
            SetRestFault(30, "Parametro da serie Vazio")
        elseif Empty(oJson:NF)
            SetRestFault(30, "Parametro da NF Vazio")
        Endif


        RPCSetType(3)
        lRet := RPCSetEnv(oJSon:EMPRESA,oJson:FILIAL, ,,"FAT",,aOpenTable) // Abre todas as tabelas.

        if lRet
            //StaticCall(AGWMSA10,sfImpDanfe, oJson:NF,oJson:NF,oJson:SERIE,.T.,@creturn)
            U_sfImpDanfe(oJson:NF,oJson:NF,oJson:SERIE,.T.,@creturn)
            if len(cReturn) > 0
                SetRestFault(40, cReturn +chr(13)+chr(10) )
                lOk := .f.

            else
                oFile := FwFileReader():New("/temp/DANFE_"+dtos(ddatabase)+Alltrim(ojson:SERIE)+alltrim(oJson:NF)+".pdf") // CAMINHO ABAIXO DO ROOTPATH

                // SE FOR POSSÍVEL ABRIR O ARQUIVO, LEIA-O
                // SE NÃO, EXIBA O ERRO DE ABERTURA
                If (oFile:Open())
                    cFile := oFile:FullRead() // EFETUA A LEITURA DO ARQUIVO

                    // RETORNA O ARQUIVO PARA DOWNLOAD
                    Self:SetHeader("Content-type", " inline;filename = filename="+dtos(ddatabase)+Alltrim(ojson:SERIE)+alltrim(oJson:NF)+".pdf")
                    Self:SetResponse(cFile)

                    oFile:Close()
                    lSuccess := .T. // CONTROLE DE SUCESSO DA REQUISIÇÃO
                Else
                    SetRestFault(002, "Nao conseguiu efetuar o download do arquivo PDF") // GERA MENSAGEM DE ERRO CUSTOMIZADA

                    lSuccess := .F. // CONTROLE DE SUCESSO DA REQUISIÇÃO
                EndIf

                ::SetStatus(200)
                ::SetResponse('{')
                ::SetResponse('"errorCode": "0",' )
                ::SetResponse('"errorMessage": ' + CHR(34) + "Download concluido com sucesso!" + CHR(34)  )
                //::SetResponse('"id_protheus": ' + CHR(34) + aNotas[1,1] + "/" + aNotas[1,2] + CHR(34) )
                ::SetResponse('}')
            endif
        else
            SetRestFault(003, "Execedeu licenças Protheus") // GERA MENSAGEM DE ERRO CUSTOMIZADA

            lSuccess := .F. // CONTROLE DE SUCESSO DA REQUISIÇÃO

        endif

        RPCClearEnv()

    endif

Return (lSuccess)


