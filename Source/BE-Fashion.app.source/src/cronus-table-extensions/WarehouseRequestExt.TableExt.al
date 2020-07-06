tableextension 5079202 "Warehouse Request Ext" extends "Warehouse Request"
{
    fields
    {
        field(5079200; "Source Document FN"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document FN';
            Description = 'Advice';
            Editable = false;
            OptionCaption = ',Advice';
            OptionMembers = ,"Advice";
        }
        field(5079294; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
    }
}
