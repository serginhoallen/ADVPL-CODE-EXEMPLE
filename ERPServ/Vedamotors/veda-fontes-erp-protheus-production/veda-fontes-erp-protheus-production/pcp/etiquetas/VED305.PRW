#include "rwmake.ch"

/*
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
    ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
    ฑฑบPrograma  ณVED305 บ Autor ณ 			             บ Data ณ  02/02/08   บฑฑ
    ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
    ฑฑบDescricao ณ Impressao de Etiqueta de codigo para identificacao de 	  บฑฑ
    ฑฑบ almoxarifado / recebimento.											  บฑฑ
    ฑฑบ          ณ                                                            บฑฑ
    ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
    ฑฑบUso       ณ Sigafat                                                    บฑฑ
    ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
    ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
    ฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED305() //teste

    Private cPerg  := "VED305"
    
    fAjusteSx1(cPerg)   

    SetMVValue("VED305", "MV_PAR01", "")
    SetMVValue("VED305", "MV_PAR02", "")
    SetMVValue("VED305", "MV_PAR03", 0)

    If Pergunte(cPerg,.T.)
                
        If((!Empty(mv_par01) .and. mv_par01<>'') .and. !U_fConsOP(mv_par01))
            Aviso("Etiqueta identifica็ใo produ็ใo","O c๓digo da OP ้ invแlido. Por favor, verifique.",{"Ok"})
            U_VED305()
            Return
        Endif	

        If(Empty(mv_par03))
            Aviso("Etiqueta identifica็ใo produ็ใo","A quantidade de etiquetas a ser impressa nใo pode ser vazio. Por favor, verifique.",{"Ok"})
            U_VED305()
            Return
        
        Endif

        If(mv_par03<=0)
            Aviso("Etiqueta identifica็ใo produ็ใo","A quantidade de etiquetas a ser impressa nใo pode ser menor ou igual a zero. Por favor, verifique.",{"Ok"})
            U_VED305()
            Return
        
        Endif				
            
        _Eti()  
        
        U_VED305()
                
    Else
        Aviso("Etiqueta identifica็ใo produ็ใo","Opera็ใo abortada.",{"Ok"})
    Endif      
    
Return

Static Function _Eti()

    local cRec01:="      "
    local cRec02:="      "
    local cRec03:="      "
    local cRec04:="      "
    local cRec05:="      "
    local cRec06:="      "
    local cRec07:="      "
    local cRec08:="      "
    local cRec09:="      "
    
    _cPorta := "LPT1:9600,n,8,1"
    MSCBPRINTER("ARGOX",_cPorta,Nil,) //Seta tipo de impressora	
    MSCBCHKSTATUS(.F.)

    // *** SETANDO PRODUTO PARA O PARAMETRO MV_PAR02
    cProduto := ""
    DbSelectArea("SC2")
    DbSetOrder(1)
    if DbSeek(xFilial("SC2")+MV_PAR01)
        cProduto := SC2->C2_PRODUTO

    // ********************************************

        DbSelectArea("SG2")
        DbGotop()
        DbSetOrder(1)
        DbSeek(xFilial("SG2")+cProduto+SC2->C2_ROTEIRO,.T.)
        //DbSeek(xFilial("SG2")+cProduto+cRoteiro,.T.)

        While !EOF() .AND. SG2->G2_FILIAL == xFilial('SG2') .and. SG2->G2_PRODUTO == cProduto .and. SG2->G2_CODIGO == SC2->C2_ROTEIRO

            If cRec01=="      "
                cRec01:= SG2->G2_RECURSO    
                    ElseIf cRec02=="      "
                        cRec02:= SG2->G2_RECURSO
                    ElseIf cRec03=="      "
                        cRec03:= SG2->G2_RECURSO
                    ElseIf cRec04=="      "
                        cRec04:= SG2->G2_RECURSO
                    ElseIf cRec05=="      "
                        cRec05:= SG2->G2_RECURSO
                    ElseIf cRec06=="      "
                        cRec06:= SG2->G2_RECURSO
                    ElseIf cRec07=="      "
                        cRec07:= SG2->G2_RECURSO
                    ElseIf cRec08=="      "
                        cRec08:= SG2->G2_RECURSO
                    ElseIf cRec09=="      "
                        cRec08:= SG2->G2_RECURSO
            EndIf


            DbSelectArea("SG2")
            DbSkip()
        EndDo


        nCont := 1

        While nCont <= MV_PAR03

                        
                MSCBBEGIN(1,4) //Inicio da Imagem da Etiqueta
                
                DbSelectArea("SB1")
                DbSetOrder(1)		
                
                if DbSeek(xFilial("SB1")+cProduto) 		
                    //1ช ETIQUETA
                    MSCBSAY(99,56,"MATERIAL IDONEO"					,"R","3","001,001")
                    //MSCBSAY(99,80,"___________________________________________________________","R","2","001,001")
                                
                    MSCBSAY(95,59,"ETIQUETA INDUSTRIAL"				,"R","3","001,001")
                    MSCBSAY(95,80,"___________________________________________________________","R","2","001,001")
                    
                    MSCBSAY(90,77,"OP: " + MV_PAR01			,"R","2","001,001") //Imprime C๓digo 
                    MSCBSAY(90,40,"LOC. FIS. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descri็ใo
                    MSCBSAY(89,80,"___________________________________________________________","R","2","001,001")
                            
                    MSCBSAY(86,77,"DATA: "+DTOC(dDataBase)					,"R","2","001,001") //Imprime Texto							
                    MSCBSAY(86,40,"QTD:" + MV_PAR02				,"R","2","001,001") //Imprime Descri็ใo
                    MSCBSAY(85,80,"___________________________________________________________","R","2","001,001")
                    
                    MSCBSAY(77,78,"COD:"+cProduto,						"R","3","002,002")
                    MSCBSAY(76,79,"___________________________________________________________","R","2","001,001")
                                
                    MSCBSAY(73,78,"   RECURSO | OPER. | RECURSO | OPER. | RECURSO | OPER. ","R","2","001,001")
                    MSCBSAY(72,79,"___________________________________________________________","R","2","001,001")

                    MSCBSAY(69,79,"1 "+cRec01+" |       |2 "+cRec02+" |       |3 "+cRec03+" |       ","R","2","001,001")
                    MSCBSAY(68,79,"___________________________________________________________","R","2","001,001")

                    MSCBSAY(65,79,"4 "+cRec04+" |       |5 "+cRec05+" |       |6 "+cRec06+" |       ","R","2","001,001")
                    MSCBSAY(64,79,"___________________________________________________________","R","2","001,001")

                    MSCBSAY(61,79,"7 "+cRec07+" |       |8 "+cRec08+" |       |9"+cRec09+"  |       ","R","2","001,001")
                    MSCBSAY(60,79,"___________________________________________________________","R","2","001,001")



                    //2ช ETIQUETA
                    MSCBSAY(46,56,"MATERIAL IDONEO"					,"R","3","001,001")
                    //MSCBSAY(46,80,"___________________________________________________________","R","2","001,001")
                    
                    MSCBSAY(42,59,"ETIQUETA INDUSTRIAL"				,"R","3","001,001")
                    MSCBSAY(42,80,"___________________________________________________________","R","2","001,001")
                    
                    MSCBSAY(37,77,"OP: " + MV_PAR01			,"R","2","001,001") //Imprime C๓digo 
                    MSCBSAY(37,40,"LOC. FIS. " + SB1->B1_LOCFIS		,"R","2","001,001") //Imprime Descri็ใo
                    MSCBSAY(36,80,"___________________________________________________________","R","2","001,001")
                    
                    MSCBSAY(33,77,"DATA: "+DTOC(dDataBase)					,"R","2","001,001") //Imprime Texto							
                    MSCBSAY(33,40,"QTD:" + MV_PAR02				,"R","2","001,001") //Imprime Descri็ใo
                    MSCBSAY(32,80,"___________________________________________________________","R","2","001,001")
                    
                    MSCBSAY(24,78,"COD:"+cProduto,						"R","3","002,002")
                    MSCBSAY(23,79,"___________________________________________________________","R","2","001,001")
                                
                    MSCBSAY(20,78,"   RECURSO | OPER. | RECURSO | OPER. | RECURSO | OPER. ","R","2","001,001")
                    MSCBSAY(19,79,"___________________________________________________________","R","2","001,001")

                    MSCBSAY(16,79,"1 "+cRec01+" |       |2 "+cRec02+" |       |3 "+cRec03+" |       ","R","2","001,001")
                    MSCBSAY(15,79,"___________________________________________________________","R","2","001,001")

                    MSCBSAY(12,79,"4 "+cRec04+" |       |5 "+cRec05+" |       |6 "+cRec06+" |       ","R","2","001,001")
                    MSCBSAY(11,79,"___________________________________________________________","R","2","001,001")

                    MSCBSAY(08,79,"7 "+cRec07+" |       |8 "+cRec08+" |       |9"+cRec09+"  |       ","R","2","001,001")
                    MSCBSAY(07,79,"___________________________________________________________","R","2","001,001")

                endif   			

            cResult := MSCBEND()
            MemoWrit('VED305',cResult)

            nCont++

        EndDo //while
        Else
            Aviso("Etiqueta identifica็ใo produ็ใo","OP informada nใo existe, verifique.",{"Ok"})
        EndIf
Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","OP"	            ,"","","mv_ch1","C",11,0,1,"G","","SC2","","","mv_par01","","","","","","","","","","","","","","","","",{"OP"},{""},{""})
    U_XPutSx1(cPerg,"02","Qtde"	            ,"","","mv_ch2","C",9,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Qtde"},{""},{""})
    U_XPutSx1(cPerg,"03","N๚mero etiquetas" ,"","","mv_ch3","N",3,0,1,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",{"Numero etiquetas"},{""},{""})
	
Return
