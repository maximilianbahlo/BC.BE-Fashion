/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407721 "BET FN EDI Partner IN Ord Typ"
{
    DataClassification = CustomerContent;
    // 05.04.2016 : erstellt (aus Huber teilweise übernommen)
    LookupPageId = "BET FN EDI Partner IN Ords Typ";
    DrillDownPageId = "BET FN EDI Partner IN Ords Typ";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "EDI Partner Code"; Code[10])
        {
            Caption = 'EDI Partner Code';
            NotBlank = true;
            TableRelation = "BET FN EDI Partner".Code;
            ToolTip = 'Specifies the EDI Partner Code.';
        }
        field(2; "Order Type IN ORDERS"; Code[10])
        {
            Caption = 'Order Type IN ORDERS';
            NotBlank = true;
            ToolTip = 'Specifies the Order Type for IN ORDER-documents.';
        }
        field(3; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Order Type (variable).';
        }
        field(4; "Transfer Customer"; Boolean)
        {
            Caption = 'Transfer Customer';
            ToolTip = 'Specifies if Customer is a Transfer Customer.';
            ObsoleteState = Pending;
            ObsoleteReason = '#48036 Pending removal - replaced by field "Transf./ Shadow Loc. Customer" (will be removed in version 30.2)';
            ObsoleteTag = '28.2';
        }
        field(5; "Preorder Order Type (variable)"; Code[10])
        {
            Caption = 'Preorder Order Type (variable)';
            TableRelation = "BET FN Order Type".Code where(Type = const(Sale));
            ToolTip = 'Specifies the Preorder Order Type (variable).';
        }
        field(6; "Preorder Date Calculation"; DateFormula)
        {
            Caption = 'Preorder Date Calculation';
            ToolTip = 'Specifies the Preorder Date Calculation Formula.';
        }
        field(11; "No Sales Order Relase"; Boolean)
        {
            Caption = 'No Sales Order Relase';
            ToolTip = 'Specifies if Sales Orders will be released.';
        }
        field(12; "Transf./ Shadow Loc. Customer"; Boolean)
        {
            Caption = 'Transf./ Shadow Loc. Customer';
            ToolTip = 'Specifies whether the customers transfer/shadow location attribute should be carried over to the Order or not.';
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