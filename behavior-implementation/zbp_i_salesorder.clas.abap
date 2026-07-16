CLASS lhc_salesorder DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS: get_instance_authorizations FOR INSTANCE AUTHORIZATION
                FOR SalesOrder
                RESULT result,

             validateCustomer FOR VALIDATE ON SAVE
                IMPORTING keys FOR SalesOrder~validateCustomer,

             calculateNetAmount FOR DETERMINE ON SAVE
                IMPORTING keys FOR SalesOrder~calculateNetAmount,

             create_salesorder FOR MODIFY
                IMPORTING entities FOR CREATE SalesOrder.

ENDCLASS.

CLASS lhc_salesorder IMPLEMENTATION.

  METHOD get_instance_authorizations.
    " Simple example: allow all; extend with PFCG/role checks as needed
    result = VALUE #( FOR key IN keys
                       ( %tky              = key-%tky
                         %update           = if_abap_behv=>auth-allowed
                         %delete           = if_abap_behv=>auth-allowed ) ).
  ENDMETHOD.

  METHOD create_salesorder.
    " Custom number range assignment on create
    DATA: lv_number TYPE zsalesorderh-soid.

    LOOP AT entities INTO DATA(ls_entity).
      TRY.
          CALL FUNCTION 'NUMBER_GET_NEXT'
            EXPORTING
              nr_range_nr = '01'
              object      = 'ZSO_NR'
            IMPORTING
              number      = lv_number.
        CATCH cx_root.
          lv_number = '0000000001'.
      ENDTRY.

      MODIFY ENTITIES OF ZI_SalesOrder IN LOCAL MODE
        ENTITY SalesOrder
          UPDATE FIELDS ( SalesOrderNo OrderStatus )
          WITH VALUE #( ( %tky        = ls_entity-%tky
                           SalesOrderNo = lv_number
                           OrderStatus  = 'N' ) ). " N = New
    ENDLOOP.
  ENDMETHOD.

  METHOD validateCustomer.
    READ ENTITIES OF ZI_SalesOrder IN LOCAL MODE
      ENTITY SalesOrder
        FIELDS ( CustomerId )
        WITH CORRESPONDING #( keys )
      RESULT DATA(orders).

    LOOP AT orders INTO DATA(order).
      IF order-CustomerId IS INITIAL.
        APPEND VALUE #( %tky = order-%tky ) TO reported-SalesOrder.
        APPEND VALUE #( %tky        = order-%tky
                         %state_area = 'VALIDATE_CUSTOMER'
                         %msg        = NEW /iwbep/cx_mgw_busi_exception( ) )
               TO failed-SalesOrder.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD calculateNetAmount.
    READ ENTITIES OF ZI_SalesOrder IN LOCAL MODE
      ENTITY SalesOrder BY \_Item
        FIELDS ( Quantity Price )
        WITH CORRESPONDING #( keys )
      RESULT DATA(items).

    LOOP AT keys INTO DATA(ls_key).
      DATA(lv_total) = REDUCE decfloat34(
        INIT sum = 0
        FOR item IN items USING KEY entity WHERE ( SalesOrderId = ls_key-SalesOrderId )
        NEXT sum = sum + ( item-Quantity * item-Price ) ).

      MODIFY ENTITIES OF ZI_SalesOrder IN LOCAL MODE
        ENTITY SalesOrder
          UPDATE FIELDS ( NetAmount )
          WITH VALUE #( ( %tky = ls_key-%tky NetAmount = lv_total ) ).
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
