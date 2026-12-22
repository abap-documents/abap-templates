CLASS ltcl_test DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS scenario FOR TESTING.
ENDCLASS.
CLASS ltcl_test IMPLEMENTATION.
  METHOD scenario.
    DATA t TYPE zabapdoc_cl_adoc_templates=>ty_catalog.
    DATA temp1 TYPE zabapdoc_cl_adoc_templates=>ty_catalog.
    CLEAR temp1.
    DATA temp2 LIKE LINE OF temp1.
    CLEAR temp2.
    temp2-id = `A`.
    temp2-format = `TXT`.
    temp2-language = `EN`.
    temp2-approved = abap_true.
    temp2-version = 4.
    INSERT temp2 INTO TABLE temp1.
    CLEAR temp2.
    temp2-id = `A`.
    temp2-format = `TXT`.
    temp2-language = `DE`.
    temp2-approved = abap_true.
    temp2-version = 2.
    INSERT temp2 INTO TABLE temp1.
    CLEAR temp2.
    temp2-id = `A`.
    temp2-format = `TXT`.
    temp2-language = `DE`.
    temp2-approved = abap_true.
    temp2-valid_to = '20200101'.
    temp2-version = 9.
    INSERT temp2 INTO TABLE temp1.
    t = temp1.
    DATA r TYPE zabapdoc_cl_adoc_templates=>ty_template.
    r = zabapdoc_cl_adoc_templates=>resolve( catalog = t id = `A` format = `TXT` language = `DE` company = `X` valid_on = '20260101' ).
    cl_abap_unit_assert=>assert_equals( act = r-version exp = 2 ).
    DATA temp3 TYPE zabapdoc_cl_adoc_templates=>ty_fields.
    CLEAR temp3.
    DATA temp4 LIKE LINE OF temp3.
    temp4-name = `A`.
    temp4-content = `x`.
    INSERT temp4 INTO TABLE temp3.
    temp4-name = `B`.
    temp4-content = `y`.
    INSERT temp4 INTO TABLE temp3.
    DATA b TYPE zabapdoc_cl_adoc_templates=>ty_result.
    b = zabapdoc_cl_adoc_templates=>bind( source = `{{A}}/{{B}}` fields = temp3 ).
    cl_abap_unit_assert=>assert_equals( act = b-content exp = `x/y` ).
    DATA temp5 TYPE zabapdoc_cl_adoc_templates=>ty_fields.
    CLEAR temp5.
    b = zabapdoc_cl_adoc_templates=>bind( source = `{{X}}` fields = temp5 ).
    cl_abap_unit_assert=>assert_not_initial( b-error ).
  ENDMETHOD.
ENDCLASS.
