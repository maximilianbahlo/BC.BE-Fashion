page 5232722 "Fashion Document Source Tables"
{
    // BEDAV DAN 15.04.2014 Erstellt für FDOC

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

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(TableCaption; TableCaption_G)
                {
                    Caption = 'Table Caption';
                    Editable = false;
                    Enabled = false;
                }
                field("Path per Record Key"; "Path per Record Key")
                {
                    Editable = IsNotEmbed_G;
                }
                field("Document Storage Type"; "Document Storage Type")
                {
                }
                field("Path for Attachments"; "Path for Attachments")
                {
                    Editable = IsNotEmbed_G;
                }
                field("Save with original file name"; "Save with original file name")
                {
                }
                field("Show Colour Code"; "Show Colour Code")
                {
                }
                field("Show Output Sequence"; "Show Output Sequence")
                {
                }
                field("Use Media on Source Table"; "Use Media on Source Table")
                {
                }
                field("Delete Tenant Media Blob"; "Delete Tenant Media Blob")
                {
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
                    Caption = 'Fashion Document Types';
                    Image = AssemblyBOM;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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

