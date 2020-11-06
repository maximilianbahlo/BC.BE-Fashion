/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5407532 "Phys. Inventory Date Archive"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Region Code"; "Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Region Code.';
                }
                field("Phys. Inventory Date"; "Phys. Inventory Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Date.';
                }
                field("Phys. Inventory Date Precision"; "Phys. Inventory Date Precision")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Date Precision.';
                }
                field("Phys. Inventory Type"; "Phys. Inventory Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Type.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Expected Qty."; "Expected Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Qty.';
                }
                field("Qty. Actual"; "Qty. Actual")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Actual.';
                }
                field("Journal Template Name"; "Journal Template Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Journal Template Name.';
                }
                field("Journal Batch Name"; "Journal Batch Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Journal Batch Name.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Phys. Inventory Posted"; "Phys. Inventory Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Posted.';
                }
                field("Posted Document No."; "Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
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

