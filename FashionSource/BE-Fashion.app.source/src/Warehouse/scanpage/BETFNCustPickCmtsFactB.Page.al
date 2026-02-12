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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the Date.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field("Picking Document"; Rec."BET FN Picking Document")
                {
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

    /// <summary>
    /// SetCustomerFilter.
    /// </summary>
    /// <param name="CustomerNo_P">Code[20].</param>
    procedure SetCustomerFilter(CustomerNo_P: Code[20])
    begin
        Rec.SetRange("Table Name", Rec."Table Name"::Customer);
        Rec.SetRange("No.", CustomerNo_P);
        if CustomerNo_P = '' then
            Rec.SetRange("No.", 'XXX');
        CurrPage.Update(false);
    end;

    procedure SetCompany(Company: Text[30])
    begin
        Rec.ChangeCompany(Company);
    end;
}

