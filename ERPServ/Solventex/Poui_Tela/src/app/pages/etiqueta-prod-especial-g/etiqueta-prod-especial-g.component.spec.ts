import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaProdEspecialGComponent } from './etiqueta-prod-especial-g.component';

describe('EtiquetaProdEspecialGComponent', () => {
  let component: EtiquetaProdEspecialGComponent;
  let fixture: ComponentFixture<EtiquetaProdEspecialGComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaProdEspecialGComponent]
    })
    .compileComponents();
    
    fixture = TestBed.createComponent(EtiquetaProdEspecialGComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
