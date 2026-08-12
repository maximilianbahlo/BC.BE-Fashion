page 5581083 "BET FN Whse. Receipt Packages"
{
    AccessByPermission = tabledata "BET FN Package Preacqu. Header" = R;
    ApplicationArea = All;
    Caption = 'Whse. Receipt Packages';
    PageType = List;
    SourceTable = "BET FN Whse. Receipt P. Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "BET FN Whse. Receipt Package";
    Extensible = true;
    Permissions = tabledata "BET FN Whse. Receipt P. Header" = r,
        tabledata "User Setup" = r;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                }
                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Transfer)
            {
                Caption = 'Transfer';
                ToolTip = 'The selected packages will be transfered into the whse. receipt freight list.';
                Image = SelectLineToApply;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SelectionMode;
                trigger OnAction()
                begin
                    SetSelected();
                end;
            }
        }
    }

    var
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        Selected: Boolean;
        SelectionMode: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId());
        if UserSetup."BET FN Vendor No." <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Vendor No.", UserSetup."BET FN Vendor No.");
            Rec.FilterGroup(0);
        end;
    end;

    procedure SetSelectionMode(SelectionMode2: Boolean)
    begin
        SelectionMode := SelectionMode2;
    end;

    local procedure SetSelected()
    begin
        CurrPage.SetSelectionFilter(BETFNWhseReceiptPHeader);
        Selected := true;
        CurrPage.Close();
    end;

    procedure GetSelected(var BETFNWhseReceiptPHeader2: Record "BET FN Whse. Receipt P. Header"; var Selected2: Boolean)
    begin
        BETFNWhseReceiptPHeader2.Reset();
        BETFNWhseReceiptPHeader2.Copy(BETFNWhseReceiptPHeader);
        Selected2 := Selected;
    end;
}
