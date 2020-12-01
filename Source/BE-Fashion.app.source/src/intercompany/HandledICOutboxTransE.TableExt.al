/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
tableextension 5079206 "Handled IC Outbox Trans. E." extends "Handled IC Outbox Trans."
{
    fields
    {
        field(5232600; "Delete Sales Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Sales Order No.';
            Description = 'FN IC';
        }
        field(5232601; "Undo Return Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Undo Return Shipment No.';
            Description = 'FN IC';
        }
        field(5232602; Park; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Park';
            Description = 'FN IC';
        }
        field(5232603; "Delete Purch. Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Delete Purch. Order No.';
            Description = 'FN IC';
        }
    }
}
