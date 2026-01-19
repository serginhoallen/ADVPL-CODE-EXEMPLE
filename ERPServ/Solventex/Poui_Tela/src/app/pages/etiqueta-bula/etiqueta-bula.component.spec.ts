import { ComponentFixture, TestBed } from '@angular/core/testing';

import { EtiquetaBulaComponent } from './etiqueta-bula.component';

describe('EtiquetaBulaComponent', () => {
  let component: EtiquetaBulaComponent;
  let fixture: ComponentFixture<EtiquetaBulaComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [EtiquetaBulaComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(EtiquetaBulaComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
