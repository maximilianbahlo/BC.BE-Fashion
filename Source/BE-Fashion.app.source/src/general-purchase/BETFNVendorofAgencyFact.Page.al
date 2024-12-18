page 5407630 "BET FN Vendor of Agency Fact."
{
    ApplicationArea = All;
    Caption = 'Vendor of Agency or Factory';
    PageType = List;
    SourceTable = Vendor;
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Vendor Card";
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Search Name"; Rec."Search Name")
                {
                }
                field("Name 2"; Rec."Name 2")
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                }
                field("BET FN No Of Factories Assgd"; Rec."BET FN No Of Factories Assgd")
                {
                }
                field("BET FN No Of Agencies Assigned"; Rec."BET FN No Of Agencies Assigned")
                {
                }
                field("BET FN Vendor Type"; Rec."BET FN Vendor Type")
                {
                }
            }
        }
    }

}