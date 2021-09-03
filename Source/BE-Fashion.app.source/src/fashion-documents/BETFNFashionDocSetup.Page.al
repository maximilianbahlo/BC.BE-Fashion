/// <summary>
/// 
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079272 "BET FN Fashion Documents Setup"
{
    PageType = Card;
    Caption = 'External Documents Setup';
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
                Caption = 'External Document Source Tables';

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
            part("BET FN FN Doc Typ Assgd Part"; "BET FN FN Doc Typ Assgd Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = field("Source Table No.");
                UpdatePropagation = Both;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Fashion Document Source Tables")
            {
                ApplicationArea = All;
                Caption = 'External Document Source Tables';
                Tooltip = 'External Document Source Tables';
                RunObject = Page "BET FN Fashion Doc Src Tabs";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ShowList;
            }
            action("Fashion Document Attachment Types")
            {
                ApplicationArea = All;
                Caption = 'External Document Attachment Types';
                Tooltip = 'External Document Attachment Types';
                RunObject = Page "BET FN Attachment Type";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = ShowList;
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