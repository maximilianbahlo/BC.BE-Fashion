/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5407532 "BET FN Physical Invt D Arch"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Phys. Inventory Date Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Physical Invt D Arch";

    layout
    {
        area(content)
        {
            repeater(Control5079212)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Region Code"; Rec."Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Region Code.';
                }
                field("Phys. Inventory Date"; Rec."Phys. Inventory Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Date.';
                }
                field("Phys. Inventory Date Precision"; Rec."Phys. Inventory Date Precision")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Date Precision.';
                }
                field("Phys. Inventory Type"; Rec."Phys. Inventory Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Type.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Expected Qty."; Rec."Expected Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Qty.';
                }
                field("Qty. Actual"; Rec."Qty. Actual")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Actual.';
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Journal Template Name.';
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Journal Batch Name.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Phys. Inventory Posted"; Rec."Phys. Inventory Posted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Phys. Inventory Posted.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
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
        exit(Rec.FindFirstAllowedRec(Which));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(Rec.FindNextAllowedRec(Steps));
    end;

    trigger OnOpenPage()
    begin
        Rec.ErrorIfUserIsNotWhseEmployee();
    end;
}

