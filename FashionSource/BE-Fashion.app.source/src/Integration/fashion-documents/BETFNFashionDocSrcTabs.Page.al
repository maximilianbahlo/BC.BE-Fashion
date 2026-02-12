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
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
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
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(DocTypes)
            {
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
                ObsoleteState = Pending;
                ObsoleteReason = '#36274 Pending removal - action will be removed in future updates';
                ObsoleteTag = '25.2';
                Caption = 'All Tables';
                ToolTip = 'All Tables.';
                RunObject = page "All Objects";
                RunPageLink = "Object Type" = const(Table);
                Image = Table;
                Visible = false;
                Enabled = false;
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
#pragma warning disable AL0432
                actionref("All Tables_Promoted"; "All Tables")
#pragma warning restore AL0432
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '25.2';
                    ObsoleteReason = '#36274 Pending removal - action will be removed in future updates';
                }
            }
        }
    }
}