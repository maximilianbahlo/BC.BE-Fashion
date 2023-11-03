/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5232722 "BET FN Fashion Doc Src Tabs"
{
    ApplicationArea = All;
    Caption = 'External Document Source Tables';
    PageType = List;
    SourceTable = "BET FN Fashion Doc Src Tabs";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table No."; Rec."Source Table No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the table id where external documents should be attached.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Source Table Name"; Rec."Source Table Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the source table.';
                    Caption = 'Table Name';
                    Editable = false;
                }
                field("Show Colour Code"; Rec."Show Colour Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the colour code is visible in the external document list.';
                }
                field("Show Output Sequence"; Rec."Show Output Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the output sequence is visible in the external document list.';
                }
                field("Use Media on Source Table"; Rec."Use Media on Source Table")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the default image will also be stored on the media field of the item and colours assigned table.';

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("No. of Assigned Att. Types"; Rec."No. of Assigned Att. Types")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of assigned attachment types.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(DocTypes)
            {
                ApplicationArea = All;
                Caption = 'Assigned Attachment Types';
                Image = EditList;
                ToolTip = 'Show the assigned attachment types.';

                trigger OnAction()
                var
                    BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
                    BETFNFashionDocTypAssgdPage: Page "BET FN Fashion Doc Typ Assgd";
                begin
                    if Rec."Source Table No." = 0 then
                        exit;

                    BETFNFashionDocTypAssgd.Reset();
                    BETFNFashionDocTypAssgd.FilterGroup(2);
                    BETFNFashionDocTypAssgd.SetRange("Source Table", Rec."Source Table No.");
                    BETFNFashionDocTypAssgd.FilterGroup(0);
                    BETFNFashionDocTypAssgdPage.SetTableView(BETFNFashionDocTypAssgd);
                    BETFNFashionDocTypAssgdPage.RunModal();
                end;
            }
            action("All Tables")
            {
                ApplicationArea = All;
                Caption = 'All Tables';
                ToolTip = 'All Tables.';
                RunObject = Page "All Objects";
                RunPageLink = "Object Type" = const(Table);
                Image = Table;
            }
            action("All Tables2")
            {
                ApplicationArea = All;
                Caption = 'All Tables';
                ToolTip = 'All Tables.';
                RunObject = Page "Customer List";
                Image = Table;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#20204 Pending removal - action will be removed in future updates';
                ObsoleteTag = '21.4';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(DocTypes_Promoted; DocTypes)
                {
                }
                actionref("All Tables_Promoted"; "All Tables")
                {
                }
#pragma warning disable AL0432
                actionref("All Tables2_Promoted"; "All Tables2")
                {
                }
#pragma warning restore AL0432
            }
        }
    }
}