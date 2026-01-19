#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : XMLNFSE                                                     ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 11/10/2022                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina q faz a importacao do XML da nota fiscal de servico   ±±
±± no padrao da ABRASF                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
User Function XMLNFSE
// Declaracao de variavel 
Local aArq          :=  {}
Local cPath         :=  "XMLNFSE\NAOIMPORTADO\" 
Local cError   		:=  ""
Local cWarning 		:=  "" 
Local _nX           :=  1

// Dados da nota fiscal 
Local	cNumero  	:=  ""
Local	cCodVer  	:=  ""
Local	dDTEmissao  :=  DATE()
Local	cNumeroRPS  :=  ""
Local	cSerieRPS   :=  ""
Local	cTipoRPS	:=  ""
Local	dDtEmisRPS  :=  DATE()
Local	cNatureza	:=  ""
Local	cRegime  	:=  "" 
Local	cSimples 	:=  ""
Local	cCultural	:=  ""
Local	dDtCopete	:=  DATE()
Local	_VlrSerS	:=  0
Local	_VlrDedu	:=  0
Local	_VlrPis 	:=  0
Local	_VlrCof 	:=  0
Local	_VlrINSS	:=  0
Local	_VlrIP  	:=  0
Local	_VlrCSLL	:=  0
Local	_IssRet 	:=  0
Local	_VlrISS 	:=  0
Local	_OutRet 	:=  0
Local	_Base   	:=  0
Local	_Aliquo 	:=  0
Local	_VlrLiqui   :=  0
Local	_VlrISSRet  :=  0
Local	_DesCon 	:=  0
Local	_DesInc 	:=  0
Local	_ItemServ   :=  ""
Local	_TriMuni	:=  ""
Local	_Discrim	:=  ""
Local	_CodMuni	:=  ""
Local	_cP_CNPJ	:= 	""
Local	_cP_IM  	:= 	""
Local	_cP_Razao   :=  ""
Local	_cP_End 	:= 	""
Local	_cP_Num 	:= 	""
Local	_cP_Compl   := 	""
Local	_cP_Bairr   := 	""
Local	_cP_CodMun  := 	""
Local	_cP_UF  	:= 	""
Local	_cP_CEP 	:= 	""
Local	_cP_Contato := 	""
Local	_cT_CNPJ	:=  ""
Local   bBARUERI    :=  .F.
Local  aNFSE        :=  {}


//Leitura do diretorio informado para verificar as NFE'S que estão disponivel para importação
aArq := Directory(cPath + "*.xml")
ProcRegua(Len(aArq))

// Apresenta as NFE'S para que seja determinado as que serão importadas
For _nX := 1 To Len(aArq)
                    
	IncProc("Processando XML " + Alltrim(Str(_nX)) + " de " + AllTrim(Str(Len(aArq))))

	oXml := XmlParserFile(cPath + Lower(aArq[_nX][01]), "_", @cError, @cWarning )

    If "Document labelled UTF-16 but has UTF-8 content" $ Alltrim(cError)

        oFile := FWFileReader():New(cPath + Lower(aArq[_nX][01]))

        //Se o arquivo pode ser aberto
        If (oFile:Open())
        
            //Se não for fim do arquivo
            If ! (oFile:EoF())
                cConteudo  := STRTRAN(oFile:FullRead(),'<?xml version="1.0" encoding="utf-16"?>',"")
                //oXml := XmlParserFile(cConteudo, "_", @cError, @cWarning )
                oXml := XmlParser(cConteudo, "_", @cError, @cWarning)
            EndIf
            
            //Fecha o arquivo e finaliza o processamento
            oFile:Close()
        EndIf

    Else

        XmlParser(cPath + Lower(aArq[_nX][01]), "_", @cError, @cWarning)

    ENdif


	If Empty(cError) .AND. Empty(cWarning) .AND. ValType(oXml) != "O"
	
		Aviso("Erro ao carregar o arquivo xml",cPath + Lower(aArq[_nX][01]) + " - " + cError,{"Ok"},2)		
	Else


        //Verifica se e a cidade de BARUERI

        If XmlChildEx(oXml,"_CONSULTARNFESERVPRESTADORESPOSTA") <> Nil
            oXml    :=  oXml:_CONSULTARNFESERVPRESTADORESPOSTA
            If XmlChildEx(oXml,"_LISTANFESERVPRESTADO") <> NIL
                oXml    :=  oXml:_LISTANFESERVPRESTADO
                If oXml:_XMLNS:TEXT == "http://www.barueri.sp.gov.br/nfe"
                    bBARUERI := .T.
                Else
                    bBARUERI := .F.
                Endif
            Endif
        Else
            bBARUERI := .F.
        Endif

        If bBARUERI

            oXml := oXml:_COMPNFESERVPRESTADO:_NFESERVPRESTADO:_INFNFESERVPRESTADO

            //######################################
            //############# TcInfNfse ##############
            //############## INICIO BARUERI ################
            //######################################

                cNumero      :=  oXml:_NUMERONFE:TEXT 
                cSerie       :=  oXml:_SERIENFE:TEXT 
                cCodVer      :=  oXml:_CODIGOVERIFICACAO:TEXT    
                dDTEmissao   :=  STOD(REPLACE(SUBSTR(oXml:_DATAEMISSAO:TEXT,1,10),'-',''))
                
                    //######################################    
                    //########### tcIdentificacaoRps #######
                    //############## INICIO ################
                    //######################################
                    cNumeroRPS  :=  oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_RPS:_IDENTIFICACAORPS:_NUMERO:TEXT // Numero do RPS
                    cSerieRPS   :=  oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_RPS:_IDENTIFICACAORPS:_SERIE:TEXT // Serie
                    cTipoRPS    :=  "" // Tipo RPS
                    dDtEmisRPS  :=  STOD(REPLACE(SUBSTR(oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_RPS:_DATAEMISSAO:TEXT,1,10),'-',''))
                    
                    //######################################    
                    //########### tcIdentificacaoRps #######
                    //################# TERMINO ############
                    //######################################

                cNatureza    :=  ""//IIF(XmlChildEx(oXml,"_NATUREZAOPERACAO") != NIL, oXml:_NATUREZAOPERACAO:TEXT,"")  
                cRegime      :=  ""//IIF(XmlChildEx(oXml,"_REGIMEESPECIALTRIBUTACAO") != NIL, oXml:_REGIMEESPECIALTRIBUTACAO:TEXT,"") 
                cSimples     :=  ""//IIF(XmlChildEx(oXml,"_OPTANTESIMPLESNACIONAL") != NIL, oXml:_OPTANTESIMPLESNACIONAL:TEXT,IIF(XmlChildEx(oXml,"_OPCAOSIMPLES") != NIL, oXml:_OPCAOSIMPLES:TEXT,""))  
                cCultural    :=  ""//IIF(XmlChildEx(oXml,"_INCENTIVADORCULTURAL") != NIL, oXml:_INCENTIVADORCULTURAL:TEXT,"") 
                dDtCopete    :=  STOD(REPLACE(SUBSTR(oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_COMPETENCIA:TEXT,1,10),'-',''))



                        //######################################
                        //########### TcDadosServico ###########
                        //############## INICIO ################
                        //######################################                
                            //#################################
                            //############ Valores ############
                            //############ INICIO ############
                            //#################################
                            oXmlSer := oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADO:_VALORESSERVICOPRESTADO
                            _VlrSerS    :=  IIF(XmlChildEx(oXml:_VALORESNFE, "_VALORLIQUIDONFE") != NIL,Val(oXml:_VALORESNFE:_VALORLIQUIDONFE:TEXT),0)
                            _VlrDedu    :=  IIF(XmlChildEx(oXmlSer, "_VALORDEDUCOES") != NIL,Val(oXmlSer:_VALORDEDUCOES:TEXT),0)
                            _VlrPis     :=  IIF(XmlChildEx(oXmlSer, "_VALORPIS") != NIL,Val(oXmlSer:_VALORPIS:TEXT),0)
                            _VlrCof     :=  IIF(XmlChildEx(oXmlSer, "_VALORCOFINS") != NIL,Val(oXmlSer:_VALORCOFINS:TEXT),0)
                            _VlrINSS    :=  IIF(XmlChildEx(oXmlSer, "_VALORINSS") != NIL,Val(oXmlSer:_VALORINSS:TEXT),0)
                            _VlrIP      :=  IIF(XmlChildEx(oXmlSer, "_VALORIR") != NIL,Val(oXmlSer:_VALORIR:TEXT),0)
                            _VlrCSLL    :=  IIF(XmlChildEx(oXmlSer, "_VALORCSLL") != NIL,Val(oXmlSer:_VALORCSLL:TEXT),0)
                            _IssRet     :=  IIF(XmlChildEx(oXmlSer, "_ISSRETIDO") != NIL,Val(oXmlSer:_ISSRETIDO:TEXT),0)
                            _VlrISS     :=  IIF(XmlChildEx(oXmlSer, "_VALORISS") != NIL,Val(oXmlSer:_VALORISS:TEXT),0)
                            _OutRet     :=  IIF(XmlChildEx(oXmlSer, "_OUTRASRETENCOES") != NIL,Val(oXmlSer:_OUTRASRETENCOES:TEXT),0)
                            _Base       :=  IIF(XmlChildEx(oXmlSer, "_BASECALCULO") != NIL,Val(oXmlSer:_BASECALCULO:TEXT),0)
                            _Aliquo     :=  IIF(XmlChildEx(oXmlSer, "_ALIQUOTA") != NIL,Val(oXmlSer:_ALIQUOTA:TEXT),0)
                            _VlrLiqui   :=  IIF(XmlChildEx(oXmlSer, "_VALORLIQUIDONFSE") != NIL,Val(oXmlSer:_VALORLIQUIDONFSE:TEXT),0)
                            _VlrISSRet  :=  IIF(XmlChildEx(oXmlSer, "_VALORISSRETIDO") != NIL,Val(oXmlSer:_VALORISSRETIDO:TEXT),0)
                            _DesCon     :=  IIF(XmlChildEx(oXmlSer, "_DESCONTOCONDICIONADO") != NIL,Val(oXmlSer:_DESCONTOCONDICIONADO:TEXT),0)
                            _DesInc     :=  IIF(XmlChildEx(oXmlSer, "_DESCONTOINCONDICIONADO") != NIL,Val(oXmlSer:_DESCONTOINCONDICIONADO:TEXT),0)
                                                //#################################
                            //############ Valores ############
                            //############ TERMINO ############
                            //#################################
                        _ItemServ   :=  ""//IIF(XmlChildEx(oXml, "_ITEMLISTASERVICO") != NIL,oXml:_ITEMLISTASERVICO:TEXT,"")
                        _TriMuni    :=  IIF(XmlChildEx(oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADO, "_CODIGOSERVICO") != NIL,oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADO:_CODIGOSERVICO:TEXT,"")
                        _Discrim    :=  IIF(XmlChildEx(oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADO, "_DISCRIMINACAO") != NIL,oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADO:_DISCRIMINACAO:TEXT,"")
                        _CodMuni    :=  ""//IIF(XmlChildEx(oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADO, "_CODIGOMUNICIPIO") != NIL,oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_SERVICOPRESTADOXml:_CODIGOMUNICIPIO:TEXT,"")  
                    
                    
                    //#################################
                    //########### TcDadosServico ######
                    //############ TERMINO ############
                    //#################################

                    If XmlChildEx(oXml,"_PRESTADORSERVICO") != Nil
                    //######################################
                    //########### TcPrestadorServico #######
                    //############## INICIO ################
                    //###################################### 

                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ INICIO #############
                        //#################################
                        
                        _cP_CNPJ    := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR:_CPFCNPJ, "_CNPJ") != NIL,oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR:_CPFCNPJ:_CNPJ:TEXT,"")
                        _cP_IM      := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR, "_INSCRICAOMUNICIPAL") != NIL,oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR:_INSCRICAOMUNICIPAL:TEXT,"")
                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ TERMINO ############
                        //#################################

                        _cP_Razao   :=  IIF(XmlChildEx(oXml:_PRESTADORSERVICO, "_RAZAOSOCIAL") != NIL,oXml:_PRESTADORSERVICO:_RAZAOSOCIAL:TEXT,"")

                        //################################# ESTOU AQUI
                        //########### Endereco ############
                        //############ INICIO #############
                        //#################################
                        _cP_End     := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_ENDERECO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_ENDERECO:TEXT,"")
                        _cP_Num     := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_NUMERO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_NUMERO:TEXT,"")
                        _cP_Compl   := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_COMPLEMENTO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_COMPLEMENTO:TEXT,"")
                        _cP_Bairr   := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_BAIRRO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_BAIRRO:TEXT,"")
                        _cP_CodMun  := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_CODIGOMUNICIPIO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_CODIGOMUNICIPIO:TEXT,"")
                        _cP_UF      := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_UF") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_UF:TEXT,"")
                        _cP_CEP     := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_CEP") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_CEP:TEXT,"")
                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ TERMINO ############
                        //#################################

                        //#################################
                        //########### Contato ############
                        //############ INICIO #############
                        //#################################
                        _cP_Contato := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_CONTATO, "_EMAIL") != NIL,oXml:_PRESTADORSERVICO:_CONTATO:_EMAIL:TEXT,"")
                        //#################################
                        //########### Contato //###########
                        //############ TERMINO ############
                        //#################################
                    
                        //######################################
                        //########### TcTomadorServico   #######
                        //############## INICIO  ###############
                        //######################################  
                        _cT_CNPJ    :=  IIF(XmlChildEx(oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_TOMADORSERVICO:_IDENTIFICACAOTOMADOR:_CPFCNPJ, "_CNPJ") != NIL,oXml:_DECLARACAOSERVICOPRESTADO:_INFDECLARACAOSERVICOPRESTADO:_TOMADORSERVICO:_IDENTIFICACAOTOMADOR:_CPFCNPJ:_CNPJ:TEXT,"")
                        
                        
                        //######################################
                        //########### TcTomadorServico   #######
                        //############## TERMINO ###############
                        //######################################  
                    
                    Endif
                    //######################################
                    //########### TcPrestadorServico #######
                    //############## TERMINO ###############
                    //###################################### 

                    
            //######################################
            //############# TcInfNfse ##############
            //############## TERMINO ###############
            //######################################            

        Else

            If XmlChildEx(oXml,"_RETORNOCONSULTA") <> NIL

                oXml := oXml:_RETORNOCONSULTA

                oXml := oXml:_NFE
            Else

                If XmlChildEx(oXml,"_CONSULTARNFSERPSRESPOSTA") <> NIL
                    oXml := oXml:_CONSULTARNFSERPSRESPOSTA
                Endif

                If XmlChildEx(oXml,"_GERARNFSERESPOSTA") <> NIL
                    oXml := oXml:_GERARNFSERESPOSTA
                Endif

                If XmlChildEx(oXml,"_LISTANFSE") <> NIL
                    oXml := oXml:_LISTANFSE
                Endif

                If XmlChildEx(oXml,"_COMPNFSE") <> NIL

                    oXml := oXml:_COMPNFSE

                Endif 

                If XmlChildEx(oXml,"_NFSE") <> NIL

                    oXml := oXml:_NFSE

                Endif 

                If XmlChildEx(oXml,"_INFNFSE") <> NIL

                    oXml := oXml:_INFNFSE

                Endif 

                /*
                If XmlChildEx(oXml,"_COMPNFSE") = NIL 
                    MsgAlert(cPath + Lower(aArq[_nX][01]) + " - " + cError,"Erro ao carregar o arquivo xml")
                    loop
                Endif
                */

            Endif

            //######################################
            //############# TcInfNfse ##############
            //############## INICIO ################
            //######################################

                If XmlChildEx(oXml,"_CHAVENFE") <> NIL 
                    cNumero      :=  oXml:_CHAVENFE:_NUMERONFE:TEXT 
                    cSerie       :=  IIF(XmlChildEx(oXml, "_SERIENFE") != NIL,oXml:_CHAVENFE:_SERIENFE:TEXT,"") 
                    cCodVer      :=  oXml:_CHAVENFE:_CODIGOVERIFICACAO:TEXT    
                    dDTEmissao   :=  STOD(REPLACE(SUBSTR(oXml:_DATAEMISSAONFE:TEXT,1,10),'-',''))
                Else
                    cNumero      :=  oXml:_NUMERO:TEXT 
                    cCodVer      :=  oXml:_CODIGOVERIFICACAO:TEXT    
                    cSerie       := ""
                    dDTEmissao   :=  STOD(REPLACE(SUBSTR(oXml:_DATAEMISSAO:TEXT,1,10),'-',''))
                ENDIF
                
                    //######################################    
                    //########### tcIdentificacaoRps #######
                    //############## INICIO ################
                    //######################################
                    If XmlChildEx(oXml,"_IDENTIFICACAORPS") <> NIL
                        cNumeroRPS  :=  oXml:_IDENTIFICACAORPS:_NUMERO:TEXT // Numero do RPS
                        cSerieRPS   :=  oXml:_IDENTIFICACAORPS:_SERIE:TEXT // Serie
                        cTipoRPS    :=  oXml:_IDENTIFICACAORPS:_TIPO:TEXT // Tipo RPS
                        dDtEmisRPS  :=  STOD(REPLACE(SUBSTR(oXml:_DATAEMISSAORPS:TEXT,1,10),'-',''))
                    ElseIf XmlChildEx(oXml,"_CHAVERPS") <> NIL
                        cNumeroRPS  :=  oXml:_CHAVERPS:_NUMERORPS:TEXT // Numero do RPS
                        cSerieRPS   :=  oXml:_CHAVERPS:_SERIERPS:TEXT // Serie
                        cTipoRPS    :=  oXml:_TIPORPS:TEXT // Tipo RPS
                        dDtEmisRPS  :=  STOD(REPLACE(SUBSTR(oXml:_DATAEMISSAORPS:TEXT,1,10),'-',''))
                    Endif

                    //######################################    
                    //########### tcIdentificacaoRps #######
                    //################# TERMINO ############
                    //######################################

                cNatureza    :=  IIF(XmlChildEx(oXml,"_NATUREZAOPERACAO") != NIL, oXml:_NATUREZAOPERACAO:TEXT,"")  
                cRegime      :=  IIF(XmlChildEx(oXml,"_REGIMEESPECIALTRIBUTACAO") != NIL, oXml:_REGIMEESPECIALTRIBUTACAO:TEXT,"") 
                cSimples     :=  IIF(XmlChildEx(oXml,"_OPTANTESIMPLESNACIONAL") != NIL, oXml:_OPTANTESIMPLESNACIONAL:TEXT,IIF(XmlChildEx(oXml,"_OPCAOSIMPLES") != NIL, oXml:_OPCAOSIMPLES:TEXT,""))  
                cCultural    :=  IIF(XmlChildEx(oXml,"_INCENTIVADORCULTURAL") != NIL, oXml:_INCENTIVADORCULTURAL:TEXT,"") 
                dDtCopete    :=  STOD(REPLACE(SUBSTR(IIF(XmlChildEx(oXml,"_COMPETENCIA") != NIL, oXml:_COMPETENCIA:TEXT,""),1,10),'-',''))

                    If  XmlChildEx(oXml,"_SERVICO") != NIL 
                        //######################################
                        //########### TcDadosServico ###########
                        //############## INICIO ################
                        //######################################                
                            //#################################
                            //############ Valores ############
                            //############ INICIO ############
                            //#################################
                            
                            _VlrSerS    :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORSERVICOS") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORSERVICOS:TEXT),0)
                            _VlrDedu    :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORDEDUCOES") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORDEDUCOES:TEXT),0)
                            _VlrPis     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORPIS") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORPIS:TEXT),0)
                            _VlrCof     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORCOFINS") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORCOFINS:TEXT),0)
                            _VlrINSS    :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORINSS") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORINSS:TEXT),0)
                            _VlrIP      :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORIR") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORIR:TEXT),0)
                            _VlrCSLL    :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORCSLL") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORCSLL:TEXT),0)
                            _IssRet     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_ISSRETIDO") != NIL,Val(oXml:_SERVICO:_VALORES:_ISSRETIDO:TEXT),0)
                            _VlrISS     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORISS") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORISS:TEXT),0)
                            _OutRet     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_OUTRASRETENCOES") != NIL,Val(oXml:_SERVICO:_VALORES:_OUTRASRETENCOES:TEXT),0)
                            _Base       :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_BASECALCULO") != NIL,Val(oXml:_SERVICO:_VALORES:_BASECALCULO:TEXT),0)
                            _Aliquo     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_ALIQUOTA") != NIL,Val(oXml:_SERVICO:_VALORES:_ALIQUOTA:TEXT),0)
                            _VlrLiqui   :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORLIQUIDONFSE") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORLIQUIDONFSE:TEXT),0)
                            _VlrISSRet  :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_VALORISSRETIDO") != NIL,Val(oXml:_SERVICO:_VALORES:_VALORISSRETIDO:TEXT),0)
                            _DesCon     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_DESCONTOCONDICIONADO") != NIL,Val(oXml:_SERVICO:_VALORES:_DESCONTOCONDICIONADO:TEXT),0)
                            _DesInc     :=  IIF(XmlChildEx(oXml:_SERVICO:_VALORES, "_DESCONTOINCONDICIONADO") != NIL,Val(oXml:_SERVICO:_VALORES:_DESCONTOINCONDICIONADO:TEXT),0)
                                                //#################################
                            //############ Valores ############
                            //############ TERMINO ############
                            //#################################
                        _ItemServ   :=  IIF(XmlChildEx(oXml:_SERVICO, "_ITEMLISTASERVICO") != NIL,oXml:_SERVICO:_ITEMLISTASERVICO:TEXT,"")
                        _TriMuni    :=  IIF(XmlChildEx(oXml:_SERVICO, "_CODIGOTRIBUTACAOMUNICIPIO") != NIL,oXml:_SERVICO:_CODIGOTRIBUTACAOMUNICIPIO:TEXT,"")
                        _Discrim    :=  IIF(XmlChildEx(oXml:_SERVICO, "_DISCRIMINACAO") != NIL,oXml:_SERVICO:_DISCRIMINACAO:TEXT,"")
                        _CodMuni    :=  IIF(XmlChildEx(oXml:_SERVICO, "_CODIGOMUNICIPIO") != NIL,oXml:_SERVICO:_CODIGOMUNICIPIO:TEXT,"")  
                    Else
                        //######################################
                        //########### TcDadosServico ###########
                        //############## INICIO ################
                        //######################################                
                            //#################################
                            //############ Valores ############
                            //############ INICIO ############
                            //#################################
                            
                            _VlrSerS    :=  IIF(XmlChildEx(oXml, "_VALORSERVICOS") != NIL,Val(oXml:_VALORSERVICOS:TEXT),0)
                            _VlrDedu    :=  IIF(XmlChildEx(oXml, "_VALORDEDUCOES") != NIL,Val(oXml:_VALORDEDUCOES:TEXT),0)
                            _VlrPis     :=  IIF(XmlChildEx(oXml, "_VALORPIS") != NIL,Val(oXml:_VALORPIS:TEXT),0)
                            _VlrCof     :=  IIF(XmlChildEx(oXml, "_VALORCOFINS") != NIL,Val(oXml:_VALORCOFINS:TEXT),0)
                            _VlrINSS    :=  IIF(XmlChildEx(oXml, "_VALORINSS") != NIL,Val(oXml:_VALORINSS:TEXT),0)
                            _VlrIP      :=  IIF(XmlChildEx(oXml, "_VALORIR") != NIL,Val(oXml:_VALORIR:TEXT),0)
                            _VlrCSLL    :=  IIF(XmlChildEx(oXml, "_VALORCSLL") != NIL,Val(oXml:_VALORCSLL:TEXT),0)
                            _IssRet     :=  IIF(XmlChildEx(oXml, "_ISSRETIDO") != NIL,Val(oXml:_ISSRETIDO:TEXT),0)
                            _VlrISS     :=  IIF(XmlChildEx(oXml, "_VALORISS") != NIL,Val(oXml:_VALORISS:TEXT),0)
                            _OutRet     :=  IIF(XmlChildEx(oXml, "_OUTRASRETENCOES") != NIL,Val(oXml:_OUTRASRETENCOES:TEXT),0)
                            _Base       :=  IIF(XmlChildEx(oXml, "_BASECALCULO") != NIL,Val(oXml:_BASECALCULO:TEXT),0)
                            _Aliquo     :=  IIF(XmlChildEx(oXml, "_ALIQUOTA") != NIL,Val(oXml:_ALIQUOTA:TEXT),0)
                            _VlrLiqui   :=  IIF(XmlChildEx(oXml, "_VALORLIQUIDONFSE") != NIL,Val(oXml:_VALORLIQUIDONFSE:TEXT),0)
                            _VlrISSRet  :=  IIF(XmlChildEx(oXml, "_VALORISSRETIDO") != NIL,Val(oXml:_VALORISSRETIDO:TEXT),0)
                            _DesCon     :=  IIF(XmlChildEx(oXml, "_DESCONTOCONDICIONADO") != NIL,Val(oXml:_DESCONTOCONDICIONADO:TEXT),0)
                            _DesInc     :=  IIF(XmlChildEx(oXml, "_DESCONTOINCONDICIONADO") != NIL,Val(oXml:_DESCONTOINCONDICIONADO:TEXT),0)
                                                //#################################
                            //############ Valores ############
                            //############ TERMINO ############
                            //#################################
                        _ItemServ   :=  IIF(XmlChildEx(oXml, "_ITEMLISTASERVICO") != NIL,oXml:_ITEMLISTASERVICO:TEXT,"")
                        _TriMuni    :=  IIF(XmlChildEx(oXml, "_CODIGOSERVICO") != NIL,oXml:_CODIGOSERVICO:TEXT,"")
                        _Discrim    :=  IIF(XmlChildEx(oXml, "_DISCRIMINACAO") != NIL,oXml:_DISCRIMINACAO:TEXT,"")
                        _CodMuni    :=  IIF(XmlChildEx(oXml, "_CODIGOMUNICIPIO") != NIL,oXml:_CODIGOMUNICIPIO:TEXT,"")  
                    Endif
                    
                    
                    //#################################
                    //########### TcDadosServico ######
                    //############ TERMINO ############
                    //#################################

                    If XmlChildEx(oXml,"_PRESTADORSERVICO") != Nil
                    //######################################
                    //########### TcPrestadorServico #######
                    //############## INICIO ################
                    //###################################### 

                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ INICIO #############
                        //#################################
                        
                        _cP_CNPJ    := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR, "_CNPJ") != NIL,oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR:_CNPJ:TEXT,"")
                        _cP_IM      := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR, "_INSCRICAOMUNICIPAL") != NIL,oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR:_INSCRICAOMUNICIPAL:TEXT,"")
                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ TERMINO ############
                        //#################################

                    _cP_Razao   :=  IIF(XmlChildEx(oXml:_PRESTADORSERVICO, "_RAZAOSOCIAL") != NIL,oXml:_PRESTADORSERVICO:_RAZAOSOCIAL:TEXT,"")

                        //#################################
                        //########### Endereco ############
                        //############ INICIO #############
                        //#################################
                        _cP_End     := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_ENDERECO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_ENDERECO:TEXT,"")
                        _cP_Num     := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_NUMERO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_NUMERO:TEXT,"")
                        _cP_Compl   := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_COMPLEMENTO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_COMPLEMENTO:TEXT,"")
                        _cP_Bairr   := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_BAIRRO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_BAIRRO:TEXT,"")
                        _cP_CodMun  := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_CODIGOMUNICIPIO") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_CODIGOMUNICIPIO:TEXT,"")
                        _cP_UF      := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_UF") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_UF:TEXT,"")
                        _cP_CEP     := IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_ENDERECO, "_CEP") != NIL,oXml:_PRESTADORSERVICO:_ENDERECO:_CEP:TEXT,"")
                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ TERMINO ############
                        //#################################

                        //#################################
                        //########### Contato ############
                        //############ INICIO #############
                        //#################################
                        _cP_Contato := ""//IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_CONTATO, "_EMAIL") != NIL,oXml:_PRESTADORSERVICO:_CONTATO:_EMAIL:TEXT,"")
                        //#################################
                        //########### Contato //###########
                        //############ TERMINO ############
                        //#################################
                    
                        //######################################
                        //########### TcTomadorServico   #######
                        //############## INICIO  ###############
                        //######################################  
                        _cT_CNPJ    :=  IIF(XmlChildEx(oXml:_TOMADORSERVICO:_IDENTIFICACAOTOMADOR:_CPFCNPJ, "_CNPJ") != NIL,oXml:_TOMADORSERVICO:_IDENTIFICACAOTOMADOR:_CPFCNPJ:_CNPJ:TEXT,"")
                        
                        
                        //######################################
                        //########### TcTomadorServico   #######
                        //############## TERMINO ###############
                        //######################################  
                    
                    Else
                    //######################################
                    //########### TcPrestadorServico #######
                    //############## INICIO ################
                    //###################################### 

                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ INICIO #############
                        //#################################
                        
                        _cP_CNPJ    := IIF(XmlChildEx(oXml:_CPFCNPJPRESTADOR, "_CNPJ") != NIL,oXml:_CPFCNPJPRESTADOR:_CNPJ:TEXT,"")
                        _cP_IM      := "" //IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR, "_INSCRICAOMUNICIPAL") != NIL,oXml:_PRESTADORSERVICO:_IDENTIFICACAOPRESTADOR:_INSCRICAOMUNICIPAL:TEXT,"")
                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ TERMINO ############
                        //#################################

                        _cP_Razao   :=  IIF(XmlChildEx(oXml, "_RAZAOSOCIALPRESTADOR") != NIL,oXml:_RAZAOSOCIALPRESTADOR:TEXT,"")

                        //#################################
                        //########### Endereco ############
                        //############ INICIO #############
                        //#################################
                        _cP_End     := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_ENDERECO") != NIL,oXml:_ENDERECOPRESTADOR:_ENDERECO:TEXT,"")
                        _cP_Num     := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_NUMERO") != NIL,oXml:_ENDERECOPRESTADOR:_NUMERO:TEXT,"")
                        _cP_Compl   := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_COMPLEMENTO") != NIL,oXml:_ENDERECOPRESTADOR:_COMPLEMENTO:TEXT,"")
                        _cP_Bairr   := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_BAIRRO") != NIL,oXml:_ENDERECOPRESTADOR:_BAIRRO:TEXT,"")
                        _cP_CodMun  := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_CODIGOMUNICIPIO") != NIL,oXml:_ENDERECOPRESTADOR:_CODIGOMUNICIPIO:TEXT,"")
                        _cP_UF      := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_UF") != NIL,oXml:_ENDERECOPRESTADOR:_UF:TEXT,"")
                        _cP_CEP     := IIF(XmlChildEx(oXml:_ENDERECOPRESTADOR, "_CEP") != NIL,oXml:_ENDERECOPRESTADOR:_CEP:TEXT,"")
                        //#################################
                        //#### IdentificacaoPrestador #####
                        //############ TERMINO ############
                        //#################################

                        //#################################
                        //########### Contato ############
                        //############ INICIO #############
                        //#################################
                        _cP_Contato := ""//IIF(XmlChildEx(oXml:_PRESTADORSERVICO:_CONTATO, "_EMAIL") != NIL,oXml:_PRESTADORSERVICO:_CONTATO:_EMAIL:TEXT,"")
                        //#################################
                        //########### Contato //###########
                        //############ TERMINO ############
                        //#################################

                        _cT_CNPJ    :=  IIF(XmlChildEx(oXml:_CPFCNPJTOMADOR, "_CNPJ") != NIL,oXml:_CPFCNPJTOMADOR:_CNPJ:TEXT,"")

                    Endif
                    //######################################
                    //########### TcPrestadorServico #######
                    //############## TERMINO ###############
                    //###################################### 

                    
            //######################################
            //############# TcInfNfse ##############
            //############## TERMINO ###############
            //######################################

        ENdif

        if len(cNumero) > 9
            cNumero := left(cNumero,4)+ right(cNumero,5)
        endif
        
        AADD(aNFSE,{cNumero,;       //01    
                    cCodVer,;       //02
                    dDTEmissao,;    //03    
                    cNumeroRPS,;    //04
                    cSerie,;     //05
                    cTipoRPS,;      //06
                    dDtEmisRPS,;    //07
                    cNatureza,;     //08
                    cRegime,;       //09
                    cSimples,;      //10
                    cCultural,;     //11
                    dDtCopete,;     //12
                    _VlrSerS,;      //13
                    _VlrDedu,;      //14
                    _VlrPis,;       //15
                    _VlrCof,;       //16
                    _VlrINSS,;      //17
                    _VlrIP,;        //18
                    _VlrCSLL,;      //19
                    _IssRet,;       //20
                    _VlrISS,;       //21
                    _OutRet,;       //22
                    _Base,;         //23
                    _Aliquo,;       //24
                    _VlrLiqui,;     //25
                    _VlrISSRet,;    //26
                    _DesCon,;       //27
                    _DesInc,;       //28
                    _ItemServ,;     //29
                    _TriMuni,;      //30
                    _Discrim,;      //31
                    _CodMuni,;      //32
                    _cP_CNPJ,;      //33
                    _cP_IM,;        //34
                    _cP_Razao,;     //35
                    _cP_End,;       //36
                    _cP_Num,;       //37
                    _cP_Compl,;     //38
                    _cP_Bairr,;     //39
                    _cP_CodMun,;    //40
                    _cP_UF,;        //41
                    _cP_CEP,;       //42
                    _cP_Contato,;   //43
                    _cT_CNPJ,;      //44
                    aArq[_nX][01]}) //45      

    Endif

NEXT

// If Verifica se efetuou leitura de nota fiscal para gerar a PRE NOTA 
If Len(aNFSE)

    u_GERPRENFE(aNFSE)

Endif

Return 
