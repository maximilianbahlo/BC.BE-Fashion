/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5407533 "BET FN Inventory Control"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Inventory Control';
    PageType = Worksheet;
    SourceTable = "BET FN Inventory Control";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Loc. Code"; PhysInventoryManagement_GT."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Caption = 'Location Code';
                    Editable = false;
                }
                field("Phys. Invt. Date"; PhysInventoryManagement_GT."Phys. Inventory Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Physical Inventory Date.';
                    Caption = 'Phys. Inventory Date';
                    Editable = false;
                }
                field("Phys. Invt. Date Precision"; Format(PhysInventoryManagement_GT."Phys. Inventory Date Precision"))
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Precision for Physical Inventory.';
                    Caption = 'Phys. Inv. Date Precision';
                    Editable = false;
                }
                field("Phys. Invt. Type"; Format(PhysInventoryManagement_GT."Phys. Inventory Type"))
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Physical Inventory Type.';
                    Caption = 'Phys. Inv. Type';
                    Editable = false;
                }
            }
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Date"; Rec."Phys. Inventory Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Physical Inventory Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Date Precision"; Rec."Phys. Inventory Date Precision")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Precision for Physical Inventory.';
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Type"; Rec."Phys. Inventory Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Physical Inventory Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Shelf No."; Rec."Shelf No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shelf No.';
                    Editable = false;
                }
                field("Expect Qty."; Rec."Expect Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Actual Qty."; Rec."Actual Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field(Difference; Rec.Difference)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    var
        PhysInventoryManagement_GT: Record "BET FN Physical Inventory Mgt";

    [Scope('OnPrem')]
    procedure SetHeaderValues(PhysInventoryManagement_PT: Record "BET FN Physical Inventory Mgt")
    begin
        PhysInventoryManagement_GT := PhysInventoryManagement_PT;
    end;
}

