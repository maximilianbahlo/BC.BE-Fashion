/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
page 5407532 "BET FN Physical Invt D Arch"
{
    AccessByPermission = tabledata "Phys. Invt. Order Header" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Phys. Inventory Date Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Physical Invt D Arch";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079212)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Region Code"; Rec."Region Code")
                {
                }
                field("Phys. Inventory Date"; Rec."Phys. Inventory Date")
                {
                }
                field("Phys. Inventory Date Precision"; Rec."Phys. Inventory Date Precision")
                {
                }
                field("Phys. Inventory Type"; Rec."Phys. Inventory Type")
                {
                }
                field(Brand; Rec.Brand)
                {
                }
                field("Expected Qty."; Rec."Expected Qty.")
                {
                }
                field("Qty. Actual"; Rec."Qty. Actual")
                {
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Phys. Inventory Posted"; Rec."Phys. Inventory Posted")
                {
                }
                field("Posted Document No."; Rec."Posted Document No.")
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
        exit(Rec.FindFirstAllowedRec(CopyStr(Which, 1, 1024)));
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        exit(Rec.FindNextAllowedRec(Steps));
    end;

    trigger OnOpenPage()
    begin

    end;
}

