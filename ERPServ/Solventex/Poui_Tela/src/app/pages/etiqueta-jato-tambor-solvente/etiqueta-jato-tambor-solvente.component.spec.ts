import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaJatoTamborSolventeComponent } from './etiqueta-jato-tambor-solvente.component';

describe('EtiquetaJatoTamborSolventeComponent', () => {
  let component: EtiquetaJatoTamborSolventeComponent;
  let fixture: ComponentFixture<EtiquetaJatoTamborSolventeComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaJatoTamborSolventeComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(EtiquetaJatoTamborSolventeComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
