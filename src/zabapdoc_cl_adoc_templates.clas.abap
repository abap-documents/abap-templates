CLASS zabapdoc_cl_adoc_templates DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_template,
             id TYPE string, company TYPE string, language TYPE string, format TYPE string,
             version TYPE i, approved TYPE abap_bool, valid_from TYPE d, valid_to TYPE d,
             source TYPE string, parent TYPE string,
           END OF ty_template,
           ty_catalog TYPE STANDARD TABLE OF ty_template WITH DEFAULT KEY,
           BEGIN OF ty_field, name TYPE string, content TYPE string, END OF ty_field,
           ty_fields TYPE STANDARD TABLE OF ty_field WITH DEFAULT KEY,
           BEGIN OF ty_result, content TYPE string, error TYPE string, END OF ty_result.
    "! Best approved template for an ID and a format that is valid on the date.
    "! The requested language wins over EN, then the company over an empty company, then the highest version.
    "! Languages match in any case. An empty valid_to has no end. No match returns an initial template.
    CLASS-METHODS resolve
      IMPORTING catalog       TYPE ty_catalog
                id            TYPE string
                company       TYPE string
                language      TYPE string
                format        TYPE string
                valid_on      TYPE d
      RETURNING VALUE(result) TYPE ty_template.
    "! Replaces every {{name}} by the content of the field, literally and once.
    "! The names are case-sensitive, blanks before the }} are ignored. The content is empty if error is filled:
    "! UNCLOSED for a {{ without }}, MISSING and the name for an unknown or empty name.
    CLASS-METHODS bind
      IMPORTING source        TYPE string
                fields        TYPE ty_fields
      RETURNING VALUE(result) TYPE ty_result.
ENDCLASS.

CLASS zabapdoc_cl_adoc_templates IMPLEMENTATION.
  METHOD resolve.
    DATA best TYPE i.
    DATA score TYPE i.
    score = 0.
    DATA wanted TYPE string.
    wanted = to_upper( language ).
    DATA row LIKE LINE OF catalog.
    LOOP AT catalog INTO row WHERE id = id AND format = format AND approved = abap_true.
      CHECK row-valid_from <= valid_on AND ( row-valid_to IS INITIAL OR row-valid_to >= valid_on ).
      CHECK row-company IS INITIAL OR row-company = company.
      " a language in any case, as in abap-textblocks
      DATA row_language TYPE string.
      row_language = to_upper( row-language ).
      CHECK row_language = wanted OR row_language = `EN`.
      score = 1.
      IF row_language = wanted.
        score = score + 2.
      ENDIF.
      IF row-company = company.
        score = score + 1.
      ENDIF.
      IF score > best OR ( score = best AND row-version > result-version ).
        best = score.
        result = row.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD bind.
    DATA rest LIKE source.
    rest = source.
    WHILE rest CS '{{'.
      " not SPLIT: into single fields it can drop the blanks before a {{ and at the end
      DATA prefix TYPE string.
      prefix = substring_before( val = rest
                                       sub = '{{' ).
      DATA tail TYPE string.
      tail = substring_after( val = rest
                                    sub = '{{' ).
      IF tail NS '}}'.
        result-error = 'UNCLOSED'.
        CLEAR result-content.
        RETURN.
      ENDIF.
      DATA token TYPE string.
      token = shift_right( val = substring_before( val = tail
                                                         sub = '}}' )
                                 sub = ` ` ).
      rest = substring_after( val = tail
                              sub = '}}' ).
      DATA field TYPE zabapdoc_cl_adoc_templates=>ty_field.
      READ TABLE fields INTO field WITH KEY name = token.
      IF sy-subrc <> 0 OR token IS INITIAL.
        result-error = |MISSING { token }|.
        CLEAR result-content.
        RETURN.
      ENDIF.
      result-content = result-content && prefix && field-content.
    ENDWHILE.
    result-content = result-content && rest.
  ENDMETHOD.
ENDCLASS.
