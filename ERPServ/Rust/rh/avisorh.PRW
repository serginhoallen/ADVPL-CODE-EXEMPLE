#include "rwmake.ch"

User Function AVISO()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAVISO     บ Autor ณ Eduardo Matias     บ Data ณ 01/07/08    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Aviso Previo do Empregado                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

//Nome da figura a ser usada, devera ficar no diretorio rootpath+startpath (sigaadv)

//Objetos para tamanho e tipo das fontes
//Local oFont1 := TFont():New( "Times New Roman",,14,,.F.,,,,,.F.)
Local oFont5 := TFont():New( "Arial",,12,,.F.,,,,,.F.)  // arial 12 
Local oFont4 := TFont():New( "Arial",,12,,.T.,,,,,.F.)  // arial 12 negrito
Local oFont1 := TFont():New( "Arial",,14,,.F.,,,,,.F.)  // arial 14
Local oFont2 := TFont():New( "Arial",,14,,.T.,,,,,.F.)  // arial 14 negrito
Local oFont3 := TFont():New( "Arial",,16,,.T.,,,,,.F.)  // arial 16 negrito
//Local oPrn := tAvPrinter():New("Microsiga - Teste")
Local oPrn := TMSPrinter():New("Microsiga - Teste")
oPrn:SetUp()   // Abre opcoes para o usuario
oPrn:SetPortrait()        // ou SetLandscape()
//Inicia uma nova pแgina
oPrn:StartPage()          // Inicia uma nova pแgina

//Imprime box
oPrn:Box (30,30,1700,2430)   //Borda Pagina  
oPrn:Box (50,50,150,2420)    //1 Area Aviso Previo
oPrn:Box (200,50,630,2420)   //2 Area Declaracao     
oPrn:Box (650,50,750,2420)   //3 Area Nome do Funcionario       
oPrn:Box (752,50,900,1250)   //4 Area CTPS      
oPrn:Box (752,1251,900,2420) // 5 Area DEpto, Secao      
oPrn:Box (920,50,1600,1250)  //     
oPrn:Box (920,1251,1600,2420)  //     
//oPrn:Box (920,1202,900,2420)       
//oPrn:Box (3300,30,1800,2450)

// startando a impressora'

oPrn:Say(60,800, "AVISO PRษVIO DO EMPREGADO",oFont3,130)
oPrn:Say(210,60, "Diadema "+" 00/Maio/2008 ",oFont2,100) 
oPrn:Say(320,60, "Prezado(s) Senhor(es);",oFont1,100)
//				  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345
oPrn:Say(380,60, "Por raz๕es particulares, venho comunicar-lhe(s) que decorridos (30) dias contados a partir de 00/00/0000",oFont1,100)
oPrn:Say(430,60, "deixarei, por minha livre e espontโnea vontade, o emprego que ocupo nesta  empresa desde 00/00/0000,",oFont1,100)
oPrn:Say(480,60, "sendo meu ๚ltimo dia de trabalho em 00/00/0000",oFont1,100)
oPrn:Say(530,60, "Favor dar seu ciente na c๓pia desde.",oFont1,100)
oPrn:Say(670,60, "Nome do Empregado:",oFont4,100)
oPrn:Say(800,60, "CTPS No/S้rie:",oFont4,100)
oPrn:Say(760,1260, "Depto:",oFont4,100)
oPrn:Say(830,1260, "Se็ใo:",oFont4,100)

//Imprime Bitmap
cFigura := "meuarquivo.bmp" // deve estar na pasta SIGAADV ou o caminho deve ser especificado.
oPrn:SayBitmap(250,150,cFigura,200,140)
     
//finaliza a pagina
oPrn:EndPage()

oPrn:Preview()

oPrn:End()

Return 