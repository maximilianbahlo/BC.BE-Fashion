tableextension 5079227 "BET FN EDI Resource Ext" extends Resource
{
    fields
    {
        field(5079202; "BET FN EDI Charge Sign Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Charge Sign Code';
            TableRelation = "BET FN EDI Charge Sign";
            ToolTip = 'Specifies the EDI Charge Sign Code.';
        }
    }
}