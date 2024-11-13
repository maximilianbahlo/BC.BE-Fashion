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
                        ToolTip = 'Specifies the table id where external documents should be attached.';

                        trigger OnValidate()
                        begin
                            Rec.CalcFields("Source Table Name");
                        end;
                    }
                    field("Source Table Name"; Rec."Source Table Name")
                    {
                        ToolTip = 'Specifies the name of the source table.';
                        Caption = 'Table Name';
                        Editable = false;
                    }
                    field("Show Output Sequence"; Rec."Show Output Sequence")
                    {
                        ToolTip = 'Specifies if the output sequence is visible in the external document list.';
                    }
                    field("Use Media on Source Table"; Rec."Use Media on Source Table")
                    {
                        ToolTip = 'Specifies if the default image will also be stored on the media field of the item and colours assigned table.';

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field("No. of Assigned Att. Types"; Rec."No. of Assigned Att. Types")
                    {
                        ToolTip = 'Specifies the number of assigned attachment types.';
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