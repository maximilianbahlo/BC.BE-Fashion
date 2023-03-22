page 5581083 "BET FN Whse. Receipt Packages"
{
    ApplicationArea = All;
    Caption = 'Whse. Receipt Packages';
    PageType = List;
    SourceTable = "BET FN Whse. Receipt P. Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "BET FN Whse. Receipt Package";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the document.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the no. of the vendor that created the packages.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the vendor that created the packages.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity of items in the package.';
                }
                field("Package Preacquisition No."; Rec."Package Preacquisition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the package preacquisition document from which the package was created.';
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
                ApplicationArea = All;
                Image = SelectLineToApply;
                Promoted = true;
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
        SelectionMode: Boolean;
        Selected: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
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
