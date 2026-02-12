page 5407630 "BET FN Vendor of Agency Fact."
{
    ApplicationArea = All;
    Caption = 'Vendor of Agency or Factory';
    PageType = List;
    SourceTable = Vendor;
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Vendor Card";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the vendor''s name.';
                }
                field("Search Name"; Rec."Search Name")
                {
                    ToolTip = 'Specifies an alternate name that you can use to search for the record in question when you cannot remember the value in the Name field.';
                }
                field("Name 2"; Rec."Name 2")
                {
                    ToolTip = 'Specifies an additional part of the name.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ToolTip = 'Specifies the country/region of the address.';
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