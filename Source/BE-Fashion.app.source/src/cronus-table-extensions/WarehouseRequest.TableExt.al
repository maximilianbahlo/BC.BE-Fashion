tableextension 5079202 "Warehouse Request Ext" extends "Warehouse Request"
{
    fields
    {
        field(5079200; "Source Document FN"; Option)
        {
            Caption = 'Source Document FN';
            Description = 'Advice';
            Editable = false;
            OptionCaption = ',Advice';
            OptionMembers = ,"Advice";
        }
        field(5079294; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
    }
}
