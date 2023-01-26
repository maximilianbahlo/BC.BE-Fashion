page 5232655 "BET FN Item Request Archives"
{
    Caption = 'Item Request Archives';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    CardPageID = "BET FN Item Request Archive";
    SourceTable = "BET FN Item Request Head Arch";
    UsageCategory = History;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field(LocationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry''s location from where the items are requested.';
                    Visible = false;
                }
                field(SellToName; Rec."Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the customer.';
                    Visible = false;
                }
                field(OrderDate; Rec."Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry''s posting date.';
                }
                field(LastReceiptDate; Rec."Last Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last receipt date.';
                    Editable = false;
                    Importance = Additional;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                    StyleExpr = Style;
                }
                field("Archived By"; Rec."Archived By")
                {
                    ToolTip = 'Specifies the user ID of the person who archived this document.';
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    var
                        UserMgt: Codeunit "User Management";
                    begin
                        UserMgt.DisplayUserInformation(Rec."Archived By");
                    end;
                }
                field("Date Archived"; Rec."Date Archived")
                {
                    ToolTip = 'Specifies the date when the document was archived.';
                    ApplicationArea = All;
                }
                field("Time Archived"; Rec."Time Archived")
                {
                    ToolTip = 'Specifies what time the document was archived.';
                    ApplicationArea = All;
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the version number of the archived document.';
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            part(ItemRequestArchiveSubpage; "BET FN Item Req Arch Subpage")
            {
                Caption = 'Items';
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = field("No."),
                            "Version No." = field("Version No."),
                            "Doc. No. Occurrence" = field("Doc. No. Occurrence");
            }
            systempart(Control73702; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control73701; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(MasterData)
            {
                Caption = 'Master Data';
                action(ContactCard)
                {
                    ApplicationArea = All;
                    ToolTip = 'View or edit the current contact.';
                    Caption = 'Contact';
                    Image = CustomerContact;
                    RunObject = Page "Contact Card";
                    RunPageLink = "No." = field("Contact No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Navigate', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(ContactCard_Promoted; ContactCard)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Action', Comment = 'Generated from the PromotedActionCategories property index 4.';
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        StatusOnFormat();
    end;

    var
        Style: Text;

    local procedure StatusOnFormat()
    begin
        Style := 'None';

        if Rec.Status = Rec.Status::Released then
            Style := 'Strong';

        if Rec.Status = Rec.Status::Open then
            Style := 'Attention';
    end;
}