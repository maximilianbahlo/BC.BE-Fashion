/// <summary>
/// 
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079272 "BET FN Fashion Document Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    DataCaptionExpression = Caption;
    SourceTable = "BET FN Fashion Doc Src Tabs";

    layout
    {
        area(Content)
        {
            group(FNDocSourceTables)
            {
                Caption = 'Fashion Document Source Tables';

                repeater(General)
                {
                    field("Source Table No."; Rec."Source Table No.")
                    {
                        ApplicationArea = All;
                    }

                    field("Source Table Name"; Rec."Source Table Name")
                    {
                        ApplicationArea = All;
                    }

                    field("Show Colour Code"; Rec."Show Colour Code")
                    {
                        ApplicationArea = All;
                    }

                    field("Show Output Sequence"; Rec."Show Output Sequence")
                    {
                        ApplicationArea = All;
                    }

                    field("Use Media on Source Table"; Rec."Use Media on Source Table")
                    {
                        ApplicationArea = All;
                    }
                }
            }
            group(FNDocTypesAssigned)
            {
                Caption = 'Fashion Document Types Assigned';

                part("BET FN FN Doc Typ Assgd Part"; "BET FN FN Doc Typ Assgd Part")
                {
                    ApplicationArea = All;
                    SubPageLink = "Source Table" = field("Source Table No.");
                }
            }
        }
    }

    var
        Caption: Text;

    trigger OnAfterGetRecord()
    begin
        Caption := Rec."Source Table Name";
    end;
}