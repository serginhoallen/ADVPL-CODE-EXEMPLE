import { Component, OnInit, signal } from '@angular/core';
import { PoBreadcrumbModule, PoButtonModule, PoComboOption, PoComboOptionGroup, PoFieldModule, PoLoadingModule, PoNotificationService, PoWidgetModule } from '@po-ui/ng-components';
import { Etiqueta } from '../../model/etiqueta';
import { validateEtiqueta } from '../../share/validate-etiqueta';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import { CommonModule } from '@angular/common';
import { ProtheuslibService } from '../../service/protheuslib.service';
import { EtiquetaEntrada } from '../../model/etiquetaEntrada';

@Component({
  selector: 'app-etiqueta-entrada',
  standalone: true,
  imports: [CommonModule,FormsModule,ReactiveFormsModule,PoWidgetModule,PoFieldModule,PoButtonModule,PoBreadcrumbModule,PoLoadingModule],
  providers:[PoNotificationService],
  templateUrl: './etiqueta-entrada.component.html',
  styleUrl: './etiqueta-entrada.component.css'
})
export class EtiquetaEntradaComponent  implements OnInit {

 isLoading: boolean = false
 result: string = '';  
 options: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
  optionsImp: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
   json: any = {};
   jsonLote: any = {};
 etiqueta  = signal<EtiquetaEntrada>({});

  constructor(private poNotification: PoNotificationService,
              private protheuslibService: ProtheuslibService    
  ){

  }
  ngOnInit(): void {
    this.etiqueta.set({
      codigo: '',
      descricao: '',
      lote: ''
    });
     this.optionsImp = [
      { label: 'PRÉ-PREPARO', value: 'PRE-PREPARO' },
      { label: 'TINTA', value: 'TINTA' },
      { label: 'TINTAS II', value: 'TINTAS II' },
      { label: 'SOLVENTES', value: 'SOLVENTES' },
      { label: 'ENTALAMENTO', value: 'ENTALAMENTO' },
      { label: 'LABORATÓRIO', value: 'LABORATORIO' },
      { label: 'TINTAS ESPECIAIS', value: 'ESPECIAIS' },
      { label: 'ESTAÇÃO DE TRATAMENTO', value: 'ESTACAO DE TRATAMENTO' },
    ];
  }

  onClick() {
    

    if (this.validateEtiqueta() ) {
       this.etiqueta().tipoEtiqueta = 'ENTRADA';
      this.sendPrint(this.etiqueta())
   }
  }

  onPegaPesoBalanca(){
      
      this.protheuslibService.pesoBalanca().subscribe({
      next: (result: string) => {  
        
        this.isLoading = false; 
        this.etiqueta().peso = result;
      },
      error: () => { this.isLoading = false }
    });


  }


  sendPrint(etiqueta: EtiquetaEntrada): void {
    this.isLoading = false;
    this.protheuslibService.printEtiqueta(etiqueta).subscribe({
      next: (result: string) => {  this.isLoading = false; },
      error: () => { this.isLoading = false }
    });
  }

  validateEtiqueta(): boolean {
    if (this.etiqueta().codigo == null || this.etiqueta().codigo == ""){
      this.poNotification.error("Código é obrigatório");
      return false;
    }
    if (this.etiqueta().descricao == null || this.etiqueta().descricao == ""){
      this.poNotification.error("Descrição é obrigatória");
      return false;
    }
    if (this.etiqueta().notaFiscal == null || this.etiqueta().notaFiscal == ""){
      this.poNotification.error("Nota Fiscal é obrigatória");
      return false;
    }
    if (this.etiqueta().centroCusto == null || this.etiqueta().centroCusto == ""){
      this.poNotification.error("Centro de Custo é obrigatório");
      return false;
    }
    
    
   

    return true;
  }

  onInputChange() {
    this.isLoading = true;
      

    this.protheuslibService.sendCodigo(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {  
        this.json = JSON.parse(result);
        if (Object.keys(this.json).length === 0) {
          this.poNotification.error("Produto não encontrado");
          this.isLoading = false;
          return;
        }
        this.etiqueta().descricao = this.json.B1_DESC
        this.etiqueta().codigo = this.json.B1_COD
        this.isLoading = false;
        
      },
      error: () => { this.isLoading = false }
    });

    
  }
}
