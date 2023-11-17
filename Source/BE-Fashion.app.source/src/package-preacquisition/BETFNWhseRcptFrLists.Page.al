page 5581079 "BET FN Whse. Rcpt. Fr. Lists"
{
    ApplicationArea = All;
    Caption = 'Warehouse Receipt Freight Lists';
    PageType = List;
    SourceTable = "BET FN Whse. Rcpt. Freight H.";
    UsageCategory = Lists;
    CardPageId = "BET FN Whse. Rcpt. Fr. List";
    Editable = false;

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
                    ToolTip = 'Specifies the no. of the vendor that sent the packages.';
                }

                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the name of the vendor that sent the packages.';
                }

                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the status of the document.';
                }

                field("Created Date"; Rec."Created Date")
                {
                    ToolTip = 'Specifies the date the document was created.';
                }

                field("Finished Date"; Rec."Finished Date")
                {
                    ToolTip = 'Specifies the date the document was finished.';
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
