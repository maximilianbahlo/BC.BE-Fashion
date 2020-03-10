table 5407721 "EDI Partner IN ORDER Types"
{
    // 05.04.2016 : erstellt (aus Huber teilweise übernommen)


    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "EDI Partner".Code;
        }
        field(2; "Order Type IN ORDERS"; Code[10])
        {
            Caption = 'Order Type IN ORDERS';
            NotBlank = true;
        }
        field(3; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(4; "Transfer Customer"; Boolean)
        {
            Caption = 'Transfer Customer';
        }
        field(5; "Preorder Order Type (variable)"; Code[10])
        {
            Caption = 'Preorder Order Type (variable)';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(6; "Preorder Date Calculation"; DateFormula)
        {
            Caption = 'Preorder Date Calculation';
        }
        field(11; "No Sales Order Relase"; Boolean)
        {
            Caption = 'No Sales Order Relase';
        }
    }

    keys
    {
        key(Key1; "EDI Partner Code", "Order Type IN ORDERS")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

