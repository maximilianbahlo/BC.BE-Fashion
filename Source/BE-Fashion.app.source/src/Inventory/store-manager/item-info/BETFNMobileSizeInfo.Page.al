/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5232694 "BET FN Mobile Size Info"
{
    PageType = List;
    SourceTable = "BET FN Mobile Item Sizes";
    UsageCategory = None;
    Editable = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    Caption = 'Sizes';
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Caption = 'Size Run Code';
                }
                field("Size Code"; Rec."Size Code")
                {
                    Caption = 'Size Code';
                }
                field("Unit Price"; Rec."Unit price")
                {
                    Caption = 'Unit Price';
                }
                field(Inventory; Rec.Inventory)
                {
                    Caption = 'Inventory';
                    DecimalPlaces = 0 : 5;
                }
            }
        }
    }

    procedure SetTemporaryRecord(var BETFNMobileItemSizes: Record "BET FN Mobile Item Sizes" temporary)
    begin
        Rec.Copy(BETFNMobileItemSizes, true);
    end;
}