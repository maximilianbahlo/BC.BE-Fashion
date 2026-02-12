/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079202 "BET FN Warehouse Request Ext" extends "Warehouse Request"
{
    fields
    {
        field(5079294; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(5079200; "BET FN Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
    }
}
