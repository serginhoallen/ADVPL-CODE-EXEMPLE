import { Component, OnInit, signal } from '@angular/core';
import { PoBreadcrumbModule, PoButtonModule, PoComboOption, PoComboOptionGroup, PoFieldModule, PoLoadingModule, PoNotificationService, PoWidgetModule } from '@po-ui/ng-components';
import { Etiqueta } from '../../model/etiqueta';
import { CommonModule } from '@angular/common';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import { validateEtiqueta } from '../../share/validate-etiqueta';
import { ProtheuslibService } from '../../service/protheuslib.service';
import { EtiquetaEmbalagem } from '../../model/etiquetaEmbalagem';
import { setThrowInvalidWriteToSignalError } from '@angular/core/primitives/signals';

@Component({
  selector: 'app-etiqueta-embalagem',
  standalone: true,
  imports: [CommonModule,FormsModule,ReactiveFormsModule,PoWidgetModule,PoFieldModule,PoButtonModule,PoBreadcrumbModule,PoLoadingModule],
  providers:[PoNotificationService],
  templateUrl: './etiqueta-embalagem.component.html',
  styleUrl: './etiqueta-embalagem.component.css'
})
export class EtiquetaEmbalagemComponent implements OnInit {

  isLoading: boolean = false
  result: string = '';
   options: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
    json: any = {};
    jsonLote: any = {};
  etiqueta  = signal<EtiquetaEmbalagem>({});
  constructor(private poNotification: PoNotificationService,
             private protheuslibService: ProtheuslibService){

  }

  ngOnInit(): void {
    this.etiqueta.set({
      codigo: '',
      descricao: '',
      lote: ''
    });
    
  }

  onClick() {

     if (  this.validateEtiqueta()) {
      this.etiqueta().tipoEtiqueta = 'EMBALAGEM';
      this.sendPrint(this.etiqueta())
     }
    


  }
  sendPrint(etiqueta: Etiqueta): void {
    this.isLoading = false;
    this.protheuslibService.printEtiqueta(etiqueta).subscribe({
      next: (result: string) => { this.limpaCampos(); this.isLoading = false; },
      error: () => { this.limpaCampos(); this.isLoading = false }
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
    if (this.etiqueta().lote == null || this.etiqueta().lote == ""){
      this.poNotification.error("Lote é obrigatório");
      return false;
    }
    

    return true;
  }

  onInputChange() {
    this.isLoading = true;

    
    this.protheuslibService.sendCodigo(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {  
        this.limpaCampos();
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

    this.isLoading = true;
    this.protheuslibService.sendLote(this.etiqueta().codigo ?? '').subscribe({
      next: (result: string) => {
        this.jsonLote = JSON.parse(result);
        this.options = this.jsonLote.map((item: any) => ({
          label: item.label,
          value: item.value })
        );
        this.isLoading = false;
      },
      error: () => { this.isLoading = false }
    });

  }

  limpaCampos(){
    this.etiqueta  = signal<EtiquetaEmbalagem>({});
    this. jsonLote = {}
  }
}


