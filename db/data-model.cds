namespace formularios.medicos;

entity formulario {

    key ID                                : UUID;
        tipo_formulario                   : Association to one tipo_formulario; //1 = "Dermatológico", 2 = "Voz", 3 = "Otras", 4 = "Salud Mental", 5 = "Músculo-esquelética", 6 = "EPT - Salud Mental"  , 7 = Macro, 8 = Micro
        fecha_creacion                    : Timestamp;
        usuario_creador                   : String(20);
        email_usuario                     : String(241);
        usuario_aprobador                 : String(20);
        email_usuario_aprobador           : String(241);
        estado_formulario                 : Association to one estado_formulario; //1 = "Borrador", 2 = "Enviado a revisión", 3 = "En revisión", 4 = "Enviado a SAP"
        imagenes_consentimiento_informado : Boolean;
        tratamiento_indicado              : String(256);
        medico                            : Association to one medico;

        //relaciones
        datos_trabajador                  : Composition of many persona
                                                on datos_trabajador.formulario = $self;
        empleador_actual                  : Composition of many persona
                                                on empleador_actual.formulario = $self;
        emi                               : Composition of one emi
                                                on emi.formulario = $self;
        antecedentes_biograficos          : Composition of one antecedentes_biograficos
                                                on antecedentes_biograficos.formulario = $self;
        antecedentes_morbidos             : Composition of many antecedentes_morbidos
                                                on antecedentes_morbidos.formulario = $self;
        otros_antecedentes                : Composition of one otros_antecedentes
                                                on otros_antecedentes.formulario = $self;
        habitos                           : Composition of one habitos
                                                on habitos.formulario = $self;
        anamnesis                         : Composition of one anamnesis
                                                on anamnesis.formulario = $self;
        productos_utilizados_anamnesis    : Composition of many productos_utilizados_anamnesis
                                                on productos_utilizados_anamnesis.formulario = $self;
        forma_trabajo                     : Composition of one forma_trabajo
                                                on forma_trabajo.formulario = $self;
        examen_mental                     : Composition of one examen_mental
                                                on examen_mental.formulario = $self;
        examen_fisico                     : Composition of one examen_fisico
                                                on examen_fisico.formulario = $self;
        imagenes                          : Composition of many imagenes
                                                on imagenes.formulario = $self;
        evaluacion_examen                 : Composition of one evaluacion_examenes
                                                on evaluacion_examen.formulario = $self;
        conclusiones_evaluacion_medica    : Composition of many conclusiones_evaluacion_medica
                                                on conclusiones_evaluacion_medica.formulario = $self;
        /*medico                            : Composition of one medico
                                                on medico.formulario = $self;*/
        motivo_consulta                   : Composition of one motivo_consulta
                                                on motivo_consulta.formulario = $self;
        antecedentes_laborales            : Composition of one antecedentes_laborales
                                                on antecedentes_laborales.formulario = $self;
        evaluaciones_obligatorias         : Composition of many evaluaciones_obligatorias
                                                on evaluaciones_obligatorias.formulario = $self;
        fecha_solicitud_evaluacion        : Date;// Solo EMI Músculo-esquelética                                     
        aprobador                         : Composition of many aprobador
                                                on aprobador.formulario = $self;
        //Salud Mental
        fact_riesgo_extra_laborales        : String(256);// Nuevo 19/04/2022
        grado_incapacidad_o_interferencia  : String(10); // Nuevo 19/04/2022 //1=Grado 0-10, 2= Grado 11-20, 3= Grado 21-30, 4= Grado 31-40, 5= Grado 41-50, 6= Grado 51-60, 7= Grado 61-70, 8= Grado 71-80, 9= Grado 81-90, 10= Grado 91-100.
        conclusiones_evaluaciones_medicas  : String(256);// Nuevo 19/04/2022

        //EPT-SM
        estudio_pdt                       : Composition of one estudio_pdt 
                                                on estudio_pdt.formulario = $self;
        antecedentes_del_trabajo          : Composition of one antecedentes_del_trabajo 
                                                on antecedentes_del_trabajo.formulario = $self;
        formalizacion_de_entrevista       : Composition of one formalizacion_de_entrevista 
                                                on formalizacion_de_entrevista.formulario = $self;
        area_exploracion                  : Composition of one area_exploracion 
                                                on area_exploracion.formulario = $self;
        levantamiento_de_riesgo           : Composition of one levantamiento_de_riesgo 
                                                on levantamiento_de_riesgo.formulario = $self;
        conclusiones_ept                  : Composition of one conclusiones_ept on conclusiones_ept.formulario = $self;

        //Macro-micro
        //tipo_macro_labor                  : String(1); //todo eliminar
        //tipo_micro_labor                  : String(1); //todo eliminar
        estudio_pdt_macromicro            : Composition of one estudio_pdt_macromicro 
                                                on estudio_pdt_macromicro.formulario = $self;
        adt_macromicro                    : Composition of one adt_macromicro 
                                                on adt_macromicro.formulario = $self;
        tareas                            : Composition of many tareas on tareas.formulario = $self;
        periodicidad                      : Composition of one periodicidad on periodicidad.formulario = $self;
        tareas_macro_micro                : Composition of many tareas_macro_micro on tareas_macro_micro.formulario = $self;
        tte_en_minutos                    : Decimal;



}

entity persona {
    key ID                        : UUID;
        formulario                : Association to formulario;
        nombre_empleador          : String(90);
        rut_empleador             : String(10);
        direccion_tipo_calle      : String(36);
        direccion_nombre_calle    : String(100); 
        direccion_resto_direccion : String(100);
        direccion_localidad       : String(100);
        direccion_comuna          : String(100);
        // ocupacion                 : String(100); //macro-micro
        // direccion_ciudad          : String(100); //macro-micro
        // direccion_region          : String(100); //macro-micro
        // direccion_geolocalizacion : String(100); //macro-micro
        // contacto_empresa          : String(100); //macro-micro
        empleador                 : Boolean; // si es "false", significa que guarda "Datos trabajador; sinó, "Datos Empleador".
}

entity emi { //evaluación médica inicial
    key ID                         : UUID;
        formulario                 : Association to formulario;
        fecha_primera_evaluacion   : Date;
        tipo_patologia             : String(10);
        descripcion_otra_patologia : String(256);
}

entity antecedentes_biograficos {
    key ID                       : UUID;
        formulario               : Association to formulario;
        historia_laboral         : String(256);
        empleo_actual            : String(256);
        jornada_turnos           : Boolean;
        trabajos_aire_libre      : Boolean; //Si es falso no hay que mandar "jornada_total"
        jornada_total            : Boolean; //Si es false entonces se refiere a "Total" sino "Parcial"

        //para patologias de la voz
        es_profesor              : Boolean;
        nivel_en_cual_ensena     : String(10); //Solo se manda si es_profesor es true
        tiene_apoyo_en_prebasica : Boolean; //Solo se manda si nivel_en_cual_ensena es "1"
        asignaturas_ocupaciones  : Composition of many asignatura_ocupacion
                                       on asignaturas_ocupaciones.antecedentes_biograficos = $self;

        //para salud mental
        con_quien_vive           : String(10);//1= Solo, 2= Pareja , 3= Hijo/Hija , 4= Padres , 5= Otros familiares , 6= Amigos, 7= Otros. Si es 7=Otros, debe ingresar Descripción otros_con_quien_vive.
        otros_con_quien_vive     : String(256);
        annos_de_estudio         : Integer;
        nivel_educacion          : String(10); //1=Básica, 2= Media , 3= Técnico profesional, 4= Universitaria.
        relacion_familiar        : String(256);
        convivencia_actual       : Boolean;
        tiene_hijos              : Boolean; //si es false no se manda "nro_hijos" ni "nro_hijos_fallecidos"
        nro_hijos                : Integer;
        nro_hijos_fallecidos     : Integer;
        perdidas_seres_queridos  : String(256);
        tuvo_parejas_anteriores  : Boolean; //si es false no se manda "descripcion"
        descripcion              : String(256);//Descripción (comentarios respecto a parejas anteriores)
}

entity asignatura_ocupacion {
    key ID                       : UUID;
        antecedentes_biograficos : Association to antecedentes_biograficos;
        asignatura_ocupacion     : String(50);
        cant_horas_diarias       : Decimal;
        cant_horas_semana        : Decimal;
}

entity antecedentes_morbidos {
    key ID                         : UUID;
        formulario                 : Association to formulario;
        tipo_patologia             : String(10); //común o laboral
        codigo_diagnostico         : String(10);
        diagnosticos               : String(256);
        en_la_actualidad           : Boolean;
        //observaciones: Composition of many antecedentes_morbidos_observaciones on observaciones.antecedente_morb = $self;
        observaciones              : String(256);
        //Salud mental
        atencion_mental_familiares : Boolean; //si es false no se manda "patologia"
        patologia                  : String(256);
}

/*entity antecedentes_morbidos_observaciones {
    key ID: UUID;
    antecedente_morb : Association to antecedentes_morbidos;
    observaciones : String(256);
}*/

entity antecedentes_laborales {
    key ID                   : UUID;
        formulario           : Association to formulario;
        exposicion_a_riesgos : Boolean;
        empleo_actual        : String(3000);
        antecedentes_laborales_expo_riesgos: Composition of many antecedentes_laborales_expo_riesgos
                                       on antecedentes_laborales_expo_riesgos.pertenece_a_antecedentes_laborales = $self;
}

entity antecedentes_laborales_expo_riesgos{
    key ID          :UUID;
    pertenece_a_antecedentes_laborales: Association to antecedentes_laborales;
    
    fecha_ingreso_dias:Integer;
    fecha_ingreso_semanas:Integer;
    fecha_ingreso_mes:Integer;
    fecha_ingreso_anio:Integer;
    
    fecha_egreso_dias:Integer;
    fecha_egreso_semanas:Integer;
    fecha_egreso_mes:Integer;
    fecha_egreso_anio:Integer;
    descripcion_tarea_realizada: String(256);
    
}

entity otros_antecedentes {
    key ID                 : UUID;
        formulario         : Association to formulario;
        usa_medicamentos   : Boolean;
        antiestaminicos    : Boolean;
        aco                : Boolean;
        //otros_medicamentos: Composition of many otros_medicamentos on otros_medicamentos.otros_antecedentes = $self;
        otros_medicamentos : String(256);
        antidepresivos     : Boolean;
        salicinatos        : Boolean;
}

/*entity otros_medicamentos {
    key ID: UUID;
    otros_antecedentes: Association to  otros_antecedentes;
    medicamento: String(50);
}*/

entity habitos {
    key ID                            : UUID;
        formulario                    : Association to formulario;
        consume_alcohol               : Boolean;
        consume_tabaco                : Boolean;
        consume_otras_sustancias      : Boolean;
        consume_cafe                  : Boolean;
        hidratacion_diaria            : Boolean;
        consumo_de_condimentos        : Boolean;
        comentario_cons_alcohol       : String(256);
        comentario_cons_tabaco        : String(256);
        comentario_cons_otras_s       : String(256);
        comentario_cons_cafe          : String(256);
        comentario_hidratacion_diaria : String(256);
        comentario_cons_condimentos   : String(256);
        horas_de_sueno                : Decimal;
        comentario_cons_sustancias    : String(256);
        comentarios_patron_drogas    : String(256);//Nuevo SM
}

entity anamnesis {
    key ID                                             : UUID;
        formulario                                     : Association to formulario;
        sintoma_invocado                               : String(256);
        localizacion                                   : String(256);
        forma_de_inicio                                : String(256);
        evolucion                                      : String(256);
        duracion                                       : String(256);
        sintomas_asociados                             : String(256);
        mejoria_durante_periodos_sin_trab              : String(256);
        otros_aspectos_relevantes                      : String(256);
        otros_trabajadores_afectados                   : Boolean;
        fototipos_de_piel                              : String(10);
        consultas_previas                              : Boolean;
        tratamiento_recibido                           : String(256);
        respuesta_a_tratamiento                        : String(256);
        hobbies_o_deportes                             : String(256);
        presencia_factores_riesgo                      : String(256);
        anamnesis_ocupacional_general                  : String(256);
        ocupacion_implica_manipulacion_de_contactantes : Boolean;
        descripcion_manipulacion_contactantes          : String(256);
        contactantes_de_riesgo_sospechados_por_trab    : Boolean;
        descripcion_contactantes_de_riesgo             : String(256);
        //patologias de la voz
        identificacion_sintomas                        : String(10);
        otro_sintoma_voz                               : String(256);
        tiempo_sintomas_dias                           : Integer;
        tiempo_sintomas_semanas                        : Integer;
        tiempo_sintomas_meses                          : Integer;
        tiempo_sintomas_anios                          : Integer;
        inicio_sintomas                                : String(10);
        tos                                            : Boolean;
        sensacion_congestiva                           : Boolean;
        picazon_garganta                               : Boolean;
        picazon_oidos                                  : Boolean;
        sensacion_de_acidez                            : Boolean;
        sensacion_cuerpo_extrano                       : Boolean;
        odinofagia                                     : Boolean;
        disfagia                                       : Boolean;
        otros_sintomas_voz                             : Composition of many sintoma_voz
                                                             on otros_sintomas_voz.anamnesis = $self; //Corresponde a Otros_sintomas y Descripcion_de_sintomas_asociados
        //formas de manifestacion de sintomas.
        aumenta_transcurso_dias                        : Boolean;
        Aumenta_transcurso_semana                      : Boolean;
        disminuye_fines_semana                         : Boolean;
        disminuye_en_vacaciones                        : Boolean;
        estable_sin_variacion                          : Boolean;
        descripcion_manifestacion_sintomas             : String(256);
        //Musculo esqueletica
        factores_atenuantes                            :String(256);
        motivo_consulta                                : String(256);
        actividades_extra_laborales                    : String(256);
        alergias                                       : Boolean;
        tipo_alergias                                  : String(1); //1: Medicamentos 2:Otras. Si es 1= Medicamentos debe indicar Descripción medicamentos.
        descripcion_tipo_alergias                      : String(256); //Agregado 22/04/2022 reemplazando a descripcion_medicamentos y descripcion_otras_alergias
        lateralidad_dominante                          : String(1); //1: Zurda, 2:Diestra.
        segmento_sintoma                               : Composition of many segmento_afectado
                                                             on segmento_sintoma.anamnesis = $self;//Nueva relación 09/05/2022, sustituye seg_afectado y tabla_sintomas
        /*seg_afectado                                   : Composition of many segmento_afectado //Eliminado 09/05/2022
                                                             on seg_afectado.anamnesis = $self;*/
        presencia_mecanismo_traumatico                 : Boolean; //Si es si, se pide descripcion.
        descripcion_mecanismo_traumatico               : String(256);
        tiempo_de_evolucion_dias                       : Integer;
        tiempo_de_evolucion_semanas                    : Integer;
        tiempo_de_evolucion_meses                      : Integer;
        tiempo_de_evolucion_anios                      : Integer;

        inicio_dolor                                   : String(1); //1=Súbito 2=gradual.
        relacion_sintomas_trabajo                      : String(256);
        intensidad_eva                                 : Integer; //0 a 10.
        irradiacion                                    : String(256);
        factores_agravantes                            : String(256);
        descripcion_factores                           : String(256);
        impotencia_funcional                           : String(1); // 1:Leve, 2:Moderada, 3:Severa.
        sintomas_neurologicos                          : Boolean; //Si es Si, debe responder tabla sintomas.
        /*tabla_sintomas                                 : Composition of many segmento_afectado //Eliminado 09/05/2022
                                                             on tabla_sintomas.anamnesis = $self;*/
        otros_sintomas                                 : String(256);
        presencias_factores_riesgo                     : Composition of many presencias_factores_riesgo
                                                              on presencias_factores_riesgo.anamnesis = $self;
        //otros_factores_de_riesgo                       : String(256);//Eliminado 05/05/2022
}

entity segmento_afectado {
    key ID                      : UUID;
        anamnesis               : Association to anamnesis;
        identificacion_segmento : String(2); //Segmento afectado: 1=Hombro, 2= Codo, 3= Antebrazo, 4= Mano, 5= Muñeca, 6= Columna cervical, 7=Columna dorsal, 8= Columna lumbar, 9= Cadera, 10=Rodilla, 11= Tobillo, 12= Pie, 13= Otro segmento (debe ingresar descripción otro segmento)
        lateralidad             : String(2); //Lateralidad segmento afectado: 1=izquierda, 2=derecha, 3=ambos, 4=no aplica
        descripcion             : String(50); //Cambiado largo a 50 05/05/2022
        tipo_sintoma            : String(2); //Tipo de síntoma neurológico: 1=parestesias, 2=hiperestesias, 3=hipoestesias. Si es null es un "segmento_afectado", si no es un "Sintoma neurologico"
        otros_segmento_afectado : String(256); //Nuevo 05/05/2022
}

// entity tabla_segmento_afectado {
//     key ID                : UUID;
//         anamnesis         : Association to anamnesis;
//         tipo_sintoma      : Integer; //Tipo de síntoma neurológico: 1=parestesias, 2=hiperestesias, 3=hipoestesias.
//         segmento_afectado : Integer; //Segmento afectado: 1=Hombro, 2= Codo, 3= Antebrazo, 4= Mano, 5= Muñeca, 6= Columna cervical, 7=Columna dorsal, 8= Columna lumbar, 9= Cadera, 10=Rodilla, 11= Tobillo, 12= Pie, 13= Otro segmento (debe ingresar descripción otro segmento)
// }

entity motivo_consulta {
    key ID                   : UUID;
        formulario           : Association to formulario;
        motivo_consulta      : String(256);
        //riesgo_laboral       : Integer; //1. Sobrecarga. / 2. Subcarga. / 3. Ausencia de descansos. / 4. Regulación del ritmo o cadencia de trabajo. / 5. Carencia de utilización de habilidades del trabajador. / 6. Tareas excesivamente rutinarias. / 7. Demandas psicológicas del trabajo. / 8. Escasa autonomía de decisión. / 9. Ambigüedad o conflicto de roles. / 10. Escaso apoyo social de la empresa. / 11. Incorporación de nuevas tecnologías sin capacitación. / 12. Conflictos interpersonales recurrentes. / 13. Condiciones organizacionales hostiles o cultura organizacional estresante. / 14. Condiciones físicaso ergonómicas deficientes. / 15. Liderazgo disfuncional. / 16. Conductas de acoso laboral. / 17. Conductas de asedio sexual.
        sintomas             : String(256);
        factores_asociados   : String(256);
        tratamiento_recibido : String(256);
        riesgo_laboral_1     : String(10); //1. Sobrecarga. / 2. Subcarga. / 3. Ausencia de descansos. / 4. Regulación del ritmo o cadencia de trabajo. / 5. Carencia de utilización de habilidades del trabajador. / 6. Tareas excesivamente rutinarias. / 7. Demandas psicológicas del trabajo. / 8. Escasa autonomía de decisión. / 9. Ambigüedad o conflicto de roles. / 10. Escaso apoyo social de la empresa. / 11. Incorporación de nuevas tecnologías sin capacitación. / 12. Conflictos interpersonales recurrentes. / 13. Condiciones organizacionales hostiles o cultura organizacional estresante. / 14. Condiciones físicaso ergonómicas deficientes. / 15. Liderazgo disfuncional. / 16. Conductas de acoso laboral. / 17. Conductas de asedio sexual.
        riesgo_laboral_2     : String(10);
        riesgo_laboral_3     : String(10);
}

entity sintoma_voz {
    key ID               : UUID;
        anamnesis        : Association to anamnesis;
        sintoma_asociado : Boolean; //si es false corresponde a "Otros_sintomas" si no corresponde a "Descripcion_de_sintomas_asociados"
        sintoma          : String(256);
//examen_fisico: Association to examen_fisico;
}

entity indicar_existencia_de {
    key ID            : UUID;
        examen_fisico : Association to examen_fisico;
        tipo          : String(10); //"1" = Disfonía, "2" = Afonía, "3" = Carraspera, "4" = Tos, "5" = Sensación de fatiga o cansancio vocal, "6" Disnea/estridor
}

entity productos_utilizados_anamnesis {
    key ID                 : UUID;
        formulario         : Association to formulario;
        nombre_producto    : String(50);
        tipo_producto      : String(10);
        estado_fisico      : String(10);
        otro_tipo_producto : String(50);
}

entity forma_trabajo {
    key ID                                 : UUID;
        formulario                         : Association to formulario;
        frecuencia_lavado_manos            : Decimal;
        tecnica_lavado_manos               : String(256);
        tecnica_secado_manos               : String(256);
        protectores_cabeza                 : String(20);
        otro_protector_cabeza              : String(50);
        protectores_oculares_cara          : String(20);
        otro_protector_ocular_cara         : String(50);
        tipo_guante                        : String(20);
        otro_tipo_guante                   : String(50);
        material_guante                    : String(20);
        otro_material_del_guante           : String(50);
        protectores_pies                   : String(20);
        otro_protectores_de_pies           : String(50);
        ropa_proteccion                    : String(20);
        otra_ropa_de_proteccion            : String(50);
        descripcion_forma_trabajo          : String(256);
        posibilidad_lubricar_piel          : Boolean;
        proteccion_radiacion_uv            : Boolean;
        disponibilidad_sistemas_extraccion : Boolean;
        condiciones_higiene_amb_lab        : String(256);
        descripcion_cuidado_piel           : String(256);
}

entity examen_mental {
    key ID              : UUID;
        formulario      : Association to formulario;
        conciencia      : String(256);
        apariencia      : String(256);
        orientacion     : String(256);
        psicomotricidad : String(256);
        cont_discurso   : String(256);
        forma_discurso  : String(256);
        afectividad     : String(256);
        sensopercepcion : String(256);
        memoria         : String(256);
        inteligencia    : String(256);
}

entity examen_fisico {
    key ID                                      : UUID;
        formulario                              : Association to formulario;
        peso                                    : Decimal;
        talla                                   : Decimal;
        examen_fisico_general                   : String(256);
        //Dermatologico
        descripcion_lesiones_dermatologicas     : String(256);
        tamano_lesiones_dermatologicas          : String(256);
        caracteristicas_lesiones_dermatologicas : String(256);
        presencia_rubor                         : Boolean;
        descripcion_presencia_rubor             : String(256);
        presencia_calor_local                   : Boolean;
        descripcion_presencia_calor_local       : String(256);
        presencia_prurito                       : Boolean;
        descripcion_prurito                     : String(256);
        presencia_ardor                         : Boolean;
        descripcion_presencia_ardor             : String(256);
        signos_de_grataje                       : Boolean;
        descripcion_signos_grataje              : String(256);
        signos_de_sobreinfeccion                : Boolean;
        descripcion_signos_sobreinfeccion       : String(256);
        signos_de_parestesia                    : Boolean;
        descripcion_signos_parestesia           : String(256);
        sospecha_psoriasis                      : Boolean;
        descripcion_psoriasis                   : String(256);
        sospecha_micosis                        : Boolean;
        descripcion_sospecha_micosis            : String(256);
        descripcion_o_comentarios_examen_fisico : String(256);

        //examen patologias de la voz
        indicar_existencia_de                   : Composition of many indicar_existencia_de
                                                      on indicar_existencia_de.examen_fisico = $self;
        ausculatacion_pulmonar                  : String(256);
        otoscopia                               : String(256);
        examen_garganta_cuello                  : String(256);
        //Salud mental
        resultado_examen_fisico                 : String(256);

        //Musculo-esqueletico
        examen_fisico_musculo                   : Composition of many tabla_musculo_examen_fisico
                                                      on examen_fisico_musculo.examen_fisico = $self; // 6/5/2022 
        // inspeccion                              : Composition of many tabla_musculo_examen_fisico
        //                                               on inspeccion.examen_fisico = $self;
        // palpacion                               : Composition of many tabla_musculo_examen_fisico
        //                                               on palpacion.examen_fisico = $self;
        // movilizacion                            : Composition of many tabla_musculo_examen_fisico
        //                                               on movilizacion.examen_fisico = $self;
        // neurologico                             : Composition of many tabla_musculo_examen_fisico
        //                                               on neurologico.examen_fisico = $self;
        // segmento_contralateral                  : Composition of many tabla_musculo_examen_fisico
        //                                               on segmento_contralateral.examen_fisico = $self;
        // maniobras_clinicas_especificas          : Composition of many tabla_musculo_examen_fisico
        //                                               on maniobras_clinicas_especificas.examen_fisico = $self;
}

entity tabla_musculo_examen_fisico {
    key ID                          : UUID;
        tipo                        : String(256); //tipo: inspeccion/palpacion/movilizacion/neurologico/segmento contralateral/maniobras clinicas especificas
        examen_fisico               : Association to examen_fisico;
        identificacion_del_segmento : Integer; //Segmento afectado: 1=Hombro, 2= Codo, 3= Antebrazo, 4= Mano, 5= Muñeca, 6= Columna cervical, 7=Columna dorsal, 8= Columna lumbar, 9= Cadera, 10=Rodilla, 11= Tobillo, 12= Pie, 13= Otro segmento (debe ingresar descripción otro segmento)
        lateralidad                 : Integer; //Lateralidad segmento afectado: 1=izquierda, 2=derecha, 3=ambos, 4=no aplica
        descripcion                 : String(256);
        otros_segmento_afectado : String(256); //Nuevo 05/05/2022
}

entity imagenes {
    key ID          : UUID;
        formulario  : Association to formulario;
        // tarea       : Association to tareas_macro_micro;
        iddms       : String(50); //id en Document Management
        //nombre:String(50);//Nombre en Document Management
        // descripcion : String(256); //Eliminado 13/06/2022 
        descripcion : String; //sin limite para macro-micro
}

entity evaluacion_examenes {
    key ID                          : UUID;
        formulario                  : Association to formulario;
        fecha_solicitud             : Date;
        evaluaciones_interconsultas : String(256);
        examenes                    : String(256);
}

entity evaluaciones_obligatorias {
    key ID                         : UUID;
        formulario                 : Association to formulario;
        tipo_evaluacion            : String(2); //Tipo de evaluación: 1= Rx hombro AP Verdadera y Outlet, 2= Ecografía Hombro, 3= Rx codo AP y LAT, 4= Ecografía de codo, 5= Rx muñeca AP – LAT, y túnel carpiano, 6= Ecografía de muñeca, 7= EMG + VC, 8= Rx muñeca AP – LAT, 9= Rx Mano, 10= Ecografía Hombro, 11= Ecografía de mano, 12= Evaluación puesto de trabajo, 13= Especialista Traumatólogo, 14= RNM de hombro, 15= RNM de columna lumbar, 16= Otras evaluaciones (ingresar descripción Otras)
        segmento_examinado         : String(2); //Segmento afectado: 1=Hombro, 2= Codo, 3= Antebrazo, 4= Mano, 5= Muñeca, 6= Columna cervical, 7=Columna dorsal, 8= Columna lumbar, 9= Cadera, 10=Rodilla, 11= Tobillo, 12= Pie, 13= Otro segmento (debe ingresar descripción otro segmento)
        lateralidad                : String(2); //Lateralidad segmeto afectado: 1=izquierda, 2=derecha, 3=ambos, 4=no aplica
        //para músculo esquelético.
        descripcion_evaluacion     : String(256);
        descripcion_segmento_afectado: String(50); //Cambiado largo a 50 05/05/2022
}

entity conclusiones_evaluacion_medica {
    key ID                                 : UUID;
        formulario                         : Association to formulario;
        codigo_diagnostico                 : String(10);
        diagnostico                        : String(256);
        //Salud mental
        tratamiento_indicado               : String(256);//Nuevo 19/04/2022
        //conclusiones_evaluacion_medica     : String(256);// Eliminado 19/04/2022
        //fact_riesgo_extra_laborales        : String(256);// Eliminado 19/04/2022
        //grado_incapacidad_o_intereferencia : Integer; // Eliminado 19/04/2022 //1=Grado 0-10, 2= Grado 11-20, 3= Grado 21-30, 4= Grado 31-40, 5= Grado 41-50, 6= Grado 51-60, 7= Grado 61-70, 8= Grado 71-80, 9= Grado 81-90, 10= Grado 91-100.
}

entity medico {
    key rut               : String(10);
        apellido_paterno  : String(30);
        nombres           : String(50);
        especialidad      : String(10);
        apellido_materno  : String(30);
        otro_especialidad : String(100);
        email             : String(241); // para EPT-SM 01/06/2022
        profesion         : String(10); // para EPT-SM 01/06/2022
        otra_profesion    : String(100);// para EPT-SM 01/06/2022
}

entity tipo_formulario {
    key ID   : Integer;
        tipo : String(50);
}

entity estado_formulario {
    key ID     : Integer;
        estado : String(20);
}

entity aprobador {
    key ID              : UUID;
        formulario      : Association to formulario;
        email_aprobador : String(241);
}

entity presencias_factores_riesgo {
    key ID            : UUID;
        anamnesis : Association to anamnesis;
        tipo          : String(256); //"0" = Alternancia rotación tareas, "1" = Pausas de descanso, "2" = Fuerza sostenida con extremidades, "3" = Posición forzada mantenida, "4" = Exposición a vibraciones de mano y brazo, "5" = Remuneración por producción, "6" = Movimientos repetitivos, "7" = Uso herramientas manuales
}

entity estudio_pdt {
    key ID                        : UUID;
        formulario                : Association to formulario; 
        fecha_realizacion_estudio : Date;
        hora_inicio               : Time;
        hora_termino              : Time;
        observaciones             : String(2000);
}

entity antecedentes_del_trabajo {
    key ID                            : UUID;
        formulario                    : Association to formulario; 
        antiguedad_en_empresa_dias    : Integer;
        antiguedad_en_empresa_semanas : Integer;
        antiguedad_en_empresa_meses   : Integer;
        antiguedad_en_empresa_anios   : Integer;
        antiguedad_en_cargo_dias      : Integer;
        antiguedad_en_cargo_semanas   : Integer;
        antiguedad_en_cargo_meses     : Integer;
        antiguedad_en_cargo_anios     : Integer;
        funcion_especifica_contrato   : String(256);
        trabajo_efectua_trabajador    : String(2000);
        cambios_en_funciones          : Boolean;
        descripcion_cambios           : String(2000);
        jornada_44_45                 : Boolean;
        excluido_jornada_44_45        : String(256);
        jornada_diaria                : String(1); //Jornada diaria: 1 = Diurna, 2 = Turno fijo de noche, 3 = Turno rotativo, 4 = Otros
        otra_jornada_diaria           : String(256);
        jornada_semanal               : String(1); //Jornada semanal: 1 = Lunes a Viernes, 2 = Lunes a Sábado, 3 = Lunes a Domingo, 4 = Otro. Habilitado si Jornada_44_45 es Si
        otra_jornada_semanal          : String(256);
        turnos_rotativos              : Boolean;
        descripcion_turno_rotativo    : String(256);
        solo_turno_nocturno           : Boolean;
        horario_entrada               : Time;
        horario_salida                : Time;
        duracion_colacion             : Time;
        cumplimiento_colacion         : String(256);
        dias_ultimas_vacaciones       : Integer;
        fecha_ultimas_vacaciones      : String(32);
        obs_ultimas_vacaciones        : String(256);
        realizo_horas_extras          : Boolean;
        horas_extras_semanales        : Integer;
        descripcion_horas_extras      : String(256);
        tiene_eval_desempenio         : Boolean;
        resultado_eval_desempenio     : String(256);
        descripcion_eval_desempenio   : String(2000);
        aplico_cuestionario           : String(1); // Se aplicó cuestionario SUSESO-ISTAS21: 1 = SI, 2 = NO, 3 = EN PROCESO, 4 = SI, PERO EMPLEADOR NO FACILITA LA INFORMACIÓN
        version_cuestionario          : String(1); // Versión aplicada SUSESO-ISTAS21: 1 = Version Breve, 2 = Version Completa. Habilitado si Se_aplico_Cuestionario_SUSESO_ISTAS21 es 1 o 3
        cuestionario_dimension_1      : String(1); // Dimensión 1: 1 = Bajo, 2 = Medio, 3 = Alto. Habilitado si Se_aplico_Cuestionario_SUSESO_ISTAS21 es 1
        cuestionario_dimension_2      : String(1); // Dimensión 2: 1 = Bajo, 2 = Medio, 3 = Alto. Habilitado si Se_aplico_Cuestionario_SUSESO_ISTAS21 es 1
        cuestionario_dimension_3      : String(1); // Dimensión 3: 1 = Bajo, 2 = Medio, 3 = Alto. Habilitado si Se_aplico_Cuestionario_SUSESO_ISTAS21 es 1
        cuestionario_dimension_4      : String(1); // Dimensión 4: 1 = Bajo, 2 = Medio, 3 = Alto. Habilitado si Se_aplico_Cuestionario_SUSESO_ISTAS21 es 1
        cuestionario_dimension_5      : String(1); // Dimensión 5: 1 = Bajo, 2 = Medio, 3 = Alto. Habilitado si Se_aplico_Cuestionario_SUSESO_ISTAS21 es 1
        nivel_riesgo_completo         : String(1); //
        empleador_informa_resultado   : Boolean;
}

entity formalizacion_de_entrevista {
    key ID                              : UUID;
        formulario                      : Association to formulario; 
        descripcion_queja               : String(256);
        fuente_queja                    : String(1); // Fuente de obtención de la queja: 1 = Ficha médica (EMISM), 2 = Entrevista del trabajador, 3 = Denuncia (DIEP), 4 = Entrevista con el psicólogo
        //empleador
        empleador_tiene_informantes     : Boolean;
        desc_empleador_no_informantes   : String(256);
        // informantes_empleador           : Composition of many informantes on informantes_empleador.formalizacion_de_entrevista = $self; 
        //trabajador
        trabajador_tiene_informantes    : Boolean;
        desc_trabajador_no_informantes  : String(256);
        //nuevos
        necesita_incorporar_informantes : Boolean;
        motivo_incorporar_informantes   : String(256);
        metodo_seleccion_nuevos         : String(256);
        tiene_nuevos_informantes        : Boolean;
        desc_no_tiene_nuevos_inf        : String(256);
        informantes                     : Composition of many informantes on informantes.formalizacion_de_entrevista = $self; 
        condiciones_confidencialidad    : String(256);
}

entity informantes {
    key ID                            : UUID;
        formalizacion_de_entrevista   : Association to formalizacion_de_entrevista;
        tipo_informante               : String(1); //1=Empleador, 2=Trabajador, 3=Nuevo
        nombre                        : String(256);  
        cargo                         : String(256);
        tiempo_conocido_dias          : Integer;
        tiempo_conocido_semanas       : Integer;
        tiempo_conocido_meses         : Integer;
        tiempo_conocido_anios         : Integer;
        relacion_jerarquica           : String(1); // Relación Jerárquica con el trabajador: 1 = Jefatura, 2 = Par, 3 = Subalterno, 4 = Otra relación jerárquica
        otra_relacion_jerarquica      : String(256);
        duracion_entrevista_horas     : Integer;
        duracion_entrevista_minutos   : Integer;
}

entity area_exploracion {
    key ID                             : UUID;
        formulario                     : Association to formulario;
        sobrecarga                     : String(256);
        tareas_rutinarias              : String(256);
        subcarga                       : String(256);
        exigencia_psicologica          : String(256);
        ausencia_descanso              : String(256);
        conflicto_roles                : String(256);
        posibilidad_regular_ritmo      : String(256);
        limitacion_permisos_vacaciones : String(256);
        posibilidad_tomar_decisiones   : String(256);
        carencia_utilizacion_hab       : String(256);
        ausencia_apoyo_social          : String(256);
        conflictos_interpersonales     : String(256);
        capacitacion_tecno             : String(256);
        condiciones_org_hostiles       : String(256);
        funcionalidad_jefatura         : String(256);
        comportamientos_hostiles       : String(256);
        asedio_sexual                  : String(256);
        medios_de_prueba               : String(256);
        ambiente_fisico_ergonomia      : String(256);
}

entity levantamiento_de_riesgo {
    key ID                            : UUID;
        formulario                    : Association to formulario;
        opinion_sobre_trabajador      : String(256);
        factores_riesgo_identificados : String(256); 
        implementa_medidas            : Boolean;
        medidas                       : Composition of many medidas on medidas.levantamiento_de_riesgo = $self;
}

entity medidas {
    key ID                      : UUID;
        levantamiento_de_riesgo : Association to levantamiento_de_riesgo;
        fecha_implementacion    : Date;
        descripcion             : String(256);
}

entity conclusiones_ept {
    key ID                   : UUID;
        formulario           : Association to formulario; 
        veracidad_queja      : Boolean; 
        desc_factores_riesgo : String(2000);
        conclusiones         : String(2000); //debe ser String, ya que piden hasta un maximo de 2000 caracteres  
}

/*
entity antecedentes_generales {
    key ID                  : UUID;
        razon_social        : String(256);
        rut_empresa         : String(256);
        contacto_empresa    : String(256);
        direccion           : String(256);
        ciudad              : String(256);
        comuna              : String(256);
        region              : String(256);
        geolocalizacion     : String(256);
        rut_trabajador      : String(256);
        nombres_trabajador  : String(256);
        ocupacion           : String(256);
}
*/

entity estudio_pdt_macromicro {
    key ID                        : UUID;
        formulario                : Association to formulario;
        fecha_realizacion_estudio : Date;
        hora_inicio               : Time;
        hora_termino              : Time;
        segmento_afectado         : String(1); //Segmento afectado: 1=Codo, 2=Hombro, 3=Mano-Dedos, 4=Mano-muñeca, 5=Mano-pulgar, 6=Muñeca-mano
        lateralidad_seg_afectado  : String(1); //Lateralidad del segmento: 1=Izquierdo, 2=Derecho, 3=Ambos, 4=No aplica
        lateralidad_dominante     : String(1); //Lateralidad dominante: 1=Zurda,2=Diestra
        trabajador_presente       : Boolean;
        por_que_no_esta           : String(256);
        observaciones             : String(256);
        tter_p                    : String(10);
        tter_f                    : String(10);
}

entity adt_macromicro { //antecedentes del trabajo macro-micro labores
    key ID                          : UUID;
        formulario                  : Association to formulario;
        empleo_actual               : String(3000); //Cambio reunión 12/07/2022
        antiguedad_en_cargo_dias    : Integer;
        antiguedad_en_cargo_semanas : Integer;
        antiguedad_en_cargo_meses   : Integer;
        antiguedad_en_cargo_anios   : Integer;
        jornada_44_45               : Boolean;
        excluido_jornada_44_45      : String(256);
        jornada_diaria              : String(1); //Jornada diaria: 1=Diurna, 2=Turno fijo de noche, 3=Turno rotativo, 4=Otro
        otra_jornada_diaria         : String(256);
        jornada_semanal             : String(1); //Jornada semanal: 1=Lunes a Viernes, 2=Lunes a Sábado, 3=Lunes a Domingo, 4=Otra jornada semanal
        otra_jornada_semanal        : String(256);
        realiza_horas_extras        : Boolean;
        realiza_turnos_rotativos    : Boolean;
        tipo_turnos_rotativos       : String(256); 
        solo_turno_nocturno         : Boolean;
        horario_entrada             : Time;
        horario_salida              : Time;
        ttj_en_minutos              : Integer;
        horas_extras_jornada        : Decimal;
        horas_extras_semanal        : Decimal;
        horas_extras_minutos        : Decimal;
        horas_extras_observaciones  : String(256);
        total_horas                 : Decimal;
        tiene_pausas_oficiales      : Boolean;
        total_pausas_oficiales      : Decimal; 
        tiene_pausas_no_oficiales   : Boolean;
        total_pausas_no_oficiales   : Decimal; 
        tiene_pausas_para_comer     : Boolean;
        total_pausas_para_comer     : Decimal; 
        pausas                      : Composition of many pausas on pausas.adt_macromicro = $self; //
        tiene_rotacion_pdt          : Boolean; 
        rotacion_pdt                : Composition of many rotacion_pdt on rotacion_pdt.adt_macromicro = $self; //
        realiza_actividades_ep      : Boolean;
        descripcion_actividades_ep  : String(256);
        periodo_no_exposicion       : Composition of many periodo_no_exposicion on periodo_no_exposicion.adt_macromicro = $self; //
        tiene_tiempo_descanso       : Boolean;
        tiempo_de_descanso          : Composition of many tiempo_de_descanso on tiempo_de_descanso.adt_macromicro = $self; //REVISAR!! definicion dudosa
        preparacion_ingreso_salida  : Boolean;
        total_tiempo_preparacion    : Decimal;
}

entity pausas {
    key ID                      : UUID;
        adt_macromicro          : Association to adt_macromicro;
        tipo                    : String(32); //pausas oficiales - pausas no oficiales - pausas para comer
        cantidad                : Integer;
        duracion                : Decimal;
}

entity rotacion_pdt { //rotacion puesto de trabajo
    key ID                      : UUID;
        adt_macromicro          : Association to adt_macromicro;
        // tiene                   : Boolean;   
        tipo                    : String(1); // 1=Diario, 2=Semanal, 3=Mensual, 4=Otro
        otra                    : String(256);
}

entity periodo_no_exposicion { 
    key ID                       : UUID;
        adt_macromicro           : Association to adt_macromicro;
        tipo_no_exposicion       : String(1); // Tipo no exposicion: 1=Vacaciones, 2=Licencia Médica, 3=Permiso, 4=Trabajo con otras exigencias, 5=Otros
        otro_motivo              : String(256);
        cantidad_periodo_dias    : Integer;
        cantidad_periodo_semanas : Integer;
        cantidad_periodo_meses   : Integer;
        descripcion              : String(256);
}

entity tiempo_de_descanso { 
    key ID                       : UUID;
        adt_macromicro           : Association to adt_macromicro;
        duracion                 : Decimal;
}

entity tareas { 
    key ID                       : UUID;
        formulario               : Association to formulario;
        codigo_tarea             : String(32);//todo Cambiado largo a 32
        nombre_tarea             : String(256);
        tiempo_tarea_minutos     : Decimal;
        tiempo_tarea_dias        : Decimal;
        uso_segmento_afectado    : Boolean;
}

entity periodicidad {
    key ID                        : UUID;
        formulario                : Association to formulario;
        tiene_distribucion_diaria : Boolean;//Por defecto true para Microlabor
        //tareas                  : Association to many tareas_macro_micro on tareas.periodicidad = $self;// todo Eliminado(ahora esta tabla solo depende de formulario)
        distribucion              : Composition of many distribucion on distribucion.periodicidad = $self;//todo Nuevo(Revisar)
        observaciones             : String(256);
}
entity distribucion { //Nuevo(Revisar)
    key ID                         : UUID;
        //formulario                 : Association to formulario;
        periodicidad               : Association to periodicidad;
        codigo_tarea_o_pausa       : String(32); //para distribucion diaria y semanal
        tiempo_en_minutos          : Decimal; //para distribucion diaria
        numero_semana_del_mes      : String(1); //para distribucion semanal
        dia_de_la_semana           : String(1); //para distribucion semanal
}

/*entity tareas_macro_micro { //agregar 
    key ID                         : UUID;
        formulario                 : Association to formulario;
        periodicidad               : Association to periodicidad;
        codigo_tarea_o_pausa       : String(32); //para distribucion diaria y semanal
        tiempo_en_minutos          : Decimal; //para distribucion diaria
        numero_semana_del_mes      : String(1); //para distribucion semanal
        dia_de_la_semana           : String(1); //para distribucion semanal
        operaciones                : Composition of many operaciones_por_tarea on operaciones.tarea = $self;
        observaciones_tarea        : String(256); //revisar
        tiempo_del_ciclo           : Composition of one tiempo_del_ciclo on tiempo_del_ciclo.tarea = $self;
        total_ciclos_y_exposicion  : Composition of one total_ciclos_y_exposicion on total_ciclos_y_exposicion.tarea = $self; 
        factores_de_riesgo         : Composition of one tabla_factores_de_riesgo on factores_de_riesgo.tarea = $self;
        set_fotografico            : Composition of many set_fotografico on set_fotografico.tarea = $self;
}*/

entity tareas_macro_micro { //todo Cambiado bastante(Revisar)
    key ID                         : UUID;
        formulario                 : Association to formulario;
        codigo_tarea               : String(32);// todo campo nuevo
        nombre_tarea               : String(256);// todo campo nuevo
        tiempo_total_tarea         : Decimal; //todo campo nuevo, solo aparece en Microlabor, pero se pide en ambos .xlsx
        tiempo_total_tarea_dias    : Decimal null; 
        periodicidad               : String(1); //todo campo nuevo Solo Macrolabor - 1. Diaria, 2. Semanal, 2. Semanal
        operaciones                : Composition of many operaciones_por_tarea on operaciones.tarea = $self;
        observaciones              : String(256); //Solo Macrolabor
        tiempo_del_ciclo           : Composition of one tiempo_del_ciclo on tiempo_del_ciclo.tarea = $self;
        total_ciclos_y_exposicion  : Composition of one total_ciclos_y_exposicion on total_ciclos_y_exposicion.tarea = $self; //Solo Microlabor 
        factores_de_riesgo         : Composition of many tabla_factores_de_riesgo on factores_de_riesgo.tarea = $self;
        otros_factores_relevantes  : Composition of many otros_factores_relevantes on otros_factores_relevantes.tarea = $self; //todo Faltaba esta relación
        set_fotografico            : Composition of many set_fotografico on set_fotografico.tarea = $self;
        observaciones_factores_riesgos  : String(256);  //Cambio reunión 12/07/2022 "Comentarios en relación a postura y/o movimientos combinados" se cambia a nivel general de los Factores de Riesgo
}

entity operaciones_por_tarea {
    key ID                          : UUID;
        tarea                       : Association to tareas_macro_micro;
        codigo_operacion            : String(16);
        nombre_operacion            : String(256);//todo Cambiado largo
        tiempo_operaciones_minutos  : Decimal;
        tiempo_operaciones_dias     : Decimal;//Solo Macrolabor
        postura_minutos             : Decimal;//Solo Microlabor
        fuerza_minutos              : Decimal;//Solo Microlabor
        veces_por_jornada           : Decimal;//Solo Macrolabor, todo cambiado a tipo Decimal
        veces_por_semana            : Decimal;//Solo Macrolabor, todo cambiado a tipo Decimal
        postura                     : Boolean;//Solo Macrolabor
        repetitividad_latko         : String(1);//Solo Macrolabor
        fuerza                      : Boolean;//Solo Macrolabor
}


entity tiempo_del_ciclo {
    key ID                              : UUID;
        tarea                           : Association to tareas_macro_micro;
        total_ciclo_operaciones_minutos : Decimal; //Macrolabor y Microlabor,  en Macrolabor se llama -> Tiempo_total_tarea_minutos
        total_ciclo_operaciones_dias    : Decimal; //Solo Macrolabor ->Tiempo_total_tarea_dias
        total_ciclo_postura             : Decimal; //Solo Microlabor
        total_ciclo_fuerza              : Decimal; //Solo Microlabor
}

entity total_ciclos_y_exposicion {
    key ID                                     : UUID;
        tarea                                  : Association to tareas_macro_micro;
        // tipo_exposicion                        : String(1); //tipo: 1=tarea, 2=postura, 3=fuerza 
        // Nº de ciclos de la tarea
        tarea_nro_ciclos_tarea                 : Decimal;
        tarea_tiempo_total_tarea               : Decimal; 
        tarea_tiempo_total_tarea_dias          : Decimal null; 
        tarea_tiempo_del_ciclo                 : Decimal; 
        // Tiempo total exposicion riesgo postura
        postura_tiempo_total_exposicion_riesgo : Decimal;
        postura_nro_ciclos_tarea               : Decimal;
        postura_tiempo_del_ciclo               : Decimal;
        // Tiempo total exposicion riesgo fuerza
        fuerza_tiempo_total_exposicion_riesgo  : Decimal;
        fuerza_nro_ciclos_tarea                : Decimal;
        fuerza_tiempo_del_ciclo                : Decimal;
}

entity tabla_factores_de_riesgo {
    key ID                          : UUID;
        tarea                       : Association to tareas_macro_micro;
        factor_postural             : String(2); // Factor postural:1=Abducción, 2=Flexión, 3=Rotación Int/Ext., 4=Extensión demuñeca, 5=Supinación, 6=Flexión de muñeca, 7=Pronación, 8=Desviación cubital de muñeca, 9=Desviación radial de muñeca, 10=Flexión y extensión de dedos (MTF/IFP/IDF), 11=Flexo extensión de muñeca, 12=Golpe o presión con talón de la mano, 13=Pinza terminolateral con cubitalización de muñeca, 14=Extensión de pulgar con o sin resistencia, 15=Pinza de elementos, 16=Compresión sobre pliegue palmar distal asociado a flexión de uno o más dedos, 17=Compresión sobre la base del pulgar
        amplitud                    : String(256);
        codigo_operacion            : String(256); //Cambio reunión 12/07/2022 codigo_operacion separados por comas
        estatico_mayor_4s           : Boolean;
        repetitividad               : Decimal;//Solo Microlabor "Repetitividad (movimientos por minuto)"
        fuerza_borg                 : String(2); // Fuerza borg: Fuerza Borg: 1= 0 Ausente, 2= 0.5 Extremadamente ligero, 3= 1 Muy ligero, 4= 2 Ligero, 5= 3 Moderado, 6= 4 Moderado +, 7= 5 Fuerte, 8= 6 Fuerte +, 9= 7 Muy fuerte, 10= 8 Muy fuerte ++, 11= 9 Muy fuerte +++, 12= 10 Extremadamente Fuerte (Máximo)
        repetitividad_latko         : String(1); //todo campo faltante Solo Macrolabor  Repetitividad (Latko 0 - 10) : 1= 0 Manos detenidas la mayor parte del tiempo. 2= 2 Pausas frecuentes o movimientos muy lentos. 3= 4 Movimientos o esfuerzos lentos y constantes: pausas breves y frecuentes.4= 6 Movimientos o esfuerzo constantes; pausas infrecuentes. 5= 8 Movimientos constantes rápidos; sin pausas regulares. 6= 10 Movimientos constantes rápidos / dificultad de mantener o continuar esfuerzos
        /*factores_asociados          : array of {15/08/2022 Se cambia a tabla nueva
            factor_asociado         : String(2); // Tipo factor asociado: 1=Agarre de elementos, 2=Pinza de elementos, 3=Con manejo de carga, 4=Con aplicación de fuerza, 5=Asociada a impacto, 6=Agarre con fuerza, 7=Levantar, alcanzar con o sin manejo de carga, 8=Trabajo con manos encima de la cabeza, 9=Trabajo con codos por encima de los hombros, 10=Levantar carga por encima de la cabeza, 11=Uso de joystick o similar, asociado a desviación cubital de la muñeca, 12=Apertura de herramienta (tijeras) u otros similar
            presente                : Boolean;    
            kilos_herramienta       : Decimal;  //Debe enviarse cuando el factor_asociado sea = 1, 2, 10 y 12
        };*/
        factores_asociados  : Composition of many factores_asociados on factores_asociados.factor_riesgo = $self; //15/08/2022 Tabla nueva
        //observaciones               : String(256); //Cambio reunión 12/07/2022 "Comentarios en relación a postura y/o movimientos combinados" se cambia a nivel general de los Factores de Riesgo 
}

entity factores_asociados {
    key ID          : UUID;
        factor_riesgo       : Association to tabla_factores_de_riesgo;
        factor_asociado         : String(2); // Tipo factor asociado: 1=Agarre de elementos, 2=Pinza de elementos, 3=Con manejo de carga, 4=Con aplicación de fuerza, 5=Asociada a impacto, 6=Agarre con fuerza, 7=Levantar, alcanzar con o sin manejo de carga, 8=Trabajo con manos encima de la cabeza, 9=Trabajo con codos por encima de los hombros, 10=Levantar carga por encima de la cabeza, 11=Uso de joystick o similar, asociado a desviación cubital de la muñeca, 12=Apertura de herramienta (tijeras) u otros similar
        presente                : Boolean;    
        kilos_herramienta       : Decimal;  //Debe enviarse cuando el factor_asociado sea = 1, 2, 10 y 12 
}

entity set_fotografico {
    key ID          : UUID;
        tarea       : Association to tareas_macro_micro;
        iddms       : String(50); //id en Document Management
        descripcion : String(300);  
        nombre      : String(260);//nuevo: 22/8/2022;
        indice      : Integer; //nuevo: 06/10/2022; Para mantener el orden al guardar/cargar en la vista
}

entity otros_factores_relevantes {
    key ID                             : UUID;
        tarea                          : Association to tareas_macro_micro;
        tiene_exposicion_a_vibraciones : Boolean; 
        exposicion_a_vibraciones       : Composition of one exposicion_a_vibraciones on exposicion_a_vibraciones.otros_factores_relevantes = $self; //todo habilitado y cambiado a Composition of one
        trabajo_amb_frios              : String(1); // Trabajo en ambientes frios: 1=Si, 2=No, 3=No corresponde
        movimientos_bruscos_brazos     : String(1); // Movimientos bruscos de los brazos: 1=Si, 2=No, 3=No corresponde
        movimientos_bruscos_manos      : String(1); // Movimientos bruscos de los manos: 1=Si, 2=No, 3=No corresponde
        uso_guantes_inadecuados        : String(1); // Uso de guantes inadecuado: 1=Si, 2=No, 3=No corresponde
        uso_de_mano_para_golpes        : String(1); // Uso de mano para golpes: 1=Si, 2=No, 3=No corresponde
        detalles_otros                 : String(256);
        observaciones                  : String(256);
        agarre_roma                    : Boolean;
        agarre_dura                    : Boolean;
        agarre_cantos                  : Boolean;
        agarre_blanda                  : Boolean;
}

entity exposicion_a_vibraciones {
    key ID                             : UUID;
        otros_factores_relevantes      : Association to otros_factores_relevantes;
        maquina_o_herramienta          : String(3); // tipo: 76 opciones disponibles, todo Revisar: "76. Otras, Otras máquinas (Debe enviar descripción)"
        otros                          : String(256); //todo Campo nuevo, Debe enviarse cuando maquina_o_herramienta sea = 76 Elemento complejo compuesto por campo describir
        marca                          : String(64);
        modelo                         : String(64);
        exposicion_media               : Decimal;
        horas_de_exposicion            : Decimal;
        ds_594                         : Boolean;
        periodo_exposicion_meses       : Decimal;
        periodo_exposicion_anios       : Decimal;
}



/* entity ejecucion_del_estudio {
    key ID                      : UUID;
    formulario                  : Association to formulario;
    apellido_paterno            : String(64);
    apellido_materno            : String(64);
    nombres                     : String(64);
    rut                         : String(64);
    email                       : String(64);
    profesion                   : String(64);
    otra_profesion              : String(64);
}*/