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
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Picking Document"; "BET FN Picking Document")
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
        SetUpNewLine();
    end;

    trigger OnOpenPage()
    begin
        SetRange("BET FN Picking Document", true);
    end;

    [Scope('OnPrem')]
    procedure SetCustomerFilter(CustomerNo_P: Code[20])
    begin
        SetRange("Table Name", "Table Name"::Customer);
        SetRange("No.", CustomerNo_P);
        if CustomerNo_P = '' then
            SetRange("No.", 'XXX');
        CurrPage.Update(false);
    end;
}

