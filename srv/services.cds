using { formularios.medicos as fm } from '../db/data-model.cds';

@requires: 'authenticated-user'
service FormulariosMedicosSrv  {

    @Capabilities : {
        InsertRestrictions.Insertable : true,
        UpdateRestrictions.Updatable  : true,
        DeleteRestrictions.Deletable  : true
    }

  /*entity Formulario as projection on fm.formulario;
  entity Persona as projection on fm.persona; // "empleador actual" o "datos trabajador"
  entity Emi as projection on fm.emi;
  entity AntecedentesBiograficos as projection on fm.antecedentes_biograficos;
  entity AntecedentesMorbidos as projection on fm.antecedentes_morbidos;
  entity OtrosAntecedentes as projection on fm.otros_antecedentes;
  entity Habitos as projection on fm.habitos;
  entity Anamnesis as projection on fm.anamnesis;
  entity ProductosAnamnesis as projection on fm.productos_utilizados_anamnesis;
  entity FormaTrabajo as projection on fm.forma_trabajo;
  entity ExamenFisico as projection on fm.examen_fisico;
  entity Imagenes as projection on fm.imagenes;
  entity EvaluacionExamen as projection on fm.evaluacion_examenes;
  entity Conclusiones as projection on fm.conclusiones_evaluacion_medica;
  entity Medico as projection on fm.medico;
  //entity ObservacionesAntecedentesMorb as projection on fm.antecedentes_morbidos_observaciones;
  entity Asignatura as projection on fm.asignatura;
  entity SintomasVoz as projection on fm.sintoma_voz;
  entity ExamenMental as projection on fm.examen_mental;
  entity MotivoConsulta as projection on fm.motivo_consulta;
  entity AntecedentesLaborales as projection on fm.antecedentes_laborales;
  entity SegmentoAfectado as projection on fm.segmento_afectado;
  entity TablaExamenFisicoMusculo as projection on fm.tabla_musculo_examen_fisico;
  entity EvaluacionesObligatorias as projection on fm.evaluaciones_obligatorias;*/

  
  entity Formulario as select from fm.formulario;
  entity Persona as select from fm.persona; // "empleador actual" o "datos trabajador"
  entity Emi as select from fm.emi;
  entity AntecedentesBiograficos as select from fm.antecedentes_biograficos;
  entity AntecedentesMorbidos as select from fm.antecedentes_morbidos;
  entity OtrosAntecedentes as select from fm.otros_antecedentes;
  entity Habitos as select from fm.habitos;
  entity Anamnesis as select from fm.anamnesis;
  entity ProductosAnamnesis as select from fm.productos_utilizados_anamnesis;
  entity FormaTrabajo as select from fm.forma_trabajo;
  entity ExamenFisico as select from fm.examen_fisico;
  entity Imagenes as select from fm.imagenes;
  entity EvaluacionExamen as select from fm.evaluacion_examenes;
  entity Conclusiones as select from fm.conclusiones_evaluacion_medica;
  entity Medico as select from fm.medico;
  entity AsignaturaOcupacion as select from fm.asignatura_ocupacion;
  entity SintomasVoz as select from fm.sintoma_voz;
  entity IndicarExistenciaDe as select from fm.indicar_existencia_de;
  entity ExamenMental as select from fm.examen_mental;
  entity MotivoConsulta as select from fm.motivo_consulta;
  entity AntecedentesLaborales as select from fm.antecedentes_laborales;
  entity SegmentoAfectado as select from fm.segmento_afectado;
  entity TablaExamenFisicoMusculo as select from fm.tabla_musculo_examen_fisico;
  entity EvaluacionesObligatorias as select from fm.evaluaciones_obligatorias;
  entity Tipo_Formulario as select from fm.tipo_formulario;
  entity Estado_Formulario as select from fm.estado_formulario;
  entity Aprobador as select from fm.aprobador;
  entity PresenciasFactoresRiesgo as select from fm.presencias_factores_riesgo;
  entity EstudioPDT as select from fm.estudio_pdt;
  entity AntecedentesDelTrabajo as select from fm.antecedentes_del_trabajo;
  entity FormalizacionDeEntrevista as select from fm.formalizacion_de_entrevista;
  entity AreaExploracion as select from fm.area_exploracion;
  entity LevantamientoDeRiesgo as select from fm.levantamiento_de_riesgo;
  entity ConclusionesEPT as select from fm.conclusiones_ept;
//   entity AntecedentesGenerales as select from fm.antecedentes_generales;
  entity EstudioPDT_macromicro as select from fm.estudio_pdt_macromicro;
  entity ADT_macromicro as select from fm.adt_macromicro;
  entity Tareas as select from fm.tareas;
  entity Periodicidad as select from fm.periodicidad;
  entity TareasMacroMicro as select from fm.tareas_macro_micro;
}