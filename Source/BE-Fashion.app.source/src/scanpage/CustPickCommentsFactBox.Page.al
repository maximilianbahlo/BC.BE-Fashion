page 5407518 "Cust. Pick Comments FactBox"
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
                }
                field(Comment; Comment)
                {
                }
                field("Picking Document"; "Picking Document")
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
        SetUpNewLine();
    end;

    trigger OnOpenPage()
    begin
        SetRange("Picking Document", true);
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

