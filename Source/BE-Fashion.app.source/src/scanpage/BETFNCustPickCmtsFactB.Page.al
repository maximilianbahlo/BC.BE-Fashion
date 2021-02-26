/// <summary>
/// [scanpage]
/// Modules: 
/// </summary>
page 5407518 "BET FN Cust Pick Cmts FactB"
{
    AutoSplitKey = true;
    Caption = 'Cust. Pick Comments';
    DataCaptionFields = "No.";
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Comment Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Picking Document"; Rec."BET FN Picking Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Document.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetUpNewLine();
    end;

    trigger OnOpenPage()
    begin
        Rec.SetRange("BET FN Picking Document", true);
    end;

    [Scope('OnPrem')]
    procedure SetCustomerFilter(CustomerNo_P: Code[20])
    begin
        Rec.SetRange("Table Name", Rec."Table Name"::Customer);
        Rec.SetRange("No.", CustomerNo_P);
        if CustomerNo_P = '' then
            Rec.SetRange("No.", 'XXX');
        CurrPage.Update(false);
    end;
}

