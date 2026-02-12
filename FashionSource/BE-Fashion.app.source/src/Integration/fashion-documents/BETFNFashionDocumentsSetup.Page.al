/// <summary>
/// 
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5079272 "BET FN Fashion Documents Setup"
{
    PageType = List;
    Caption = 'External Documents Setup';
    ApplicationArea = All;
    UsageCategory = Administration;
    DataCaptionExpression = Caption;
    SourceTable = "BET FN Fashion Doc Src Tabs";
    Extensible = true;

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
                        trigger OnValidate()
                        begin
                            Rec.CalcFields("Source Table Name");
                        end;
                    }
                    field("Source Table Name"; Rec."Source Table Name")
                    {
                        Caption = 'Table Name';
                        Editable = false;
                    }
                    field("Show Colour Code"; Rec."Show Colour Code")
                    {
                    }
                    field("Show Output Sequence"; Rec."Show Output Sequence")
                    {
                    }
                    field("Use Media on Source Table"; Rec."Use Media on Source Table")
                    {
                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field("No. of Assigned Att. Types"; Rec."No. of Assigned Att. Types")
                    {
                    }
                }
            }
            part("BET FN FN Doc Typ Assgd Part"; "BET FN FN Doc Typ Assgd Part")
            {
                SubPageLink = "Source Table" = field("Source Table No.");
                UpdatePropagation = Both;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Fashion Document Source Tables")
            {
                Caption = 'External Document Source Tables';
                ToolTip = 'External Document Source Tables';
                RunObject = page "BET FN Fashion Doc Src Tabs";
                Image = ShowList;
            }
            action("Fashion Document Attachment Types")
            {
                Caption = 'External Document Attachment Types';
                ToolTip = 'External Document Attachment Types';
                RunObject = page "BET FN Attachment Type";
                Image = ShowList;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Fashion Document Source Tables_Promoted"; "Fashion Document Source Tables")
                {
                }
                actionref("Fashion Document Attachment Types_Promoted"; "Fashion Document Attachment Types")
                {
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