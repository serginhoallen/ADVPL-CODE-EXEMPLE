#Include 'Protheus.ch'

User Function MNTA42BT()

	//20170223 - Inclusão em "Outras Ações PE MNTA420GSA"
	@ 250,275 Button "&Insumos"  Size 38,12 Pixel Action NG420INSU() 
//	If lSintomas
		@250,325 Button "&Defeitos" Size 38,12 Pixel Action MNT420SINT()
//	EndIf
	@250,375 Button "&Hist. Status" Size 38,12 Pixel Action U_DWFOMS01() 
	
Return

