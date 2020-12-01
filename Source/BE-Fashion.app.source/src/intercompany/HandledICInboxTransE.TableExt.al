/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
tableextension 5079205 "Handled IC Inbox Trans. E." extends "Handled IC Inbox Trans."
{
    // Fashion Keys:  Whse. Receipt No.  => IC
    // Fashion IC

    // alte FN Keys:
    // key(Key2; "Whse. Receipt No.")
    // {
    // }

    fields
    {
        field(5232600; "Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error';
            Description = 'FN IC';
        }
        field(5232601; "Error Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Date';
            Description = 'FN IC';
        }
        field(5232602; "Error Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Time';
            Description = 'FN IC';
        }
        field(5232603; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Description = 'FN IC';
            TableRelation = "Warehouse Receipt Header";
        }
        field(5232604; "Delete Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Order No.';
            Description = 'FN IC';
        }
        field(5232605; "Undo Return Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Undo Return Shipment No.';
            Description = 'FN IC';
        }
        field(5232607; "Delete Purch. Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Purch. Order No.';
            Description = 'FN IC';
        }
    }
}
