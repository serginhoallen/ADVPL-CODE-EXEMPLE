import { Component, OnInit, signal } from '@angular/core';
import { PoBreadcrumbModule, PoButtonModule, PoComboOption, PoComboOptionGroup, PoFieldModule, PoLoadingModule, PoNotificationService, PoWidgetModule } from '@po-ui/ng-components';
import { CommonModule } from '@angular/common';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Etiqueta } from '../../model/etiqueta';
import { validateEtiqueta } from '../../share/validate-etiqueta';
import { ProtheuslibService } from '../../service/protheuslib.service';
import { EtiquetaTintaEspecial } from '../../model/etiquetaTintaEspecial';

@Component({
  selector: 'app-etiqueta-prod-especial-b',
  standalone: true,
  imports: [CommonModule,FormsModule,ReactiveFormsModule,PoWidgetModule,PoFieldModule,PoButtonModule,PoBreadcrumbModule,PoLoadingModule],
  providers:[PoNotificationService],
  templateUrl: './etiqueta-bula.component.html',
  styleUrl: './etiqueta-bula.component.css'
})
export class EtiquetaBulaComponent implements OnInit {
  isLoading: boolean = false
    options: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
    optionsImp: Array<PoComboOption | PoComboOptionGroup> | any[] = [];
    jsonLote: any = {};
    jsonImp: any = {};
    json: any = {};
  result: string = '';
  etiqueta  = signal<EtiquetaTintaEspecial>({});
  constructor(private poNotification: PoNotificationService,
              private protheuslibService: ProtheuslibService
  ){

  }
  ngOnInit(): void {
    this.etiqueta.set({
      codigo: '',
      descricao: '',
      peso: '',
      volume: '',
      tipoEtiqueta: 'BULA'
    });
    this.optionsImp = [
      { label: 'LPT1', value: '000001' },
      { label: 'LPT2', value: '000002' }
    ];

  }
  onClick() {

    if (this.validateEtiqueta()) {
      this.etiqueta().tipoEtiqueta = 'BULA';
      this.sendPrint(this.etiqueta())
   }
  }

  sendPrint(etiqueta: EtiquetaTintaEspecial): void {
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
