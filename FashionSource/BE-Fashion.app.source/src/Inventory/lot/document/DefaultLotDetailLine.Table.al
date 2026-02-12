namespace BeTerna.Fashion.Inventory.Lot.Document;

table 5232560 "Default Lot Detail Line"
{
    Caption = 'Lines';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Sizes Assigned" = r;

    fields
    {
        field(1; "Default Lot No."; Code[20])
        {
            Caption = 'Default Lot Code';
            ToolTip = 'Specifies the default lot code.';
            TableRelation = "Default Lot Header";
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run';
            ToolTip = 'Specifies the size run.';
            TableRelation = "BET FN Size Runs Total";
        }
        field(3; Size; Code[10])
        {
            Caption = 'Size';
            ToolTip = 'Specifies the size.';
            //TableRelation = "BET FN Sizes Assigned" where("Size Run" = field("Size Run"));

            trigger OnValidate()
            var
                BETFNSizesAssigned: Record "BET FN Sizes Assigned";
            begin
                if BETFNSizesAssigned.Get(Rec."Size Run", Rec.Size) then
                    Rec."Size Sequence" := BETFNSizesAssigned.Sequence
                else
                    Rec."Size Sequence" := 0;
            end;
        }
        field(4; "Size Sequence"; Integer)
        {
            Caption = 'Size Sequence';
            ToolTip = 'Specifies the sequence of the size.';
        }
        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity for the size.';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            BlankZero = true;
        }
    }
    keys
    {
        key(Key1; "Default Lot No.", "Size Run", Size)
        {
            Clustered = true;
        }
        key(Key2; "Size Run", "Size Sequence", Size)
        {
        }

    }
}
