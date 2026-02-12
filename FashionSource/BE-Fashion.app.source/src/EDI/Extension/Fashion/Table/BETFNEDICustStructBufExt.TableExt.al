tableextension 5079230 "BET FN EDI Cust StructBuf Ext" extends "BET FN Customer Structure Buf"
{

    fields
    {
        field(42; "EDI Partner Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Partner Code';
            TableRelation = "BET FN EDI Partner";
            ToolTip = 'Specifies the EDI Partner Code.';
        }
    }
}