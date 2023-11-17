page 5581063 "BET FN Package Preacquisitions"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisitions';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "BET FN Package Preacquisition";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the document.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the number of the vendor that creates the packages.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Visible = false;
                    ToolTip = 'Specifies the name of the vendor that creates the packages.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the number of the item to pack.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Visible = false;
                    ToolTip = 'Specifies the number 2 of the item to pack.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the status of the document.';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies from which order items should be packaged.';
                }
            }
        }

        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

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
}
