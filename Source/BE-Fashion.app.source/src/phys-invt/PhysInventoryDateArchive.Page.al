page 5407532 "Phys. Inventory Date Archive"
{
    Caption = 'Phys. Inventory Date Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Phys. Inventory Date Archive";

    layout
    {
        area(content)
        {
            repeater(Control5079212)
            {
                ShowCaption = false;
                field("Location Code"; "Location Code")
                {
                }
                field("Region Code"; "Region Code")
                {
                }
                field("Phys. Inventory Date"; "Phys. Inventory Date")
                {
                }
                field("Phys. Inventory Date Precision"; "Phys. Inventory Date Precision")
                {
                }
                field("Phys. Inventory Type"; "Phys. Inventory Type")
                {
                }
                field(Brand; Brand)
                {
                }
                field("Expected Qty."; "Expected Qty.")
                {
                }
                field("Qty. Actual"; "Qty. Actual")
                {
                }
                field("Journal Template Name"; "Journal Template Name")
                {
                }
                field("Journal Batch Name"; "Journal Batch Name")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Phys. Inventory Posted"; "Phys. Inventory Posted")
                {
                }
                field("Posted Document No."; "Posted Document No.")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnFindRecord(Which: Text): Boolean
    begin
        exit(FindFirstAllowedRec(Which));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(FindNextAllowedRec(Steps));
    end;

    trigger OnOpenPage()
    begin
        ErrorIfUserIsNotWhseEmployee();
    end;
}

