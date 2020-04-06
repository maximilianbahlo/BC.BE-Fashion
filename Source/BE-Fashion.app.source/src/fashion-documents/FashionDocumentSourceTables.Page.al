page 5232722 "Fashion Document Source Tables"
{

    Caption = 'Fashion Document Source Tables';
    PageType = List;
    SourceTable = "Fashion Document Source Tables";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table No."; "Source Table No.")
                {
                    ToolTip = 'Specifies the table id where fashion documents should be attached.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(TableCaption; TableCaption_G)
                {
                    ToolTip = 'Specifies the caption of the source table.';
                    Caption = 'Table Caption';
                    Editable = false;
                    Enabled = false;
                }
                field("Document Storage Type"; "Document Storage Type")
                {
                    ToolTip = 'Specifies the storage type of the file.';
                }
                field("Show Colour Code"; "Show Colour Code")
                {
                    ToolTip = 'Specifies if the colour code is visible in the fashion document list.';
                }
                field("Show Output Sequence"; "Show Output Sequence")
                {
                    ToolTip = 'Specifies if the output sequence is visible in the fashion document list.';
                }
                field("Use Media on Source Table"; "Use Media on Source Table")
                {
                    ToolTip = 'Specifies if the default image will also be stored on the media field of the item an colours assigned table.';
                }
                field("Shrink Media on Source Table"; "Shrink Media on Source Table")
                {
                    ToolTip = 'Specifies if the default picture that is transfered to the item and colours assigned table will be shrinked to save storage space.';
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("Fashion Doc. Source Tables")
            {
                Caption = 'Fashion Doc. Source Tables';
                action(DocTypes)
                {
                    Caption = 'Assigned Attachment Types';
                    Image = EditList;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Show the assigned attachment types.';

                    trigger OnAction()
                    var
                        FashionDocTypesAssigned_LT: Record "Fashion Doc. Types Assigned";
                        FashionDocTypesAssigned_LP: Page "Fashion Doc. Types Assigned";
                    begin
                        if "Source Table No." = 0 then
                            exit;

                        FashionDocTypesAssigned_LT.Reset();
                        FashionDocTypesAssigned_LT.FilterGroup(2);
                        FashionDocTypesAssigned_LT.SetRange("Source Table", "Source Table No.");
                        FashionDocTypesAssigned_LT.FilterGroup(0);
                        FashionDocTypesAssigned_LP.SetTableView(FashionDocTypesAssigned_LT);
                        FashionDocTypesAssigned_LP.RunModal();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetTableCaption();
        IsNotEmbed_G := "Document Storage Type" <> "Document Storage Type"::Embedded;
    end;

    var
        TableCaption_G: Text[250];
        IsNotEmbed_G: Boolean;

    [Scope('OnPrem')]
    procedure GetTableCaption()
    var
        Object_LT: Record "Object";
    begin
        Clear(TableCaption_G);
        Object_LT.Reset();
        Object_LT.SetRange(Type, Object_LT.Type::Table);
        Object_LT.SetRange(ID, "Source Table No.");
        if Object_LT.FindFirst() then begin
            Object_LT.CalcFields(Caption);
            TableCaption_G := Object_LT.Caption;
        end;
    end;
}

