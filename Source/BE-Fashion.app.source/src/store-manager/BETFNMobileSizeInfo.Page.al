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

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Caption = 'Size Run Code';
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                }
                field("Size Code"; Rec."Size Code")
                {
                    Caption = 'Size Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size Code field.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Caption = 'Unit Price';
                    ToolTip = 'Specifies the value of the Unit Price field.';
                }
                field("Inventory"; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Caption = 'Inventory';
                    ToolTip = 'Specifies the value of the Inventory field.';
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