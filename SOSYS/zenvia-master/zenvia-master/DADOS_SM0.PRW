#include "Protheus.ch"
#Include "topconn.ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "Fileio.ch"
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

// -------------------------------------------------------------------------------- //
// Fonte.....: DADOS_SM0.PRW                                                        //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                //
// -------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                              //
// Data......: 31/03/2021                                                           //
// Objetivo..: Programa que retorna conteúdo da tabela SM0 conforme índice passado  //
//			   no Parâmetro                                                         //
// -------------------------------------------------------------------------------- //

User Function DADOS_SM0(__Indice)

   Local cRetornoSM0 := ""
   Local aConteudo   := {}
   Local nContar     := 0

   aConteudo := FWArrFilAtu()

   For nContar = 1 TO Len(aConteudo)
       If nContar == __Indice  
          cRetornoSM0 := aConteudo[nContar]
          Exit
       Endif
   Next nContar

Return(cRetornoSM0)   

// Conteudo do Array
// ------------------------------------------------------------------------------------------------------
// 01 - SM0_GRPEMP	= Código do Grupo de Empresas
// 02 - SM0_CODFIL	= Código da Filial contendo todos os níveis (Empresa / Unidade de Negócio / Filial)
// 03 - SM0_EMPRESA	= Código da Empresa
// 04 - SM0_UNIDNEG	= Código da Unidade de Negócio
// 05 - SM0_FILIAL	= Código da Filial
// 06 - SM0_NOME	= Nome da Filial
// 07 - SM0_NOMRED	= Nome reduzido da Filial
// 08 - SM0_SIZEFIL	= Tamanho do campo Filial
// 09 - SM0_LEIAUTE	= Leiaute do Grupo de Empresas
// 10 - SM0_EMPOK	= Empresa autorizada
// 11 - SM0_USEROK	= Usuário tem permissão para usar a Empresa / Filial
// 12 - SM0_RECNO	= Recno da Filial no SIGAMAT
// 13 - SM0_LEIAEMP	= Leiaute da Empresa (EE)
// 14 - SM0_LEIAUN	= Leiaute da Unidade de Negócio (UU)
// 15 - SM0_LEIAFIL	= Leiaute da Filial (FFFF)
// 16 - SM0_STATUS	= Status da Filial (0=Liberada para manutenção, 1=Bloqueada para   manutenção)
// 17 - SM0_NOMECOM	= Nome Comercial
// 18 - SM0_CGC	CGC = CNPJ
// 19 - SM0_DESCEMP	= Descrição da Empresa
// 20 - SM0_DESCUN	= Descrição da Unidade
// 21 - SM0_DESCGRP	= Descrição do Grupo
// 22 - SM0_IDMID	= Código no Identity Manager
// 23 - SM0_PICTURE	= Picture para o Grupo de Empresa e Filial
