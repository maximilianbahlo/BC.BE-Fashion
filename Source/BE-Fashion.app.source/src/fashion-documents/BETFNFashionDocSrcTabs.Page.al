/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5232722 "BET FN Fashion Doc Src Tabs"
{
    ApplicationArea = All;
    Caption = 'Fashion Document Source Tables';
    PageType = List;
    SourceTable = "BET FN Fashion Doc Src Tabs";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table No."; Rec."Source Table No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the table id where fashion documents should be attached.';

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
                    ToolTip = 'Specifies if the colour code is visible in the fashion document list.';
                }
                field("Show Output Sequence"; Rec."Show Output Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the output sequence is visible in the fashion document list.';
                }
                field("Use Media on Source Table"; Rec."Use Media on Source Table")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the default image will also be stored on the media field of the item an colours assigned table.';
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Show the assigned attachment types.';

                trigger OnAction()
                var
                    FashionDocTypesAssigned_LT: Record "BET FN Fashion Doc Typ Assgd";
                    FashionDocTypesAssigned_LP: Page "BET FN Fashion Doc Typ Assgd";
                begin
                    if Rec."Source Table No." = 0 then
                        exit;

                    FashionDocTypesAssigned_LT.Reset();
                    FashionDocTypesAssigned_LT.FilterGroup(2);
                    FashionDocTypesAssigned_LT.SetRange("Source Table", Rec."Source Table No.");
                    FashionDocTypesAssigned_LT.FilterGroup(0);
                    FashionDocTypesAssigned_LP.SetTableView(FashionDocTypesAssigned_LT);
                    FashionDocTypesAssigned_LP.RunModal();
                end;
            }
            action("All Tables")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'All Tables';
                ToolTip = 'Specifies all tables.';
                RunObject = Page "All Objects";
                RunPageLink = "Object Type" = CONST(Table);
                Image = Table;
            }
            action("All Tables2")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'All Tables';
                ToolTip = 'Specifies all tables.';
                RunObject = Page "Customer List";
                Image = Table;
            }
        }
    }

}

