#include "Protheus.ch"

User Function WMSV001MS()
*************************
Local cMensagem := ""

If D12->D12_SERVIC=="001" .and. D12->D12_ORIGEM=="SC9"
    cMensagem:=AllTrim(padr("Ped:"+AllTrim(D12->D12_DOC),16))+Chr(13)+Chr(10)
    SC5->(DBSetOrder(1))
    SC5->(DBSeek(xFilial("SC5")+Padr(D12->D12_DOC,6)))
    SA1->(DBSetOrder(1))
    SA1->(DBSeek(xFilial("SA1")+SC5->(C5_CLIENTE+C5_LOJACLI)))
    cMensagem +="Cli:"+AllTrim(Subs(SA1->A1_NOME,1,15))+Chr(13)+Chr(10)
    
    If !Empty(SC5->C5_MENPED)
        cMensagem +=AllTrim(SC5->C5_MENPED)+Chr(13)+Chr(10)
    Endif 
    
    If(SA1->A1_ESPECIA=="S")
        cMensagem +="Cliente ESPECIAL"
    EndIf

    //CONOUT(cMensagem)

ElseIf D12->D12_SERVIC=="001" .and. D12->D12_ORIGEM=="SD4"
    cMensagem :=PADR("Baixa para OP",20)
    cMensagem +="Produto "+D12->D12_PRODUT
ElseIf D12->D12_SERVIC=="003"
    cMensagem :=PADR("Guarda de Material",20)
    cMensagem +=PADR("OP "+D12->D12_DOC,20)
    cMensagem +="Produto "+D12->D12_PRODUT
ElseIf D12->D12_SERVIC=="017"
    cMensagem :=PADR("Reabastecimento",20)
    cMensagem +="Produto "+Alltrim(D12->D12_PRODUT)
ElseIf D12->D12_SERVIC=="002"
    cMensagem :="Baixa de Material para Producao Produto "+Alltrim(D12->D12_PRODUT)
Endif


Return cMensagem
