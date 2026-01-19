#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PONAPO8  ºAutor ³ Diego Bueno        º Data ³  08/08/17    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada após todo o processamento e antes de       ±±
±±º          ³ retornar ao menu da rotina de leitura/apontamento marcacoesº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Observações
Parâmetros enviados
            Será enviado um array com 2 elementos via variável ParamIXB.

            Param1 – Array com os nomes dos arquivos de marcações dos relógios processados:

                            Elemento 1 - Filial de entrada no sistema.

                            Elemento 2 - Filial do arquivo do relógio (SP0).

                            Elemento 3 - Array contendo os nomes dos arquivos de marcações especificados no arquivo de relógios. 

 

            Param2 – Variável caracter com o conteúdo do log de ocorrências do processamento.

           

Retorno
            Não existe retorno. 

 

Procedimentos para Implementação

1.      No Rdmake obter o array enviado.

2.      Realizar os procedimentos necessários.

*/

User Function PONAPO8
Local aArea     := GetArea()
Local aAreaSRA  := SRA->( GetArea() )
Local aAreaSP8  := SR8->( GetArea() )
Local nGw		:= 0
Local nStatus	:= -1
Local cFilSP8   := ''
Local cFilSP0   := ''
Local aArquivos := {}
Local cLogOcorr := PARAMIXB[2]
                                 
For nGw := 1 to Len(PARAMIXB[1])

	cFilSP8   := PARAMIXB[1,nGw,1]
	cFilSP0   := PARAMIXB[1,nGw,2]
	aArquivos := PARAMIXB[1,nGw,3]
	
	For nI := 1 to Len(aArquivos)
	  // Renomeando o arquivo PONTO.TXT para PONTO.TXT.DATA.HORA
	  nStatus := frename(	aArquivos[nI], aArquivos[nI] + '-' + DtoS(Date()) + '-' + StrTran(time(),':','') )

	  if nStatus <> 0
   		MsgStop('Falha ao tentar renomear o arquivo ' +  aArquivos[nI] + '  : FError '+str(ferror(),4))
	  Endif		
	
	Next
	
Next

RestArea(aAreaSRA)
RestArea(aAreaSP8)
RestArea(aArea)
Return NIl

Static Function RenomeiaArquivosDoRelogio()


Return NIL