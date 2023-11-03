/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407721 "BET FN EDI Partner IN Ord Typ"
{
    DataClassification = CustomerContent;
    // 05.04.2016 : erstellt (aus Huber teilweise übernommen)


    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner".Code;
        }
        field(2; "Order Type IN ORDERS"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type IN ORDERS';
            NotBlank = true;
        }
        field(3; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(4; "Transfer Customer"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer Customer';
        }
        field(5; "Preorder Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Preorder Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
        }
        field(6; "Preorder Date Calculation"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Preorder Date Calculation';
        }
        field(11; "No Sales Order Relase"; Boolean)
        {
            DataClassification = CustomerContent;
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