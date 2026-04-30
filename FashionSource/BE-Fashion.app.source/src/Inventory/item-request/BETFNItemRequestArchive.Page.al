page 5232654 "BET FN Item Request Archive"
{
    Caption = 'Item Request Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Item Request Head Arch";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                }
                field(OrderDate; Rec."Order Date")
                {
                    Importance = Additional;
                }
                field(LastReceiptDate; Rec."Last Receipt Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(Status; Rec.Status)
                {
                    Importance = Promoted;
                    Style = "None";
                    StyleExpr = Style;
                }
                field(LineAmountLCY; Rec."Line Amount (LCY)")
                {
                    Importance = Promoted;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    Editable = false;
                    Style = Favorable;
                    StyleExpr = true;
                    Importance = Additional;
                }
                field("Contact informed"; Rec."Contact informed")
                {
                    Importance = Additional;
                }
                field(Canceled; Rec.Canceled)
                {
                    Importance = Additional;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Importance = Additional;
                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    Importance = Additional;
                }
                group(Contact)
                {
                    Caption = 'Customer';

                    field(IsNewCustomer; Rec."Is New Contact")
                    {
                        Importance = Additional;
                    }
                    field(ContactNo; Rec."Contact No.")
                    {
                        Importance = Promoted;
                    }
                    field(FirstName; Rec."First Name")
                    {
                        Visible = false;
                    }
                    field(Surname; Rec.Surname)
                    {
                        Visible = false;
                    }
                    field(Name; Rec.Name)
                    {
                        Importance = Promoted;
                        Style = StandardAccent;
                        StyleExpr = true;
                    }
                    field(MiddleName; Rec."Middle Name")
                    {
                        Importance = Additional;
                        Visible = false;
                    }
                    field(SellToName2; Rec."Name 2")
                    {
                        Importance = Additional;
                    }
                    field(SellToAddress; Rec.Address)
                    {
                        Importance = Promoted;
                    }
                    field(SellToAddress2; Rec."Address 2")
                    {
                        Importance = Additional;
                    }
                    field(SellToCounty; Rec.County)
                    {
                        Visible = false;
                        Importance = Additional;
                    }
                    field(SellToPostCode; Rec."Post Code")
                    {
                        Importance = Additional;
                    }
                    field(SellToCity; Rec.City)
                    {
                        Importance = Additional;
                    }
                    field(SellToCountryRegionCode; Rec."Country/Region Code")
                    {
                        Importance = Additional;
                    }
                    field(EMail; Rec."E-Mail")
                    {
                        Importance = Additional;
                    }
                    field(PhoneNo; Rec."Phone No.")
                    {
                        Importance = Additional;
                    }
                    field(JobTitle; Rec."Job Title")
                    {
                        Importance = Additional;
                    }
                }
            }
            part(ItemRequestLines; "BET FN Item Req Arch Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No."),
                            "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                            "Version No." = field("Version No.");
            }
            group(Archiving)
            {
                Caption = 'Archiving';
                field("Archived By"; Rec."Archived By")
                {
                }
                field("Date Archived"; Rec."Date Archived")
                {
                }
                field("Time Archived"; Rec."Time Archived")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control73713; Links)
            {
                Visible = false;
            }
            systempart(Control73712; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ContactCard)
            {
                ToolTip = 'View or edit the current contact.';
                Caption = 'Contact';
                Image = CustomerContact;
                RunObject = page "Contact Card";
                RunPageLink = "No." = field("Contact No.");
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

    trigger OnOpenPage()
    begin
        StatusOnFormat();
    end;

    var
        Style: Text;

    procedure StatusOnFormat()
    begin
        Style := Format(PageStyle::None);

        if Rec.Status = Rec.Status::Released then
            Style := Format(PageStyle::Strong);

        if Rec.Status = Rec.Status::Open then
            Style := Format(PageStyle::Attention);
    end;
}