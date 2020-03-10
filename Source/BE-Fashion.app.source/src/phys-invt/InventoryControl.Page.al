page 5407533 "Inventory Control"
{
    Caption = 'Inventory Control';
    PageType = Worksheet;
    SourceTable = "Inventory Control";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Loc. Code"; PhysInventoryManagement_GT."Location Code")
                {
                    Caption = 'Location Code';
                    Editable = false;
                }
                field("Phys. Invt. Date"; PhysInventoryManagement_GT."Phys. Inventory Date")
                {
                    Caption = 'Phys. Inventory Date';
                    Editable = false;
                }
                field("Phys. Invt. Date Precision"; Format(PhysInventoryManagement_GT."Phys. Inventory Date Precision"))
                {
                    Caption = 'Phys. Inv. Date Precision';
                    Editable = false;
                }
                field("Phys. Invt. Type"; Format(PhysInventoryManagement_GT."Phys. Inventory Type"))
                {
                    Caption = 'Phys. Inv. Type';
                    Editable = false;
                }
            }
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Date"; "Phys. Inventory Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Date Precision"; "Phys. Inventory Date Precision")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Phys. Inventory Type"; "Phys. Inventory Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shelf No."; "Shelf No.")
                {
                    Editable = false;
                }
                field("Expect Qty."; "Expect Qty.")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Actual Qty."; "Actual Qty.")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field(Difference; Difference)
                {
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
        PhysInventoryManagement_GT: Record "Phys. Inventory Management";

    [Scope('OnPrem')]
    procedure SetHeaderValues(PhysInventoryManagement_PT: Record "Phys. Inventory Management")
    begin
        PhysInventoryManagement_GT := PhysInventoryManagement_PT;
    end;
}

